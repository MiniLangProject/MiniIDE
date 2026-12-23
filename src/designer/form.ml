// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Edit MSON forms in place, retaining unedited metadata, events and resources.
package designer.form

import std.ds.hashmap as hm
import std.fs as fs
import std.json as json
import std.string as s
import "git/atomic.ml" as atomic

/// Maximum client width in the design surface.
const WIDTH = 660
/// Maximum client height in the design surface.
const HEIGHT = 428

/// @internal
struct Form
  root, path, original, document, window, layout, nodes, width, height, stack, fresh
end struct

/// MiniGui control types exposed in the toolbox.
/// @returns Names in the same order as the toolbox buttons.
function types()
  return ["Button", "Label", "TextBox", "CheckBox", "RadioButton", "ComboBox", "ListBox", "ProgressBar", "PasswordBox"]
end function

/// @internal
function _id(value)
  if typeof(value) != "string" or value == "" or len(value) > 80 then return false end if
  disallowed = " app ui args main mainWindow print if then else end while loop true false and or not function return global const for to each in break continue switch case default struct enum are namespace import as package extern from returns symbol out static inline synchronized void is defer interface implements iterator yield async await "
  if s.indexOf(disallowed, " " + value + " ", 0) >= 0 then return false end if
  b = bytes(value)
  for i = 0 to len(b) - 1
    n = b[i]
    if n == 95 or (n >= 65 and n <= 90) or (n >= 97 and n <= 122) then continue end if
    if i == 0 or n < 48 or n > 57 then return false end if
  end for
  return true
end function

/// @internal
function _unique(f, id, exclude)
  if id == f.window.get("id") then return false end if
  if len(f.nodes) == 0 then return true end if
  for i = 0 to len(f.nodes) - 1
    if i != exclude and f.nodes[i].get("id") == id then return false end if
  end for
  return true
end function

/// @internal
function _number(value, fallback)
  if typeof(value) == "int" then return value end if
  return fallback
end function

/// @internal
function _resolve(f, value)
  if typeof(value) == "string" then return value end if
  if typeof(value) == "struct" then
    resources = f.document.get("resources")
    if typeof(resources) == "struct" and typeof(value.get("$resource")) == "string" then
      v = resources.get(value.get("$resource"))
      if typeof(v) == "string" then return v end if
    end if
  end if
  return ""
end function

/// @internal
function title(f)
  return _resolve(f, f.window.get("properties").get("title"))
end function

/// @internal
function set_title(f, value)
  if value != title(f) then f.window.get("properties").set("title", value) end if
end function

/// @internal
function text(f, i)
  return _resolve(f, f.nodes[i].get("properties").get("text"))
end function

/// @internal
function _default_height(kind)
  if kind == "ListBox" then return 90 end if
  if kind == "TextBox" or kind == "PasswordBox" then return 26 end if
  if kind == "Button" or kind == "ComboBox" then return 30 end if
  if kind == "CheckBox" or kind == "RadioButton" then return 22 end if
  return 24
end function

/// @internal
function box(f, index)
  p = f.nodes[index].get("properties")
  kind = f.nodes[index].get("type")
  x = _number(p.get("x"), 0)
  y = _number(p.get("y"), 0)
  w = f.width - 24
  if f.stack then
    opts = f.layout.get("properties")
    padding = 0
    spacing = 6
    if typeof(opts) == "struct" then
      padding = _number(opts.get("padding"), padding)
      spacing = _number(opts.get("spacing"), spacing)
    end if
    x = padding
    y = padding
    w = w - padding * 2
    i = 0
    while i < index
      item = f.nodes[i]
      i = i + 1
      y = y + _number(item.get("properties").get("height"), _default_height(item.get("type"))) + spacing
    end while
  end if
  return [x, y, _number(p.get("width"), w), _number(p.get("height"), _default_height(kind))]
end function

/// @internal
function _fits(f, rect)
  return rect[0] >= 0 and rect[1] >= 0 and rect[2] >= 8 and rect[3] >= 8 and rect[0] + rect[2] <= f.width and rect[1] + rect[3] <= f.height
end function

/// @internal
function _previewable(node)
  p = node.get("properties")
  if typeof(p) != "struct" then return false end if
  for each k in ["width", "height", "x", "y", "minimum", "maximum", "value", "selectedIndex"]
    if p.has(k) and typeof(p.get(k)) != "int" then return false end if
  end for
  for each k in ["checked", "visible", "enabled"]
    if p.has(k) and typeof(p.get(k)) != "bool" then return false end if
  end for
  for each k in ["margin", "fill", "alignment", "horizontalAlignment", "verticalAlignment", "dock"]
    if p.has(k) then return false end if
  end for
  if p.has("items") then
    items = p.get("items")
    if typeof(items) != "array" then return false end if
    for each val in items
      if typeof(val) != "string" then return false end if
    end for
  end if
  if node.get("type") == "ProgressBar" then
    if p.getOr("maximum", 100) <= p.getOr("minimum", 0) then return false end if
  end if
  return true
end function

/// Update the client area while keeping all controls inside it.
/// @param f The form being resized.
/// @param width New client width in pixels.
/// @param height New client height in pixels.
/// @returns True when the new bounds fit the surface and its children.
function resize(f, width, height)
  if typeof(width) != "int" or typeof(height) != "int" then return false end if
  if width < 60 or height < 40 or width > WIDTH or height > HEIGHT then return false end if
  old_w = f.width
  old_h = f.height
  f.width = width
  f.height = height
  i = 0
  while i < len(f.nodes)
    if not _fits(f, box(f, i)) then
      f.width = old_w
      f.height = old_h
      return false
    end if
    i = i + 1
  end while
  properties = f.window.get("properties")
  if old_w != width then properties.set("width", width + 16) end if
  if old_h != height then properties.set("height", height + 39) end if
  return true
end function

/// Parse a supported flat form. Other documents open in the source editor.
/// @param root Project directory.
/// @param path Absolute path, or empty for a new form.
/// @param source Complete MSON text.
/// @returns Editable form or error 7710 for unsupported layouts.
function parse(root, path, source)
  doc = json.tryParse(source)
  if typeof(doc) != "struct" or doc.get("version") != 1 then return error(7710, "Expected MSON version 1.") end if
  windows = doc.get("windows")
  if typeof(windows) != "array" or len(windows) != 1 then return error(7710, "Designer requires a single window.") end if
  window = windows[0]
  if window.get("type") != "Window" then return error(7710, "Expected a MiniGui window.") end if
  properties = window.get("properties")
  if typeof(properties) != "struct" then return error(7710, "Expected window properties.") end if
  if typeof(properties.getOr("width", 640)) != "int" or typeof(properties.getOr("height", 400)) != "int" then return error(7710, "Expected integer window dimensions.") end if
  layout = window.get("layout")
  style = layout.get("type")
  if style != "Canvas" and style != "VerticalStack" then return error(7710, "Designer supports Canvas and VerticalStack.") end if
  nodes = layout.get("children")
  if typeof(nodes) != "array" or len(nodes) > 64 then return error(7710, "Expected up to 64 controls.") end if
  w = _number(properties.get("width"), 640) - 16
  h = _number(properties.get("height"), 400) - 39
  if w < 60 or h < 40 or w > WIDTH or h > HEIGHT then return error(7710, "Window exceeds the design surface.") end if
  f = Form(root, path, source, doc, window, layout, nodes, w, h, style == "VerticalStack", path == "")
  if len(nodes) == 0 then return f end if
  for i = 0 to len(nodes) - 1
    node = nodes[i]
    supported = false
    for each name in types()
      if name == node.get("type") then supported = true end if
    end for
    if supported == false or node.has("children") then return error(7710, "Nested or unsupported control.") end if
    if typeof(node.get("id")) != "string" then return error(7710, "Every control needs an id.") end if
    if node.has("properties") == false then node.set("properties", hm.HashMap.new()) end if
    if not _previewable(node) then return error(7710, "Control requires layout or resource evaluation.") end if
    if not _fits(f, box(f, i)) then return error(7710, "Control exceeds the window bounds.") end if
  end for
  return f
end function

/// Create a new application with a modern MiniLang code-behind module.
/// @param root Project directory for the two new files.
/// @returns An empty form in design mode.
function blank(root)
  return parse(root, "", "{\"version\":1,\"namespace\":\"form_ui\",\"codeBehind\":\"form.ml2\",\"application\":{\"name\":\"Form\",\"startupWindow\":\"mainWindow\"},\"windows\":[{\"id\":\"mainWindow\",\"type\":\"Window\",\"properties\":{\"title\":\"My application\",\"width\":676,\"height\":467},\"layout\":{\"type\":\"Canvas\",\"children\":[]}}]}")
end function

/// @internal
function _snap(v, limit)
  if v < 0 then return 0 end if
  v = ((v + 2) div 4) * 4
  if v > limit then return limit end if
  return v
end function

/// @internal
function move(f, i, x, y)
  if f.stack then return end if
  rect = box(f, i)
  props = f.nodes[i].get("properties")
  props.set("x", _snap(x, f.width - rect[2]))
  props.set("y", _snap(y, f.height - rect[3]))
end function

/// @internal
function size_control(f, i, w, h)
  r = box(f, i)
  w = _snap(w, f.width - r[0])
  h = _snap(h, f.height - r[1])
  if f.stack or w < 8 or h < 8 then return end if
  p = f.nodes[i].get("properties")
  p.set("width", w)
  p.set("height", h)
end function

/// Find the next vacant slot when a toolbox button is clicked.
/// @param f Current form.
/// @param kind MiniGui control type.
/// @returns An x/y pair, or an empty array if no standard slot fits.
function vacant(f, kind)
  if f.stack then return [0, 0] end if
  height = 32
  if kind == "ListBox" then height = 88 end if
  x = 16
  while x + 148 <= f.width
    y = 16
    while y + height <= f.height
      next_y = y
      i = 0
      while i < len(f.nodes)
        r = box(f, i)
        if x < r[0]+r[2] and x+148 > r[0] and y < r[1]+r[3] and y+height > r[1] then next_y = r[1] + r[3] + 12 end if
        i = i + 1
      end while
      if next_y == y then return [x, y] end if
      y = next_y
    end while
    x = x + 160
  end while
  return []
end function

/// Add a new native widget. Its ID is unique within this form.
/// @param f Current form.
/// @param kind MiniGui control type.
/// @param x Horizontal drop coordinate.
/// @param y Vertical drop coordinate.
/// @returns New control index or -1 if the window is full.
function add(f, kind, x, y)
  if len(f.nodes) >= 64 then return -1 end if
  n = 1
  base = s.toLowerAscii(kind)
  while _unique(f, base + n, -1) == false
    n = n + 1
  end while
  node = hm.HashMap.new()
  p = hm.HashMap.new()
  node.set("type", kind)
  node.set("id", base + n)
  node.set("properties", p)
  w = 148
  h = 32
  if kind == "ListBox" then h = 88 end if
  if kind == "ProgressBar" then p.set("value", 60) end if
  if kind == "Button" or kind == "Label" or kind == "CheckBox" or kind == "RadioButton" then p.set("text", kind + " " + n) end if
  if kind == "ComboBox" or kind == "ListBox" then
    p.set("items", ["First", "Second", "Third"])
    p.set("selectedIndex", 0)
  end if
  if kind == "Button" and f.fresh then node.set("events", json.parse("{\"click\":\"onButtonClick\"}")) end if
  if w > f.width then w = f.width end if
  p.set("width", w)
  p.set("height", h)
  old = f.nodes
  i = len(old)
  f.nodes = old + [node]
  move(f, i, x, y)
  if not _fits(f, box(f, i)) then f.nodes = old; return -1 end if
  f.layout.set("children", f.nodes)
  return i
end function

/// @internal
function remove(f, index)
  if index < 0 or index >= len(f.nodes) then return end if
  nodes = []
  for i = 0 to len(f.nodes) - 1
    if i != index then nodes = nodes + [f.nodes[i]] end if
  end for
  f.nodes = nodes
  f.layout.set("children", nodes)
end function

/// @internal
function extra(f, index)
  kind = f.nodes[index].get("type")
  p = f.nodes[index].get("properties")
  if kind == "ComboBox" or kind == "ListBox" then return s.join(p.getOr("items", []), "|") end if
  if kind == "CheckBox" or kind == "RadioButton" then
    if p.get("checked") == true then return "true" end if
    return "false"
  end if
  if kind == "ProgressBar" then return "" + _number(p.get("value"), 0) end if
  return _resolve(f, p.get("tooltip"))
end function

/// Apply validated changes only after checking all fields.
/// @param f Current form.
/// @param index Control being edited.
/// @param id Unique MiniLang identifier.
/// @param caption The control text.
/// @param rect Four integers for x, y, width and height.
/// @param value Type-specific inspector value.
/// @returns Validation message, empty on success.
function update(f, index, id, caption, rect, value)
  node = f.nodes[index]
  p = node.get("properties")
  if id != node.get("id") and (not _id(id) or not _unique(f, id, index)) then return "Use a unique MiniLang identifier." end if
  for each n in rect
    if typeof(n) != "int" then return "Bounds must be integers." end if
  end for
  if not _fits(f, rect) then return "Keep the control inside the window." end if
  original = box(f, index)
  if f.stack then
    if rect[0] != original[0] or rect[1] != original[1] then return "Stack positions are automatic." end if
    if len(f.nodes) > 0 then
      last = box(f, len(f.nodes) - 1)
      if last[1] + last[3] + rect[3] - original[3] > f.height then return "Not enough space in the stack." end if
    end if
  end if
  kind = node.get("type")
  if value != extra(f, index) then
    if kind == "ComboBox" or kind == "ListBox" then
      items = s.split(value, "|")
      p.set("items", items)
      if _number(p.get("selectedIndex"), -1) >= len(items) then p.set("selectedIndex", -1) end if
    else if kind == "CheckBox" or kind == "RadioButton" then
      if value != "true" and value != "false" then return "Checked must be true or false." end if
      p.set("checked", value == "true")
    else if kind == "ProgressBar" then
      v = try(toNumber(value))
      if typeof(v) != "int" or v < _number(p.get("minimum"), 0) or v > _number(p.get("maximum"), 100) then return "Value is outside the progress range." end if
      p.set("value", v)
    else
      p.set("tooltip", value)
    end if
  end if
  node.set("id", id)
  if caption != text(f, index) then p.set("text", caption) end if
  keys = ["x","y","width","height"]
  for i = 0 to 3
    if rect[i] != original[i] then p.set(keys[i], rect[i]) end if
  end for
  return ""
end function

/// @internal
function _publish(path, text, replace)
  tmp = path + ".miniide.tmp"
  fd = try(atomic.reserve(tmp))
  if typeof(fd) == "error" then return "Could not reserve " + tmp end if
  written = try(atomic.finish(fd, bytes(text)))
  if typeof(written) == "error" then fs.delete(tmp); return "Could not write " + path end if
  ok = try(atomic.publish(tmp, path, replace))
  if typeof(ok) == "error" then fs.delete(tmp); return "Could not publish " + path end if
  return ""
end function

/// Save a form and create its handler module once. Never replace a code file.
/// @param f Current form.
/// @param stem New form name without a file extension.
/// @returns Error message, empty on success.
function save(f, stem)
  path = f.path
  if f.fresh then
    if not _id(stem) then return "Choose a file name using letters, numbers and underscores." end if
    path = fs.joinPath(f.root, stem + ".mson")
    code = fs.joinPath(f.root, stem + ".ml2")
    if fs.exists(path) or fs.exists(code) then return "Name already in use. Choose another form name." end if
    f.document.set("codeBehind", stem + ".ml2")
    f.document.set("namespace", stem + "_ui")
    f.document.get("application").set("name", stem)
    handler = "package " + stem + "_events;\n\nimport MiniGuiLib.minigui as gui;\n\nint onButtonClick(dynamic ui, dynamic event)\n{\n    gui.Control.setText(event.sender, \"Clicked\");\n    return 0;\n}\n"
    msg = _publish(code, handler, false)
    if msg != "" then return msg end if
  else
    now = try(fs.readAllText(path))
    if typeof(now) != "string" or now != f.original then return "File changed on disk. Reopen before editing." end if
  end if
  output = json.stringifyPretty(f.document, 2) + "\n"
  msg = _publish(path, output, f.fresh == false)
  if msg != "" then return msg end if
  f.original = output
  f.path = path
  f.fresh = false
  return ""
end function
