// Copyright 2026 Nils Kopal
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

//! Background compiler and program jobs, live output capture, and build diagnostics.

package build.build_service

// Compiler adapter for MiniIDE.

import std.fs as fs
import std.process as proc
import "project/project.ml" as projects
import std.string as s

#if TARGET_OS == "linux"
/// @internal
extern function ide_mkdir(path as cstr) from "$ORIGIN/libminiide.so" returns bool
/// @internal
extern function ide_mtime(path as cstr) from "$ORIGIN/libminiide.so" returns int
/// @internal
extern function ide_spawn(cwd as cstr, command as cstr, log as cstr) from "$ORIGIN/libminiide.so" returns ptr
/// @internal
extern function ide_status(job as ptr) from "$ORIGIN/libminiide.so" returns int
/// @internal
extern function ide_job_free(job as ptr) from "$ORIGIN/libminiide.so" returns void
/// @internal
extern function ide_stop(job as ptr) from "$ORIGIN/libminiide.so" returns void
import std.time as clock
#else
/// Creates output directories required by the build service.
/// @param path Path of the file or directory used by the operation.
/// @param securityAttributes securityAttributes value consumed by this operation.
/// @returns Native bool result produced by the call.
extern function CreateDirectoryW(path as wstr, securityAttributes as ptr) from "kernel32.dll" symbol "CreateDirectoryW" returns bool
/// Bind the native CreateFileW API used by MiniIDE.
/// @param path Path of the file or directory used by the operation.
/// @param access access value consumed by this operation.
/// @param share share value consumed by this operation.
/// @param security security value consumed by this operation.
/// @param creation creation value consumed by this operation.
/// @param flags Bit flags controlling the operation.
/// @param template template value consumed by this operation.
/// @returns Native ptr result produced by the call.
extern function CreateFileWInherit(path as wstr, access as int, share as int, security as bytes, creation as int, flags as int, template as ptr) from "kernel32.dll" symbol "CreateFileW" returns ptr
/// Open a log for reading while its child process still writes to it.
/// @internal
extern function CreateFileWSharedRead(path as wstr, access as u32, share as u32, security as ptr, creation as u32, flags as u32, template as ptr) from "kernel32.dll" symbol "CreateFileW" returns ptr
/// Read a snapshot of a live process log.
/// @internal
extern function ReadFileShared(handle as ptr, output as bytes, count as u32, actual as bytes, overlapped as ptr) from "kernel32.dll" symbol "ReadFile" returns bool
/// Get the current byte length of a live process log.
/// @internal
extern function GetFileSizeExShared(handle as ptr, output as bytes) from "kernel32.dll" symbol "GetFileSizeEx" returns bool
/// Bind the native CreateProcessW API used by MiniIDE.
/// @param applicationName applicationName value consumed by this operation.
/// @param commandLine commandLine value consumed by this operation.
/// @param processAttributes processAttributes value consumed by this operation.
/// @param threadAttributes threadAttributes value consumed by this operation.
/// @param inheritHandles inheritHandles value consumed by this operation.
/// @param creationFlags creationFlags value consumed by this operation.
/// @param environment environment value consumed by this operation.
/// @param currentDirectory currentDirectory value consumed by this operation.
/// @param startupInfo startupInfo value consumed by this operation.
/// @param processInformation processInformation value consumed by this operation.
/// @returns Native bool result produced by the call.
extern function CreateProcessW(applicationName as ptr, commandLine as wstr, processAttributes as ptr, threadAttributes as ptr, inheritHandles as bool, creationFlags as u32, environment as ptr, currentDirectory as wstr, startupInfo as bytes, processInformation as bytes) from "kernel32.dll" symbol "CreateProcessW" returns bool
/// Bind the native GetFileAttributesExW API used by MiniIDE.
/// @param path Path of the file or directory used by the operation.
/// @param infoLevelId Identifier of info level.
/// @param data Input data consumed by the operation.
/// @returns Native bool result produced by the call.
extern function GetFileAttributesExW(path as wstr, infoLevelId as int, data as bytes) from "kernel32.dll" symbol "GetFileAttributesExW" returns bool
/// Bind the native GetExitCodeProcess API used by MiniIDE.
/// @param process process value consumed by this operation.
/// @param exitCode exitCode value consumed by this operation.
/// @returns Native bool result produced by the call.
extern function GetExitCodeProcess(process as ptr, exitCode as bytes) from "kernel32.dll" symbol "GetExitCodeProcess" returns bool
/// Bind the native TerminateProcess API used by MiniIDE.
/// @param process process value consumed by this operation.
/// @param exitCode exitCode value consumed by this operation.
/// @returns Native bool result produced by the call.
extern function TerminateProcess(process as ptr, exitCode as u32) from "kernel32.dll" symbol "TerminateProcess" returns bool
/// Bind the native CloseHandle API used by MiniIDE.
/// @param handle Native or runtime handle used by the operation.
/// @returns Native bool result produced by the call.
extern function CloseHandle(handle as ptr) from "kernel32.dll" symbol "CloseHandle" returns bool
/// Bind the native Sleep API used by MiniIDE.
/// @param ms ms value consumed by this operation.
extern function Sleep(ms as int) from "kernel32.dll" symbol "Sleep" returns void
#endif

/// Defines the invalid handle value constant used by the build build service module.
const INVALID_HANDLE_VALUE = -1
/// Defines the generic write constant used by the build build service module.
const GENERIC_WRITE = 0x40000000
/// Defines read access for sharing a process log.
const GENERIC_READ = 0x80000000
/// Defines the file share read constant used by the build build service module.
const FILE_SHARE_READ = 0x00000001
/// Defines the file share write constant used by the build build service module.
const FILE_SHARE_WRITE = 0x00000002
/// Defines the existing-file disposition for live log reads.
const OPEN_EXISTING = 3
/// Defines the create always constant used by the build build service module.
const CREATE_ALWAYS = 2
/// Defines the file attribute normal constant used by the build build service module.
const FILE_ATTRIBUTE_NORMAL = 0x00000080
/// Defines the create no window constant used by the build build service module.
const CREATE_NO_WINDOW = 0x08000000
/// Defines the startf useshowwindow constant used by the build build service module.
const STARTF_USESHOWWINDOW = 0x00000001
/// Defines the startf usestdhandles constant used by the build build service module.
const STARTF_USESTDHANDLES = 0x00000100
/// Defines the sw hide constant used by the build build service module.
const SW_HIDE = 0
/// Defines the still active constant used by the build build service module.
const STILL_ACTIVE = 259

/// Represents the build diagnostic data used by the build build service module.
struct BuildDiagnostic
  /// Stores the kind value associated with build diagnostic.
  kind,
  /// Stores the message value associated with build diagnostic.
  message,
  /// Stores the file value associated with build diagnostic.
  file,
  /// Stores the line value associated with build diagnostic.
  line,
  /// Stores the col value associated with build diagnostic.
  col,
end struct

/// Represents the build result data used by the build build service module.
struct BuildResult
  /// Stores the exit code value associated with build result.
  exit_code,
  /// Stores the log path value associated with build result.
  log_path,
  /// Stores the log text value associated with build result.
  log_text,
  /// Stores the diagnostics value associated with build result.
  diagnostics,
end struct

/// Represents the build job data used by the build build service module.
struct BuildJob
  /// Stores the process value associated with build job.
  process,
  /// Stores the thread value associated with build job.
  thread,
  /// Stores the exit code value associated with build job.
  exit_code,
  /// Stores the log path value associated with build job.
  log_path,
  /// Stores the log text value associated with build job.
  log_text,
  /// Stores the command line value associated with build job.
  command_line,
  /// Stores the compiler value associated with build job.
  compiler,
  /// Stores the started value associated with build job.
  started,
  group,
end struct

#if TARGET_OS == "windows"
/// @internal
extern function CreateJobObjectW(attr as ptr,name as ptr) from "kernel32.dll" returns ptr
/// @internal
extern function AssignProcessToJobObject(group as ptr,process as ptr) from "kernel32.dll" returns bool
/// @internal
extern function TerminateJobObject(group as ptr,code as u32) from "kernel32.dll" returns bool
/// @internal
extern function ResumeThread(thread as ptr) from "kernel32.dll" returns u32
/// @internal
extern function WaitForSingleObject(process as ptr,ms as u32) from "kernel32.dll" returns u32

/// Object builds spawn a second compiler. Attach the coordinator before it
/// can launch children, so Stop also cancels the emitter and linker.
/// @internal
function _compilerJob(pi,log_path,cmd,compiler)
  process = _read_ptr(pi,0)
  thread = _read_ptr(pi,8)
  group = CreateJobObjectW(void,void)
  if group == 0 or not AssignProcessToJobObject(group,process) or ResumeThread(thread) == 0xFFFFFFFF then
    TerminateProcess(process,1)
    if group != 0 then CloseHandle(group) end if
    CloseHandle(thread)
    CloseHandle(process)
    return _failed_job(log_path,cmd,compiler,"Cannot start a cancellable compiler process.")
  end if
  return BuildJob(process,thread,STILL_ACTIVE,log_path,"",cmd,compiler,true,group)
end function
#endif

/// Write an unsigned 16-bit value into a byte buffer at an offset.
/// @param buf buf value consumed by this operation.
/// @param off off value consumed by this operation.
/// @param value Value consumed or transformed by the operation.
function _write_u16(buf, off, value)
  v = value & 0xFFFF
  buf[off] = v & 255
  buf[off + 1] = (v >> 8) & 255
end function

/// Writes an unsigned 32-bit value into a process-launch buffer.
/// @param buf buf value consumed by this operation.
/// @param off off value consumed by this operation.
/// @param value Value consumed or transformed by the operation.
function _write_u32(buf, off, value)
  v = value & 0xFFFFFFFF
  buf[off] = v & 255
  buf[off + 1] = (v >> 8) & 255
  buf[off + 2] = (v >> 16) & 255
  buf[off + 3] = (v >> 24) & 255
end function

/// Write a pointer-sized value into a byte buffer at an offset.
/// @param buf buf value consumed by this operation.
/// @param off off value consumed by this operation.
/// @param value Value consumed or transformed by the operation.
function _write_ptr(buf, off, value)
  low = value & 0xFFFFFFFF
  high = 0
  if value < 0 then
    high = 0xFFFFFFFF
  else
    high = (value >> 32) & 0xFFFFFFFF
  end if
  _write_u32(buf, off, low)
  _write_u32(buf, off + 4, high)
end function

/// Read an unsigned 32-bit value from a byte buffer at an offset.
/// @param buf buf value consumed by this operation.
/// @param off off value consumed by this operation.
function _read_u32(buf, off)
  return buf[off] | (buf[off + 1] << 8) | (buf[off + 2] << 16) | (buf[off + 3] << 24)
end function

/// Read a pointer-sized value from a byte buffer at an offset.
/// @param buf buf value consumed by this operation.
/// @param off off value consumed by this operation.
function _read_ptr(buf, off)
  low = _read_u32(buf, off)
  high = _read_u32(buf, off + 4)
  return low + high * 4294967296
end function

/// Return a value clamped to the unsigned 32-bit range.
/// @param value Value consumed or transformed by the operation.
function _u32_value(value)
  if value < 0 then return value + 4294967296 end if
  return value
end function

/// Return the last write timestamp stored in Win32 file attributes.
/// @param path Path of the file or directory used by the operation.
function _file_write_time(path)
#if TARGET_OS == "linux"
  return ide_mtime(path)
#else
  if typeof(path) != "string" or path == "" then return -1 end if
  if fs.exists(path) == false then return -1 end if
  data = bytes(40, 0)
  ok = GetFileAttributesExW(path, 0, data)
  if ok == false then return -1 end if
  low = _u32_value(_read_u32(data, 20))
  high = _u32_value(_read_u32(data, 24))
  return low + high * 4294967296
#endif
end function

/// Return true when a path points at a MiniLang source file.
/// @param path Path of the file or directory used by the operation.
function _is_source_file(path)
  if typeof(path) != "string" then return false end if
  lower = s.toLowerAscii(path)
  if projects.is_source(lower) or s.endsWith(lower, ".mson") then return true end if
  if s.endsWith(lower, ".mlproj") then return true end if
  return false
end function

/// Quote a command-line argument for CreateProcess.
/// @param x Horizontal coordinate used by the operation.
function _q(x)
  if typeof(x) != "string" then return "\"\"" end if
#if TARGET_OS == "linux"
  return "'" + s.replaceAll(x, "'", "'\\''") + "'"
#else
  return "\"" + x + "\""
#endif
end function

/// Quote the native executable path as a single command argument.
/// @param compiler Selected executable path.
function compiler_command(compiler)
  return _q(compiler)
end function

/// Joins path fragments used by build and process operations.
/// @param a a value consumed by this operation.
/// @param b b value consumed by this operation.
function _path_join(a, b)
#if TARGET_OS == "linux"
  if typeof(b) != "string" or b == "" then return a end if
  b = s.replaceAll(b, "\\", "/")
  if typeof(a) != "string" or a == "" or s.startsWith(b, "/") then return b end if
  return fs.joinPath(a, b)
#else
  if typeof(a) != "string" or a == "" then return b end if
  if typeof(b) != "string" or b == "" then return a end if
  last = a[len(a) - 1]
  if last == "\\" or last == "/" then return a + b end if
  return a + "\\" + b
#endif
end function

/// Return the directory portion of a path.
/// @param path Path of the file or directory used by the operation.
function _dirname(path)
  if typeof(path) != "string" then return "." end if
  i = len(path) - 1
  while i >= 0
    ch = path[i]
    if ch == "\\" or ch == "/" then
      if i <= 0 then return "." end if
      return s.substr(path, 0, i)
    end if
    i = i - 1
  end while
  return "."
end function

/// Return true when a path is already absolute.
/// @param path Path of the file or directory used by the operation.
function _is_abs(path)
  if typeof(path) != "string" then return false end if
  if len(path) > 2 and path[1] == ":" then return true end if
  if s.startsWith(path, "\\") or s.startsWith(path, "/") then return true end if
  return false
end function

/// Resolve a possibly relative path against the project root.
/// @param root root value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
function _resolve(root, path)
  if _is_abs(path) then return path end if
  return _path_join(root, path)
end function

/// Ensure directory.
/// @param path Path of the file or directory used by the operation.
function _ensure_dir(path)
  if typeof(path) != "string" or path == "" or path == "." then return true end if
  if fs.exists(path) then return true end if
#if TARGET_OS == "linux"
  ide_mkdir(path)
#else
  CreateDirectoryW(path, void)
#endif
  return fs.exists(path)
end function

/// Read a build log file, returning an empty string on failure.
/// @param log_path Path associated with log.
function _read_log(log_path)
#if TARGET_OS == "linux"
  text = try(fs.readAllText(log_path))
  if typeof(text) != "string" then return "" end if
  return text
#else
  // The child retains a writable handle. Read with sharing enabled so debug
  // stops and compiler output appear before the child exits.
  handle = CreateFileWSharedRead(log_path, GENERIC_READ, FILE_SHARE_READ | FILE_SHARE_WRITE, void, OPEN_EXISTING, FILE_ATTRIBUTE_NORMAL, void)
  if handle != INVALID_HANDLE_VALUE then
    size_buf = bytes(8, 0)
    has_size = GetFileSizeExShared(handle, size_buf)
    if has_size then
      size = _read_u32(size_buf, 0)
      high = _read_u32(size_buf, 4)
      if high == 0 and size > 0 and size <= 16777216 then
        data = bytes(size, 0)
        actual = bytes(4, 0)
        ok = ReadFileShared(handle, data, size, actual, void)
        CloseHandle(handle)
        if ok then
          count = _read_u32(actual, 0)
          if count <= size then
            live = try(decode(slice(data, 0, count), "utf-8"))
            if typeof(live) == "string" then return live end if
          end if
        end if
      else
        CloseHandle(handle)
      end if
    else
      CloseHandle(handle)
    end if
  end if
  text = try(fs.readAllText(log_path))
  if typeof(text) == "string" then return text end if
  return ""
#endif
end function

/// Return the last index of a character in a string.
/// @param text Text consumed by the operation.
/// @param ch ch value consumed by this operation.
/// @param before before value consumed by this operation.
function _last_index_of(text, ch, before)
  if typeof(text) != "string" then return -1 end if
  i = before
  if i >= len(text) then i = len(text) - 1 end if
  while i >= 0
    if text[i] == ch then return i end if
    i = i - 1
  end while
  return -1
end function

/// Return true when digit char.
/// @param ch ch value consumed by this operation.
function _is_digit_char(ch)
  if typeof(ch) != "string" or ch == "" then return false end if
  b = bytes(ch)
  if len(b) <= 0 then return false end if
  c = b[0]
  return c >= 48 and c <= 57
end function

/// Parse an integer prefix from a string.
/// @param text Text consumed by the operation.
function _leading_int(text)
  if typeof(text) != "string" then return -1 end if
  digits = ""
  i = 0
  while i < len(text) and _is_digit_char(text[i])
    digits = digits + text[i]
    i = i + 1
  end while
  if digits == "" then return -1 end if
  n = toNumber(digits)
  if typeof(n) != "int" then return -1 end if
  return n
end function

/// Convert a character position into one-based line and column numbers.
/// @param file file value consumed by this operation.
/// @param pos pos value consumed by this operation.
function _line_col_from_pos(file, pos)
  if typeof(pos) != "int" or pos < 0 then return [1, 1] end if
  text = try(fs.readAllText(file))
  if typeof(text) != "string" then return [1, 1] end if
  line_no = 1
  col_no = 1
  i = 0
  while i < len(text) and i < pos
    ch = text[i]
    if ch == "\n" then
      line_no = line_no + 1
      col_no = 1
    else if ch != "\r" then
      col_no = col_no + 1
    end if
    i = i + 1
  end while
  return [line_no, col_no]
end function

/// Classify a compiler output line as an error, warning, or note.
/// @param prev prev value consumed by this operation.
function _diag_kind(prev)
  kind = "CompileError"
  if typeof(prev) != "string" then return kind end if
  sep = s.indexOf(prev, ":", 0)
  if sep >= 0 then kind = s.substr(prev, 0, sep) end if
  return kind
end function

/// Extract the human-readable diagnostic message from compiler output.
/// @param prev prev value consumed by this operation.
function _diag_message(prev)
  if typeof(prev) != "string" then return "" end if
  msg = prev
  sep = s.indexOf(prev, ":", 0)
  if sep >= 0 then msg = s.trim(s.substr(prev, sep + 1, len(prev) - sep - 1)) end if
  at_pos = s.indexOf(msg, " at ", 0)
  if at_pos >= 0 then msg = s.trim(s.substr(msg, 0, at_pos)) end if
  return msg
end function

/// Parse a source location prefix from a compiler diagnostic line.
/// @param prev prev value consumed by this operation.
/// @param loc loc value consumed by this operation.
function _parse_diag_loc(prev, loc)
  loc = s.trim(loc)
  if loc == "" then return end if
  pos_idx = s.indexOf(loc, " pos=", 0)
  if pos_idx >= 0 then
    file = s.trim(s.substr(loc, 0, pos_idx))
    pos_s = s.trim(s.substr(loc, pos_idx + 5, len(loc) - pos_idx - 5))
    pos = _leading_int(pos_s)
    lc = _line_col_from_pos(file, pos)
    return BuildDiagnostic(_diag_kind(prev), _diag_message(prev), file, lc[0], lc[1])
  end if
  c2 = _last_index_of(loc, ":", len(loc) - 1)
  if c2 < 0 then return end if
  c1 = _last_index_of(loc, ":", c2 - 1)
  if c1 < 0 then return end if
  file = s.substr(loc, 0, c1)
  line_s = s.substr(loc, c1 + 1, c2 - c1 - 1)
  col_s = s.substr(loc, c2 + 1, len(loc) - c2 - 1)
  line_no = toNumber(line_s)
  col_no = toNumber(col_s)
  if typeof(line_no) != "int" then line_no = 0 end if
  if typeof(col_no) != "int" then col_no = 0 end if
  return BuildDiagnostic(_diag_kind(prev), _diag_message(prev), file, line_no, col_no)
end function

/// Parse one compiler diagnostic at a specific output line.
/// @param prev prev value consumed by this operation.
/// @param at_line at_line value consumed by this operation.
function _parse_diag_at(prev, at_line)
  p = s.indexOf(at_line, " at ", 0)
  offset = 4
  if p < 0 then
    p = s.indexOf(at_line, "at ", 0)
    offset = 3
  end if
  if p < 0 then return end if
  loc = s.trim(s.substr(at_line, p + offset, len(at_line) - p - offset))
  return _parse_diag_loc(prev, loc)
end function

/// Parse compiler output into structured diagnostics.
/// @param log_text log_text value consumed by this operation.
function parse_diagnostics(log_text)
  // Walk collections defensively because project data can be partially populated.
  items = []
  if typeof(log_text) != "string" then return items end if
  lines = s.split(s.replaceAll(log_text, "\r\n", "\n"), "\n")
  if typeof(lines) != "array" or len(lines) <= 0 then return items end if
  prev = ""
  for i = 0 to len(lines) - 1
    trimmed = s.trim(lines[i])
    if s.startsWith(trimmed, "CompileError:") or s.startsWith(trimmed, "ParseError:") then
      prev = trimmed
      d_inline = _parse_diag_at(trimmed, trimmed)
      if typeof(d_inline) == "struct" then
        items = items + [d_inline]
        prev = ""
      end if
    else if s.startsWith(trimmed, "at ") then
      d = _parse_diag_at(prev, trimmed)
      if typeof(d) == "struct" then items = items + [d] end if
    end if
  end for
  return items
end function

/// Return a sortable version number for a release directory such as release_1_3_16_ml.
/// @param name Directory name.
/// @param kind Native compiler family (ml).
function _release_compiler_version(name, kind)
  suffix = "_ml"
  if kind != "ml" then return -1 end if
  if s.startsWith(name, "release_") == false or s.endsWith(name, suffix) == false then return -1 end if
  core = s.substr(name, len("release_"), len(name) - len("release_") - len(suffix))
  parts = s.split(core, "_")
  if len(parts) != 3 then return -1 end if
  major = toNumber(parts[0])
  minor = toNumber(parts[1])
  patch = toNumber(parts[2])
  if typeof(major) != "int" or typeof(minor) != "int" or typeof(patch) != "int" then return -1 end if
  if major < 0 or minor < 0 or patch < 0 or minor >= 1000 or patch >= 1000 then return -1 end if
  return major * 1000000 + minor * 1000 + patch
end function

/// Find the newest complete release checkout, falling back to the ordinary sibling checkout.
/// @param project Project whose parent directories are searched.
/// @param kind Native compiler family (ml).
function workspace_compiler(project, kind)
  root = "."
  if typeof(project) == "struct" then root = project.root end if
#if TARGET_OS == "linux"
  executable = "build/mlc_linux_x64"
  fallback = "MiniLangCompilerML/build/mlc_linux_x64"
#else
  executable = "build\\mlc_win64.exe"
  fallback = "MiniLangCompilerML\\build\\mlc_win64.exe"
#endif
  if kind != "ml" then return "" end if
  configured = proc.environment("MINILANG_ROOT")
  if typeof(configured) == "string" and configured != "" then
    candidate = _resolve(configured, executable)
    if fs.isFile(candidate) then return projects.abspath(candidate) end if
  end if
  best = ""
  best_version = -1
  fallback_path = ""
  base = root
  for depth = 0 to 5
    entries = fs.listDir(base)
    if typeof(entries) == "array" and len(entries) > 0 then
      for i = 0 to len(entries) - 1
        version = _release_compiler_version(entries[i], kind)
        if version <= best_version then continue end if
        candidate = _resolve(base, entries[i] + "\\" + executable)
        if fs.exists(candidate) then
          best = candidate
          best_version = version
        end if
      end for
    end if
    candidate_fallback = _resolve(base, fallback)
    if fallback_path == "" and fs.exists(candidate_fallback) then fallback_path = candidate_fallback end if
    base = _resolve(base, "..")
  end for
  if best != "" then return best end if
  if fallback_path != "" then return fallback_path end if
  // A new project can live anywhere, including outside the SDK checkout.
  base = _dirname(proc.executablePath())
  for i = 0 to 4
    candidate = _resolve(base, fallback)
    if fs.isFile(candidate) then return projects.abspath(candidate) end if
    base = _resolve(base, "..")
  end for
  return _resolve(root, fallback)
end function

/// Return the default self-hosted compiler path for a project.
/// @param project project value consumed by this operation.
function default_compiler(project)
  return workspace_compiler(project, "ml")
end function

/// Read a boolean option with a default fallback.
/// @param value Value consumed or transformed by the operation.
/// @param default_value default_value value consumed by this operation.
function _bool_value(value, default_value)
  if typeof(value) == "bool" then return value end if
  return default_value
end function

/// Read an integer option with a default fallback.
/// @param value Value consumed or transformed by the operation.
/// @param default_value default_value value consumed by this operation.
function _int_value(value, default_value)
  if typeof(value) == "int" then return value end if
  return default_value
end function

/// Read a string option with a default fallback.
/// @param value Value consumed or transformed by the operation.
/// @param default_value default_value value consumed by this operation.
function _string_value(value, default_value)
  if typeof(value) == "string" and value != "" then return value end if
  return default_value
end function

/// Build the compiler input, output, and log paths for a project.
/// @param project project value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param max_errors max_errors value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
/// @param extra_args extra_args value consumed by this operation.
function _compile_paths(project, compiler_override, keep_going, max_errors, subsystem, extra_args)
  // Walk collections defensively because project data can be partially populated.
  root = "."
  entry = "src\\main.ml"
  output = "build\\MiniIDE.exe"
  imports = ["src", "MiniLangCompilerML"]
  if typeof(project) == "struct" then
    root = project.root
    entry = project.entry
    output = project.output
    if typeof(project.import_paths) == "array" then imports = project.import_paths end if
  end if

  input_path = _resolve(root, entry)
  output_path = _resolve(root, projects.target_output(output))
  out_dir = _dirname(output_path)
  _ensure_dir(out_dir)

  log_path = _path_join(out_dir, "last_build.log")
  compiler = default_compiler(project)
  if typeof(compiler_override) == "string" and compiler_override != "" then
    compiler = _resolve(root, compiler_override)
  end if
  keep_going = _bool_value(keep_going, true)
  max_errors = _int_value(max_errors, 20)
  if max_errors < 1 then max_errors = 1 end if
  subsystem = _string_value(subsystem, "windows")
  extra_args = _string_value(extra_args, "")

  cmd = compiler_command(compiler) + " " + _q(input_path) + " " + _q(output_path)
  if keep_going then
    cmd = cmd + " --keep-going --max-errors " + max_errors
  end if
#if TARGET_OS == "linux"
  cmd = cmd + " --target linux-x64"
#else
  cmd = cmd + " --subsystem " + subsystem
#endif
  if len(imports) > 0 then
    for i = 0 to len(imports) - 1
      inc = imports[i]
      inc_path = _resolve(root, inc)
      cmd = cmd + " -I " + _q(inc_path)
    end for
  end if
  if extra_args != "" then cmd = cmd + " " + extra_args end if
  return [root, compiler, input_path, output_path, log_path, cmd]
end function

/// Create a completed build result for a job that could not be started.
/// @param log_path Path associated with log.
/// @param command_line command_line value consumed by this operation.
/// @param compiler compiler value consumed by this operation.
/// @param message Human-readable message associated with the operation.
function _failed_job(log_path, command_line, compiler, message)
  log_text = message
  fs.writeAllText(log_path, log_text)
  return BuildJob(void, void, -1, log_path, log_text, command_line, compiler, false, void)
end function

#if TARGET_OS == "linux"
/// Execute a process in a private group with stdout and stderr redirected.
/// @internal
function _launch(root, cmd, log_path, tool)
  child = ide_spawn(root, cmd, log_path)
  if child == 0 or child is void then return _failed_job(log_path, cmd, tool, "Could not start " + tool + " " + _read_log(log_path)) end if
  return BuildJob(child, void, STILL_ACTIVE, log_path, "", cmd, tool, true, void)
end function
#endif

/// Start a background tool with the same captured output and cancellation as builds.
/// @param root Working directory of the tool.
/// @param executable Native executable path.
/// @param args Quoted argument tail supplied by the caller.
/// @param log_path Path for captured stdout and stderr.
function start_tool(root, executable, args, log_path)
  cmd = compiler_command(executable) + " " + args
  _ensure_dir(_dirname(log_path))
  wr = fs.writeAllText(log_path, "")
  if typeof(wr) == "error" then return _failed_job(log_path, cmd, executable, "Tool start failed: cannot write " + log_path) end if
#if TARGET_OS == "linux"
  return _launch(root, cmd, log_path, executable)
#else
  sa = bytes(24, 0)
  _write_u32(sa, 0, 24)
  _write_ptr(sa, 8, 0)
  _write_u32(sa, 16, 1)
  log_handle = CreateFileWInherit(log_path, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, sa, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, void)
  if log_handle == INVALID_HANDLE_VALUE then return _failed_job(log_path, cmd, executable, "Tool start failed: cannot open " + log_path) end if
  si = bytes(104, 0)
  _write_u32(si, 0, 104)
  _write_u32(si, 60, STARTF_USESHOWWINDOW | STARTF_USESTDHANDLES)
  _write_u16(si, 64, SW_HIDE)
  _write_ptr(si, 88, log_handle)
  _write_ptr(si, 96, log_handle)
  pi = bytes(24, 0)
  ok = CreateProcessW(void, cmd, void, void, true, CREATE_NO_WINDOW, void, root, si, pi)
  CloseHandle(log_handle)
  if ok == false then return _failed_job(log_path, cmd, executable, "Tool start failed: CreateProcessW failed.\r\nCommand: " + cmd) end if
  return BuildJob(_read_ptr(pi, 0), _read_ptr(pi, 8), STILL_ACTIVE, log_path, "", cmd, executable, true, void)
#endif
end function

/// Start compile with options.
/// @param project project value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param max_errors max_errors value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
/// @param extra_args extra_args value consumed by this operation.
function start_compile_with_options(project, compiler_override, keep_going, max_errors, subsystem, extra_args)
  // Keep process setup and state capture together for reliable polling.
  parts = _compile_paths(project, compiler_override, keep_going, max_errors, subsystem, extra_args)
  root = parts[0]
  compiler = parts[1]
  log_path = parts[4]
  cmd = parts[5]

  wr = fs.writeAllText(log_path, "")
  if typeof(wr) == "error" then
    return _failed_job(log_path, cmd, compiler, "Build start failed: cannot write log file " + log_path)
  end if

#if TARGET_OS == "linux"
  return _launch(root, cmd, log_path, compiler)
#else
  sa = bytes(24, 0)
  _write_u32(sa, 0, 24)
  _write_ptr(sa, 8, 0)
  _write_u32(sa, 16, 1)

  log_handle = CreateFileWInherit(log_path, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, sa, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, void)
  if log_handle == INVALID_HANDLE_VALUE then
    return _failed_job(log_path, cmd, compiler, "Build start failed: cannot open log file " + log_path)
  end if

  si = bytes(104, 0)
  _write_u32(si, 0, 104)
  _write_u32(si, 60, STARTF_USESHOWWINDOW | STARTF_USESTDHANDLES)
  _write_u16(si, 64, SW_HIDE)
  _write_ptr(si, 88, log_handle)
  _write_ptr(si, 96, log_handle)

  pi = bytes(24, 0)
  ok = CreateProcessW(void, cmd, void, void, true, CREATE_NO_WINDOW | 4, void, root, si, pi)
  CloseHandle(log_handle)
  if ok == false then
    return _failed_job(log_path, cmd, compiler, "Build start failed: CreateProcessW failed.\r\nCommand: " + cmd)
  end if

  return _compilerJob(pi,log_path,cmd,compiler)
#endif
end function

/// Start a compile job using an explicit compiler path.
/// @param project project value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
function start_compile_with_compiler(project, compiler_override)
  return start_compile_with_options(project, compiler_override, true, 20, "windows", "")
end function

/// Build the executable and log paths used by a run job.
/// @param project project value consumed by this operation.
function _run_paths(project)
  root = "."
  output = "build\\MiniIDE.exe"
  run_args = ""
  working_dir = "."
  if typeof(project) == "struct" then
    root = project.root
    output = project.output
    run_args = project.run_args
    working_dir = project.working_dir
  end if
  output_path = _resolve(root, projects.target_output(output))
  out_dir = _dirname(output_path)
  _ensure_dir(out_dir)
  log_path = _path_join(out_dir, "last_run.log")
  cmd = _q(output_path)
  if typeof(run_args) == "string" and run_args != "" then cmd = cmd + " " + run_args end if
  cwd = _resolve(root, working_dir)
  if fs.exists(cwd) == false then cwd = root end if
  return [cwd, output_path, log_path, cmd]
end function

/// Return the test output path.
/// @param root root value consumed by this operation.
/// @param name Name of the affected item.
function _test_output_path(root, name)
  safe = name
  if typeof(safe) != "string" or safe == "" then safe = "tests" end if
  safe = s.replaceAll(safe, " ", "_")
  return _path_join(root, projects.target_output("build\\" + safe + "_tests.exe"))
end function

/// Build the input, output, and log paths for compiling tests.
/// @param project project value consumed by this operation.
/// @param test_entry_override test_entry_override value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param max_errors max_errors value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
/// @param extra_args extra_args value consumed by this operation.
function _test_compile_paths_for_entry(project, test_entry_override, compiler_override, keep_going, max_errors, subsystem, extra_args)
  // Walk collections defensively because project data can be partially populated.
  root = "."
  name = "MiniIDE"
  test_entry = "tests\\main_test.ml"
  imports = ["src", "MiniLangCompilerML"]
  if typeof(project) == "struct" then
    root = project.root
    name = project.name
    test_entry = project.test_entry
    if typeof(project.import_paths) == "array" then imports = project.import_paths end if
  end if
  if typeof(test_entry_override) == "string" and test_entry_override != "" then test_entry = test_entry_override end if

  input_path = _resolve(root, test_entry)
  output_path = _test_output_path(root, name)
  out_dir = _dirname(output_path)
  _ensure_dir(out_dir)

  log_path = _path_join(out_dir, "last_test_build.log")
  compiler = default_compiler(project)
  if typeof(compiler_override) == "string" and compiler_override != "" then
    compiler = _resolve(root, compiler_override)
  end if
  keep_going = _bool_value(keep_going, true)
  max_errors = _int_value(max_errors, 20)
  if max_errors < 1 then max_errors = 1 end if
  subsystem = _string_value(subsystem, "console")
  extra_args = _string_value(extra_args, "")

  cmd = compiler_command(compiler) + " " + _q(input_path) + " " + _q(output_path)
  if keep_going then
    cmd = cmd + " --keep-going --max-errors " + max_errors
  end if
#if TARGET_OS == "linux"
  cmd = cmd + " --target linux-x64"
#else
  cmd = cmd + " --subsystem " + subsystem
#endif
  if len(imports) > 0 then
    for i = 0 to len(imports) - 1
      inc = imports[i]
      inc_path = _resolve(root, inc)
      cmd = cmd + " -I " + _q(inc_path)
    end for
  end if
  if extra_args != "" then cmd = cmd + " " + extra_args end if
  return [root, compiler, input_path, output_path, log_path, cmd]
end function

/// Build the input, output, and log paths for compiling the configured tests.
/// @param project project value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param max_errors max_errors value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
/// @param extra_args extra_args value consumed by this operation.
function _test_compile_paths(project, compiler_override, keep_going, max_errors, subsystem, extra_args)
  return _test_compile_paths_for_entry(project, "", compiler_override, keep_going, max_errors, subsystem, extra_args)
end function

/// Clean file.
/// @param path Path of the file or directory used by the operation.
function _clean_file(path)
  if typeof(path) != "string" or path == "" then return [0, ""] end if
  if fs.exists(path) == false then return [0, ""] end if
  if fs.delete(path) then return [1, ""] end if
  return [0, "Could not delete: " + path + "\r\n"]
end function

/// Clean project.
/// @param project project value consumed by this operation.
function clean_project(project)
  // Walk collections defensively because project data can be partially populated.
  root = "."
  name = "MiniIDE"
  output = "build\\MiniIDE.exe"
  if typeof(project) == "struct" then
    root = project.root
    name = project.name
    output = project.output
  end if

  output_path = _resolve(root, projects.target_output(output))
  output_dir = _dirname(output_path)
  test_output = _test_output_path(root, name)
  test_dir = _dirname(test_output)
  targets = [
    output_path,
    _path_join(output_dir, "last_build.log"),
    _path_join(output_dir, "last_run.log"),
    test_output,
    _path_join(test_dir, "last_test_build.log"),
    _path_join(test_dir, "last_test_run.log")
  ]

  deleted = 0
  errors = ""
  for i = 0 to len(targets) - 1
    result = _clean_file(targets[i])
    deleted = deleted + result[0]
    errors = errors + result[1]
  end for

  text = "Clean: removed " + deleted + " file(s)."
  if errors != "" then text = text + "\r\n" + errors end if
  return text
end function

/// Start test compile with options.
/// @param project project value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param max_errors max_errors value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
/// @param extra_args extra_args value consumed by this operation.
function start_test_compile_with_options(project, compiler_override, keep_going, max_errors, subsystem, extra_args)
  // Keep process setup and state capture together for reliable polling.
  parts = _test_compile_paths(project, compiler_override, keep_going, max_errors, subsystem, extra_args)
  root = parts[0]
  compiler = parts[1]
  input_path = parts[2]
  log_path = parts[4]
  cmd = parts[5]

  if fs.exists(input_path) == false then
    return _failed_job(log_path, cmd, compiler, "Test build start failed: test entry not found.\r\nExpected: " + input_path)
  end if

  wr = fs.writeAllText(log_path, "")
  if typeof(wr) == "error" then
    return _failed_job(log_path, cmd, compiler, "Test build start failed: cannot write log file " + log_path)
  end if

#if TARGET_OS == "linux"
  return _launch(root, cmd, log_path, compiler)
#else
  sa = bytes(24, 0)
  _write_u32(sa, 0, 24)
  _write_ptr(sa, 8, 0)
  _write_u32(sa, 16, 1)

  log_handle = CreateFileWInherit(log_path, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, sa, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, void)
  if log_handle == INVALID_HANDLE_VALUE then
    return _failed_job(log_path, cmd, compiler, "Test build start failed: cannot open log file " + log_path)
  end if

  si = bytes(104, 0)
  _write_u32(si, 0, 104)
  _write_u32(si, 60, STARTF_USESHOWWINDOW | STARTF_USESTDHANDLES)
  _write_u16(si, 64, SW_HIDE)
  _write_ptr(si, 88, log_handle)
  _write_ptr(si, 96, log_handle)

  pi = bytes(24, 0)
  ok = CreateProcessW(void, cmd, void, void, true, CREATE_NO_WINDOW | 4, void, root, si, pi)
  CloseHandle(log_handle)
  if ok == false then
    return _failed_job(log_path, cmd, compiler, "Test build start failed: CreateProcessW failed.\r\nCommand: " + cmd)
  end if

  return _compilerJob(pi,log_path,cmd,compiler)
#endif
end function

/// Start compiling a specific test file as the test entry.
/// @param project project value consumed by this operation.
/// @param test_file test_file value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param max_errors max_errors value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
/// @param extra_args extra_args value consumed by this operation.
function start_test_file_compile_with_options(project, test_file, compiler_override, keep_going, max_errors, subsystem, extra_args)
  // Keep process setup and state capture together for reliable polling.
  parts = _test_compile_paths_for_entry(project, test_file, compiler_override, keep_going, max_errors, subsystem, extra_args)
  root = parts[0]
  compiler = parts[1]
  input_path = parts[2]
  log_path = parts[4]
  cmd = parts[5]

  if fs.exists(input_path) == false then
    return _failed_job(log_path, cmd, compiler, "Test build start failed: test file not found.\r\nExpected: " + input_path)
  end if

  wr = fs.writeAllText(log_path, "")
  if typeof(wr) == "error" then
    return _failed_job(log_path, cmd, compiler, "Test build start failed: cannot write log file " + log_path)
  end if

#if TARGET_OS == "linux"
  return _launch(root, cmd, log_path, compiler)
#else
  sa = bytes(24, 0)
  _write_u32(sa, 0, 24)
  _write_ptr(sa, 8, 0)
  _write_u32(sa, 16, 1)

  log_handle = CreateFileWInherit(log_path, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, sa, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, void)
  if log_handle == INVALID_HANDLE_VALUE then
    return _failed_job(log_path, cmd, compiler, "Test build start failed: cannot open log file " + log_path)
  end if

  si = bytes(104, 0)
  _write_u32(si, 0, 104)
  _write_u32(si, 60, STARTF_USESHOWWINDOW | STARTF_USESTDHANDLES)
  _write_u16(si, 64, SW_HIDE)
  _write_ptr(si, 88, log_handle)
  _write_ptr(si, 96, log_handle)

  pi = bytes(24, 0)
  ok = CreateProcessW(void, cmd, void, void, true, CREATE_NO_WINDOW | 4, void, root, si, pi)
  CloseHandle(log_handle)
  if ok == false then
    return _failed_job(log_path, cmd, compiler, "Test build start failed: CreateProcessW failed.\r\nCommand: " + cmd)
  end if

  return _compilerJob(pi,log_path,cmd,compiler)
#endif
end function

/// Build the executable and log paths used by a test run job.
/// @param project project value consumed by this operation.
function _test_run_paths(project)
  root = "."
  name = "MiniIDE"
  if typeof(project) == "struct" then
    root = project.root
    name = project.name
  end if
  output_path = _test_output_path(root, name)
  out_dir = _dirname(output_path)
  _ensure_dir(out_dir)
  log_path = _path_join(out_dir, "last_test_run.log")
  cmd = _q(output_path)
  return [root, output_path, log_path, cmd]
end function

/// Start test output.
/// @param project project value consumed by this operation.
function start_test_output(project)
  // Keep process setup and state capture together for reliable polling.
  parts = _test_run_paths(project)
  root = parts[0]
  output_path = parts[1]
  log_path = parts[2]
  cmd = parts[3]

  if fs.exists(output_path) == false then
    return _failed_job(log_path, cmd, output_path, "Test run start failed: executable not found.\r\nExpected: " + output_path + "\r\nPlease run tests again after a successful test build.")
  end if

  wr = fs.writeAllText(log_path, "")
  if typeof(wr) == "error" then
    return _failed_job(log_path, cmd, output_path, "Test run start failed: cannot write log file " + log_path)
  end if

#if TARGET_OS == "linux"
  return _launch(root, cmd, log_path, output_path)
#else
  sa = bytes(24, 0)
  _write_u32(sa, 0, 24)
  _write_ptr(sa, 8, 0)
  _write_u32(sa, 16, 1)

  log_handle = CreateFileWInherit(log_path, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, sa, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, void)
  if log_handle == INVALID_HANDLE_VALUE then
    return _failed_job(log_path, cmd, output_path, "Test run start failed: cannot open log file " + log_path)
  end if

  si = bytes(104, 0)
  _write_u32(si, 0, 104)
  _write_u32(si, 60, STARTF_USESHOWWINDOW | STARTF_USESTDHANDLES)
  _write_u16(si, 64, SW_HIDE)
  _write_ptr(si, 88, log_handle)
  _write_ptr(si, 96, log_handle)

  pi = bytes(24, 0)
  ok = CreateProcessW(void, cmd, void, void, true, CREATE_NO_WINDOW, void, root, si, pi)
  CloseHandle(log_handle)
  if ok == false then
    return _failed_job(log_path, cmd, output_path, "Test run start failed: CreateProcessW failed.\r\nCommand: " + cmd)
  end if

  process = _read_ptr(pi, 0)
  thread = _read_ptr(pi, 8)
  return BuildJob(process, thread, STILL_ACTIVE, log_path, "", cmd, output_path, true, void)
#endif
end function

/// Return true when source files are newer than the built output.
/// @param project project value consumed by this operation.
function needs_recompile(project)
  // Walk collections defensively because project data can be partially populated.
  parts = _run_paths(project)
  root = parts[0]
  output_path = parts[1]
  output_time = _file_write_time(output_path)
  if output_time < 0 then return true end if

  checked = false
  if typeof(project) == "struct" and typeof(project.files) == "array" then
    if len(project.files) > 0 then
      for i = 0 to len(project.files) - 1
        f = project.files[i]
        if typeof(f) == "struct" and f.is_dir == false and _is_source_file(f.path) then
          checked = true
          t = _file_write_time(f.path)
          if t > output_time then return true end if
        end if
      end for
    end if
  end if

  if typeof(project) == "struct" then
    cfg = _path_join(root, ".miniide.cfg")
    tcfg = _file_write_time(cfg)
    if tcfg > output_time then return true end if
    if checked == false then
      entry_path = _resolve(root, project.entry)
      tentry = _file_write_time(entry_path)
      if tentry > output_time then return true end if
    end if
  end if

  return false
end function

/// Start run output.
/// @param project project value consumed by this operation.
function start_run_output(project)
  // Keep process setup and state capture together for reliable polling.
  parts = _run_paths(project)
  root = parts[0]
  output_path = parts[1]
  log_path = parts[2]
  cmd = parts[3]

  if fs.exists(output_path) == false then
    return _failed_job(log_path, cmd, output_path, "Run start failed: executable not found.\r\nExpected: " + output_path + "\r\nPlease compile first.")
  end if

  wr = fs.writeAllText(log_path, "")
  if typeof(wr) == "error" then
    return _failed_job(log_path, cmd, output_path, "Run start failed: cannot write log file " + log_path)
  end if

#if TARGET_OS == "linux"
  return _launch(root, cmd, log_path, output_path)
#else
  sa = bytes(24, 0)
  _write_u32(sa, 0, 24)
  _write_ptr(sa, 8, 0)
  _write_u32(sa, 16, 1)

  log_handle = CreateFileWInherit(log_path, GENERIC_WRITE, FILE_SHARE_READ | FILE_SHARE_WRITE, sa, CREATE_ALWAYS, FILE_ATTRIBUTE_NORMAL, void)
  if log_handle == INVALID_HANDLE_VALUE then
    return _failed_job(log_path, cmd, output_path, "Run start failed: cannot open log file " + log_path)
  end if

  si = bytes(104, 0)
  _write_u32(si, 0, 104)
  _write_u32(si, 60, STARTF_USESHOWWINDOW | STARTF_USESTDHANDLES)
  // GUI applications must receive a visible first ShowWindow command.
  if projects.has_ext(project.entry, ".mson") then
    _write_u16(si, 64, 1)
  else
    _write_u16(si, 64, SW_HIDE)
  end if
  _write_ptr(si, 88, log_handle)
  _write_ptr(si, 96, log_handle)

  pi = bytes(24, 0)
  ok = CreateProcessW(void, cmd, void, void, true, CREATE_NO_WINDOW, void, root, si, pi)
  CloseHandle(log_handle)
  if ok == false then
    return _failed_job(log_path, cmd, output_path, "Run start failed: CreateProcessW failed.\r\nCommand: " + cmd)
  end if

  process = _read_ptr(pi, 0)
  thread = _read_ptr(pi, 8)
  return BuildJob(process, thread, STILL_ACTIVE, log_path, "", cmd, output_path, true, void)
#endif
end function

/// Return true when a build job was started successfully.
/// @param job job value consumed by this operation.
function job_started(job)
  return typeof(job) == "struct" and job.started
end function

/// Return the current or completed build log text.
/// @param job job value consumed by this operation.
function job_log(job)
  if typeof(job) != "struct" then return "" end if
  text = _read_log(job.log_path)
  if text != "" then job.log_text = text end if
  if text == "" and typeof(job.log_text) == "string" then return job.log_text end if
  return text
end function

/// Return the known exit code for a build job.
/// @param job job value consumed by this operation.
function job_exit_code(job)
  if typeof(job) != "struct" then return -1 end if
  if job.started == false then return job.exit_code end if
#if TARGET_OS == "linux"
  return ide_status(job.process)
#else
  code = bytes(4, 0)
  ok = GetExitCodeProcess(job.process, code)
  if ok == false then return -1 end if
  return _read_u32(code, 0)
#endif
end function

/// Return true when a build job is still running.
/// @param job job value consumed by this operation.
function job_is_running(job)
  return job_exit_code(job) == STILL_ACTIVE
end function

/// Close native process handles held by a build job.
/// @param job job value consumed by this operation.
function close_job(job)
  if typeof(job) != "struct" then return job end if
#if TARGET_OS == "linux"
  if job.process is void == false then ide_job_free(job.process) end if
  job.process = void
  return job
#else
  if not (job.group is void) then CloseHandle(job.group); job.group = void end if
  if job.thread is void then
  else
    CloseHandle(job.thread)
  end if
  if job.process is void then
  else
    CloseHandle(job.process)
  end if
  job.thread = void
  job.process = void
  return job
#endif
end function

/// Terminate a running build job and preserve its latest log text.
/// @param job job value consumed by this operation.
function stop_job(job)
  if typeof(job) != "struct" then return job end if
  text = job_log(job)
  if job.started then
    if job.process is void then
    else
      if job_is_running(job) then
#if TARGET_OS == "linux"
        ide_stop(job.process)
#else
        if job.group is void or not TerminateJobObject(job.group,1) then TerminateProcess(job.process, 1) end if
        WaitForSingleObject(job.process,500)
#endif
        text = job_log(job)
        if text != "" then text = text + "\r\n" end if
        text = text + "Process stopped by MiniIDE."
        fs.writeAllText(job.log_path, text)
        job.log_text = text
        job.exit_code = 1
      end if
    end if
  end if
  job = close_job(job)
  job.started = false
  return job
end function

/// Run a compile job synchronously with explicit build options.
/// @param project project value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param max_errors max_errors value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
/// @param extra_args extra_args value consumed by this operation.
function compile_with_options(project, compiler_override, keep_going, max_errors, subsystem, extra_args)
  job = start_compile_with_options(project, compiler_override, keep_going, max_errors, subsystem, extra_args)
  if job_started(job) == false then
    return BuildResult(job.exit_code, job.log_path, job.log_text, parse_diagnostics(job.log_text))
  end if
  while job_is_running(job)
#if TARGET_OS == "linux"
    clock.sleep(30)
#else
    Sleep(30)
#endif
  end while
  rc = job_exit_code(job)
  log_text = job_log(job)
  job = close_job(job)
  return BuildResult(rc, job.log_path, log_text, parse_diagnostics(log_text))
end function

/// Run a compile job synchronously with an explicit compiler path.
/// @param project project value consumed by this operation.
/// @param compiler_override compiler_override value consumed by this operation.
function compile_with_compiler(project, compiler_override)
  return compile_with_options(project, compiler_override, true, 20, "windows", "")
end function

/// Run a compile job synchronously using project defaults.
/// @param project project value consumed by this operation.
function compile(project)
  return compile_with_compiler(project, "")
end function
