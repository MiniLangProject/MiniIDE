// SPDX-License-Identifier: Apache-2.0

import "../src/git/hash.ml" as hash
import std.bytes as by

function main(args)
  digest = hash.sha1(bytes("abc"))
  if typeof(digest) != "bytes" or by.toHex(digest) != "a9993e364706816aba3e25717850c26c9cd0d89d" then print "SHA-1 failed"; return 1 end if
  oid = hash.objectId("blob", bytes(0, 0), "sha1")
  if oid != "e69de29bb2d1d6434b8b29ae775ad8c2e48c5391" then print "Git blob ID failed: " + oid; return 1 end if
  print "Git hash tests OK"
  return 0
end function
