// SPDX-License-Identifier: Apache-2.0
//! Guarded repository paths and rollback for local branch operations.
package git.transaction

import std.bytes as by
import std.fs as fs
import std.string as s
import "atomic.ml" as atomic

#if TARGET_OS == "linux"
/// @internal
extern function lstat(path as cstr, buf as bytes) from "libc.so.6" returns int
/// @internal
extern function chmod(path as cstr, mode as int) from "libc.so.6" returns int
#else
/// @internal
extern function GetFileAttributesW(path as wstr) from "kernel32.dll" returns u32
#endif

/// Read the kind of a path without following symbolic links or junctions.
/// @param path Absolute path.
function kind(path)
#if TARGET_OS == "linux"
  info = bytes(256,0)
  if lstat(path, info) != 0 then return "absent" end if
  // Linux x86-64 stat.st_mode
  bits = by.readU32LE(info,24)
  if (bits & 0xF000) == 0x4000 then return "directory" end if
  if (bits & 0xF000) != 0x8000 then return "unsafe" end if
  if (bits & 64) != 0 then return "executable" end if
#else
  bits = GetFileAttributesW(path)
  if bits == 0xFFFFFFFF or bits == -1 then return "absent" end if
  if (bits & 1024) != 0 then return "unsafe" end if
  if (bits & 16) != 0 then return "directory" end if
#endif
  return "file"
end function

/// Validate a single path component before joining it with its parent.
/// @param name Directory or file component.
function valid(name)
  if name == "" or name == "." or name == ".." then return false end if
  lower = s.toLowerAscii(name)
  if lower == ".git" or lower == "git~1" then return false end if
  if s.endsWith(name, ".") or s.endsWith(name, " ") then return false end if
  if s.contains(name,"\\") or s.contains(name,":") or s.contains(name,"/") then return false end if
  data = bytes(name)
  for i = 0 to len(data)-1
    ch = data[i]
    if ch < 32 or ch == 127 then return false end if
  end for
#if TARGET_OS == "windows"
  base = s.split(lower,".")[0]
  if base == "nul" or base == "con" or base == "aux" or base == "prn" then return false end if
  if len(base) == 4 and (s.startsWith(base,"com") or s.startsWith(base,"lpt")) then return false end if
#endif
  return true
end function

/// Resolve only regular file paths inside the supplied root.
/// @param root Repository worktree or metadata directory.
/// @param name Slash-separated relative path.
/// @param create Whether to create missing parent directories.
function checked(root, name, create = false)
  path = root
  if kind(path) != "directory" then return error(9411, "Missing or linked root directory.") end if
  parts = s.split(name,"/")
  for i = 0 to len(parts)-1
    if not valid(parts[i]) then return error(9411, "Unsafe Git path: " + name) end if
    path = fs.joinPath(path,parts[i])
    k = kind(path)
    if i == len(parts)-1 then
      if k == "unsafe" or k == "directory" then return error(9411, "Not a regular file: " + name) end if
    else
      if k == "absent" and create then
        atomic.ensureDirectory(path)
        k = kind(path)
      end if
      if k != "directory" and k != "absent" then return error(9411, "Unsafe directory: " + name) end if
    end if
  end for
  return path
end function

/// @internal
struct Update
  path, before, after, scratch, backup, executable, locked, moved, applied, guard,
end struct

/// Prepare a file change, using a void byte sequence for absence.
/// @param path Validated destination.
/// @param before Expected file bytes.
/// @param after Replacement file bytes.
/// @param metadata Use a Git-compatible lock file.
/// @param executable Set the Linux executable bit on checkout.
function change(path, before, after, metadata = true, executable = false)
  suffix = ".miniide-checkout"
  if metadata then suffix = ".lock" end if
  return Update(path,before,after,path + suffix,path + ".miniide-previous",executable,false,false,false,false)
end function

/// Hold a Git lock and verify a source file without replacing it.
/// @param path File used in planning the transaction.
/// @param before Expected bytes or void for an absent file.
function guard(path, before)
  item = change(path,before,void)
  item.guard = true
  return item
end function

/// @internal
function _matches(path, expected)
  k = kind(path)
  if expected is void then return k == "absent" end if
  if k != "file" and k != "executable" then return false end if
  data = try(fs.readAllBytes(path))
  return typeof(data) == "bytes" and by.equals(data,expected)
end function

/// @internal
function _apply(updates)
  for each item in updates
    handle = atomic.reserve(item.scratch)
    item.locked = true
    raw = item.after
    if raw is void then raw = bytes(0,0) end if
    atomic.finish(handle, raw)
#if TARGET_OS == "linux"
    if item.executable and chmod(item.scratch,493) != 0 then return error(9411, "Cannot set executable mode.") end if
#endif
    if not _matches(item.path,item.before) then return error(9411, "File changed on disk: " + item.path) end if
  end for
  for each item in updates
    if item.guard then continue end if
    if item.before is void == false then
      atomic.publish(item.path, item.backup, false)
      item.moved = true
      if not _matches(item.backup,item.before) then return error(9411, "Concurrent modification: " + item.path) end if
    end if
    if item.after is void == false then
      atomic.publish(item.scratch, item.path, false)
      item.locked = false
      item.applied = true
    end if
  end for
  return true
end function

/// Publish prepared changes in order, undoing earlier moves on failure.
/// @param updates Ordered file changes ending in the index or HEAD.
function apply(updates)
  ok = try(_apply(updates))
  recovery = ""
  i = len(updates)-1
  while i >= 0
    item = updates[i]
    if item.locked then try(fs.delete(item.scratch)) end if
    if typeof(ok) == "error" then
      if item.applied and _matches(item.path,item.after) then try(fs.delete(item.path)) end if
      if item.moved then
        restored = try(atomic.publish(item.backup,item.path,false))
        if typeof(restored) == "error" then recovery = item.backup end if
      end if
    else if item.moved then
      try(fs.delete(item.backup))
    end if
    i = i-1
  end while
  if recovery != "" then return error(9411, "Restore interrupted. Original retained at " + recovery) end if
  return ok
end function
