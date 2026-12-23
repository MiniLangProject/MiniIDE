// SPDX-License-Identifier: Apache-2.0
//! Build statement probes from the self-hosted compiler AST, retaining source lines.
package debug.instrument
import mlc.frontend as front
import mlc.minilang_parser as parser
import std.bytes as by
import std.string as s
import std.json as json

/// @internal
struct Source
  relative, modern, code, lines, starts, inserts, count, tokens,
end struct

/// @internal
function _line(file, pos)
  lo = 0
  hi = len(file.lines)
  while lo + 1 < hi
    mid = (lo + hi) div 2
    if file.starts[mid] <= pos then lo = mid else hi = mid end if
  end while
  return lo
end function

/// @internal
function _token(file, pos)
  lo = 0
  hi = file.tokens
  while lo < hi
    mid = (lo + hi) div 2
    if parser._tok_pos(mid) < pos then lo = mid + 1 else hi = mid end if
  end while
  return lo
end function

/// @internal
function _scan(file, pos, wanted)
  idx = _token(file, pos)
  while idx < file.tokens
    value = parser._tok_value(idx)
    if value == wanted then return parser._tok_pos(idx) end if
    if value == ";" or value == "{" then break end if
    idx = idx + 1
  end while
  return -1
end function

/// @internal
function _add(names, name)
  if typeof(name) != "string" or name == "" then return names end if
  for each item in names
    if item == name then return names end if
  end for
  return names + [name]
end function

/// @internal
function _hit(file, fn, line, names)
  fields = []
  start = len(names) - 32
  if start < 0 then start = 0 end if
  i = start
  while i < len(names)
    name = names[i]
    i = i+1
    id = name
    if file.modern and s.contains(" new foreach dynamic checked null do ", " " + name + " ") then id = "@" + name end if
    fields = fields + [json.stringify(name), id]
  end while
  file.count = file.count + 1
  ending = "\n"
  if file.modern then ending = "; " end if
  return "miniide_debug_probe.hit(" + json.stringify(file.relative) + ", " + (line+1) + ", " + json.stringify(fn) + ", [" + s.join(fields,", ") + "])" + ending
end function

/// @internal
function _body(file, body, names, fn, first)
  if typeof(body) != "array" then return end if
  for each node in body
    kind = node.node_kind
    if kind == "FunctionDef" or kind == "StructDef" then continue end if
    pos = node._pos
    if typeof(pos) == "int" and pos >= 0 then
      line = _line(file, pos)
      if line > first and file.inserts[line] is void then
        column = pos - file.starts[line]
        prefix = by.decodeUtf8(by.sub(bytes(file.lines[line]),0,column))
        ok = s.trim(prefix) == ""
        if file.modern then
          idx = _token(file,pos)
          before = parser._tok_value(idx-1)
          ok = ok and idx > 0 and parser._tok_pos(idx) == pos and (before == ";" or before == "{" or before == "}")
        end if
        if ok then file.inserts[line] = _hit(file, fn, line, names) + file.lines[line] end if
      end if
    end if
    if kind == "Assign" then
      names = _add(names, node.name)
    else if kind == "If" then
      _body(file, node.then_body, names, fn, first)
      for each part in node.elifs
        _body(file, part[1], names, fn, first)
      end for
      _body(file, node.else_body, names, fn, first)
    else if kind == "While" or kind == "DoWhile" or kind == "SynchronizedBlock" then
      _body(file, node.body, names, fn, first)
    else if kind == "For" or kind == "ForEach" then
      _body(file, node.body, _add(names,node.var), fn, first)
    else if kind == "Switch" then
      for each arm in node.cases
        _body(file, arm.body, names, fn, first)
      end for
      _body(file, node.default_body, names, fn, first)
    end if
  end for
end function

/// @internal
function _method(file, node, owner)
  if typeof(node._pos) != "int" or len(node.body) == 0 then return end if
  first = _line(file,node._pos)
  fn = owner + node.name
  endmark = "\n"
  if file.modern then endmark = "; " end if
  start = "miniide_debug_probe.enter(" + json.stringify(file.relative) + ", " + json.stringify(fn) + ")" + endmark
  start = start + "defer miniide_debug_probe.leave()" + endmark
  if file.modern then
    opening = _scan(file,node._pos,"{")
    if opening < 0 then return end if
    row = _line(file,opening)
    original = file.lines[row]
    if typeof(file.inserts[row]) == "string" then return end if
    offset = opening - file.starts[row] + 1
    raw = bytes(original)
    file.inserts[row] = by.decodeUtf8(by.sub(raw,0,offset)) + " " + start + _hit(file,fn,first,node.params) + by.decodeUtf8(by.sub(raw,offset,len(raw)-offset))
  else
    if not s.contains(file.lines[first],")") or s.contains(file.lines[first],"end function") then return end if
    file.inserts[first] = file.lines[first] + "\n" + start + _hit(file,fn,first,node.params)
  end if
  _body(file,node.body,node.params,fn,first)
end function

/// @internal
function _replace(file, pos, count, label)
  raw = bytes(file.code)
  return by.decodeUtf8(by.sub(raw,0,pos)) + label + by.decodeUtf8(by.sub(raw,pos+count,len(raw)-pos-count))
end function

/// @internal
function prepare(source, relative, selected, layouts)
#if TARGET_OS == "linux"
  parser.set_compile_target("linux-x64")
#else
  parser.set_compile_target("windows-x64")
#endif
  modern = s.endsWith(s.toLowerAscii(relative), ".ml2")
  code = s.replaceAll(source, "\r\n", "\n")
  if not modern then code = front.normalize_code_for_tokenizer(code) end if
  active = parser.preprocess_compile_directives(code, relative, modern)
  if typeof(active) != "string" then return error(7902,"Preprocessing failed") end if
  tokens = void
  program = void
  if modern then tokens = parser.tokenize_modern(active) else tokens = parser.tokenize(active) end if
  if typeof(try(tokens.count)) != "int" then return error(7902,"Tokenization failed") end if
  if modern then program = parser.parse_modern_program_tokens(active, relative, tokens) else program = parser.parse_program_tokens(active, relative, tokens) end if
  if typeof(program) != "array" then return error(7902,program.message) end if
  lines = s.split(code,"\n")
  starts = array(len(lines))
  offset = 0
  for i = 0 to len(lines)-1
    starts[i] = offset
    offset = offset + len(bytes(lines[i])) + 1
  end for
  file = Source(relative,modern,code,lines,starts,array(len(lines)),0,tokens.count)
  pkg = -1
  if tokens.count == 0 then return [source,0,layouts] end if
  for i = 0 to tokens.count-1
    token = parser._tok_value(i)
    if token == "package" then pkg = _line(file,parser._tok_pos(i)); break end if
    if token == "import" or token == "function" or token == "struct" or token == "{" then break end if
  end for
  if selected != "" then
    found = false
    for each node in program
      if node.node_kind != "FunctionDef" then continue end if
      if node.name == selected and len(node.params) == 0 then found = true end if
      if node.name == "main" then
        pos = _scan(file,node._pos,"main")
        if pos < 0 then return error(7902,"Cannot rename test entry") end if
        code = _replace(file,pos,4,"miniide_original_main")
      end if
    end for
    if not found or selected == "main" then return error(7902,"Select a top-level zero-argument test function") end if
    if pkg < 0 then
      prefix = "package miniide_selected_case"
      if modern then prefix = prefix + ";" end if
      code = prefix + "\n" + code
    end if
    return [code, 0, layouts]
  end if
  for each node in program
    if node.node_kind == "FunctionDef" then
      _method(file,node,"")
    else if node.node_kind == "StructDef" then
      fields = []
      j = 0
      for each field in node.fields
        visible = j >= len(node.field_visibility) or (node.field_visibility[j] != "private" and node.field_visibility[j] != "protected")
        if visible then fields = fields + [field] end if
        j = j+1
      end for
      layouts = layouts + [[node.name, fields]]
      for each method in node.methods
        _method(file,method,node.name+".")
      end for
    end if
  end for
  if file.count == 0 then return [source,0,layouts] end if
  for i = 0 to len(lines)-1
    if typeof(file.inserts[i]) == "string" then lines[i] = file.inserts[i] end if
  end for
  stmt = "import \"miniide_debug_probe.ml\" as miniide_debug_probe"
  if modern then stmt = stmt + ";" end if
  if pkg < 0 then lines[0] = stmt + "\n" + lines[0] else lines[pkg] = lines[pkg] + "\n" + stmt end if
  return [s.join(lines,"\n"),file.count,layouts]
end function
