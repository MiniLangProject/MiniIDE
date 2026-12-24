// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Per-user session snapshots, recovery buffers and conflict-aware editor saves.
package editor.session

import std.bytes as by
import std.ds.hashmap as hm
import std.fs as fs
import std.json as json
import std.process as proc
import std.string as s
import "git/atomic.ml" as atomic
import "git/hash.ml" as digest
import "project/project.ml" as projects

#if TARGET_OS == "linux"
/// @internal
extern function ide_reserve_private(path as cstr) from "$ORIGIN/libminiide.so" returns int
/// @internal
extern function ide_prepare_save(path as cstr, original as cstr) from "$ORIGIN/libminiide.so" returns bool
/// @internal
extern function ide_private_dir(path as cstr) from "$ORIGIN/libminiide.so" returns bool
#else
/// @internal
extern function GetFileAttributesW(path as wstr) from "kernel32.dll" returns u32
#endif

/// @internal
struct Workspace
  root, dir, positions, last, changed, lastTick, recovered, warning
end struct

/// @internal
function _key(path)
  return by.toHex(digest.sha1(bytes(path)))
end function

/// Canonical editor representation, preserving the original disk line endings on save.
/// @param text Document contents.
function normalized(text)
  return s.replaceAll(s.replaceAll(text, "\r\n", "\n"), "\r", "\n")
end function

/// @internal
function _publish(path, text, original = void, replace = true)
  // Reserve beside the destination; publishing must never delete it first.
  temp = path + ".miniide.tmp"
  // An interrupted save can leave a temporary file. Never reuse or remove it.
  for i = 1 to 64
    if not fs.exists(temp) then break end if
    temp = path + ".miniide.tmp." + i
  end for
#if TARGET_OS == "linux"
  fd = ide_reserve_private(temp)
  if fd == -1 then return error(7510, "File busy or unavailable: " + temp) end if
#else
  fd = try(atomic.reserve(temp))
  if typeof(fd) == "error" then return error(7510, "File busy or unavailable: " + temp) end if
#endif
  ok = try(atomic.finish(fd, bytes(text)))
  if typeof(ok) == "error" then fs.delete(temp); return error(7511, "Could not flush " + temp) end if
  if typeof(original) == "string" then
    current = try(fs.readAllText(path))
    if typeof(current) != "string" or current != original then
      fs.delete(temp)
      return error(7512, "File changed on disk. Reload from Disk before saving: " + path)
    end if
#if TARGET_OS == "linux"
    if not ide_prepare_save(temp, path) then fs.delete(temp); return error(7513, "Read-only file or link: " + path) end if
#else
    if (GetFileAttributesW(path) & 1025) != 0 then fs.delete(temp); return error(7513, "Read-only file or link: " + path) end if
#endif
  end if
  result = try(atomic.publish(temp, path, replace))
  if typeof(result) == "error" then fs.delete(temp); return error(7514, "Could not replace " + path) end if
  return true
end function

/// @internal
function _make_dir(path)
#if TARGET_OS == "linux"
  return ide_private_dir(path)
#else
  ok = try(atomic.ensureDirectory(path))
  return typeof(ok) != "error"
#endif
end function

/// Keep private drafts outside the working tree and out of version control.
/// @param root Project root directory.
function create(root)
  root = projects.abspath(root)
  dir = proc.environment("MINIIDE_STATE_DIR")
  if typeof(dir) != "string" or dir == "" then
#if TARGET_OS == "linux"
    home = proc.environment("HOME")
    if typeof(home) == "string" and home != "" then dir = fs.joinPath(home, ".miniide") end if
#else
    home = proc.environment("LOCALAPPDATA")
    if typeof(home) == "string" and home != "" then dir = fs.joinPath(home, "MiniIDE") end if
#endif
  end if
  if typeof(dir) != "string" or dir == "" or not _make_dir(dir) then dir = "" end if
  if dir != "" then
    dir = fs.joinPath(dir, _key(root))
    if not _make_dir(dir) then dir = "" end if
  end if
  warning = ""
  if dir == "" then warning = "Session storage unavailable. Recovery and history disabled." end if
  return Workspace(root, dir, hm.HashMap.new(), "", hm.HashMap.new(), 0, 0, warning)
end function

/// @internal
function _history_path(ws, path)
  return fs.joinPath(ws.dir, _key(path) + ".previous")
end function

/// Read the version immediately before the most recent successful editor write.
/// @param ws Per-project session and recovery state.
/// @param path Local file path.
function previous(ws, path)
  if ws.dir == "" then return error(7515, "Session storage is unavailable.") end if
  return fs.readAllText(_history_path(ws, path))
end function

/// Reject stale buffers even if a build or Save All triggered the write.
/// @param ws Per-project session and recovery state.
/// @param path Local file path.
/// @param text Document contents.
/// @param expected Last saved text used to detect external changes.
function save(ws, path, text, expected)
  disk = try(fs.readAllText(path))
  if typeof(disk) != "string" then return error(7516, "File was moved, deleted or cannot be read: " + path) end if
  base = normalized(disk)
  if base == text then return true end if
  if base != expected then return error(7517, "External changes detected. Review the file and use File > Reload from Disk: " + path) end if
  if s.indexOf(disk, "\r\n", 0) >= 0 then text = s.replaceAll(text, "\n", "\r\n") end if
  if ws.dir != "" then
    stored = try(_publish(_history_path(ws, path), disk))
    if typeof(stored) == "error" then return stored end if
  end if
  result = try(_publish(path, text, disk))
  if typeof(result) != "error" then ws.changed.remove(path) end if
  return result
end function

/// @internal
function _allowed(ws, path)
  if typeof(path) != "string" or path == "" or s.startsWith(path, "miniide://") then return false end if
  absolute = projects.abspath(path)
  prefix = fs.joinPath(ws.root, "")
#if TARGET_OS == "windows"
  absolute = s.toLowerAscii(absolute)
  prefix = s.toLowerAscii(prefix)
#endif
  if not s.startsWith(absolute, prefix) or len(absolute) <= len(prefix) then return false end if
  if s.endsWith(prefix, "/") or s.endsWith(prefix, "\\") then return true end if
  return absolute[len(prefix)] == "/" or absolute[len(prefix)] == "\\"
end function

/// Session metadata contains only local project paths, never commands.
/// @param ws Per-project session and recovery state.
function load(ws)
  empty = [[], "", []]
  if ws.dir == "" then return empty end if
  raw = try(fs.readAllText(fs.joinPath(ws.dir, "session.json")))
  if typeof(raw) != "string" then return empty end if
  ws.last = raw
  data = try(json.parse(raw))
  if typeof(data) != "array" or len(data) != 3 or typeof(data[0]) != "array" or typeof(data[1]) != "string" or typeof(data[2]) != "array" then return empty end if
  tabs = []
  for each row in data[0]
    if typeof(row) != "array" or len(row) != 4 then continue end if
    path = row[0]
    if not _allowed(ws, path) then continue end if
    if s.endsWith(s.toLowerAscii(path), ".mlproj") then continue end if
    if typeof(row[1]) != "int" or row[1] < 0 then continue end if
    if typeof(row[2]) != "string" or typeof(row[3]) != "string" then continue end if
    if not fs.isFile(path) and row[2] == row[3] then continue end if
    ws.positions.set(path, row[1])
    tabs = tabs + [row]
  end for
  breaks = []
  for each key in data[2]
    if typeof(key) == "string" and s.indexOf(key, "\n", 0) < 0 then breaks = breaks + [key] end if
  end for
  return [tabs, data[1], breaks]
end function

/// Capture unsaved text together with its original base for conflict checks.
/// @param ws Per-project session and recovery state.
/// @param st Current IDE state.
/// @param discard Remove recovery drafts when true.
function checkpoint(ws, st, discard)
  if ws.dir == "" then return false end if
  rows = []
  i = -1
  for each path in st.open_files
    i = i + 1
    if not _allowed(ws, path) then continue end if
    draft = ""
    base = ""
    if not discard and st.open_dirty[i] then
      draft = st.open_texts[i]
      base = st.open_saved_texts[i]
    end if
    rows = rows + [[path, ws.positions.getOr(path, 0), draft, base]]
  end for
  data = json.stringify([rows, st.current_file, st.debug_breakpoints])
  if typeof(data) != "string" or data == ws.last then return true end if
  file = fs.joinPath(ws.dir, "session.json")
  if fs.exists(file) then
    previous_data = try(fs.readAllText(file))
    if typeof(previous_data) != "string" or previous_data != ws.last then
      ws.warning = "Another window updated the session. Recovery paused."
      return false
    end if
  end if
  result = try(_publish(file, data))
  if typeof(result) == "error" then ws.warning = result.message; return false end if
  ws.last = data
  return true
end function
