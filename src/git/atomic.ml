// SPDX-License-Identifier: Apache-2.0

//! Durable Windows file publication for the native MiniLang Git engine.

package git.atomic

import std.fs as fs

#if TARGET_OS == "linux"
/// @internal
extern function ide_mkdir(path as cstr) from "$ORIGIN/libminiide.so" returns bool
/// @internal
extern function ide_reserve(path as cstr) from "$ORIGIN/libminiide.so" returns int
/// @internal
extern function ide_finish(fd as int, data as ptr, length as int) from "$ORIGIN/libminiide.so" returns bool
/// @internal
extern function ide_publish(source as cstr, destination as cstr, replace as bool) from "$ORIGIN/libminiide.so" returns bool
#else
/// Open a new lock or temporary file exclusively.
/// @internal
extern function CreateFileW(path as wstr, access as u32, share as u32, security as ptr, creation as u32, flags as u32, template as ptr) from "kernel32.dll" returns ptr
/// Write a byte range to a file.
/// @internal
extern function WriteFile(handle as ptr, input as ptr, count as u32, actual as bytes, overlapped as ptr) from "kernel32.dll" returns bool
/// Persist written bytes.
/// @internal
extern function FlushFileBuffers(handle as ptr) from "kernel32.dll" returns bool
/// Close a file handle.
/// @internal
extern function CloseHandle(handle as ptr) from "kernel32.dll" returns bool
/// Publish a lock file through an atomic rename.
/// @internal
extern function MoveFileExW(source as wstr, destination as wstr, flags as u32) from "kernel32.dll" returns bool
/// Create a Git object subdirectory.
/// @internal
extern function CreateDirectoryW(path as wstr, security as ptr) from "kernel32.dll" returns bool
#endif

/// File operation error code.
const ATOMIC_ERR = 9409

/// Reserve a new durable lock or temporary file.
/// @param path Absolute path that must not exist yet.
function reserve(path)
  if typeof(path) != "string" or path == "" then return error(ATOMIC_ERR, "Git lock path is invalid") end if
#if TARGET_OS == "linux"
  handle = ide_reserve(path)
#else
  handle = CreateFileW(path, 0x40000000, 7, 0, 1, 0x80000080, 0)
#endif
  if handle == -1 then return error(ATOMIC_ERR, "Git lock already exists or could not be created: " + path) end if
  return handle
end function

/// Write, flush, and close a reserved file handle.
/// @param handle Reserved Windows file handle.
/// @param data Complete file bytes.
function finish(handle, data)
#if TARGET_OS == "linux"
  if typeof(data) != "bytes" then
    ide_finish(handle, void, -1)
    return error(ATOMIC_ERR, "Git file data is invalid")
  end if
  if not ide_finish(handle, nativeBytesPtr(data), len(data)) then return error(ATOMIC_ERR, "Could not write Git lock file") end if
  return true
#else
  if typeof(data) != "bytes" then CloseHandle(handle); return error(ATOMIC_ERR, "Git file data is invalid") end if
  position = 0
  while position < len(data)
    actual = bytes(4, 0)
    if not WriteFile(handle, nativeBytesPtr(data) + position, len(data) - position, actual, 0) then
      CloseHandle(handle)
      return error(ATOMIC_ERR, "Could not write Git lock file")
    end if
    count = actual[0] | (actual[1] << 8) | (actual[2] << 16) | (actual[3] << 24)
    if count <= 0 then CloseHandle(handle); return error(ATOMIC_ERR, "Git lock write made no progress") end if
    position = position + count
  end while
  flushed = FlushFileBuffers(handle)
  closed = CloseHandle(handle)
  if not flushed or not closed then return error(ATOMIC_ERR, "Could not flush Git lock file") end if
  return true
#endif
end function

/// Publish a flushed temporary file, optionally replacing the destination.
/// @param source Lock or temporary file.
/// @param destination Final path.
/// @param replaceExisting Whether an existing destination may be replaced.
function publish(source, destination, replaceExisting)
  if typeof(source) != "string" or typeof(destination) != "string" or source == "" or destination == "" then return error(ATOMIC_ERR, "Git rename path is invalid") end if
#if TARGET_OS == "linux"
  if not ide_publish(source, destination, replaceExisting) then return error(ATOMIC_ERR, "Could not publish Git file") end if
  return true
#else
  flags = 8
  if replaceExisting then flags = 9 end if
  if not MoveFileExW(source, destination, flags) then return error(ATOMIC_ERR, "Could not publish Git file") end if
  return true
#endif
end function

/// Ensure a two-character Git loose-object directory exists.
/// @param path Absolute directory path.
function ensureDirectory(path)
  if fs.isDir(path) then return true end if
#if TARGET_OS == "linux"
  if ide_mkdir(path) then return true end if
#else
  if CreateDirectoryW(path, 0) then return true end if
#endif
  if fs.isDir(path) then return true end if
  return error(ATOMIC_ERR, "Could not create Git object directory")
end function
