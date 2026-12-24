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
import std.bytes as by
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
_tooltip = 0
_texts = []
_tools = []

/// @internal
function _attachTip(button, index)
  global _tooltip
  global _texts
  global _tools
  if _tooltip == 0 then return end if
  // The unmanifested Windows build uses common controls v5. Its x64
  // TOOLINFOW ends after lParam (64 bytes), before the v6 reserved pointer.
  tool = bytes(64,0)
  by.writeU32LE(tool,0,len(tool))
  by.writeU64LE(tool,8,button.parent.handle)
  by.writeU64LE(tool,48,nativeBytesPtr(_texts[index]))
  if button.enabled then
    by.writeU32LE(tool,4,gui.TTF_SUBCLASS | gui.TTF_IDISHWND)
    by.writeU64LE(tool,16,button.handle)
  else
    // Disabled controls send mouse input to their parent.
    by.writeU32LE(tool,4,gui.TTF_SUBCLASS)
    by.writeU64LE(tool,16,index+1)
    by.writeU32LE(tool,24,button.baseX)
    by.writeU32LE(tool,28,button.baseY)
    by.writeU32LE(tool,32,button.baseX+button.baseWidth)
    by.writeU32LE(tool,36,button.baseY+button.baseHeight)
  end if
  previous = _tools[index]
  if typeof(previous) == "bytes" then
    if button.visible and by.equals(previous,tool) then return end if
    win.SendMessageW(_tooltip,0x433,0,nativeBytesPtr(previous)) // TTM_DELTOOLW
    _tools[index] = 0
  end if
  if button.visible and win.SendMessageW(_tooltip,gui.TTM_ADDTOOLW,0,nativeBytesPtr(tool)) != 0 then
    _tools[index] = tool
  end if
end function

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
  pair = [0,0]
  for state = 0 to 1
    image = CreateCompatibleBitmap(screen,width,height)
    if image == 0 then continue end if
    pair[state] = image
    prev = win.SelectObject(dc,image)
    // DrawState treats every non-white pixel as ink on disabled bitmaps.
    background = GetSysColor(15)
    foreground = GetSysColor(18)
    if state == 1 then
      background = 0xFFFFFF
      foreground = 0
      color = 0
    end if
    win.SelectObject(dc,font)
    win.fill_rect(dc,0,0,width,height,background)
    win.draw_text(dc,23,(height-win.point_y(sz)) div 2,label,foreground)
    win.SelectObject(dc,icons)
    win.SetTextColor(dc,color)
    // Each MDL2 glyph occupies one UTF-16 code unit, regardless of UTF-8 length.
    win.TextOutW(dc,0,3,win.char_from_code(code),1)
    win.SelectObject(dc,prev)
  end for
  win.ReleaseDC(button,screen)
  _images = _images+[pair]
  if pair[0] != 0 then
    SetWindowLongW(button,-16,GetWindowLongW(button,-16) | 0x80)
    win.SendMessageW(button,0xF7,0,pair[0])
  end if
  win.SelectObject(dc,old)
  DeleteDC(dc)
end function
#endif

/// Release the bitmaps after the last toolbar button is destroyed.
function dispose()
#if TARGET_OS == "windows"
  global _images
  global _tooltip
  global _texts
  global _tools
  // The workspace owns the tooltip window and has already destroyed it.
  _tooltip = 0
  _texts = []
  _tools = []
  for each pair in _images
    for each image in pair
      if image != 0 then win.DeleteObject(image) end if
    end for
  end for
  _images = []
#endif
end function

/// Create the workspace command buttons and attach accessible names and tooltips.
/// @param hwnd MiniGui workspace window.
/// @param font UI font used for labels.
/// @param commands Ordered ID and label pairs.
function create(hwnd,font,commands)
  tips = [
    "Open a project folder (Ctrl+O)",
    "Save the active file (Ctrl+S)",
    "Save changes and build the project (F5)",
    "Run the project, rebuilding if needed (F6)",
    "Run the project's tests (F7)",
    "Stop the current build, run, test or debug session (Shift+F5)",
    "Reload the project from disk (Ctrl+R)",
    "Cut the selection to the clipboard (Ctrl+X)",
    "Copy the selection to the clipboard (Ctrl+C)",
    "Paste from the clipboard (Ctrl+V)",
  ]
#if TARGET_OS == "linux"
  names = ["document-open","document-save","applications-engineering","media-playback-start","emblem-ok","process-stop","view-refresh","edit-cut","edit-copy","edit-paste"]
#else
  global _tooltip
  global _texts
  global _tools
  gui.InitCommonControls()
  _tooltip = gui.CreateWindowExW(8,"tooltips_class32","",gui.TTS_ALWAYSTIP,0,0,0,0,hwnd,void,void,void) // WS_EX_TOPMOST
  if _tooltip != 0 then win.SendMessageW(_tooltip,gui.TTM_SETMAXTIPWIDTH,0,440) end if
  _tools = array(len(commands),0)
  for each tip in tips
    _texts = _texts + [gui._utf16Z(tip)]
  end for
  glyphs = [0xE8E5,0xE74E,0xE90F,0xE768,0xE73E,0xE71A,0xE72C,0xE8C6,0xE8C8,0xE77F]
  icons = win.make_font(-16,"Segoe MDL2 Assets",false)
#endif
  buttons = []
  for i = 0 to len(commands)-1
    command = commands[i]
    button = desktop.widget(hwnd,"button",command[0],command[1],font)
    buttons = buttons+[button]
#if TARGET_OS == "linux"
    gui.Control.setTooltip(desktop.control(button),tips[i])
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
#if TARGET_OS == "windows"
  global _images
#endif
  running = st.build_running
  active = st.active_tab >= 0
  writable = active and st.editor == st.code_editor
  key = ""+running+active+writable+st.last_w
  if key == _last then return end if
  _last = key
  ready = not running
  allowed = [ready,writable,ready,ready,ready,running,ready,writable,active,writable]
  for i = 0 to len(allowed)-1
    button = desktop.control(st.chrome.actions[i])
    if button.enabled != allowed[i] then
#if TARGET_OS == "windows"
      state = 0
      if not allowed[i] then state = 1 end if
      if _images[i][state] != 0 then win.SendMessageW(button.handle,0xF7,0,_images[i][state]) end if
#endif
      gui.Control.setEnabled(button,allowed[i])
    end if
#if TARGET_OS == "windows"
    _attachTip(button,i)
#endif
  end for
end function
