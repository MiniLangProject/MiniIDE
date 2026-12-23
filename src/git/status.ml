// SPDX-License-Identifier: Apache-2.0

//! Compare Git HEAD, the staging index, and the MiniIDE worktree.

package git.status

import std.bytes as by
import std.fs as fs
import std.string as s
import "hash.ml" as hash
import "index.ml" as index_api
import "objects.ml" as objects
import "repository.ml" as repo_api

/// A path in the committed tree.
struct TreeEntry
  /// Repository relative path.
  path
  /// Committed object ID.
  oid
  /// Git file mode.
  mode
end struct

/// Git status for one repository path.
struct Change
  /// Repository relative path.
  path
  /// Staged A, M, D, or blank.
  staged
  /// Worktree M, D, or blank.
  working
  /// Whether this path is untracked.
  untracked
end struct

/// Ignore rule scoped to one directory.
struct IgnoreRule
  /// Repository relative directory prefix.
  base
  /// Gitignore glob pattern.
  pattern
  /// Whether the rule re-includes a path.
  negative
  /// Whether the rule matches directories only.
  directoryOnly
end struct

/// Status error code.
const STATUS_ERR = 9405

/// Return an error from Git status traversal.
/// @param message Diagnostic text.
function statusError(message)
  return error(STATUS_ERR, message)
end function

/// Parse the tree ID from an uncompressed commit object.
/// @param commit Commit object.
function commitTreeId(commit)
  if typeof(commit) != "struct" or commit.kind != "commit" then return "" end if
  source = decode(commit.data, "utf-8")
  if typeof(source) != "string" then return "" end if
  lines = s.split(source, "\n")
  if len(lines) <= 0 or s.startsWith(lines[0], "tree ") == false then return "" end if
  return s.trim(s.substr(lines[0], 5, len(lines[0]) - 5))
end function

/// Recursively decode a Git tree into complete paths.
/// @param repo Open repository.
/// @param oid Tree object ID.
/// @param prefix Directory prefix.
/// @param depth Recursion guard.
function treeEntries(repo, oid, prefix = "", depth = 0)
  if depth > 64 then return statusError("Git tree nesting exceeds limit") end if
  tree = objects.read(repo, oid)
  if typeof(tree) == "error" then return tree end if
  if tree.kind != "tree" then return statusError("Expected a Git tree") end if
  data = tree.data
  oidSize = 20
  if repo.algorithm == "sha256" then oidSize = 32 end if
  entries = []
  position = 0
  while position < len(data)
    modeStart = position
    while position < len(data) and data[position] != 32 position = position + 1 end while
    if position >= len(data) then return statusError("Malformed Git tree mode") end if
    modeText = decode(slice(data, modeStart, position - modeStart), "utf-8")
    mode = toNumber(modeText)
    position = position + 1
    nameStart = position
    while position < len(data) and data[position] != 0 position = position + 1 end while
    if position + oidSize > len(data) or typeof(mode) != "int" then return statusError("Malformed Git tree entry") end if
    name = decode(slice(data, nameStart, position - nameStart), "utf-8")
    if typeof(name) != "string" or name == "" then return statusError("Malformed Git tree path") end if
    position = position + 1
    childId = by.toHex(slice(data, position, oidSize))
    position = position + oidSize
    path = prefix + name
    if modeText == "40000" then
      children = treeEntries(repo, childId, path + "/", depth + 1)
      if typeof(children) == "error" then return children end if
      if len(children) > 0 then entries = entries + children end if
    else
      entries = entries + [TreeEntry(path, childId, modeText)]
    end if
  end while
  return entries
end function

/// Return the complete file tree at HEAD, or an empty tree for an unborn branch.
/// @param repo Open repository.
function headEntries(repo)
  head = repo_api.head(repo)
  if typeof(head) == "error" then return head end if
  if head[1] == "" then return [] end if
  commit = objects.read(repo, head[1])
  if typeof(commit) == "error" then return commit end if
  oid = commitTreeId(commit)
  if oid == "" then return statusError("Git HEAD has no tree") end if
  return treeEntries(repo, oid)
end function

/// Find one path in a committed tree.
/// @param entries Committed paths.
/// @param path Repository relative path.
function findTree(entries, path)
  if typeof(entries) != "array" or len(entries) <= 0 then return void end if
  for i = 0 to len(entries) - 1
    if entries[i].path == path then return entries[i] end if
  end for
  return void
end function

/// Match a Gitignore glob against slash-separated relative paths.
/// @param pattern Pattern bytes.
/// @param pi Current pattern position.
/// @param path Candidate path.
/// @param si Current candidate position.
function glob(pattern, pi, path, si)
  if pi >= len(pattern) then return si >= len(path) end if
  token = pattern[pi]
  if token == "*" then
    doubleStar = pi + 1 < len(pattern) and pattern[pi + 1] == "*"
    next = pi + 1
    if doubleStar then next = pi + 2 end if
    if doubleStar and next < len(pattern) and pattern[next] == "/" then
      if glob(pattern, next + 1, path, si) then return true end if
    end if
    if glob(pattern, next, path, si) then return true end if
    cursor = si
    while cursor < len(path) and (doubleStar or path[cursor] != "/")
      cursor = cursor + 1
      if glob(pattern, next, path, cursor) then return true end if
    end while
    return false
  end if
  if si >= len(path) then return false end if
  if token == "?" then
    if path[si] == "/" then return false end if
    return glob(pattern, pi + 1, path, si + 1)
  end if
  if token != path[si] then return false end if
  return glob(pattern, pi + 1, path, si + 1)
end function

/// Read ignore rules from a .gitignore or info/exclude file.
/// @param source Absolute rule file.
/// @param base Repository-relative directory prefix.
function readRules(source, base)
  if fs.isFile(source) == false then return [] end if
  text = fs.readAllText(source)
  if typeof(text) != "string" then return [] end if
  result = []
  rows = s.split(s.replaceAll(text, "\r\n", "\n"), "\n")
  for i = 0 to len(rows) - 1
    line = s.trim(rows[i])
    if line == "" or s.startsWith(line, "#") then continue end if
    negative = false
    if s.startsWith(line, "!") then negative = true; line = s.substr(line, 1, len(line) - 1) end if
    directoryOnly = s.endsWith(line, "/")
    if directoryOnly then line = s.substr(line, 0, len(line) - 1) end if
    if s.startsWith(line, "/") then line = s.substr(line, 1, len(line) - 1) end if
    if line != "" then result = result + [IgnoreRule(base, line, negative, directoryOnly)] end if
  end for
  return result
end function

/// Evaluate scoped ignore rules in their original order.
/// @param rules Active rules.
/// @param path Repository relative path.
/// @param directory Whether candidate is a directory.
function ignored(rules, path, directory)
  result = false
  if len(rules) <= 0 then return false end if
  for i = 0 to len(rules) - 1
    rule = rules[i]
    if rule.directoryOnly and directory == false then continue end if
    if s.startsWith(path, rule.base) == false then continue end if
    relative = s.substr(path, len(rule.base), len(path) - len(rule.base))
    matched = false
    if s.indexOf(rule.pattern, "/", 0) >= 0 then
      matched = glob(rule.pattern, 0, relative, 0)
    else
      segments = s.split(relative, "/")
      for j = 0 to len(segments) - 1
        if glob(rule.pattern, 0, segments[j], 0) then matched = true; break end if
      end for
    end if
    if matched then result = rule.negative == false end if
  end for
  return result
end function

/// Enumerate visible worktree files with nested .gitignore rules.
/// @param repo Open repository.
/// @param directory Absolute directory.
/// @param prefix Repository-relative prefix.
/// @param inherited Parent ignore rules.
/// @param depth Directory nesting limit.
function workFiles(repo, directory, prefix = "", inherited = [], depth = 0)
  if depth > 64 then return statusError("Git worktree nesting exceeds limit") end if
  rules = inherited + readRules(fs.joinPath(directory, ".gitignore"), prefix)
  names = fs.listDir(directory)
  if typeof(names) != "array" then return statusError("Could not scan Git worktree") end if
  result = []
  if len(names) <= 0 then return result end if
  for i = 0 to len(names) - 1
    name = names[i]
    if name == ".git" then continue end if
    path = prefix + name
    absolute = fs.joinPath(directory, name)
    isDirectory = fs.isDir(absolute)
    if ignored(rules, path, isDirectory) then continue end if
    if isDirectory then
      if fs.exists(fs.joinPath(absolute, ".git")) then continue end if
      children = workFiles(repo, absolute, path + "/", rules, depth + 1)
      if typeof(children) == "error" then return children end if
      if len(children) > 0 then result = result + children end if
    else
      result = result + [path]
    end if
  end for
  return result
end function

/// Report staged, working, and untracked changes in the current repository.
/// @param repo Open repository.
function changes(repo)
  index = index_api.load(repo)
  if typeof(index) == "error" then return index end if
  head = headEntries(repo)
  if typeof(head) == "error" then return head end if
  result = []
  if len(index.entries) > 0 then
    for i = 0 to len(index.entries) - 1
      entry = index.entries[i]
      if entry.stage != 0 then
        result = result + [Change(entry.path, "U", "U", false)]
        continue
      end if
      previous = findTree(head, entry.path)
      staged = ""
      if typeof(previous) != "struct" then
        staged = "A"
      else
        if previous.oid != entry.oid then staged = "M" end if
      end if
      working = ""
#if TARGET_OS == "linux"
      path = fs.joinPath(repo.root, entry.path)
#else
      path = fs.joinPath(repo.root, s.replaceAll(entry.path, "/", "\\"))
#endif
      if fs.isFile(path) == false then
        working = "D"
      else
        bytesOnDisk = fs.readAllBytes(path)
        if typeof(bytesOnDisk) != "bytes" then return statusError("Could not read tracked file: " + entry.path) end if
        bytesOnDisk = index_api.normalizedBlob(repo, entry.path, bytesOnDisk)
        actual = hash.objectId("blob", bytesOnDisk, repo.algorithm)
        if actual != entry.oid then working = "M" end if
      end if
      if staged != "" or working != "" then result = result + [Change(entry.path, staged, working, false)] end if
    end for
  end if
  if len(head) > 0 then
    for i = 0 to len(head) - 1
      entry = head[i]
      if typeof(index_api.find(index, entry.path)) != "struct" then result = result + [Change(entry.path, "D", "", false)] end if
    end for
  end if
  excludes = readRules(fs.joinPath(fs.joinPath(repo.commonDir, "info"), "exclude"), "")
  files = workFiles(repo, repo.root, "", excludes)
  if typeof(files) == "error" then return files end if
  if len(files) > 0 then
    for i = 0 to len(files) - 1
      path = files[i]
      if typeof(index_api.find(index, path)) != "struct" then result = result + [Change(path, "", "", true)] end if
    end for
  end if
  sorted = []
  if len(result) > 0 then
    for i = 0 to len(result) - 1
      item = result[i]
      inserted = false
      next = []
      if len(sorted) > 0 then
        for j = 0 to len(sorted) - 1
          before = item.untracked == false and sorted[j].untracked
          if item.untracked == sorted[j].untracked then before = index_api.pathLess(item.path, sorted[j].path) end if
          if inserted == false and before then
            next = next + [item]
            inserted = true
          end if
          next = next + [sorted[j]]
        end for
      end if
      if inserted == false then next = next + [item] end if
      sorted = next
    end for
  end if
  return sorted
end function
