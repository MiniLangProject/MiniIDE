// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Visual MiniGui form editor. The preview mounts native controls and never runs project code.
package ui.designer

import MiniGuiLib.minigui as gui
import std.fs as fs
import std.json as json
import std.string as s
import "designer/form.ml" as form
import "project/project.ml" as project_model
import "ui/desktop.ml" as desktop
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

// Mouse capture continues across child controls. Query the pointer mask for
// GTK instead of relying on the original child receiving every motion event.
#if TARGET_OS == "linux"
/// @internal
extern function gdk_display_get_default() from "libgdk-3.so.0" returns ptr
/// @internal
extern function gdk_display_get_default_seat(display as ptr) from "libgdk-3.so.0" returns ptr
/// @internal
extern function gdk_seat_get_pointer(seat as ptr) from "libgdk-3.so.0" returns ptr
/// @internal
extern function gdk_device_get_window_at_position(device as ptr, x as ptr, y as ptr) from "libgdk-3.so.0" returns ptr
/// @internal
extern function gdk_window_get_device_position(window as ptr, device as ptr, x as ptr, y as ptr, state as bytes) from "libgdk-3.so.0" returns ptr
#endif

/// @internal
function _pressed()
#if TARGET_OS == "linux"
  device = gdk_seat_get_pointer(gdk_display_get_default_seat(gdk_display_get_default()))
  window = gdk_device_get_window_at_position(device, void, void)
  if window == 0 then return false end if
  mask = bytes(4, 0)
  gdk_window_get_device_position(window, device, void, void, mask)
  return (mask[1] & 1) != 0
#else
  return win.key_down(1)
#endif
end function

/// @internal
const LEFT = 186
/// @internal
const TOP = 106
/// @internal
const TOOLS = 1820
/// @internal
const SAVE = 1801
/// @internal
const CLOSE = 1802
/// @internal
const APPLY = 1803
/// @internal
const REMOVE = 1804
/// @internal
const PREVIEW = 1805
/// @internal
const UNDO = 1806
/// @internal
const REDO = 1807

/// @internal
struct Designer
  hwnd, font, model, selected, controls, inspector, title, filename, heading,
  value_label, status, preview_button, preview, down, tool, move_index,
  dx, dy, before, undo, redo, saved, saved_path, inspector_values, guides, dark,
  width, height, resize, start_x, start_y
end struct

/// @internal
function _note(d, text)
  win.set_window_text(d.status, "  " + text)
end function

/// @internal
function _item(d, kind, id, label, x, y, w, h)
  return desktop.widget(d.hwnd, kind, id, label, d.font, x, y, w, h)
end function

/// @internal
function _label(d, label, x, y, w)
  return _item(d, "label", 0, label, x, y, w, 24)
end function

/// @internal
function _field(d, label, x, y, w)
  tag = _label(d, label, x, y, w)
  if label == "Tooltip" then d.value_label = tag end if
  input = _item(d, "input", 1840 + len(d.inspector), "", x, y + 22, w, 29)
  d.inspector = d.inspector + [input]
end function

/// @internal
function _enable(hwnd, flag)
  gui.Control.setEnabled(desktop.control(hwnd), flag)
end function

/// @internal
function _chrome(d)
  f = d.model
  brand = _label(d, "  MiniGui Designer", 16, 17, 150)
  stem = "form"
  if not f.fresh then stem = project_model.basename(f.path) end if
  d.filename = _item(d, "input", 1830, stem, LEFT, 14, 196, 30)
  _enable(d.filename, f.fresh)
  if f.fresh then
    _label(d, ".mson  +  .ml2", 390, 19, 138)
  else
    _label(d, "MSON", 390, 19, 138)
  end if
  _item(d, "button", UNDO, "Undo", 535, 14, 74, 30)
  _item(d, "button", REDO, "Redo", 617, 14, 74, 30)
  d.preview_button = _item(d, "button", PREVIEW, "Try controls", 699, 14, 147, 30)
  save = _item(d, "button", SAVE, "Save   Ctrl+S", 866, 14, 127, 30)
  _item(d, "button", CLOSE, "Close", 1001, 14, 99, 30)
  toolbox = _label(d, "  Toolbox", 16, 68, 150)
  _label(d, "Window title", LEFT, 69, 100)
  d.title = _item(d, "input", 1831, form.title(f), LEFT + 105, 64, 268, 30)
  _label(d, f.layout.get("type"), 580, 68, 100)
  d.width = _item(d, "input", 1832, "" + f.width, 686, 64, 66, 30)
  _label(d, "×", 762, 68, 16)
  d.height = _item(d, "input", 1833, "" + f.height, 780, 64, 66, 30)
  d.heading = _label(d, "Properties", 866, 69, 234)
  names = form.types()
  for i = 0 to len(names) - 1
    _item(d, "button", TOOLS + i, names[i], 16, TOP + i * 40, 150, 33)
  end for
  _field(d, "Control ID", 866, TOP, 234)
  _field(d, "Text", 866, 166, 234)
  _field(d, "X", 866, 226, 110)
  _field(d, "Y", 990, 226, 110)
  _field(d, "Width", 866, 286, 110)
  _field(d, "Height", 990, 286, 110)
  _field(d, "Tooltip", 866, 346, 234)
  _item(d, "button", APPLY, "Apply", 866, 412, 110, 31)
  _item(d, "button", REMOVE, "Remove", 990, 412, 110, 31)
  _label(d, "Enter applies properties.", 866, 458, 234)
  _label(d, "Ctrl+S saves the form.", 866, 484, 234)
  x = LEFT - 2
  y = TOP - 2
  w = f.width + 4
  h = f.height + 4
  d.guides = [
    _item(d, "label", 0, "", x, y, w, 2),
    _item(d, "label", 0, "", x, y + h - 2, w, 2),
    _item(d, "label", 0, "", x, y, 2, h),
    _item(d, "label", 0, "", x + w - 2, y, 2, h)
  ]
  hint = "Drag from the toolbox or click to add. Drag a control to move it, or drag its lower right corner to resize. Grid: 4 px."
  if f.stack then hint = "VerticalStack arranges controls automatically. Click a tool to append a control." end if
  _label(d, hint, 16, 548, 1084)
  d.status = _item(d, "label", 0, "", 16, 580, 1084, 28)
  desktop.show(d.hwnd)
  desktop.colors(brand, "#ffffff", "#225c88")
  desktop.colors(toolbox, "#ffffff", "#225c88")
  desktop.colors(d.heading, "#ffffff", "#225c88")
  desktop.colors(save, "#ffffff", "#196848")
  desktop.colors(d.status, "#ffffff", "#225c88")
  for each guide in d.guides
    desktop.colors(guide, "#5287b8", "#5287b8")
  end for
end function

/// @internal
function _mount(d, i)
  f = d.model
  node = f.nodes[i]
  p = node.get("properties")
  kind = node.get("type")
  id = node.get("id")
  text = form.text(f, i)
  rect = form.box(f, i)
  x = LEFT + rect[0]
  y = TOP + rect[1]
  w = rect[2]
  h = rect[3]
  app = desktop.application()
  parent = desktop._window(d.hwnd)
  app.nextNativeId = 26000 + i
  c = void
  if kind == "Label" then
    c = gui.Label.create(app, parent, id, text, x, y, w, h)
  else if kind == "Button" then
    c = gui.Button.create(app, parent, id, text, x, y, w, h)
  else if kind == "TextBox" then
    c = gui.TextBox.create(app, parent, id, text, x, y, w, h)
  else if kind == "PasswordBox" then
    c = gui.PasswordBox.create(app, parent, id, text, x, y, w, h)
  else if kind == "CheckBox" then
    c = gui.CheckBox.create(app, parent, id, text, x, y, w, h, p.getOr("checked", false))
  else if kind == "RadioButton" then
    c = gui.RadioButton.create(app, parent, id, text, x, y, w, h, p.getOr("checked", false))
  else if kind == "ListBox" then
    c = gui.ListBox.create(app, parent, id, text, x, y, w, h, p.getOr("items", []), p.getOr("selectedIndex", -1))
  else if kind == "ComboBox" then
#if TARGET_OS == "windows"
    h = h + 100
#endif
    c = gui.ComboBox.create(app, parent, id, text, x, y, w, h, p.getOr("items", []), p.getOr("selectedIndex", -1))
  else if kind == "ProgressBar" then
    c = gui.ProgressBar.create(app, parent, id, text, x, y, w, h, p.getOr("minimum", 0), p.getOr("maximum", 100), p.getOr("value", 0))
  end if
  win.set_control_font(c.handle, d.font)
  if d.dark then
    win.set_control_dark_theme(c.handle, true)
    if kind == "Label" or kind == "CheckBox" or kind == "RadioButton" then
      gui.Control.setBackground(c, "#2b2d30")
      gui.Control.setForeground(c, "#e5e9f1")
    end if
  end if
  if typeof(p.get("tooltip")) == "string" then gui.Control.setTooltip(c, p.get("tooltip")) end if
  if typeof(p.get("foreground")) == "string" then gui.Control.setForeground(c, p.get("foreground")) end if
  if typeof(p.get("background")) == "string" then gui.Control.setBackground(c, p.get("background")) end if
  if d.preview then
    gui.Control.setEnabled(c, p.getOr("enabled", true))
    gui.Control.setVisible(c, p.getOr("visible", true))
  else if kind == "TextBox" or kind == "PasswordBox" then
    gui.Control.setReadOnly(c, true)
  end if
  return c
end function

/// @internal
function _values(d, index)
  if index < 0 then return ["", "", "", "", "", "", ""] end if
  f = d.model
  rect = form.box(f, index)
  return [f.nodes[index].get("id"), form.text(f, index), "" + rect[0], "" + rect[1], "" + rect[2], "" + rect[3], form.extra(f, index)]
end function

/// @internal
function _select(d, index)
  if d.selected >= 0 and d.selected < len(d.controls) then gui.Control.setBorder(d.controls[d.selected], "", 0) end if
  d.selected = index
  enabled = index >= 0 and not d.preview
  heading = "  Properties"
  label = "Tooltip"
  if enabled then
    kind = d.model.nodes[index].get("type")
    heading = "  Properties   /   " + kind
    if kind == "ComboBox" or kind == "ListBox" then label = "Items separated by |" end if
    if kind == "CheckBox" or kind == "RadioButton" then label = "Checked (true / false)" end if
    if kind == "ProgressBar" then label = "Value" end if
    gui.Control.setBorder(d.controls[index], "#3687d9", 2)
  end if
  win.set_window_text(d.heading, heading)
  win.set_window_text(d.value_label, label)
  d.inspector_values = _values(d, index)
  for i = 0 to len(d.inspector) - 1
    field = d.inspector[i]
    win.set_window_text(field, d.inspector_values[i])
    _enable(field, enabled and (not d.model.stack or (i != 2 and i != 3)))
  end for
end function

/// @internal
function _render(d)
  w = d.model.width + 4
  h = d.model.height + 4
  desktop.bounds(d.guides[0], LEFT-2, TOP-2, w, 2)
  desktop.bounds(d.guides[1], LEFT-2, TOP+h-4, w, 2)
  desktop.bounds(d.guides[2], LEFT-2, TOP-2, 2, h)
  desktop.bounds(d.guides[3], LEFT+w-4, TOP-2, 2, h)
  win.set_window_text(d.width, "" + d.model.width)
  win.set_window_text(d.height, "" + d.model.height)
  for each c in d.controls
    gui.Control.destroyTree(desktop.application(), c)
  end for
  d.controls = []
  i = 0
  while i < len(d.model.nodes)
    d.controls = d.controls + [_mount(d, i)]
    i = i + 1
  end while
  _select(d, d.selected)
end function

/// @internal
function _snapshot(d)
  return json.stringify(d.model.document)
end function

/// @internal
function _remember(d, state)
  if _snapshot(d) == state then return end if
  history = d.undo
  if len(history) >= 40 then
    history = []
    for i = 1 to len(d.undo) - 1
      history = history + [d.undo[i]]
    end for
  end if
  d.undo = history + [state]
  d.redo = []
end function

/// @internal
function _restore(d, undo)
  history = d.redo
  if undo then history = d.undo end if
  if len(history) == 0 then return end if
  now = _snapshot(d)
  old = d.model
  state = history[len(history)-1]
  f = form.parse(old.root, old.path, state)
  f.original = old.original
  f.fresh = old.fresh
  if not old.fresh then
    f.document.set("codeBehind", old.document.get("codeBehind"))
    f.document.set("namespace", old.document.get("namespace"))
    f.document.set("application", old.document.get("application"))
  end if
  d.model = f
  kept = []
  i = 0
  while i < len(history) - 1
    kept = kept + [history[i]]
    i = i + 1
  end while
  if undo then
    d.undo = kept
    d.redo = d.redo + [now]
  else
    d.redo = kept
    d.undo = d.undo + [now]
  end if
  win.set_window_text(d.title, form.title(f))
  d.selected = len(f.nodes) - 1
  _render(d)
  _note(d, "Restored form. " + len(f.nodes) + " controls.")
end function

/// @internal
function _pending(d)
  if win.get_control_text(d.title) != form.title(d.model) then return true end if
  if win.get_control_text(d.width) != "" + d.model.width or win.get_control_text(d.height) != "" + d.model.height then return true end if
  if d.selected < 0 then return false end if
  for i = 0 to len(d.inspector) - 1
    if win.get_control_text(d.inspector[i]) != d.inspector_values[i] then return true end if
  end for
  return false
end function

/// @internal
function _apply(d)
  if not _pending(d) then return true end if
  old = _snapshot(d)
  width = try(toNumber(win.get_control_text(d.width)))
  height = try(toNumber(win.get_control_text(d.height)))
  if width != d.model.width or height != d.model.height then
    if not form.resize(d.model, width, height) then
      _note(d, "Choose a client area between 60 × 40 and 660 × 428 that contains all controls.")
      return false
    end if
    _remember(d, old)
    old = _snapshot(d)
  end if
  if d.selected >= 0 then
    fields = []
    for each field in d.inspector
      fields = fields + [win.get_control_text(field)]
    end for
    rect = []
    for i = 2 to 5
      n = try(toNumber(fields[i]))
      if typeof(n) != "int" then _note(d, "Enter integer coordinates and dimensions."); return false end if
      rect = rect + [n]
    end for
    msg = form.update(d.model, d.selected, s.trim(fields[0]), fields[1], rect, fields[6])
    if msg != "" then _note(d, msg); return false end if
  end if
  form.set_title(d.model, win.get_control_text(d.title))
  _remember(d, old)
  _render(d)
  _note(d, "Updated properties. Save to write the form.")
  return true
end function

/// @internal
function _add(d, tool, x, y)
  if d.preview or not _apply(d) then return end if
  old = _snapshot(d)
  names = form.types()
  i = form.add(d.model, names[tool], x, y)
  if i < 0 then _note(d, "No room to add another control."); return end if
  _remember(d, old)
  d.selected = i
  _render(d)
  _note(d, "Added " + d.model.nodes[i].get("id") + ". Edit its properties on the right.")
end function

/// @internal
function _save(d)
  if not _apply(d) then return end if
  result = try(form.save(d.model, s.trim(win.get_control_text(d.filename))))
  if typeof(result) == "error" then _note(d, result.message); return end if
  if result != "" then _note(d, result); return end if
  _enable(d.filename, false)
  d.saved_path = d.model.path
  d.saved = _snapshot(d)
  _note(d, "Saved " + d.saved_path)
end function

/// @internal
function _inside(f, x, y)
  return x >= 0 and y >= 0 and x < f.width and y < f.height
end function

/// @internal
function _pointer(d)
  if d.preview then return end if
  held = _pressed()
  if not d.down and not held then return end if
  pos = win.mouse_client(d.hwnd)
  x = pos[0] - LEFT
  y = pos[1] - TOP
  f = d.model
  if held and not d.down then
    d.down = true
    d.move_index = -1
    d.tool = -1
    if pos[0] >= 16 and pos[0] < 166 and y >= 0 and y < 40 * len(form.types()) then
      d.tool = y div 40
      return
    end if
    if not _inside(f, x, y) or not _apply(d) then return end if
    i = len(f.nodes) - 1
    while i >= 0
      r = form.box(f, i)
      if x >= r[0] and x < r[0]+r[2] and y >= r[1] and y < r[1]+r[3] then
        _select(d, i)
        if not f.stack then
          d.move_index = i
          d.before = _snapshot(d)
          d.dx = x - r[0]
          d.dy = y - r[1]
          d.resize = d.dx >= r[2] - 12 and d.dy >= r[3] - 12
          d.start_x = x
          d.start_y = y
        end if
        return
      end if
      i = i - 1
    end while
    _select(d, -1)
    return
  end if
  if d.move_index >= 0 then
    i = d.move_index
    r = form.box(f, i)
    if x != d.start_x or y != d.start_y then
      if d.resize then
        form.size_control(f, i, x - r[0], y - r[1])
      else
        form.move(f, i, x - d.dx, y - d.dy)
      end if
      r = form.box(f, i)
      gui.Control.setBounds(d.controls[i], LEFT + r[0], TOP + r[1], r[2], r[3])
    end if
    if not held then
      _remember(d, d.before)
      _select(d, i)
      d.move_index = -1
      _note(d, f.nodes[i].get("id") + "   X " + r[0] + "   Y " + r[1])
    end if
  else if d.tool >= 0 then
    if held and _inside(f, x, y) then _note(d, "Drop here   X " + x + "   Y " + y) end if
    if not held and _inside(f, x, y) then _add(d, d.tool, x, y) end if
  end if
  d.down = held
end function

/// @internal
function _command(d, id)
  if id == SAVE then _save(d); return end if
  if id == PREVIEW then
    if not _apply(d) then return end if
    d.preview = not d.preview
    d.down = false
    _render(d)
    if d.preview then
      win.set_window_text(d.preview_button, "Back to design")
      _note(d, "Interactive preview. Project handlers do not execute. Changes here are temporary.")
    else
      win.set_window_text(d.preview_button, "Try controls")
      _note(d, "Design mode. Drag a control to move it.")
    end if
    return
  end if
  if d.preview then return end if
  if id == APPLY then _apply(d); return end if
  if id == UNDO or id == REDO then _restore(d, id == UNDO); return end if
  if id == REMOVE and d.selected >= 0 then
    old = _snapshot(d)
    form.remove(d.model, d.selected)
    _remember(d, old)
    d.selected = len(d.model.nodes) - 1
    _render(d)
    _note(d, "Removed control. Use Undo to restore it.")
    return
  end if
  if id >= TOOLS and id < TOOLS + len(form.types()) then
    names = form.types()
    slot = form.vacant(d.model, names[id - TOOLS])
    if len(slot) == 0 then _note(d, "No free slot. Drag a tool to place it manually."); return end if
    _add(d, id - TOOLS, slot[0], slot[1])
  end if
end function

/// @internal
function _close(d)
  if d.saved == _snapshot(d) and not _pending(d) then return true end if
  answer = win.message_box(d.hwnd, "Discard unsaved form changes?", "MiniGui Designer", win.MB_YESNO | win.MB_ICONWARNING | win.MB_DEFBUTTON2)
  d.down = false
  return answer == win.IDYES
end function

/// @internal
function _loop(d)
  _chrome(d)
  _render(d)
  _note(d, "Select a control to edit its properties. Try controls switches to an interactive preview.")
  msg = bytes(48, 0)
  while win.is_alive(d.hwnd)
    _pointer(d)
    while win.next_event(msg)
      code = win.msg_message(msg)
      sender = win.msg_hwnd(msg)
      handled = false
      close = false
      if code == win.WM_QUIT then return end if
      if code == win.WM_CLOSE and sender == d.hwnd then
        close = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then close = true; handled = true end if
        if key == win.VK_S and win.key_down(win.VK_CONTROL) then _save(d); handled = true end if
        if key == win.VK_RETURN and not d.preview then _apply(d); handled = true end if
      else if code == win.WM_COMMAND and sender == d.hwnd then
        id = win.msg_command_id(msg)
        if id == CLOSE then close = true else _command(d, id) end if
        handled = true
      end if
      if close and _close(d) then return end if
      if not handled then win.dispatch_event(msg) end if
    end while
    win.sleep_ms(12)
  end while
end function

/// Edit a supported MSON file or create a new form at the project root.
/// @param root Project directory for new forms.
/// @param path Existing MSON path or an empty string.
/// @param font IDE font handle.
/// @param dark Use dark preview colors when the surrounding IDE theme is dark.
/// @returns Saved path, or an empty string if no files were written.
function show(root, path, font, dark = false)
  f = void
  if path == "" then
    f = form.blank(root)
  else
    f = form.parse(root, path, fs.readAllText(path))
  end if
  hwnd = desktop.dialog("MiniGui Designer", 1116, 624)
  if hwnd is void then return error(7711, "Could not create the MiniGui Designer.") end if
  d = Designer(hwnd, font, f, -1, [], [], void, void, void, void, void, void, false, false, -1, -1, 0, 0, "", [], [], "", "", [], [], dark, void, void, false, 0, 0)
  d.saved = _snapshot(d)
  result = try(_loop(d))
  desktop.finishDialog(hwnd)
  if typeof(result) == "error" then return result end if
  return d.saved_path
end function
