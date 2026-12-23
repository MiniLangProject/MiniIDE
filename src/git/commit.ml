// SPDX-License-Identifier: Apache-2.0

//! Native Git staging reversal, tree creation, and local commits.

package git.commit

import std.bytes as by
import std.fs as fs
import "atomic.ml" as atomic
import "transaction.ml" as tx
import std.string as s
import std.time as time
import "hash.ml" as hash
import "index.ml" as index_api
import "objects.ml" as objects
import "repository.ml" as repo_api
import "status.ml" as status_api

/// One child in a Git tree being created.
struct TreeNode
  /// Entry name within its parent tree.
  name
  /// Whether this node represents a subdirectory.
  directory
  /// Existing index entry for a file.
  entry
end struct

/// Encoded tree record.
struct TreeRecord
  /// Octal mode text.
  mode
  /// Entry name.
  name
  /// Child object ID.
  oid
end struct

/// Commit error code.
const COMMIT_ERR = 9407

/// Build a Git commit error.
/// @param message Diagnostic text.
function commitError(message)
  return error(COMMIT_ERR, message)
end function

/// Parse an octal Git mode from a committed tree.
/// @param text Octal mode string.
function modeNumber(text)
  result = 0
  if typeof(text) != "string" or text == "" then return -1 end if
  for i = 0 to len(text) - 1
    digit = toNumber(text[i])
    if typeof(digit) != "int" or digit < 0 or digit > 7 then return -1 end if
    result = result * 8 + digit
  end for
  return result
end function

/// Render a numeric index mode as Git tree octal text.
/// @param mode Numeric file mode.
function modeText(mode)
  if typeof(mode) != "int" or mode <= 0 then return "" end if
  result = ""
  while mode > 0
    digit = mode % 8
    result = digit + result
    mode = (mode - digit) / 8
  end while
  return result
end function

/// Stage removal of a tracked worktree path.
/// @param repo Open repository.
/// @param path Repository-relative path.
function stageDeletion(repo, path)
  state = index_api.load(repo)
  if typeof(state) == "error" then return state end if
  if typeof(index_api.find(state, path)) != "struct" then return commitError("File is not tracked in the index") end if
  entries = []
  for i = 0 to len(state.entries) - 1
    entry = state.entries[i]
    if entry.path != path then entries = entries + [entry] end if
  end for
  return index_api.save(repo, entries, state)
end function

/// Restore one staged path from HEAD without touching its worktree file.
/// @param repo Open repository.
/// @param path Repository-relative path.
function unstage(repo, path)
  state = index_api.load(repo)
  if typeof(state) == "error" then return state end if
  head = status_api.headEntries(repo)
  if typeof(head) == "error" then return head end if
  previous = status_api.findTree(head, path)
  entries = []
  inserted = false
  replacement = void
  if typeof(previous) == "struct" then
    replacement = index_api.IndexEntry(path, previous.oid, modeNumber(previous.mode), 0, bytes(40, 0))
  end if
  if len(state.entries) > 0 then
    for i = 0 to len(state.entries) - 1
      entry = state.entries[i]
      if entry.path == path then continue end if
      if inserted == false and typeof(replacement) == "struct" and index_api.pathLess(path, entry.path) then
        entries = entries + [replacement]
        inserted = true
      end if
      entries = entries + [entry]
    end for
  end if
  if inserted == false and typeof(replacement) == "struct" then entries = entries + [replacement] end if
  return index_api.save(repo, entries, state)
end function

/// Compare tree child names by Git's directory-aware ordering.
/// @param left First node.
/// @param right Second node.
function nodeLess(left, right)
  leftName = left.name
  rightName = right.name
  if left.directory then leftName = leftName + "/" end if
  if right.directory then rightName = rightName + "/" end if
  return index_api.pathLess(leftName, rightName)
end function

/// Build one tree object from sorted stage-zero index entries.
/// @param repo Open repository.
/// @param entries All staged entries.
/// @param prefix Current directory prefix.
/// @param depth Recursion guard.
function writeTree(repo, entries, prefix = "", depth = 0)
  if depth > 64 then return commitError("Git tree nesting exceeds limit") end if
  nodes = []
  if len(entries) > 0 then
    for i = 0 to len(entries) - 1
      entry = entries[i]
      if s.startsWith(entry.path, prefix) == false then continue end if
      remainder = s.substr(entry.path, len(prefix), len(entry.path) - len(prefix))
      slash = s.indexOf(remainder, "/", 0)
      name = remainder
      directory = false
      if slash >= 0 then name = s.substr(remainder, 0, slash); directory = true end if
      exists = false
      if len(nodes) > 0 then
        for j = 0 to len(nodes) - 1
          if nodes[j].name == name then exists = true; break end if
        end for
      end if
      if exists == false then
        node = TreeNode(name, directory, entry)
        inserted = false
        sorted = []
        if len(nodes) > 0 then
          for j = 0 to len(nodes) - 1
            if inserted == false and nodeLess(node, nodes[j]) then sorted = sorted + [node]; inserted = true end if
            sorted = sorted + [nodes[j]]
          end for
        end if
        if inserted == false then sorted = sorted + [node] end if
        nodes = sorted
      end if
    end for
  end if
  records = []
  total = 0
  oidSize = 20
  if repo.algorithm == "sha256" then oidSize = 32 end if
  if len(nodes) > 0 then
    for i = 0 to len(nodes) - 1
      node = nodes[i]
      oid = node.entry.oid
      mode = modeText(node.entry.mode)
      if node.directory then
        oid = writeTree(repo, entries, prefix + node.name + "/", depth + 1)
        if typeof(oid) == "error" then return oid end if
        mode = "40000"
      end if
      records = records + [TreeRecord(mode, node.name, oid)]
      total = total + len(bytes(mode + " " + node.name + "\0")) + oidSize
    end for
  end if
  data = bytes(total, 0)
  position = 0
  if len(records) > 0 then
    for i = 0 to len(records) - 1
      record = records[i]
      header = bytes(record.mode + " " + record.name + "\0")
      copyBytes(data, position, header, 0, len(header))
      position = position + len(header)
      oid = by.fromHex(record.oid)
      if typeof(oid) != "bytes" or len(oid) != oidSize then return commitError("Tree child has invalid object ID") end if
      copyBytes(data, position, oid, 0, oidSize)
      position = position + oidSize
    end for
  end if
  return objects.write(repo, "tree", data)
end function

/// Reject names that could inject a second commit header.
/// @param value Git identity field.
function validIdentity(value)
  if typeof(value) != "string" or s.trim(value) == "" then return false end if
  if s.indexOf(value, "\n", 0) >= 0 or s.indexOf(value, "\r", 0) >= 0 then return false end if
  if s.indexOf(value, "<", 0) >= 0 or s.indexOf(value, ">", 0) >= 0 then return false end if
  return true
end function

/// Write a ref through a durable lock, checking HEAD has not moved.
/// @param repo Open repository.
/// @param refName Full branch ref.
/// @param oldId Expected old object ID.
/// @param newId New commit ID.
function updateRef(repo, refName, oldId, newId)
#if TARGET_OS == "linux"
  refPath = fs.joinPath(repo.commonDir, refName)
#else
  refPath = fs.joinPath(repo.commonDir, s.replaceAll(refName, "/", "\\"))
#endif
  lockPath = refPath + ".lock"
  file = try(atomic.reserve(lockPath))
  if typeof(file) == "error" then return commitError("Git branch is locked by another process") end if
  if repo_api.resolveRef(repo, refName) != oldId then
    try(atomic.finish(file, bytes(0, 0)))
    fs.delete(lockPath)
    return commitError("Git branch changed while committing")
  end if
  content = bytes(newId + "\n")
  written = try(atomic.finish(file, content))
  if typeof(written) == "error" then
    fs.delete(lockPath)
    return commitError("Could not write Git ref lock")
  end if
  moved = try(atomic.publish(lockPath, refPath, true))
  if typeof(moved) == "error" then fs.delete(lockPath); return moved end if
  return true
end function

/// @internal
function _finishMerge(repo,state,head,mergeData,commitId)
  // Keep the merge in progress if a concurrent edit or lock prevents publishing.
  branchPath = tx.checked(repo.commonDir,head[2],true)
  branchData = void
  if fs.isFile(branchPath) then branchData = fs.readAllBytes(branchPath) end if
  packedPath = tx.checked(repo.commonDir,"packed-refs")
  packedData = void
  if fs.isFile(packedPath) then packedData = fs.readAllBytes(packedPath) end if
  headPath = tx.checked(repo.gitDir,"HEAD")
  headData = fs.readAllBytes(headPath)
  indexPath = tx.checked(repo.gitDir,"index")
  current = fs.readAllBytes(indexPath)
  if by.toHex(hash.digest(current,repo.algorithm)) != state.sourceHash then return commitError("The merge index changed. Retry.") end if
  latest = repo_api.head(repo)
  if latest[1] != head[1] or latest[2] != head[2] then return commitError("HEAD moved while committing.") end if
  updates = [tx.guard(packedPath,packedData),tx.guard(headPath,headData),tx.guard(indexPath,current)]
  for each name in ["MERGE_MSG","MERGE_MODE","AUTO_MERGE"]
    path = tx.checked(repo.gitDir,name)
    if fs.isFile(path) then updates = updates + [tx.change(path,fs.readAllBytes(path),void)] end if
  end for
  updates = updates + [tx.change(tx.checked(repo.gitDir,"MERGE_HEAD"),mergeData,void)]
  return tx.apply(updates + [tx.change(branchPath,branchData,bytes(commitId+"\n"))])
end function

/// @internal
function _identity(repo)
  name = repo_api.configValue(repo, "user", "name")
  email = repo_api.configValue(repo, "user", "email")
  if validIdentity(name) == false or validIdentity(email) == false then return commitError("Set Git user.name and user.email before committing") end if
  now = time.datetime.nowUnixMillisUtc()
  if typeof(now) != "int" then return commitError("Could not read the current time") end if
  seconds = (now - (now % 1000)) / 1000
  return name + " <" + email + "> " + seconds + " +0000"
end function

/// Commit the exact staged index, leaving unstaged edits in the worktree.
/// @param repo Open repository.
/// @param message Commit message.
function create(repo, message)
  if typeof(message) != "string" or s.trim(message) == "" then return commitError("Enter a commit message") end if
  state = index_api.load(repo)
  if typeof(state) == "error" then return state end if
  if len(state.entries) > 0 then
    for i = 0 to len(state.entries) - 1
      if state.entries[i].stage != 0 then return commitError("Resolve merge conflicts before committing") end if
    end for
  end if
  head = repo_api.head(repo)
  if typeof(head) == "error" then return head end if
  if head[2] == "" then return commitError("Commit on detached HEAD is not supported yet") end if
  mergePath = tx.checked(repo.gitDir,"MERGE_HEAD")
  mergeData = void
  extra = ""
  if fs.isFile(mergePath) then
    mergeData = fs.readAllBytes(mergePath)
    for each line in s.split(decode(mergeData,"utf-8"),"\n")
      parent = s.trim(line)
      if parent == "" then continue end if
      if parent == head[1] or objects.read(repo,parent).kind != "commit" then return commitError("Invalid merge parent.") end if
      extra = extra + "parent " + parent + "\n"
    end for
    if extra == "" or head[1] == "" then return commitError("Invalid merge state.") end if
  end if
  treeId = writeTree(repo, state.entries)
  if typeof(treeId) == "error" then return treeId end if
  if head[1] != "" then
    previous = objects.read(repo, head[1])
    if typeof(previous) == "error" then return previous end if
    oldTreeId = status_api.commitTreeId(previous)
    if oldTreeId == treeId and extra == "" then return commitError("The index has no changes to commit") end if
  else
    emptyTree = hash.objectId("tree", bytes(0, 0), repo.algorithm)
    if treeId == emptyTree then return commitError("The index has no changes to commit") end if
  end if
  identity = _identity(repo)
  body = "tree " + treeId + "\n"
  if head[1] != "" then body = body + "parent " + head[1] + "\n" end if
  body = body + extra + "author " + identity + "\ncommitter " + identity + "\n\n" + s.trim(message) + "\n"
  commitId = objects.write(repo, "commit", bytes(body))
  if typeof(commitId) == "error" then return commitId end if
  if typeof(mergeData) == "bytes" then
    _finishMerge(repo,state,head,mergeData,commitId)
    return commitId
  end if
  updated = updateRef(repo, head[2], head[1], commitId)
  if typeof(updated) == "error" then return updated end if
  return commitId
end function
