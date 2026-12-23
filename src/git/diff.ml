// SPDX-License-Identifier: Apache-2.0

//! Native line diff for Git working and staged file previews.

package git.diff

import std.fs as fs
import std.string as s
import "index.ml" as index_api
import "objects.ml" as objects
import "status.ml" as status_api

/// Diff error code.
const DIFF_ERR = 9406

/// Build a readable line diff with the whole file as context.
/// @param before Previous file bytes.
/// @param after New file bytes.
/// @param oldName Previous label.
/// @param newName New label.
function render(before, after, oldName, newName)
  if typeof(before) != "bytes" or typeof(after) != "bytes" then return error(DIFF_ERR, "Diff inputs must be bytes") end if
  if len(before) > 0 then
    for i = 0 to len(before) - 1
      if before[i] == 0 then return "Binary file changed: " + newName end if
    end for
  end if
  if len(after) > 0 then
    for i = 0 to len(after) - 1
      if after[i] == 0 then return "Binary file changed: " + newName end if
    end for
  end if
  oldText = decode(before, "utf-8")
  newText = decode(after, "utf-8")
  if typeof(oldText) != "string" or typeof(newText) != "string" then return "Binary or non-UTF-8 file changed: " + newName end if
  oldLines = []
  newLines = []
  if oldText != "" then oldLines = s.split(s.replaceAll(oldText, "\r\n", "\n"), "\n") end if
  if newText != "" then newLines = s.split(s.replaceAll(newText, "\r\n", "\n"), "\n") end if
  n = len(oldLines)
  m = len(newLines)
  result = "--- " + oldName + "\r\n+++ " + newName + "\r\n"
  if n * m > 2000000 or n + m > 5000 then return result + "Diff is too large for the built-in line viewer.\r\n" end if
  width = m + 1
  table = array((n + 1) * width, 0)
  i = n - 1
  while i >= 0
    j = m - 1
    while j >= 0
      slot = i * width + j
      if oldLines[i] == newLines[j] then
        table[slot] = 1 + table[(i + 1) * width + j + 1]
      else
        left = table[(i + 1) * width + j]
        right = table[i * width + j + 1]
        if left > right then table[slot] = left else table[slot] = right end if
      end if
      j = j - 1
    end while
    i = i - 1
  end while
  result = result + "@@ -1," + n + " +1," + m + " @@\r\n"
  i = 0
  j = 0
  while i < n or j < m
    if i < n and j < m and oldLines[i] == newLines[j] then
      result = result + " " + oldLines[i] + "\r\n"
      i = i + 1
      j = j + 1
    else
      if j < m and (i >= n or table[i * width + j + 1] >= table[(i + 1) * width + j]) then
        result = result + "+" + newLines[j] + "\r\n"
        j = j + 1
      else
        result = result + "-" + oldLines[i] + "\r\n"
        i = i + 1
      end if
    end if
  end while
  return result
end function

/// Return a working-tree diff against the index.
/// @param repo Open repository.
/// @param path Repository-relative file.
function working(repo, path)
  index = index_api.load(repo)
  if typeof(index) == "error" then return index end if
  entry = index_api.find(index, path)
  before = bytes(0, 0)
  if typeof(entry) == "struct" then
    obj = objects.read(repo, entry.oid)
    if typeof(obj) == "error" then return obj end if
    before = obj.data
  end if
#if TARGET_OS == "linux"
  file = fs.joinPath(repo.root, path)
#else
  file = fs.joinPath(repo.root, s.replaceAll(path, "/", "\\"))
#endif
  after = bytes(0, 0)
  if fs.isFile(file) then
    after = fs.readAllBytes(file)
    if typeof(after) != "bytes" then return error(DIFF_ERR, "Could not read worktree file") end if
    after = index_api.normalizedBlob(repo, path, after)
  end if
  return render(before, after, "index/" + path, "worktree/" + path)
end function

/// Return a staged diff against the committed HEAD tree.
/// @param repo Open repository.
/// @param path Repository-relative file.
function staged(repo, path)
  head = status_api.headEntries(repo)
  if typeof(head) == "error" then return head end if
  old = status_api.findTree(head, path)
  before = bytes(0, 0)
  if typeof(old) == "struct" then
    obj = objects.read(repo, old.oid)
    if typeof(obj) == "error" then return obj end if
    before = obj.data
  end if
  index = index_api.load(repo)
  if typeof(index) == "error" then return index end if
  entry = index_api.find(index, path)
  after = bytes(0, 0)
  if typeof(entry) == "struct" then
    obj = objects.read(repo, entry.oid)
    if typeof(obj) == "error" then return obj end if
    after = obj.data
  end if
  return render(before, after, "HEAD/" + path, "index/" + path)
end function
