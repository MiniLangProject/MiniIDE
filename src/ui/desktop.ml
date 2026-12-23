// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0

//! MiniGui window lifetime, controls and event delivery for the IDE.
package ui.desktop

import MiniGuiLib.minigui as gui
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

_app = void
_serial = 20000
_dark = false
_brush = void

#if TARGET_OS == "linux"
/// Set the shared background for workspace and dialog windows.
function theme(dark)
  global _dark
  global _app
  _dark = dark
  win.set_window_dark_mode(_app.startupWindow.handle, dark)
end function
#else
/// @internal
extern function SetClassLongPtrW(hwnd as ptr, index as int, value as ptr) from "user32.dll" returns ptr

// The MiniGui Windows class owns the workspace and every custom dialog.
// A class brush paints the gaps without an overlapping, input-blocking label.
/// Set the shared background for MiniGui workspace and dialog windows.
/// @param dark Whether the dark theme is active.
function theme(dark)
  global _app
  global _dark
  global _brush
  _dark = dark
  color = win.rgb(242, 244, 247)
  if dark then color = win.rgb(43, 45, 48) end if
  brush = win.CreateSolidBrush(color)
  if brush == 0 then return end if
  old = SetClassLongPtrW(_app.startupWindow.handle, -10, brush)
  if old == 0 then
    win.DeleteObject(brush)
    return
  end if
  if old == _brush then win.DeleteObject(old) end if
  _brush = brush
end function

/// @internal
extern function EnableWindow(hwnd as ptr, enabled as bool) from "user32.dll" returns bool
#endif
// Let the IDE process actions after MiniGui returns from its native callback.
// This keeps file I/O, dialogs and command execution outside the window proc.
/// Queue a bound action for the IDE controller after the native callback returns.
/// @param notification Notification code to encode with the command.
/// @param event MiniGui event containing the source control.
function _action(notification, event)
  c = event.sender
  win.post_event(c.parent.handle, win.WM_COMMAND, c.nativeId | (notification << 16), c.handle)
end function

/// Defer closing until the IDE has checked for unsaved documents.
/// @param context Unused callback context.
/// @param event MiniGui event containing the source control.
function _close(context, event)
  event.cancel = true
  win.post_event(event.sender.handle, win.WM_CLOSE, 0, void)
end function

/// Translate a selected menu caption to its command identifier.
/// @param first Command range and corresponding menu captions.
/// @param event MiniGui event containing the source control.
function _menu(first, event)
  items = first[1]
  first = first[0]
  for i = 0 to len(items) - 1
    if items[i] == event.newValue then
      win.post_event(event.sender.parent.handle, win.WM_COMMAND, first + i, void)
      return
    end if
  end for
end function

/// Create the MiniGui application and its initially hidden workspace.
function start()
  global _app
  _app = gui.Application.create()
#if TARGET_OS == "linux"
  _app.nextNativeId = 18000
  win.attach(_app)
#endif
  window = gui.Window.create(_app, "workspace", "MiniIDE", 1280, 840, true)
  if window.handle == 0 then return error(7100, "MiniGui could not create the workspace") end if
#if TARGET_OS == "linux"
  win.watch(window.handle, "window")
#endif
  gui.Events.bindClose(_app, window, _close, void)
  return window.handle
end function

/// Look up a mounted MiniGui window.
/// @param hwnd Window or control handle.
function _window(hwnd)
  global _app
  for each item in _app.windows
    if item.handle == hwnd then return item end if
  end for
  return void
end function

/// Apply dialog colors and show a fully populated MiniGui window.
/// @param hwnd Native window or control handle.
function show(hwnd)
  global _app
  global _dark
  if hwnd != _app.startupWindow.handle then
#if TARGET_OS == "linux"
    win.modal(hwnd, _app.startupWindow.handle)
#else
    EnableWindow(_app.startupWindow.handle, false)
#endif
    win.set_window_dark_mode(hwnd, _dark)
    if _dark then
      for each child in _app.controls
        if child.parent.handle == hwnd then
          win.set_control_dark_theme(child.handle, true)
          if child.kind == "Label" then
            colors(child.handle, "#d9dce2", "#2b2d30")
          else if child.kind == "RichTextBox" then
            win.edit_set_background(child.handle, win.rgb(30, 31, 34))
            win.rich_set_all_color(child.handle, win.rgb(217, 220, 226))
          else if child.kind != "Button" and child.kind != "Image" then
            colors(child.handle, "#d9dce2", "#1e1f22")
          end if
        end if
      end for
    end if
  end if
  gui.Window.show(_window(hwnd))
end function

/// Create a secondary window with the requested client area.
/// @param title Dialog caption.
/// @param width Available width in pixels.
/// @param height Available height in pixels.
function dialog(title, width, height)
  global _app
#if TARGET_OS == "linux"
  _app.nextNativeId = 18001
  outerWidth = width + 16
  outerHeight = height + 39
#else
  rect = win.rect_bytes(0, 0, width, height)
  win.AdjustWindowRect(rect, win.WS_OVERLAPPEDWINDOW, false)
  outerWidth = win._read_s32(rect, 8) - win._read_s32(rect, 0)
  outerHeight = win._read_s32(rect, 12) - win._read_s32(rect, 4)
#endif
  window = gui.Window.create(_app, title, title, outerWidth, outerHeight, true, false, 180, 160)
  if window.handle == 0 then return void end if
#if TARGET_OS == "linux"
  win.watch(window.handle, "window")
#endif
  gui.Events.bindClose(_app, window, _close, void)
  return window.handle
end function

/// Release the modal controls and their bindings, then restore workspace input.
/// @param hwnd Native window or control handle.
function finishDialog(hwnd)
  global _app
  window = _window(hwnd)
  if window is void then return end if
  // destroyTree also drops event bindings and per-control style resources.
  children = _app.controls
  for each child in children
    if child.parent == window then gui.Control.destroyTree(_app, child) end if
  end for
#if TARGET_OS == "windows"
  EnableWindow(_app.startupWindow.handle, true)
#endif
  gui.Window.close(window)
  kept = []
  for each item in _app.windows
    if item != window then kept = kept + [item] end if
  end for
  _app.windows = kept
#if TARGET_OS == "linux"
  _app.eventControls.remove(window.nativeId)
  _app.eventBindings.remove(window.nativeId)
#else
  bindings = []
  for each binding in _app.closeBindings
    if binding.control != window then bindings = bindings + [binding] end if
  end for
  _app.closeBindings = bindings
  win.SetForegroundWindow(_app.startupWindow.handle)
#endif
end function

/// Release application windows, callbacks and shared MiniGui resources.
function dispose()
  global _app
  if _app is void == false then gui.Application.dispose(_app) end if
  _app = void
end function

/// Find a mounted MiniGui control by its backend handle.
/// @param hwnd Native window or control handle.
function control(hwnd)
  global _app
#if TARGET_OS == "linux"
  for each c in _app.controls
    if c.handle == hwnd then return c end if
  end for
  return void
#else
  return gui.Events.controlByHandle(_app, hwnd)
#endif
end function

/// Unmount a cached document control and detach its event bindings.
/// @param hwnd Native window or control handle.
function release(hwnd)
  global _app
  gui.Control.destroyTree(_app, control(hwnd))
end function

/// Change the visibility of one mounted control.
/// @param hwnd Native window or control handle.
/// @param value New property value.
function visible(hwnd, value)
  gui.Control.setVisible(control(hwnd), value)
end function

/// Place a control in client coordinates, clamping dimensions to one pixel.
/// @param hwnd Native window or control handle.
/// @param x Left position in client pixels.
/// @param y Top position in client pixels.
/// @param w Control width in pixels.
/// @param h Control height in pixels.
function bounds(hwnd, x, y, w, h)
  if w < 1 then w = 1 end if
  if h < 1 then h = 1 end if
  gui.Control.setBounds(control(hwnd), x, y, w, h)
end function

/// Set MiniGui foreground and background colors.
/// @param hwnd Native window or control handle.
/// @param fg Foreground in hexadecimal RGB.
/// @param bg Background in hexadecimal RGB.
function colors(hwnd, fg, bg)
  c = control(hwnd)
  gui.Control.setBackground(c, bg)
  gui.Control.setForeground(c, fg)
end function

/// Show application information in a MiniGui message dialog.
function about()
  global _app
  gui.Dialog.showInfo(_app, "About MiniIDE", "MiniIDE\nWritten in MiniLang with MiniGui.")
end function

/// Update the workspace caption for the active project and document.
/// @param value New property value.
function title(value)
  global _app
  gui.Window.setTitle(_app.startupWindow, value)
end function

/// Bind the shared menu bar to the workspace command range.
/// @param hwnd Native window or control handle.
/// @param font Shared font handle or void.
/// @param names Ordered menu captions.
/// @param first First command identifier in menu order.
function menuBar(hwnd, font, names, first)
  global _app
  parent = _app.startupWindow
  _app.nextNativeId = first
  c = gui.MenuBar.create(_app, parent, "menu", "", 0, 0, 400, 24, names)
  win.set_control_font(c.handle, font)
  gui.Events.bindClick(_app, c, _menu, [first, names])
  return c.handle
end function

/// @internal
function menuAnchor(hwnd, index)
  bar = control(hwnd)
  left = bar.baseX
#if TARGET_OS == "linux"
  left = left + win.menu_offset(hwnd,index)
#else
  // Use the same font and inter-item padding as MiniGui's menu hit testing.
  dc = win.GetDC(hwnd)
  if dc != 0 then
    font = win.SendMessageW(hwnd,0x0031,0,0)
    previous = win.SelectObject(dc,font)
    extent = bytes(8,0)
    gap = gui._actionBarTextWidth(dc,gui._actionBarSeparator(bar.kind),extent)
    i = 0
    while i < index and i < len(bar.lastText)
      left = left + gui._actionBarTextWidth(dc,bar.lastText[i],extent) + gap
      i = i+1
    end while
    win.SelectObject(dc,previous)
    win.ReleaseDC(hwnd,dc)
  end if
#endif
  return [left,bar.baseY+bar.baseHeight]
end function

// Explicit command IDs keep menu, keyboard and control actions identical.
// Unnamed controls use a separate range to avoid colliding with those IDs.
/// Create a MiniGui widget and return its handle for native editor operations.
/// @param hwnd Native window or control handle.
/// @param kind IDE control role.
/// @param id Command identifier or zero for an anonymous control.
/// @param text Initial control text.
/// @param font Shared font handle or void.
/// @param x Left position in client pixels.
/// @param y Top position in client pixels.
/// @param w Control width in pixels.
/// @param h Control height in pixels.
function widget(hwnd, kind, id, text, font, x = 0, y = 0, w = 10, h = 10)
  global _app
  global _serial
  parent = _window(hwnd)
  if id == 0 then
    id = _serial
    _serial = _serial + 1
  end if
  _app.nextNativeId = id
  c = void
  name = kind + id
  if kind == "button" then
    c = gui.Button.create(_app, parent, name, text, x, y, w, h)
    gui.Events.bindClick(_app, c, _action, 0)
  else if kind == "action" then
#if TARGET_OS == "linux"
    c = gui.Button.create(_app, parent, name, text, x, y, w, h)
#else
    c = gui.LinkLabel.create(_app, parent, name, text, x, y, w, h, "")
#endif
    gui.Events.bindClick(_app, c, _action, 0)
  else if kind == "label" then
    c = gui.Label.create(_app, parent, name, text, x, y, w, h)
  else if kind == "input" or kind == "search" then
    c = gui.TextBox.create(_app, parent, name, text, x, y, w, h)
    if kind == "search" then gui.Events.bindTextChanged(_app, c, _action, win.EN_CHANGE) end if
  else if kind == "password" then
    c = gui.PasswordBox.create(_app, parent, name, text, x, y, w, h)
  else if kind == "choice" then
#if TARGET_OS == "linux"
    h = 30
#endif
    c = gui.ComboBox.create(_app, parent, name, text, x, y, w, h, [], -1)
  else if kind == "list" or kind == "gallery" then
    c = gui.ListBox.create(_app, parent, name, text, x, y, w, h, [], -1)
    if kind == "gallery" then gui.Events.bindSelectionChanged(_app, c, _action, win.LBN_SELCHANGE) end if
  else if kind == "tree" then
    c = gui.TreeView.create(_app, parent, name, text, x, y, w, h, [])
    gui.Events.bindSelectionChanged(_app, c, _action, 0)
  else if kind == "tabs" then
    c = gui.TabControl.create(_app, parent, name, text, x, y, w, h, [], -1)
    gui.Events.bindSelectionChanged(_app, c, _action, win.TCN_SELCHANGE & 65535)
  else if kind == "image" then
    c = gui.Image.create(_app, parent, name, "", x, y, w, h, "", "Uniform")
  else if kind == "editor" or kind == "output" or kind == "split" or kind == "gutter" then
    // Use the same rich document model for code, Markdown and diagnostic
    // ranges. The IDE supplies its own folding and breakpoint margin.
    c = gui.RichTextBox.create(_app, parent, name, text, x, y, w, h)
    gui.Control.setReadOnly(c, kind != "editor")
#if TARGET_OS == "windows"
    // RichEdit repaints after syntax highlighting. Exclude the area covered
    // by higher siblings such as the completion list, including in split view.
    if kind == "editor" or kind == "split" or kind == "gutter" then
      style = gui.GetWindowLongPtrW(c.handle, gui.GWL_STYLE)
      gui.SetWindowLongPtrW(c.handle, gui.GWL_STYLE, style | win.WS_CLIPSIBLINGS)
    end if
    win.edit_allow_large_text(c.handle)
    // MiniIDE reads the modified flag and synchronizes after idle. There
    // is no TextChanged binding here. EN_CHANGE would otherwise copy the
    // entire buffer through MiniGui for every character and color span.
    win.SendMessageW(c.handle,0x0445,0,0)
    if kind == "gutter" then
      win.SendMessageW(c.handle, 0x0460, 0, 0) // EM_SHOWSCROLLBAR, horizontal
      win.SendMessageW(c.handle, 0x0460, 1, 0)
    end if
#endif
  else
    return error(7101, "Unknown MiniGui control " + kind)
  end if
  if c.handle == 0 then return error(7102, "MiniGui could not create " + name) end if
#if TARGET_OS == "linux"
  win.watch(c.handle, kind)
#endif
  if font is void == false then win.set_control_font(c.handle, font) end if
  return c.handle
end function

/// Return the current MiniGui application for additional workspace controls.
function application()
  global _app
  return _app
end function
