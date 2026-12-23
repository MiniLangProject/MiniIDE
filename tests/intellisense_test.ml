// SPDX-License-Identifier: Apache-2.0
import "lang/intellisense.ml" as hints
import "project/project.ml" as projects
import std.time as clock
import std.fs as fs

struct Example
  active_tab, open_texts, current_file, project
end struct

function main(args)
  if not hints.supports("modern.ml2") or hints.supports("README.md") then return 1 end if
  data = hints.decode("ERROR\t1\t5\tmissing semicolon\nINSERT\t1\t5\t;\nITEM\ts.tr\ts.trim\tfunction\nCALL\tArgument 1 | trim(s)\n")
  if len(data.errors) != 1 or len(data.items) != 1 then return 2 end if
  if hints.apply_fix("abcd\n", hints.fix_at(data, 1)) != "abcd;\n" then return 3 end if
  if hints.apply_fix("code", [1, 1, "import std.fs as fs;", "IMPORT"]) != "import std.fs as fs;\ncode" then return 4 end if
  base = "."
  if len(args) > 0 then
    base = args[0]
    fs.writeAllText(projects.path_join(base, "IntelliTest.mlproj"), "name=IntelliTest\nentry=example.ml2\nimportPath=.\n")
  end if
  project = projects.load_project(base)
  path = projects.path_join(project.root, "example.ml2")
  state = Example(0, ["int test() { return 3 }"], path, project)
  hints.tick(state, 1, 1, 1, "")
  hints.tick(state, 400, 1, 1, "")
  state.open_texts[0] = "import std.string as s;\nvoid test() {\n  s.tr\n}"
  for i = 1 to 200
    tick = hints.tick(state, 400 + i * 30, 3, 7, "s.trim")
    if tick[1] then
      r = tick[0].result
      if len(r.items) == 0 then return 5 end if
      if r.items[0].label != "s.trim" or r.doc == "" then return 6 end if
      hints.dispose()
      print "IntelliSense tests OK"
      return 0
    end if
    clock.sleep(30)
  end for
  hints.dispose()
  print "Timed out waiting for the compiler"
  return 7
end function
