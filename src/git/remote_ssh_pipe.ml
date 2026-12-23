// SPDX-License-Identifier: Apache-2.0
//! Binary, bounded, duplex pipes for Git over OpenSSH. SSH diagnostics must never enter a pack.
package git.remote_ssh_pipe

import std.bytes as by
import std.time as clock
import "platform/child.ml" as child

#if TARGET_OS == "linux"
/// @internal
extern function posix_spawn_file_actions_addopen(actions as bytes,fd as i32,path as cstr,flags as i32,mode as u32) from "libc.so.6" returns i32
/// @internal
extern function shutdown(fd as i32,how as i32) from "libc.so.6" returns i32

/// @internal
function start(exe,args)
  pair = bytes(8,0)
  if child.socketpair(1,0x80001,0,pair) != 0 then return error(9460,"Cannot open SSH channel.") end if
  parent = by.readU32LE(pair,0)
  peer = by.readU32LE(pair,4)
  acts = bytes(128,0)
  attrs = bytes(512,0)
  rc = child.posix_spawn_file_actions_init(acts)
  rc = rc + child.posix_spawnattr_init(attrs)
  rc = rc + child.posix_spawn_file_actions_addchdir_np(acts,"/")
  rc = rc + child.posix_spawn_file_actions_adddup2(acts,peer,0)
  rc = rc + child.posix_spawn_file_actions_adddup2(acts,peer,1)
  rc = rc + posix_spawn_file_actions_addopen(acts,2,"/dev/null",1,0)
  items = [exe]+args
  argv = bytes((len(items)+1)*8,0)
  for i = 0 to len(items)-1
    by.writeU64LE(argv,i*8,child.strdup(items[i]))
  end for
  env = child.g_get_environ()
  childId = bytes(4,0)
  if rc == 0 then rc = child.posix_spawnp(childId,exe,acts,attrs,argv,env) end if
  child.g_strfreev(env)
  for i = 0 to len(items)-1
    child.free(by.readU64LE(argv,i*8))
  end for
  child.posix_spawn_file_actions_destroy(acts)
  child.posix_spawnattr_destroy(attrs)
  child.closeFd(peer)
  if rc != 0 then child.closeFd(parent); return error(9460,"Cannot start OpenSSH.") end if
  return child.Job(by.readU32LE(childId,0),parent,parent,0,-1,void)
end function
#else
/// @internal
extern function CreateFileW(path as wstr,access as u32,share as u32,sa as bytes,disposition as u32,flags as u32,template as ptr) from "kernel32.dll" returns ptr
/// @internal
extern function SetNamedPipeHandleState(h as ptr,mode as bytes,count as ptr,timeout as ptr) from "kernel32.dll" returns bool
/// @internal
extern function GetSystemDirectoryW(buf as bytes,n as u32) from "kernel32.dll" returns u32

/// @internal
function systemDir()
  block = bytes(65536,0)
  n = GetSystemDirectoryW(block,32768)
  if n<1 or n>=32768 then return error(9460,"Cannot locate System32.") end if
  return decode16Z(block)
end function

/// @internal
function start(exe,args)
  dir = systemDir()
  command = child._quote(exe)
  for each arg in args
    command = command+" "+child._quote(arg)
  end for
  sa = bytes(24,0)
  by.writeU32LE(sa,0,24)
  by.writeU32LE(sa,16,1)
  a = bytes(8,0)
  b = bytes(8,0)
  c = bytes(8,0)
  d = bytes(8,0)
  discard = CreateFileW("NUL",0x40000000,3,sa,3,0,0)
  if discard == -1 or discard == 0 then return error(9460,"Cannot isolate SSH diagnostics.") end if
  ok = child.CreatePipe(a,b,sa,65536) and child.CreatePipe(c,d,sa,65536)
  input = by.readU64LE(b,0)
  output = by.readU64LE(c,0)
  ok = ok and child.SetHandleInformation(input,1,0) and child.SetHandleInformation(output,1,0)
  // PIPE_NOWAIT lets us enforce an inactivity timeout on a stalled upload.
  ok = ok and SetNamedPipeHandleState(input,by.fromHex("01000000"),0,0)
  group = child.CreateJobObjectW(0,0)
  info = bytes(144,0)
  by.writeU32LE(info,16,0x2000)
  ok = ok and child.SetInformationJobObject(group,9,info,144)
  si = bytes(104,0)
  by.writeU32LE(si,0,104)
  by.writeU32LE(si,60,257)
  by.writeU64LE(si,80,by.readU64LE(a,0))
  by.writeU64LE(si,88,by.readU64LE(d,0))
  by.writeU64LE(si,96,discard)
  pi = bytes(24,0)
  ok = ok and child.CreateProcessW(0,command,0,0,true,0x08000004,0,dir,si,pi)
  child.CloseHandle(discard)
  child.CloseHandle(by.readU64LE(a,0))
  child.CloseHandle(by.readU64LE(d,0))
  pid = by.readU64LE(pi,0)
  thread = by.readU64LE(pi,8)
  if ok then
    ok = child.AssignProcessToJobObject(group,pid) and child.ResumeThread(thread)!=0xFFFFFFFF
    child.CloseHandle(thread)
    if not ok then child.TerminateProcess(pid,1); child.CloseHandle(pid) end if
  end if
  if not ok then
    child.CloseHandle(group)
    child.CloseHandle(input)
    child.CloseHandle(output)
    return error(9460,"Cannot start OpenSSH or open binary pipes.")
  end if
  return child.Job(pid,input,output,group,-1,void)
end function
#endif

/// @internal
function _write(job,data)
#if TARGET_OS == "linux"
  return child.send(job.input,data,len(data),0x4040)
#else
  n = bytes(4,0)
  if not child.WriteFile(job.input,data,len(data),n,0) then return -1 end if
  return by.readU32LE(n,0)
#endif
end function

/// @internal
function send(job,payload)
  endTime = clock.ticks()+90000
  pos = 0
  while pos < len(payload)
    size = len(payload)-pos
    if size>32768 then size = 32768 end if
    n = _write(job,slice(payload,pos,size))
    if n<=0 then
      if child.status(job)>=0 then return error(9460,"SSH closed the upload channel.") end if
      if clock.ticks()>endTime then return error(9460,"SSH upload timed out.") end if
      clock.sleep(5)
    else
      pos = pos+n
      endTime = clock.ticks()+90000
    end if
  end while
#if TARGET_OS == "linux"
  shutdown(job.input,1)
#else
  child.CloseHandle(job.input)
  job.input = 0
#endif
end function

/// @internal
function _read(job,buf)
#if TARGET_OS == "linux"
  return child.recv(job.output,buf,len(buf),64)
#else
  count = bytes(4,0)
  if not child.PeekNamedPipe(job.output,0,0,0,count,0) then return 0 end if
  n = by.readU32LE(count,0)
  if n==0 then return 0 end if
  if n>len(buf) then n = len(buf) end if
  if not child.ReadFile(job.output,buf,n,count,0) then return 0 end if
  return by.readU32LE(count,0)
#endif
end function

/// @internal
function receive(job,advertisement)
  endTime = clock.ticks()+90000
  data = bytes(65536,0)
  chunk = bytes(65536,0)
  limit = 134217728
  if advertisement then limit = 16777216 end if
  total = 0
  offset = 0
  while true
    if clock.ticks()>endTime then return error(9460,"SSH response timed out.") end if
    n = _read(job,chunk)
    if n<=0 then
      code = child.status(job)
      if code>=0 then
        // Drain output written between the last nonblocking read and process exit.
        n = _read(job,chunk)
        if n<=0 then
          if code!=0 or advertisement then return error(9460,"SSH failed. Verify the known host key, public key access and repository path.") end if
          return slice(data,0,total)
        end if
      else
        clock.sleep(5)
        continue
      end if
    end if
    endTime = clock.ticks()+90000
    if total+n>limit then return error(9460,"SSH transfer limit exceeded.") end if
    if total+n>len(data) then
      grown = bytes(len(data)*2,0)
      copyBytes(grown,0,data,0,total)
      data = grown
    end if
    copyBytes(data,total,chunk,0,n)
    total = total+n
    if advertisement then
      while offset+4<=total
        raw = by.fromHex(decode(slice(data,offset,4),"utf-8"))
        if typeof(raw)!="bytes" or len(raw)!=2 then return error(9460,"Invalid SSH advertisement.") end if
        size = by.readU16BE(raw,0)
        if size==0 and offset+4==total then return slice(data,0,total) end if
        if size<=4 or size>65520 then return error(9460,"Invalid SSH advertisement length.") end if
        offset = offset+size
      end while
    end if
  end while
end function

/// @internal
function close(job)
  child.close(job)
end function
