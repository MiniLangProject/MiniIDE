// SPDX-License-Identifier: Apache-2.0
//! Commit graph traversal and changed paths for the interactive history view.
package git.timeline

import std.ds.hashmap as hm
import std.string as s
import std.time as time
import "objects.ml" as objects
import "status.ml" as status

/// @internal
struct Revision
  tree, parents, label, seconds,
end struct

/// Read commit metadata including all merge parents.
/// @param repo Open repository.
/// @param oid Commit object ID.
function revision(repo, oid)
  obj = objects.read(repo,oid)
  tree = status.commitTreeId(obj)
  if tree == "" then return error(9412, "Expected a commit with a tree.") end if
  parents = []
  title = ""
  author = ""
  stamp = 0
  date = ""
  message = false
  for each line in s.split(decode(obj.data,"utf-8"),"\n")
    if message then title = line; break end if
    if line == "" then message = true end if
    if s.startsWith(line,"parent ") then parents = parents + [s.substr(line,7,len(line)-7)] end if
    if s.startsWith(line,"author ") then
      identity = s.substr(line,7,len(line)-7)
      author = s.trim(s.split(identity,"<")[0])
      words = s.split(identity," ")
      if len(words) >= 3 then
        stamp = toNumber(words[len(words)-2])
        if typeof(stamp) != "int" then stamp = 0 end if
        if stamp > 0 and stamp < 253402300800 then
          dt = time.datetime.fromUnixMillis(stamp * 1000)
          date = s.substr(time.datetimeToString(dt),0,10)
        end if
      end if
    end if
  end for
  return Revision(tree,parents,s.substr(oid,0,10) + "   " + date + "   " + author + "   " + title,stamp)
end function

/// Traverse both sides of merges, preferring the newest available commit.
/// @param repo Open repository.
/// @param oid Start commit ID.
function recent(repo, oid)
  rows = []
  if oid == "" then return rows end if
  seen = hm.HashMap.new()
  queue = [[oid,revision(repo,oid)]]
  seen.set(oid,true)
  while len(queue) > 0 and len(rows) < 100
    chosen = 0
    for i = 0 to len(queue)-1
      if queue[i][1].seconds > queue[chosen][1].seconds then chosen = i end if
    end for
    current = queue[chosen]
    rows = rows + [[current[1].label,current[0]]]
    rest = []
    for i = 0 to len(queue)-1
      if i != chosen then rest = rest + [queue[i]] end if
    end for
    for each parent in current[1].parents
      if not seen.has(parent) then
        seen.set(parent,true)
        prev = try(revision(repo,parent))
        if typeof(prev) == "struct" then rest = rest + [[parent,prev]] end if
      end if
    end for
    queue = rest
  end while
  return rows
end function

/// Check reachability before deleting a local branch.
/// @param repo Open repository.
/// @param start Current branch tip.
/// @param wanted Tip of the branch to be deleted.
function merged(repo,start,wanted)
  seen = hm.HashMap.new()
  pending = [start]
  i = 0
  while i < len(pending)
    oid = pending[i]
    if oid == wanted then return true end if
    i = i+1
    if i > 10000 then return error(9412, "Ancestry check exceeded 10000 commits.") end if
    for each parent in revision(repo,oid).parents
      if not seen.has(parent) then
        seen.set(parent,true)
        pending = pending + [parent]
      end if
    end for
  end while
  return false
end function

/// Load a commit and its first parent's file tree.
/// @param repo Open repository.
/// @param oid Commit shown in the history browser.
function pair(repo,oid)
  current = revision(repo,oid)
  old = []
  if len(current.parents) > 0 then old = status.treeEntries(repo,revision(repo,current.parents[0]).tree) end if
  return [old,status.treeEntries(repo,current.tree)]
end function

/// List all added, removed and modified paths in a commit.
/// @param repo Open repository.
/// @param oid Selected commit ID.
function paths(repo, oid)
  trees = pair(repo,oid)
  rows = []
  before = hm.HashMap.new()
  for each entry in trees[0]
    before.set(entry.path,entry)
  end for
  for each entry in trees[1]
    prior = before.getOr(entry.path,void)
    if prior is void or prior.oid != entry.oid or prior.mode != entry.mode then rows = rows + [entry.path] end if
    before.remove(entry.path)
  end for
  return rows + before.keysArray()
end function
