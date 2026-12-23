// SPDX-License-Identifier: Apache-2.0
import "designer/form.ml" as form
import std.fs as fs
import std.json as json
import std.string as s
import "designer/catalog.ml" as catalog

function main(args)
  if len(args) < 1 then return 99 end if
  f = form.blank(args[0])
  if typeof(f) == "error" then print f.message; return 1 end if
  i = form.add(f, "Label", 20, 20)
  if i != 0 then return 2 end if
  if form.update(f, i, "helloLabel", "Hello, MiniGui!", [24, 24, 168, 32], "") != "" then return 3 end if
  i = form.add(f, "Button", 20, 70)
  if i != 1 then return 4 end if
  if form.update(f, i, "helloLabel", "", [24, 80, 148, 32], "") == "" then return 5 end if
  form.move(f, 1, 25, 82)
  rect = form.box(f, 1)
  if rect[0] != 24 or rect[1] != 84 then return 6 end if
  if form.resize(f, 100, 90) or f.width != 660 then return 19 end if
  if not form.resize(f, 640, 420) then return 20 end if
  form.size_control(f, 1, 177, 41)
  rect = form.box(f, 1)
  if rect[2] != 176 or rect[3] != 40 then return 21 end if
  free = form.vacant(f, "ListBox")
  if len(free) != 2 or free[1] < 124 then return 22 end if
  for each kind in form.types()
    if kind != "Button" and kind != "Label" then
      if form.add(f, kind, 256, 20 + (len(f.nodes)-2)*52) < 0 then return 7 end if
    end if
  end for
  msg = form.save(f, "sample")
  if msg != "" then print msg; return 8 end if
  d = form.parse(f.root, f.path, fs.readAllText(f.path))
  if len(d.nodes) != len(f.nodes) or form.text(d,0) != "Hello, MiniGui!" then return 9 end if
  if d.width != 640 or d.height != 420 or d.nodes[1].get("events").get("click") != "onButtonClick" then return 23 end if
  file = fs.joinPath(f.root, "sample.ml2")
  code = fs.readAllText(file)
  if form.save(form.blank(f.root), "sample") == "" then return 10 end if
  if fs.readAllText(file) != code then return 11 end if
  d.original = "stale"
  if form.save(d,"") == "" then return 12 end if
  if fs.readAllText(f.path) != f.original then return 24 end if
  if form.save(form.blank(f.root), "../escape") == "" then return 25 end if
  d.layout.set("type", "UnknownLayout")
  unsupported = try(form.parse(f.root, f.path, json.stringify(d.document)))
  if typeof(unsupported) != "error" then return 26 end if
  if len(args) > 1 then
    hello = form.parse(f.root, args[1], fs.readAllText(args[1]))
    if typeof(hello) == "error" then print hello.message; return 13 end if
    if not hello.stack or form.text(hello, 0) != "Welcome to MiniGui" then return 14 end if
    if form.update(hello, 0, "titleLabel", form.text(hello, 0), form.box(hello, 0), "") != "" then return 15 end if
    if hello.nodes[0].get("properties").get("text").get("$resource") != "headline" then return 16 end if
    if hello.nodes[2].get("events").get("click") != "onGreetButtonClick" then return 17 end if
    form.remove(hello, 2)
    if len(hello.layout.get("children")) != 3 then return 18 end if
  end if
  if len(catalog.types()) != 53 then return 27 end if
  tree = form.blank(args[0])
  if not form.resize(tree, 960, 640) then return 28 end if
  if form.add(tree, "Grid", 104, 120) != 0 then return 29 end if
  if not form.align(tree, 0, 1) or form.box(tree,0)[0] != 330 then return 30 end if
  if not form.enter(tree, 0) or not form.enter(tree, 0) then return 31 end if
  if tree.layout.get("type") != "Grid" or not tree.stack then return 32 end if
  if form.add(tree,"Button",0,0) != 0 or form.add(tree,"Button",0,0) != 1 then return 33 end if
  if form.box(tree,1)[0] <= form.box(tree,0)[0] or form.box(tree,1)[1] != 0 then return 34 end if
  if form.bind(tree.nodes[1],"textChanged","wrong") == "" then return 35 end if
  if form.bind(tree.nodes[1],"click","onSecond") != "" then return 36 end if
  if form.bind(tree.nodes[0],"click","") != "" or form.handler(tree.nodes[0],"click") != "" then return 37 end if
  if form.bind(tree.window, "resized", "onResize") != "" then return 38 end if
  if form.up(tree) != 0 or form.up(tree) != 0 then return 39 end if
  if form.add(tree,"Button",100,500) != 1 or tree.nodes[1].get("id") != "button3" then return 40 end if
  if form.save(tree,"nested") != "" then return 41 end if
  nested = fs.readAllText(fs.joinPath(args[0], "nested.ml2"))
  if s.indexOf(nested, "int onSecond(",0) < 0 or s.indexOf(nested, "int onResize(",0) < 0 then return 42 end if
  if form.stubs(tree, nested, true) != "" then return 43 end if
  if s.indexOf(form.stubs(tree, "", false), "function onResize(ui, event)",0) < 0 then return 44 end if
  other = form.parse(tree.root, tree.path, fs.readAllText(tree.path))
  if not form.enter(other,0) or not form.enter(other,0) or form.handler(other.nodes[1], "click") != "onSecond" then return 45 end if
  for each style in catalog.layouts()
    other.layout.set("type", style)
    if len(form.box(other, 1)) != 4 then return 46 end if
  end for
  print "Designer form tests OK"
  return 0
end function
