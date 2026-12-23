// SPDX-License-Identifier: Apache-2.0
//! A private byte-stream peer substitutes for OpenSSH. Never connects to a server.
import std.bytes as by
import std.fs as fs
import std.process as proc
import std.string as s
import "git_workbench_fixture.ml" as fixture
import "../src/git/atomic.ml" as atomic
import "../src/git/commit.ml" as commit
import "../src/git/index.ml" as idx
import "../src/git/objects.ml" as objects
import "../src/git/remote_graph.ml" as graph
import "../src/git/remote_pack.ml" as pack
import "../src/git/remote_wire.ml" as wire
import "../src/git/remote_ssh.ml" as ssh
import "../src/git/remote_ssh_pipe.ml" as pipe
import "../src/git/repository.ml" as repository

#if TARGET_OS == "windows"
extern function handle(id as u32) from "kernel32.dll" symbol "GetStdHandle" returns ptr
extern function readPipe(h as ptr,b as bytes,n as u32,used as bytes,overlap as ptr) from "kernel32.dll" symbol "ReadFile" returns bool
extern function writePipe(h as ptr,b as bytes,n as u32,used as bytes,overlap as ptr) from "kernel32.dll" symbol "WriteFile" returns bool
#else
extern function readPipe(fd as int,b as bytes,n as u64) from "libc.so.6" symbol "read" returns i64
extern function writePipe(fd as int,b as bytes,n as u64) from "libc.so.6" symbol "write" returns i64
#endif

function check(ok,msg)
  if not ok then return error(9462,msg) end if
end function

function emit(stream,data)
  while len(data)>0
#if TARGET_OS == "windows"
    count = bytes(4,0)
    check(writePipe(handle(0xfffffff6-stream),data,len(data),count,0),"Peer could not write")
    n = by.readU32LE(count,0)
#else
    n = writePipe(stream,data,len(data))
#endif
    check(n>0,"Peer output blocked")
    if n==len(data) then return end if
    data = slice(data,n,len(data)-n)
  end while
end function

function peer(root)
  ad = fs.readAllBytes(fs.joinPath(root,"refs"))
  emit(2,bytes("diagnostics are not Git data\n"))
  emit(1,slice(ad,0,2))
  emit(1,slice(ad,2,len(ad)-2))
  expected = fs.readAllBytes(fs.joinPath(root,"request"))
  buf = bytes(16384,0)
  offset = 0
  while offset<len(expected)
#if TARGET_OS == "windows"
    count = bytes(4,0)
    check(readPipe(handle(0xfffffff6),buf,len(buf),count,0),"Peer could not read")
    n = by.readU32LE(count,0)
#else
    n = readPipe(0,buf,len(buf))
#endif
    check(n>0 and by.equals(slice(buf,0,n),slice(expected,offset,n)),"Incorrect peer request")
    offset = offset+n
  end while
  emit(1,fs.readAllBytes(fs.joinPath(root,"reply")))
  return 0
end function

function run(root,repo,action,prior,oid,input,reply)
  ad = wire.pkt(oid+" refs/heads/main\0report-status no-progress\n")+"0000"
  if oid=="" then ad = wire.pkt(s.repeat("0",40)+" capabilities^{}\0report-status no-progress\n")+"0000" end if
  fs.writeAllBytes(fs.joinPath(root,"refs"),bytes(ad))
  fs.writeAllBytes(fs.joinPath(root,"request"),input)
  fs.writeAllBytes(fs.joinPath(root,"reply"),reply)
  job = pipe.start(proc.executablePath(),["--peer",root])
  result = try(ssh.exchange(job,repo,repository.head(repo),action,prior))
  pipe.close(job)
  return result
end function

function test(root)
  check(not ssh.matches("C:\\src\\test") and not ssh.matches("https://example.org/team/repo"),"Unexpected SSH URL detection")
  for each bad in ["ssh://-p/host","ssh://evil@bad@host/a","ssh://name:secret@example.org/repo","ssh://example.org:90000/project","git@host:../repo","git@host:-option","-user@host:repo","git@host:a';echo","git@host:a$who","git@host:repo\n","ssh://host/a%27","git@host://a"]
    check(typeof(try(ssh.parse(bad)))=="error","Unsafe SSH URL accepted")
  end for
  args = ssh.arguments("git@example.org:team/project.git","fetch")
  options = s.join(args," ")
  check(s.contains(options,"StrictHostKeyChecking=yes") and s.contains(options,"BatchMode=yes") and s.contains(options,"PreferredAuthentications=publickey"),"Missing SSH safeguards")
  check(args[len(args)-1]=="git-upload-pack 'team/project.git'","SCP address")
  args = ssh.arguments("ssh://git@example.org:2222/home/project.git","push")
  check(args[len(args)-1]=="git-receive-pack '/home/project.git'" and args[len(args)-4]=="2222","SSH absolute path or port")
  source = fixture.create(root)
  path = fs.joinPath(root,"story.bin")
  fs.writeAllBytes(path,bytes(165000,255))
  idx.stage(source,path)
  tip = commit.create(source,"Binary transfer")
  head = repository.head(source)
  child = fs.joinPath(root,"SSH destination")
  atomic.ensureDirectory(child)
  target = fixture.create(child)
  caps = " report-status no-progress "
  command = wire.want(target,tip,caps,"")
  bundle = pack.encode(source,graph.collect(source,tip,""))
  response = by.concat(bytes(wire.pkt("NAK\n")),bundle)
  check(run(root,target,"fetch","",tip,command,response)==tip,"Failed SSH fetch")
  check(objects.read(target,tip).kind=="commit","Missing fetched commit")
  request = wire.update(source,head,"",caps)
  status = bytes(wire.pkt("unpack ok\n")+wire.pkt("ok refs/heads/main\n")+"0000")
  zero = s.repeat("0",40)
  // Empty destinations advertise a capabilities sentinel rather than a branch.
  check(run(root,source,"push","","",request,status)==tip,"Failed SSH push")
  check(run(root,source,"push","",tip,bytes("0000"),bytes(0,0))==tip,"Failed SSH no-op")
  check(typeof(try(run(root,source,"force",zero,tip,bytes("0000"),bytes(0,0))))=="error","Stale lease accepted")
  alternate = s.repeat("1",40)
  replacement = wire.update(source,head,alternate,caps,"force",alternate)
  check(run(root,source,"force",alternate,alternate,replacement,status)==tip,"Failed SSH force with reviewed lease")
  denied = bytes(wire.pkt("unpack ok\n")+wire.pkt("ng refs/heads/main rejected\n")+"0000")
  check(typeof(try(run(root,source,"push","","",request,denied)))=="error","Rejected push reported as successful")
  print "SSH validation, binary fetch, push, no-op and lease checks OK"
end function

function main(args)
  if args[0]=="--peer" then return peer(args[1]) end if
  test(repository.absolute(args[0]))
  return 0
end function
