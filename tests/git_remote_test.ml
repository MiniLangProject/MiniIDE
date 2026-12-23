// SPDX-License-Identifier: Apache-2.0
//! Isolated origin fixtures. No network, external Git client or configured credentials.
import std.fs as fs
import std.string as s
import "git_workbench_fixture.ml" as fixture
import "../src/git/atomic.ml" as atomic
import "../src/git/commit.ml" as commit
import "../src/git/index.ml" as idx
import "../src/git/remote.ml" as remote
import "../src/git/repository.ml" as repository
import "../src/git/objects.ml" as objects
import "../src/git/remote_graph.ml" as graph
import "../src/git/remote_pack.ml" as pack
import "../src/git/remote_wire.ml" as wire
import "../src/git/remote_http.ml" as http
import std.bytes as by

function check(value,msg)
  if not value then return error(9431,msg) end if
end function

function refuse(result,msg)
  check(typeof(result)=="error",msg)
end function

function client(root,name,url)
  path = fs.joinPath(root,name)
  atomic.ensureDirectory(path)
  repo = fixture.create(path)
  config = fs.joinPath(repo.commonDir,"config")
  fs.writeAllText(config,fs.readAllText(config)+"[remote \"origin\"]\n\turl = "+url+"\n")
  return repo
end function

function add(repo,text)
  path = fs.joinPath(repo.root,"story.ml")
  fs.writeAllText(path,text)
  idx.stage(repo,path)
  return commit.create(repo,"Change story")
end function

function push(repo)
  return remote.sync(repo,"push",remote.destination(repo,"push"))
end function

function test(root)
  dir = fs.joinPath(root,"bare origin")
  atomic.ensureDirectory(dir)
  for each name in ["objects","refs"]
    atomic.ensureDirectory(fs.joinPath(dir,name))
  end for
  fs.writeAllText(fs.joinPath(dir,"HEAD"),"ref: refs/heads/main\n")
  fs.writeAllText(fs.joinPath(dir,"config"),"[core]\nbare = true\n")
  origin = repository.Repository(dir,dir,dir,"sha1")
  a = client(root,"source",dir)
  b = client(root,"other",dir)
  first = add(a,"hello\n")
  refuse(try(remote.destination(a,"force")),"Force without tracked tip")
  refuse(try(remote.sync(a,"push")),"Unconfirmed push")
  refuse(try(remote.sync(b,"fetch")),"Fetched nonexistent branch")
  print push(a)
  check(repository.resolveRef(origin,"refs/heads/main")==first,"Missing remote ref")
  print remote.sync(b,"fetch")
  check(repository.resolveRef(b,"refs/remotes/origin/main")==first,"Missing tracking ref")
  check(repository.head(b)[1]=="" and not fs.exists(fs.joinPath(b.root,"story.ml")),"Fetch touched worktree")
  check(objects.read(b,first).kind=="commit","Missing commit")
  old = remote.destination(a,"push")
  second = add(a,"world\n")
  refuse(try(remote.sync(a,"fetch",old)),"Stale fetch accepted")
  bundle = pack.encode(a,graph.collect(a,second,""))
  received = pack.unpack(b,bundle)
  check(received.size == 6 and received.has(second),"Incomplete pack")
  check(graph.collect(b,second,"",received).size == 6,"Invalid object graph")
  parts = http.parse("https://example.org:8443/path/repo.git")
  check(parts[0]=="example.org" and parts[1]==8443 and parts[2]=="/path/repo.git","HTTPS address parsing")
  refuse(try(http.parse("https://user:token@example.org/x")),"Embedded token accepted")
  advert = wire.pkt("# service=git-upload-pack\n")+"0000"+wire.pkt(second+" HEAD\0ofs-delta object-format=sha1\n")+wire.pkt(second+" refs/heads/main\n")+"0000"
  refs = wire.advertised(b,"git-upload-pack","refs/heads/main",bytes(advert))
  check(refs[0]==second and s.contains(refs[1]," ofs-delta "),"Git service advertisement")
  request = wire.want(b,second,refs[1],first)
  check(s.contains(decode(request,"utf-8"),"have "+first),"No have line")
  wire.fetched(b,by.concat(bytes(wire.pkt("NAK\n")),bundle),second,first)
  check(objects.read(b,second).kind=="commit","Missing fetched commit")
  reply = wire.pkt("unpack ok\n")+wire.pkt("ok refs/heads/main\n")+"0000"
  check(wire.accepted(bytes(reply),"refs/heads/main"),"Push acknowledgement")
  refuse(try(wire.accepted(bytes(reply),"refs/heads/another")),"Wrong branch accepted")
  sent = wire.update(a,repository.head(a),first," report-status ")
  check(by.indexOf(sent,bytes("0000PACK"),0)>0,"Missing receive-pack data")
  print "Smart HTTP packet and pack roundtrip OK"
  bundle[13] = bundle[13] ^ 1
  refuse(try(pack.unpack(b,bundle)),"Corrupted pack accepted")
  refuse(try(remote.sync(a,"push",old)),"Stale push accepted")
  lock = fs.joinPath(dir,"refs/heads/main.lock")
  fs.writeAllText(lock,"locked")
  refuse(try(push(a)),"Remote lock ignored")
  check(repository.head(origin)[1]==first and fs.readAllText(lock)=="locked","Concurrent update overwritten")
  fs.delete(lock)
  print push(a)
  add(b,"different\n")
  refuse(try(push(b)),"Non-fast-forward push accepted")
  check(repository.head(origin)[1]==second,"Remote history overwritten")
  print remote.sync(b,"fetch")
  check(repository.resolveRef(b,"refs/remotes/origin/main")==second,"Incremental fetch")
  shown = remote.destination(b,"force")
  refuse(try(remote.sync(b,"force",remote.destination(b,"push"))),"Reused ordinary confirmation")
  third = add(a,"concurrent change\n")
  print push(a)
  refuse(try(remote.sync(b,"force",shown)),"Overwrote concurrent remote edit")
  check(repository.head(origin)[1]==third,"Remote tip changed on stale lease")
  print remote.sync(b,"fetch")
  refuse(try(remote.sync(b,"force",shown)),"Reused stale review after fetch")
  safe = remote.destination(b,"force")
  check(s.contains(safe,third) and s.contains(safe,repository.head(b)[1]),"Missing lease details")
  refusedWire = try(wire.update(b,repository.head(b),third," report-status ","force",second))
  refuse(refusedWire,"Wire accepted a stale lease")
  request = wire.update(b,repository.head(b),third," report-status ","force",third)
  check(by.indexOf(request,bytes(third+" "+repository.head(b)[1]),0)==4,"Wire lost advertised old ID")
  configPath = fs.joinPath(dir,"config")
  original = fs.readAllText(configPath)
  fs.writeAllText(configPath,original+"[receive]\ndenyNonFastForwards = true\n")
  refuse(try(remote.sync(b,"force",safe)),"Bypassed local receive policy")
  fs.writeAllText(configPath,original)
  print remote.sync(b,"force",safe)
  check(repository.head(origin)[1]==repository.head(b)[1],"Lease push failed")
  refuse(try(remote.sync(b,"force",safe)),"Replayed old lease")
  print "Force-with-lease checks OK"
  c = client(root,"third","../source")
  print remote.sync(c,"fetch")
  add(c,"local\n")
  refuse(try(push(c)),"Push to non-bare origin")
  unsafe = client(root,"bad","https://secret@invalid.local/test")
  refuse(try(remote.destination(unsafe,"push")),"Accepted embedded credential")
  print "Native origin fetch and fast-forward push OK"
end function

function main(args)
  test(args[0])
  return 0
end function
