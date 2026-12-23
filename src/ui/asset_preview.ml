// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

//! Native MiniPixels asset gallery and media preview for MiniIDE.
package ui.asset_preview

import std.fs as fs
import std.string as s
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

import MiniGuiLib.minigui as gui
import "ui/desktop.ml" as desktop

#if TARGET_OS == "windows"
/// Create a child media player with native playback controls.
/// @param parent Parent gallery window.
/// @param instance Module instance or null.
/// @param style Window and media style flags.
/// @param path Media source path.
/// @returns Native media window handle.
extern function MCIWndCreateW(parent as ptr, instance as ptr, style as u32, path as wstr) from "msvfw32.dll" symbol "MCIWndCreateW" returns ptr
#endif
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

/// Replace the visible asset and release the previous preview resources.
/// @param dlg Gallery window.
/// @param entries Catalog entries.
/// @param index Selected entry index.
/// @param image_control Native bitmap control.
/// @param text_control Native text control.
/// @param info_control Native details control.
/// @param old_media Previous media control.
function _show_entry(dlg, entries, index, image_control, text_control, info_control, old_media)
#if TARGET_OS == "windows"
  if old_media != 0 and win.is_alive(old_media) then win.DestroyWindow(old_media) end if
#endif
  desktop.visible(image_control, false)
  desktop.visible(text_control, false)
  if index < 0 or index >= len(entries) then return 0 end if
  entry = entries[index]
  win.set_window_text(info_control, entry.id + "  ·  " + entry.kind + "\r\n" + entry.path + "\r\n" + entry.detail)
  path = entry.path
  if path == "" or fs.exists(path) == false then
    win.set_window_text(text_control, "No source preview is available for this asset.")
    desktop.visible(text_control, true)
    return 0
  end if
  if _is_image(path) then
    if gui.Control.setImageSource(desktop.control(image_control), path) then
      desktop.visible(image_control, true)
      return 0
    end if
    win.set_window_text(text_control, "MiniGui could not decode this image. Use Open Externally below.")
    desktop.visible(text_control, true)
    return 0
  end if
  if _is_media(path) then
#if TARGET_OS == "linux"
    win.set_window_text(text_control, "Use Open Externally to play this media with your desktop player.")
#else
    media = MCIWndCreateW(dlg, void, win.WS_CHILD | win.WS_VISIBLE | 0x4000 | 0x0001 | 0x0004, path)
    if media != 0 then
      // MCIWnd can create its child window even when no decoder opens the file.
      if win.SendMessageWPtr(media, 0x0400 + 100, 0, 0) != 0 then
        win.MoveWindow(media, 305, 42, 610, 390, true)
        return media
      end if
      win.DestroyWindow(media)
    end if
    win.set_window_text(text_control, "Windows could not open this media format in the embedded player. Use Open Externally below.")
#endif
  else
    content = try(fs.readAllText(path))
    if typeof(content) == "string" then
      if len(content) > 16000 then content = s.substr(content, 0, 16000) + "\r\n…" end if
      win.set_window_text(text_control, content)
    else
      win.set_window_text(text_control, "A text preview is unavailable for this file.")
    end if
  end if
  desktop.visible(text_control, true)
  return 0
end function

/// Open the native gallery for generated catalog entries.
/// @param entries Catalog entries to show.
/// @param font UI font from the main MiniIDE window.
function show_entries(entries, font)
  if typeof(entries) != "array" or len(entries) == 0 then return false end if
  dlg = desktop.dialog("MiniPixels Asset Preview", 950, 640)
  if dlg is void then return false end if
  asset_list = desktop.widget(dlg, "gallery", ID_ASSET_LIST, "", font, 18, 42, 268, 528)
  image_control = desktop.widget(dlg, "image", 0, "", void, 305, 42, 610, 390)
  text_control = desktop.widget(dlg, "output", 0, "", font, 305, 42, 610, 390)
  info_control = desktop.widget(dlg, "output", 0, "", font, 305, 449, 610, 121)
  desktop.widget(dlg, "button", ID_ASSET_OPEN, "Open Externally", font, 18, 584, 130, 32)
  desktop.widget(dlg, "button", ID_ASSET_CLOSE, "Close", font, 162, 584, 124, 32)
  play_button = desktop.widget(dlg, "button", ID_ASSET_PLAY, "Play Frames", font, 305, 584, 130, 32)
  for i = 0 to len(entries) - 1
    win.listbox_add(asset_list, entries[i].id + "  [" + entries[i].kind + "]")
  end for
  win.listbox_setsel(asset_list, 0)
  desktop.show(dlg)
  media = _show_entry(dlg, entries, 0, image_control, text_control, info_control, 0)
  playing = false
  frames = []
  frame_position = 0
  next_frame_ms = 0
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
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
          media = _show_entry(dlg, entries, index, image_control, text_control, info_control, media)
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
            win.open_external(dlg, entries[index].path)
          end if
          handled = true
        else if cid == ID_ASSET_CLOSE then
          done = true
          handled = true
        end if
      end if
      if handled == false then
        win.dispatch_event(msg)
      end if
    end while
    if playing and len(frames) > 0 and win.ticks_ms() >= next_frame_ms then
      index = frames[frame_position]
      win.listbox_setsel(asset_list, index)
      media = _show_entry(dlg, entries, index, image_control, text_control, info_control, media)
      frame_position = (frame_position + 1) % len(frames)
      next_frame_ms = win.ticks_ms() + 150
    end if
    if done == false then win.sleep_ms(15) end if
  end while
#if TARGET_OS == "windows"
  if media != 0 and win.is_alive(media) then win.DestroyWindow(media) end if
#endif
  desktop.finishDialog(dlg)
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
