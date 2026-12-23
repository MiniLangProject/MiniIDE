// SPDX-License-Identifier: Apache-2.0
//! Three-way merges and linear rebases with a single checkout transaction.
package git.integrate

import std.bytes as by
import std.ds.hashmap as hm
import std.ds.queue as queue
import std.fs as fs
import std.string as s
import "branches.ml" as branches
import "changes.ml" as changes
import "checkout.ml" as checkout
import "commit.ml" as commit
import "index.ml" as idx
import "objects.ml" as objects
import "repository.ml" as repository
import "status.ml" as status
import "timeline.ml" as timeline
import "transaction.ml" as tx

/// @internal
function _head(repo)
  head = repository.head(repo)
  if head[1] == "" or head[2] != "refs/heads/"+head[0] or not branches._valid(head[0]) then
    return error(9422,"Check out a local branch with at least one commit first.")
  end if
  return head
end function

/// List candidate branches and record both tips for a stale selection check.
/// @param repo Open worktree.
function targets(repo)
  head = _head(repo)
  packed = branches._bytes(tx.checked(repo.commonDir,"packed-refs"))
  rows = []
  for each prefix in ["refs/heads/","refs/remotes/origin/"]
    refs = branches._refs(repo,packed,prefix)
    for each name in refs.keysArray()
      ref = prefix+name
      if ref == head[2] then continue end if
      oid = refs.get(name)
      info = timeline.revision(repo,oid)
      label = "Local   "+name
      if prefix != "refs/heads/" then label = "Remote   origin/"+name end if
      rows = rows + [[label+"   "+info.label,ref,oid,head[2],head[1]]]
    end for
  end for
  return rows
end function

/// @internal
function _base(repo,left,right)
  // Paint ancestors from either side. For linear histories the first
  // intersection suffices. For merges reject ambiguous criss-cross bases.
  colors = hm.HashMap.new()
  parents = hm.HashMap.new()
  pending = queue.Queue.new()
  pending.enqueue([left,1])
  pending.enqueue([right,2])
  linear = true
  common = hm.HashMap.new()
  while not pending.isEmpty()
    pair = pending.dequeue()
    oid = pair[0]
    flag = pair[1]
    prior = colors.getOr(oid,0)
    if (prior & flag) != 0 then continue end if
    colors.set(oid,prior | flag)
    if prior != 0 then
      if linear or oid == left or oid == right then return oid end if
      common.set(oid,true)
    else
      if colors.size > 10000 then return error(9422,"Merge base search exceeds 10000 commits.") end if
      history = timeline.revision(repo,oid).parents
      if len(history) > 1 then linear = false end if
      parents.set(oid,history)
    end if
    for each parent in parents.get(oid)
      pending.enqueue([parent,flag])
    end for
  end while
  // Every parent of a common commit is also common and cannot be a best base.
  for each oid in common.keysArray()
    for each parent in parents.get(oid)
      common.remove(parent)
    end for
  end for
  roots = common.keysArray()
  if len(roots) == 0 then return error(9422,"These branches have no common ancestor.") end if
  if len(roots) > 1 then return error(9422,"This history has multiple merge bases.") end if
  return roots[0]
end function

/// @internal
function _conflict(path)
  return error(9422,"Conflict in "+path+". No branch, index or working file was changed.")
end function

/// @internal
function _text(repo,entry)
  obj = objects.read(repo,entry.oid)
  if obj.kind != "blob" or len(obj.data) > 1048576 then return _conflict(entry.path) end if
  if len(obj.data) == 0 then return "" end if
  text = try(decode(obj.data,"utf-8"))
  if typeof(text) != "string" or not by.equals(bytes(text),obj.data) or s.contains(text,"\0") then return _conflict(entry.path) end if
  return text
end function

/// @internal
function _hunks(base,text)
  parts = []
  for each chunk in changes.chunks(base,text)[0]
    first = chunk[3]-1
    last = first+len(changes._lines(chunk[1]))
    parts = parts + [[first,last,chunk[2]]]
  end for
  return parts
end function

/// @internal
function _combine(base,left,right,path)
  // Work in base line coordinates so earlier insertions cannot shift later
  // edits. Equal overlapping hunks are emitted once. Keep original line ends.
  lines = changes._lines(base)
  a = _hunks(base,left)
  b = _hunks(base,right)
  i = 0
  j = 0
  pos = 0
  output = []
  while i < len(a) or j < len(b)
    edit = void
    if j >= len(b) or (i < len(a) and a[i][0] < b[j][0]) then
      edit = a[i]
      i = i+1
    else
      edit = b[j]
      if i < len(a) and a[i][0] == edit[0] then
        if a[i][1] != edit[1] or a[i][2] != edit[2] then return _conflict(path) end if
        i = i+1
      end if
      j = j+1
    end if
    if edit[0] < pos then return _conflict(path) end if
    // Removing the final newline on one side and appending on the other
    // would otherwise glue two unrelated lines together.
    if edit[0] == pos and len(output) > 0 then
      previous = output[len(output)-1]
      if previous != "" and not s.endsWith(previous,"\n") then return _conflict(path) end if
    end if
    output = output + [changes._part(lines,pos,edit[0]),edit[2]]
    pos = edit[1]
  end while
  return s.join(output,"") + changes._part(lines,pos,len(lines))
end function

/// @internal
function _same(a,b)
  if a is void then return b is void end if
  return typeof(b) == "struct" and a.oid == b.oid and a.mode == b.mode
end function

/// @internal
function _select(repo,path,base,left,right)
  if _same(left,right) or _same(base,right) then return left end if
  if _same(base,left) then return right end if
  // Differing simultaneous additions, delete/modify and rename/modify.
  if base is void or left is void or right is void then return _conflict(path) end if
  mode = left.mode
  if mode == base.mode then mode = right.mode end if
  oid = left.oid
  if oid == base.oid then
    oid = right.oid
  else if right.oid != base.oid and right.oid != left.oid then
    merged = _combine(_text(repo,base),_text(repo,left),_text(repo,right),path)
    oid = objects.write(repo,"blob",bytes(merged))
  end if
  return status.TreeEntry(path,oid,mode)
end function

/// @internal
function _files(repo,tree,paths)
  files = hm.HashMap.new()
  for each entry in status.treeEntries(repo,tree)
    if entry.mode != "100644" and entry.mode != "100755" then return error(9422,"Only regular files are supported: "+entry.path) end if
    if files.has(entry.path) then return error(9422,"Duplicate file in tree: "+entry.path) end if
    for each part in s.split(entry.path,"/")
      if not tx.valid(part) then return error(9422,"Unsafe tree entry: "+entry.path) end if
    end for
    paths.set(entry.path,true)
    files.set(entry.path,entry)
  end for
  return files
end function

/// @internal
function _tree(repo,baseTree,leftTree,rightTree)
  paths = hm.HashMap.new()
  base = _files(repo,baseTree,paths)
  left = _files(repo,leftTree,paths)
  right = _files(repo,rightTree,paths)
  result = []
  names = hm.HashMap.new()
  for each path in paths.keysArray()
    chosen = _select(repo,path,base.getOr(path,void),left.getOr(path,void),right.getOr(path,void))
    if chosen is void then continue end if
    names.set(path,true)
    result = result + [idx.IndexEntry(path,chosen.oid,commit.modeNumber(chosen.mode),0,void)]
  end for
  // Never let tree construction silently coalesce a file and directory.
  for each entry in result
    offset = s.indexOf(entry.path,"/",0)
    while offset >= 0
      if names.has(s.substr(entry.path,0,offset)) then return _conflict(entry.path) end if
      offset = s.indexOf(entry.path,"/",offset+1)
    end while
  end for
  return commit.writeTree(repo,result)
end function

/// @internal
function _replay(repo,original,tree,parent,identity)
  data = objects.read(repo,original).data
  raw = decode(data,"utf-8")
  cut = s.indexOf(raw,"\n\n",0)
  if cut < 0 or not by.equals(data,bytes(raw)) then return error(9422,"Expected a UTF-8 commit.") end if
  author = ""
  for each line in s.split(s.substr(raw,0,cut),"\n")
    if s.startsWith(line,"author ") then author = line; continue end if
    if s.startsWith(line,"tree ") or s.startsWith(line,"parent ") or s.startsWith(line,"committer ") then continue end if
    if s.toLowerAscii(line) == "encoding utf-8" then continue end if
    return error(9422,"Cannot replay a signed commit or unsupported commit headers.")
  end for
  if author == "" then return error(9422,"Missing original commit author.") end if
  body = "tree "+tree+"\nparent "+parent+"\n"+author+"\ncommitter "+identity+s.substr(raw,cut,len(raw)-cut)
  return objects.write(repo,"commit",bytes(body))
end function

/// @internal
function _rebase(repo,base,tip,target)
  chain = []
  oid = tip
  while oid != base
    if len(chain) >= 500 then return error(9422,"Rebase exceeds the limit of 500 local commits.") end if
    info = timeline.revision(repo,oid)
    if len(info.parents) != 1 then return error(9422,"Rebase requires a linear local history. Use Merge instead.") end if
    chain = chain + [[oid,info.tree]]
    oid = info.parents[0]
  end while
  identity = commit._identity(repo)
  source = timeline.revision(repo,base).tree
  dest = timeline.revision(repo,target).tree
  parent = target
  count = 0
  i = len(chain)-1
  while i >= 0
    original = chain[i]
    tree = _tree(repo,source,dest,original[1])
    // Keep deliberate empty commits but omit already applied patches.
    if tree != dest or original[1] == source then
      parent = _replay(repo,original[0],tree,parent,identity)
      count = count+1
    end if
    source = original[1]
    dest = tree
    i = i-1
  end while
  return [parent,"Rebase complete. Replayed "+count+" of "+len(chain)+" commits."]
end function

/// @internal
function _result(repo,action,tip,ref,target)
  base = _base(repo,tip,target)
  if base == target then return [tip,"Already up to date."] end if
  if base == tip then return [target,"Fast-forwarded to "+s.substr(target,0,10)+"."] end if
  if action == "rebase" then return _rebase(repo,base,tip,target) end if
  tree = _tree(repo,timeline.revision(repo,base).tree,timeline.revision(repo,tip).tree,timeline.revision(repo,target).tree)
  identity = commit._identity(repo)
  body = "tree "+tree+"\nparent "+tip+"\nparent "+target+"\nauthor "+identity+"\ncommitter "+identity+"\n\nMerge "+ref+"\n"
  oid = objects.write(repo,"commit",bytes(body))
  return [oid,"Merge committed as "+s.substr(oid,0,10)+"."]
end function

/// Merge or rebase a clean local branch onto a confirmed local or origin tip.
/// @param repo Open worktree.
/// @param action Operation name, merge or rebase.
/// @param ref Selected full ref.
/// @param target Expected selected commit.
/// @param currentRef Expected checked-out ref.
/// @param currentOid Expected checked-out commit.
function run(repo,action,ref,target,currentRef = "",currentOid = "")
  if action != "merge" and action != "rebase" then return error(9422,"Unknown integration operation.") end if
  headPath = tx.checked(repo.gitDir,"HEAD")
  headData = fs.readAllBytes(headPath)
  head = _head(repo)
  if (currentRef != "" and currentRef != head[2]) or (currentOid != "" and currentOid != head[1]) then
    return error(9422,"The current branch changed during review.")
  end if
  prefix = "refs/heads/"
  if s.startsWith(ref,"refs/remotes/origin/") then prefix = "refs/remotes/origin/" end if
  if ref == head[2] or not s.startsWith(ref,prefix) or not branches._valid(s.substr(ref,len(prefix),len(ref)-len(prefix))) then
    return error(9422,"Select a different branch.")
  end if
  packedPath = tx.checked(repo.commonDir,"packed-refs")
  packed = branches._bytes(packedPath)
  currentPath = tx.checked(repo.commonDir,head[2],true)
  before = branches._bytes(currentPath)
  selectedPath = tx.checked(repo.commonDir,ref,true)
  selected = branches._bytes(selectedPath)
  oldPath = tx.checked(repo.gitDir,"ORIG_HEAD")
  old = branches._bytes(oldPath)
  latest = _head(repo)
  if latest[1] != head[1] or latest[2] != head[2] or target == "" or repository.resolveRef(repo,ref) != target then
    return error(9422,"A branch changed during review. Select it again.")
  end if
  state = idx.load(repo)
  updates = [tx.guard(packedPath,packed),tx.guard(headPath,headData),tx.guard(selectedPath,selected)]
  next = _result(repo,action,head[1],ref,target)
  updates = updates + checkout.plan(repo,state,next[0])
  if next[0] == head[1] then return next[1] end if
  updates = updates + [tx.change(oldPath,old,bytes(head[1]+"\n")),tx.change(currentPath,before,bytes(next[0]+"\n"))]
  tx.apply(updates)
  return next[1]
end function
