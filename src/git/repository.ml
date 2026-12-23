// SPDX-License-Identifier: Apache-2.0

//! Discover a Git worktree and resolve its native repository metadata.

package git.repository

import std.fs as fs
import std.string as s
import std.process as proc

#if TARGET_OS == "linux"
/// @internal
extern function ide_absolute(path as cstr) from "$ORIGIN/libminiide.so" returns cstr
#else
/// Resolve a Windows path without invoking an external command.
/// @internal
extern function GetFullPathNameW(path as wstr, capacity as u32, result as buffer, filePart as ptr) from "kernel32.dll" symbol "GetFullPathNameW" returns u32
#endif

/// Repository metadata required by the Git object store.
struct Repository
  /// Worktree root containing the project.
  root
  /// Per-worktree Git metadata directory.
  gitDir
  /// Shared Git metadata directory for linked worktrees.
  commonDir
  /// Object algorithm: sha1 or sha256.
  algorithm
end struct

/// Repository error code.
const REPO_ERR = 9402

/// Normalize a path to an absolute Windows path.
/// @param path Input path.
function absolute(path)
  if typeof(path) != "string" or path == "" then return "" end if
#if TARGET_OS == "linux"
  return ide_absolute(path)
#else
  buffer = bytes(8192, 0)
  count = GetFullPathNameW(path, 4096, buffer, 0)
  if count <= 0 or count >= 4096 then return "" end if
  return decode16Z(buffer)
#endif
end function

/// Return a path relative to a base directory or preserve an absolute path.
/// @param base Base directory.
/// @param target Relative or absolute target.
function resolve(base, target)
  if typeof(target) != "string" or target == "" then return "" end if
  if s.startsWith(target, "/") then return absolute(target) end if
  if len(target) >= 2 and target[1] == ":" then return absolute(target) end if
  if s.startsWith(target, "\\\\") then return absolute(target) end if
  return absolute(fs.joinPath(base, target))
end function

/// Parse the object algorithm from repository config.
/// @param commonDir Shared Git directory.
function objectAlgorithm(commonDir)
  config = fs.readAllText(fs.joinPath(commonDir, "config"))
  if typeof(config) != "string" then return "sha1" end if
  section = ""
  rows = s.split(s.replaceAll(config, "\r\n", "\n"), "\n")
  if len(rows) > 0 then
    for i = 0 to len(rows) - 1
      row = s.toLowerAscii(s.trim(rows[i]))
      if s.startsWith(row, "[") then section = row end if
      if section == "[extensions]" then
        equals = s.indexOf(row, "=", 0)
        if equals >= 0 and s.trim(s.substr(row, 0, equals)) == "objectformat" then
          return s.trim(s.substr(row, equals + 1, len(row) - equals - 1))
        end if
      end if
    end for
  end if
  return "sha1"
end function

/// Read a simple key from one Git configuration file.
/// @param path Config file path.
/// @param requestedSection Section name without brackets.
/// @param requestedKey Key name.
function configFileValue(path, requestedSection, requestedKey)
  if fs.isFile(path) == false then return void end if
  content = fs.readAllText(path)
  if typeof(content) != "string" then return void end if
  rows = s.split(s.replaceAll(content, "\r\n", "\n"), "\n")
  section = ""
  found = void
  for i = 0 to len(rows) - 1
    line = s.trim(rows[i])
    if s.startsWith(line, "[") then
      section = s.toLowerAscii(s.trim(s.substr(line, 1, len(line) - 2)))
    else if section == requestedSection then
      equals = s.indexOf(line, "=", 0)
      if equals >= 0 and s.toLowerAscii(s.trim(s.substr(line, 0, equals))) == requestedKey then
        found = s.trim(s.substr(line, equals + 1, len(line) - equals - 1))
      end if
    end if
  end for
  return found
end function

/// Resolve a Git setting through system, user, repository, and worktree files.
/// @param repo Open repository.
/// @param section Lowercase section name.
/// @param key Lowercase setting name.
function configValue(repo, section, key)
  value = void
  systemPath = proc.environment("GIT_CONFIG_SYSTEM")
  if typeof(systemPath) != "string" or systemPath == "" then
#if TARGET_OS == "linux"
    systemPath = "/etc/gitconfig"
#else
    programFiles = proc.environment("ProgramFiles")
    if typeof(programFiles) == "string" then systemPath = fs.joinPath(programFiles, "Git\\etc\\gitconfig") end if
#endif
  end if
  if typeof(systemPath) == "string" then value = configFileValue(systemPath, section, key) end if
#if TARGET_OS == "linux"
  profile = proc.environment("HOME")
#else
  profile = proc.environment("USERPROFILE")
#endif
  if typeof(profile) == "string" then
    localValue = configFileValue(fs.joinPath(profile, ".gitconfig"), section, key)
    if typeof(localValue) == "string" then value = localValue end if
  end if
  localValue = configFileValue(fs.joinPath(repo.commonDir, "config"), section, key)
  if typeof(localValue) == "string" then value = localValue end if
  localValue = configFileValue(fs.joinPath(repo.gitDir, "config.worktree"), section, key)
  if typeof(localValue) == "string" then value = localValue end if
  return value
end function

/// Find the enclosing Git worktree, including gitfiles and linked worktrees.
/// @param start Project folder or file inside a repository.
function open(start)
  cursor = absolute(start)
  if cursor == "" then return error(REPO_ERR, "Invalid project path") end if
  if fs.isFile(cursor) then cursor = absolute(fs.joinPath(cursor, "..")) end if
  for depth = 0 to 63
    marker = fs.joinPath(cursor, ".git")
    gitDir = ""
    if fs.isDir(marker) then gitDir = absolute(marker) end if
    if fs.isFile(marker) then
      gitfile = fs.readAllText(marker)
      if typeof(gitfile) != "string" or s.startsWith(gitfile, "gitdir: ") == false then return error(REPO_ERR, "Invalid .git file") end if
      line = s.split(s.replaceAll(gitfile, "\r\n", "\n"), "\n")[0]
      gitDir = resolve(cursor, s.trim(s.substr(line, 8, len(line) - 8)))
    end if
    if gitDir != "" then
      if fs.isDir(gitDir) == false then return error(REPO_ERR, "Git metadata directory is missing") end if
      commonDir = gitDir
      commonFile = fs.joinPath(gitDir, "commondir")
      if fs.isFile(commonFile) then
        content = fs.readAllText(commonFile)
        if typeof(content) != "string" then return error(REPO_ERR, "Could not read Git commondir") end if
        commonDir = resolve(gitDir, s.trim(content))
      end if
      algorithm = objectAlgorithm(commonDir)
      if algorithm != "sha1" and algorithm != "sha256" then return error(REPO_ERR, "Unsupported Git object format: " + algorithm) end if
      return Repository(cursor, gitDir, commonDir, algorithm)
    end if
    parent = absolute(fs.joinPath(cursor, ".."))
    if parent == "" or s.toLowerAscii(parent) == s.toLowerAscii(cursor) then break end if
    cursor = parent
  end for
  return error(REPO_ERR, "No Git repository contains this project")
end function

/// Resolve a ref from loose refs or packed-refs.
/// @param repo Open repository.
/// @param name Full ref name such as refs/heads/main.
function resolveRef(repo, name)
  if typeof(repo) != "struct" or typeof(name) != "string" or s.startsWith(name, "refs/") == false then return "" end if
  if s.indexOf(name, "..", 0) >= 0 or s.indexOf(name, "\\", 0) >= 0 then return "" end if
  for i = 0 to 1
    base = repo.gitDir
    if i == 1 then base = repo.commonDir end if
#if TARGET_OS == "linux"
    path = fs.joinPath(base, name)
#else
    path = fs.joinPath(base, s.replaceAll(name, "/", "\\"))
#endif
    if fs.isFile(path) then
      content = fs.readAllText(path)
      if typeof(content) == "string" then return s.trim(content) end if
    end if
  end for
  packedPath = fs.joinPath(repo.commonDir, "packed-refs")
  if fs.isFile(packedPath) == false then return "" end if
  packed = fs.readAllText(packedPath)
  if typeof(packed) != "string" then return "" end if
  rows = s.split(s.replaceAll(packed, "\r\n", "\n"), "\n")
  for i = 0 to len(rows) - 1
    row = rows[i]
    if s.endsWith(row, " " + name) then
      space = s.indexOf(row, " ", 0)
      if space > 0 then return s.substr(row, 0, space) end if
    end if
  end for
  return ""
end function

/// Return the current branch name and commit ID; detached HEAD has no branch.
/// @param repo Open repository.
function head(repo)
  content = fs.readAllText(fs.joinPath(repo.gitDir, "HEAD"))
  if typeof(content) != "string" then return error(REPO_ERR, "Could not read Git HEAD") end if
  value = s.trim(content)
  if s.startsWith(value, "ref: ") then
    name = s.trim(s.substr(value, 5, len(value) - 5))
    branch = name
    if s.startsWith(name, "refs/heads/") then branch = s.substr(name, 11, len(name) - 11) end if
    return [branch, resolveRef(repo, name), name]
  end if
  return ["(detached)", value, ""]
end function
