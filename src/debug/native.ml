// SPDX-License-Identifier: Apache-2.0
//! Built-in x64 source debugger for the compiler's DWARF 2 records.
package debug.native
import std.string as s
import std.ds.hashmap as hm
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
struct Plan
  generation, hardware, matches, entries, overflow, source,
end struct

/// Every DWARF row is a location, even when the compiler unrolls a loop or
/// emits several statements for the same source line.
/// @internal
function _breakpoints(state,image,prior)
  wanted = s.replaceAll(session.slash(session.read(state.breaks)),"\r","")
  if wanted == prior.source then return prior end if
  keys = hm.HashMap.new()
  for each key in s.split(wanted,"\n")
    if s.trim(key) != "" then keys.set(key,false) end if
  end for
  plan = Plan(state.sequence,[],hm.HashMap.new(),[],false,wanted)
  for each row in image.rows
    key = _key(row)
    if not keys.has(key) or plan.matches.has(row.pc) then continue end if
    keys.set(key,true)
    plan.matches.set(row.pc,true)
    if len(plan.hardware) < 4 then plan.hardware = plan.hardware + [row.pc] else plan.overflow = true end if
    if len(plan.entries) < 5 and not _has(plan.entries,row.fn.pc) then plan.entries = plan.entries+[row.fn.pc] end if
  end for
  for each key in keys.keysArray()
    if not keys.get(key) then print "MINIIDE_DEBUG_SKIP\t"+key+"\tNo executable code." end if
  end for
  if plan.overflow then
    // Trace instructions directly when x64 debug registers are insufficient.
    // Leaving the registers off avoids double events on single-step traps.
    plan.hardware = []
    print "MINIIDE_DEBUG_TRACE\t"+plan.matches.count()+" executable breakpoint locations"
  end if
  return plan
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

/// Skip time in the runtime and system libraries when every function with
/// requested breakpoints can be covered along with the caller return address.
/// @internal
function _external(t,image,plan)
  if len(plan.entries) > 3 then return false end if
  fn = dw.find(image.functions,t.pc)
  if typeof(fn) == "struct" and t.pc < fn.limit then return false end if
  caller = trace.returnPC(t,t.sp)
  if caller < image.low or caller >= image.high then return false end if
  owner = dw.find(image.functions,caller)
  if typeof(owner) != "struct" or caller >= owner.limit then return false end if
  t.active.temporary = true
  trace.resume(t,plan.entries+[caller],false)
  return true
end function

/// @internal
function _resume(t,plan,stepping)
  sites = void
  if t.active.generation != plan.generation or t.active.temporary then
    sites = plan.hardware
    t.active.temporary = false
    t.active.generation = plan.generation
  end if
  trace.resume(t,sites,stepping or plan.overflow)
end function

/// @internal
function run(state,output,args)
  image = dw.load(output,state.root)
  target = trace.start(state,output,args,image)
  defer trace.close(target)
  print "MINIIDE_DEBUG_START\tnative-dwarf"
  action = "entry"
  focus = 0
  goal = 0
  previous = ""
  plan = Plan(0,[image.entry.pc],hm.HashMap.new(),[],false,void)
  while true
    event = trace.wait(target,state)
    if event == "stop" then return 1 end if
    if event == "exit" then
      while session.drain(target.job)
      end while
      return target.job.code
    end if
    if event == "start" then
      focus = target.tid
      _resume(target,plan,false)
      continue
    end if
    if event == "worker" then
      if plan.overflow and len(plan.entries) <= 4 then
        target.active.temporary = true
        trace.resume(target,plan.entries,false)
      else
        _resume(target,plan,false)
      end if
      continue
    end if
    stepping = focus == target.tid and action != "continue"
    row = dw.find(image.rows,target.pc)
    if typeof(row) != "struct" or row.pc != target.pc then
      if not stepping and plan.overflow and _external(target,image,plan) then continue end if
      _resume(target,plan,stepping)
      continue
    end if
    cfa = _cfa(target,row)
    key = _key(row)
    step = stepping and (action == "entry" or action == "step" or (action == "over" and cfa >= goal) or (action == "out" and cfa > goal))
    if cfa == goal and key == previous then step = false end if
    if not step and not plan.matches.has(row.pc) then
      _resume(target,plan,stepping)
      continue
    end if
    stack = _stack(image,target,row)
    note = "Thread "+target.tid+". No DWARF locals. Use Start Debugging for probe values."
    cmd = session.pause(state,void,key,row.file,row.line,row.fn.name,stack,[],step,note)
    if cmd == "stop" then return 1 end if
    if cmd == "skip" then
      _resume(target,plan,stepping)
      continue
    end if
    focus = target.tid
    goal = cfa
    previous = key
    action = cmd
    plan = _breakpoints(state,image,plan)
    _resume(target,plan,action != "continue")
  end while
end function
