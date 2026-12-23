// SPDX-License-Identifier: Apache-2.0
//! Native MiniGui push buttons with icons, shortcuts and job-dependent state.
package ui.toolbar
import MiniGuiLib.minigui as gui
import "ui/desktop.ml" as desktop

#if TARGET_OS == "linux"
/// @internal
extern function button_icon(button as ptr,name as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_button_icon" returns void
#else
import "platform/win32.ml" as win
/// @internal
extern function CreateCompatibleDC(dc as ptr) from "gdi32.dll" returns ptr
/// @internal
extern function CreateCompatibleBitmap(dc as ptr,width as int,height as int) from "gdi32.dll" returns ptr
/// @internal
extern function DeleteDC(dc as ptr) from "gdi32.dll" returns bool
/// @internal
extern function GetWindowLongW(hwnd as ptr,index as int) from "user32.dll" returns u32
/// @internal
extern function SetWindowLongW(hwnd as ptr,index as int,value as u32) from "user32.dll" returns u32
/// @internal
extern function GetSysColor(index as int) from "user32.dll" returns u32
/// @internal
extern function GetTextExtentPoint32W(dc as ptr,text as wstr,n as int,size as bytes) from "gdi32.dll" returns bool

_images = []

/// Use a native bitmap button so icon and caption also work without a
/// common-controls v6 manifest. Its actual text remains the accessible name.
/// @internal
function _image(button,font,icons,label,code,color)
  global _images
  screen = win.GetDC(button)
  dc = CreateCompatibleDC(screen)
  old = win.SelectObject(dc,font)
  sz = bytes(8,0)
  GetTextExtentPoint32W(dc,label,len(label),sz)
  width = win.point_x(sz)+23
  height = 22
  image = CreateCompatibleBitmap(screen,width,height)
  win.ReleaseDC(button,screen)
  if image != 0 then
    prev = win.SelectObject(dc,image)
    win.fill_rect(dc,0,0,width,height,GetSysColor(15))
    win.draw_text(dc,23,(height-win.point_y(sz)) div 2,label,GetSysColor(18))
    win.SelectObject(dc,icons)
    win.SetTextColor(dc,color)
    // Each MDL2 glyph occupies one UTF-16 code unit, regardless of UTF-8 length.
    win.TextOutW(dc,0,3,win.char_from_code(code),1)
    win.SelectObject(dc,prev)
    SetWindowLongW(button,-16,GetWindowLongW(button,-16) | 0x80)
    win.SendMessageW(button,0xF7,0,image)
    _images = _images+[image]
  end if
  win.SelectObject(dc,old)
  DeleteDC(dc)
end function
#endif

/// Release the bitmaps after the last toolbar button is destroyed.
function dispose()
#if TARGET_OS == "windows"
  global _images
  for each image in _images
    win.DeleteObject(image)
  end for
  _images = []
#endif
end function

/// Create the workspace command buttons and attach accessible names and tooltips.
/// @param hwnd MiniGui workspace window.
/// @param font UI font used for labels.
/// @param commands Ordered ID and label pairs.
function create(hwnd,font,commands)
  tips = ["Open project (Ctrl+O)","Save (Ctrl+S)","Build (F5)","Run (F6)","Run tests (F7)","Stop current job","Reload project","Cut (Ctrl+X)","Copy (Ctrl+C)","Paste (Ctrl+V)"]
#if TARGET_OS == "linux"
  names = ["document-open","document-save","applications-engineering","media-playback-start","emblem-ok","process-stop","view-refresh","edit-cut","edit-copy","edit-paste"]
#else
  glyphs = [0xE8E5,0xE74E,0xE90F,0xE768,0xE73E,0xE71A,0xE72C,0xE8C6,0xE8C8,0xE77F]
  icons = win.make_font(-16,"Segoe MDL2 Assets",false)
#endif
  buttons = []
  for i = 0 to len(commands)-1
    command = commands[i]
    button = desktop.widget(hwnd,"button",command[0],command[1],font)
    buttons = buttons+[button]
    gui.Control.setTooltip(desktop.control(button),tips[i])
#if TARGET_OS == "linux"
    button_icon(button,names[i])
#else
    color = win.rgb(27,87,147)
    if i == 0 then color = win.rgb(161,99,10) end if
    if i == 3 or i == 4 then color = win.rgb(13,116,69) end if
    if i == 5 then color = win.rgb(188,41,43) end if
    _image(button,font,icons,command[1],glyphs[i],color)
#endif
  end for
#if TARGET_OS == "windows"
  win.DeleteObject(icons)
#endif
  return buttons
end function

_last = ""

/// Project changes and competing jobs are unavailable while a job runs.
/// Editing and saving stay available for the next build.
/// @param st Current IDE state.
function update(st)
  global _last
  running = st.build_running
  active = st.active_tab >= 0
  writable = active and st.editor == st.code_editor
  key = ""+running+active+writable
  if key == _last then return end if
  _last = key
  ready = not running
  allowed = [ready,writable,ready,ready,ready,running,ready,writable,active,writable]
  for i = 0 to len(allowed)-1
    gui.Control.setEnabled(desktop.control(st.chrome.actions[i]),allowed[i])
  end for
end function
