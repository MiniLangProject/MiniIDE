// SPDX-License-Identifier: Apache-2.0
//! Integration tests using a fresh repository and no external programs.

import std.fs as fs
import std.string as s
import "./git_workbench_fixture.ml" as fixture
import "../src/git/atomic.ml" as atomic
import "../src/git/changes.ml" as changes
import "../src/git/commit.ml" as commit
import "../src/git/index.ml" as idx
import "../src/git/objects.ml" as objects
import "../src/git/repository.ml" as repository
import "../src/git/workbench.ml" as git
import "../src/git/timeline.ml" as timeline

function check(condition,label)
  if not condition then return error(9421,"FAIL: "+label) end if
end function

function conflict(repo, file)
  path = idx.relativePath(repo,file)
  original = objects.write(repo,"blob",bytes("// initial\n"))
  ours = objects.write(repo,"blob",bytes("// local\n"))
  incoming = objects.write(repo,"blob",bytes("// incoming\n"))
  state = idx.load(repo)
  entries = state.entries + [idx.IndexEntry(path,original,0x81A4,1,void),idx.IndexEntry(path,ours,0x81A4,2,void),idx.IndexEntry(path,incoming,0x81A4,3,void)]
  idx.save(repo,entries,state)
  return fs.writeAllText(file,"<<<<<<< HEAD\n// local\n=======\n// incoming\n>>>>>>> incoming\n")
end function

function branch(root,action,name,next = "")
  return git.request(root,["branch",action,name,next])
end function

function compare(root,mode,path,rev = "",overlay = void)
  return git.request(root,["compare",mode,path,rev,overlay])
end function

function refused(value, label)
  check(typeof(value) == "error",label)
end function

function run(root)
  repo = fixture.create(root)
  file = fs.joinPath(root,"brackets[1].ml2")
  original = "head\noriginal\ntail\n"
  fs.writeAllText(file,original)
  idx.stage(repo,file)
  base = commit.create(repo,"initial")
  print "Created " + base
  fs.writeAllText(file,"head\nstage\ntail\n")
  idx.stage(repo,file)
  fs.writeAllText(file,"head\nwork\ntail\n")
  reply = compare(root,"working",file)
  check(reply[4][0][1] == "stage\n" and reply[4][0][2] == "work\n","working comparison")
  reply = compare(root,"staged",file)
  check(reply[4][0][1] == "original\n" and reply[4][0][2] == "stage\n","staged comparison")
  check(compare(root,"working",file,"","unsaved")[3] == "unsaved","editor overlay")
  check(fs.readAllText(file) == "head\nwork\ntail\n","unsaved content must stay in memory")
  check(git.request(root,["history"])[1][0][1] == base,"history")
  check(git.request(root,["files",base])[1][0][0] == "brackets[1].ml2","changed files")
  check(compare(root,"commit",file,base)[4][0][1] == "","root commit")
  refused(try(compare(root,"working",fs.joinPath(root,"../outside"))),"path traversal")
  for each pair in [["a\nb\nc","a\nX\nc\n"],["","b"],["x\n",""],["a\nb\nc\nd\ne\n","a\nf\nc\ng\ne\n"]]
    result = changes.chunks(pair[0],pair[1])
    for i = 0 to 1
      text = ""
      for each part in result[0]
        text = text + part[0] + part[i+1]
      end for
      check(text + result[1] == pair[i],"lossless diff")
    end for
  end for
  print "Visual comparisons OK"
  fs.writeAllText(file,original)
  idx.stage(repo,file)
  branch(root,"create","main","group/topic")
  branch(root,"rename","group/topic","work")
  check(len(git.request(root,["branches"])[1]) == 2,"branch count")
  branch(root,"switch","work")
  check(repository.head(repo)[0] == "work","switched HEAD")
  fs.writeAllText(file,"changed")
  refused(try(branch(root,"switch","main")),"dirty checkout")
  check(fs.readAllText(file) == "changed","preserved dirty file")
  idx.stage(repo,file)
  refused(try(branch(root,"switch","main")),"staged checkout")
  added = fs.joinPath(root,"other.ml")
  fs.writeAllText(added,"other")
  idx.stage(repo,added)
  second = commit.create(repo,"second")
  branch(root,"switch","main")
  check(fs.readAllText(file) == original and not fs.exists(added),"restored content")
  refused(try(branch(root,"delete","work")),"unmerged branch")
  fs.writeAllText(added,"untracked")
  refused(try(branch(root,"switch","work")),"untracked checkout")
  check(fs.readAllText(added) == "untracked" and fs.readAllText(file) == original,"preserved untracked file")
  fs.delete(added)
  lock = fs.joinPath(repo.gitDir,"index.lock")
  fs.writeAllText(lock,"in use")
  refused(try(branch(root,"switch","work")),"index lock")
  check(fs.readAllText(lock) == "in use" and fs.readAllText(file) == original,"preserved lock")
  fs.delete(lock)
  blocked = fs.joinPath(repo.gitDir,"HEAD.miniide-previous")
  fs.writeAllText(blocked,"in use")
  refused(try(branch(root,"switch","work")),"forced rollback")
  check(fs.readAllText(file) == original and not fs.exists(added) and repository.head(repo)[0] == "main","checkout rollback")
  fs.delete(blocked)
  branch(root,"switch","work")
  check(fs.readAllText(added) == "other" and fs.readAllText(file) == "changed","checkout added files")
  branch(root,"rename","work","topic")
  check(repository.head(repo)[0] == "topic","rename current branch")
  branch(root,"create","main","temp")
  branch(root,"delete","temp")
  refused(try(branch(root,"create","main","a/../evil")),"invalid name")
  packed = fs.joinPath(repo.gitDir,"packed-refs")
  fs.writeAllText(packed,base + " refs/heads/packed\n")
  branch(root,"rename","packed","formerly-packed")
  check(repository.resolveRef(repo,"refs/heads/packed") == "" and repository.resolveRef(repo,"refs/heads/formerly-packed") == base,"packed refs")
  print "Branches and checkout rollback OK"
  branch(root,"switch","main")
  fs.writeAllText(file,"local")
  idx.stage(repo,file)
  localTip = commit.create(repo,"local edit")
  fs.writeAllText(fs.joinPath(repo.gitDir,"MERGE_HEAD"),second+"\n")
  file = fs.joinPath(root,"z.ml")
  conflict(repo,file)
  check(len(git.request(root,["conflicts"])[1]) == 1,"list unresolved paths")
  reply = compare(root,"conflict",file)
  check(reply[4][0][1] == "// local\n" and reply[4][0][2] == "// incoming\n","conflict sides")
  refused(try(git.request(root,["resolve",file,fs.readAllText(file)])),"markers remain")
  chosen = "// local\n// incoming\n"
  fs.writeAllText(file,chosen)
  refused(try(git.request(root,["resolve",file,"stale"])),"stale resolution")
  git.request(root,["resolve",file,chosen])
  check(len(git.request(root,["conflicts"])[1]) == 0,"staged resolution")
  both = "<<<<<<< a\none\n||||||| base\nbase\n=======\ntwo\n>>>>>>> b\n"
  parts = changes.conflicts(both+"middle\n"+both+"end")
  check(parts[0][1][0] == "middle\n" and parts[0][1][1] == "one\n" and parts[1] == "end","diff3")
  merged = commit.create(repo,"merge")
  revision = timeline.revision(repo,merged)
  check(len(revision.parents) == 2 and revision.parents[0] == localTip and revision.parents[1] == second,"both merge parents")
  check(not fs.exists(fs.joinPath(repo.gitDir,"MERGE_HEAD")),"merge completed")
  check(len(git.request(root,["history"])[1]) == 4,"history follows both parents")
  branch(root,"delete","topic")
  print "Native Git workbench OK"
end function

function main(args)
  root = args[0]
  if len(args) > 1 then
    if args[1] == "fixture" then
      repo = fixture.create(root)
      idx.stage(repo,fs.joinPath(root,"app.ml2"))
      commit.create(repo,"base")
      conflict(repo,fs.joinPath(root,"conflict.ml"))
      return 0
    end if
    if args[1] == "check-conflict" then
      check(git.request(root,["conflicts"])[1][0][0] == "conflict.ml","unmerged file retained")
      return 0
    end if
    return 2
  end if
  run(root)
  return 0
end function
