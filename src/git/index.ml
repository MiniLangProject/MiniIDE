// SPDX-License-Identifier: Apache-2.0

//! Git index version two and three with checked, atomic staging updates.

package git.index

import std.bytes as by
import std.fs as fs
import std.string as s
import "atomic.ml" as atomic
import "hash.ml" as hash
import "objects.ml" as objects
import "repository.ml" as repo_api

/// One tracked path in the Git staging index.
struct IndexEntry
  /// Repository relative UTF-8 path.
  path
  /// Hex object ID.
  oid
  /// Git file mode.
  mode
  /// Merge stage 0 through 3.
  stage
  /// Stat fields retained from the existing index.
  stat
end struct

/// Parsed Git staging index.
struct IndexState
  /// Index version.
  version
  /// Sorted entries.
  entries
  /// Digest of the source index bytes for concurrent-update detection.
  sourceHash
end struct

/// Index error code.
const INDEX_ERR = 9404

/// Return an index-specific error.
/// @param message Diagnostic text.
function indexError(message)
  return error(INDEX_ERR, message)
end function

/// Return whether a path sorts before another by Git's unsigned UTF-8 bytes.
/// @param left First relative path.
/// @param right Second relative path.
function pathLess(left, right)
  a = bytes(left)
  b = bytes(right)
  count = len(a)
  if len(b) < count then count = len(b) end if
  for i = 0 to count - 1
    if a[i] < b[i] then return true end if
    if a[i] > b[i] then return false end if
  end for
  return len(a) < len(b)
end function

/// Read and validate Git's DIRC index format.
/// @param repo Open repository.
function load(repo)
  path = fs.joinPath(repo.gitDir, "index")
  if fs.isFile(path) == false then return IndexState(2, [], "") end if
  raw = fs.readAllBytes(path)
  oidSize = 20
  if repo.algorithm == "sha256" then oidSize = 32 end if
  if typeof(raw) != "bytes" or len(raw) < 12 + oidSize then return indexError("Git index is truncated") end if
  if raw[0] != 68 or raw[1] != 73 or raw[2] != 82 or raw[3] != 67 then return indexError("Git index signature is invalid") end if
  version = by.readU32BE(raw, 4)
  if version != 2 and version != 3 then return indexError("Git index version " + version + " needs a newer reader") end if
  count = by.readU32BE(raw, 8)
  if count < 0 or count > 10000000 then return indexError("Git index entry count is invalid") end if
  trailer = len(raw) - oidSize
  digest = hash.digest(slice(raw, 0, trailer), repo.algorithm)
  if typeof(digest) != "bytes" or objects.equalRange(raw, trailer, digest) == false then return indexError("Git index checksum mismatch") end if
  position = 12
  entries = []
  if count > 0 then for n = 0 to count - 1
    start = position
    if position + 42 + oidSize > trailer then return indexError("Git index entry is truncated") end if
    stat = slice(raw, position, 40)
    position = position + 40
    mode = by.readU32BE(raw, start + 24)
    oid = by.toHex(slice(raw, position, oidSize))
    position = position + oidSize
    flags = by.readU16BE(raw, position)
    position = position + 2
    if (flags & 0x4000) != 0 then
      if version < 3 or position + 2 > trailer then return indexError("Git index extended flags are invalid") end if
      if by.readU16BE(raw, position) != 0 then return indexError("Sparse or intent-to-add Git index entries are unsupported") end if
      position = position + 2
    end if
    pathStart = position
    while position < trailer and raw[position] != 0 position = position + 1 end while
    if position >= trailer then return indexError("Git index path is unterminated") end if
    name = decode(slice(raw, pathStart, position - pathStart), "utf-8")
    if typeof(name) != "string" or name == "" then return indexError("Git index path is invalid UTF-8") end if
    position = position + 1
    while (position - start) % 8 != 0 position = position + 1 end while
    if position > trailer then return indexError("Git index padding is invalid") end if
    stage = (flags >> 12) & 3
    entries = entries + [IndexEntry(name, oid, mode, stage, stat)]
  end for end if
  while position < trailer
    if position + 8 > trailer then return indexError("Git index extension is truncated") end if
    signature = raw[position]
    size = by.readU32BE(raw, position + 4)
    if signature < 65 or signature > 90 then return indexError("Unsupported required Git index extension") end if
    position = position + 8 + size
    if position > trailer then return indexError("Git index extension exceeds file") end if
  end while
  sourceDigest = hash.digest(raw, repo.algorithm)
  if typeof(sourceDigest) != "bytes" then return sourceDigest end if
  return IndexState(version, entries, by.toHex(sourceDigest))
end function

/// Return one stage-zero entry for a path.
/// @param state Parsed index.
/// @param path Repository relative path.
function find(state, path)
  if typeof(state) != "struct" then return void end if
  if len(state.entries) <= 0 then return void end if
  for i = 0 to len(state.entries) - 1
    entry = state.entries[i]
    if entry.path == path and entry.stage == 0 then return entry end if
  end for
  return void
end function

/// Serialize sorted entries into a checksummed Git index.
/// @param repo Open repository.
/// @param entries Sorted entries.
function serialize(repo, entries)
  oidSize = 20
  if repo.algorithm == "sha256" then oidSize = 32 end if
  total = 12 + oidSize
  if len(entries) > 0 then for i = 0 to len(entries) - 1
    name = bytes(entries[i].path)
    width = 40 + oidSize + 2 + len(name) + 1
    total = total + width + ((8 - (width % 8)) % 8)
  end for end if
  output = bytes(total, 0)
  copyBytes(output, 0, bytes("DIRC"), 0, 4)
  by.writeU32BE(output, 4, 2)
  by.writeU32BE(output, 8, len(entries))
  position = 12
  if len(entries) > 0 then for i = 0 to len(entries) - 1
    entry = entries[i]
    start = position
    if typeof(entry.stat) == "bytes" and len(entry.stat) == 40 then copyBytes(output, position, entry.stat, 0, 40) end if
    by.writeU32BE(output, position + 24, entry.mode)
    position = position + 40
    oid = by.fromHex(entry.oid)
    if typeof(oid) != "bytes" or len(oid) != oidSize then return indexError("Invalid object ID in Git index") end if
    copyBytes(output, position, oid, 0, oidSize)
    position = position + oidSize
    name = bytes(entry.path)
    flags = len(name)
    if flags > 4095 then flags = 4095 end if
    flags = flags | (entry.stage << 12)
    by.writeU16BE(output, position, flags)
    position = position + 2
    copyBytes(output, position, name, 0, len(name))
    position = position + len(name) + 1
    while (position - start) % 8 != 0 position = position + 1 end while
  end for end if
  digest = hash.digest(slice(output, 0, position), repo.algorithm)
  if typeof(digest) != "bytes" then return digest end if
  copyBytes(output, position, digest, 0, oidSize)
  return output
end function

/// Atomically replace .git/index while respecting an existing index.lock.
/// @param repo Open repository.
/// @param entries New sorted entries.
/// @param previous Index state read before the update.
function save(repo, entries, previous)
  if typeof(previous) != "struct" then return indexError("Missing previous Git index state") end if
  raw = serialize(repo, entries)
  if typeof(raw) == "error" then return raw end if
  lockPath = fs.joinPath(repo.gitDir, "index.lock")
  file = try(atomic.reserve(lockPath))
  if typeof(file) == "error" then return indexError("Git index is locked by another process") end if
  indexPath = fs.joinPath(repo.gitDir, "index")
  currentHash = ""
  if fs.isFile(indexPath) then
    current = try(fs.readAllBytes(indexPath))
    if typeof(current) != "bytes" then
      try(atomic.finish(file, bytes(0, 0)))
      fs.delete(lockPath)
      return indexError("Could not re-read Git index")
    end if
    digest = try(hash.digest(current, repo.algorithm))
    if typeof(digest) != "bytes" then
      try(atomic.finish(file, bytes(0, 0)))
      fs.delete(lockPath)
      return digest
    end if
    currentHash = by.toHex(digest)
  end if
  if currentHash != previous.sourceHash then
    try(atomic.finish(file, bytes(0, 0)))
    fs.delete(lockPath)
    return indexError("Git index changed while staging; retry")
  end if
  written = try(atomic.finish(file, raw))
  if typeof(written) == "error" then
    fs.delete(lockPath)
    return indexError("Could not write Git index lock")
  end if
  moved = try(atomic.publish(lockPath, indexPath, true))
  if typeof(moved) == "error" then fs.delete(lockPath); return moved end if
  return true
end function

/// Convert an absolute worktree file path into a safe Git relative path.
/// @param repo Open repository.
/// @param file Absolute or project relative file.
function relativePath(repo, file)
  absolute = repo_api.absolute(file)
  root = repo_api.absolute(repo.root)
  if absolute == "" or root == "" then return "" end if
#if TARGET_OS == "linux"
  if not s.startsWith(absolute, root + "/") then return "" end if
#else
  if s.startsWith(s.toLowerAscii(absolute), s.toLowerAscii(root + "\\")) == false then return "" end if
#endif
  path = s.substr(absolute, len(root) + 1, len(absolute) - len(root) - 1)
  path = s.replaceAll(path, "\\", "/")
  if path == "" or path == ".git" or s.startsWith(path, ".git/") then return "" end if
  return path
end function

/// Apply Git's core.autocrlf text conversion before hashing a worktree file.
/// Binary files containing NUL are kept byte-for-byte.
/// @param repo Open repository.
/// @param path Repository relative path.
/// @param data Raw worktree bytes.
function normalizedBlob(repo, path, data)
  if typeof(data) != "bytes" then return data end if
  setting = repo_api.configValue(repo, "core", "autocrlf")
  if typeof(setting) != "string" or s.toLowerAscii(setting) != "true" then return data end if
  if len(data) < 2 then return data end if
  for i = 0 to len(data) - 1
    if data[i] == 0 then return data end if
  end for
  removed = 0
  for i = 0 to len(data) - 2
    if data[i] == 13 and data[i + 1] == 10 then removed = removed + 1 end if
  end for
  if removed == 0 then return data end if
  output = bytes(len(data) - removed, 0)
  destination = 0
  for i = 0 to len(data) - 1
    if data[i] == 13 and i + 1 < len(data) and data[i + 1] == 10 then continue end if
    output[destination] = data[i]
    destination = destination + 1
  end for
  return output
end function

/// Stage exactly one worktree file as a Git blob.
/// @param repo Open repository.
/// @param file Absolute worktree file.
function stage(repo, file)
  path = relativePath(repo, file)
  if path == "" or fs.isFile(file) == false then return indexError("File is outside the Git worktree or missing") end if
  state = load(repo)
  if typeof(state) == "error" then return state end if
  if len(state.entries) > 0 then
    for i = 0 to len(state.entries) - 1
      if state.entries[i].path == path and state.entries[i].stage != 0 then return indexError("Resolve the merge conflict before staging this file") end if
    end for
  end if
  data = fs.readAllBytes(file)
  if typeof(data) != "bytes" or len(data) > objects.MAX_OBJECT then return indexError("Could not read worktree file") end if
  data = normalizedBlob(repo, path, data)
  oid = objects.write(repo, "blob", data)
  if typeof(oid) == "error" then return oid end if
  previous = find(state, path)
  mode = 0x81A4
  if typeof(previous) == "struct" then
    mode = previous.mode
    if mode != 0x81A4 and mode != 0x81ED then return indexError("Only regular Git files can be staged here") end if
  end if
  stat = bytes(40, 0)
  if len(data) <= 0xFFFFFFFF then by.writeU32BE(stat, 36, len(data)) end if
  replacement = IndexEntry(path, oid, mode, 0, stat)
  entries = []
  inserted = false
  if len(state.entries) > 0 then for i = 0 to len(state.entries) - 1
    entry = state.entries[i]
    if entry.path == path then continue end if
    if inserted == false and pathLess(path, entry.path) then entries = entries + [replacement]; inserted = true end if
    entries = entries + [entry]
  end for end if
  if inserted == false then entries = entries + [replacement] end if
  saved = save(repo, entries, state)
  if typeof(saved) == "error" then return saved end if
  return oid
end function
