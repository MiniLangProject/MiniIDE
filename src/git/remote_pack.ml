// SPDX-License-Identifier: Apache-2.0
//! Bounded Git pack streams for Smart HTTP. Decode independently before publishing objects.
package git.remote_pack

import std.bytes as by
import std.ds.hashmap as hm
import std.ds.list as lists
import "deflate.ml" as z
import "hash.ml" as hash
import "objects.ml" as objects
import "remote_graph.ml" as graph

/// @internal
function _header(kind,size)
  code = 3
  if kind == "commit" then code = 1 end if
  if kind == "tree" then code = 2 end if
  data = bytes(8,0)
  marker = (code << 4) | (size & 15)
  size = size >> 4
  pos = 0
  while size > 0
    data[pos] = marker | 128
    pos = pos + 1
    marker = size & 127
    size = size >> 7
  end while
  data[pos] = marker
  return slice(data,0,pos+1)
end function

/// @internal
function encode(repo,selected)
  parts = lists.List.new()
  count = 12
  for each oid in selected.keysArray()
    obj = selected.get(oid)
    header = _header(obj.kind,len(obj.data))
    body = z.encodeStored(obj.data)
    count = count + len(header) + len(body)
    parts.add(header)
    parts.add(body)
  end for
  data = bytes(count,0)
  copyBytes(data,0,bytes("PACK"),0,4)
  by.writeU32BE(data,4,2)
  by.writeU32BE(data,8,selected.size)
  pos = 12
  for each part in parts.toArray()
    copyBytes(data,pos,part,0,len(part))
    pos = pos+len(part)
  end for
  return by.concat(data,hash.digest(data,repo.algorithm))
end function

/// @internal
struct Reader
  data, pos, left, ids, offsets, algorithm, width,
end struct

/// @internal
function _next(r)
  if r.pos >= len(r.data) then return error(9432,"Truncated pack.") end if
  r.pos = r.pos+1
  return r.data[r.pos-1]
end function

/// @internal
function _add(r,offset,obj)
  oid = hash.objectId(obj.kind,obj.data,r.algorithm)
  r.ids.set(oid,obj)
  r.offsets.set(offset,obj)
end function

/// @internal
function _delta(r,entry)
  base = void
  if typeof(entry[1]) == "int" then
    base = r.offsets.getOr(entry[1],void)
  else
    base = r.ids.getOr(entry[1],void)
  end if
  if base is void then return false end if
  cursor = [0]
  objects.deltaVarint(entry[2],cursor)
  count = objects.deltaVarint(entry[2],cursor)
  if count < 0 or count > r.left then return error(9432,"Remote delta exceeds unpack limit.") end if
  r.left = r.left-count
  result = objects.applyDelta(base.data,entry[2])
  _add(r,entry[0],objects.GitObject(base.kind,result))
  return true
end function

/// @internal
function _entry(r,deferred)
  offset = r.pos
  marker = _next(r)
  code = (marker >> 4) & 7
  if code == 0 or code == 5 then return error(9432,"Invalid pack entry type.") end if
  size = marker & 15
  shift = 4
  while (marker & 128) != 0
    if shift > 25 then return error(9432,"Invalid pack object length.") end if
    marker = _next(r)
    size = size | ((marker & 127) << shift)
    shift = shift+7
  end while
  if size > r.left then return error(9432,"Remote pack exceeds 128 MiB unpacked.") end if
  r.left = r.left-size
  base = void
  if code == 6 then
    marker = _next(r)
    distance = marker & 127
    while (marker & 128) != 0
      if distance >= offset then return error(9432,"Invalid delta offset.") end if
      marker = _next(r)
      distance = ((distance+1) << 7) | (marker & 127)
    end while
    if distance == 0 or offset-distance < 12 then return error(9432,"Invalid delta base.") end if
    base = offset-distance
  else if code == 7 then
    if r.pos+r.width > len(r.data) then return error(9432,"Missing delta ID.") end if
    base = by.toHex(slice(r.data,r.pos,r.width))
    r.pos = r.pos+r.width
  end if
  decoded = z.inflateZlibAt(r.data,r.pos,size)
  r.pos = r.pos+decoded[1]
  if base is void then
    kinds = ["","commit","tree","blob","tag"]
    _add(r,offset,objects.GitObject(kinds[code],decoded[0]))
  else
    item = [offset,base,decoded[0]]
    if not _delta(r,item) then deferred.add(item) end if
  end if
end function

/// @internal
function unpack(repo,raw)
  width = graph.width(repo)
  if len(raw)<12+width or not by.startsWith(raw,bytes("PACK")) then return error(9432,"Missing pack signature.") end if
  version = by.readU32BE(raw,4)
  count = by.readU32BE(raw,8)
  if (version != 2 and version != 3) or count > 100000 then return error(9432,"Unsupported pack version or object count.") end if
  data = slice(raw,0,len(raw)-width)
  if not by.equals(hash.digest(data,repo.algorithm),slice(raw,len(data),width)) then return error(9432,"Pack checksum mismatch.") end if
  r = Reader(data,12,134217728,hm.HashMap.new(),hm.HashMap.new(),repo.algorithm,width)
  deferred = lists.List.new()
  while count > 0
    _entry(r,deferred)
    count = count-1
  end while
  if r.pos != len(data) then return error(9432,"Trailing data in pack.") end if
  // REF_DELTA can name a base later in the pack. Thin packs are never requested.
  for pass = 1 to 64
    if deferred.len() == 0 then return r.ids end if
    remaining = lists.List.new()
    for each entry in deferred.toArray()
      if not _delta(r,entry) then remaining.add(entry) end if
    end for
    if remaining.len() == deferred.len() then break end if
    deferred = remaining
  end for
  return error(9432,"Unresolved pack deltas.")
end function
