// SPDX-License-Identifier: Apache-2.0
//! Native repository queries for the MiniGui Git workbench.
package git.workbench

import std.bytes as by
import std.fs as fs
import std.string as s
import "branches.ml" as branches
import "integrate.ml" as integrate
import "remote.ml" as remote
import "changes.ml" as changes
import "index.ml" as idx
import "objects.ml" as objects
import "repository.ml" as repository
import "status.ml" as status
import "timeline.ml" as timeline
import "transaction.ml" as tx

/// @internal
function _text(data)
  if typeof(data) != "bytes" or len(data) > 1048576 then return error(9415,"Select a UTF-8 text file up to 1 MiB.") end if
  if len(data) == 0 then return "" end if
  for i = 0 to len(data)-1
    if data[i] == 0 then return error(9415,"Binary files cannot be compared in the text editor.") end if
  end for
  decoded = decode(data,"utf-8")
  if typeof(decoded) != "string" or not by.equals(bytes(decoded),data) then return error(9415,"File is not UTF-8.") end if
  return s.replaceAll(s.replaceAll(decoded,"\r\n","\n"),"\r","\n")
end function

/// @internal
function _blob(repo, entry)
  if entry is void then return "" end if
  obj = objects.read(repo,entry.oid)
  if obj.kind != "blob" then return error(9415,"Select a regular Git file.") end if
  return _text(obj.data)
end function

/// @internal
function _conflicts(state)
  paths = []
  for each entry in state.entries
    if entry.stage != 0 and (len(paths) == 0 or paths[len(paths)-1] != entry.path) then paths = paths + [entry.path] end if
  end for
  return paths
end function

/// @internal
function _resolve(repo,state,path,full,expected)
  mode = 0
  for each entry in state.entries
    if entry.path == path and entry.stage != 0 then
      if entry.mode != 0x81A4 and entry.mode != 0x81ED then return error(9415,"Resolve regular text files only.") end if
      if mode == 0 or entry.stage == 2 then mode = entry.mode end if
    end if
  end for
  if mode == 0 then return error(9415,"This path is no longer unmerged.") end if
  raw = fs.readAllBytes(full)
  if _text(raw) != expected then return error(9415,"File changed on disk. Reload before staging.") end if
  if changes.hasMarkers(expected) then return error(9415,"Conflict markers remain. Edit the file first.") end if
  oid = objects.write(repo,"blob",idx.normalizedBlob(repo,path,raw))
  result = []
  added = false
  for each entry in state.entries
    if entry.path != path then
      result = result + [entry]
    else if not added then
      result = result + [idx.IndexEntry(path,oid,mode,0,void)]
      added = true
    end if
  end for
  idx.save(repo,result,state)
  return [true,"Staged the resolved file " + path]
end function

/// @internal
function _compare(repo,state,path,full,mode,revision,overlay)
  editable = false
  before = ""
  after = ""
  labels = []
  if mode == "commit" then
    trees = timeline.pair(repo,revision)
    before = _blob(repo,status.findTree(trees[0],path))
    after = _blob(repo,status.findTree(trees[1],path))
    labels = ["Parent",s.substr(revision,0,12)]
  else if mode == "staged" then
    before = _blob(repo,status.findTree(status.headEntries(repo),path))
    after = _blob(repo,idx.find(state,path))
    labels = ["HEAD","Index"]
  else
    editable = fs.isFile(full)
    if typeof(overlay) == "string" then
      after = _text(bytes(overlay))
    else if editable then
      after = _text(fs.readAllBytes(full))
    end if
    if mode == "working" then
      before = _blob(repo,idx.find(state,path))
      labels = ["Index","Working text"]
    else if mode == "conflict" then
      unresolved = false
      for each name in _conflicts(state)
        if name == path then unresolved = true end if
      end for
      if not unresolved or not editable then return error(9415,"Select an unresolved text conflict.") end if
      labels = ["Current","Incoming"]
    else
      return error(9415,"Unknown comparison mode.")
    end if
  end if
  parts = []
  if mode == "conflict" then
    parts = changes.conflicts(after)
    if len(parts[0]) == 0 then return error(9415,"No conflict markers left. Save and mark resolved.") end if
  else
    parts = changes.chunks(before,after)
    if len(parts[0]) == 0 then return error(9415,"No text differences.") end if
  end if
  return [true,path,full,after,parts[0],parts[1],labels,editable]
end function

/// Execute a workbench action with checked paths and an open repository.
/// @param root Project directory inside the worktree.
/// @param args Operation and arguments supplied by the UI.
function request(root,args)
  repo = repository.open(root)
  action = args[0]
  if action == "destination" then return [true,remote.destination(repo,args[1])] end if
  if action == "targets" then return [true,integrate.targets(repo)] end if
  if action == "merge" or action == "rebase" then
    row = args[1]
    return [true,integrate.run(repo,action,row[1],row[2],row[3],row[4])]
  end if
  if action == "branches" then return [true,branches.list(repo)] end if
  if action == "branch" then
    branches.update(repo,args[1],args[2],args[3])
    return [true,"Branch operation complete."]
  end if
  if action == "history" then return [true,timeline.recent(repo,repository.head(repo)[1])] end if
  if action == "files" or action == "conflicts" then
    rows = []
    paths = []
    if action == "files" then paths = timeline.paths(repo,args[1]) else paths = _conflicts(idx.load(repo)) end if
    for each name in paths
      rows = rows + [[name,tx.checked(repo.root,name)]]
    end for
    return [true,rows]
  end if
  file = args[1]
  if action == "compare" then file = args[2] end if
  path = idx.relativePath(repo,file)
  if path == "" then return error(9415,"Select a file inside the repository.") end if
  full = tx.checked(repo.root,path)
  state = idx.load(repo)
  if action == "resolve" then return _resolve(repo,state,path,full,args[2]) end if
  if action == "compare" then return _compare(repo,state,path,full,args[1],args[3],args[4]) end if
  return error(9415,"Unknown Git action.")
end function
