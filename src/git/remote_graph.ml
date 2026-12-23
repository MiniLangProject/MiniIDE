// SPDX-License-Identifier: Apache-2.0
//! Walk the reachable commit and tree graph without enumerating unrelated local objects.
package git.remote_graph

import std.bytes as by
import std.ds.hashmap as hm
import std.ds.list as lists
import std.fs as fs
import std.string as s
import "objects.ml" as objects
import "transaction.ml" as tx

/// @internal
function width(repo)
  if repo.algorithm == "sha256" then return 32 end if
  return 20
end function

/// @internal
function checkId(repo,oid)
  if len(oid) != width(repo)*2 or typeof(by.fromHex(oid)) != "bytes" or s.toLowerAscii(oid) != oid then
    return error(9430,"Invalid remote object ID.")
  end if
  return true
end function

/// @internal
function _tree(data,size,pending)
  pos = 0
  while pos < len(data)
    space = by.indexOf(data,bytes(" "),pos)
    if space <= pos or space > pos+6 then return error(9430,"Invalid remote tree mode.") end if
    mode = decode(slice(data,pos,space-pos),"utf-8")
    endName = by.indexOf(data,bytes("\0"),space+1)
    if endName <= space+1 or endName+1+size > len(data) then return error(9430,"Invalid remote tree entry.") end if
    name = decode(slice(data,space+1,endName-space-1),"utf-8")
    if not tx.valid(name) then return error(9430,"Unsafe remote tree entry.") end if
    oid = by.toHex(slice(data,endName+1,size))
    pos = endName+1+size
    if mode == "40000" then
      pending.add([oid,"tree"])
    else if mode == "100644" or mode == "100755" or mode == "120000" then
      pending.add([oid,"blob"])
    else if mode != "160000" then
      return error(9430,"Unsupported remote file mode.")
    end if
    if pending.len() > 100000 then return error(9430,"Remote object queue too large.") end if
  end while
end function

/// @internal
function _commit(data,pending)
  if len(data) > 4194304 then return error(9430,"Commit header too large.") end if
  lines = s.split(decode(data,"utf-8"),"\n")
  if len(lines) == 0 or not s.startsWith(lines[0],"tree ") then return error(9430,"Commit has no tree.") end if
  pending.add([s.substr(lines[0],5,len(lines[0])-5),"tree"])
  for each line in lines
    if line == "" then break end if
    if s.startsWith(line,"parent ") then pending.add([s.substr(line,7,len(line)-7),"commit"]) end if
  end for
end function

/// @internal
function collect(repo,tip,boundary,incoming = void)
  pending = lists.List.new()
  pending.add([tip,"commit"])
  selected = hm.HashMap.new()
  seen = hm.HashMap.new()
  total = 0
  while pending.len() > 0
    pair = pending.pop()
    oid = pair[0]
    checkId(repo,oid)
    if seen.has(oid) then
      if seen.get(oid) != pair[1] then return error(9430,"Conflicting object types.") end if
      continue
    end if
    if oid == boundary and pair[1] == "commit" then continue end if
    seen.set(oid,pair[1])
    if seen.size > 100000 then return error(9430,"Remote transfer exceeds 100000 objects.") end if
    obj = void
    if typeof(incoming) == "struct" and incoming.has(oid) then
      obj = incoming.get(oid)
    else
      obj = objects.read(repo,oid)
      // A server can omit already reachable objects during incremental fetch.
      if typeof(incoming) == "struct" and obj.kind == pair[1] then continue end if
    end if
    if obj.kind != pair[1] then return error(9430,"Unexpected remote object type.") end if
    total = total + len(obj.data)
    if total > 134217728 then return error(9430,"Remote transfer exceeds 128 MiB.") end if
    selected.set(oid,obj)
    if obj.kind == "commit" then _commit(obj.data,pending) end if
    if obj.kind == "tree" then _tree(obj.data,width(repo),pending) end if
  end while
  return selected
end function

/// @internal
function install(repo,selected)
  for each oid in selected.keysArray()
    obj = selected.get(oid)
    path = tx.checked(repo.commonDir,"objects/"+s.substr(oid,0,2)+"/"+s.substr(oid,2,len(oid)-2))
    if fs.isFile(path) then
      objects.readLoose(repo,oid)
    else if objects.write(repo,obj.kind,obj.data) != oid then
      return error(9430,"Remote object verification failed.")
    end if
  end for
  return true
end function
