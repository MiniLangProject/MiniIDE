// SPDX-License-Identifier: Apache-2.0
//! Bounded line comparisons and merge-marker parsing for visual Git review.
package git.changes

import std.string as s
import std.array as arr

/// @internal
function _lines(text)
  if text == "" then return [] end if
  lines = s.split(text, "\n")
  if len(lines) == 1 then return lines end if
  for i = 0 to len(lines)-2
    lines[i] = lines[i] + "\n"
  end for
  if lines[len(lines)-1] == "" then return arr.slice(lines, 0, len(lines)-1) end if
  return lines
end function

/// @internal
function _part(lines, first, last)
  if last <= first then return "" end if
  return s.join(arr.slice(lines, first, last-first), "")
end function

/// @internal
function _anchor(a, b, x, y, n, m)
  // Look ahead at most 128 lines on either side. An equal pair of lines is
  // a stronger resynchronization point than an isolated brace or blank line.
  fallback = void
  for d = 1 to 128
    for i = 0 to d
      j = d - i
      if x+i >= n or y+j >= m or a[x+i] != b[y+j] then continue end if
      if x+i+1 < n and y+j+1 < m and a[x+i+1] == b[y+j+1] then return [x+i, y+j] end if
      if fallback is void then fallback = [x+i, y+j] end if
    end for
    if d >= 8 and typeof(fallback) == "array" then return fallback end if
  end for
  if typeof(fallback) == "array" then return fallback end if
  // Preserve any common suffix when a large replacement exceeds the window.
  while n > x and m > y and a[n-1] == b[m-1]
    n = n-1
    m = m-1
  end while
  return [n,m]
end function

/// Partition a comparison into context and independently reviewable edits.
/// @param before Baseline text with normalized line endings.
/// @param after New document or unsaved editor contents.
function chunks(before, after)
  a = _lines(before)
  b = _lines(after)
  n = len(a)
  m = len(b)
  if n > 30000 or m > 30000 then return error(9410, "Too many lines for interactive comparison.") end if
  result = []
  x = 0
  y = 0
  common = 0
  while x < n or y < m
    if x < n and y < m and a[x] == b[y] then x = x+1; y = y+1; continue end if
    next = [n,m]
    if x < n and y < m then next = _anchor(a,b,x,y,n,m) end if
    result = result + [[_part(a,common,x), _part(a,x,next[0]), _part(b,y,next[1]), x+1, y+1]]
    if len(result) > 500 then return error(9410, "More than 500 changes. Use the line diff.") end if
    x = next[0]
    y = next[1]
    common = x
  end while
  return [result, _part(a,common,n)]
end function

/// @internal
function _marker(line)
  if len(line) < 7 then return "" end if
  ch = line[0]
  if ch != "<" and ch != "=" and ch != ">" and ch != "|" then return "" end if
  i = 1
  while i < len(line) and line[i] == ch i = i+1 end while
  if i < 7 or (i < len(line) and line[i] != " " and line[i] != "\n") then return "" end if
  return s.substr(line, 0, i)
end function

/// Reject unresolved markers when staging a reviewed file.
/// @param text Saved document with normalized line endings.
function hasMarkers(text)
  for each line in s.split(text,"\n")
    if _marker(line) != "" then return true end if
  end for
  return false
end function

/// Parse merge and diff3 conflicts while retaining unchanged text verbatim.
/// @param text Worktree or editor contents with normalized line endings.
function conflicts(text)
  lines = _lines(text)
  if len(lines) == 0 then return [[],""] end if
  result = []
  state = 0
  start = 0
  opening = 0
  width = 0
  bound = -1
  separator = 0
  for i = 0 to len(lines)-1
    mark = _marker(lines[i])
    if mark == "" then continue end if
    ch = mark[0]
    if state == 0 then
      if ch == "<" then
        state = 1
        width = len(mark)
        opening = i
        bound = -1
      end if
    else if len(mark) != width then
      return error(9410, "Inconsistent conflict markers.")
    else if ch == "|" and state == 1 then
      bound = i
      state = 2
    else if ch == "=" and (state == 1 or state == 2) then
      if bound < 0 then bound = i end if
      separator = i
      state = 3
    else if ch == ">" and state == 3 then
      result = result + [[_part(lines,start,opening), _part(lines,opening+1,bound), _part(lines,separator+1,i), opening+2,separator+2]]
      if len(result) > 500 then return error(9410, "Too many conflicts for interactive review.") end if
      start = i+1
      state = 0
    else
      return error(9410, "Nested or malformed conflict. Review the file manually.")
    end if
  end for
  if state != 0 then return error(9410, "Incomplete conflict markers.") end if
  return [result, _part(lines,start,len(lines))]
end function
