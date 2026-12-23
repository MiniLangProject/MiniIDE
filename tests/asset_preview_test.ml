// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

import "ui/asset_preview.ml" as preview
import "ui/desktop.ml" as desktop
import MiniGuiLib.minigui as gui

function main(args)
  if len(args) < 2 then return 1 end if
  entries = preview.read_catalog(args[0])
  if len(entries) != 4 then return 2 end if
  if entries[0].id != "player" or entries[1].id != "player / frame 0" or entries[2].id != "badge" then return 3 end if
  if entries[0].path != args[1] then return 4 end if
  frames = preview._frame_indices(entries, 0)
  if len(frames) != 1 or frames[0] != 1 then return 7 end if
  window = desktop.start()
  image = desktop.widget(window, "image", 0, "", void)
  loaded = gui.Control.setImageSource(desktop.control(image), args[1])
  desktop.dispose()
  if loaded == false then return 6 end if
  print "Asset preview tests OK"
  return 0
end function
