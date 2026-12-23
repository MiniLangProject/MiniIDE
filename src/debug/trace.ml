// SPDX-License-Identifier: Apache-2.0
//! x64 execution breakpoints for a debuggee created by this runner.
//! Keep execution state separately for every thread of the launched program.
package debug.trace
import std.bytes as by
import std.process as proc
import std.time as time
import std.ds.hashmap as hm
import "platform/child.ml" as child
import "debug/session.ml" as session

/// @internal
struct Target
  job, pid, thread, tid, slide, regs, pc, sp, initial, event, poll, workers, active,
end struct

/// @internal
struct Worker
  handle, stepping, generation, temporary,
end struct

/// @internal
function _select(t,tid)
  t.tid = tid
  t.active = t.workers.get(tid)
  _require(typeof(t.active) == "struct")
  t.thread = t.active.handle
end function

/// @internal
function _add(t,tid,handle)
  t.workers.set(tid,Worker(handle,false,-1,false))
  _select(t,tid)
end function

/// @internal
function _require(ok)
  if not ok then return error(7908,"Cannot control the debug child. Use Start Debugging for source probes.") end if
end function

#if TARGET_OS == "linux"
/// @internal
extern function traceOp(request as int,pid as int,addr as u64,data as u64) from "libc.so.6" symbol "ptrace" returns i64
/// @internal
extern function registers(request as int,pid as int,addr as u64,data as bytes) from "libc.so.6" symbol "ptrace" returns i64
/// @internal
extern function execv(exe as cstr,argv as bytes) from "libc.so.6" returns i32

/// This tiny launcher keeps the traced process under the runner from exec onward.
/// @internal
function launch(args)
  _require(len(args) >= 2)
  argv = bytes(len(args)*8,0)
  for i = 1 to len(args)-1
    by.writeU64LE(argv,(i-1)*8,child.strdup(args[i]))
  end for
  _require(traceOp(0,0,0,0) == 0)
  execv(args[1],argv)
  return error(7908,"Cannot start compiled debug program.")
end function

/// @internal
function start(state, output, args, image)
  job = child.start(state.root,proc.executablePath(),["--trace-child",output]+args,true)
  t = Target(job,job.pid,0,0,0,bytes(216,0),0,0,true,bytes(4,0),0,hm.HashMap.new(),void)
  _add(t,job.pid,0)
  return t
end function

/// @internal
function _wait(t)
  // The standalone runner has just one process child, created above. Observe
  // all its threads, including initial stops delivered before the clone event.
  rc = child.waitpid(-1,t.event,0x40000001)
  if rc == 0 then return "wait" end if
  _require(rc > 0)
  if t.event[0] != 127 then
    if rc != t.pid then t.workers.remove(rc); return "wait" end if
    t.job.code = t.event[1]
    if t.event[0] != 0 then t.job.code = 128 + (t.event[0] & 127) end if
    return "exit"
  end if
  signal = t.event[1]
  if signal == 19 and not t.workers.has(rc) then
    _add(t,rc,0)
    return "worker"
  end if
  _select(t,rc)
  if signal == 5 and t.event[2] == 3 then
    resume(t,void,t.active.stepping)
    return "wait"
  end if
  if signal != 5 then
    request = 7
    if t.active.stepping then request = 9 end if
    _require(traceOp(request,t.tid,0,signal) == 0)
    return "wait"
  end if
  if t.initial then
    _require(traceOp(0x4200,t.pid,0,0x100008) == 0) // EXITKILL | TRACECLONE
    t.initial = false
    return "start"
  end if
  _require(registers(12,t.tid,0,t.regs) == 0)
  t.pc = by.readU64LE(t.regs,128)
  t.sp = by.readU64LE(t.regs,152)
  return "line"
end function

/// @internal
function _debugReg(t, slot, value)
  // offsetof(struct user, u_debugreg[slot]) on Linux x86-64.
  _require(slot >= 0 and slot <= 7 and traceOp(6,t.tid,848+8*slot,value) == 0)
end function

/// @internal
function resume(t, sites, stepping)
  if typeof(sites) == "array" then
    _require(len(sites) <= 4)
    _debugReg(t,7,0)
    mask = 0
    i = 0
    for each pc in sites
      _debugReg(t,i,pc)
      mask = mask | (1 << (i*2))
      i = i+1
    end for
    _debugReg(t,7,mask)
  end if
  request = 7
  if stepping then request = 9 end if
  t.active.stepping = stepping
  _require(traceOp(request,t.tid,0,0) == 0)
end function

/// @internal
function returnPC(t, address)
  return traceOp(2,t.tid,address,0)
end function

/// @internal
function close(t)
  // Linux reports the thread-group leader's death only after the tracer
  // has collected all worker exits. Waiting for the leader alone deadlocks
  // when Stop was pressed while a worker held a breakpoint.
  if t.job.code < 0 then
    child.kill(t.pid,9)
    while true
      tid = child.waitpid(-1,t.event,0x40000000)
      if tid < 0 then break end if
      if tid == t.pid and t.event[0] != 127 then break end if
    end while
    t.job.code = 1
  end if
  child.close(t.job)
end function
#else
/// @internal
extern function WaitForDebugEvent(data as bytes,timeout as u32) from "kernel32.dll" returns bool
/// @internal
extern function ContinueDebugEvent(pid as u32,tid as u32,status as u32) from "kernel32.dll" returns bool
/// @internal
extern function GetThreadContext(thread as ptr,context as ptr) from "kernel32.dll" returns bool
/// @internal
extern function SetThreadContext(thread as ptr,context as ptr) from "kernel32.dll" returns bool
/// @internal
extern function LocalAlloc(flags as int,size as u64) from "kernel32.dll" returns ptr
/// @internal
extern function LocalFree(mem as ptr) from "kernel32.dll" returns ptr
/// @internal
extern function _copyIn(dst as ptr,src as bytes,n as u64) from "kernel32.dll" symbol "RtlMoveMemory" returns void
/// @internal
extern function _copyOut(dst as bytes,src as ptr,n as u64) from "kernel32.dll" symbol "RtlMoveMemory" returns void
/// @internal
extern function ReadProcessMemory(process as ptr,address as ptr,data as bytes,size as u64,count as ptr) from "kernel32.dll" returns bool
/// @internal
extern function GetLastError() from "kernel32.dll" returns u32

/// CONTEXT must be aligned on 16 bytes, unlike MiniLang byte sequences.
/// @internal
function _context(t,write)
  mem = LocalAlloc(0,1232)
  _require(mem != 0)
  defer LocalFree(mem)
  _copyIn(mem,t.regs,1232)
  if write then
    if not SetThreadContext(t.thread,mem) then return error(7908,"SetThreadContext failed ("+GetLastError()+")") end if
  else
    if not GetThreadContext(t.thread,mem) then return error(7908,"GetThreadContext failed ("+GetLastError()+")") end if
    _copyOut(t.regs,mem,1232)
  end if
end function

/// @internal
function start(state,output,args,image)
  job = child._start(state.root,output,args,true,true)
  return Target(job,0,0,0,-image.base,bytes(1232,0),0,0,true,bytes(176,0),0,hm.HashMap.new(),void)
end function

/// @internal
function _wait(t)
  if not WaitForDebugEvent(t.event,25) then
    reason = GetLastError()
    if reason != 121 then return error(7908,"WaitForDebugEvent failed ("+reason+")") end if
    return "wait"
  end if
  kind = by.readU32LE(t.event,0)
  t.pid = by.readU32LE(t.event,4)
  tid = by.readU32LE(t.event,8)
  status = 0x10002
  if kind == 3 then
    _add(t,tid,by.readU64LE(t.event,32))
    t.slide = t.slide+by.readU64LE(t.event,40)
  end if
  if kind == 2 then _add(t,tid,by.readU64LE(t.event,16)) end if
  if kind == 4 then t.workers.remove(tid) end if
  if kind == 3 or kind == 6 then
    file = by.readU64LE(t.event,16)
    if file != 0 then child.CloseHandle(file) end if
  end if
  if kind == 3 or kind == 2 then
    by.writeU32LE(t.regs,48,0x100011)
    _context(t,false)
    if kind == 2 then return "worker" end if
    return "start"
  end if
  if kind == 5 then
    t.job.code = by.readU32LE(t.event,16)
    ContinueDebugEvent(t.pid,tid,status)
    return "exit"
  end if
  if kind == 1 then
    exception = by.readU32LE(t.event,16)
    if exception == 0x80000003 and t.initial then
      t.initial = false
      _require(ContinueDebugEvent(t.pid,tid,status))
      return "wait"
    end if
    if t.workers.has(tid) and exception == 0x80000004 then
      _select(t,tid)
      // CONTEXT_CONTROL | CONTEXT_DEBUG_REGISTERS on AMD64.
      by.writeU32LE(t.regs,48,0x100011)
      _context(t,false)
      t.pc = by.readU64LE(t.regs,248)-t.slide
      t.sp = by.readU64LE(t.regs,152)
      return "line"
    end if
    status = 0x80010001
    if by.readU32LE(t.event,168) == 0 then print "MINIIDE_DEBUG_SIGNAL\tWindows exception "+exception end if
  end if
  if not ContinueDebugEvent(t.pid,tid,status) then return error(7908,"ContinueDebugEvent failed ("+GetLastError()+")") end if
  return "wait"
end function

/// @internal
function resume(t,sites,stepping)
  if typeof(sites) == "array" then
    _require(len(sites) <= 4)
    mask = 0
    i = 0
    for each pc in sites
      by.writeU64LE(t.regs,72+8*i,pc+t.slide)
      mask = mask | (1 << (i*2))
      i = i+1
    end for
    by.writeU64LE(t.regs,112,mask)
  end if
  by.writeU64LE(t.regs,104,0)
  flags = by.readU32LE(t.regs,68) & 0xfffffeff
  if stepping then flags = flags | 256 end if
  // Resume flag prevents immediately re-triggering the same execution breakpoint.
  by.writeU32LE(t.regs,68,flags | 0x10000)
  _context(t,true)
  t.active.stepping = stepping
  if not ContinueDebugEvent(t.pid,t.tid,0x10002) then return error(7908,"Resume failed ("+GetLastError()+")") end if
end function

/// @internal
function returnPC(t,address)
  data = bytes(8,0)
  if not ReadProcessMemory(t.job.pid,address,data,8,void) then return 0 end if
  pc = by.readU64LE(data,0)
  if typeof(pc) != "int" then return 0 end if
  return pc-t.slide
end function

/// @internal
function close(t)
  if t.job.code < 0 then
    child.TerminateProcess(t.job.pid,1)
    if t.tid != 0 then ContinueDebugEvent(t.pid,t.tid,0x10002) end if
  end if
  child.close(t.job)
end function
#endif

/// @internal
function wait(t,state)
  while true
    if t.poll == 0 or t.active is void or not t.active.stepping then
      session.drain(t.job)
      if session.read(state.control) == "stop" then return "stop" end if
    end if
    t.poll = (t.poll+1)%256
    event = _wait(t)
    if event != "wait" then return event end if
#if TARGET_OS == "linux"
    if not t.active.stepping then time.sleep(3) end if
#endif
  end while
end function
