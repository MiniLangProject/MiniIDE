// SPDX-License-Identifier: Apache-2.0
//! Independent, persistent command shell. Only explicit submissions start a shell.
package ui.terminal

import std.process as proc
import std.string as s
import "platform/child.ml" as child
import "editor/session.ml" as session
import "ui/desktop.ml" as desktop
import "ui/theme.ml" as theme
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

const PANEL = 1763
const SEND = 1764
const STOP = 1765
_field = void
_output = void
_send = void
_stop = void
_job = void
_transcript = ""
_last = ""
_tick = 0

/// Create the shell controls without starting a process.
/// @param hwnd Native window or control handle.
/// @param ui Shared interface font.
/// @param code Fixed-width source font.
function create(hwnd, ui, code)
  global _field
  global _output
  global _send
  global _stop
  _field = desktop.widget(hwnd, "input", 1766, "", code)
  _output = desktop.widget(hwnd, "output", 0, "", code)
  _send = desktop.widget(hwnd, "action", SEND, "Run", ui)
  _stop = desktop.widget(hwnd, "action", STOP, "Stop", ui)
  show(false)
end function

/// Switch the shell controls together and focus the input on activation.
/// @param active Whether the terminal tab is selected.
function show(active)
  global _field
  global _output
  global _send
  global _stop
  for each control in [_field, _output, _send, _stop]
    desktop.visible(control, active)
  end for
  if active then win.focus_control(_field) end if
end function

/// Fit the transcript, command field and buttons into the tool panel.
/// @param x Horizontal client coordinate.
/// @param y Vertical client coordinate.
/// @param w Available width in pixels.
/// @param h Available height in pixels.
function arrange(x, y, w, h)
  global _field
  global _output
  global _send
  global _stop
  desktop.bounds(_output, x, y, w, h - 34)
  desktop.bounds(_field, x, y+h-29, w-160, 29)
  desktop.bounds(_send, x+w-152, y+h-29, 72, 29)
  desktop.bounds(_stop, x+w-76, y+h-29, 76, 29)
end function

/// Identify the command input in the event loop.
/// @param hwnd Native window or control handle.
function field(hwnd)
  global _field
  return hwnd == _field
end function

/// Refresh the transcript and reveal its last line.
/// @param st Current IDE state.
/// @param text Normalized document or transcript text.
function _display(st, text)
  global _output
  global _last
  if _last == text then return end if
  _last = text
  win.set_window_text(_output, s.replaceAll(session.normalized(text), "\n", "\r\n"))
  win.edit_set_background(_output, theme.panel_bg(st))
  win.rich_set_all_color(_output, theme.editor_fg(st))
  win.edit_setsel(_output, len(text), len(text))
  win.edit_scroll_caret(_output)
end function

/// End the managed process group and close both sides of the channel.
function shutdown()
  global _job
  if typeof(_job) == "struct" then child.close(_job) end if
  _job = void
end function

/// Clear the shell on Stop or project change.
/// @param st Current IDE state.
function reset(st)
  global _field
  global _transcript
  shutdown()
  _transcript = ""
  win.set_window_text(_field, "")
  _display(st, "Run a command in " + st.project.root + "\nThe shell retains its directory and variables until stopped.")
end function

/// Drain output even while another tool panel is selected.
/// @param st Current IDE state.
function tick(st)
  global _job
  global _tick
  global _transcript
  if _job is void then return end if
  now = win.ticks_ms()
  if now >= _tick and now - _tick < 60 then return end if
  _tick = now
  code = child.status(_job)
  for i = 0 to 7
    chunk = child.read(_job)
    if chunk == "" then
      if code >= 0 then
        _transcript = _transcript + "\n[Shell exited with code " + code + "]"
        shutdown()
      end if
      break
    end if
    _transcript = _transcript + chunk
  end for
  if len(_transcript) > 131072 then _transcript = s.substr(_transcript,len(_transcript)-131072,131072) end if
  if st.panel.active == 6 or _job is void then _display(st,_transcript) end if
end function

/// Submit a single user-entered line to the persistent native shell.
/// @param st Current IDE state.
function submit(st)
  global _field
  global _job
  global _transcript
  line = win.get_control_text(_field)
  if line == "" then return end if
  if len(bytes(line)) > 8190 or s.contains(line,"\n") or s.contains(line,"\r") then
    win.message_box(st.hwnd, "Enter one command up to 8190 bytes.", "Terminal", 0)
    return
  end if
#if TARGET_OS == "linux"
  exe = "/bin/sh"
  args = []
  newline = "\n"
#else
  exe = proc.environment("COMSPEC")
  if typeof(exe) != "string" or exe == "" then exe = "cmd.exe" end if
  args = ["/d", "/q"]
  newline = "\r\n"
#endif
  if typeof(_job) == "struct" and child.status(_job) != -1 then shutdown() end if
  if _job is void then
    started = try(child.start(st.project.root,exe,args))
    if typeof(started) == "error" then return _display(st,started.message) end if
    _job = started
    _transcript = exe + "    " + st.project.root + "\n"
  end if
  if not child.write(_job,line + newline) then
    shutdown()
    return _display(st,_transcript + "\nShell input unavailable. Session stopped.")
  end if
  _transcript = _transcript + "> " + line + "\n"
  win.set_window_text(_field, "")
  win.focus_control(_field)
end function

/// Refresh the input and transcript when the user changes themes.
/// @param st Current IDE state.
/// @param ink Theme text color.
/// @param panel Theme background color.
function colors(st, ink, panel)
  global _field
  global _output
  desktop.colors(_field, ink, panel)
  win.edit_set_background(_output, theme.panel_bg(st))
  win.rich_set_all_color(_output, theme.editor_fg(st))
end function
