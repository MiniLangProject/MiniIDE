// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Debugger settings and read-only inspection of a paused snapshot.
package ui.debug_inspector
import std.fs as fs
import std.json as json
import std.string as s
import "editor/session.ml" as session
import "ui/desktop.ml" as desktop
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

/// Settings are private to the user and project, independently of build products.
/// @param ws Per-project session and recovery state.
/// @param directory Debugger session directory.
function settings_path(ws, directory)
  if typeof(ws) == "struct" and ws.dir != "" then return fs.joinPath(ws.dir, "debug.json") end if
  return fs.joinPath(directory, "settings.json")
end function

/// @internal
function _load(path)
  raw = try(fs.readAllText(path))
  if typeof(raw) != "string" then return [[], []] end if
  data = json.tryParse(raw)
  if typeof(data) != "array" or len(data) != 2 or typeof(data[0]) != "array" or typeof(data[1]) != "array" then return [[], []] end if
  for each expr in data[0]
    if typeof(expr) != "string" then return [[], []] end if
  end for
  for each row in data[1]
    if typeof(row) != "array" or len(row) != 2 or typeof(row[0]) != "string" or typeof(row[1]) != "string" then return [[], []] end if
  end for
  return data
end function

/// Return saved conditions keyed by the same source locations used by F9.
/// @param path Local file path.
function conditions(path)
  return _load(path)[1]
end function

/// Return an empty string for unconditional breakpoints.
/// @param items Entries to search or extend.
/// @param key Breakpoint lookup key.
function lookup(items, key)
  for each row in items
    if row[0] == key then return row[1] end if
  end for
  return ""
end function

/// Save one condition, removing an old condition for the same location.
/// @param path Local file path.
/// @param key Breakpoint lookup key.
/// @param expr Conditional expression, or empty to clear it.
function set_condition(path, key, expr)
  data = _load(path)
  retained = []
  for each row in data[1]
    if row[0] != key then retained = retained + [row] end if
  end for
  if expr != "" then retained = retained + [[key, expr]] end if
  ok = try(session._publish(path, json.stringify([data[0], retained])))
  return typeof(ok) != "error"
end function

/// @internal
function _event(dlg, msg, primary, cancel)
  code = win.msg_message(msg)
  hwnd = win.msg_hwnd(msg)
  if code == win.WM_QUIT or (code == win.WM_CLOSE and hwnd == dlg) then return cancel end if
  if code == win.WM_KEYDOWN then
    if win.msg_wparam_u32(msg) == win.VK_ESCAPE then return cancel end if
    if win.msg_wparam_u32(msg) == win.VK_RETURN then return primary end if
  end if
  if code == win.WM_COMMAND and hwnd == dlg then
    id = win.msg_command_id(msg)
    if id == 2102 and win.msg_command_notify(msg) == win.LBN_DBLCLK then return 2104 end if
    return id
  end if
  win.dispatch_event(msg)
  return 0
end function

/// Prompt for a side-effect-free expression at the selected source line.
/// @param st Current IDE state.
/// @param key Breakpoint lookup key.
/// @param initial Initial expression shown in the input field.
function condition(st, key, initial)
  dlg = desktop.dialog("Conditional Breakpoint", 588, 194)
  if dlg is void then return void end if
  font = st.font_ui
  desktop.widget(dlg, "label", 0, "Break at " + key + " when", font, 16, 16, 550, 24)
  field = desktop.widget(dlg, "input", 2111, initial, font, 16, 48, 554, 30)
  desktop.widget(dlg, "label", 0, "Example   count > 2 && items[0] == 5      Leave blank to always stop.", font, 16, 88, 554, 26)
  desktop.widget(dlg, "button", 2112, "Set Breakpoint", font, 274, 135, 160, 34)
  desktop.widget(dlg, "button", 2113, "Cancel", font, 445, 135, 125, 34)
  desktop.show(dlg)
  win.focus_control(field)
  win.edit_select_all(field)
  result = void
  done = false
  msg = bytes(48, 0)
  while not done and win.is_alive(dlg)
    while win.next_event(msg)
      id = _event(dlg, msg, 2112, 2113)
      if id == 2113 then done = true; break end if
      if id == 2112 then
        text = s.trim(win.get_control_text(field))
        if len(text) > 256 then
          win.message_box(dlg, "Use up to 256 characters.", "Conditional Breakpoint", 0)
        else
          result = text
          done = true
          break
        end if
      end if
    end while
    win.sleep_ms(15)
  end while
  desktop.finishDialog(dlg)
  win.focus_control(st.editor)
  return result
end function

/// @internal
function _snapshot(raw, watches)
  if typeof(raw) == "string" then
    data = json.tryParse(raw)
    if typeof(data) == "array" and len(data) == 2 and typeof(data[0]) == "array" and typeof(data[1]) == "string" then
      valid = true
      for each row in data[0]
        if typeof(row) != "array" or len(row) != 5 or typeof(row[0]) != "int" or typeof(row[1]) != "string" or typeof(row[2]) != "string" or typeof(row[3]) != "string" or typeof(row[4]) != "int" then valid = false; break end if
      end for
      if valid then return data end if
    end if
  end if
  rows = []
  for each expr in watches
    rows = rows + [[0, expr, "", "waiting for pause", len(rows)]]
  end for
  return [rows, "Start debugging to inspect values. Watches update at each stop."]
end function

/// @internal
function _branch(rows, i)
  return i + 1 < len(rows) and rows[i + 1][0] > rows[i][0]
end function

/// @internal
function _contains(items, target)
  for each item in items
    if item == target then return true end if
  end for
  return false
end function

/// @internal
function _without(items, index)
  retained = []
  for i = 0 to len(items) - 1
    if i != index then retained = retained + [items[i]] end if
  end for
  return retained
end function

/// @internal
function _fill(view, rows, expanded, selected)
  win.listbox_reset(view)
  visible = []
  depth = 0
  for i = 0 to len(rows) - 1
    row = rows[i]
    if row[0] > depth then continue end if
    depth = row[0]
    prefix = "  "
    for j = 1 to depth
      prefix = prefix + "     "
    end for
    if _branch(rows, i) then
      if _contains(expanded, i) then
        prefix = prefix + "[-] "
        depth = depth + 1
      else
        prefix = prefix + "[+] "
      end if
    else
      prefix = prefix + "    "
    end if
    if row[4] >= 0 then prefix = prefix + "Watch   " end if
    win.listbox_add(view, prefix + row[1] + "   =   " + row[3] + "     " + row[2])
    visible = visible + [i]
  end for
  if len(visible) > 0 then
    if selected < 0 or selected >= len(visible) then selected = 0 end if
    win.listbox_setsel(view, selected)
  end if
  return visible
end function

/// Inspect local variables, expand captured objects and edit the watch list.
/// @param st Current IDE state.
/// @param directory Debugger session directory.
/// @param path Local file path.
/// @param initial Initial expression shown in the input field.
function inspect(st, directory, path, initial)
  dlg = desktop.dialog("Debug Inspector", 760, 488)
  if dlg is void then return end if
  font = st.font_ui
  desktop.widget(dlg, "label", 0, "Watch expression", font, 16, 18, 194, 24)
  desktop.widget(dlg, "label", 0, "Examples   items[0].name     len(items)     count + 1", font, 240, 18, 500, 24)
  field = desktop.widget(dlg, "input", 2101, initial, font, 16, 48, 554, 30)
  desktop.widget(dlg, "button", 2103, "Add Watch", font, 582, 47, 160, 32)
  status = desktop.widget(dlg, "label", 0, "", font, 16, 91, 724, 24)
  view = desktop.widget(dlg, "list", 2102, "", st.font_code, 16, 122, 726, 284)
  desktop.widget(dlg, "button", 2104, "Expand / Collapse", font, 16, 426, 190, 34)
  desktop.widget(dlg, "button", 2105, "Remove Watch", font, 218, 426, 168, 34)
  desktop.widget(dlg, "button", 2106, "Close", font, 598, 426, 144, 34)
  desktop.show(dlg)
  win.focus_control(field)
  win.edit_select_all(field)
  settings = _load(path)
  watches = settings[0]
  source = fs.joinPath(directory, "inspection.json")
  raw = ""
  refresh = true
  expanded = []
  rows = []
  visible = []
  poll = 0
  done = false
  msg = bytes(48, 0)
  while not done and win.is_alive(dlg)
    now = win.ticks_ms()
    if st.debug_paused and (now >= poll or refresh) then
      poll = now + 150
      readback = try(fs.readAllText(source))
      if typeof(readback) == "string" and readback != raw then raw = readback; refresh = true end if
    end if
    if refresh then
      snapshot = _snapshot(raw, watches)
      rows = snapshot[0]
      note = snapshot[1]
      if note == "" then note = "Paused at " + st.debug_file + ":" + st.debug_line end if
      win.set_window_text(status, note)
      expanded = []
      visible = _fill(view, rows, expanded, 0)
      refresh = false
    end if
    while win.next_event(msg)
      primary = 2103
      if win.msg_hwnd(msg) == view then primary = 2104 end if
      id = _event(dlg, msg, primary, 2106)
      if id == 2106 then done = true; break end if
      if id < 2103 or id > 2105 then continue end if
      selected = win.listbox_getsel(view)
      proposed = watches
      if id == 2103 then
        expr = s.trim(win.get_control_text(field))
        if expr == "" or len(expr) > 256 or len(watches) >= 32 then
          win.set_window_text(status, "Enter up to 32 watches with 1 to 256 characters each.")
          continue
        end if
        if _contains(watches, expr) then win.set_window_text(status, "Already watching this expression."); continue end if
        proposed = watches + [expr]
      else
        if selected < 0 or selected >= len(visible) then continue end if
        index = visible[selected]
        if id == 2104 then
          if not _branch(rows, index) then continue end if
          if _contains(expanded, index) then
            for i = 0 to len(expanded) - 1
              if expanded[i] == index then expanded = _without(expanded, i); break end if
            end for
          else
            expanded = expanded + [index]
          end if
          visible = _fill(view, rows, expanded, selected)
          continue
        end if
        watch = rows[index][4]
        if watch < 0 or watch >= len(watches) then win.set_window_text(status, "Select a Watch row first."); continue end if
        proposed = _without(watches, watch)
      end if
      ok = try(session._publish(path, json.stringify([proposed, conditions(path)])))
      if typeof(ok) == "error" then
        win.set_window_text(status, "Could not save watches.")
      else
        watches = proposed
        win.set_window_text(field, "")
        win.focus_control(field)
        refresh = true
      end if
    end while
    win.sleep_ms(15)
  end while
  desktop.finishDialog(dlg)
  win.focus_control(st.editor)
end function
