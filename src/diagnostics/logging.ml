// SPDX-License-Identifier: Apache-2.0

//! Persistent, bounded diagnostic logging for MiniIDE.

package diagnostics.logging

import std.fs as fs
import std.string as s
import std.time as time

#if TARGET_OS == "linux"
/// @internal
extern function ide_mkdir(path as cstr) from "$ORIGIN/libminiide.so" returns bool
#else
/// Create a log directory without depending on the project build system.
/// @internal
extern function CreateDirectoryW(path as wstr, security as ptr) from "kernel32.dll" returns bool
/// Open the append-only diagnostic log.
/// @internal
extern function CreateFileW(path as wstr, access as u32, share as u32, security as ptr, creation as u32, flags as u32, template as ptr) from "kernel32.dll" returns ptr
/// Append one UTF-8 record.
/// @internal
extern function WriteFile(handle as ptr, input as bytes, count as u32, actual as bytes, overlapped as ptr) from "kernel32.dll" returns bool
/// Flush a diagnostic record before returning.
/// @internal
extern function FlushFileBuffers(handle as ptr) from "kernel32.dll" returns bool
/// Close the diagnostic file.
/// @internal
extern function CloseHandle(handle as ptr) from "kernel32.dll" returns bool
#endif

/// Maximum size of the active log before one backup is made.
const MAX_LOG_BYTES = 2097152
/// Maximum number of characters read into the Log panel.
const VIEW_CHARS = 100000

/// Select the current project's build/miniide.log file.
/// @param root Project root, or the current directory on startup.
function configure(root)
  if typeof(root) != "string" or root == "" then root = "." end if
  directory = fs.joinPath(root, "build")
#if TARGET_OS == "linux"
  if fs.isDir(directory) == false then ide_mkdir(directory) end if
#else
  if fs.isDir(directory) == false then CreateDirectoryW(directory, 0) end if
#endif
  if fs.isDir(directory) == false then
    directory = "build"
#if TARGET_OS == "linux"
    if fs.isDir(directory) == false then ide_mkdir(directory) end if
#else
    if fs.isDir(directory) == false then CreateDirectoryW(directory, 0) end if
#endif
  end if
  return fs.joinPath(directory, "miniide.log")
end function

/// Replace control characters so every event occupies one physical line.
/// @param value Event text.
function oneLine(value)
  if typeof(value) != "string" then return "" end if
  result = s.replaceAll(s.replaceAll(value, "\r", " "), "\n", " ")
  if len(result) > 4000 then result = s.substr(result, 0, 4000) + "..." end if
  return result
end function

/// Return the current local wall-clock timestamp.
function timestamp()
  now = try(time.datetime.nowLocal())
  if typeof(now) != "struct" then return "unknown-time" end if
  formatted = try(time.datetime.toString(now))
  if typeof(formatted) != "string" then return "unknown-time" end if
  return formatted
end function

/// Append a structured record; logging failures never terminate the IDE.
/// @param logPath Absolute diagnostic log path.
/// @param level INFO, WARN, or ERROR.
/// @param component Subsystem or operation.
/// @param message Short event description without secrets or source text.
function append(logPath, level, component, message)
  if typeof(logPath) != "string" or logPath == "" then return false end if
  size = try(fs.fileSize(logPath))
  if typeof(size) == "int" and size > MAX_LOG_BYTES then
    rotated = try(fs.moveFile(logPath, logPath + ".1", true))
  end if
  line = timestamp() + " [" + oneLine(level) + "] [" + oneLine(component) + "] " + oneLine(message) + "\r\n"
#if TARGET_OS == "linux"
  result = try(fs.appendAllText(logPath, line))
  return typeof(result) != "error"
#else
  data = bytes(line)
  handle = CreateFileW(logPath, 4, 7, 0, 4, 0x80, 0)
  if handle == -1 then return false end if
  actual = bytes(4, 0)
  written = WriteFile(handle, data, len(data), actual, 0)
  flushed = FlushFileBuffers(handle)
  closed = CloseHandle(handle)
  count = actual[0] | (actual[1] << 8) | (actual[2] << 16) | (actual[3] << 24)
  return written and flushed and closed and count == len(data)
#endif
end function

/// Describe an error with the MiniLang source location when available.
/// @param err Caught MiniLang error value.
function errorText(err)
  if typeof(err) != "error" then return "Unknown error" end if
  result = "code=" + err.code + " " + oneLine(err.message)
  if typeof(err.script) == "string" and err.script != "" then result = result + " at " + err.script end if
  if typeof(err.line) == "int" and err.line > 0 then result = result + ":" + err.line end if
  if typeof(err.func) == "string" and err.func != "" then result = result + " in " + err.func end if
  return result
end function

/// Read the newest diagnostic records for the Log panel.
/// @param logPath Absolute diagnostic log path.
function recent(logPath)
  if typeof(logPath) != "string" or logPath == "" or fs.isFile(logPath) == false then return "No diagnostic events yet." end if
  value = try(fs.readAllText(logPath))
  if typeof(value) != "string" then return "Diagnostic log could not be read: " + logPath end if
  if len(value) > VIEW_CHARS then value = s.substr(value, len(value) - VIEW_CHARS, VIEW_CHARS) end if
  return value
end function
