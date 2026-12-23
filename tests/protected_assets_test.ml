// SPDX-License-Identifier: Apache-2.0
//! Compiled against a freshly generated test loader and its public key.
import generated.assets as assets
import generated.asset_security as security
import minipixels.assets.pack as packs
import minipixels.assets.text as translations
import std.fs as fs
import std.bytes as by

function main(args)
  pack = assets.assetPack()
  if not pack.isProtected then return 1 end if
  badge = packs.loadPngAt(pack,packs.find(pack,"badge"))
  if badge.width != 4 or badge.height != 4 then return 2 end if
  catalog = translations.load(pack,"strings","en")
  if catalog.get("hello") != "Hello" then return 3 end if
  stream = packs.getBytes(pack,"streamed")
  if not by.equals(stream,fs.readAllBytes(args[0])) then return 4 end if
  packs.close(pack)
  print "MPX3 generated loader, sprite, localization and chunked audio OK"
  return 0
end function
