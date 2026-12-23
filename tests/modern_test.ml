// SPDX-License-Identifier: Apache-2.0
import "lang/syntax.ml" as syntax
import "lang/symbols.ml" as symbols
import "lang/index.ml" as index
import "lang/service.ml" as service
import "project/project.ml" as model
import "project/templates.ml" as templates
import std.fs as fs
import std.string as s

function main(args)
  if len(args) < 1 then return 99 end if
  root = templates.create_standard_project(args[0], "MixedMiniLang", "console", true)
  p = model.load_project(root)
  if not model.is_modern(p.entry) or not model.is_modern(p.test_entry) or not model.is_source("Upper.ML2") then return 1 end if
  if not fs.exists(model.project_entry_path(p)) then return 2 end if
  if not service._is_test_path("sample_test.ml2") then return 3 end if
  code = "package demo;\n/* class Fake {} */\nclass Screen {\n    string title;\n    int size(int n) { string text = \"}\"; return n; }\n}\nint testSize() { return 1; }\n"
  list = symbols._scan_source("src/view.ml2", code, [])
  for each name in ["Screen", "Screen.title", "Screen.size", "testSize"]
    if not symbols._has_symbol(list, name) then print "missing: " + name; return 4 end if
  end for
  if symbols._has_symbol(list, "Fake") then return 5 end if
  vars = symbols.variable_previews(code, true)
  if len(vars) < 3 then return 6 end if
  tokens = syntax.line_segments("dynamic @new = null; foreach (i in 0..=4) {}", true)
  if tokens[0].kind != "keyword" or tokens[2].kind != "ident" or tokens[2].text != "@new" then return 7 end if
  if syntax.line_segments("dynamic")[0].kind == "keyword" then return 8 end if
  file = model.path_join(root, "src/view.ml2")
  fs.writeAllText(file, code)
  entry = model.project_entry_path(p)
  refs = index._scan_imports(root, entry, ["src"], "import view as ui;")
  if len(refs) != 1 or refs[0].alias != "ui" or refs[0].resolved == false then return 9 end if
  fs.writeAllText(model.path_join(root, "src/view.ml"), "package view\n")
  refs = index._scan_imports(root, entry, ["src"], "import view;\nimport \"view.ml2\" as ui;")
  if refs[0].resolved or not refs[0].ambiguous or not refs[1].resolved then return 10 end if
  fs.writeAllText(model.path_join(root, "tests/view.ml2"), code)
  refs = index._scan_imports(root, entry, ["src", "tests"], "import \"view.ml2\" as ui;")
  if len(refs) != 1 or not refs[0].ambiguous then return 11 end if
  print "Modern source and mixed imports OK"
  return 0
end function
