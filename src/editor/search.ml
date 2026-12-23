// SPDX-License-Identifier: Apache-2.0
//! Search disk sources and open editor overlays without changing either.
package editor.search
import std.fs as fs
import std.string as s
import std.string_builder as sb
import "editor/pattern.ml" as pattern

/// Compute locations and undoable replacement proposals.
/// @param opts Query, replacement, regex, match case, project and operation.
/// @param cursor First position for a single replacement.
/// @param docs Path and optional editor text pairs.
function preview(opts,cursor,docs)
  query = opts[0]
  if query == "" then return [false,"Enter a search term."] end if
  mode = opts[5]
  program = void
  regex = opts[2]
  sensitive = opts[3]
  if regex then
    program = pattern.prepare(query,sensitive)
    if program.fault != "" then return [false,program.fault] end if
  else if not sensitive then
    query = s.toLowerAscii(query)
  end if
  total = 0
  size = 0
  hits = []
  patches = []
  for each doc in docs
    path = doc[0]
    text = doc[1]
    if typeof(text) != "string" then
      text = try(fs.readAllText(path))
      if typeof(text) != "string" then return [false,"Cannot read " + path] end if
      text = s.replaceAll(s.replaceAll(text,"\r\n","\n"),"\r","\n")
    end if
    subject = text
    if not sensitive then subject = s.toLowerAscii(text) end if
    output = void
    match = void
    caret = 0
    first = void
    count = 0
    pos = 0
    line = 1
    scanned = 0
    line_start = 0
    previous = 0
    if mode != "find" then output = sb.StringBuilder.new() end if
    while pos <= len(subject)
      if regex then
        match = pattern.find(program,subject,pos)
        if program.fault != "" then return [false,program.fault] end if
        if match is void then break end if
      else
        found = s.indexOf(subject,query,pos)
        if found < 0 then break end if
        match = [found,found+len(query)]
      end if
      if first is void then first = match end if
      count = count+1
      if count > 100000 then return [false,"Too many matches. Narrow the search."] end if
      if len(hits) < 500 then
        while scanned < match[0]
          if text[scanned] == "\n" then line = line+1; line_start = scanned+1 end if
          scanned = scanned+1
        end while
        excerpt = s.split(s.substr(text,line_start,180),"\n")[0]
        hits = hits + [[path,line,match[0]-line_start+1,s.trim(excerpt)]]
      end if
      pos = match[1]
      if match[0] == pos then pos = pos+1 end if
      if mode == "find" then continue end if
      if mode == "one" and match[0] < cursor then continue end if
      value = opts[1]
      if regex then
        value = try(pattern.expand(text,match,value))
        if typeof(value) == "error" then return [false,value.message] end if
      end if
      output.appendSlice(text,previous,match[0]-previous)
      output.appendString(value)
      previous = match[1]
      if output.len() + size > 4194304 then return [false,"Replacement is too large."] end if
      caret = first[0]
      if mode == "one" then caret = match[0]+len(value); count = 1; break end if
    end while
    if count == 0 then continue end if
    if mode == "one" and first[0] < cursor and previous == 0 then return preview(opts,0,[doc]) end if
    total = total+count
    if mode == "find" then continue end if
    output.appendSlice(text,previous,len(text)-previous)
    changed = output.toString()
    if changed != text then
      size = size + len(text)+len(changed)
      if size > 4194304 or len(patches) == 64 then return [false,"Narrow the search to fewer files or matches."] end if
      patches = patches + [[path,text,changed,caret]]
    end if
  end for
  return [true,total,hits,patches]
end function
