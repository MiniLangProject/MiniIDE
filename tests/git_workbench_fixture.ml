// SPDX-License-Identifier: Apache-2.0
//! Make private, disposable repositories without external commands.
package tests.git_workbench_fixture

import std.fs as fs
import "../src/git/atomic.ml" as atomic
import "../src/git/repository.ml" as repository

function create(root)
  dir = fs.joinPath(root,".git")
  if fs.exists(dir) then return error(9420,"Expected a fresh test directory.") end if
  atomic.ensureDirectory(dir)
  for each name in ["refs","objects"]
    atomic.ensureDirectory(fs.joinPath(dir,name))
  end for
  atomic.ensureDirectory(fs.joinPath(fs.joinPath(dir,"refs"),"heads"))
  fs.writeAllText(fs.joinPath(dir,"HEAD"),"ref: refs/heads/main\n")
  fs.writeAllText(fs.joinPath(dir,"config"),"[core]\n\trepositoryformatversion = 0\n\tautocrlf = false\n\tfilemode = false\n[user]\n\tname = Tester\n\temail = test@example.org\n")
  return repository.open(root)
end function
