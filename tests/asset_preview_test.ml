// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

import "ui/asset_preview.ml" as preview
import "platform/win32.ml" as win

function main(args)
  if len(args) < 2 then return 1 end if
  entries = preview.read_catalog(args[0])
  if len(entries) != 4 then return 2 end if
  if entries[0].id != "player" or entries[1].id != "player / frame 0" or entries[2].id != "badge" then return 3 end if
  if entries[0].path != args[1] then return 4 end if
  frames = preview._frame_indices(entries, 0)
  if len(frames) != 1 or frames[0] != 1 then return 7 end if
  token = preview._start_images()
  if token == 0 then return 5 end if
  bitmap = preview._image_bitmap(args[1])
  if bitmap[0] == 0 or bitmap[1] != 1 or bitmap[2] != 1 then
    preview.GdiplusShutdown(token)
    return 6
  end if
  win.DeleteObject(bitmap[0])
  preview.GdiplusShutdown(token)
  print "Asset preview tests OK"
  return 0
end function
