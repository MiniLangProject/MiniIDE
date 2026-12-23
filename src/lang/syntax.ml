// Copyright 2026 Nils Kopal
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

//! Provides lang syntax facilities for this project.

package lang.syntax

// Lightweight MiniLang line highlighter.

import std.string as s

/// Represents the segment data used by the lang syntax module.
struct Segment
  /// Stores the text value associated with segment.
  text,
  /// Stores the kind value associated with segment.
  kind,
end struct

/// Stores module-wide keywords state for the lang syntax module.
_keywords = [
"print", "if", "then", "else", "end", "while", "loop", "true", "false", "and", "or", "not",
"function", "return", "global", "const", "for", "to", "each", "in", "break", "continue",
"switch", "case", "default", "struct", "enum", "are", "namespace", "import", "as", "package",
"extern", "from", "returns", "symbol", "out", "static", "inline", "void", "is",
"class", "interface", "implements", "extends", "abstract", "final", "override", "public", "private", "protected",
"async", "await", "yield", "defer", "synchronized", "operator", "iterator", "div"
]

// Keep Modern-only keywords out of Classic completion lists. In particular
// @new is an escaped identifier and must remain distinct from the keyword.
_modern_keywords = [
  "package", "namespace", "import", "as", "extern", "from", "symbol", "out", "static", "inline",
  "dynamic", "checked", "void", "null", "new", "true", "false", "this", "int", "bool", "float",
  "string", "bytes", "array", "ptr", "const", "global", "print", "if", "else", "for", "foreach",
  "while", "do", "in", "return", "break", "continue", "switch", "case", "default", "match", "is",
  "class", "interface", "implements", "extends", "abstract", "final", "override", "public", "private",
  "protected", "struct", "binary", "enum", "async", "await", "yield", "defer", "synchronized",
  "operator", "iterator", "div", "u8", "i8", "u16", "i16", "u32", "i32", "u64", "i64"
]

/// Return the MiniLang keywords known by the syntax highlighter.
/// @param modern Use the .ml2 dialect when true.
function keywords(modern = false)
  if modern then return _modern_keywords end if
  return _keywords
end function

/// Return the byte value for a one-character string.
/// @param ch ch value consumed by this operation.
function _char_code(ch)
  b = bytes(ch)
  if len(b) <= 0 then return -1 end if
  return b[0]
end function

/// Return true when a character is an ASCII letter.
/// @param ch ch value consumed by this operation.
function _is_alpha(ch)
  c = _char_code(ch)
  return (c >= 65 and c <= 90) or (c >= 97 and c <= 122)
end function

/// Return true when a character is an ASCII digit.
/// @param ch ch value consumed by this operation.
function _is_digit(ch)
  c = _char_code(ch)
  return c >= 48 and c <= 57
end function

/// Return true when a character can start a MiniLang identifier.
/// @param ch ch value consumed by this operation.
function _is_ident_start(ch)
  return _is_alpha(ch) or ch == "_"
end function

/// Return true when a character can continue a MiniLang identifier.
/// @param ch ch value consumed by this operation.
function _is_ident_part(ch)
  return _is_ident_start(ch) or _is_digit(ch)
end function

/// Return true when a word is a MiniLang keyword.
/// @param word word value consumed by this operation.
function _is_keyword(word)
  // Walk collections defensively because project data can be partially populated.
  for i = 0 to len(_keywords) - 1
    if _keywords[i] == word then return true end if
  end for
  return false
end function

/// Append a non-empty syntax segment to the segment list.
/// @param segments segments value consumed by this operation.
/// @param text Text consumed by the operation.
/// @param kind kind value consumed by this operation.
function _push_seg(segments, text, kind)
  if text == "" then return segments end if
  return segments + [Segment(text, kind)]
end function

/// Tokenize one MiniLang source line and carry a block comment across lines.
/// @param line line value consumed by this operation.
/// @param in_block Whether an earlier line opened a block comment.
/// @param modern Use the .ml2 dialect when true.
function line_segments_with_state(line, in_block, modern = false)
  // Keep validation near the top so callers can treat invalid input as a no-op.
  if typeof(line) != "string" then return [[], in_block] end if
  segments = []
  i = 0
  n = len(line)
  while i < n
    ch = line[i]

    if in_block then
      start_comment = i
      closed = false
      while i + 1 < n
        if line[i] == "*" and line[i + 1] == "/" then
          i = i + 2
          closed = true
          break
        end if
        i = i + 1
      end while
      if closed == false then i = n end if
      segments = _push_seg(segments, s.substr(line, start_comment, i - start_comment), "comment")
      if closed then in_block = false end if
      continue
    end if

    if ch == "/" and i + 1 < n and line[i + 1] == "/" then
      segments = _push_seg(segments, s.substr(line, i, n - i), "comment")
      break
    end if

    if ch == "/" and i + 1 < n and line[i + 1] == "*" then
      in_block = true
      continue
    end if

    if ch == "\"" then
      start_s = i
      i = i + 1
      escaped = false
      while i < n
        cc = line[i]
        if escaped then
          escaped = false
        else
          if cc == "\\" then
            escaped = true
          else
            if cc == "\"" then
              i = i + 1
              break
            end if
          end if
        end if
        i = i + 1
      end while
      segments = _push_seg(segments, s.substr(line, start_s, i - start_s), "string")
      continue
    end if

    if modern and ch == "@" and i + 1 < n and _is_ident_start(line[i + 1]) then
      start_id = i
      i = i + 2
      while i < n and _is_ident_part(line[i])
        i = i + 1
      end while
      segments = _push_seg(segments, s.substr(line, start_id, i - start_id), "ident")
      continue
    end if

    if _is_ident_start(ch) then
      start_i = i
      i = i + 1
      while i < n and _is_ident_part(line[i])
        i = i + 1
      end while
      word = s.substr(line, start_i, i - start_i)
      kind = "ident"
      if modern then
        for each kw in _modern_keywords
          if word == kw then kind = "keyword"; break end if
        end for
      else if _is_keyword(word) then
        kind = "keyword"
      end if
      segments = _push_seg(segments, word, kind)
      continue
    end if

    if _is_digit(ch) then
      start_n = i
      i = i + 1
      while i < n
        cc2 = line[i]
        if modern and cc2 == "." and i + 1 < n and line[i + 1] == "." then break end if
        if _is_ident_part(cc2) or cc2 == "." then
          i = i + 1
        else
          break
        end if
      end while
      segments = _push_seg(segments, s.substr(line, start_n, i - start_n), "number")
      continue
    end if

    if ch == " " or ch == "\t" then
      start_w = i
      i = i + 1
      while i < n and (line[i] == " " or line[i] == "\t")
        i = i + 1
      end while
      segments = _push_seg(segments, s.substr(line, start_w, i - start_w), "text")
      continue
    end if

    if modern and i + 1 < n then
      pair = s.substr(line, i, 2)
      if pair == ".." or pair == "<<" or pair == ">>" then
        if i + 2 < n and line[i + 2] == "=" then pair = pair + "=" end if
      end if
      if len(pair) == 3 or s.indexOf(" ?. ?? => && || ++ -- += -= *= /= %= &= |= ^= == != <= >= << >> ", " " + pair + " ", 0) >= 0 then
        segments = _push_seg(segments, pair, "operator")
        i = i + len(pair)
        continue
      end if
    end if
    segments = _push_seg(segments, ch, "operator")
    i = i + 1
  end while
  return [segments, in_block]
end function

/// Tokenize a standalone MiniLang source line into syntax-highlight segments.
/// @param line line value consumed by this operation.
/// @param modern Use the .ml2 dialect when true.
function line_segments(line, modern = false)
  return line_segments_with_state(line, false, modern)[0]
end function
