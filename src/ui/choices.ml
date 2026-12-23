// SPDX-License-Identifier: Apache-2.0
//! Shared modal command handling for MiniGui dialogs.
package ui.choices

import "ui/desktop.ml" as desktop
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

/// Return a button command, 0 to dismiss, or -1 to refresh the view.
/// @param dlg Modal window handle.
/// @param accept Command to return on Enter, or zero to dispatch normally.
function poll(dlg, accept = 0)
  event = bytes(48, 0)
  if not win.is_alive(dlg) then return 0 end if
  while win.next_event(event)
    code = win.msg_message(event)
    hwnd = win.msg_hwnd(event)
    if code == win.WM_QUIT or (code == win.WM_CLOSE and hwnd == dlg) then return 0 end if
    if code == win.WM_KEYDOWN then
      key = win.msg_wparam_u32(event)
      if key == win.VK_ESCAPE then return 0 end if
      if key == win.VK_RETURN and accept != 0 then return accept end if
    end if
    if code == win.WM_COMMAND and hwnd == dlg then
      id = win.msg_command_id(event)
      if id > 0 then return id end if
    end if
    win.dispatch_event(event)
  end while
  win.sleep_ms(15)
  return -1
end function

/// Ask before modifying a branch or staging a conflict resolution.
/// @param hwnd Native window or control handle.
/// @param title Dialog title.
/// @param prompt Confirmation question.
function confirm(hwnd, title, prompt)
  return win.message_box(hwnd, prompt, title, win.MB_YESNO | win.MB_ICONWARNING | win.MB_DEFBUTTON2) == win.IDYES
end function

/// Select a row described by a display label and a payload.
/// @param st Current IDE state.
/// @param title Dialog title.
/// @param rows Pairs of display text and selection value.
/// @param action Caption of the confirmation button.
function pick(st, title, rows, action)
  dlg = desktop.dialog(title, 828, 504)
  if dlg is void then return "" end if
  list = desktop.widget(dlg, "list", 2300, "", st.font_code, 16, 16, 796, 417)
  for each row in rows
    win.listbox_add(list, row[0])
  end for
  win.listbox_setsel(list, 0)
  desktop.widget(dlg, "button", 2301, action, st.font_ui, 484, 451, 196, 34)
  desktop.widget(dlg, "button", 2302, "Cancel", st.font_ui, 692, 451, 120, 34)
  desktop.show(dlg)
  win.focus_control(list)
  result = ""
  while true
    command = poll(dlg, 2301)
    if command == 0 or command == 2302 then break end if
    if command == 2301 then
      index = win.listbox_getsel(list)
      if index >= 0 and index < len(rows) then result = rows[index][1]; break end if
    end if
  end while
  desktop.finishDialog(dlg)
  return result
end function
