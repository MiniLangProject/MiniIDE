// SPDX-License-Identifier: Apache-2.0

import "../src/diagnostics/logging.ml" as diag
import std.fs as fs
import std.string as s

function main(args)
  if len(args) < 1 then return 2 end if
  path = diag.configure(args[0])
  if not diag.append(path, "INFO", "test", "first event") then return 1 end if
  if not diag.append(path, "ERROR", "test", "second\nline") then return 1 end if
  content = diag.recent(path)
  if s.indexOf(content, "[INFO] [test] first event", 0) < 0 then return 1 end if
  if s.indexOf(content, "[ERROR] [test] second line", 0) < 0 then return 1 end if
  err = try(error(42, "expected failure"))
  if s.indexOf(diag.errorText(err), "code=42 expected failure", 0) < 0 then return 1 end if
  if fs.writeAllText(path, s.repeat("x", 2097153)) != true then return 1 end if
  if not diag.append(path, "WARN", "test", "after rotation") then return 1 end if
  if not fs.isFile(path + ".1") then return 1 end if
  if s.indexOf(diag.recent(path), "[WARN] [test] after rotation", 0) < 0 then return 1 end if
  print "Logging tests OK"
  return 0
end function
