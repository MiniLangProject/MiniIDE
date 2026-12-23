// SPDX-License-Identifier: Apache-2.0
//! Isolated merge and rebase checks with real commits and index files.
import std.fs as fs
import std.string as s
import std.bytes as by
import "./git_workbench_fixture.ml" as fixture
import "../src/git/branches.ml" as branches
import "../src/git/commit.ml" as commit
import "../src/git/index.ml" as idx
import "../src/git/integrate.ml" as integrate
import "../src/git/objects.ml" as objects
import "../src/git/repository.ml" as repository
import "../src/git/timeline.ml" as timeline
import "../src/git/transaction.ml" as tx

function check(ok,label)
  if not ok then return error(9423,"FAIL "+label) end if
end function

function refused(value,label)
  check(typeof(value) == "error",label)
end function

function save(repo,path,content,message)
  fs.writeAllText(path,content)
  idx.stage(repo,path)
  return commit.create(repo,message)
end function

function run(repo,action,branch,oid)
  head = repository.head(repo)
  return integrate.run(repo,action,"refs/heads/"+branch,oid,head[2],head[1])
end function

function main(args)
  repo = fixture.create(args[0])
  file = fs.joinPath(repo.root,"app.ml")
  other = fs.joinPath(repo.root,"extra.ml")
  original = "one\ntwo\nthree\nfour\n"
  local = "ours\ntwo\nthree\nfour\n"
  remote = "one\ntwo\nthree\ntheirs\n"
  merged = "ours\ntwo\nthree\ntheirs\n"
  base = save(repo,file,original,"base")
  branches.update(repo,"create","main","other")
  branches.update(repo,"switch","other","")
  upstream = save(repo,file,remote,"remote")
  branches.update(repo,"switch","main","")
  first = save(repo,file,local,"local\n\nDetailed text")
  second = save(repo,other,"extra","added")
  branches.update(repo,"create","main","before")
  check(len(integrate.targets(repo)) == 2,"candidate branches")
  refused(try(run(repo,"merge","other",base)),"stale target")
  refused(try(integrate.run(repo,"rebase","refs/heads/other",upstream,"refs/heads/main",first)),"stale local")
  fs.writeAllText(file,"dirty")
  refused(try(run(repo,"merge","other",upstream)),"dirty worktree")
  idx.stage(repo,file)
  refused(try(run(repo,"rebase","other",upstream)),"dirty index")
  check(fs.readAllText(file) == "dirty" and repository.head(repo)[1] == second,"edits preserved")
  fs.writeAllText(file,local)
  idx.stage(repo,file)
  rollback = tx.checked(repo.commonDir,"refs/heads/main.miniide-previous")
  fs.writeAllText(rollback,"occupied")
  refused(try(run(repo,"merge","other",upstream)),"ref publish failure")
  orig = fs.joinPath(repo.gitDir,"ORIG_HEAD")
  check(not fs.exists(orig) and fs.readAllText(file) == local and repository.head(repo)[1] == second,"rollback")
  fs.delete(rollback)
  print run(repo,"merge","other",upstream)
  tip = repository.head(repo)[1]
  history = timeline.revision(repo,tip)
  check(len(history.parents) == 2 and history.parents[0] == second and history.parents[1] == upstream,"merge parents")
  check(fs.readAllText(file) == merged and fs.readAllText(other) == "extra","three-way text")
  check(s.trim(fs.readAllText(orig)) == second,"old head")
  check(run(repo,"merge","other",upstream) == "Already up to date.","already merged")
  fs.writeAllText(file,"unsaved")
  refused(try(run(repo,"merge","other",upstream)),"dirty no-op")
  fs.writeAllText(file,merged)
  branches.update(repo,"switch","before","")
  config = fs.joinPath(repo.gitDir,"config")
  fs.writeAllText(config,s.replaceAll(fs.readAllText(config),"Tester","Replayer"))
  fs.writeAllText(fs.joinPath(repo.gitDir,"packed-refs"),upstream+" refs/remotes/origin/other\n")
  candidates = integrate.targets(repo)
  check(len(candidates) == 3,"packed origin")
  for each row in candidates
    if row[1] == "refs/remotes/origin/other" then
      print integrate.run(repo,"rebase",row[1],row[2],row[3],row[4])
    end if
  end for
  rebased = repository.head(repo)
  check(rebased[0] == "before" and rebased[1] != second,"rebased current branch")
  check(fs.readAllText(file) == merged and fs.readAllText(other) == "extra","replayed both edits")
  replay = timeline.revision(repo,rebased[1])
  check(len(replay.parents) == 1 and replay.tree == history.tree,"rebased tree")
  ancestor = timeline.revision(repo,replay.parents[0])
  check(len(ancestor.parents) == 1 and ancestor.parents[0] == upstream,"onto target")
  body = decode(objects.read(repo,replay.parents[0]).data,"utf-8")
  check(s.endsWith(body,"\n\nlocal\n\nDetailed text\n"),"message")
  check(s.contains(body,"author Tester <") and s.contains(body,"committer Replayer <"),"original author")
  check(integrate._base(repo,tip,rebased[1]) == upstream,"history across a merge")
  refused(try(integrate._result(repo,"rebase",tip,"refs/heads/before",rebased[1])),"nonlinear rebase")
  twin = integrate._result(repo,"merge",upstream,"refs/heads/main",second)[0]
  refused(try(integrate._base(repo,tip,twin)),"ambiguous merge bases")
  branches.update(repo,"switch","other","")
  fs.writeAllText(other,"untracked")
  refused(try(run(repo,"merge","main",tip)),"untracked collision")
  check(fs.readAllText(other) == "untracked","untracked preserved")
  fs.delete(other)
  print run(repo,"merge","main",tip)
  check(repository.head(repo)[1] == tip,"fast-forward")
  branches.update(repo,"create","other","conflict")
  theirs = save(repo,file,"theirs","incoming")
  branches.update(repo,"switch","conflict","")
  ours = save(repo,file,"ours","current")
  indexFile = fs.joinPath(repo.gitDir,"index")
  snapshot = fs.readAllBytes(indexFile)
  for each action in ["merge","rebase"]
    refused(try(run(repo,action,"other",theirs)),"overlap "+action)
    check(fs.readAllText(file) == "ours" and repository.head(repo)[1] == ours,"conflict preserved worktree")
    check(by.equals(snapshot,fs.readAllBytes(indexFile)),"conflict preserved index")
  end for
  check(integrate._combine("A\nB\nC","A\ninsert\nB\nC","A\nB\nZ","f") == "A\ninsert\nB\nZ","line offsets")
  refused(try(integrate._combine("A\n","B\nA\n","C\nA\n","f")),"insert collision")
  refused(try(integrate._combine("A\n","A","A\nB\n","f")),"newline collision")
  print "Native Git merge and rebase OK"
  return 0
end function
