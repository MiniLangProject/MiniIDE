// SPDX-License-Identifier: Apache-2.0
//! Interactive processes for the terminal and debug adapter. No intermediate files.
package platform.child
import std.bytes as by
import std.string as s

/// @internal
struct Job
  pid, input, output, group, code, tail,
end struct

#if TARGET_OS == "linux"
/// @internal
extern function socketpair(domain as int, kind as int, protocol as int, pair as bytes) from "libc.so.6" returns i32
/// @internal
extern function closeFd(fd as int) from "libc.so.6" symbol "close" returns i32
/// @internal
extern function recv(fd as int, buf as bytes, size as u64, flags as int) from "libc.so.6" returns i64
/// @internal
extern function send(fd as int, buf as bytes, size as u64, flags as int) from "libc.so.6" returns i64
/// @internal
extern function kill(pid as i32, signal as int) from "libc.so.6" returns i32
/// @internal
extern function waitpid(pid as i32, status as bytes, flags as int) from "libc.so.6" returns i32
/// @internal
extern function strdup(text as cstr) from "libc.so.6" returns ptr
/// @internal
extern function free(block as ptr) from "libc.so.6" returns void
/// @internal
extern function g_get_environ() from "libglib-2.0.so.0" returns ptr
/// @internal
extern function g_strfreev(env as ptr) from "libglib-2.0.so.0" returns void
/// @internal
extern function posix_spawnattr_init(attr as bytes) from "libc.so.6" returns i32
/// @internal
extern function posix_spawnattr_destroy(attr as bytes) from "libc.so.6" returns i32
/// @internal
extern function posix_spawnattr_setflags(attr as bytes, flags as int) from "libc.so.6" returns i32
/// @internal
extern function posix_spawn_file_actions_init(actions as bytes) from "libc.so.6" returns i32
/// @internal
extern function posix_spawn_file_actions_destroy(actions as bytes) from "libc.so.6" returns i32
/// @internal
extern function posix_spawn_file_actions_adddup2(actions as bytes, fd as int, dest as int) from "libc.so.6" returns i32
/// @internal
extern function posix_spawn_file_actions_addchdir_np(actions as bytes, dir as cstr) from "libc.so.6" returns i32
/// @internal
extern function posix_spawnp(pid as bytes, exe as cstr, actions as bytes, attr as bytes, argv as bytes, env as ptr) from "libc.so.6" returns i32

/// @internal
function _start(dir, exe, args, sharedGroup)
  pair = bytes(8,0)
  // AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC. The child gets only standard handles.
  if socketpair(1, 0x80001, 0, pair) != 0 then return error(7900,"Cannot create shell channel.") end if
  parent = by.readU32LE(pair,0)
  peer = by.readU32LE(pair,4)
  actions = bytes(128,0)
  attr = bytes(512,0)
  rc = posix_spawn_file_actions_init(actions)
  rc = rc + posix_spawnattr_init(attr)
  if not sharedGroup then rc = rc + posix_spawnattr_setflags(attr, 2) end if
  rc = rc + posix_spawn_file_actions_addchdir_np(actions,dir)
  for i = 0 to 2
    rc = rc + posix_spawn_file_actions_adddup2(actions,peer,i)
  end for
  argv = bytes((len(args)+2)*8,0)
  items = [exe] + args
  for i = 0 to len(items)-1
    by.writeU64LE(argv,8*i,strdup(items[i]))
  end for
  env = g_get_environ()
  pid = bytes(4,0)
  if rc == 0 then rc = posix_spawnp(pid,exe,actions,attr,argv,env) end if
  g_strfreev(env)
  for i = 0 to len(items)-1
    free(by.readU64LE(argv,8*i))
  end for
  posix_spawn_file_actions_destroy(actions)
  posix_spawnattr_destroy(attr)
  closeFd(peer)
  if rc != 0 then
    closeFd(parent)
    return error(7901, "Cannot start " + exe + " (errno " + rc + ")")
  end if
  id = by.readU32LE(pid,0)
  group = id
  if sharedGroup then group = 0 end if
  return Job(id,parent,parent,group,-1,bytes(0,0))
end function
#else
/// @internal
extern function CreatePipe(reader as bytes, writer as bytes, sa as bytes, size as int) from "kernel32.dll" returns bool
/// @internal
extern function SetHandleInformation(h as ptr, mask as int, flags as int) from "kernel32.dll" returns bool
/// @internal
extern function CreateJobObjectW(attr as ptr, name as ptr) from "kernel32.dll" returns ptr
/// @internal
extern function SetInformationJobObject(h as ptr, kind as int, info as bytes, size as int) from "kernel32.dll" returns bool
/// @internal
extern function AssignProcessToJobObject(job as ptr, process as ptr) from "kernel32.dll" returns bool
/// @internal
extern function CreateProcessW(app as ptr, command as wstr, pa as ptr, ta as ptr, inherit as bool, flags as int, env as ptr, cwd as wstr, si as bytes, pi as bytes) from "kernel32.dll" returns bool
/// @internal
extern function ResumeThread(thread as ptr) from "kernel32.dll" returns u32
/// @internal
extern function TerminateProcess(process as ptr, code as int) from "kernel32.dll" returns bool
/// @internal
extern function CloseHandle(h as ptr) from "kernel32.dll" returns bool
/// @internal
extern function GetExitCodeProcess(h as ptr, code as bytes) from "kernel32.dll" returns bool
/// @internal
extern function WaitForSingleObject(h as ptr, timeout as int) from "kernel32.dll" returns u32
/// @internal
extern function PeekNamedPipe(h as ptr, data as ptr, size as int, got as ptr, available as bytes, left as ptr) from "kernel32.dll" returns bool
/// @internal
extern function ReadFile(h as ptr, data as bytes, size as int, got as bytes, overlapped as ptr) from "kernel32.dll" returns bool
/// @internal
extern function WriteFile(h as ptr, data as bytes, size as int, sent as bytes, overlapped as ptr) from "kernel32.dll" returns bool

/// @internal
function _quote(arg)
  if arg == "" then return "\"\"" end if
  result = "\""
  slash = ""
  for i = 0 to len(arg)-1
    ch = arg[i]
    if ch == "\\" then
      slash = slash + ch
    else
      if ch == "\"" then slash = slash + slash + "\\" end if
      result = result + slash + ch
      slash = ""
    end if
  end for
  return result + slash + slash + "\""
end function

/// @internal
function _start(dir, exe, args, sharedGroup, debugChild=false)
  command = _quote(exe)
  for each arg in args
    command = command + " " + _quote(arg)
  end for
  sa = bytes(24,0)
  by.writeU32LE(sa,0,24)
  by.writeU32LE(sa,16,1)
  a = bytes(8,0)
  b = bytes(8,0)
  c = bytes(8,0)
  d = bytes(8,0)
  ok = CreatePipe(a,b,sa,65536) and CreatePipe(c,d,sa,65536)
  input = by.readU64LE(b,0)
  output = by.readU64LE(c,0)
  ok = ok and SetHandleInformation(input,1,0) and SetHandleInformation(output,1,0)
  // Suspend until the process tree is owned by a kill-on-close job.
  group = CreateJobObjectW(void,void)
  info = bytes(144,0)
  by.writeU32LE(info,16,0x2000)
  ok = ok and SetInformationJobObject(group,9,info,144)
  si = bytes(104,0)
  by.writeU32LE(si,0,104)
  by.writeU32LE(si,60,257)
  by.writeU64LE(si,80,by.readU64LE(a,0))
  by.writeU64LE(si,88,by.readU64LE(d,0))
  by.writeU64LE(si,96,by.readU64LE(d,0))
  pi = bytes(24,0)
  flags = 0x08000004
  if debugChild then flags = flags | 2 end if // DEBUG_ONLY_THIS_PROCESS
  ok = ok and CreateProcessW(void,command,void,void,true,flags,void,dir,si,pi)
  CloseHandle(by.readU64LE(a,0))
  CloseHandle(by.readU64LE(d,0))
  pid = by.readU64LE(pi,0)
  thread = by.readU64LE(pi,8)
  if ok then
    ok = AssignProcessToJobObject(group,pid) and ResumeThread(thread) != 0xFFFFFFFF
    CloseHandle(thread)
    if not ok then TerminateProcess(pid,1); CloseHandle(pid) end if
  end if
  if not ok then
    CloseHandle(group)
    CloseHandle(input)
    CloseHandle(output)
    return error(7901,"Cannot start " + exe)
  end if
  return Job(pid,input,output,group,-1,bytes(0,0))
end function
#endif

/// Start a process without shell interpolation.
/// @param cwd Working directory.
/// @param executable Native executable name or path.
/// @param args String argument vector excluding the executable.
/// @param sharedGroup Keep the caller’s Linux process group for nested build jobs.
function start(cwd, executable, args, sharedGroup = false)
  return _start(cwd,executable,args,sharedGroup)
end function

/// Query the exit code without blocking, returning -1 while running.
/// @param job Process and channel handles.
function status(job)
  if job.code >= 0 then return job.code end if
  buf = bytes(4,0)
#if TARGET_OS == "linux"
  rc = waitpid(job.pid,buf,1)
  if rc == 0 then return -1 end if
  if rc < 0 then return -1 end if
  job.code = buf[1]
  if buf[0] != 0 then job.code = 128 + (buf[0] & 127) end if
#else
  if WaitForSingleObject(job.pid,0) != 0 then return -1 end if
  if GetExitCodeProcess(job.pid,buf) then job.code = by.readU32LE(buf,0) else job.code = 1 end if
#endif
  return job.code
end function

/// Submit input to a running process. Callers supply any line terminators.
/// @param job Process and channel handles.
/// @param text UTF-8 input to transmit.
function write(job, text)
  if status(job) != -1 then return false end if
  data = bytes(text)
#if TARGET_OS == "linux"
  return send(job.input,data,len(data),0x4040) == len(data)
#else
  sent = bytes(4,0)
  return WriteFile(job.input,data,len(data),sent,void) and by.readU32LE(sent,0) == len(data)
#endif
end function

/// Drain one available output chunk, carrying incomplete UTF-8 sequences forward.
/// @param job Process and channel handles.
function read(job)
  if job.pid == 0 then return "" end if
  size = 32768
#if TARGET_OS == "linux"
  chunk = bytes(size,0)
  n = recv(job.output,chunk,size,64)
  if n <= 0 then return "" end if
#else
  count = bytes(4,0)
  if not PeekNamedPipe(job.output,void,0,void,count,void) then return "" end if
  n = by.readU32LE(count,0)
  if n == 0 then return "" end if
  if n > size then n = size end if
  chunk = bytes(n,0)
  if not ReadFile(job.output,chunk,n,count,void) then return "" end if
  n = by.readU32LE(count,0)
#endif
  data = by.concat(job.tail, by.sub(chunk,0,n))
  i = len(data)-1
  while i > 0 and (data[i] & 192) == 128
    i = i-1
  end while
  endpos = len(data)
  if data[i] >= 192 then
    need = 2
    if data[i] >= 224 then need = 3 end if
    if data[i] >= 240 then need = 4 end if
    if endpos-i < need then endpos = i end if
  end if
  job.tail = by.sub(data,endpos,len(data)-endpos)
  return decode(by.sub(data,0,endpos))
end function

/// Stop remaining descendants and release the owned resources.
/// @param job Process and channel handles.
function close(job)
  if job.pid == 0 then return end if
#if TARGET_OS == "linux"
  if job.group != 0 then
    kill(-job.group,9)
  else if job.code < 0 then
    kill(job.pid,9)
  end if
  if job.code < 0 then waitpid(job.pid,bytes(4,0),0) end if
  closeFd(job.input)
#else
  CloseHandle(job.group)
  CloseHandle(job.input)
  CloseHandle(job.output)
  CloseHandle(job.pid)
#endif
  job.pid = 0
  if job.code < 0 then job.code = 1 end if
end function
