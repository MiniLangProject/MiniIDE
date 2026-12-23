// SPDX-License-Identifier: Apache-2.0
//! Debugger protocol, snapshots and process lifecycle shared by both backends.
package debug.session
import std.fs as fs
import std.path as path
import std.string as s
import std.time as time
import std.json as json
import "platform/child.ml" as child
import "debug/values.ml" as values

#if TARGET_OS == "linux"
/// @internal
extern function mkdir(name as cstr, mode as int) from "libc.so.6" returns i32
/// @internal
extern function g_file_test(name as cstr, flags as int) from "libglib-2.0.so.0" returns bool
#else
/// @internal
extern function CreateDirectoryW(name as wstr, attrs as ptr) from "kernel32.dll" returns bool
/// @internal
extern function GetFileAttributesW(name as wstr) from "kernel32.dll" returns u32
#endif

/// @internal
struct State
  root, dir, settings, control, inspection, breaks, sequence,
end struct

/// @internal
function slash(name)
  return s.replaceAll(name, "\\", "/")
end function

/// @internal
function relative(root, name)
  if s.startsWith(name,root+"/") then return s.substr(name,len(root)+1,len(name)) end if
  return name
end function

/// @internal
function link(name)
#if TARGET_OS == "linux"
  return g_file_test(name, 2)
#else
  flags = GetFileAttributesW(name)
  return flags != 0xffffffff and (flags & 1024) != 0
#endif
end function

/// @internal
function ensure(name)
  if name == "" or name == "." then return end if
  if link(name) then return error(7903,"Refusing linked directory " + name) end if
  if fs.isDir(name) then return end if
  parent = path.directoryName(name)
  if parent != name then ensure(parent) end if
#if TARGET_OS == "linux"
  mkdir(name,448)
#else
  CreateDirectoryW(name,void)
#endif
  if not fs.isDir(name) then return error(7903,"Could not create " + name) end if
end function

/// @internal
function write(name, text)
  if link(name) then return error(7903,"Refusing linked file " + name) end if
  for i = 1 to 20
    saved = try(fs.writeAllText(name,text))
    if saved == true then return end if
    time.sleep(5)
  end for
  return error(7903,"Could not update " + name)
end function

/// @internal
function read(name)
  value = try(fs.readAllText(name))
  if typeof(value) != "string" then return "" end if
  return value
end function

/// @internal
function create(root, dir, settings)
  ensure(root + "/build")
  ensure(dir)
  if settings == "" then settings = dir + "/settings.json" end if
  state = State(root,dir,settings,dir + "/control.txt",dir + "/inspection.json",dir + "/breakpoints.txt",0)
  fs.delete(state.inspection)
  if not fs.exists(state.breaks) then write(state.breaks,"\n") end if
  write(state.control,"running")
  return state
end function

/// @internal
function clear(state)
  fs.delete(state.inspection)
end function

/// @internal
function pause(state, job, key, file, line, fn, stack, locals, stepping, note)
  config = values.settings(state.settings)
  check = values.condition(config,key,locals)
  if not stepping and not check[0] then return "skip" end if
  if check[1] != "" then note = check[1] + " " + note end if
  watched = values.refresh(state.inspection,config,locals,note,"")
  write(state.control,"paused")
  state.sequence = state.sequence + 1
  print "MINIIDE_DEBUG_BREAK\t" + state.sequence + "\t" + file + "\t" + line + "\t" + fn + "\t" + stack + "\t" + values.details(locals,note)
  // The native debugger owns all child wait events, including worker stops.
  while job is void or child.status(job) < 0
    cmd = s.trim(read(state.control))
    if cmd == "stop" then return "stop" end if
    if cmd == "over" or cmd == "out" or cmd == "step" or cmd == "continue" then
      clear(state)
      write(state.control,"running")
      return cmd
    end if
    time.sleep(35)
    watched = values.refresh(state.inspection,values.settings(state.settings),locals,note,watched)
  end while
  return "stop"
end function

/// @internal
function drain(job)
  data = child.read(job)
  if data == "" then return false end if
  if s.endsWith(data,"\n") then data = s.substr(data,0,len(data)-1) end if
  print data
  return true
end function

/// @internal
function execute(state, exe, args, monitor)
  job = child.start(state.root,exe,args,true)
  defer child.close(job)
  if monitor then print "MINIIDE_DEBUG_START\tprobe" end if
  probe = state.dir + "/probe-control.txt"
  event = state.dir + "/event.txt"
  while child.status(job) < 0
    active = drain(job)
    if read(state.control) == "stop" then return 1 end if
    if monitor and read(probe) == "paused" then
      data = json.tryParse(read(event))
      if typeof(data) == "array" and len(data) == 6 then
        write(event,"")
        action = pause(state,job,data[0]+":"+data[1],data[0],data[1],data[2],data[3],data[4],data[5],"")
        if action == "stop" then return 1 end if
        write(probe,action)
      end if
    end if
    if not active then time.sleep(20) end if
  end while
  while drain(job)
  end while
  return child.status(job)
end function
