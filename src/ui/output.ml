// SPDX-License-Identifier: Apache-2.0
//! Format compiler, console, diagnostic and terminal transcripts.
package ui.output

import std.string as s
import "ui/theme.ml" as theme
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

/// @internal
function severity(row)
  row = s.toLowerAscii(s.trim(row))
  if row == "" then return 0 end if
  if s.startsWith(row,"error ") or s.startsWith(row,"fatal ") or s.startsWith(row,"fail ") or row == "error" then return 2 end if
  for each marker in ["error:", "[error]", "[fail]", "[failed]", " failed:", " failed.", "fatal:", "exception:", "fehler:", "failed to "]
    if s.contains(row,marker) then return 2 end if
  end for
  if s.startsWith(row,"program finished: exit ") and row != "program finished: exit 0" then return 2 end if
  if s.startsWith(row,"warning ") then return 1 end if
  for each marker in ["warning:", "warn:", "[warning]", "[warn]", "warnung:"]
    if s.contains(row,marker) then return 1 end if
  end for
  return 0
end function

/// @internal
function _paint(st, control, first, finish)
  normal = theme.editor_fg(st)
  red = win.rgb(181,24,37)
  amber = win.rgb(144,82,0)
  if theme.is_dark(st) then
    red = win.rgb(255,118,123)
    amber = win.rgb(255,197,92)
  end if
  if first == 0 then
    win.rich_set_all_color(control,normal)
  else
    win.rich_set_color(control,win.edit_line_index(control,first),finish,normal)
  end if
  count = win.edit_line_count(control)
  while first < count
    row = win.edit_row(control,first)
    if typeof(row) == "string" then
      level = severity(row)
      if level != 0 then
        color = red
        if level == 1 then color = amber end if
        stop = finish
        if first+1 < count then stop = win.edit_line_index(control,first+1) end if
        win.rich_set_color(control,win.edit_line_index(control,first),stop,color)
      end if
    end if
    first = first+1
  end while
end function

/// @internal
function render(st, control, text, previous = "", preserve = false)
  sel = win.edit_getsel(control)
  keep = preserve and sel[0] != sel[1]
  scroll = win.edit_get_scroll_pos(control)
  first = 0
  if previous != "" and s.startsWith(text,previous) then
    // Include the last, possibly incomplete line of the previous chunk.
    first = win.edit_line_count(control)-1
    if first < 0 then first = 0 end if
    if len(text) > len(previous) then win.append_output(control,s.substr(text,len(previous),len(text)-len(previous))) end if
  else
    win.set_window_text(control,text)
  end if
  win.edit_set_background(control,theme.panel_bg(st))
  finish = win.editor_length(control)
  _paint(st,control,first,finish)
  if keep then
    win.edit_setsel(control,sel[0],sel[1])
    win.edit_set_scroll_pos(control,scroll[0],scroll[1])
  else
    win.edit_setsel(control,finish,finish)
#if TARGET_OS == "windows"
    win.SendMessageW(control,0x0115,7,0) // WM_VSCROLL, SB_BOTTOM
#else
    win.output_bottom(control)
#endif
  end if
end function
