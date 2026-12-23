// SPDX-License-Identifier: Apache-2.0
//! Cache source lines and block comment state independently of the scroll position.
package editor.viewport
import std.string as s
import "lang/syntax.ml" as syntax

/// Rows, incoming lexer state and formatting validity for one document.
struct Page
  rows, comments, painted,
end struct

/// Reuse formatting for unchanged lines. RichEdit retains character formats
/// when text moves, but a replaced line can inherit its neighbour's style.
/// @param text Normalized editor text.
/// @param modern Whether to use the .ml2 lexer.
/// @param prior Previous index of this document, or void on initial opening.
function index(text, modern, prior)
  rows = s.split(text,"\n")
  comments = array(len(rows),false)
  painted = array(len(rows),false)
  reuse = typeof(prior) == "struct" and len(prior.rows) == len(rows)
  block = false
  for i = 0 to len(rows)-1
    row = rows[i]
    comments[i] = block
    if reuse and prior.painted[i] and prior.comments[i] == block and prior.rows[i] == row then painted[i] = true end if
    // Only delimiter candidates need the full lexer to disambiguate
    // quoted strings, line comments and several delimiters on one line.
    if (block and s.contains(row,"*/")) or (not block and s.contains(row,"/*")) then
      block = syntax.line_segments_with_state(row,block,modern)[1]
    end if
  end for
  return Page(rows,comments,painted)
end function
