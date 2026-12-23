// SPDX-License-Identifier: Apache-2.0
import "editor/session.ml" as session
import std.fs as fs
import std.string as s

struct State
  open_files, open_dirty, open_texts, open_saved_texts, current_file, debug_breakpoints
end struct

function main(args)
  if len(args) < 1 then return 99 end if
  path = fs.joinPath(args[0], "editor.ml2")
  fs.writeAllText(path, "old\r\n")
  ws = session.create(args[0])
  if ws.dir == "" then return 1 end if
  original = session.load(ws)
  fs.writeAllText(path + ".miniide.tmp", "unrelated")
  if not session.save(ws, path, "new\n", "old\n") then return 2 end if
  if fs.readAllText(path) != "new\r\n" or session.previous(ws, path) != "old\r\n" then return 3 end if
  if fs.readAllText(path + ".miniide.tmp") != "unrelated" then return 10 end if
  fs.writeAllText(path, "outside change")
  refused = try(session.save(ws, path, "my edits", "new\n"))
  if typeof(refused) != "error" or fs.readAllText(path) != "outside change" then return 4 end if
  state = State([path], [true], ["draft"], ["new\n"], path, ["editor.ml2:3"])
  ws.positions.set(path, 4)
  if not session.checkpoint(ws, state, false) then return 5 end if
  ws2 = session.create(args[0])
  restored = session.load(ws2)
  if len(restored[0]) != 1 or restored[1] != path or restored[2][0] != "editor.ml2:3" then return 6 end if
  if restored[0][0][2] != "draft" or restored[0][0][3] != "new\n" or ws2.positions.get(path) != 4 then return 7 end if
  if not session.checkpoint(ws2, state, true) then return 8 end if
  clean = session.load(ws2)
  if clean[0][0][2] != "" or clean[0][0][3] != "" then return 9 end if
  print "Editor recovery and save conflicts OK"
  return 0
end function
