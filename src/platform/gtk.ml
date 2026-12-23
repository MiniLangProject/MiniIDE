// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! MiniGui GTK implementation of the IDE's window and editor operations.
package platform.gtk

import MiniGuiLib.minigui as gui

// Controller event codes, key identifiers and menu options.
const SW_MAXIMIZE = 3
const SW_MINIMIZE = 6
const SW_RESTORE = 9
const MB_YESNO = 0x00000004
const MB_ICONWARNING = 0x00000030
const MB_DEFBUTTON2 = 0x00000100
const IDYES = 6
const WM_QUIT = 0x0012
const WM_CLOSE = 0x0010
const WM_DESTROY = 0x0002
const WM_NCDESTROY = 0x0082
const WM_CONTEXTMENU = 0x007B
const WM_CHAR = 0x0102
const WM_KEYDOWN = 0x0100
const WM_LBUTTONDOWN = 0x0201
const WM_LBUTTONUP = 0x0202
const WM_LBUTTONDBLCLK = 0x0203
const WM_RBUTTONDOWN = 0x0204
const WM_RBUTTONUP = 0x0205
const WM_MBUTTONUP = 0x0208
const WM_MOUSEMOVE = 0x0200
const WM_COMMAND = 0x0111
const VK_BACK = 0x08
const VK_RETURN = 0x0D
const VK_SHIFT = 0x10
const VK_CONTROL = 0x11
const VK_MENU = 0x12
const VK_ESCAPE = 0x1B
const VK_SPACE = 0x20
const VK_PRIOR = 0x21
const VK_NEXT = 0x22
const VK_END = 0x23
const VK_HOME = 0x24
const VK_LEFT = 0x25
const VK_UP = 0x26
const VK_RIGHT = 0x27
const VK_DOWN = 0x28
const VK_DELETE = 0x2E
const VK_A = 0x41
const VK_C = 0x43
const VK_E = 0x45
const VK_F = 0x46
const VK_G = 0x47
const VK_O = 0x4F
const VK_P = 0x50
const VK_S = 0x53
const VK_T = 0x54
const VK_V = 0x56
const VK_X = 0x58
const VK_Y = 0x59
const VK_Z = 0x5A
const VK_F1 = 0x70
const VK_F2 = 0x71
const VK_F3 = 0x72
const VK_F5 = 0x74
const VK_F6 = 0x75
const VK_F7 = 0x76
const VK_F9 = 0x78
const VK_F10 = 0x79
/// Debugger step-over key.
const VK_F11 = 0x7A
const VK_F12 = 0x7B
const TVI_ROOT = -65536
const TCN_SELCHANGE = -551
const LBN_SELCHANGE = 1
const LBN_DBLCLK = 2
const EN_CHANGE = 0x0300
const MF_STRING = 0x00000000
const MF_SEPARATOR = 0x00000800
const MF_POPUP = 0x00000010

/// @internal
extern function post_event(arg0 as ptr, arg1 as int, arg2 as int, arg3 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_post_event" returns void
/// @internal
extern function take(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_take" returns bool
/// @internal
extern function msg_hwnd(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_hwnd" returns ptr
/// @internal
extern function msg_message(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_message" returns int
/// @internal
extern function msg_wparam_u32(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_wparam_u32" returns int
/// @internal
extern function msg_lparam_x(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_lparam_x" returns int
/// @internal
extern function msg_lparam_y(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_lparam_y" returns int
/// @internal
extern function key_down(arg0 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_key_down" returns bool
/// @internal
extern function watch(arg0 as ptr, arg1 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_watch" returns void
/// @internal
extern function modal(arg0 as ptr, arg1 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_modal" returns void
/// @internal
extern function open_external(arg0 as ptr, arg1 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_open_external" returns void
/// @internal
extern function dimension(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_dimension" returns int
/// @internal
extern function pointer_pos(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_pointer_pos" returns int
/// @internal
extern function cursor(arg0 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_cursor" returns void
/// @internal
extern function focus_control(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_focus_control" returns void
/// @internal
extern function raise_control(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_raise_control" returns void
/// @internal
extern function invalidate(arg0 as ptr, arg1 as ptr, arg2 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_invalidate" returns void
/// @internal
extern function show_window(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_show_window" returns void
/// @internal
extern function ticks_ms() from "$ORIGIN/libminigui_gtk.so" symbol "ide_ticks_ms" returns int
/// @internal
extern function sleep_ms(arg0 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_sleep_ms" returns void
/// @internal
extern function set_window_dark_mode(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_set_window_dark_mode" returns void
/// @internal
extern function set_control_dark_theme(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_set_control_dark_theme" returns void
/// @internal
extern function set_control_font(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_set_control_font" returns void
/// @internal
extern function tree_set_colors(arg0 as ptr, arg1 as int, arg2 as int, arg3 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_set_colors" returns void
/// @internal
extern function edit_set_background(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_background" returns void
/// @internal
extern function set_window_text(arg0 as ptr, arg1 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_set_window_text" returns void
/// @internal
extern function edit_get_text(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_get_text" returns cstr
/// @internal
extern function selection_end(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_selection_end" returns int
/// @internal
extern function edit_setsel(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_setsel" returns void
/// @internal
extern function edit_scroll_caret(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_scroll_caret" returns void
/// @internal
extern function scroll_pos(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_scroll_pos" returns int
/// @internal
extern function edit_set_scroll_pos(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_scroll_pos" returns void
/// @internal
extern function edit_scroll_lines(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_scroll_lines" returns void
/// @internal
extern function edit_is_modified(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_is_modified" returns bool
/// @internal
extern function edit_set_modified(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_modified" returns void
/// @internal
extern function edit_set_readonly(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_readonly" returns void
/// @internal
extern function edit_line_count(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_count" returns int
/// @internal
extern function edit_line_index(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_index" returns int
/// @internal
extern function edit_line_from_char(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_from_char" returns int
/// @internal
extern function edit_char_from_pos(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_char_from_pos" returns int
/// @internal
extern function edit_line_from_pos(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_from_pos" returns int
/// @internal
extern function edit_first_visible_line(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_first_visible_line" returns int
/// @internal
extern function edit_copy(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_copy" returns void
/// @internal
extern function edit_cut(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_cut" returns void
/// @internal
extern function edit_paste(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_paste" returns void
/// @internal
extern function edit_select_all(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_select_all" returns void
/// @internal
extern function edit_replace_sel(arg0 as ptr, arg1 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_replace_sel" returns void
/// @internal
extern function edit_set_redraw(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_redraw" returns void
/// @internal
extern function rich_set_all_color(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_rich_set_all_color" returns void
/// @internal
extern function rich_set_format(arg0 as ptr, arg1 as int, arg2 as int, arg3 as int, arg4 as int, arg5 as bool, arg6 as bool, arg7 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_rich_set_format" returns void
/// @internal
extern function rich_set_color(arg0 as ptr, arg1 as int, arg2 as int, arg3 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_rich_set_color" returns void
/// @internal
extern function tree_insert(arg0 as ptr, arg1 as int, arg2 as cstr, arg3 as int, arg4 as bool, arg5 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_insert" returns int
/// @internal
extern function tree_get_selection(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_get_selection" returns int
/// @internal
extern function tree_hit_test(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_hit_test" returns int
/// @internal
extern function tree_expand(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_expand" returns void
/// @internal
extern function tree_select(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_select" returns void
/// @internal
extern function tab_clear(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tab_clear" returns void
/// @internal
extern function tab_hit_test(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tab_hit_test" returns int
/// @internal
extern function create_menu() from "$ORIGIN/libminigui_gtk.so" symbol "ide_create_menu" returns ptr
/// @internal
extern function create_popup_menu() from "$ORIGIN/libminigui_gtk.so" symbol "ide_create_popup_menu" returns ptr
/// @internal
extern function menu_item(arg0 as ptr, arg1 as int, arg2 as int, arg3 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_menu_item" returns void
/// @internal
extern function menu_submenu(arg0 as ptr, arg1 as int, arg2 as ptr, arg3 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_menu_submenu" returns void
/// @internal
extern function track_popup(arg0 as ptr, arg1 as ptr, arg2 as int, arg3 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_track_popup" returns int
/// @internal
extern function DestroyMenu(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_DestroyMenu" returns void
/// @internal
extern function create_directory(path as cstr) from "$ORIGIN/libminiide.so" symbol "ide_mkdir" returns bool
/// @internal
extern function remove_directory(path as cstr) from "$ORIGIN/libminiide.so" symbol "ide_rmdir" returns bool

_app = void

/// Attach the MiniGui application to the shared controller loop.
function attach(app)
  global _app
  _app = app
end function

/// Pump MiniGui callbacks and return one translated event at a time.
function next_event(msg)
  global _app
  for i = 0 to 63
    if take(msg) then return true end if
    if gui.Application.pump(_app, false) == false then break end if
  end for
  return take(msg)
end function

/// GTK has already dispatched native events during Application.pump.
function dispatch_event(msg)
  return true
end function

function msg_command_id(msg)
  return msg_wparam_u32(msg) & 65535
end function

function msg_command_notify(msg)
  return (msg_wparam_u32(msg) >> 16) & 65535
end function

function client_size(hwnd)
  return [dimension(hwnd, false), dimension(hwnd, true)]
end function

function mouse_client(hwnd)
  return [pointer_pos(hwnd, false), pointer_pos(hwnd, true)]
end function

function edit_getsel(hwnd)
  return [selection_end(hwnd, false), selection_end(hwnd, true)]
end function

function edit_get_scroll_pos(hwnd)
  return [scroll_pos(hwnd, false), scroll_pos(hwnd, true)]
end function

function rgb(r, g, b)
  return r | (g << 8) | (b << 16)
end function

function make_font(height, face, bold)
  if face == "Consolas" then return 2 end if
  return 1
end function

function message_box(hwnd, message, title, flags)
  if (flags & MB_YESNO) != 0 then return gui.mg_message(hwnd, title, message, "yesNo", "warning") end if
  return gui.mg_message(hwnd, title, message, "ok", "info")
end function

function open_project_dialog(hwnd)
  return gui.mg_file_dialog(hwnd, 0, "Open Project", "Projects|*.mlproj;minipixels.json|All files|*", "", "")
end function

function open_minilang_file_dialog(hwnd)
  return gui.mg_file_dialog(hwnd, 0, "Select Main File", "MiniLang|*.ml;*.ml2|All files|*", "", "")
end function

function open_compiler_dialog(hwnd)
  return gui.mg_file_dialog(hwnd, 0, "Select Compiler", "All files|*", "", "")
end function

function is_alive(hwnd)
  return gui.mg_alive(hwnd)
end function

function get_control_text(hwnd)
  return gui.mg_get_text(hwnd)
end function

function destroy_menu(hwnd)
  return DestroyMenu(hwnd)
end function

function tree_clear(hwnd)
  return gui.mg_clear(hwnd)
end function

function listbox_reset(hwnd)
  return gui.mg_clear(hwnd)
end function

function set_cursor_hand()
  return cursor("pointer")
end function

function set_cursor_arrow()
  return cursor("default")
end function

function set_cursor_ibeam()
  return cursor("text")
end function

function listbox_add(hwnd, value)
  return gui.mg_add(hwnd, value)
end function

function listbox_getsel(hwnd)
  return gui.mg_selection(hwnd, 0, 0)
end function

function listbox_setsel(hwnd, value)
  return gui.mg_selection(hwnd, value, 1)
end function

function combo_add(hwnd, value)
  return gui.mg_add(hwnd, value)
end function

function combo_getsel(hwnd)
  return gui.mg_selection(hwnd, 0, 0)
end function

function combo_setsel(hwnd, value)
  return gui.mg_selection(hwnd, value, 1)
end function
