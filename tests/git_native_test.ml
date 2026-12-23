// SPDX-License-Identifier: Apache-2.0

import "../src/git/repository.ml" as repo_api
import "../src/git/index.ml" as index_api
import "../src/git/commit.ml" as commit_api
import "../src/git/status.ml" as status_api
import "../src/git/diff.ml" as diff_api
import "../src/git/history.ml" as history_api

import "./git_workbench_fixture.ml" as fixture
import "../src/git/objects.ml" as objects

function main(args)
  if len(args) < 2 then return 2 end if
  if args[1] == "init" then fixture.create(args[0]); return 0 end if
  repo = repo_api.open(args[0])
  if typeof(repo) != "struct" then print "repository: " + repo.message; return 1 end if
  operation = args[1]
  if operation == "cat" and len(args) == 3 then
    entry = status_api.findTree(status_api.headEntries(repo),args[2])
    if entry is void then return 1 end if
    print decode(objects.read(repo,entry.oid).data,"utf-8")
    return 0
  end if
  if operation == "stage" then
    if len(args) < 3 then return 2 end if
    oid = index_api.stage(repo, args[2])
    if typeof(oid) != "string" then print "stage: " + oid.message; return 1 end if
    print oid
    return 0
  end if
  if operation == "stale-save" then
    if len(args) < 3 then return 2 end if
    oldState = index_api.load(repo)
    if typeof(oldState) != "struct" then return 1 end if
    oid = index_api.stage(repo, args[2])
    if typeof(oid) != "string" then return 1 end if
    result = try(index_api.save(repo, oldState.entries, oldState))
    if typeof(result) != "error" then print "stale index update was accepted"; return 1 end if
    print "stale update rejected"
    return 0
  end if
  if operation == "unstage" then
    if len(args) < 3 then return 2 end if
    result = commit_api.unstage(repo, args[2])
    if typeof(result) == "error" then print "unstage: " + result.message; return 1 end if
    return 0
  end if
  if operation == "delete" then
    if len(args) < 3 then return 2 end if
    result = commit_api.stageDeletion(repo, args[2])
    if typeof(result) == "error" then print "delete: " + result.message; return 1 end if
    return 0
  end if
  if operation == "commit" then
    oid = commit_api.create(repo, "Native MiniLang commit")
    if typeof(oid) != "string" then print "commit: " + oid.message; return 1 end if
    print oid
    return 0
  end if
  if operation == "status" then
    changes = status_api.changes(repo)
    if typeof(changes) != "array" then print "status: " + changes.message; return 1 end if
    if len(changes) > 0 then
      for i = 0 to len(changes) - 1
        change = changes[i]
        code = change.staged + change.working
        if change.staged == "" then code = " " + change.working end if
        if change.working == "" then code = change.staged + " " end if
        if change.untracked then code = "??" end if
        print code + " " + change.path
      end for
    end if
    return 0
  end if
  if operation == "diff" then
    if len(args) < 3 then return 2 end if
    output = diff_api.working(repo, args[2])
    if typeof(output) != "string" then print "diff: " + output.message; return 1 end if
    print output
    return 0
  end if
  if operation == "history" then
    commits = history_api.recent(repo, 2)
    if typeof(commits) != "array" or len(commits) < 1 then return 1 end if
    print commits[0].oid + " " + commits[0].subject
    return 0
  end if
  print "Unknown operation: " + operation
  return 2
end function
