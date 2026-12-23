// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Find and replace dialog for one open document or project sources.
package ui.editor_search
import "ui/desktop.ml" as desktop
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

/// Create a labeled-option selector with an initial choice.
/// @param dlg MiniGui dialog window.
/// @param font Shared UI font.
/// @param x Left edge in pixels.
/// @param y Top edge in pixels.
/// @param w Widget width in pixels.
/// @param items Option captions.
/// @param selected Initial zero-based selection index.
function _choice(dlg, font, x, y, w, items, selected)
  h = desktop.widget(dlg, "choice", 0, "", font, x, y, w, 146)
  for each name in items
    win.combo_add(h, name)
  end for
  win.combo_setsel(h, selected)
  return h
end function

/// Collect the query, replacement, search scope, flags and requested operation.
/// @param st Current IDE state.
/// @param initial Initial search text.
/// @param project Open project or initial project-scope flag.
/// @param search_only Default to finding matches on Enter.
function show(st, initial, project, search_only)
  dlg = desktop.dialog("Find and Replace", 620, 250)
  if dlg is void then return void end if
  font = st.font_ui
  desktop.widget(dlg, "label", 0, "Find", font, 16, 20, 90, 23)
  query = desktop.widget(dlg, "input", 1530, initial, font, 115, 16, 485, 29)
  desktop.widget(dlg, "label", 0, "Replace", font, 16, 60, 90, 23)
  value = desktop.widget(dlg, "input", 1531, "", font, 115, 56, 485, 29)
  scope = _choice(dlg, font, 16, 100, 210, ["Current file", "Project (.ml, .ml2)"], project)
  kind = _choice(dlg, font, 236, 100, 177, ["Literal text", "Regular expression"], 0)
  casing = _choice(dlg, font, 423, 100, 177, ["Match case", "Ignore case"], 0)
  desktop.widget(dlg, "label", 0, "Changes stay in open tabs for review. Regex groups use \\1, \\2, ...", font, 16, 148, 584, 25)
  desktop.widget(dlg, "button", 1532, "Find All", font, 16, 191, 126, 34)
  desktop.widget(dlg, "button", 1533, "Replace Next", font, 153, 191, 141, 34)
  desktop.widget(dlg, "button", 1534, "Replace All", font, 305, 191, 141, 34)
  desktop.widget(dlg, "button", 1535, "Cancel", font, 473, 191, 127, 34)
  desktop.show(dlg)
  win.focus_control(query)
  win.edit_select_all(query)
  selected = 0
  while selected == 0 and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      if code == win.WM_QUIT or (code == win.WM_CLOSE and hwnd == dlg) then
        selected = 1535
      else if code == win.WM_KEYDOWN and win.msg_wparam_u32(msg) == win.VK_ESCAPE then
        selected = 1535
      else if code == win.WM_KEYDOWN and win.msg_wparam_u32(msg) == win.VK_RETURN then
        selected = 1532
        if search_only == false and hwnd == value and win.combo_getsel(scope) == 0 then selected = 1533 end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        id = win.msg_command_id(msg)
        if id >= 1532 and id <= 1535 then selected = id end if
      else
        win.dispatch_event(msg)
      end if
      if selected == 1533 and win.combo_getsel(scope) == 1 then
        win.message_box(dlg, "Use Find All or Replace All in project mode.", "Find and Replace", 0)
        selected = 0
      end if
      if selected != 0 then break end if
    end while
    if selected == 0 then win.sleep_ms(15) end if
  end while
  result = void
  if selected >= 1532 and selected <= 1534 then
    mode = "find"
    if selected == 1533 then mode = "one" end if
    if selected == 1534 then mode = "all" end if
    result = [win.get_control_text(query), win.get_control_text(value), win.combo_getsel(kind) == 1, win.combo_getsel(casing) == 0, win.combo_getsel(scope) == 1, mode]
  end if
  desktop.finishDialog(dlg)
  win.focus_control(st.editor)
  return result
end function
