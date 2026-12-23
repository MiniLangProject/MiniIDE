// SPDX-License-Identifier: Apache-2.0
//! Local branch discovery, creation, checkout, rename and merged-only deletion.
package git.branches

import std.ds.hashmap as hm
import std.fs as fs
import std.string as s
import "checkout.ml" as checkout
import "index.ml" as idx
import "repository.ml" as repository
import "timeline.ml" as timeline
import "transaction.ml" as tx

/// @internal
function _valid(name)
  if name == "" or name == "@" or name == "HEAD" or name[0] == "-" or len(name) > 1024 then return false end if
  for each token in ["..","@{"," ","~","^",":","?","*","[","\\"]
    if s.contains(name,token) then return false end if
  end for
  for each part in s.split(name,"/")
    if not tx.valid(part) or part[0] == "." or s.endsWith(part,".lock") then return false end if
  end for
  return true
end function

/// @internal
function _loose(directory,prefix,found,depth)
  if depth > 64 then return error(9414,"Ref nesting exceeds limit.") end if
  if tx.kind(directory) != "directory" then return end if
  for each name in fs.listDir(directory)
    if not _valid(prefix+name) then continue end if
    child = fs.joinPath(directory,name)
    k = tx.kind(child)
    if k == "directory" then
      _loose(child,prefix + name + "/",found,depth+1)
    else if k == "file" or k == "executable" then
      found.set(prefix+name,s.trim(fs.readAllText(child)))
    end if
  end for
end function

/// @internal
function _bytes(path)
  if tx.kind(path) == "absent" then return void end if
  return fs.readAllBytes(path)
end function

/// @internal
function _refs(repo,packed,prefix = "refs/heads/")
  found = hm.HashMap.new()
  if typeof(packed) == "bytes" then
    for each line in s.split(decode(packed,"utf-8"),"\n")
      fields = s.split(s.trim(line)," ")
      if len(fields) == 2 and s.startsWith(fields[1],prefix) then
        name = s.substr(fields[1],len(prefix),len(fields[1])-len(prefix))
        if _valid(name) then found.set(name,fields[0]) end if
      end if
    end for
  end if
  folder = repo.commonDir
  for each part in s.split(prefix,"/")
    if part == "" then continue end if
    folder = fs.joinPath(folder,part)
    if tx.kind(folder) != "directory" then return found end if
  end for
  _loose(folder,"",found,0)
  return found
end function

/// Combine packed and loose local branches. The current branch is shown first.
/// @param repo Open repository.
function list(repo)
  head = repository.head(repo)
  refs = _refs(repo,_bytes(tx.checked(repo.commonDir,"packed-refs")))
  rows = []
  for each name in refs.keysArray()
    oid = refs.get(name)
    info = timeline.revision(repo,oid)
    if name == head[0] then
      rows = [["* " + name + "   " + info.label,name]] + rows
    else
      rows = rows + [["  " + name + "   " + info.label,name]]
    end if
  end for
  return rows
end function

/// @internal
function _busy(repo,name)
  value = "ref: refs/heads/" + name
  if repo.gitDir != repo.commonDir and s.trim(fs.readAllText(tx.checked(repo.commonDir,"HEAD"))) == value then return true end if
  folder = fs.joinPath(repo.commonDir,"worktrees")
  if tx.kind(folder) == "directory" then
    for each dir in fs.listDir(folder)
      if tx.kind(fs.joinPath(folder,dir)) != "directory" then continue end if
      path = tx.checked(folder,dir+"/HEAD")
      if path == fs.joinPath(repo.gitDir,"HEAD") then continue end if
      if fs.isFile(path) and s.trim(fs.readAllText(path)) == value then return true end if
    end for
  end if
  return false
end function

/// @internal
function _without(packed,name)
  if packed is void then return void end if
  rows = []
  for each line in s.split(decode(packed,"utf-8"),"\n")
    if s.endsWith(s.trim(line)," refs/heads/"+name) then continue end if
    rows = rows + [line]
  end for
  content = s.join(rows,"\n")
  if content == "" then return void end if
  return bytes(content)
end function

/// Perform one confirmed branch operation using the current repository snapshot.
/// @param repo Open repository.
/// @param action Operation selected in the branch dialog.
/// @param name Existing local branch.
/// @param proposed New branch name for creation or renaming.
function update(repo,action,name,proposed)
  packedPath = tx.checked(repo.commonDir,"packed-refs")
  packed = _bytes(packedPath)
  refs = _refs(repo,packed)
  if not _valid(name) or not refs.has(name) then return error(9414,"Select an existing local branch.") end if
  oldPath = tx.checked(repo.commonDir,"refs/heads/"+name,true)
  oldData = _bytes(oldPath)
  oid = refs.get(name)
  if typeof(oldData) == "bytes" and s.trim(decode(oldData,"utf-8")) != oid then return error(9414,"Branch changed during review.") end if
  timeline.revision(repo,oid)
  headPath = tx.checked(repo.gitDir,"HEAD")
  headData = fs.readAllBytes(headPath)
  head = repository.head(repo)
  state = idx.load(repo)
  for each item in state.entries
    if item.stage != 0 then return error(9414,"Resolve outstanding conflicts first.") end if
  end for
  if action != "create" and _busy(repo,name) then return error(9414,"Branch is checked out in another worktree.") end if
  if action == "switch" then
    if head[0] == name then return true end if
    updates = [tx.guard(packedPath,packed),tx.guard(oldPath,oldData)]
    updates = updates + checkout.plan(repo,state,oid)
    return tx.apply(updates + [tx.change(headPath,headData,bytes("ref: refs/heads/"+name+"\n"))])
  end if
  updates = []
  if action == "create" or action == "rename" then
    if not _valid(proposed) or refs.has(proposed) then return error(9414,"Choose a valid, unused branch name.") end if
    newPath = tx.checked(repo.commonDir,"refs/heads/"+proposed,true)
    updates = updates + [tx.change(newPath,void,bytes(oid+"\n"))]
    if action == "create" then
      return tx.apply([tx.guard(oldPath,oldData),tx.guard(packedPath,packed)] + updates)
    end if
  else if action == "delete" then
    if head[0] == name then return error(9414,"Cannot delete the checked-out branch.") end if
    if not timeline.merged(repo,head[1],oid) then return error(9414,"Only branches already merged into HEAD may be deleted.") end if
  else
    return error(9414,"Unknown branch action.")
  end if
  if typeof(packed) == "bytes" and s.contains(decode(packed,"utf-8")," refs/heads/"+name+"\n") then
    updates = updates + [tx.change(packedPath,packed,_without(packed,name))]
  else
    updates = updates + [tx.guard(packedPath,packed)]
  end if
  updates = updates + [tx.change(oldPath,oldData,void)]
  if head[0] == name then
    updates = updates + [tx.change(headPath,headData,bytes("ref: refs/heads/"+proposed+"\n"))]
  else
    updates = updates + [tx.guard(headPath,headData)]
  end if
  return tx.apply(updates)
end function
