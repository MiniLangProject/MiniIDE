// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Edit MSON forms in place, retaining unedited metadata, events and resources.
package designer.form

import std.ds.hashmap as hm
import std.fs as fs
import std.json as json
import std.string as s
import "git/atomic.ml" as atomic
import "designer/catalog.ml" as catalog
import "lang/symbols.ml" as symbols
import "lang/syntax.ml" as syntax

/// Maximum client width in the design surface.
const WIDTH = 660
/// Maximum client height in the design surface.
const HEIGHT = 428

/// @internal
struct Form
  root, path, original, document, window, layout, nodes, width, height, stack, fresh, parents
end struct

/// MiniGui control types exposed in the toolbox. Returns names in the same order as the toolbox buttons.
function types()
  return catalog.types()
end function

/// @internal
function _id(value)
  if typeof(value) != "string" or value == "" or len(value) > 80 then return false end if
  disallowed = " app ui args main mainWindow print if then else end while loop true false and or not function return global const for to each in break continue switch case default struct enum are namespace import as package extern from returns symbol out static inline synchronized void is defer interface implements iterator yield async await "
  if s.indexOf(disallowed, " " + value + " ", 0) >= 0 then return false end if
  if catalog.contains(syntax.keywords(true), value) then return false end if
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
  if exclude >= 0 and f.nodes[exclude].get("id") == id then return true end if
  return not _has(f.window.get("layout"), id)
end function

/// @internal
function _has(node, id)
  if node.get("id") == id then return true end if
  for each child in node.getOr("children", [])
    if _has(child, id) then return true end if
  end for
  return false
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
function _positive(value)
  if value < 1 then return 1 end if
  return value
end function

/// Compute sibling slots using the same placement rules as the MiniGui generator.
/// @param f Current form model.
/// @param index Control index in the form.
function box(f, index)
  style = f.layout.get("type")
  opts = f.layout.get("properties")
  pad = 0
  if not catalog.layout(style) then pad = 8 end if
  pad = _number(opts.get("padding"), pad)
  spacing = _number(opts.get("spacing"), 6)
  cols = _positive(_number(opts.get("columns"), 2))
  left = pad
  top = pad
  right = f.width - pad
  bottom = f.height - pad
  if style == "GroupBox" then top = top + 14 end if
  if style == "TabControl" then left = 0; top = 30; right = f.width end if
  x = left
  y = top
  column = 0
  tallest = 0
  for i = 0 to index
    node = f.nodes[i]
    p = node.get("properties")
    kind = node.get("type")
    fallback = catalog.height(kind)
    if catalog.layout(kind) then fallback = _positive(bottom - y) end if
    w = _number(p.get("width"), right - left)
    h = _positive(_number(p.get("height"), fallback))
    if style == "Canvas" then
      x = _number(p.get("x"), 0)
      y = _number(p.get("y"), 0)
    else if style == "Grid" then
      cell = _positive((right - left - spacing * (cols - 1)) div cols)
      x = left + column * (cell + spacing)
      w = _number(p.get("width"), cell)
    else if style == "WrapPanel" or style == "HorizontalStack" then
      w = _number(p.get("width"), 120)
      if style == "WrapPanel" and x > left and x + w > right then
        x = left
        y = y + tallest + spacing
        tallest = 0
      end if
    else if style == "DockPanel" then
      dock = p.getOr("dock", "top")
      if dock == "top" and i == len(f.nodes)-1 then dock = "fill" end if
      x = left
      y = top
      if dock == "bottom" then y = bottom - h; bottom = y - spacing
      else if dock == "right" then x = right - w; right = x - spacing
      else if dock == "left" then left = x + w + spacing
      else if dock == "top" then top = y + h + spacing
      else if p.get("dock") == "fill" then w = right - left; h = bottom - top
      end if
    end if
    if i == index then return [x, y, _positive(w), _positive(h)] end if
    if h > tallest then tallest = h end if
    if style == "Grid" then
      column = column + 1
      if column >= cols then y = y + tallest + spacing; tallest = 0; column = 0 end if
    else if style == "WrapPanel" or style == "HorizontalStack" then
      x = x + w + spacing
    else if style != "TabControl" then
      y = y + h + spacing
    end if
  end for
end function

/// @internal
function _fits(f, rect)
  return rect[0] >= 0 and rect[1] >= 0 and rect[2] >= 1 and rect[3] >= 1 and rect[0] + rect[2] <= f.width and rect[1] + rect[3] <= f.height
end function

/// @internal
function _check(node, depth, ids)
  if depth > 16 or typeof(node) != "struct" then return false end if
  kind = node.get("type")
  if not catalog.contains(types(), kind) then return false end if
  if node.has("id") then
    id = node.get("id")
    if typeof(id) != "string" or ids.has(id) then return false end if
    ids.set(id, true)
  end if
  if node.has("properties") == false then node.set("properties", hm.HashMap.new()) end if
  p = node.get("properties")
  if typeof(p) != "struct" then return false end if
  for each k in ["x","y","minimum","maximum","selectedIndex","step","smallStep","largeStep","padding","spacing"]
    if p.has(k) and typeof(p.get(k)) != "int" then return false end if
  end for
  if catalog.number(kind) and p.has("value") and typeof(p.get("value")) != "int" then return false end if
  if catalog.number(kind) and p.getOr("maximum",100) <= p.getOr("minimum",0) then return false end if
  for each k in ["checked","visible","enabled"]
    if p.has(k) and typeof(p.get(k)) != "bool" then return false end if
  end for
  if p.has("items") and typeof(p.get("items")) != "array" then return false end if
  if catalog.choices(kind) then
    for each val in p.getOr("items", [])
      if typeof(val) != "string" then return false end if
    end for
  end if
  if node.has("events") and typeof(node.get("events")) != "struct" then return false end if
  children = node.getOr("children", [])
  if typeof(children) != "array" or len(children) > 128 then return false end if
  if len(children) > 0 and not catalog.container(kind) then return false end if
  for each child in children
    if not _check(child, depth + 1, ids) then return false end if
  end for
  return true
end function

/// Drill into a layout without detaching it from the serialized tree.
/// @param f Current form model.
/// @param index Control index in the form.
function enter(f, index)
  if index < 0 or index >= len(f.nodes) or len(f.parents) >= 16 then return false end if
  node = f.nodes[index]
  if not catalog.container(node.get("type")) then return false end if
  r = box(f, index)
  f.parents = f.parents + [[f.layout, f.width, f.height, index]]
  f.layout = node
  f.nodes = node.getOr("children", [])
  f.stack = node.get("type") != "Canvas"
  f.width = r[2]
  f.height = r[3]
  return true
end function

/// @internal
function up(f)
  if len(f.parents) == 0 then return -1 end if
  prev = f.parents[len(f.parents)-1]
  f.layout = prev[0]
  f.width = prev[1]
  f.height = prev[2]
  f.nodes = f.layout.get("children")
  f.stack = f.layout.get("type") != "Canvas"
  rest = []
  i = 0
  while i+1 < len(f.parents)
    rest = rest + [f.parents[i]]
    i = i + 1
  end while
  f.parents = rest
  return prev[3]
end function

/// @internal
function align(f, index, mode)
  if index < 0 or f.stack or catalog.layout(f.nodes[index].get("type")) then return false end if
  rect = box(f, index)
  p = f.nodes[index].get("properties")
  dx = f.width - rect[2]
  dy = f.height - rect[3]
  if dx < 0 or dy < 0 then return false end if
  if mode == 0 then p.set("x", 0)
  else if mode == 1 then p.set("x", dx div 2)
  else if mode == 2 then p.set("x", dx)
  else if mode == 3 then p.set("y", 0)
  else if mode == 4 then p.set("y", dy div 2)
  else if mode == 5 then p.set("y", dy)
  else return false
  end if
  return true
end function

/// Update the client area while keeping all controls inside it. Returns true when the new bounds fit the surface and its children.
/// @param f The form being resized.
/// @param width New client width in pixels.
/// @param height New client height in pixels.
function resize(f, width, height)
  if typeof(width) != "int" or typeof(height) != "int" then return false end if
  if width < 60 or height < 40 or width > 4096 or height > 4096 or len(f.parents) > 0 then return false end if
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

/// Parse a single-window form with recursive layouts. Other documents open in the source editor. Returns editable form or error 7710 for unsupported layouts.
/// @param root Project directory.
/// @param path Absolute path, or empty for a new form.
/// @param source Complete MSON text.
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
  if typeof(layout) != "struct" or not catalog.container(layout.get("type")) then return error(7710, "Expected a supported MiniGui layout.") end if
  ids = hm.HashMap.new()
  ids.set(window.getOr("id", "mainWindow"), true)
  if not _check(layout, 0, ids) then return error(7710, "Unsupported MSON tree, control properties or duplicate id.") end if
  w = _number(properties.get("width"), 640) - 16
  h = _number(properties.get("height"), 400) - 39
  if w < 60 or h < 40 or w > 4096 or h > 4096 then return error(7710, "Window exceeds the design surface.") end if
  return Form(root, path, source, doc, window, layout, layout.getOr("children", []), w, h, layout.get("type") != "Canvas", path == "", [])
end function

/// Create a new application with a modern MiniLang code-behind module. Returns an empty form in design mode.
/// @param root Project directory for the two new files.
function blank(root)
  return parse(root, "", "{\"version\":1,\"namespace\":\"form_ui\",\"codeBehind\":\"form.ml2\",\"application\":{\"name\":\"Form\",\"startupWindow\":\"mainWindow\"},\"windows\":[{\"id\":\"mainWindow\",\"type\":\"Window\",\"properties\":{\"title\":\"My application\",\"width\":676,\"height\":467},\"layout\":{\"type\":\"Canvas\",\"children\":[]}}]}")
end function

/// @internal
function _snap(v, limit)
  if v < 0 or limit < 0 then return 0 end if
  v = ((v + 2) div 4) * 4
  if v > limit then return limit end if
  return v
end function

/// @internal
function move(f, i, x, y)
  if f.stack or catalog.layout(f.nodes[i].get("type")) then return end if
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

/// Find the next vacant slot when a toolbox button is clicked. Returns an x/y pair, or an empty array if no standard slot fits.
/// @param f Current form.
/// @param kind MiniGui control type.
function vacant(f, kind)
  if f.stack then return [0, 0] end if
  height = catalog.height(kind)
  if height < 32 then height = 32 end if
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

/// Add a new native widget. Its ID is unique within this form. Returns new control index or -1 if the window is full.
/// @param f Current form.
/// @param kind MiniGui control type.
/// @param x Horizontal drop coordinate.
/// @param y Vertical drop coordinate.
function add(f, kind, x, y)
  if len(f.parents) >= 16 or len(f.nodes) >= 128 or not catalog.contains(types(), kind) then return -1 end if
  // Layout nodes do not have x/y in MSON. Place them in a movable Panel on a Canvas.
  wrapped = ""
  if not f.stack and catalog.layout(kind) then
    if len(f.parents) >= 15 then return -1 end if
    wrapped = kind
    kind = "Panel"
  end if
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
  h = catalog.height(kind)
  if h < 32 and kind != "Splitter" and kind != "Separator" then h = 32 end if
  if catalog.container(kind) then w = 300; h = 192 end if
  if kind == "Chart" or kind == "DataGrid" then w = 252 end if
  catalog.defaults(node, n)
  if wrapped != "" then
    child = hm.HashMap.new()
    child.set("type", wrapped)
    child.set("properties", hm.HashMap.new())
    catalog.defaults(child, n)
    node.set("children", [child])
  end if
  if kind == "Button" and f.fresh then node.set("events", json.parse("{\"click\":\"onButtonClick\"}")) end if
  if f.layout.get("type") == "Grid" then
    cols = _positive(_number(f.layout.get("properties").get("columns"), 2))
    cell = _positive((f.width - (cols-1)*6) div cols)
    if w > cell then w = cell end if
  end if
  if not catalog.layout(f.layout.get("type")) and w + 16 > f.width then w = _positive(f.width - 16) end if
  if w > f.width then w = f.width end if
  if h > f.height then h = f.height end if
  p.set("width", w)
  p.set("height", h)
  old = f.nodes
  i = len(old)
  f.nodes = old + [node]
  move(f, i, x, y)
  if not f.stack and not _fits(f, box(f, i)) then f.nodes = old; return -1 end if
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
function target(f, index)
  if index < 0 then return f.window end if
  return f.nodes[index]
end function

/// @internal
function handler(node, event)
  events = node.get("events")
  if typeof(events) != "struct" then return "" end if
  return events.getOr(event, "")
end function

/// @internal
function bind(node, event, value)
  if not catalog.contains(catalog.events(node.get("type")), event) then return "Unsupported event." end if
  if value != "" and not _id(value) then return "Use a MiniLang identifier for the handler." end if
  if value != "" and node.getOr("id", "") == "" then return "Choose a control ID first." end if
  if handler(node, event) == value then return "" end if
  if not node.has("events") then node.set("events", hm.HashMap.new()) end if
  events = node.get("events")
  if value == "" then
    events.remove(event)
    if len(events.keysArray()) == 0 then node.remove("events") end if
  else
    events.set(event, value)
  end if
  return ""
end function

/// @internal
function _handlers(node, names)
  events = node.get("events")
  if typeof(events) == "struct" then
    for each event in events.keysArray()
      name = events.get(event)
      if _id(name) and not catalog.contains(names, name) then names = names + [name] end if
    end for
  end if
  for each child in node.getOr("children", [])
    names = _handlers(child, names)
  end for
  return names
end function

/// Generate only missing declarations, preserving existing handler implementations.
/// @param f Current form model.
/// @param source Current code-behind text.
/// @param modern Use the .ml2 dialect when true.
function stubs(f, source, modern)
  names = _handlers(f.window.get("layout"), _handlers(f.window, []))
  if len(names) == 0 then return "" end if
  path = "form.ml"
  if modern then path = "form.ml2" end if
  declarations = symbols._scan_source(path, source, [])
  result = ""
  for each name in names
    if symbols._has_symbol(declarations, name) then continue end if
    if modern then
      result = result + "\nint " + name + "(dynamic ui, dynamic event)\n{\n    return 0;\n}\n"
    else
      result = result + "\nfunction " + name + "(ui, event)\n  return 0\nend function\n"
    end if
  end for
  return result
end function

/// @internal
function extra(f, index)
  kind = f.nodes[index].get("type")
  p = f.nodes[index].get("properties")
  key = catalog.key(kind)
  if key == "items" then return s.join(p.getOr(key, []), "|") end if
  if key == "checked" then
    if p.get("checked") == true then return "true" end if
    return "false"
  end if
  if key == "values" then return json.stringify(p.getOr(key, [])) end if
  if key == "spacing" then return "" + _number(p.get(key), 6) end if
  if key == "columns" then return "" + _number(p.get(key), 2) end if
  if catalog.number(kind) then return "" + _number(p.get("value"), 0) end if
  return _resolve(f, p.get(key))
end function

/// @internal
function set_extra(node, value)
  kind = node.get("type")
  p = node.get("properties")
  key = catalog.key(kind)
  if key == "items" then
    items = s.split(value, "|")
    p.set("items", items)
    if _number(p.get("selectedIndex"), -1) >= len(items) then p.set("selectedIndex", -1) end if
  else if key == "checked" then
    if value != "true" and value != "false" then return "Checked must be true or false." end if
    p.set(key, value == "true")
  else if key == "values" then
    values = json.tryParse(value)
    if typeof(values) != "array" then return "Enter chart data as [10,20,30]." end if
    for each val in values
      if typeof(val) != "int" or val < 0 then return "Enter nonnegative integers." end if
    end for
    p.set(key, values)
  else if catalog.number(kind) or key == "spacing" or key == "columns" then
    v = try(toNumber(value))
    if typeof(v) != "int" then return "Enter a whole number." end if
    if key == "spacing" and (v < 0 or v > 256) then return "Spacing must be 0 to 256." end if
    if key == "columns" and (v < 1 or v > 128) then return "Columns must be 1 to 128." end if
    if catalog.number(kind) and (v < _number(p.get("minimum"), 0) or v > _number(p.get("maximum"), 100)) then return "Value is outside the control range." end if
    p.set(key, v)
  else
    if key == "orientation" and value != "vertical" and value != "horizontal" then return "Use vertical or horizontal." end if
    p.set(key, value)
  end if
  return ""
end function

/// Apply validated changes only after checking all fields. Returns validation message, empty on success.
/// @param f Current form.
/// @param index Control being edited.
/// @param id Unique MiniLang identifier.
/// @param caption The control text.
/// @param rect Four integers for x, y, width and height.
/// @param value Type-specific inspector value.
function update(f, index, id, caption, rect, value)
  node = f.nodes[index]
  p = node.get("properties")
  if id != node.getOr("id", "") and (not _id(id) or not _unique(f, id, index)) then return "Use a unique MiniLang identifier." end if
  for each n in rect
    if typeof(n) != "int" then return "Bounds must be integers." end if
  end for
  original = box(f, index)
  kind = node.get("type")
  if f.stack or catalog.layout(kind) then
    if rect[0] != original[0] or rect[1] != original[1] then return "Layout positions are automatic." end if
  else if not _fits(f, rect) then return "Keep the control inside its container."
  end if
  if rect[2] < 1 or rect[3] < 1 or rect[2] > 4096 or rect[3] > 4096 then return "Size must be 1 to 4096." end if
  if value != extra(f, index) then
    msg = set_extra(node, value)
    if msg != "" then return msg end if
  end if
  if id != "" then node.set("id", id) end if
  if not catalog.layout(kind) and caption != text(f, index) then p.set("text", caption) end if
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

/// Save a form and create its handler module once. Never replace a code file. Returns error message, empty on success.
/// @param f Current form.
/// @param stem New form name without a file extension.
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
    msg = _publish(code, handler + stubs(f, handler, true), false)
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
