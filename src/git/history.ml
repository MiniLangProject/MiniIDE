// SPDX-License-Identifier: Apache-2.0

//! Follow the first-parent Git commit history without external commands.

package git.history

import std.string as s
import "objects.ml" as objects
import "repository.ml" as repo_api

/// One commit displayed in MiniIDE.
struct CommitInfo
  /// Complete commit object ID.
  oid
  /// First parent object ID, if any.
  parent
  /// Author identity line.
  author
  /// First line of commit message.
  subject
end struct

/// Read recent commits from HEAD along the first-parent chain.
/// @param repo Open repository.
/// @param limit Maximum commits to return.
function recent(repo, limit)
  if typeof(limit) != "int" or limit < 1 then limit = 30 end if
  if limit > 200 then limit = 200 end if
  head = repo_api.head(repo)
  if typeof(head) == "error" then return head end if
  oid = head[1]
  result = []
  while oid != "" and len(result) < limit
    commit = objects.read(repo, oid)
    if typeof(commit) == "error" then return commit end if
    if commit.kind != "commit" then break end if
    text = decode(commit.data, "utf-8")
    if typeof(text) != "string" then break end if
    lines = s.split(text, "\n")
    parent = ""
    author = ""
    subject = ""
    inMessage = false
    for i = 0 to len(lines) - 1
      line = lines[i]
      if inMessage then
        if subject == "" then subject = line end if
        break
      end if
      if line == "" then inMessage = true end if
      if parent == "" and s.startsWith(line, "parent ") then parent = s.substr(line, 7, len(line) - 7) end if
      if s.startsWith(line, "author ") then author = s.substr(line, 7, len(line) - 7) end if
    end for
    result = result + [CommitInfo(oid, parent, author, subject)]
    oid = parent
  end while
  return result
end function
