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
/// @param buttons Optional button handles with consecutive IDs starting at accept.
function poll(dlg, accept = 0, buttons = void)
  event = bytes(48, 0)
  if not win.is_alive(dlg) then return 0 end if
  while win.next_event(event)
    code = win.msg_message(event)
    hwnd = win.msg_hwnd(event)
    if code == win.WM_QUIT or (code == win.WM_CLOSE and hwnd == dlg) then return 0 end if
    if code == win.WM_KEYDOWN then
      key = win.msg_wparam_u32(event)
      if key == win.VK_ESCAPE then return 0 end if
      if typeof(buttons) == "array" then
        selected = 0
        for i = 0 to len(buttons) - 1
          if win.has_focus(buttons[i]) then selected = i end if
        end for
        if key == win.VK_RETURN then return accept + selected end if
#if TARGET_OS == "windows"
        if key == win.VK_TAB or key == win.VK_LEFT or key == win.VK_RIGHT then
          stepBy = 1
          if key == win.VK_LEFT or (key == win.VK_TAB and win.key_down(win.VK_SHIFT)) then stepBy = -1 end if
          win.focus_control(buttons[(selected + stepBy + len(buttons)) % len(buttons)])
          continue
        end if
#endif
      end if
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

/// Ask how to close a modified file. Dismissing the window always cancels.
/// @param st Current IDE state.
/// @param name File name displayed in the question.
/// @param path Full path to distinguish files with identical names.
/// @param position One-based index of this file.
/// @param total Number of modified files being closed.
function saveChanges(st, name, path, position, total)
  title = "Unsaved Changes"
  if total > 1 then title = title + " (" + position + " of " + total + ")" end if
  dlg = desktop.dialog(title, 560, 184)
  if dlg is void then return "cancel" end if
  desktop.widget(dlg, "label", 0, "Save changes to " + name + " before closing?", st.font_ui, 20, 16, 520, 26)
  location = desktop.widget(dlg, "input", 2310, path, st.font_ui, 20, 46, 520, 30)
  win.edit_set_readonly(location, true)
  desktop.widget(dlg, "label", 0, "Discarding will lose your unsaved changes.", st.font_ui, 20, 86, 520, 24)
  saveButton = desktop.widget(dlg, "button", 2311, "Save", st.font_ui, 176, 130, 112, 34)
  discardButton = desktop.widget(dlg, "button", 2312, "Discard", st.font_ui, 300, 130, 116, 34)
  cancelButton = desktop.widget(dlg, "button", 2313, "Cancel", st.font_ui, 428, 130, 112, 34)
  desktop.show(dlg)
  win.focus_control(saveButton)
  buttons = [saveButton, discardButton, cancelButton]
  command = -1
  while command == -1
    command = poll(dlg, 2311, buttons)
  end while
  desktop.finishDialog(dlg)
  if command == 2311 then return "save" end if
  if command == 2312 then return "discard" end if
  return "cancel"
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
