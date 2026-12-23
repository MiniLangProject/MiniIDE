// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Editor gestures shared by MiniGui on Windows and GTK.
package editor.actions

import std.string as s
import "editor/typing.ml" as typing
import "ui/theme.ml" as theme
import "ui/desktop.ml" as desktop
import "project/project.ml" as project_model
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
/// @internal
extern function ide_editor_multi(enabled as bool) from "$ORIGIN/libminigui_gtk.so" returns void
#else
import "platform/win32.ml" as win
#endif

/// @internal
const REPLACE = 1701
/// @internal
const PROJECT = 1702
/// @internal
const COMMENT = 1703
/// @internal
const NEXT = 1704
/// @internal
const SPLIT = 1705
/// @internal
const COLUMN_LEFT = 1706
/// @internal
const COLUMN_UP = 1707
/// @internal
const COLUMN_RIGHT = 1708
/// @internal
const COLUMN_DOWN = 1709
/// @internal
const FORMAT = 1710
/// @internal
const PROJECT_FIND = 1711

_ranges = []
_needle = ""
_origin = 0
_current = 0
_column = 0
_width = 0
_pin = void
_caption = void
_pinned_path = ""
_cache = ""
_palette = ""

/// Register the editor actions on the MiniGui Edit menu.
/// @param edit_menu Native Edit popup handle.
function menu(edit_menu)
  win.menu_item(edit_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(edit_menu, win.MF_STRING, REPLACE, "&Replace...\tCtrl+H")
  win.menu_item(edit_menu, win.MF_STRING, PROJECT_FIND, "Find in Project...\tCtrl+Shift+F")
  win.menu_item(edit_menu, win.MF_STRING, PROJECT, "Replace in Project...\tCtrl+Shift+H")
  win.menu_item(edit_menu, win.MF_STRING, COMMENT, "Toggle Comment\tCtrl+/")
  win.menu_item(edit_menu, win.MF_STRING, NEXT, "Select Next Occurrence\tCtrl+D")
  win.menu_item(edit_menu, win.MF_STRING, COLUMN_DOWN, "Extend Column\tAlt+Shift+Down")
  win.menu_item(edit_menu, win.MF_STRING, SPLIT, "Toggle Split Editor\tCtrl+\\")
end function

/// Translate a key event to an editor action, or return zero to continue dispatch.
/// @param msg Current event record.
function shortcut(msg)
  key = win.msg_wparam_u32(msg)
  ctrl = win.key_down(win.VK_CONTROL)
  shift = win.key_down(win.VK_SHIFT)
  alt = win.key_down(win.VK_MENU)
  if alt and shift and key >= 37 and key <= 40 then return COLUMN_LEFT + key - 37 end if
  if ctrl == false then return 0 end if
  if key == 72 then
    if shift then return PROJECT end if
    return REPLACE
  end if
  if key == 70 and shift then return PROJECT_FIND end if
  if key == 70 and alt then return FORMAT end if
  if key == 191 or key == 111 or (shift and key == 55) then return COMMENT end if
  if key == 220 then return SPLIT end if
  if key == 68 then return NEXT end if
  return 0
end function

/// Check whether a linked selection is active.
function multiple()
  global _ranges
  return len(_ranges) > 0
end function

/// End linked editing and schedule restoration of syntax colors.
/// @param st Current IDE state.
function cancel(st)
  global _ranges
  global _needle
  if multiple() then
    _ranges = []
    _needle = ""
    st.highlight_pending = true
#if TARGET_OS == "linux"
    ide_editor_multi(false)
#endif
  end if
  return st
end function

/// Describe the linked selection for the workspace status bar.
function status()
  global _ranges
  if multiple() then return " | " + len(_ranges) + " cursors  ·  Esc to finish" end if
  return ""
end function

/// Mark extra carets without modifying the source or its undo state.
/// @param st Current IDE state.
function decorate(st)
  global _ranges
  if multiple() == false then return end if
  changed = win.edit_is_modified(st.editor)
  sel = win.edit_getsel(st.editor)
  scroll = win.edit_get_scroll_pos(st.editor)
  for each span in _ranges
    left = span[0]
    right = span[1]
    if left == right then
      if left > 0 then left = left - 1 else right = right + 1 end if
    end if
    win.rich_set_color(st.editor, left, right, win.rgb(225, 108, 35))
  end for
  win.edit_setsel(st.editor, sel[0], sel[1])
  win.edit_set_scroll_pos(st.editor, scroll[0], scroll[1])
  win.edit_set_modified(st.editor, changed)
end function

/// Move the native selection to the last linked range.
/// @param st Current IDE state.
/// @param spans Linked selection ranges.
function _activate(st, spans)
  global _ranges
  _ranges = spans
#if TARGET_OS == "linux"
  ide_editor_multi(true)
#endif
  span = spans[len(spans) - 1]
  win.focus_control(st.editor)
  win.edit_setsel(st.editor, span[0], span[1])
  win.edit_scroll_caret(st.editor)
  st.highlight_pending = true
  return true
end function

/// Select successive occurrences, or rectangular columns with Alt+Shift+arrows.
/// @param st Current IDE state.
/// @param text Source text with normalized line endings.
/// @param id Editor command code.
/// @param word Identifier at the caret.
function extend(st, text, id, word)
  global _ranges
  global _needle
  global _origin
  global _current
  global _column
  global _width
  if len(_ranges) >= 256 then return false end if
  sel = win.edit_getsel(st.editor)
  a = sel[0]
  b = sel[1]
  if id == NEXT then
    if multiple() == false or _needle == "" then
      if a == b then
        if word == "" then return false end if
        start = a - len(word)
        if start < 0 then start = 0 end if
        a = s.indexOf(text, word, start)
        if a < 0 then return false end if
        b = a + len(word)
      end if
      _needle = s.substr(text, a, b - a)
      _ranges = [[a, b]]
    end if
    index = s.indexOf(text, _needle, b)
    if index < 0 then return _activate(st, _ranges) end if
    return _activate(st, _ranges + [[index, index + len(_needle)]])
  end if
  if multiple() == false or _needle != "" then
    _needle = ""
    _origin = typing.line_start(text, a)
    _current = _origin
    _column = a - _origin
    _width = b - a
    if b > typing.line_end(text, a) then _width = 0 end if
  end if
  if id == COLUMN_DOWN then
    next = typing.line_end(text, _current) + 1
    if next <= len(text) then _current = next end if
  else if id == COLUMN_UP and _current > 0 then
    _current = typing.line_start(text, _current - 1)
  else if id == COLUMN_LEFT and _width > 0 then
    _width = _width - 1
  else if id == COLUMN_LEFT and _column > 0 then
    _column = _column - 1
  else if id == COLUMN_RIGHT then
    _width = _width + 1
  end if
  return _activate(st, typing.rectangle(text, _origin, _current, _column, _width))
end function

/// Check whether the editor owns this character event.
/// @param msg Current event record.
function accepts(msg)
  key = win.msg_wparam_u32(msg)
#if TARGET_OS == "linux"
  return win.msg_message(msg) == 0x7f01
#else
  if win.msg_message(msg) != win.WM_CHAR then return false end if
  if multiple() and key >= 32 and key < 127 then return true end if
  return key == 8 or key == 13 or key == 34 or key == 39 or key == 40 or key == 41 or key == 91 or key == 93 or key == 123 or key == 125
#endif
end function

/// @internal
function indent(editor, modern, reverse)
  sel = win.edit_getsel(editor)
  first = win.edit_line_from_char(editor,sel[0])
  last = win.edit_line_from_char(editor,sel[1])
  step = "  "
  if modern then step = "    " end if
  row = win.edit_row(editor,first)
  if typeof(row) == "string" and s.startsWith(row,"\t") then step = "\t" end if
  if sel[0] == sel[1] and not reverse then
    apply(editor,typing.Edit(sel[0],sel[1],step,sel[0]+len(step),sel[0]+len(step)))
    return
  end if
  if last > first and win.edit_line_index(editor,last) == sel[1] then last = last-1 end if
  // Work backwards so earlier offsets stay valid, including UTF-16 offsets.
  i = last
  while i >= first
    pos = win.edit_line_index(editor,i)
    remove = 0
    value = step
    if reverse then
      value = ""
      row = win.edit_row(editor,i)
      if typeof(row) == "string" then
        if s.startsWith(row,"\t") then
          remove = 1
        else
          limit = 2
          if modern then limit = 4 end if
          while remove < len(row) and remove < limit and row[remove] == " "
            remove = remove + 1
          end while
        end if
      end if
    end if
    if remove > 0 or value != "" then
      win.edit_setsel(editor,pos,pos+remove)
      win.edit_replace_sel(editor,value)
      win.edit_set_modified(editor,true)
      for j = 0 to 1
        if sel[j] >= pos then
          sel[j] = sel[j]+len(value)-remove
          if sel[j] < pos then sel[j] = pos end if
        end if
      end for
    end if
    i = i-1
  end while
  win.edit_setsel(editor,sel[0],sel[1])
  win.edit_scroll_caret(editor)
end function

/// @internal
function enterLine(editor, path)
  sel = win.edit_getsel(editor)
  line = win.edit_line_from_char(editor,sel[0])
  pos = win.edit_line_index(editor,line)
  row = win.edit_row(editor,line)
  if typeof(row) != "string" then row = "" end if
  // Native columns count UTF-16 units on Windows and code points on GTK.
  col = sel[0]-pos
  n = 0
  raw = bytes(row)
  while n < len(raw) and col > 0
#if TARGET_OS == "windows"
    if raw[n] >= 240 then col = col-1 end if
#endif
    n = n+1
    while n < len(raw) and raw[n] >= 128 and raw[n] < 192
      n = n+1
    end while
    col = col-1
  end while
  prefix = s.substr(row,0,n)
  if not typing.source(path) or sel[0] != sel[1] then
    value = "\n"+typing._prefix(prefix)
    apply(editor,typing.Edit(sel[0],sel[1],value,sel[0]+len(value),sel[0]+len(value)))
    return
  end if
  if line+1 < win.edit_line_count(editor) then
    following = win.edit_row(editor,line+1)
    if typeof(following) == "string" then row = row+"\n"+following end if
  end if
  edit = typing.newline(row,n,n,project_model.is_modern(path))
  caret = sel[0]+edit.caret-n
  apply(editor,typing.Edit(sel[0],sel[1],edit.value,caret,caret))
end function

/// Return true when this event was consumed by the editor.
/// @param st Current IDE state.
/// @param text Source text with normalized line endings.
/// @param key Typed character code.
function type_key(st, text, key)
  global _ranges
  global _needle
  offset = 0
  if key == 13 and not multiple() then enterLine(st.editor,st.current_file); return true end if
  if text is void then
    sel = win.edit_getsel(st.editor)
    if not multiple() and sel[0] == sel[1] then
      line = win.edit_line_from_char(st.editor,sel[0])
      offset = win.edit_line_index(st.editor,line)
      text = win.edit_row(st.editor,line)
    end if
    if text is void then
      offset = 0
      text = s.replaceAll(s.replaceAll(win.edit_get_text(st.editor),"\r\n","\n"),"\r","\n")
    end if
  end if
  input = ""
  if key == 13 then input = "\n" else if key != 8 then input = decode(bytes(1, key)) end if
  if multiple() then
    result = typing.parallel_edit(text, _ranges, input, key == 8)
    if typeof(result) != "array" then cancel(st); return false end if
    scroll = win.edit_get_scroll_pos(st.editor)
    win.set_window_text(st.editor, s.replaceAll(result[0], "\n", "\r\n"))
    win.edit_set_modified(st.editor, true)
    win.edit_set_scroll_pos(st.editor, scroll[0], scroll[1])
    _needle = ""
    return _activate(st, result[1])
  end if
  sel = win.edit_getsel(st.editor)
  a = sel[0]-offset
  b = sel[1]-offset
  edit = void
  if typing.source(st.current_file) then
    edit = typing.smart(text, a, b, key, s.endsWith(s.toLowerAscii(st.current_file), ".ml2"))
  end if
  if typeof(edit) != "struct" then
#if TARGET_OS == "linux"
    // The GTK pre-key hook owns this character even for plain text editors.
    if key == 8 and a == b and a+offset > 0 then a = a - 1 end if
    edit = typing.Edit(a, b, input, a + len(input), a + len(input))
#else
    return false
#endif
  end if
  apply(st.editor,typing.Edit(edit.start+offset,edit.stop+offset,edit.value,edit.anchor+offset,edit.caret+offset))
  return true
end function

/// Apply one replacement and restore the requested selection.
/// @param editor MiniGui editor handle.
/// @param edit Replacement and post-edit selection.
function apply(editor, edit)
  if edit.start != edit.stop or edit.value != "" then
    win.edit_setsel(editor, edit.start, edit.stop)
    win.edit_replace_sel(editor, edit.value)
    win.edit_set_modified(editor, true)
  end if
  win.edit_setsel(editor, edit.anchor, edit.caret)
  win.edit_scroll_caret(editor)
end function

/// Pin a buffer. Only one pane can write a given document at a time.
/// @param st Current IDE state.
function split(st)
  global _pin
  global _caption
  global _pinned_path
  global _cache
  global _palette
  if _pin is void then
    _pin = desktop.widget(st.hwnd, "split", 0, "", st.font_code)
    _caption = desktop.widget(st.hwnd, "label", 0, "", st.font_ui)
    _pinned_path = st.current_file
    _cache = ""
    _palette = ""

  else
    desktop.release(_pin)
    desktop.release(_caption)
    _pin = void
    _caption = void
  end if
  st.last_w = -1
  return st
end function

/// @internal
function relocatePin(paths, replacements)
  global _pinned_path
  if len(paths) == 0 then return end if
  for i = 0 to len(paths)-1
    if paths[i] == _pinned_path then _pinned_path = replacements[i]; return end if
  end for
end function

/// Update the reference split after workspace layout or a buffer change.
/// @param st Current IDE state.
/// @param changed Whether the workspace just arranged its controls.
function arrange(st, changed)
  global _pin
  global _caption
  global _pinned_path
  global _cache
  global _palette
  if _pin is void then return st end if
  if len(st.open_files) == 0 then return split(st) end if
  idx = -1
  for i = 0 to len(st.open_files) - 1
    if st.open_files[i] == _pinned_path then idx = i end if
  end for
  if idx < 0 then return split(st) end if
  if changed then
    locked = idx == st.active_tab or not typing.source(_pinned_path) or s.startsWith(_pinned_path, "miniide://")
    win.edit_set_readonly(_pin, locked)
    label = "   Editor   |   "
    if locked then label = "   Reference   |   " end if
    win.set_window_text(_caption, label + project_model.basename(_pinned_path))
    c = desktop.control(st.editor)
    x = c.baseX
    y = c.baseY
    width = c.baseWidth
    height = c.baseHeight
    visible = width >= 480 and height >= 120
    desktop.visible(_pin, visible)
    desktop.visible(_caption, visible)
    if visible then
      half = width div 2
      desktop.bounds(st.editor, x, y, half - 4, height)
      desktop.bounds(_caption, x + half + 4, y, width - half - 4, 24)
      desktop.bounds(_pin, x + half + 4, y + 24, width - half - 4, height - 24)
    end if
  end if
  if _cache != st.open_texts[idx] or _palette != st.theme_mode then
    _cache = st.open_texts[idx]
    _palette = st.theme_mode
    scroll = win.edit_get_scroll_pos(_pin)
    win.set_window_text(_pin, s.replaceAll(_cache, "\n", "\r\n"))
    win.edit_set_background(_pin, theme.editor_bg(st))
    win.rich_set_all_color(_pin, theme.editor_fg(st))
    win.edit_set_scroll_pos(_pin, scroll[0], scroll[1])
    win.edit_set_modified(_pin, false)
    desktop.colors(_caption, "#ffffff", "#225c88")
  end if
  return st
end function

/// Return the editable secondary tab, optionally requiring keyboard focus.
/// @param st Current IDE state.
/// @param focused Require keyboard focus in the pinned pane.
function pinned(st, focused)
  global _pin
  global _pinned_path
  if _pin is void or len(st.open_files) == 0 or (focused and not win.has_focus(_pin)) then return -1 end if
  if not typing.source(_pinned_path) or s.startsWith(_pinned_path, "miniide://") then return -1 end if
  for i = 0 to len(st.open_files)-1
    if i != st.active_tab and st.open_files[i] == _pinned_path then return i end if
  end for
  return -1
end function

/// Consume an edited secondary buffer and return its tab and normalized text.
/// @param st Current IDE state.
function pinChange(st)
  global _pin
  global _cache
  if _pin is void or not win.edit_is_modified(_pin) then return void end if
  idx = pinned(st, false)
  if idx < 0 then return void end if
  text = s.replaceAll(s.replaceAll(win.edit_get_text(_pin), "\r\n", "\n"), "\r", "\n")
  win.edit_set_modified(_pin, false)
  _cache = text
  if st.open_texts[idx] != text then return [idx, text] end if
  return void
end function
