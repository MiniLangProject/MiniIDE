// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Presentation of background compiler results for the active MiniGui document.
package ui.intelli

import std.string as s
import "lang/intellisense.ml" as hints
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

_auto = void
_edited = ""
_hover = ""
_hover_ms = 0

/// @internal
function mouse(word)
  global _hover
  global _hover_ms
  _hover = word
  _hover_ms = win.ticks_ms()
end function

/// @internal
function dismiss()
  global _auto
  _auto = void
end function

/// @internal
function showing()
  global _auto
  return typeof(_auto) == "struct"
end function

/// @internal
function accept(st)
  global _auto
  if not showing() or st.active_tab < 0 or win.edit_is_modified(st.editor) then return false end if
  sel = win.edit_getsel(st.editor)
  if sel[0] != sel[1] then return false end if
  pos = sel[0]
  line = win.edit_line_from_char(st.editor, pos)
  col = pos - win.edit_line_index(st.editor, line)
  return st.current_file == _auto.file and line + 1 == _auto.line and col + 1 == _auto.col and st.open_texts[st.active_tab] == _auto.text
end function

/// @internal
function mark(st, text, first, last, rows)
  analysis = hints.result(st.current_file, text)
  if typeof(analysis) != "struct" or len(analysis.errors) == 0 then return end if
  for each problem in analysis.errors
    line = problem[0] - 1
    if line < first or line > last or line >= len(rows) then continue end if
    pos = win.edit_line_index(st.editor, line)
    n = len(rows[line])
    if pos < 0 or n < 1 then continue end if
    col = problem[1] - 1
    if col >= n then col = n - 1 end if
    stop = col + 1
    while stop < n and s.indexOf(" ,;\t()[]{}", rows[line][stop], 0) < 0
      stop = stop + 1
    end while
    win.rich_set_color(st.editor, pos + col, pos + stop, win.rgb(235, 65, 75))
  end for
end function

/// @internal
function update(st, now, modified)
  global _hover
  global _hover_ms
  global _auto
  global _edited
  if modified then
    _edited = st.current_file
    _hover = ""
    return ["", void, showing()]
  end if
  pos = win.edit_getsel(st.editor)[0]
  line = win.edit_line_from_char(st.editor, pos)
  col = pos - win.edit_line_index(st.editor, line)
  hover = ""
  if now - _hover_ms >= 450 and now - _hover_ms < 8500 then hover = _hover end if
  change = hints.tick(st, now, line + 1, col + 1, hover)
  req = change[0]
  if typeof(req) == "struct" and _edited == req.file then req.editing = true end if
  _edited = ""
  hide = showing() and not accept(st)
  if typeof(req) != "struct" or typeof(req.result) != "struct" then return ["", void, hide] end if
  data = req.result
  popup = void
  if change[1] then
    if len(data.errors) > 0 then st.highlight_pending = true end if
    if req.editing and len(data.items) > 0 and len(st.autocomplete_items) == 0 then
      popup = data
      _auto = req
    end if
    req.editing = false
  end if
  status = ""
  if len(data.errors) > 0 then
    err = data.errors[0]
    for each issue in data.errors
      if issue[0] == line + 1 then err = issue end if
    end for
    status = "Compiler " + err[0] + ":" + err[1] + "  " + err[2]
  end if
  if data.call_hint != "" then status = data.call_hint end if
  if data.doc != "" and hover != "" then status = data.doc end if
  fix = hints.fix_at(data, line + 1)
  if typeof(fix) == "array" then status = "Ctrl+.  " + fix[2] + "  |  " + status end if
  if showing() and not hide then
    keys = "Ctrl+Space"
    if s.lastIndexOf(st.autocomplete_prefix, ".") > 0 then keys = "Tab / Enter" end if
    status = keys + ": accept  |  Esc: dismiss  |  " + status
  end if
  return [status, popup, hide]
end function
