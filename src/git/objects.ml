// SPDX-License-Identifier: Apache-2.0

//! Read and write Git loose objects and version-two packed objects.

package git.objects

import std.bytes as by
import std.fs as fs
import std.string as s
import std.crypto as crypto
import "atomic.ml" as atomic
import "deflate.ml" as deflate
import "hash.ml" as hash

/// Decoded Git object.
struct GitObject
  /// commit, tree, blob, or tag.
  kind
  /// Uncompressed object body.
  data
end struct

/// Object-store error code.
const OBJECT_ERR = 9403
/// Largest decoded object accepted by the IDE.
const MAX_OBJECT = 268435456

/// Build an error describing an unsupported or malformed object.
/// @param message Diagnostic text.
function objectError(message)
  return error(OBJECT_ERR, message)
end function

/// Return an exact bytewise comparison for a range in a buffer.
/// @param source Source bytes.
/// @param offset Start offset.
/// @param target Expected bytes.
function equalRange(source, offset, target)
  if typeof(source) != "bytes" or typeof(target) != "bytes" or offset < 0 or offset + len(target) > len(source) then return false end if
  for i = 0 to len(target) - 1
    if source[offset + i] != target[i] then return false end if
  end for
  return true
end function

/// Read a big-endian unsigned 64-bit offset.
/// @param data Source bytes.
/// @param offset First byte.
function readU64(data, offset)
  if typeof(data) != "bytes" or offset < 0 or offset + 8 > len(data) then return -1 end if
  value = 0
  for i = 0 to 7 value = (value << 8) | data[offset + i] end for
  if value < 0 then return -1 end if
  return value
end function

/// Return the object path in a Git object database.
/// @param repo Open repository.
/// @param oid Lowercase hex object ID.
function loosePath(repo, oid)
  if typeof(oid) != "string" or len(oid) < 3 then return "" end if
  directory = fs.joinPath(repo.commonDir, "objects")
  directory = fs.joinPath(directory, s.substr(oid, 0, 2))
  return fs.joinPath(directory, s.substr(oid, 2, len(oid) - 2))
end function

/// Parse a loose Git object after zlib inflation.
/// @param canonical Object header and body.
function parseCanonical(canonical)
  if typeof(canonical) != "bytes" then return objectError("Git object data is invalid") end if
  separator = -1
  for i = 0 to len(canonical) - 1
    if canonical[i] == 0 then separator = i; break end if
  end for
  if separator < 3 or separator > 100 then return objectError("Git object header is invalid") end if
  header = decode(slice(canonical, 0, separator), "utf-8")
  if typeof(header) != "string" then return objectError("Git object header is not UTF-8") end if
  parts = s.split(header, " ")
  if len(parts) != 2 then return objectError("Git object header has no length") end if
  kind = parts[0]
  if kind != "blob" and kind != "tree" and kind != "commit" and kind != "tag" then return objectError("Unknown Git object type") end if
  size = toNumber(parts[1])
  if typeof(size) != "int" or size < 0 or size != len(canonical) - separator - 1 then return objectError("Git object length mismatch") end if
  return GitObject(kind, slice(canonical, separator + 1, size))
end function

/// Read and verify a loose object.
/// @param repo Open repository.
/// @param oid Object ID.
function readLoose(repo, oid)
  compressed = fs.readAllBytes(loosePath(repo, oid))
  if typeof(compressed) != "bytes" then return objectError("Could not read loose Git object") end if
  canonical = deflate.inflateZlibAuto(compressed, MAX_OBJECT)
  if typeof(canonical) == "error" then return canonical end if
  obj = parseCanonical(canonical)
  if typeof(obj) == "error" then return obj end if
  actual = hash.objectId(obj.kind, obj.data, repo.algorithm)
  if actual != oid then return objectError("Loose Git object hash mismatch") end if
  return obj
end function

/// Compare a pack-index object name to an OID without allocating a slice.
/// @param index Index bytes.
/// @param offset OID byte offset.
/// @param target Requested object ID bytes.
function compareOid(index, offset, target)
  for i = 0 to len(target) - 1
    if index[offset + i] < target[i] then return -1 end if
    if index[offset + i] > target[i] then return 1 end if
  end for
  return 0
end function

/// Find the byte offset of an object in a version-two pack index.
/// @param index Complete .idx bytes.
/// @param target Requested OID bytes.
function packOffset(index, target)
  if typeof(index) != "bytes" or len(index) < 1032 or not equalRange(index, 0, by.fromHex("ff744f63")) then return -1 end if
  if by.readU32BE(index, 4) != 2 then return -1 end if
  count = by.readU32BE(index, 8 + 255 * 4)
  oidSize = len(target)
  table = 8 + 1024
  offsetTable = table + count * oidSize + count * 4
  if count < 0 or count > 10000000 or offsetTable + count * 4 + oidSize * 2 > len(index) then return -1 end if
  first = target[0]
  low = 0
  if first > 0 then low = by.readU32BE(index, 8 + (first - 1) * 4) end if
  high = by.readU32BE(index, 8 + first * 4)
  while low < high
    span = high - low
    middle = low + (span - (span % 2)) / 2
    comparison = compareOid(index, table + middle * oidSize, target)
    if comparison < 0 then low = middle + 1 else high = middle end if
  end while
  if low >= count or compareOid(index, table + low * oidSize, target) != 0 then return -1 end if
  encoded = by.readU32BE(index, offsetTable + low * 4)
  if (encoded & 0x80000000) == 0 then return encoded end if
  large = offsetTable + count * 4 + (encoded & 0x7FFFFFFF) * 8
  return readU64(index, large)
end function

/// Read a Git variable-length integer in delta instruction bytes.
/// @param data Delta bytes.
/// @param cursor One-element mutable byte position.
function deltaVarint(data, cursor)
  result = 0
  shift = 0
  while cursor[0] < len(data) and shift <= 56
    value = data[cursor[0]]
    cursor[0] = cursor[0] + 1
    result = result | ((value & 127) << shift)
    if (value & 128) == 0 then return result end if
    shift = shift + 7
  end while
  return -1
end function

/// Apply Git's copy/insert delta program to a base object.
/// @param base Uncompressed base object bytes.
/// @param delta Uncompressed delta instruction bytes.
function applyDelta(base, delta)
  cursor = [0]
  sourceSize = deltaVarint(delta, cursor)
  targetSize = deltaVarint(delta, cursor)
  if sourceSize != len(base) or targetSize < 0 or targetSize > MAX_OBJECT then return objectError("Git delta sizes are invalid") end if
  output = bytes(targetSize, 0)
  written = 0
  while cursor[0] < len(delta)
    command = delta[cursor[0]]
    cursor[0] = cursor[0] + 1
    if command == 0 then return objectError("Git delta has a zero instruction") end if
    if (command & 128) != 0 then
      offset = 0
      count = 0
      for i = 0 to 3
        if (command & (1 << i)) != 0 then
          if cursor[0] >= len(delta) then return objectError("Git delta copy is truncated") end if
          offset = offset | (delta[cursor[0]] << (8 * i))
          cursor[0] = cursor[0] + 1
        end if
      end for
      for i = 0 to 2
        if (command & (1 << (i + 4))) != 0 then
          if cursor[0] >= len(delta) then return objectError("Git delta size is truncated") end if
          count = count | (delta[cursor[0]] << (8 * i))
          cursor[0] = cursor[0] + 1
        end if
      end for
      if count == 0 then count = 65536 end if
      if offset < 0 or offset + count > len(base) or written + count > targetSize then return objectError("Git delta copy exceeds object") end if
      copyBytes(output, written, base, offset, count)
      written = written + count
    else
      if cursor[0] + command > len(delta) or written + command > targetSize then return objectError("Git delta literal exceeds object") end if
      copyBytes(output, written, delta, cursor[0], command)
      cursor[0] = cursor[0] + command
      written = written + command
    end if
  end while
  if written != targetSize then return objectError("Git delta result length mismatch") end if
  return output
end function

/// Decode an entry in a Git pack, resolving offset and reference deltas.
/// @param repo Open repository.
/// @param pack Complete .pack bytes.
/// @param offset Entry byte offset.
/// @param depth Maximum recursion guard.
function readPackEntry(repo, pack, offset, depth)
  if depth > 64 or offset < 12 or offset >= len(pack) - 20 then return objectError("Invalid Git pack object offset") end if
  position = offset
  marker = pack[position]
  position = position + 1
  kindCode = (marker >> 4) & 7
  size = marker & 15
  shift = 4
  while (marker & 128) != 0
    if position >= len(pack) or shift > 56 then return objectError("Invalid Git pack size") end if
    marker = pack[position]
    position = position + 1
    size = size | ((marker & 127) << shift)
    shift = shift + 7
  end while
  if size < 0 or size > MAX_OBJECT then return objectError("Git pack object exceeds limit") end if
  baseOffset = -1
  baseId = ""
  if kindCode == 6 then
    if position >= len(pack) then return objectError("Truncated Git offset delta") end if
    marker = pack[position]
    position = position + 1
    distance = marker & 127
    while (marker & 128) != 0
      if position >= len(pack) then return objectError("Truncated Git offset delta") end if
      marker = pack[position]
      position = position + 1
      distance = ((distance + 1) << 7) | (marker & 127)
    end while
    baseOffset = offset - distance
  else if kindCode == 7 then
    oidSize = 20
    if repo.algorithm == "sha256" then oidSize = 32 end if
    if position + oidSize > len(pack) then return objectError("Truncated Git reference delta") end if
    baseId = by.toHex(slice(pack, position, oidSize))
    position = position + oidSize
  end if
  inflated = deflate.inflateZlibAt(pack, position, size)
  if typeof(inflated) == "error" then return inflated end if
  if len(inflated[0]) != size then return objectError("Git pack entry length mismatch") end if
  data = inflated[0]
  if kindCode == 6 or kindCode == 7 then
    base = void
    if kindCode == 6 then base = readPackEntry(repo, pack, baseOffset, depth + 1) else base = read(repo, baseId, depth + 1) end if
    if typeof(base) == "error" then return base end if
    merged = applyDelta(base.data, data)
    if typeof(merged) == "error" then return merged end if
    return GitObject(base.kind, merged)
  end if
  kind = ""
  if kindCode == 1 then kind = "commit" end if
  if kindCode == 2 then kind = "tree" end if
  if kindCode == 3 then kind = "blob" end if
  if kindCode == 4 then kind = "tag" end if
  if kind == "" then return objectError("Unsupported Git pack entry type") end if
  return GitObject(kind, data)
end function

/// Find an object in available version-two pack indexes.
/// @param repo Open repository.
/// @param oid Requested hex object ID.
function readPacked(repo, oid)
  directory = fs.joinPath(fs.joinPath(repo.commonDir, "objects"), "pack")
  names = fs.listDir(directory)
  if typeof(names) != "array" then return objectError("Git pack directory is unavailable") end if
  target = by.fromHex(oid)
  if typeof(target) != "bytes" then return objectError("Invalid Git object ID") end if
  for i = 0 to len(names) - 1
    name = names[i]
    if s.endsWith(name, ".idx") == false then continue end if
    index = fs.readAllBytes(fs.joinPath(directory, name))
    offset = packOffset(index, target)
    if offset < 0 then continue end if
    packName = s.substr(name, 0, len(name) - 4) + ".pack"
    pack = fs.readAllBytes(fs.joinPath(directory, packName))
    if typeof(pack) != "bytes" or len(pack) < 32 or not equalRange(pack, 0, bytes("PACK")) then return objectError("Git pack is invalid") end if
    if by.readU32BE(pack, 4) != 2 and by.readU32BE(pack, 4) != 3 then return objectError("Unsupported Git pack version") end if
    result = readPackEntry(repo, pack, offset, 0)
    if typeof(result) == "error" then return result end if
    if hash.objectId(result.kind, result.data, repo.algorithm) != oid then return objectError("Packed Git object hash mismatch") end if
    return result
  end for
  return objectError("Git object was not found: " + oid)
end function

/// Read an object by ID from loose storage or a packed archive.
/// @param repo Open repository.
/// @param oid Lowercase hex object ID.
/// @param depth Maximum recursion guard for reference deltas.
function read(repo, oid, depth = 0)
  if depth > 64 or typeof(oid) != "string" then return objectError("Invalid Git object request") end if
  expected = 40
  if repo.algorithm == "sha256" then expected = 64 end if
  if len(oid) != expected or typeof(by.fromHex(oid)) != "bytes" then return objectError("Invalid Git object ID") end if
  if fs.isFile(loosePath(repo, oid)) then return readLoose(repo, oid) end if
  return readPacked(repo, oid)
end function

/// Write a canonical object as a new loose Git object.
/// @param repo Open repository.
/// @param kind Object type.
/// @param data Uncompressed body.
function write(repo, kind, data)
  oid = hash.objectId(kind, data, repo.algorithm)
  if typeof(oid) == "error" then return oid end if
  destination = loosePath(repo, oid)
  if fs.isFile(destination) then return oid end if
  header = bytes(kind + " " + len(data) + "\0")
  canonical = bytes(len(header) + len(data), 0)
  copyBytes(canonical, 0, header, 0, len(header))
  if len(data) > 0 then copyBytes(canonical, len(header), data, 0, len(data)) end if
  compressed = deflate.encodeStored(canonical)
  if typeof(compressed) == "error" then return compressed end if
  directory = fs.joinPath(fs.joinPath(repo.commonDir, "objects"), s.substr(oid, 0, 2))
  if fs.isDir(directory) == false then
    created = atomic.ensureDirectory(directory)
    if typeof(created) == "error" then return created end if
  end if
  nonce = crypto.secureRandom(8)
  if typeof(nonce) != "bytes" then return nonce end if
  temporary = destination + ".miniide-" + by.toHex(nonce) + ".tmp"
  file = try(atomic.reserve(temporary))
  if typeof(file) == "error" then return file end if
  written = try(atomic.finish(file, compressed))
  if typeof(written) == "error" then
    fs.delete(temporary)
    return written
  end if
  moved = try(atomic.publish(temporary, destination, false))
  if typeof(moved) == "error" then
    fs.delete(temporary)
    if fs.isFile(destination) == false then return moved end if
  end if
  return oid
end function
