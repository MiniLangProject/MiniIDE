// SPDX-License-Identifier: Apache-2.0
//! Native MiniIDE debug and selected-test runner. No command shell or interpreter.
import std.fs as fs
import std.path as path
import std.process as proc
import std.string as s
import std.json as json
import "debug/probe.ml" as probe
import "debug/session.ml" as session
import "debug/instrument.ml" as instrument
import "debug/gdb.ml" as gdb
import "debug/native.ml" as builtin
import "debug/snapshots.ml" as snapshots
#if TARGET_OS == "linux"
import "debug/trace.ml" as trace
#endif

/// @internal
struct Mirror
  root, dir, selected, test, layouts, files, probes,
end struct

/// Rebase MiniGui code-behind imports so the generated wrapper enters the probed mirror.
/// @internal
function _generated(text, name, mirror)
  lines = s.split(text,"\n")
  for i = 0 to len(lines)-1
    line = s.trim(lines[i])
    if not s.startsWith(line,"import \"") then continue end if
    finish = s.indexOf(line,"\"",8)
    if finish < 0 then continue end if
    target = session.slash(s.substr(line,8,finish-8))
    if path.isAbsolute(target) then
      target = session.relative(mirror.root,target)
    else
      parent = session.slash(path.directoryName(name))
      while s.startsWith(target,"../") and parent != ""
        parent = session.slash(path.directoryName(parent))
        target = s.substr(target,3,len(target))
      end while
      if parent != "" then target = parent + "/" + target end if
    end if
    if not path.isAbsolute(target) and not s.contains(target,"../") and fs.isFile(mirror.dir + "/" + target) then
      lines[i] = "import " + json.stringify(mirror.dir + "/" + target) + s.substr(line,finish+1,len(line))
    end if
  end for
  return s.join(lines,"\n")
end function

/// @internal
function _copy(mirror, prefix, depth)
  if depth > 64 then return error(7904,"Source directory nesting limit reached") end if
  for each name in fs.listDir(mirror.root + "/" + prefix)
    lower = s.toLowerAscii(name)
    if lower == "build" or lower == ".git" or lower == "dist" or lower == "docs" then continue end if
    file = prefix + name
    original = mirror.root + "/" + file
    if session.link(original) then continue end if
    if fs.isDir(original) then
      _copy(mirror,file+"/",depth+1)
      continue
    end if
    if not s.endsWith(lower,".ml") and not s.endsWith(lower,".ml2") then continue end if
    if s.endsWith(lower,".gui.ml") or not fs.isFile(original) then continue end if
    if lower == "miniide_debug_probe.ml" then return error(7904,"Reserved debug probe module name") end if
    mirror.files = mirror.files + 1
    if mirror.files > 2000 then return error(7904,"Project exceeds 2,000 sources") end if
    text = fs.readAllText(original)
    if mirror.test == "" or mirror.selected == file then
      result = try(instrument.prepare(text,file,mirror.test,mirror.layouts))
      if typeof(result) == "error" then
        if mirror.test != "" then return result end if
        print "MINIIDE_DEBUG_SKIP\t" + file + "\t" + result.message
      else
        text = result[0]
        mirror.probes = mirror.probes + result[1]
        mirror.layouts = result[2]
      end if
    end if
    session.ensure(mirror.dir + "/" + prefix)
    session.write(mirror.dir + "/" + file,text)
  end for
end function

/// @internal
function _harness(file, name)
  return "import " + json.stringify(file) + " as miniide_case
function main(args)
  result = miniide_case." + name + "()
  if typeof(result) == \"bool\" then
    if result then return 0 end if
    return 1
  end if
  if typeof(result) == \"int\" then return result end if
  if typeof(result) == \"error\" then print result; return 1 end if
  return 0
end function
"
end function

/// @internal
function _split(text)
  result = []
  word = ""
  quote = ""
  started = false
  i = 0
  while i < len(text)
    ch = text[i]
    if quote == "" and (ch == " " or ch == "\t") then
      if started then result = result + [word] end if
      word = ""
      started = false
    else
      started = true
      if ch == quote then
        quote = ""
      else if quote == "" and (ch == "\"" or ch == "'") then
        quote = ch
      else if ch == "\\" and quote != "'" and i+1 < len(text) and text[i+1] == "\"" then
        word = word + "\""
        i = i+1
      else
        word = word + ch
      end if
    end if
    i = i+1
  end while
  if quote != "" then return error(7904,"Unterminated argument quote") end if
  if started then result = result + [word] end if
  return result
end function

/// @internal
function _run(args)
#if TARGET_OS == "linux"
  if len(args) >= 2 and args[0] == "--trace-child" then return trace.launch(args) end if
#endif
  if len(args) < 4 then return error(7904,"Expected probe|native|inspect|gdb|test project entry [test-name] compiler") end if
  mode = args[0]
  symbols = mode == "native" or mode == "gdb"
  if mode != "probe" and mode != "inspect" and not symbols and mode != "test" then return error(7904,"Invalid runner mode") end if
  root = session.slash(args[1])
  entry = session.slash(args[2])
  file = session.relative(root,entry)
  if file == entry or s.contains(file,"../") or not fs.isFile(entry) then return error(7904,"Choose a source file inside the project") end if
  i = 3
  test = ""
  dir = root + "/build/miniide-debug"
  if mode == "test" then
    test = args[i]
    if test == "" then return error(7904,"Missing test name") end if
    i = i+1
    dir = root + "/build/miniide-test-cases"
  end if
  compiler = session.slash(args[i])
  if not fs.isFile(compiler) then return error(7904,"Missing compiler " + compiler) end if
  i = i+1
  includes = []
  settings = ""
  gdbPath = "gdb"
  userArgs = []
  flags = ["--no-object-pipeline","--keep-going","--max-errors","80"]
#if TARGET_OS == "linux"
  flags = flags + ["--target","linux-x64"]
#else
  flags = flags + ["--subsystem","console"]
  gdbPath = "gdb.exe"
#endif
  while i < len(args)
    opt = args[i]
    i = i+1
    if opt == "--pdb" then flags = flags + ["--pdb"]; continue end if
    if i == len(args) then return error(7904,"Missing value for " + opt) end if
    value = args[i]
    if opt == "--settings" then settings = value
    else if opt == "--include" then includes = includes + [session.slash(value)]
    else if opt == "--gdb" then gdbPath = value
    else if opt == "--arg" then userArgs = userArgs + [value]
    else if opt == "--run-args" then userArgs = userArgs + _split(value)
    else return error(7904,"Unknown argument " + opt)
    end if
    i = i+1
  end while
  state = session.create(root,dir,settings)
  defer session.clear(state)
  output = dir + "/debug"
  compilerRoot = path.directoryName(path.directoryName(compiler))
  dirs = []
  if symbols then
    output = dir + "/native"
    flags = flags + ["--debug-info"]
    print "MINIIDE_DEBUG_BUILD\tnative DWARF source symbols"
  else
    mirror = Mirror(root,dir + "/mirror",file,test,[],0,0)
    session.ensure(mirror.dir)
    _copy(mirror,"",0)
    if s.endsWith(file,".gui.ml") then
      generated = _generated(fs.readAllText(entry),file,mirror)
      session.ensure(path.directoryName(mirror.dir + "/" + file))
      session.write(mirror.dir + "/" + file,generated)
    end if
    entry = mirror.dir + "/" + file
    if not fs.isFile(entry) then return error(7904,"Source unavailable in the debug mirror") end if
    dirs = ["-I",mirror.dir]
    if mode == "probe" or mode == "inspect" then
      if mode == "inspect" then
        flags = flags + ["--debug-info"]
        output = dir + "/native-locals"
      end if
      session.write(mirror.dir + "/miniide_debug_probe.ml",probe.source(dir,mirror.layouts,mode == "inspect"))
      session.write(dir + "/probe-control.txt","step")
      session.write(dir + "/event.txt","")
      print "MINIIDE_DEBUG_BUILD\t" + mirror.files + " files\t" + mirror.probes + " probes"
      if mirror.probes == 0 then return error(7904,"No executable lines found") end if
    else
      output = dir + "/selected_test"
      entry = dir + "/selected_test.ml"
      session.write(entry,_harness(file,test))
    end if
  end if
#if TARGET_OS == "windows"
  output = output + ".exe"
#endif
  dirs = dirs + ["-I",compilerRoot]
  for each include in includes
    target = include
    if not symbols then
      if target == root then continue end if
      if s.startsWith(target,root+"/") then target = dir + "/mirror/" + session.relative(root,target) end if
    end if
    if fs.isDir(target) then dirs = dirs + ["-I",target] end if
  end for
  compiled = session.execute(state,compiler,[entry,output] + dirs + flags,false)
  if compiled != 0 then
    if mode == "test" then print "MINIIDE_TEST_RESULT\tcompile-error\t" + args[2] + "\t" + test end if
    return compiled
  end if
  result = 1
  if mode == "native" then
    result = builtin.run(state,output,userArgs)
  else if mode == "inspect" then
    result = snapshots.run(state,output,userArgs)
  else if mode == "gdb" then
    result = gdb.run(state,gdbPath,output,userArgs)
  else
    result = session.execute(state,output,userArgs,mode == "probe")
  end if
  if mode == "test" then
    label = "failed"
    if result == 0 then label = "passed" end if
    print "MINIIDE_TEST_RESULT\t" + label + "\t" + args[2] + "\t" + test + "\t" + result
  else
    print "MINIIDE_DEBUG_EXIT\t" + result
  end if
  return result
end function

/// @internal
function main(args)
  result = try(_run(args))
  if typeof(result) == "error" then
    if len(args) > 3 and args[0] == "test" then
      print "MINIIDE_TEST_RESULT\tsetup-error\t" + args[2] + "\t" + args[3] + "\t" + result.message
    else
      print "MINIIDE_DEBUG_ERROR\t" + result.message
    end if
    return 2
  end if
  return result
end function
