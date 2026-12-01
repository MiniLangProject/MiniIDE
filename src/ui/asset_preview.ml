// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

//! Native MiniPixels asset gallery and media preview for MiniIDE.
package ui.asset_preview

import std.fs as fs
import std.string as s
import "platform/win32.ml" as win

/// Start the Windows image decoder.
/// @param token Receives the GDI+ lifetime token.
/// @param startup GDI+ startup parameters.
/// @param output Reserved output pointer.
/// @returns GDI+ status code.
extern function GdiplusStartup(token as bytes, startup as bytes, output as ptr) from "gdiplus.dll" symbol "GdiplusStartup" returns int
/// Stop the Windows image decoder.
/// @param token GDI+ lifetime token.
extern function GdiplusShutdown(token as ptr) from "gdiplus.dll" symbol "GdiplusShutdown" returns void
/// Load a PNG, JPEG, GIF, or other GDI+ image.
/// @param path Image path.
/// @param image Receives a GDI+ image pointer.
/// @returns GDI+ status code.
extern function GdipLoadImageFromFile(path as wstr, image as bytes) from "gdiplus.dll" symbol "GdipLoadImageFromFile" returns int
/// Read the width of a GDI+ image.
/// @param image GDI+ image pointer.
/// @param width Receives the width.
/// @returns GDI+ status code.
extern function GdipGetImageWidth(image as ptr, width as bytes) from "gdiplus.dll" symbol "GdipGetImageWidth" returns int
/// Read the height of a GDI+ image.
/// @param image GDI+ image pointer.
/// @param height Receives the height.
/// @returns GDI+ status code.
extern function GdipGetImageHeight(image as ptr, height as bytes) from "gdiplus.dll" symbol "GdipGetImageHeight" returns int
/// Make a bounded display copy of an image.
/// @param image GDI+ source image.
/// @param width Thumbnail width.
/// @param height Thumbnail height.
/// @param thumb Receives a GDI+ thumbnail pointer.
/// @param callback Optional abort callback.
/// @param callbackData Callback context.
/// @returns GDI+ status code.
extern function GdipGetImageThumbnail(image as ptr, width as u32, height as u32, thumb as bytes, callback as ptr, callbackData as ptr) from "gdiplus.dll" symbol "GdipGetImageThumbnail" returns int
/// Turn a GDI+ bitmap into an image for a native STATIC control.
/// @param bitmap GDI+ bitmap pointer.
/// @param handle Receives the native bitmap handle.
/// @param background Background color for alpha blending.
/// @returns GDI+ status code.
extern function GdipCreateHBITMAPFromBitmap(bitmap as ptr, handle as bytes, background as u32) from "gdiplus.dll" symbol "GdipCreateHBITMAPFromBitmap" returns int
/// Release a decoded GDI+ image.
/// @param image GDI+ image pointer.
/// @returns GDI+ status code.
extern function GdipDisposeImage(image as ptr) from "gdiplus.dll" symbol "GdipDisposeImage" returns int
/// Create a child media player with native playback controls.
/// @param parent Parent gallery window.
/// @param instance Module instance or null.
/// @param style Window and media style flags.
/// @param path Media source path.
/// @returns Native media window handle.
extern function MCIWndCreateW(parent as ptr, instance as ptr, style as u32, path as wstr) from "msvfw32.dll" symbol "MCIWndCreateW" returns ptr
/// Optional fallback for media formats unavailable through Windows MCI.
/// @param parent Parent window.
/// @param operation Shell action.
/// @param file Asset path.
/// @param parameters Optional command parameters.
/// @param directory Optional working directory.
/// @param show Window display style.
/// @returns Shell result handle.
extern function ShellExecuteW(parent as ptr, operation as wstr, file as wstr, parameters as ptr, directory as ptr, show as int) from "shell32.dll" symbol "ShellExecuteW" returns ptr

const SS_BITMAP = 0x000E
const ID_ASSET_LIST = 3001
const ID_ASSET_OPEN = 3002
const ID_ASSET_CLOSE = 3003
const ID_ASSET_PLAY = 3004

/// One line in the generated native catalog.
struct AssetEntry
  /// Asset identifier.
  id,
  /// Manifest asset type.
  kind,
  /// Absolute source or generated preview path.
  path,
  /// Build report and pack-index detail.
  detail,
end struct

/// Return an empty list for an unavailable catalog.
/// @param path Generated Catalog.tsv path.
function read_catalog(path)
  content = try(fs.readAllText(path))
  if typeof(content) != "string" then return [] end if
  rows = s.split(s.replaceAll(content, "\r\n", "\n"), "\n")
  result = []
  for i = 0 to len(rows) - 1
    if rows[i] == "" then continue end if
    fields = s.split(rows[i], "\t")
    if len(fields) < 4 then continue end if
    result = result + [AssetEntry(fields[0], fields[1], fields[2], fields[3])]
  end for
  return result
end function

/// Return whether a path is an image supported by GDI+.
/// @param path Asset path.
function _is_image(path)
  lower = s.toLowerAscii(path)
  return s.endsWith(lower, ".png") or s.endsWith(lower, ".jpg") or s.endsWith(lower, ".jpeg") or s.endsWith(lower, ".gif") or s.endsWith(lower, ".bmp") or s.endsWith(lower, ".webp")
end function

/// Return whether an asset can be played through Windows media controls.
/// @param path Asset path.
function _is_media(path)
  lower = s.toLowerAscii(path)
  return s.endsWith(lower, ".wav") or s.endsWith(lower, ".mp3") or s.endsWith(lower, ".ogg") or s.endsWith(lower, ".flac") or s.endsWith(lower, ".mp4") or s.endsWith(lower, ".webm") or s.endsWith(lower, ".avi")
end function

/// Find the ordered source or packed sprite frames belonging to one catalog row.
/// @param entries Native catalog entries.
/// @param index Selected row index.
function _frame_indices(entries, index)
  if typeof(entries) != "array" or index < 0 or index >= len(entries) then return [] end if
  id = entries[index].id
  packed_marker = " / packed frame "
  source_marker = " / frame "
  packed_at = s.indexOf(id, packed_marker, 0)
  source_at = s.indexOf(id, source_marker, 0)
  needle = id + source_marker
  if packed_at >= 0 then
    needle = s.substr(id, 0, packed_at) + packed_marker
  else if source_at >= 0 then
    needle = s.substr(id, 0, source_at) + source_marker
  else if s.endsWith(id, " / packed") then
    needle = s.substr(id, 0, len(id) - len(" / packed")) + packed_marker
  end if
  frames = []
  if len(entries) <= 0 then return frames end if
  for i = 0 to len(entries) - 1
    if entries[i].kind == "frame" and s.startsWith(entries[i].id, needle) then frames = frames + [i] end if
  end for
  return frames
end function

/// Start GDI+ and return its token, or zero when unavailable.
function _start_images()
  token = bytes(8, 0)
  startup = bytes(24, 0)
  win._write_u32(startup, 0, 1)
  if GdiplusStartup(token, startup, void) != 0 then return 0 end if
  return win._read_ptr(token, 0)
end function

/// Decode an image and create a thumbnail of at most 610 by 390 pixels.
/// @param path Image path.
function _image_bitmap(path)
  image_out = bytes(8, 0)
  if GdipLoadImageFromFile(path, image_out) != 0 then return [0, 0, 0] end if
  source = win._read_ptr(image_out, 0)
  width_out = bytes(4, 0)
  height_out = bytes(4, 0)
  GdipGetImageWidth(source, width_out)
  GdipGetImageHeight(source, height_out)
  width = win._read_u32(width_out, 0)
  height = win._read_u32(height_out, 0)
  if width <= 0 or height <= 0 then
    GdipDisposeImage(source)
    return [0, 0, 0]
  end if
  thumb_w = width
  thumb_h = height
  if thumb_w > 610 then
    thumb_h = thumb_h * 610 div thumb_w
    thumb_w = 610
  end if
  if thumb_h > 390 then
    thumb_w = thumb_w * 390 div thumb_h
    thumb_h = 390
  end if
  if thumb_w < 1 then thumb_w = 1 end if
  if thumb_h < 1 then thumb_h = 1 end if
  thumb_out = bytes(8, 0)
  rc = GdipGetImageThumbnail(source, thumb_w, thumb_h, thumb_out, void, void)
  GdipDisposeImage(source)
  if rc != 0 then return [0, 0, 0] end if
  thumb = win._read_ptr(thumb_out, 0)
  bitmap_out = bytes(8, 0)
  rc = GdipCreateHBITMAPFromBitmap(thumb, bitmap_out, 0xFF202530)
  GdipDisposeImage(thumb)
  if rc != 0 then return [0, 0, 0] end if
  return [win._read_ptr(bitmap_out, 0), thumb_w, thumb_h]
end function

/// Replace the visible asset and release the previous preview resources.
/// @param dlg Gallery window.
/// @param entries Catalog entries.
/// @param index Selected entry index.
/// @param image_control Native bitmap control.
/// @param text_control Native text control.
/// @param info_control Native details control.
/// @param old_bitmap Previous HBITMAP.
/// @param old_media Previous media control.
/// @param image_token GDI+ startup token.
function _show_entry(dlg, entries, index, image_control, text_control, info_control, old_bitmap, old_media, image_token)
  win.SendMessageWPtr(image_control, win.STM_SETIMAGE, 0, 0)
  if old_bitmap != 0 then win.DeleteObject(old_bitmap) end if
  if old_media != 0 and win.IsWindow(old_media) then win.DestroyWindow(old_media) end if
  win.ShowWindow(image_control, win.SW_HIDE)
  win.ShowWindow(text_control, win.SW_HIDE)
  if index < 0 or index >= len(entries) then return [0, 0] end if
  entry = entries[index]
  win.set_window_text(info_control, entry.id + "  ·  " + entry.kind + "\r\n" + entry.path + "\r\n" + entry.detail)
  path = entry.path
  if path == "" or fs.exists(path) == false then
    win.set_window_text(text_control, "No source preview is available for this asset.")
    win.ShowWindow(text_control, win.SW_SHOW)
    return [0, 0]
  end if
  if _is_image(path) and image_token != 0 then
    result = _image_bitmap(path)
    if result[0] != 0 then
      win.MoveWindow(image_control, 305 + (610 - result[1]) div 2, 42 + (390 - result[2]) div 2, result[1], result[2], true)
      win.SendMessageWPtr(image_control, win.STM_SETIMAGE, 0, result[0])
      win.ShowWindow(image_control, win.SW_SHOW)
      return [result[0], 0]
    end if
    win.set_window_text(text_control, "Windows could not decode this image. Use Open Externally below.")
    win.ShowWindow(text_control, win.SW_SHOW)
    return [0, 0]
  else if _is_image(path) then
    win.set_window_text(text_control, "The Windows image decoder is unavailable. Use Open Externally below.")
    win.ShowWindow(text_control, win.SW_SHOW)
    return [0, 0]
  end if
  if _is_media(path) then
    media = MCIWndCreateW(dlg, void, win.WS_CHILD | win.WS_VISIBLE | 0x4000 | 0x0001 | 0x0004, path)
    if media != 0 then
      // MCIWnd can create its child window even when no decoder opens the file.
      if win.SendMessageWPtr(media, 0x0400 + 100, 0, 0) != 0 then
        win.MoveWindow(media, 305, 42, 610, 390, true)
        return [0, media]
      end if
      win.DestroyWindow(media)
    end if
    win.set_window_text(text_control, "Windows could not open this media format in the embedded player. Use Open Externally below.")
  else
    content = try(fs.readAllText(path))
    if typeof(content) == "string" then
      if len(content) > 16000 then content = s.substr(content, 0, 16000) + "\r\n…" end if
      win.set_window_text(text_control, content)
    else
      win.set_window_text(text_control, "A text preview is unavailable for this file.")
    end if
  end if
  win.ShowWindow(text_control, win.SW_SHOW)
  return [0, 0]
end function

/// Open the native gallery for generated catalog entries.
/// @param entries Catalog entries to show.
/// @param font UI font from the main MiniIDE window.
function show_entries(entries, font)
  if typeof(entries) != "array" or len(entries) == 0 then return false end if
  dlg = win.create_main_window("MiniPixels Asset Preview", 950, 640)
  if dlg is void then return false end if
  list_style = win.WS_TABSTOP | win.WS_VSCROLL | win.LBS_NOTIFY | win.LBS_HASSTRINGS | win.LBS_NOINTEGRALHEIGHT
  asset_list = win.create_child_id(dlg, "LISTBOX", "", 0, list_style, 18, 42, 268, 528, ID_ASSET_LIST)
  image_control = win.create_child(dlg, "STATIC", "", 0, SS_BITMAP, 305, 42, 610, 390)
  text_control = win.create_child(dlg, "EDIT", "", win.WS_EX_CLIENTEDGE, win.ES_MULTILINE | win.ES_READONLY | win.WS_VSCROLL, 305, 42, 610, 390)
  info_control = win.create_child(dlg, "EDIT", "", win.WS_EX_CLIENTEDGE, win.ES_MULTILINE | win.ES_READONLY | win.WS_VSCROLL, 305, 449, 610, 121)
  open_button = win.create_child_id(dlg, "BUTTON", "Open Externally", 0, win.BS_PUSHBUTTON, 18, 584, 130, 32, ID_ASSET_OPEN)
  close_button = win.create_child_id(dlg, "BUTTON", "Close", 0, win.BS_PUSHBUTTON, 162, 584, 124, 32, ID_ASSET_CLOSE)
  play_button = win.create_child_id(dlg, "BUTTON", "Play Frames", 0, win.BS_PUSHBUTTON, 305, 584, 130, 32, ID_ASSET_PLAY)
  win.set_control_font(asset_list, font)
  win.set_control_font(text_control, font)
  win.set_control_font(info_control, font)
  win.set_control_font(open_button, font)
  win.set_control_font(close_button, font)
  win.set_control_font(play_button, font)
  for i = 0 to len(entries) - 1
    win.listbox_add(asset_list, entries[i].id + "  [" + entries[i].kind + "]")
  end for
  win.listbox_setsel(asset_list, 0)
  image_token = _start_images()
  state = _show_entry(dlg, entries, 0, image_control, text_control, info_control, 0, 0, image_token)
  playing = false
  frames = []
  frame_position = 0
  next_frame_ms = 0
  done = false
  while done == false and win.IsWindow(dlg)
    msg = bytes(48, 0)
    while win.PeekMessageW(msg, void, 0, 0, win.PM_REMOVE)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false
      if code == win.WM_QUIT then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN and win.msg_wparam_u32(msg) == win.VK_ESCAPE then
        done = true
        handled = true
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_ASSET_LIST and win.msg_command_notify(msg) == win.LBN_SELCHANGE then
          playing = false
          win.set_window_text(play_button, "Play Frames")
          index = win.listbox_getsel(asset_list)
          state = _show_entry(dlg, entries, index, image_control, text_control, info_control, state[0], state[1], image_token)
          handled = true
        else if cid == ID_ASSET_PLAY then
          if playing then
            playing = false
            win.set_window_text(play_button, "Play Frames")
          else
            frames = _frame_indices(entries, win.listbox_getsel(asset_list))
            if len(frames) > 0 then
              playing = true
              frame_position = 0
              next_frame_ms = 0
              win.set_window_text(play_button, "Pause Frames")
            end if
          end if
          handled = true
        else if cid == ID_ASSET_OPEN then
          index = win.listbox_getsel(asset_list)
          if index >= 0 and index < len(entries) and fs.exists(entries[index].path) then
            ShellExecuteW(dlg, "open", entries[index].path, void, void, win.SW_SHOW)
          end if
          handled = true
        else if cid == ID_ASSET_CLOSE then
          done = true
          handled = true
        end if
      end if
      if handled == false then
        win.TranslateMessage(msg)
        win.DispatchMessageW(msg)
      end if
    end while
    if playing and len(frames) > 0 and win.GetTickCount() >= next_frame_ms then
      index = frames[frame_position]
      win.listbox_setsel(asset_list, index)
      state = _show_entry(dlg, entries, index, image_control, text_control, info_control, state[0], state[1], image_token)
      frame_position = (frame_position + 1) % len(frames)
      next_frame_ms = win.GetTickCount() + 150
    end if
    if done == false then win.Sleep(15) end if
  end while
  win.SendMessageWPtr(image_control, win.STM_SETIMAGE, 0, 0)
  if state[0] != 0 then win.DeleteObject(state[0]) end if
  if state[1] != 0 and win.IsWindow(state[1]) then win.DestroyWindow(state[1]) end if
  if image_token != 0 then GdiplusShutdown(image_token) end if
  if win.IsWindow(dlg) then win.DestroyWindow(dlg) end if
  return true
end function

/// Open the native MiniPixels asset gallery from a generated catalog.
/// @param path Generated Catalog.tsv path.
/// @param font UI font from the main MiniIDE window.
function show_catalog(path, font)
  return show_entries(read_catalog(path), font)
end function

/// Preview one asset selected in the project tree.
/// @param path Source asset path.
/// @param font UI font from the main MiniIDE window.
function show_file(path, font)
  if fs.exists(path) == false then return false end if
  return show_entries([AssetEntry(path, "file", path, "Source asset")], font)
end function
