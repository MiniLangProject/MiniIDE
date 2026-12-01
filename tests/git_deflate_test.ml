// SPDX-License-Identifier: Apache-2.0

import "../src/git/deflate.ml" as deflate
import std.bytes as by

function main(args)
  raw = bytes("native MiniLang Git")
  encoded = deflate.encodeStored(raw)
  if typeof(encoded) != "bytes" then print "encode failed"; return 1 end if
  decoded = deflate.inflateZlib(encoded, len(raw))
  if typeof(decoded) != "bytes" or by.toHex(decoded) != by.toHex(raw) then print "roundtrip failed"; return 1 end if
  empty = deflate.inflateZlib(deflate.encodeStored(bytes(0, 0)), 0)
  if typeof(empty) != "bytes" or len(empty) != 0 then print "empty roundtrip failed"; return 1 end if
  standard = by.fromHex("789ccb4b2cc92c4b55f0cdcccbf449cc4b5770cf2cc91b6e42008b6753b9")
  decoded = deflate.inflateZlib(standard, 228)
  if typeof(decoded) != "bytes" or len(decoded) != 228 then print "standard zlib failed"; return 1 end if
  packed = by.fromHex("cb4b2cc92c4b55f0cdcccbf449cc4b5770cf2cc91b6e4200")
  raw_result = deflate.inflateRaw(packed, 0, 228)
  if typeof(raw_result) != "array" or raw_result[1] != len(packed) then print "raw Deflate failed"; return 1 end if
  dense = by.fromHex("789cedc1010d000000c2a06cef5fca1e0e28000000e0dd00ffad103d")
  expanded = deflate.inflateZlibAuto(dense, 8192)
  if typeof(expanded) != "bytes" or len(expanded) != 4096 or expanded[0] != 65 or expanded[4095] != 65 then print "high-ratio zlib failed"; return 1 end if
  print "Git Deflate tests OK"
  return 0
end function
