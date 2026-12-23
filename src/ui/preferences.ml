// SPDX-License-Identifier: Apache-2.0
//! Per-user workspace arrangement and extra command bindings.
package ui.preferences

import std.fs as fs
import std.ds.hashmap as hm
import std.json as json
import "editor/session.ml" as session
import "ui/desktop.ml" as desktop
import "ui/choices.ml" as choices
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

_path = ""
_values = [0, 0, 0, 0, 0]
_bindings = []
_keys = "BJKLNQRW"

_treeFile = ""
_treeLast = ""

/// Persist directory paths only. Native item handles change on every reload.
/// @param st Current IDE state.
function saveTree(st)
  global _treeFile
  global _treeLast
  if _treeFile == "" or len(st.tree_handles) == 0 then return end if
  opened = []
  for i = 0 to len(st.tree_handles)-1
    if st.tree_is_dir[i] and win.tree_expanded(st.tree,st.tree_handles[i]) then
      opened = opened + [st.tree_paths[i]]
    end if
  end for
  data = json.stringify(opened)
  if data == _treeLast then return end if
  if session._publish(_treeFile,data) then _treeLast = data end if
end function

/// @internal
function relocate(st, dir)
  global _treeFile
  global _treeLast
  global _path
  _treeFile = ""
  _path = ""
  if dir == "" then return end if
  _path = fs.joinPath(dir,"workspace.json")
  _store(st)
  _treeFile = fs.joinPath(dir,"tree.json")
  _treeLast = ""
  saveTree(st)
end function

/// Ignore stale paths and never open a file from saved tree metadata.
/// @param st Current IDE state.
function restoreTree(st)
  global _treeFile
  global _treeLast
  _treeFile = ""
  _treeLast = "[]"
  dir = session.create(st.project.root).dir
  if dir == "" then return end if
  _treeFile = fs.joinPath(dir,"tree.json")
  if not fs.isFile(_treeFile) then return end if
  data = try(fs.readAllText(_treeFile))
  if typeof(data) != "string" then return end if
  paths = json.tryParse(data)
  if typeof(paths) != "array" then return end if
  _treeLast = data
  opened = hm.HashMap.new()
  for each path in paths
    if typeof(path) == "string" then opened.set(path,true) end if
  end for
  for i = 0 to len(st.tree_handles)-1
    if st.tree_is_dir[i] and opened.has(st.tree_paths[i]) then win.tree_expand(st.tree,st.tree_handles[i]) end if
  end for
end function

/// Read validated indices only. Commands are looked up in the current palette.
/// @param dir Private project session directory.
function load(dir)
  global _path
  global _values
  global _bindings
  _path = ""
  _values = [0, 0, 0, 0, 0]
  _bindings = []
  if dir == "" then return end if
  _path = fs.joinPath(dir, "workspace.json")
  if not fs.isFile(_path) then return end if
  raw = try(fs.readAllText(_path))
  if typeof(raw) != "string" then return end if
  data = json.tryParse(raw)
  if typeof(data) != "array" or len(data) != 2 then return end if
  limits = [1, 1, 1, 4, 4]
  if typeof(data[0]) == "array" and len(data[0]) == 5 then
    for i = 0 to 4
      n = data[0][i]
      if typeof(n) == "int" and n >= 0 and n <= limits[i] then _values[i] = n end if
    end for
  end if
  if typeof(data[1]) == "array" and len(data[1]) <= 8 then
    for each item in data[1]
      if typeof(item) == "array" and len(item) == 2 and typeof(item[0]) == "string" and typeof(item[1]) == "int" then
        _bindings = _bindings + [item]
      end if
    end for
  end if
end function

/// Read the current docking positions, minimap state and size presets.
function layout()
  global _values
  return _values
end function

/// Publish workspace preferences alongside the current session.
/// @param st Current IDE state.
function _store(st)
  global _values
  global _bindings
  global _path
  if _path != "" then
    ok = try(session._publish(_path, json.stringify([_values, _bindings])))
    if ok == true then return end if
  end if
  win.message_box(st.hwnd, "Preferences could only be applied for this session.", "MiniIDE", 0)
end function

/// Show or hide the code overview for this project.
/// @param st Current IDE state.
function toggleMap(st)
  global _values
  _values[2] = 1 - _values[2]
  _store(st)
end function

/// Edit and persist panel layout choices.
/// @param st Current IDE state.
function configure(st)
  global _values
  dlg = desktop.dialog("Workspace layout", 508, 396)
  if dlg is void then return end if
  names = ["Project tree", "Tool panel", "Code minimap", "Tree width", "Panel height"]
  options = [["Left", "Right"], ["Bottom", "Top"], ["Hidden", "Visible"], ["Automatic", "160", "240", "320", "400"], ["Automatic", "160", "220", "280", "340"]]
  fields = []
  for i = 0 to 4
    desktop.widget(dlg, "label", 0, names[i], st.font_ui, 22, 24 + 55*i, 168, 26)
    field = desktop.widget(dlg, "choice", 2340+i, "", st.font_ui, 208, 21+55*i, 268, 180)
    for each item in options[i]
      win.combo_add(field, item)
    end for
    win.combo_setsel(field, _values[i])
    fields = fields + [field]
  end for
  desktop.widget(dlg, "button", 2345, "Reset", st.font_ui, 22, 302, 118, 34)
  desktop.widget(dlg, "button", 2346, "Apply", st.font_ui, 228, 302, 118, 34)
  desktop.widget(dlg, "button", 2347, "Cancel", st.font_ui, 358, 302, 118, 34)
  desktop.show(dlg)
  while true
    cmd = choices.poll(dlg, 2346)
    if cmd == 0 or cmd == 2347 then break end if
    if cmd == 2345 then
      for each field in fields
        win.combo_setsel(field, 0)
      end for
    end if
    if cmd == 2346 then
      for i = 0 to 4
        value = win.combo_getsel(fields[i])
        if value >= 0 then _values[i] = value end if
      end for
      _store(st)
      break
    end if
  end while
  desktop.finishDialog(dlg)
end function

/// Resolve a Ctrl+Shift key to an assigned command ID or zero.
/// @param key Virtual key code.
function lookup(key)
  global _keys
  global _bindings
  for i = 0 to len(_keys)-1
    if key == bytes(_keys)[i] then
      for each b in _bindings
        if b[0] == _keys[i] then return b[1] end if
      end for
    end if
  end for
  return 0
end function

/// Choose an available key and a command from the current palette.
/// @param st Current IDE state.
/// @param ids Command identifiers in palette order.
/// @param labels Matching command captions.
function shortcuts(st, ids, labels)
  global _keys
  global _bindings
  rows = []
  for i = 0 to len(_keys)-1
    cmd = lookup(bytes(_keys)[i])
    name = "Unassigned"
    for j = 0 to len(ids)-1
      if ids[j] == cmd then name = labels[j] end if
    end for
    rows = rows + [["Ctrl+Shift+" + _keys[i] + "      " + name, _keys[i]]]
  end for
  key = choices.pick(st, "Keyboard shortcuts", rows, "Change...")
  if key == "" then return end if
  rows = [["Unassigned", 0]]
  for j = 0 to len(ids)-1
    rows = rows + [[labels[j], ids[j]]]
  end for
  cmd = choices.pick(st, "Ctrl+Shift+" + key, rows, "Assign")
  if typeof(cmd) != "int" then return end if
  updated = []
  for each b in _bindings
    if b[0] != key then updated = updated + [b] end if
  end for
  if cmd > 0 then updated = updated + [[key, cmd]] end if
  _bindings = updated
  _store(st)
end function

/// Snap a dropped panel divider to the closest available size and edge.
/// @param st Current IDE state.
/// @param tree True for a tree divider drag, false for the tool panel.
/// @param x Horizontal client coordinate.
/// @param y Vertical client coordinate.
function drop(st, tree, x, y)
  global _values
  if x < 0 or y < 0 or x >= st.last_w or y >= st.last_h then return end if
  if tree then
    _values[0] = 0
    size = x
    if x > st.last_w div 2 then
      _values[0] = 1
      size = st.last_w - x
    end if
    slot = (size + 40) div 80 - 1
    if slot < 1 then slot = 1 end if
    if slot > 4 then slot = 4 end if
    _values[3] = slot
  else
    _values[1] = 0
    size = st.last_h - 23 - y
    if y < (st.last_h + 53) div 2 then
      _values[1] = 1
      size = y - 76
    end if
    slot = (size - 70) div 60
    if slot < 1 then slot = 1 end if
    if slot > 4 then slot = 4 end if
    _values[4] = slot
  end if
  _store(st)
end function
