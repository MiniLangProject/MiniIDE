// SPDX-License-Identifier: Apache-2.0
//! Prepare a clean checkout without overwriting untracked or modified files.
package git.checkout

import std.bytes as by
import std.ds.hashmap as hm
import std.fs as fs
import std.string as s
import "commit.ml" as commit
import "hash.ml" as hash
import "index.ml" as idx
import "objects.ml" as objects
import "repository.ml" as repository
import "status.ml" as status
import "timeline.ml" as timeline
import "transaction.ml" as tx

/// @internal
function _materialize(repo, oid, crlf)
  obj = objects.read(repo,oid)
  if obj.kind != "blob" then return error(9413,"Expected a file blob.") end if
  data = obj.data
  if not crlf or len(data) == 0 then return data end if
  for i = 0 to len(data)-1
    if data[i] == 0 or data[i] == 13 then return data end if
  end for
  decoded = try(decode(data,"utf-8"))
  if typeof(decoded) != "string" or not by.equals(bytes(decoded),data) then return data end if
  return bytes(s.replaceAll(decoded,"\n","\r\n"))
end function

/// @internal
function _readClean(repo,entry,full,checkMode)
  k = tx.kind(full)
  if k != "file" and k != "executable" then return error(9413, "Missing or unsafe tracked file: " + full) end if
#if TARGET_OS == "linux"
  if checkMode and ((k == "executable") != (entry.mode == "100755")) then return error(9413, "Changed executable mode: " + full) end if
#endif
  data = fs.readAllBytes(full)
  if hash.objectId("blob",data,repo.algorithm) != entry.oid then
    if hash.objectId("blob",idx.normalizedBlob(repo,entry.path,data),repo.algorithm) != entry.oid then
      return error(9413,"Commit or restore worktree changes first: " + entry.path)
    end if
  end if
  return data
end function

/// Build a transaction for regular files and the Git index. HEAD is published last by the caller.
/// @param repo Open repository.
/// @param state Validated index snapshot.
/// @param target Selected branch tip.
function plan(repo,state,target)
  for each marker in ["MERGE_HEAD","CHERRY_PICK_HEAD","REVERT_HEAD","rebase-merge","rebase-apply","sequencer","BISECT_LOG"]
    if fs.exists(fs.joinPath(repo.gitDir,marker)) then return error(9413,"Finish the current Git operation first.") end if
  end for
  base = status.headEntries(repo)
  if len(base) != len(state.entries) then return error(9413,"Commit or unstage changes first.") end if
  next = status.treeEntries(repo,timeline.revision(repo,target).tree)
  crlf = repository.configValue(repo,"core","autocrlf") == "true"
  checkMode = repository.configValue(repo,"core","filemode") != "false"
  targetFiles = hm.HashMap.new()
  updates = []
  result = []
  for each entry in next
    if entry.mode != "100644" and entry.mode != "100755" then return error(9413, "Cannot check out a symlink or submodule: " + entry.path) end if
    if targetFiles.has(entry.path) then return error(9413,"Duplicate tree entry.") end if
    targetFiles.set(entry.path,entry)
    result = result + [idx.IndexEntry(entry.path,entry.oid,commit.modeNumber(entry.mode),0,void)]
  end for
  if len(base) > 0 then for i = 0 to len(base)-1
    old = base[i]
    tracked = state.entries[i]
    if old.path != tracked.path or old.oid != tracked.oid or old.mode != commit.modeText(tracked.mode) or tracked.stage != 0 then
      return error(9413, "Commit or unstage changes first: " + old.path)
    end if
    if old.mode != "100644" and old.mode != "100755" then return error(9413,"Unsupported tracked mode: " + old.path) end if
    full = tx.checked(repo.root,old.path)
    before = _readClean(repo,old,full,checkMode)
    selected = targetFiles.getOr(old.path,void)
    if selected is void then
      updates = updates + [tx.change(full,before,void,false)]
    else
      if selected.oid != old.oid or selected.mode != old.mode then
        data = _materialize(repo,selected.oid,crlf)
        updates = updates + [tx.change(full,before,data,false,selected.mode == "100755")]
      end if
      targetFiles.remove(old.path)
    end if
  end for end if
  for each entry in targetFiles.valuesArray()
    full = tx.checked(repo.root,entry.path,true)
    if tx.kind(full) != "absent" then return error(9413,"Untracked file blocks checkout: " + entry.path) end if
    updates = updates + [tx.change(full,void,_materialize(repo,entry.oid,crlf),false,entry.mode == "100755")]
  end for
  indexPath = tx.checked(repo.gitDir,"index")
  original = fs.readAllBytes(indexPath)
  if by.toHex(hash.digest(original,repo.algorithm)) != state.sourceHash then return error(9413,"Index changed during checkout.") end if
  return updates + [tx.change(indexPath,original,idx.serialize(repo,result))]
end function
