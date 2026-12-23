// SPDX-License-Identifier: Apache-2.0
//! Native integration test using real compiled debuggees and the IDE protocol.
import std.string as s
import std.fs as fs
import std.time as time
import std.json as json
import "debug/session.ml" as session
import "debug/gdb.ml" as gdb
import "debug/values.ml" as values
import "platform/child.ml" as child

function require(ok, message)
  if not ok then return error(7906,message) end if
end function

function expressions()
  locals = [["x",values.primitive(3)]]
  require(values.evaluate("x > 1 && !(x == 4)",locals)[1],"modern condition")
  require(not values.evaluate("false and unknown",locals)[1],"classic short circuit")
  require(values.evaluate("x * 3 + 2",locals)[1] == 11,"precedence")
  for each expr in ["print(x)", "x.__class__", "x := 1", "x ** 5000000", "\"x\" * 999999999", "[]","x/0"]
    require(typeof(try(values.evaluate(expr,locals))) == "error","Unsafe watch " + expr)
  end for
  symbols = gdb.locals("2^done,variables=[{name=\"x\",arg=\"1\",type=\"int\",value=\"41\"}]")
  require(values.evaluate("x + 1",symbols)[1] == 42,"MI locals")
end function

struct Stream
  job, text, control, name, offset,
end struct

function next(stream, prefix)
  start = time.ticks()
  while time.ticks()-start < 90000
    stream.text = stream.text + child.read(stream.job)
    pos = s.indexOf(stream.text,"\n",0)
    if pos < 0 then
      if child.status(stream.job) >= 0 then return error(7906,"Runner exited before " + prefix + " " + stream.text) end if
      time.sleep(20)
      continue
    end if
    line = s.trim(s.substr(stream.text,0,pos))
    stream.text = s.substr(stream.text,pos+1,len(stream.text))
    print line
    if s.startsWith(line,prefix) then return line end if
  end while
  return error(7906,"Timeout waiting for " + prefix)
end function

function resume(stream, cmd, expected, other=-1)
  if cmd != "" then session.write(stream.control,cmd) end if
  event = next(stream,"MINIIDE_DEBUG_BREAK")
  fields = s.split(event,"\t")
  line = toNumber(fields[3])-stream.offset
  require(fields[2] == stream.name and (line == expected or line == other),"Unexpected pause " + event)
  if expected == 2 then
    require(s.contains(fields[5],"main@"+stream.name) and s.contains(fields[5]," > add@"+stream.name),"Call stack " + event)
    if not s.contains(fields[5],":") then require(s.contains(event,"x=2"),"Missing argument " + event) end if
  end if
  if expected == 10 and not s.contains(fields[5],":") then require(s.contains(event,"z=3"),"Missing local " + event) end if
  return line
end function

function _runCase(root,runner,compiler,file,label,status)
  job = child.start(root,runner,["test",root,file,label,compiler])
  defer child.close(job)
  stream = Stream(job,"","","",0)
  next(stream,"MINIIDE_TEST_RESULT\t"+status)
  for i = 1 to 100
    if child.status(job) >= 0 then break end if
    time.sleep(30)
  end for
  require((child.status(job) == 0) == (status == "passed"),"Unexpected test case exit")
end function

function selected(root, runner, compiler, modern)
  name = "test.ml"
  session.ensure(root)
  source = "function testCase()\n  return true\nend function\nfunction testFail()\n  return false\nend function\nfunction main(args)\n  return 3\nend function\n"
  if modern then
    name = "test.ml2"
    source = "import \"helper.ml\" as helper;\nbool testCase() { return helper.answer() == 42; }\nint main(dynamic args) { return 3; }\n"
    session.write(root + "/helper.ml","package helper\nfunction answer()\n  return 42\nend function\n")
  end if
  file = root + "/" + name
  session.write(file,source)
  _runCase(root,runner,compiler,file,"testCase","passed")
  if not modern then _runCase(root,runner,compiler,file,"testFail","failed") end if
  require(fs.readAllText(file) == source,"Test source changed")
end function

function debug(root, runner, compiler, modern, mode)
  name = "main.ml"
  offset = 2
  source = "struct Pair
  left, items
end struct
function add(x as int)
  return x + 1
end function
function main(args)
  z = add(1)
  z = add(z)
  obj = Pair(z, [10, 20])
  print z
  return 0
end function
"
  if modern then
    name = "main.ml2"
    offset = 0
    source = "struct Pair { int left; dynamic items; }
int add(int x) {
  return x + 1;
}
int main(dynamic args) {
  int z = add(1);
  z = add(z);
  dynamic obj = Pair(z, [10, 20]);
  print(z);
  return 0;
}
"
  end if
  file = root + "/" + name
  dir = root + "/build/miniide-debug"
  session.ensure(dir)
  session.write(file,source)
  settings = root + "/debug.json"
  key1 = name + ":" + (9+offset)
  key2 = name + ":" + (10+offset)
  session.write(dir + "/breakpoints.txt","\n")
  watches = ["obj.items[1] + obj.left","len(obj.items)","unknown"]
  conditions = [[key1,"obj.left > 5"],[key2,"obj.items[1] == 20"]]
  native = mode == "native" or mode == "gdb"
  if native then conditions = [[key1,"false"]] end if
  session.write(settings,json.stringify([watches,conditions]))
  job = child.start(root,runner,[mode,root,file,compiler,"--settings",settings])
  defer child.close(job)
  stream = Stream(job,"",dir+"/control.txt",name,offset)
  if mode == "native" then next(stream,"MINIIDE_DEBUG_START\tnative-dwarf") end if
  if mode == "inspect" then next(stream,"MINIIDE_DEBUG_START\tnative-snapshots") end if
  first = resume(stream,"",5,6)
  if first == 5 then resume(stream,"step",6) end if
  resume(stream,"over",7)
  resume(stream,"step",2,3)
  resume(stream,"out",8,7)
  session.write(dir + "/breakpoints.txt","\n"+key1+"\n"+key2+"\n")
  resume(stream,"continue",10)
  inspect = dir + "/inspection.json"
  if not native then
    raw = fs.readAllText(inspect)
    rows = json.parse(raw)[0]
    require(rows[0][3] == "23" and rows[1][3] == "2" and rows[2][2] == "unavailable",raw)
    require(s.contains(raw,"[2,\"[1]\",\"int\",\"20\",-1]"),raw)
    session.write(settings,json.stringify([["obj.left * 10"],conditions]))
    for i = 1 to 100
      if s.contains(session.read(inspect),"\"30\"") then break end if
      time.sleep(30)
    end for
    require(s.contains(session.read(inspect),"\"30\""),"Live watch failed")
  end if
  session.write(stream.control,"continue")
  next(stream,"MINIIDE_DEBUG_EXIT\t0")
  for i = 1 to 100
    if child.status(job) >= 0 then break end if
    time.sleep(30)
  end for
  require(child.status(job) == 0 and not fs.exists(inspect),"Debugger cleanup failed")
end function

// MiniGui wrappers import source files back out of build/<target>/generated.
function wrapper(root,runner,compiler)
  session.ensure(root + "/build/linux/generated")
  entry = root + "/build/linux/generated/application.gui.ml"
  session.write(entry, "import \"../../../form.ml2\" as form\nfunction main(args)\n  return form.clicked()\nend function\n")
  session.write(root + "/form.ml2", "// Generated code-behind\npackage form;\nint clicked() {\n  int answer = 42;\n  return answer;\n}\n")
  job = child.start(root,runner,["probe",root,entry,compiler])
  defer child.close(job)
  stream = Stream(job,"",root+"/build/miniide-debug/control.txt","form.ml2",0)
  resume(stream,"",3)
  session.write(stream.control,"stop")
  next(stream,"MINIIDE_DEBUG_EXIT\t1")
end function

// Five independent lines, all copies of an unrolled loop, then a worker.
function locations(root,runner,compiler,mode)
  source = "function add(a)
  return a+1
end function
function worker()
  y = 41
  return add(y)
end function
function main(args)
  a = len(args)
  b = add(a)
  c = add(b)
  d = add(c)
  e = add(d)
  f = add(e)
  for i = 1 to 5
    f = add(f)
  end for
  task = Thread(worker)
  task.Start()
  task.Join()
  if task.Result() != 42 then return 3 end if
  return 0
end function
"
  session.ensure(root)
  file = root + "/routes.ml"
  dir = root + "/build/miniide-debug"
  session.write(file,source)
  job = child.start(root,runner,[mode,root,file,compiler])
  defer child.close(job)
  stream = Stream(job,"",dir+"/control.txt","routes.ml",0)
  resume(stream,"",8)
  session.write(dir+"/breakpoints.txt","routes.ml:10\nroutes.ml:11\nroutes.ml:12\nroutes.ml:13\nroutes.ml:14\nroutes.ml:16\n")
  for i = 10 to 14
    resume(stream,"continue",i)
  end for
  for i = 1 to 5
    resume(stream,"continue",16)
  end for
  session.write(dir+"/breakpoints.txt","routes.ml:5")
  resume(stream,"continue",5)
  resume(stream,"step",6)
  if mode == "inspect" then
    require(s.contains(session.read(dir+"/inspection.json"),"\"41\""),"Worker variable unavailable")
    session.write(stream.control,"stop")
    next(stream,"MINIIDE_DEBUG_EXIT\t1")
  else
    session.write(stream.control,"continue")
    next(stream,"MINIIDE_DEBUG_EXIT\t0")
  end if
  require(fs.readAllText(file) == source,"Native debugger changed the program source")
  print "Native breakpoint overflow, repeated locations and worker step OK"
end function

function main(args)
  require(len(args) >= 3, "Expected runner, compiler and scratch directory")
  expressions()
  locations(args[2]+"/locations",args[0],args[1],"native")
  locations(args[2]+"/snapshot-locations",args[0],args[1],"inspect")
  wrapper(args[2]+"/generated code",args[0],args[1])
  for each modern in [false,true]
    suffix = "classic"
    if modern then suffix = "modern" end if
    debug(args[2]+"/native-"+suffix,args[0],args[1],modern,"native")
    debug(args[2]+"/inspect-"+suffix,args[0],args[1],modern,"inspect")
    debug(args[2]+"/"+suffix,args[0],args[1],modern,"probe")
    selected(args[2]+"/test case "+suffix,args[0],args[1],modern)
  end for
  if len(args) > 3 and args[3] == "gdb" then
    debug(args[2]+"/gdb",args[0],args[1],true,"gdb")
    debug(args[2]+"/gdb-classic",args[0],args[1],false,"gdb")
  end if
  print "Native debugger, live watches and individual test cases OK"
  return 0
end function
