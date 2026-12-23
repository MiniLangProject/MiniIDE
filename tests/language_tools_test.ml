// SPDX-License-Identifier: Apache-2.0
//! Native regression tests covering compiler analysis and transformation previews.
import std.fs as fs
import std.string as s
import "lang/analysis.ml" as a
import "lang/queries.ml" as q
import "lang/refactoring.ml" as rf

function check(ok, label)
  if not ok then return error(7612,label) end if
end function

function contains(rows,kind,value)
  for each row in rows
    if row[0] != kind then continue end if
    for each item in row
      if typeof(item)=="string" and s.contains(item,value) then return true end if
    end for
  end for
  return false
end function

function run(root, file, text, needle, mode, name, buffers = void)
  path = a.absolute(root,file)
  if buffers is void then buffers = [] end if
  i = s.indexOf(text,needle,0)
  if needle == "" then i = 0 end if
  start = a.units(a.part(text,0,i),rf.UTF16)
  sel = [start,start+len(needle)]
  result = try(rf.propose(["refactor",root,path,mode,name,sel,[],[[path,text]]+buffers,["."]]))
  if typeof(result)=="error" then
    print mode + " " + name + " rejected: " + result.message
    return []
  end if
  check(result[0] and s.contains(result[3],"@@"),"Expected preview")
  return result[2]
end function

function main(args)
  root = a.absolute(".",args[0])
  sdk = args[1]
  path = a.absolute(root,"app.ml2")
  util = a.absolute(root,"maths.ml")
  lib = "/// Combine two values.\nfunction combine(a as int, b as int)\n return a + b\nend function\n"
  fs.writeAllText(util,lib)
  header = "import \"maths.ml\" as calc;\n"
  code = header+"int main() { return calc.combine(calc.combine(1,2), 3); }"
  d = a.parse(path,code)
  rows = q.analyze(d,s.indexOf(code,"3)",0),"calc.combine",[root,sdk])
  check(contains(rows,"CALL","Argument 2  |  combine(a as int, b as int)"),"Signature and nested arguments")
  check(contains(rows,"HOVER","Combine two values."),"Imported hover")
  code = "struct Leaf {\n int count;\n}\nstruct Node { Leaf item; }\nint read(Node n) {\n return n.item.;\n}"
  d = a.parse(path,code)
  rows = q.analyze(d,s.indexOf(code,".;",0)+1,"",[root,sdk])
  check(contains(rows,"ITEM","n.item.count"),"Modern receiver completion")
  code = "struct Point { int width; int height; }\nint read(Point x) {\n  x."
  rows = q.analyze(a.parse(path,code),len(code),"",[root,sdk])
  check(contains(rows,"ITEM","x.height"),"Modern incomplete function")
  code = "struct Point\n  value as int\nend struct\nfunction read()\n  x = Point(0)\n  x."
  rows = q.analyze(a.parse(util,code),len(code),"",[root,sdk])
  check(contains(rows,"ITEM","x.value"),"Classic incomplete function")
  code = "struct Point { int width; }\nvoid first(Point x) {}\nvoid second() { x."
  rows = q.analyze(a.parse(path,code),len(code),"",[root,sdk])
  check(not contains(rows,"ITEM","x.width"),"Ignore declarations from other functions")
  code = "struct Leaf\n  value as int\nend struct\nstruct Node\n  next as Leaf\nend struct\nfunction inspect(node as Node)\n  child = node.next\n  print child.value\nend function\n"
  d = a.parse(util,code)
  rows = q.members(d,a.position(code,9,1,false),"node.next",[root,sdk])
  check(rows[0][1] == "Leaf" and rows[1][1]=="value" and rows[1][5]==2,"Classic semantic definition")
  rows = q.members(d,a.position(code,9,1,false),"child",[root,sdk])
  check(rows[0][1] == "Leaf" and rows[1][1]=="value","Inferred local receiver")
  d = a.parse(util,"function test()\n print (;\nend function")
  rows = q.diagnostics(d)
  check(rows[0][1]==2 and rows[0][2]==9,"Classic diagnostics")
  code = "import std.string as s;\nvoid test() {\n  s.tr\n}"
  rows = q.analyze(a.parse(path,code),s.indexOf(code,"s.tr",0)+4,"s.trim",[root,sdk])
  check(contains(rows,"ITEM","s.trim") and contains(rows,"HOVER","trim"),"Library completion")
  code = "int test() {\n int x = 1 // comment\n return x;\n}"
  rows = q.diagnostics(a.parse(path,code))
  check(rows[0][0]=="INSERT" and rows[0][1]==2 and rows[0][2]==11,"Fix before comment")
  code = "package demo;\nint test() {\n return maths.combine(1,2);\n}"
  rows = q.analyze(a.parse(path,code),s.indexOf(code,"combine",0),"",[root,sdk])
  check(contains(rows,"IMPORT","import \"maths.ml\" as maths;"),"Import suggestion")
  print "Native language queries OK"

  code = header+"int main(dynamic args) {\n  print(calc.combine(1,2)); // combine\n  return 0;\n}"
  patches = run(root,"app.ml2",code,"combine","rename","sum",[[util,lib]])
  check(len(patches)==2 and s.contains(patches[0][2],"calc.sum(1,2)); // combine"),"Rename imported function")
  check(s.contains(patches[1][2],"function sum("),"Rename declaration")
  form = "{\"codeBehind\":\"app.ml2\",\"windows\":[{\"events\":{\"load\":\"onAdd\"},\"properties\":{\"text\":\"onAdd\"}}]}"
  patches = run(root,"app.ml2","int onAdd(dynamic ui, dynamic event) { return 0; }\n","onAdd","rename","onNew",[[a.absolute(root,"app.mson"),form]])
  check(len(patches)==2 and s.contains(patches[1][2],"\"load\":\"onNew\"") and s.contains(patches[1][2],"\"text\":\"onAdd\""),"MSON event only")
  code = "// 😀\nfunction f(n)\n  x = n-1\n  return x\nend function\nfunction g(x)\n  return x\nend function\n"
  patches = run(root,"a.ml",code,"x =","rename","count")
  check(len(patches)==1 and s.contains(patches[0][2],"return count") and s.contains(patches[0][2],"function g(x)"),"Local binding")
  code = header+"int main(dynamic args) { int a = 1; return calc.combine(a: a, b: 2); }"
  patches = run(root,"app.ml2",code,"a:","rename","count",[[util,lib]])
  check(len(patches)==2 and s.contains(patches[0][2],"count: a") and s.contains(patches[1][2],"combine(count as int"),"Named arguments")
  code = "struct Math {\n    int add(int x) {\n        return x + 1;\n    }\n}\nint main(dynamic args) {\n    Math m = Math();\n    print(m.add(41));\n    return 0;\n}\n"
  patches = run(root,"app.ml2",code,"add","rename","nextValue")
  check(len(patches)==1 and patches[0][2]==s.replaceAll(code,"add","nextValue"),"Rename method")
  patches = run(root,"app.ml2",code,"x + 1","function","increment")
  check(len(patches)==1 and s.contains(patches[0][2],"return this.increment(x);"),"Extract method")
  fs.writeAllText(a.absolute(root,"method.ml2"),patches[0][2])
  code = "int main(dynamic args) {\n    int n = 20;\n    int x = n + 1;\n    int y = x * 2;\n    print(y);\n    return 0;\n}\n"
  patches = run(root,"app.ml2",code,"int x = n + 1;\n    int y = x * 2;","function","amount")
  check(len(patches)==1 and s.contains(patches[0][2],"int y = amount(n);") and s.contains(patches[0][2],"return y;"),"Statement result")
  fs.writeAllText(a.absolute(root,"block.ml2"),patches[0][2])
  for each pair in [["classic.ml","function main(args)\n  a = 41\n  print a + 1\n  return 0\nend function\n"],["modern.ml2","int main(dynamic args) {\n    int a = 41;\n    print(a + 1);\n    return 0;\n}\n"]]
    patches = run(root,pair[0],pair[1],"a + 1","variable","result")
    check(len(patches)==1 and s.contains(patches[0][2],"result = a + 1"),"Extract expression")
    patches = run(root,pair[0],patches[0][2],"a + 1","function","nextValue")
    check(len(patches)==1 and s.contains(patches[0][2],"result = nextValue(a)"),"Extract routine")
    fs.writeAllText(a.absolute(root,pair[0]),patches[0][2])
  end for
  code = "import \"b.ml\" as beta; // keep\nimport alpha as a;\nimport alpha as a;\n// separate group\nimport a0;\n"
  patches = run(root,"app.ml2",code,"","imports","")
  check(len(patches)==1 and patches[0][2]=="import alpha as a;\nimport \"b.ml\" as beta; // keep\n// separate group\nimport a0;\n","Organize imports")
  code = "int main(dynamic args) {\n    int n = 20;\n    int x = n + 1 * 2;\n    print(x + n);\n    return 0;\n}\n"
  for each task in [["rename","n =","x"],["rename","n =","function"],["variable","n + 1","partial"],["variable","print","call"],["function","int n = 20;\n    int x = n + 1 * 2;","several"],["function","return 0;","returning"]]
    check(len(run(root,"app.ml2",code,task[1],task[0],task[2]))==0,"Unsafe extraction accepted")
  end for
  print "Native refactoring OK"
  return 0
end function
