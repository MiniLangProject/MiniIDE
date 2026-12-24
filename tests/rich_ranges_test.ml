// SPDX-License-Identifier: Apache-2.0
//! Windows integration test on a hidden MiniGui editor, well past 64K.
import "ui/desktop.ml" as desktop
import "platform/win32.ml" as win
import std.string as s
import std.bytes as by
import "ui/output.ml" as transcript

struct Appearance
  theme_mode
end struct

// Query TVIF_CHILDREN, which determines whether the tree draws an expander.
function childIndicator(tree,handle)
  item = bytes(64,0)
  by.writeU32LE(item,0,0x40)
  by.writeU64LE(item,8,handle)
  if win.SendMessageWBytes(tree,0x113E,0,item) == 0 then return -1 end if
  return by.readU32LE(item,44)
end function

function colorAt(control,line)
  pos = win.edit_line_index(control,line)
  win.edit_setsel(control,pos,pos+2)
  fmt = bytes(116,0)
  fmt[0] = 116
  win.SendMessageWBytes(control,0x043a,1,fmt)
  return win.rgb(fmt[20],fmt[21],fmt[22])
end function

function main(args)
  hwnd = desktop.start()
  defer desktop.dispose()
  menu = desktop.menuBar(hwnd,win.make_font(-15,"Segoe UI",false),["File","Edit","Navigation","Help"],19000)
  desktop.bounds(menu,8,6,800,24)
  file = desktop.menuAnchor(menu,0)
  edit = desktop.menuAnchor(menu,1)
  nav = desktop.menuAnchor(menu,2)
  if file[0] != 8 or edit[0] <= file[0] or nav[0] <= edit[0] or nav[1] != 30 then return 12 end if
  desktop.bounds(menu,28,12,1050,26)
  shifted = desktop.menuAnchor(menu,2)
  if shifted[0] != nav[0]+20 or shifted[1] != 38 then return 13 end if
  print "Menu item anchors OK"
  tree = desktop.widget(hwnd,"tree",1000,"",void)
  root = win.tree_insert(tree,win.TVI_ROOT,"Project",-1,2)
  if childIndicator(tree,root) != 0 then return 14 end if
  folder = win.tree_insert(tree,root,"empty",0,1)
  if childIndicator(tree,root) != 1 or childIndicator(tree,folder) != 0 then return 15 end if
  child = win.tree_insert(tree,folder,"main.ml",1,0)
  if childIndicator(tree,folder) != 1 then return 16 end if
  win.SendMessageW(tree,win.TVM_DELETEITEM,0,child)
  if childIndicator(tree,folder) != 0 then return 17 end if
  print "Project tree expanders follow actual child items"
  ed = desktop.widget(hwnd,"editor",0,"",win.make_font(-16,"Consolas",false),0,0,800,600)
  win.set_window_text(ed,s.repeat("function main(args)\r\n  print 42\r\nend function\r\n",3300))
  win.edit_setsel(ed,3,7)
  win.edit_set_modified(ed,false)
  sel = win.edit_getsel(ed)
  scroll = win.edit_get_scroll_pos(ed)
  if win.SendMessageW(ed,0x043B,0,0) & 1 then return 1 end if
  win.edit_set_redraw(ed,false)
  win.begin_syntax(ed)
  for i = 0 to 399
    win.rich_set_color(ed,120000+i*10,120005+i*10,win.rgb(100,50,45))
  end for
  caret = win.edit_getsel(ed)
  win.end_syntax(ed,sel,scroll)
  if caret[0] != 3 or caret[1] != 7 or win.edit_is_modified(ed) then return 2 end if
  for each pos in [120001,123991]
    win.edit_setsel(ed,pos,pos+2)
    fmt = bytes(116,0)
    fmt[0] = 116
    win.SendMessageWBytes(ed,0x043a,1,fmt)
    if fmt[20] != 100 or fmt[21] != 50 or fmt[22] != 45 then return 3 end if
  end for
  if win.edit_row(ed,9500) != "end function" then return 4 end if
  print "Large MiniGui buffer, independent syntax ranges and caret preservation OK"
  log = desktop.widget(hwnd,"output",0,"",win.make_font(-16,"Consolas",false),0,0,500,130)
  st = Appearance("dark")
  text = s.repeat("Building...\r\n",120)+"CompileEr"
  transcript.render(st,log,text)
  more = text+"ror: broken\r\n[WARN] check\r\nOK: done"
  transcript.render(st,log,more,text,true)
  print "Console viewport "+win.edit_first_visible_line(log)+" of "+win.edit_line_count(log)
  if win.edit_first_visible_line(log) < 100 then return 5 end if
  if win.edit_getsel(log)[1] != win.editor_length(log) then return 6 end if
  if colorAt(log,120) != win.rgb(255,118,123) then return 7 end if
  if colorAt(log,121) != win.rgb(255,197,92) then return 8 end if
  if colorAt(log,122) != colorAt(log,1) then return 9 end if
  win.edit_setsel(log,4,9)
  transcript.render(st,log,more+"\r\nBuild failed: exit 1",more,true)
  sel = win.edit_getsel(log)
  if sel[0] != 4 or sel[1] != 9 then return 10 end if
  transcript.render(Appearance("light"),log,"ParseError: broken")
  if colorAt(log,0) != win.rgb(181,24,37) then return 11 end if
  print "Console colors, incremental diagnostics, follow and selection OK"
  return 0
end function
