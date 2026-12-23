// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Visual MiniGui form editor. The preview mounts native controls and never runs project code.
package ui.designer

import MiniGuiLib.minigui as gui
import std.fs as fs
import std.json as json
import std.string as s
import "designer/form.ml" as form
import "designer/catalog.ml" as catalog
import "editor/session.ml" as session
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

_pending_handlers = []

/// Consume a user-approved code-behind proposal for an open editor buffer.
function pending_handlers()
  global _pending_handlers
  proposal = _pending_handlers
  _pending_handlers = []
  return proposal
end function

/// @internal
struct Toolbox
  files, texts, page, buttons, category, event, handler, binding, arrow, choices,
  enter, up, current, previous, next_item, align, layout, guide_x, guide_y, scale, mounts
end struct

/// @internal
struct Designer
  hwnd, font, model, selected, controls, inspector, title, filename, heading,
  value_label, status, preview_button, preview, down, tool, move_index,
  dx, dy, before, undo, redo, saved, saved_path, inspector_values, guides, dark,
  width, height, resize, start_x, start_y, tools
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
function _palette(d, page)
  names = form.types()
  t = d.tools
  t.page = page
  labels = catalog.pages()
  win.set_window_text(t.category, "  " + labels[page] + "    " + (page + 1) + "/6")
  for i = 0 to 8
    index = page * 9 + i
    desktop.visible(t.buttons[i], index < len(names))
    if index < len(names) then win.set_window_text(t.buttons[i], names[index]) end if
  end for
end function

/// @internal
function _choose(d, id, x, y, w, items)
  field = _item(d, "choice", id, "", x, y, w, 180)
  for each item in items
    win.combo_add(field, item)
  end for
  win.combo_setsel(field, 0)
  return field
end function

/// @internal
function _event(d, ordinal)
  t = d.tools
  t.event = ordinal
  node = form.target(d.model, d.selected)
  t.choices = catalog.events(node.get("type"))
  t.binding = ""
  label = "No events"
  if ordinal < len(t.choices) then
    name = t.choices[ordinal]
    label = name + "   >"
    t.binding = form.handler(node, name)
  end if
  win.set_window_text(t.arrow, label)
  win.set_window_text(t.handler, t.binding)
  _enable(t.handler, not d.preview and ordinal < len(t.choices))
  _enable(t.arrow, not d.preview and ordinal < len(t.choices))
end function

/// @internal
function _scale(d, x)
  return (x * d.tools.scale) div 1000
end function

/// @internal
function _button(d, id, label, x, y, w)
  return _item(d, "button", id, label, x, y, w, 30)
end function

/// @internal
function _extras(d)
  t = d.tools
  _button(d, 1850, "<  Back", 16, 472, 72)
  _button(d, 1851, "Next  >", 94, 472, 72)
  _label(d, "Layout", 16, 512, 150)
  t.layout = _choose(d, 1852, 16, 541, 150, catalog.layouts())
  t.up = _button(d, 1853, "Up", LEFT, 541, 56)
  t.enter = _button(d, 1854, "Edit inside", 248, 541, 102)
  t.previous = _button(d, 1855, "<", 356, 541, 42)
  t.next_item = _button(d, 1856, ">", 404, 541, 42)
  t.current = _label(d, "", 456, 544, 200)
  t.align = _choose(d, 1857, 660, 541, 112, ["Left", "Center X", "Right", "Top", "Center Y", "Bottom"])
  _button(d, 1858, "Align", 778, 541, 68)
  _label(d, "Event", 866, 456, 55)
  t.arrow = _button(d, 1859, "", 923, 451, 177)
  t.handler = _item(d, "input", 1860, "", 866, 489, 234, 30)
  _button(d, 1861, "New handler", 866, 541, 126)
  _button(d, 1862, "Unbind", 1000, 541, 100)
  t.guide_x = _item(d, "label", 0, "", LEFT, TOP, 2, 2)
  t.guide_y = _item(d, "label", 0, "", LEFT, TOP, 2, 2)
end function

/// @internal
function _guides(d, index)
  t = d.tools
  desktop.visible(t.guide_x, false)
  desktop.visible(t.guide_y, false)
  if index < 0 or d.model.stack then return end if
  r = form.box(d.model, index)
  f = d.model
  for i = 0 to len(f.nodes)-1
    if i == index then continue end if
    other = form.box(f, i)
    for axis = 0 to 1
      for edge = 0 to 1
        loc = r[axis] + edge * r[axis+2]
        if loc != other[axis] + edge * other[axis+2] then continue end if
        if axis == 0 then
          desktop.bounds(t.guide_x, LEFT + _scale(d,loc) - 1, TOP, 2, _scale(d,f.height))
          desktop.visible(t.guide_x, true)
        else
          desktop.bounds(t.guide_y, LEFT, TOP + _scale(d,loc) - 1, _scale(d,f.width), 2)
          desktop.visible(t.guide_y, true)
        end if
      end for
    end for
  end for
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
  d.tools.category = toolbox
  _label(d, "Window title", LEFT, 69, 100)
  d.title = _item(d, "input", 1831, form.title(f), LEFT + 105, 64, 268, 30)
  _label(d, "Surface", 585, 68, 96)
  d.width = _item(d, "input", 1832, "" + f.width, 686, 64, 66, 30)
  _label(d, "×", 762, 68, 16)
  d.height = _item(d, "input", 1833, "" + f.height, 780, 64, 66, 30)
  d.heading = _label(d, "Properties", 866, 69, 234)
  names = form.types()
  for i = 0 to 8
    d.tools.buttons = d.tools.buttons + [_item(d, "button", TOOLS + i, names[i], 16, TOP + i * 40, 150, 33)]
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
  _extras(d)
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
  d.status = _item(d, "label", 0, "", 16, 580, 1084, 28)
  desktop.show(d.hwnd)
  _palette(d, 0)
  desktop.colors(d.tools.guide_x, "#dd6c2c", "#dd6c2c")
  desktop.colors(d.tools.guide_y, "#dd6c2c", "#dd6c2c")
  _guides(d, -1)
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
function _mount(d, i, offset_x = 0, offset_y = 0)
  f = d.model
  node = f.nodes[i]
  p = node.get("properties")
  kind = node.get("type")
  id = "preview_" + (len(d.tools.mounts) + len(d.controls))
  text = form.text(f, i)
  rect = form.box(f, i)
  x = LEFT + _scale(d, offset_x + rect[0])
  y = TOP + _scale(d, offset_y + rect[1])
  w = form._positive(_scale(d, rect[2]))
  h = form._positive(_scale(d, rect[3]))
  outside = x < LEFT or y < TOP or x >= LEFT + form.WIDTH or y >= TOP + form.HEIGHT
  if outside then x = LEFT; y = TOP; w = 1; h = 1; kind = "Label" end if
  if x + w > LEFT + form.WIDTH then w = LEFT + form.WIDTH - x end if
  if y + h > TOP + form.HEIGHT then h = TOP + form.HEIGHT - y end if
  app = desktop.application()
  parent = desktop._window(d.hwnd)
  app.nextNativeId = 26000 + len(d.tools.mounts) + len(d.controls)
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
  else if kind == "ToggleSwitch" then
    c = gui.ToggleSwitch.create(app, parent, id, text, x, y, w, h, p.getOr("checked", false))
  else if kind == "EditableComboBox" then
    c = gui.EditableComboBox.create(app, parent, id, text, x, y, w, h, p.getOr("items", []), p.getOr("selectedIndex", -1))
  else if kind == "TabControl" then
    c = gui.TabControl.create(app, parent, id, text, x, y, w, h, p.getOr("items", []), p.getOr("selectedIndex", 0))
  else if kind == "TreeView" then
    items = []
    for each val in p.getOr("items", [])
      if typeof(val) == "string" then items = items + [val] end if
    end for
    c = gui.TreeView.create(app, parent, id, text, x, y, w, h, items)
  else if kind == "Table" or kind == "ListView" or kind == "PropertyGrid" or kind == "DataGrid" then
    rows = p.getOr("items", [])
    if kind == "PropertyGrid" then
      c = gui.PropertyGrid.create(app, parent, id, text, x, y, w, h, rows)
    else
      columns = p.getOr("columns", [])
      c = gui.ListView.createColumns(app, parent, id, text, x, y, w, h, columns, rows, p.getOr("selectedIndex", -1))
    end if
  else if kind == "NumberBox" then
    c = gui.NumberBox.create(app, parent, id, text, x, y, w, h, p.getOr("minimum", 0), p.getOr("maximum", 100), p.getOr("value", 0), p.getOr("step", 1))
  else if kind == "SpinBox" then
    c = gui.SpinBox.create(app, parent, id, text, x, y, w, h, p.getOr("minimum", 0), p.getOr("maximum", 100), p.getOr("value", 0), p.getOr("step", 1))
  else if kind == "Slider" then
    c = gui.Slider.create(app, parent, id, text, x, y, w, h, p.getOr("orientation","horizontal"), p.getOr("minimum", 0), p.getOr("maximum", 100), p.getOr("value", 0), p.getOr("smallStep",1), p.getOr("largeStep",10))
  else if kind == "ScrollBar" then
    c = gui.ScrollBar.create(app, parent, id, text, x, y, w, h, p.getOr("orientation","vertical"), p.getOr("minimum", 0), p.getOr("maximum", 100), p.getOr("value", 0), p.getOr("smallStep",1), p.getOr("largeStep",10))
  else if kind == "Chart" then
    c = gui.Chart.create(app, parent, id, text, x, y, w, h)
    gui.Chart.setValues(c, p.getOr("values", []), p.getOr("chartType", "bar"), p.getOr("color", "#3485bc"))
  else if kind == "DrawingCanvas" then
    c = gui.DrawingCanvas.create(app, parent, id, text, x, y, w, h)
    gui.DrawingCanvas.drawText(c, 8, 8, "DrawingCanvas", "#3485bc")
  else if kind == "LinkLabel" then
    c = gui.LinkLabel.create(app, parent, id, text, x, y, w, h, "")
  else if kind == "Separator" or kind == "Splitter" then
    c = gui.Separator.create(app, parent, id, text, x, y, w, h, p.getOr("orientation","horizontal"))
  else if kind == "DatePicker" then
    c = gui.DatePicker.create(app, parent, id, text, x, y, w, h)
  else if kind == "DateTimePicker" then
    c = gui.DateTimePicker.create(app, parent, id, text, x, y, w, h)
  else if kind == "TimePicker" then
    c = gui.TimePicker.create(app, parent, id, text, x, y, w, h)
  else if kind == "Calendar" then
    c = gui.Calendar.create(app, parent, id, text, x, y, w, h)
  else if kind == "SearchBox" then
    c = gui.SearchBox.create(app, parent, id, text, x, y, w, h)
  else if kind == "TextArea" then
    c = gui.TextArea.create(app, parent, id, text, x, y, w, h)
  else if kind == "RichTextBox" then
    c = gui.RichTextBox.create(app, parent, id, text, x, y, w, h)
  else if kind == "CodeEditor" then
    c = gui.CodeEditor.create(app, parent, id, text, x, y, w, h)
    gui.CodeEditor.setLanguage(c, p.getOr("language","minilang"))
  else if kind == "FilePicker" or kind == "FolderPicker" or kind == "ColorPicker" then
    c = gui.Button.create(app, parent, id, text, x, y, w, h)
  else
    // Keep external resources and global UI such as tray icons out of the host.
    caption = kind + "   " + text
    if catalog.container(kind) then
      caption = kind + "   [" + len(node.getOr("children", [])) + "]"
      if d.preview then caption = text end if
    end if
    c = gui.Label.create(app, parent, id, caption, x, y, w, h)
    if d.dark then
      gui.Control.setBackground(c, "#323c49")
      gui.Control.setForeground(c, "#dce8f8")
    else
      gui.Control.setBackground(c, "#e4ecf7")
      gui.Control.setForeground(c, "#29496e")
    end if
    gui.Control.setBorder(c, "#7ca2ce", 1)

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
  if outside then gui.Control.setVisible(c, false) end if
  return c
end function

/// @internal
function _descendants(d, index, left, top)
  f = d.model
  r = form.box(f, index)
  if not form.enter(f, index) then return end if
  x = left + r[0]
  y = top + r[1]
  i = 0
  while i < len(f.nodes) and len(d.tools.mounts) < 384
    if f.nodes[i].get("properties").getOr("visible", true) then
      d.tools.mounts = d.tools.mounts + [_mount(d, i, x, y)]
      _descendants(d, i, x, y)
    end if
    i = i + 1
  end while
  form.up(f)
end function

/// @internal
function _values(d, index)
  if index < 0 then return ["", "", "", "", "", "", ""] end if
  f = d.model
  rect = form.box(f, index)
  return [f.nodes[index].getOr("id", ""), form.text(f, index), "" + rect[0], "" + rect[1], "" + rect[2], "" + rect[3], form.extra(f, index)]
end function

/// @internal
function _select(d, index)
  if d.selected >= 0 and d.selected < len(d.controls) then gui.Control.setBorder(d.controls[d.selected], "", 0) end if
  d.selected = index
  enabled = index >= 0 and not d.preview
  heading = "  Properties"
  label = "Property"
  kind = "Window"
  if enabled then
    kind = d.model.nodes[index].get("type")
    heading = "  Properties   /   " + kind
    label = catalog.key(kind)
    if label == "items" then label = "Items separated by |" end if
    if label == "checked" then label = "Checked (true / false)" end if
    gui.Control.setBorder(d.controls[index], "#3687d9", 2)
  end if
  _enable(d.tools.enter, enabled and catalog.container(kind))
  _enable(d.tools.up, len(d.model.parents) > 0 and not d.preview)
  _event(d, 0)
  win.set_window_text(d.heading, heading)
  win.set_window_text(d.value_label, label)
  d.inspector_values = _values(d, index)
  for i = 0 to len(d.inspector) - 1
    field = d.inspector[i]
    win.set_window_text(field, d.inspector_values[i])
    allow = enabled
    if (i == 2 or i == 3) and (d.model.stack or catalog.layout(kind)) then allow = false end if
    if i == 1 and catalog.layout(kind) then allow = false end if
    _enable(field, allow)
  end for
end function

/// @internal
function _render(d)
  t = d.tools
  f = d.model
  t.scale = 1000
  if f.width > form.WIDTH then t.scale = form.WIDTH * 1000 div f.width end if
  if _scale(d, f.height) > form.HEIGHT then t.scale = form.HEIGHT * 1000 div f.height end if
  w = _scale(d, f.width) + 4
  h = _scale(d, f.height) + 4
  win.set_window_text(t.current, f.layout.getOr("id", f.layout.get("type")) + "  " + (t.scale div 10) + "%")
  _enable(d.width, len(f.parents) == 0)
  _enable(d.height, len(f.parents) == 0)
  _enable(t.layout, catalog.layout(f.layout.get("type")) and not d.preview)
  pos = 0
  for each name in catalog.layouts()
    if name == f.layout.get("type") then win.combo_setsel(t.layout, pos) end if
    pos = pos + 1
  end for
  for each c in t.mounts
    gui.Control.destroyTree(desktop.application(), c)
  end for
  t.mounts = []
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
  if d.preview then
    i = 0
    while i < len(f.nodes)
      if f.nodes[i].get("properties").getOr("visible", true) then _descendants(d, i, 0, 0) end if
      i = i + 1
    end while
  end if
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
  if win.get_control_text(d.tools.handler) != d.tools.binding then return true end if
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
  event_name = s.trim(win.get_control_text(d.tools.handler))
  if event_name != d.tools.binding and event_name != "" and not form._id(event_name) then _note(d, "Use a MiniLang identifier for the handler."); return false end if
  width = try(toNumber(win.get_control_text(d.width)))
  height = try(toNumber(win.get_control_text(d.height)))
  if width != d.model.width or height != d.model.height then
    if not form.resize(d.model, width, height) then
      _note(d, "Choose a client area between 60 × 40 and 4096 × 4096 that contains all controls.")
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
  ordinal = d.tools.event
  if event_name != d.tools.binding and ordinal < len(d.tools.choices) then
    issue = form.bind(form.target(d.model,d.selected), d.tools.choices[ordinal], event_name)
    if issue != "" then _note(d, issue); return false end if
  end if
  form.set_title(d.model, win.get_control_text(d.title))
  _remember(d, old)
  _render(d)
  _event(d, ordinal)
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
function _actions(d, id)
  t = d.tools
  f = d.model
  if id == 1850 or id == 1851 then
    page = t.page + 1
    if id == 1850 then page = t.page - 1 end if
    if page >= 6 then page = 0 end if
    if page < 0 then page = 5 end if
    _palette(d, page)
    return
  end if
  if id == 1861 or id == 1862 then
    if t.event >= len(t.choices) then return end if
    name = ""
    if id == 1861 then
      node = form.target(f, d.selected)
      control_id = node.getOr("id", "")
      if d.selected >= 0 then control_id = s.trim(win.get_control_text(d.inspector[0])) end if
      if control_id == "" then _note(d,"Set an ID before choosing a handler."); return end if
      name = "on_" + control_id + "_" + t.choices[t.event]
    end if
    win.set_window_text(t.handler, name)
    _apply(d)
    return
  end if
  if not _apply(d) then return end if
  if id == 1859 then
    next_event = t.event + 1
    if next_event >= len(t.choices) then next_event = 0 end if
    _event(d, next_event)
    _note(d,"Type a handler name and press Enter, or choose New handler. Save creates missing stubs.")
    return
  end if
  if id == 1853 then
    d.selected = form.up(f)
    _render(d)
    return
  end if
  if id == 1854 and form.enter(f, d.selected) then
    if f.layout.get("type") == "Panel" and len(f.nodes) == 1 and catalog.layout(f.nodes[0].get("type")) then form.enter(f, 0) end if
    d.selected = -1
    _render(d)
    _note(d, "Editing " + f.layout.get("type") + ". Click a tool to insert a child or Up to return.")
    return
  end if
  if id == 1855 or id == 1856 then
    if len(f.nodes) == 0 then return end if
    idx = d.selected + 1
    if id == 1855 then idx = d.selected - 1 end if
    if idx < 0 then idx = len(f.nodes) - 1 end if
    if idx >= len(f.nodes) then idx = 0 end if
    _select(d, idx)
    return
  end if
  if id == 1858 then
    old = _snapshot(d)
    if not form.align(f, d.selected, win.combo_getsel(t.align)) then _note(d, "Select a movable Canvas control to align it."); return end if
    _remember(d, old)
    _render(d)
    _note(d, "Aligned to the Canvas.")
  end if
end function

/// @internal
function _layout_changed(d)
  if d.preview then return end if
  f = d.model
  if not catalog.layout(f.layout.get("type")) then return end if
  pos = win.combo_getsel(d.tools.layout)
  names = catalog.layouts()
  if pos < 0 or pos >= len(names) or names[pos] == f.layout.get("type") then return end if
  if not _apply(d) then
    for i = 0 to len(names)-1
      if names[i] == f.layout.get("type") then win.combo_setsel(d.tools.layout, i) end if
    end for
    return
  end if
  old = _snapshot(d)
  if names[pos] == "Canvas" then
    i = 0
    while i < len(f.nodes)
      if not catalog.layout(f.nodes[i].get("type")) then
        r = form.box(f, i)
        p = f.nodes[i].get("properties")
        p.set("x", r[0])
        p.set("y", r[1])
      end if
      i = i + 1
    end while
  end if
  f.layout.set("type", names[pos])
  f.stack = names[pos] != "Canvas"
  _remember(d, old)
  _render(d)
  _note(d, "Current layout changed to " + names[pos] + ".")
end function

/// @internal
function _offer_stubs(d)
  global _pending_handlers
  prior = _pending_handlers
  _pending_handlers = []
  f = d.model
  filename = f.document.getOr("codeBehind", "")
  if not project_model.is_source(filename) or project_model.basename(filename) != filename or s.indexOf(filename, ":", 0) >= 0 then return "Existing handler files must be beside the form. Add handlers manually." end if
  path = project_model.abspath(fs.joinPath(project_model.dirname(f.path), filename))
  source = try(fs.readAllText(path))
  if typeof(source) != "string" then return "Code-behind could not be read. Add handlers manually." end if
  idx = -1
  i = 0
  for each open_path in d.tools.files
    if s.toLowerAscii(project_model.abspath(open_path)) == s.toLowerAscii(path) then idx = i; break end if
    i = i + 1
  end for
  if idx >= 0 and idx < len(d.tools.texts) then source = d.tools.texts[idx] end if
  base = session.normalized(source)
  suffix = form.stubs(f, base, project_model.is_modern(path))
  if suffix == "" then return "" end if
  if idx >= 0 then
    approved = len(prior) == 3 and prior[2] == base + suffix
    if not approved then
      approved = win.message_box(d.hwnd, "Insert missing handlers into the open " + filename + " tab after closing the designer? Review and save the changes there.\n\n" + suffix, "Event handlers", win.MB_YESNO | win.MB_DEFBUTTON2) == win.IDYES
    end if
    if approved then
      _pending_handlers = [d.tools.files[idx], base, base + suffix]
      return "Handlers will appear in " + filename + " when you close the designer."
    end if
    return "Add missing handlers manually to " + filename
  end if
  if win.message_box(d.hwnd, "Append missing handlers to " + path + "?\n\n" + suffix, "Event handlers", win.MB_YESNO | win.MB_DEFBUTTON2) != win.IDYES then return "Add missing handlers manually to " + filename end if
  store = session.create(f.root)
  written = try(session.save(store, path, base + suffix, base))
  if typeof(written) == "error" then return written.message end if
  return "Appended missing handlers to " + filename
end function

/// @internal
function _save(d)
  if not _apply(d) then return end if
  fresh = d.model.fresh
  result = try(form.save(d.model, s.trim(win.get_control_text(d.filename))))
  if typeof(result) == "error" then _note(d, result.message); return end if
  if result != "" then _note(d, result); return end if
  _enable(d.filename, false)
  d.saved_path = d.model.path
  d.saved = _snapshot(d)
  _note(d, "Saved " + d.saved_path)
  if not fresh then
    note = try(_offer_stubs(d))
    if typeof(note) == "error" then note = note.message end if
    if note != "" then _note(d, "Saved MSON. " + note) end if
  end if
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
  x = (pos[0] - LEFT) * 1000 div d.tools.scale
  y = (pos[1] - TOP) * 1000 div d.tools.scale
  f = d.model
  if held and not d.down then
    d.down = true
    d.move_index = -1
    d.tool = -1
    if pos[0] >= 16 and pos[0] < 166 and pos[1] >= TOP and pos[1] < TOP + 360 then
      d.tool = d.tools.page * 9 + (pos[1] - TOP) div 40
      if d.tool >= len(form.types()) then d.tool = -1 end if
      return
    end if
    if not _inside(f, x, y) or not _apply(d) then return end if
    i = len(f.nodes) - 1
    while i >= 0
      r = form.box(f, i)
      if x >= r[0] and x < r[0]+r[2] and y >= r[1] and y < r[1]+r[3] then
        _select(d, i)
        if not f.stack and not catalog.layout(f.nodes[i].get("type")) then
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
      gui.Control.setBounds(d.controls[i], LEFT + _scale(d,r[0]), TOP + _scale(d,r[1]), form._positive(_scale(d,r[2])), form._positive(_scale(d,r[3])))
      _guides(d, i)
    end if
    if not held then
      _guides(d, -1)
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
  if id >= 1850 and id <= 1862 and id != 1860 then _actions(d, id); return end if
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
  if id >= TOOLS and id < TOOLS + 9 then
    id = id + d.tools.page * 9
    names = form.types()
    if id - TOOLS >= len(names) then return end if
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
  _note(d, "Drag a tool to place it. Use Next for more tools, Edit inside for containers and the event arrow to cycle events.")
  msg = bytes(48, 0)
  while win.is_alive(d.hwnd)
    _layout_changed(d)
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
/// @param open_files Open source buffers excluded from automatic handler generation.
/// @param open_texts Current editor source for preserving unsaved code-behind edits.
/// @returns Saved path, or an empty string if no files were written.
function show(root, path, font, dark = false, open_files = void, open_texts = void)
  global _pending_handlers
  _pending_handlers = []
  f = void
  if path == "" then
    f = form.blank(root)
  else
    f = form.parse(root, path, fs.readAllText(path))
  end if
  hwnd = desktop.dialog("MiniGui Designer", 1116, 624)
  if hwnd is void then return error(7711, "Could not create the MiniGui Designer.") end if
  if typeof(open_files) != "array" then open_files = [] end if
  if typeof(open_texts) != "array" then open_texts = [] end if
  tools = Toolbox(open_files, open_texts, 0, [], void, 0, void, "", void, [], void, void, void, void, void, void, void, void, void, 1000, [])
  d = Designer(hwnd, font, f, -1, [], [], void, void, void, void, void, void, false, false, -1, -1, 0, 0, "", [], [], "", "", [], [], dark, void, void, false, 0, 0, tools)
  d.saved = _snapshot(d)
  result = try(_loop(d))
  desktop.finishDialog(hwnd)
  if typeof(result) == "error" then return result end if
  return d.saved_path
end function
