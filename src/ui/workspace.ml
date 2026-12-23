// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0

//! MiniGui workspace composition and responsive docking.
package ui.workspace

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
  actions = []
  for each command in commands
    actions = actions + [desktop.widget(hwnd, "action", command[0], "  " + command[1], font)]
  end for
  return Chrome(menu, actions, 280, 210, git, refactor, debugPopup)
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
  desktop.colors(st.status, "#ffffff", "#225c88")
  buttonColor = "#e0e5ec"
  if dark then buttonColor = "#3b3e45" end if
  for each button in st.chrome.actions
    desktop.colors(button, ink, buttonColor)
  end for
  desktop.colors(st.chrome.actions[3], "#ffffff", "#196848")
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
  sizes = [104, 76, 80, 78, 76, 76, 80, 68, 68, 68]
  x = PAD
  for i = 0 to len(chrome.actions) - 1
    button = chrome.actions[i]
    if i == 2 or i == 7 then x = x + 10 end if
    show = x + sizes[i] <= width - PAD
    desktop.visible(button, show)
    if show then desktop.bounds(button, x, 35, sizes[i], 26) end if
    x = x + sizes[i] + 5
  end for
end function

/// Dock the project, editor, status and output regions for the current client area.
/// @param st Current IDE state.
/// @param markdown Whether the editor displays a rendered Markdown document.
function arrange(st, markdown)
  size = win.client_size(st.hwnd)
  width = size[0]
  height = size[1]
  if width < 1 or height < 1 then return st end if
  if width == st.last_w and height == st.last_h then return st end if
  st.last_w = width
  st.last_h = height
  chrome = st.chrome
  chrome.left = dock.clamp(width div 4, 130, 320)
  if width < 480 then chrome.left = PAD end if
  chrome.bottom = dock.clamp(height div 4, 128, 270)
  regions = dock.arrangeDock(0, 0, width, height, [
    dock.DockChild("commands", "top", 0, TOP, true),
    dock.DockChild("output", "bottom", 0, chrome.bottom, true),
    dock.DockChild("project", "left", chrome.left, 0, true),
    dock.DockChild("documents", "top", 0, TABS, true),
    dock.DockChild("gutter", "left", GUTTER, 0, markdown == false),
    dock.DockChild("editor", "fill", 0, 0, true),
  ])
  desktop.bounds(chrome.menu, PAD, 6, width - PAD * 2, 24)
  _actions(chrome, width)
  tree = dock.region(regions, "project")
  desktop.visible(st.tree, tree.width > PAD)
  desktop.bounds(st.tree, PAD, tree.y, tree.width - 2 * PAD, tree.height - PAD)
  tabs = dock.region(regions, "documents")
  desktop.bounds(st.tabbar, tabs.x, tabs.y, tabs.width - PAD, tabs.height)
  desktop.visible(st.line_numbers, markdown == false)
  if markdown == false then
    margin = dock.region(regions, "gutter")
    desktop.bounds(st.line_numbers, margin.x, margin.y, margin.width, margin.height - PAD)
  end if
  editor = dock.region(regions, "editor")
  desktop.bounds(st.editor, editor.x, editor.y, editor.width - PAD, editor.height - PAD)
  output = dock.region(regions, "output")
  x = PAD
  gap = 4
  cell = dock.clamp((width - 2 * PAD - 5 * gap) div 6, 1, 106)
  for each button in st.panel.tabs
    desktop.bounds(button, x, output.y, cell, 27)
    x = x + cell + gap
  end for
  y = output.y + 31
  h = output.height - 31 - 28
  w = width - 2 * PAD
  desktop.bounds(st.log, PAD, y, w, h)
  desktop.bounds(st.panel.activity, PAD, y, w, h)
  desktop.bounds(st.panel_title, PAD, y, w, 22)
  desktop.bounds(st.result_list, PAD, y + 22, w, h - 22)
  desktop.bounds(st.assistant_output, PAD, y + 22, w, h - 54)
  desktop.bounds(st.assistant_input, PAD, y + h - 28, w - 84, 28)
  desktop.bounds(st.assistant_send, width - PAD - 76, y + h - 28, 76, 28)
  desktop.bounds(st.status, 0, height - 23, width, 23)
  return st
end function
