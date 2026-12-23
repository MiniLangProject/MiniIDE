// SPDX-License-Identifier: Apache-2.0
//! Built-in x64 source debugger for the compiler's DWARF 2 records.
package debug.native
import std.string as s
import "debug/session.ml" as session
import "debug/dwarf.ml" as dw
import "debug/trace.ml" as trace

/// Walk caller return addresses via the compiler's canonical frame offsets.
/// @internal
function _stack(image,t,row)
  result = ""
  sp = t.sp
  pc = t.pc
  for i = 1 to 64
    if typeof(row) != "struct" or row.fn.limit <= pc then break end if
    if result != "" then result = " > " + result end if
    result = row.fn.name+"@"+row.file+":"+row.line+result
    size = row.fn.size
    if pc < row.fn.prologue then size = 8 end if
    if size < 8 or size > 16777216 then break end if
    sp = sp + size
    pc = trace.returnPC(t,sp-8) - 1
    if pc < image.low or pc >= image.high then break end if
    row = dw.find(image.rows,pc)
  end for
  return result
end function

/// @internal
function _key(row)
  return row.file+":"+row.line
end function

/// @internal
function _breakpoints(state,image)
  wanted = s.replaceAll(session.slash(session.read(state.breaks)),"\r","")
  sites = []
  for each key in s.split(wanted,"\n")
    if s.trim(key) == "" then continue end if
    matched = false
    for each row in image.rows
      if key != _key(row) then continue end if
      matched = true
      if not _has(sites,row.pc) then
        if len(sites) >= 4 then
          print "MINIIDE_DEBUG_SKIP\t"+key+"\tFour x64 hardware breakpoints in use. Use Start Debugging for more."
        else
          sites = sites + [row.pc]
        end if
      end if
      break
    end for
    if not matched then print "MINIIDE_DEBUG_SKIP\t"+key+"\tNo executable code." end if
  end for
  return sites
end function

/// @internal
function _has(sites,pc)
  for each entry in sites
    if entry == pc then return true end if
  end for
  return false
end function

/// @internal
function _cfa(t,row)
  if t.pc < row.fn.prologue then return t.sp+8 end if
  return t.sp+row.fn.size
end function

/// @internal
function run(state,output,args)
  image = dw.load(output,state.root)
  target = trace.start(state,output,args,image)
  defer trace.close(target)
  print "MINIIDE_DEBUG_START\tnative-dwarf"
  action = "entry"
  goal = 0
  previous = ""
  sites = []
  while true
    event = trace.wait(target,state)
    if event == "stop" then return 1 end if
    if event == "exit" then
      while session.drain(target.job)
      end while
      return target.job.code
    end if
    if event == "start" then
      trace.resume(target,[image.entry.pc],false)
      continue
    end if
    row = dw.find(image.rows,target.pc)
    if typeof(row) != "struct" or row.pc != target.pc then
      trace.resume(target,void,target.stepping)
      continue
    end if
    cfa = _cfa(target,row)
    key = _key(row)
    step = action == "entry" or action == "step" or (action == "over" and cfa >= goal) or (action == "out" and cfa > goal)
    if cfa == goal and key == previous then step = false end if
    if not step and not _has(sites,row.pc) then
      trace.resume(target,void,target.stepping)
      continue
    end if
    stack = _stack(image,target,row)
    cmd = session.pause(state,target.job,key,row.file,row.line,row.fn.name,stack,[],step,"No DWARF locals. Use Start Debugging for probe values.")
    if cmd == "stop" then return 1 end if
    if cmd == "skip" then
      trace.resume(target,void,target.stepping)
      continue
    end if
    goal = cfa
    previous = key
    action = cmd
    sites = _breakpoints(state,image)
    trace.resume(target,sites,action != "continue")
  end while
end function
