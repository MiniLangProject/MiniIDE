// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0

//! MiniGui workspace composition and responsive docking.
package ui.workspace

import std.string as s
import "ui/terminal.ml" as terminal
import "ui/toolbar.ml" as toolbar
import "ui/preferences.ml" as prefs
import "ui/theme.ml" as theme
import MiniGuiLib.presentation as dock
import "ui/desktop.ml" as desktop
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

const MENU_FIRST = 19000
const TOP = 76
const TABS = 32
const PAD = 8
const GUTTER = 62

/// Workspace controls and dimensions used by hit testing.
struct Chrome
  /// MiniGui menu bar.
  menu,
  /// Toolbar buttons in display order.
  actions,
  /// Width reserved for the project tree.
  left,
  /// Height of the bottom dock.
  bottom,
  /// Native Git command popup.
  git,
  refactor,
  debugPopup,
  top, treeX, treeWidth, outputY, outputHeight, overview, mapVisible,
  treeGrip, panelGrip,
end struct

/// Build the workspace menu and command row.
/// @param hwnd Native window or control handle.
/// @param font Shared font handle or void.
/// @param commands Pairs of command IDs and captions.
/// @param git Git popup handle.
/// @param refactor Refactoring commands.
/// @param debugPopup Debugger commands.
function create(hwnd, font, commands, git, refactor, debugPopup)
  menu = desktop.menuBar(hwnd, font, ["File", "Edit", "Navigation", "Refactor", "Debug", "Git", "Configuration", "Help"], MENU_FIRST)
  actions = toolbar.create(hwnd,font,commands)
  overview = desktop.widget(hwnd, "gutter", 0, "", win.make_font(-4, "Consolas", false))
  desktop.visible(overview, false)
  treeGrip = desktop.widget(hwnd, "label", 0, "", font)
  panelGrip = desktop.widget(hwnd, "label", 0, "", font)
  return Chrome(menu, actions, 280, 210, git, refactor, debugPopup, TOP, PAD, 264, 0, 0, overview, false, treeGrip, panelGrip)
end function

/// Apply theme colors to the command row, status and output controls.
/// @param st Current IDE state.
/// @param dark Whether the dark theme is active.
function applyColors(st, dark)
  chrome = "#f2f4f7"
  panel = "#ffffff"
  ink = "#1f2328"
  if dark then
    chrome = "#2b2d30"
    panel = "#1e1f22"
    ink = "#d9dce2"
  end if
  desktop.theme(dark)
  for each handle in [st.chrome.menu, st.panel_title]
    desktop.colors(handle, ink, chrome)
  end for
  for each handle in [st.result_list, st.autocomplete_list, st.assistant_input]
    desktop.colors(handle, ink, panel)
  end for
  terminal.colors(st, ink, panel)
  desktop.colors(st.chrome.treeGrip, ink, "#7896ad")
  desktop.colors(st.chrome.panelGrip, ink, "#7896ad")
  desktop.colors(st.status, "#ffffff", "#225c88")
#if TARGET_OS == "linux"
  buttonColor = "#e0e5ec"
  if dark then buttonColor = "#3b3e45" end if
  for each button in st.chrome.actions
    desktop.colors(button, ink, buttonColor)
  end for
  desktop.colors(st.chrome.actions[3], "#ffffff", "#196848")
  desktop.colors(st.chrome.actions[5], "#ffffff", "#ab3038")
#endif
end function

/// Highlight the selected output view and clear the previous highlight.
/// @param st Current IDE state.
function panelSelection(st)
  base = "#e0e5ec"
  ink = "#1f2328"
  if st.theme_mode == "dark" then
    base = "#35383e"
    ink = "#d9dce2"
  end if
  for i = 0 to len(st.panel.tabs) - 1
    if i == st.panel.active then
      desktop.colors(st.panel.tabs[i], "#ffffff", "#225c88")
    else
      desktop.colors(st.panel.tabs[i], ink, base)
    end if
  end for
end function

/// Fit the command row to the available client width.
/// @param chrome Workspace controls and geometry.
/// @param width Available width in pixels.
function _actions(chrome, width)
  // Low priority actions remain available through the menus and shortcuts.
  sizes = [120, 94, 98, 86, 96, 90, 106, 84, 92, 96]
  x = PAD
  // Keep Stop reachable even in a narrow workspace.
  if width < 650 then
    for i = 0 to len(chrome.actions)-1
      show = i == 5 or (i >= 2 and i <= 4 and x + sizes[i] + 108 <= width)
      desktop.visible(chrome.actions[i],show)
      if show then
        desktop.bounds(chrome.actions[i],x,35,sizes[i],32)
        x = x + sizes[i] + 5
      end if
    end for
    return
  end if
  for i = 0 to len(chrome.actions) - 1
    button = chrome.actions[i]
    if i == 2 or i == 7 then x = x + 10 end if
    show = x + sizes[i] <= width - PAD
    desktop.visible(button, show)
    if show then desktop.bounds(button, x, 35, sizes[i], 32) end if
    x = x + sizes[i] + 5
  end for
end function

/// Dock the project, editor, status and output regions for the current client area.
/// @param st Current IDE state.
/// @param markdown Whether the editor displays a rendered Markdown document.
function arrange(st, markdown)
  global _redocked
  global _treeEdge
  global _panelEdge
  _redocked = false
  size = win.client_size(st.hwnd)
  width = size[0]
  height = size[1]
  if width < 1 or height < 1 then return st end if
  if width == st.last_w and height == st.last_h and not _dragged(st) then return st end if
  st.last_w = width
  st.last_h = height
  chrome = st.chrome
  settings = prefs.layout()
  side = "left"
  edge = "bottom"
  if settings[0] == 1 then side = "right" end if
  if settings[1] == 1 then edge = "top" end if
  treeSize = dock.clamp(width div 4, 130, 320)
  if settings[3] > 0 then treeSize = dock.clamp(80 + 80*settings[3], 130, width - 320) end if
  if width < 480 then treeSize = PAD end if
  panelSize = dock.clamp(height div 4, 128, 270) - 23
  if settings[4] > 0 then panelSize = dock.clamp(100 + 60*settings[4], 105, height - 250) end if
  chrome.mapVisible = settings[2] == 1 and not markdown and width - treeSize >= 580
  regions = dock.arrangeDock(0, 0, width, height - 23, [
    dock.DockChild("commands", "top", 0, TOP, true),
    dock.DockChild("output", edge, 0, panelSize, true),
    dock.DockChild("project", side, treeSize, 0, true),
    dock.DockChild("documents", "top", 0, TABS, true),
    dock.DockChild("gutter", "left", GUTTER, 0, markdown == false),
    dock.DockChild("overview", "right", 96, 0, chrome.mapVisible),
    dock.DockChild("editor", "fill", 0, 0, true),
  ])
  desktop.bounds(chrome.menu, PAD, 6, width - PAD * 2, 24)
  _actions(chrome, width)
  tree = dock.region(regions, "project")
  desktop.visible(st.tree, tree.width > PAD)
  chrome.treeX = tree.x + PAD
  chrome.treeWidth = tree.width - 2 * PAD
  if tree.width > PAD then desktop.bounds(st.tree, chrome.treeX, tree.y, chrome.treeWidth, tree.height - PAD) end if
  tabs = dock.region(regions, "documents")
  chrome.left = tabs.x
  chrome.top = tabs.y
  desktop.bounds(st.tabbar, tabs.x, tabs.y, tabs.width - PAD, tabs.height)
  desktop.visible(st.line_numbers, markdown == false)
  if markdown == false then
    margin = dock.region(regions, "gutter")
    desktop.bounds(st.line_numbers, margin.x, margin.y, margin.width, margin.height - PAD)
  end if
  editor = dock.region(regions, "editor")
  desktop.bounds(st.editor, editor.x, editor.y, editor.width - PAD, editor.height - PAD)
  desktop.visible(chrome.overview, chrome.mapVisible)
  if chrome.mapVisible then
    mini = dock.region(regions, "overview")
    desktop.bounds(chrome.overview, mini.x, mini.y, mini.width - PAD, mini.height - PAD)
  end if
  output = dock.region(regions, "output")
  chrome.bottom = height - editor.y - editor.height
  chrome.outputY = output.y
  chrome.outputHeight = output.height
  gripX = tree.x + tree.width - 6
  if settings[0] == 1 then gripX = tree.x + 2 end if
  desktop.visible(chrome.treeGrip, tree.width > PAD)
  desktop.bounds(chrome.treeGrip, gripX, tree.y + tree.height div 2 - 32, 4, 64)
  gripY = output.y - 6
  if settings[1] == 1 then gripY = output.y + output.height - 4 end if
  desktop.bounds(chrome.panelGrip, width div 2 - 40, gripY, 80, 3)
  // Keep the visual grips small, but make the entire empty gap draggable.
  _treeEdge = [gripX-2,tree.y,tree.y+tree.height-PAD,tree.width > PAD]
  _panelEdge = [output.y-PAD,output.y]
  if settings[1] == 1 then _panelEdge = [output.y+output.height-5,output.y+output.height] end if
  x = PAD
  gap = 4
  cell = dock.clamp((width - 2 * PAD - (len(st.panel.tabs)-1) * gap) div len(st.panel.tabs), 1, 106)
  for each button in st.panel.tabs
    desktop.bounds(button, x, output.y, cell, 27)
    x = x + cell + gap
  end for
  y = output.y + 31
  h = output.height - 31 - 5
  w = width - 2 * PAD
  terminal.arrange(PAD, y, w, h)
  desktop.bounds(st.log, PAD, y, w, h)
  desktop.bounds(st.panel.activity, PAD, y, w, h)
  desktop.bounds(st.panel_title, PAD, y, w, 22)
  desktop.bounds(st.result_list, PAD, y + 22, w, h - 22)
  desktop.bounds(st.assistant_output, PAD, y + 22, w, h - 54)
  desktop.bounds(st.assistant_input, PAD, y + h - 28, w - 184, 28)
  desktop.bounds(st.assistant_new, width - PAD - 176, y + h - 28, 94, 28)
  desktop.bounds(st.assistant_send, width - PAD - 76, y + h - 28, 76, 28)
  desktop.bounds(st.status, 0, height - 23, width, 23)
#if TARGET_OS == "windows"
  // Moving a grip can copy pixels from a sibling that crossed its old bounds.
  // Repaint just the two handles once all docked controls are in place.
  for each grip in [chrome.treeGrip, chrome.panelGrip]
    win.invalidate(grip, void, true)
    win.UpdateWindow(grip)
  end for
#endif
  return st
end function

/// Test the project tree rectangle after docking.
/// @param st Current IDE state.
/// @param x Horizontal client coordinate.
/// @param y Vertical client coordinate.
function inTree(st, x, y)
  c = st.chrome
  return x >= c.treeX and x < c.treeX + c.treeWidth and y >= c.top and y < st.last_h - c.bottom
end function

_mapText = void
_mapRows = []
_mapHeight = -1
_mapFirst = -1
_mapTheme = ""
_mapStep = 1

/// Sample source lines at a fixed stride and mark the first visible line.
/// @param st Current IDE state.
/// @param first First visible source line, starting at zero.
function updateMap(st, first)
  global _mapText
  global _mapRows
  global _mapHeight
  global _mapFirst
  global _mapTheme
  global _mapStep
  if not st.chrome.mapVisible then return end if
  handle = st.chrome.overview
  height = desktop.control(handle).baseHeight
  text = ""
  if st.active_tab >= 0 then text = st.open_texts[st.active_tab] end if
  if _mapText == text and _mapHeight == height and _mapTheme == st.theme_mode and _mapFirst div _mapStep == first div _mapStep then return end if
  if _mapText != text then _mapRows = s.split(text, "\n") end if
  _mapText = text
  _mapHeight = height
  _mapFirst = first
  _mapTheme = st.theme_mode
  rows = dock.clamp(height div 6, 1, 320)
  lines = _mapRows
  _mapStep = (len(lines) + rows - 1) div rows
  if _mapStep < 1 then _mapStep = 1 end if
  preview = ""
  for i = 0 to rows - 1
    n = i * _mapStep
    if n >= len(lines) then break end if
    if i > 0 then preview = preview + "\r\n" end if
    if first div _mapStep == i then preview = preview + "> " else preview = preview + "  " end if
    preview = preview + s.replaceAll(s.substr(lines[n], 0, 36), "\t", "  ")
  end for
  win.set_window_text(handle, preview)
  win.edit_set_background(handle, theme.gutter_bg(st))
  win.rich_set_all_color(handle, theme.muted_fg(st))
  start = win.edit_line_index(handle, first div _mapStep)
  if start >= 0 then
    finish = win.edit_line_index(handle, first div _mapStep + 1)
    if finish < 0 then finish = len(preview) end if
    win.rich_set_color(handle, start, finish, theme.syntax_color(st, "keyword"))
  end if
end function

/// Map the clicked minimap row to a one-based document line.
/// @param st Current IDE state.
/// @param y Vertical client coordinate.
function mapLine(st, y)
  global _mapStep
  return 1 + _mapStep * win.edit_line_from_pos(st.chrome.overview, 2, y)
end function

_drag = 0
_origin = 0
_treeEdge = [0,0,0,false]
_panelEdge = [0,0]
_redocked = false

/// Indicate a changed editor rectangle even when the window size stayed constant.
function redocked()
  global _redocked
  return _redocked
end function

/// @internal
function _divider(x,y,width)
  global _treeEdge
  global _panelEdge
  if x < 0 or x >= width then return 0 end if
  if _treeEdge[3] and x >= _treeEdge[0] and x < _treeEdge[0]+PAD and y >= _treeEdge[1] and y < _treeEdge[2] then return 1 end if
  if y >= _panelEdge[0] and y < _panelEdge[1] then return 2 end if
  return 0
end function

/// @internal
function dividerPointer(st,msg)
  global _drag
  global _origin
  if _drag != 0 then return true end if
  source = win.msg_hwnd(msg)
  x = win.msg_lparam_x(msg)
  y = win.msg_lparam_y(msg)
  if source == st.chrome.treeGrip or source == st.chrome.panelGrip then
    c = desktop.control(source)
    x = x+c.baseX
    y = y+c.baseY
  else if source != st.hwnd then
    return false
  end if
  mode = _divider(x,y,st.last_w)
  if mode != 0 and win.msg_message(msg) == win.WM_LBUTTONDOWN then
    _drag = mode
    _origin = x
    if mode == 2 then _origin = y end if
    win.divider_capture(st.hwnd,mode)
  else
    win.divider_cursor(st.hwnd,mode)
  end if
  return mode != 0
end function

/// Finish a drag only after the pointer has moved in the selected direction.
/// @param st Current IDE state.
function _dragged(st)
  global _drag
  global _origin
  global _redocked
  if _drag == 0 or win.pressed(st.hwnd) then return false end if
  mode = _drag
  _drag = 0
  win.divider_capture(st.hwnd,0)
  point = win.mouse_client(st.hwnd)
  x = point[0]
  y = point[1]
  axis = x
  if mode == 2 then axis = y end if
  if axis > _origin-4 and axis < _origin+4 then
    win.divider_cursor(st.hwnd,_divider(x,y,st.last_w))
    return false
  end if
  prefs.drop(st, mode == 1, x, y)
  _redocked = true
  return true
end function
