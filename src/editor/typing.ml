// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Pure text operations for the Classic and Modern source editors.
package editor.typing
import std.string as s

/// One replacement and the selection after applying it, in normalized text.
struct Edit
  start,
  stop,
  value,
  anchor,
  caret,
end struct

/// Recognize editable MiniLang Classic and Modern source extensions.
/// @param path File path to test.
function source(path)
  if typeof(path) != "string" then return false end if
  name = s.toLowerAscii(path)
  return s.endsWith(name, ".ml") or s.endsWith(name, ".ml2")
end function

/// Walk back to the first character of the containing line.
/// @param text Source text with normalized line endings.
/// @param pos Document character offset.
function line_start(text, pos)
  while pos > 0 and text[pos - 1] != "\n"
    pos = pos - 1
  end while
  return pos
end function

/// Locate the newline or document end after the cursor.
/// @param text Source text with normalized line endings.
/// @param pos Document character offset.
function line_end(text, pos)
  index = s.indexOf(text, "\n", pos)
  if index < 0 then return len(text) end if
  return index
end function

/// Copy leading spaces and tabs without changing the indentation style.
/// @param line Source line without its newline.
function _prefix(line)
  n = 0
  while n < len(line) and (line[n] == " " or line[n] == "\t")
    n = n + 1
  end while
  return s.substr(line, 0, n)
end function

/// Classify the current source line without treating comment/string text as code.
/// @param line Source line without its newline.
function _lex(line)
  escaped = false
  state = ""
  i = 0
  while i < len(line)
    ch = line[i]
    if escaped then
      escaped = false
    else if state == "block" then
      if ch == "*" and i + 1 < len(line) and line[i + 1] == "/" then state = ""; i = i + 1 end if
    else if state != "" then
      if ch == "\\" then escaped = true else if ch == state then state = "" end if
    else if ch == "\"" or ch == "'" then
      state = ch
    else if ch == "/" and i + 1 < len(line) then
      if line[i + 1] == "/" then return "comment" end if
      if line[i + 1] == "*" then state = "block"; i = i + 1 end if
    end if
    i = i + 1
  end while
  return state
end function

/// Choose a matching Classic block terminator for an unfinished header.
/// @param line Source line without its newline.
function _classic_end(line)
  line = s.toLowerAscii(s.trim(line))
  if s.indexOf(line, " end ", 0) >= 0 then return "" end if
  if s.startsWith(line, "if ") and s.endsWith(line, " then") then return "end if" end if
  if s.startsWith(line, "extern ") or s.startsWith(line, "abstract ") then return "" end if
  for each modifier in ["public ", "private ", "protected ", "static ", "override ", "async "]
    if s.startsWith(line, modifier) then line = s.substr(line, len(modifier), len(line) - len(modifier)) end if
  end for
  for each kind in ["function", "for", "while", "switch", "struct", "class", "interface", "enum"]
    if s.startsWith(line, kind + " ") then return "end " + kind end if
  end for
  return ""
end function

/// Insert indentation and a matching closer for an empty source block.
/// @param text Source text with normalized line endings.
/// @param a First included selection offset.
/// @param b Exclusive selection end.
/// @param modern True for .ml2 syntax.
function newline(text, a, b, modern)
  start = line_start(text, a)
  line = s.substr(text, start, a - start)
  indent = _prefix(line)
  step = "  "
  if modern then step = "    " end if
  if s.startsWith(indent, "\t") then step = "\t" end if
  closer = ""
  inner = indent
  trimmed = s.trim(line)
  if _lex(line) == "" then
    if modern and s.endsWith(trimmed, "{") then
      closer = "}"
    else if modern == false then
      closer = _classic_end(line)
      if trimmed == "else" or (s.startsWith(trimmed, "else if ") and s.endsWith(trimmed, " then")) then inner = indent + step end if
    end if
  end if
  if closer != "" then inner = indent + step end if
  first = "\n" + inner
  insert = first
  if closer != "" then
    after = s.trim(s.substr(text, b, line_end(text, b) - b))
    if after == closer or after == closer + ";" then
      insert = first + "\n" + indent
    else if after == "" then
      // Insert a closer only for an empty new block. Leave existing bodies alone.
      next = line_end(text, b) + 1
      if next >= len(text) then
        insert = first + "\n" + indent + closer
      else
        next_line = s.substr(text, next, line_end(text, next) - next)
        if len(_prefix(next_line)) <= len(indent) and s.startsWith(s.trim(next_line), closer) == false then
          insert = first + "\n" + indent + closer
        end if
      end if
    end if
  end if
  return Edit(a, b, insert, a + len(first), a + len(first))
end function

/// Look up the closing delimiter of the supplied opening character.
/// @param ch Character being inspected.
function _pair(ch)
  if ch == "(" then return ")" end if
  if ch == "[" then return "]" end if
  if ch == "{" then return "}" end if
  if ch == "\"" or ch == "'" then return ch end if
  return ""
end function

/// Identify ASCII identifier characters beside a potential pair.
/// @param ch Character being inspected.
function _word_char(ch)
  return s.contains("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_0123456789", ch)
end function

/// Handle quotes, delimiters, indentation and paired deletion. Void means native editing.
/// @param text Source text with normalized line endings.
/// @param a First included selection offset.
/// @param b Exclusive selection end.
/// @param key Typed character code.
/// @param modern True for .ml2 syntax.
function smart(text, a, b, key, modern)
  if key == 13 then return newline(text, a, b, modern) end if
  next = ""
  if b < len(text) then next = text[b] end if
  if key == 8 then
    if a > 0 and a == b and next != "" and _pair(text[a - 1]) == next then return Edit(a - 1, b + 1, "", a - 1, a - 1) end if
    return void
  end if
  ch = decode(bytes(1, key))
  start = line_start(text, a)
  line = s.substr(text, start, a - start)
  context = _lex(line)
  if context == "comment" or context == "block" then return void end if
  if a == b and ch == next and s.contains(")]}\"'", ch) then
    if a > 0 and text[a - 1] == "\\" then return void end if
    return Edit(b, b, "", b + 1, b + 1)
  end if
  closer = _pair(ch)
  if closer == "" or context != "" then return void end if
  if a == b and next != "" and _word_char(next) then return void end if
  if ch == "'" and a > 0 and _word_char(text[a - 1]) then return void end if
  return Edit(a, b, ch + s.substr(text, a, b - a) + closer, a + 1, b + 1)
end function

/// Toggle a line comment on every nonempty selected line.
/// @param text Source text with normalized line endings.
/// @param a First included selection offset.
/// @param b Exclusive selection end.
function comment(text, a, b)
  start = line_start(text, a)
  if b > a and text[b - 1] == "\n" then b = b - 1 end if
  stop = line_end(text, b)
  rows = s.split(s.substr(text, start, stop - start), "\n")
  remove = true
  for each line in rows
    if s.trim(line) != "" and s.startsWith(s.trim(line), "//") == false then remove = false end if
  end for
  for i = 0 to len(rows) - 1
    line = rows[i]
    if s.trim(line) == "" then continue end if
    prefix = _prefix(line)
    n = len(prefix)
    if remove then
      n = n + 2
      if n < len(line) and line[n] == " " then n = n + 1 end if
      rows[i] = prefix + s.substr(line, n, len(line) - n)
    else
      rows[i] = prefix + "// " + s.substr(line, n, len(line) - n)
    end if
  end for
  value = s.join(rows, "\n")
  return Edit(start, stop, value, start, start + len(value))
end function

/// Rectangular range clipped independently at each end of line.
/// @param text Source text with normalized line endings.
/// @param origin Starting line offset.
/// @param current End line offset.
/// @param col Zero-based starting column.
/// @param width Selection width in characters.
function rectangle(text, origin, current, col, width)
  start = origin
  stop = current
  if start > stop then start = current; stop = origin end if
  ranges = []
  while start <= stop
    eol = line_end(text, start)
    left = start + col
    right = left + width
    if left > eol then left = eol end if
    if right > eol then right = eol end if
    ranges = ranges + [[left, right]]
    start = eol + 1
  end while
  return ranges
end function

/// Replace all sorted, non-overlapping selections in a single undoable edit.
/// @param text Source text with normalized line endings.
/// @param ranges Sorted non-overlapping selections.
/// @param input Text to insert at each selection.
/// @param backspace Delete the preceding character at empty carets.
function parallel_edit(text, ranges, input, backspace)
  updated = []
  value = ""
  pos = 0
  for each span in ranges
    a = span[0]
    b = span[1]
    if backspace and a == b and a > pos and text[a - 1] != "\n" then a = a - 1 end if
    if a < pos or b < a or b > len(text) then return void end if
    value = value + s.substr(text, pos, a - pos) + input
    updated = updated + [[len(value), len(value)]]
    pos = b
  end for
  return [value + s.substr(text, pos, len(text) - pos), updated]
end function
