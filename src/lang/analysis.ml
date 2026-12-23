// SPDX-License-Identifier: Apache-2.0
//! In-memory Classic and Modern source model shared by the IDE and stdio server.
package lang.analysis

import std.fs as fs
import std.string as s
import std.process as proc
import mlc.tools as tree
import mlc.minilang_parser as parser
import mlc.modern_parser as modern

/// @internal
struct Lexeme
  kind, value, pos, stop
end struct

/// @internal
struct Symbol
  name, kind, typeName, owner, start, stop, node, locals
end struct

/// @internal
struct Document
  path, text, modern, tokens, nodes, errors, symbols, imports
end struct

/// @internal
function normal(text)
  return s.replaceAll(s.replaceAll(text, "\r\n", "\n"), "\r", "\n")
end function

/// @internal
function part(text, start, stop)
  if start >= stop then return "" end if
  return s.substr(text, start, stop-start)
end function

/// @internal
function slash(path)
  return s.replaceAll(path, "\\", "/")
end function

/// @internal
function dirname(path)
  path = slash(path)
  i = s.lastIndexOf(path, "/")
  if i < 0 then return "." end if
  if i == 0 then return "/" end if
  return part(path,0,i)
end function

/// @internal
function absolute(base, path)
  path = slash(path)
  if not s.startsWith(path, "/") and not (len(path) > 1 and path[1] == ":") then path = slash(base) + "/" + path end if
  parts = []
  for each name in s.split(path, "/")
    if name == "." then continue end if
    if name == ".." and len(parts) > 1 then
      tmp = []
      for i = 0 to len(parts)-2
        tmp = tmp + [parts[i]]
      end for
      parts = tmp
    else
      parts = parts + [name]
    end if
  end for
  path = s.join(parts,"/")
#if TARGET_OS == "windows"
  path = s.replaceAll(path, "/", "\\")
#endif
  return path
end function

/// @internal
function position(text, line, col, utf16)
  pos = 0
  while line > 1
    pos = s.indexOf(text,"\n",pos)
    if pos < 0 then return len(text) end if
    pos = pos + 1
    line = line - 1
  end while
  return offset(text, pos, col-1, utf16, true)
end function

/// @internal
function offset(text, pos, count, utf16, oneLine = false)
  data = bytes(text)
  while count > 0 and pos < len(data)
    ch = data[pos]
    if oneLine and ch == 10 then break end if
    if utf16 and ch >= 240 then count = count-1 end if
    count = count-1
    pos = pos+1
    while pos < len(data) and data[pos] >= 128 and data[pos] < 192
      pos = pos+1
    end while
  end while
  return pos
end function

/// @internal
function units(text, utf16)
  if text == "" then return 0 end if
  data = bytes(text)
  size = 0
  for i = 0 to len(data)-1
    if data[i] < 128 or data[i] >= 192 then size = size + 1 end if
    if utf16 and data[i] >= 240 then size = size + 1 end if
  end for
  return size
end function

/// @internal
function lineOf(text, pos)
  return 1 + s.countOf(part(text,0,pos), "\n")
end function

/// @internal
function lineStart(text, pos)
  return s.lastIndexOf(part(text,0,pos), "\n")+1
end function

/// @internal
function lineEnd(text, pos)
  more = s.indexOf(text,"\n",pos)
  if more < 0 then return len(text) end if
  return more
end function

/// @internal
function word(doc, i)
  if i < 0 or i >= len(doc.tokens) then return "" end if
  return doc.tokens[i].value
end function

/// @internal
function indexAt(doc, pos)
  lo = 0
  hi = len(doc.tokens)
  while lo < hi
    mid = (lo + hi) div 2
    if doc.tokens[mid].pos < pos then lo = mid + 1 else hi = mid end if
  end while
  return lo
end function

/// @internal
function identifier(name)
  if typeof(name) != "string" or len(name) == 0 then return false end if
  if (name[0] != "_" and not s.contains("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz",name[0])) then return false end if
  if len(name) == 1 then return true end if
  for i = 1 to len(name) - 1
    if name[i] != "_" and not s.contains("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789",name[i]) then return false end if
  end for
  return true
end function

/// @internal
function qualified(doc, i)
  name = word(doc,i)
  if not identifier(name) then return "" end if
  while word(doc,i-1) == "." and identifier(word(doc,i-2))
    i = i-2
    name = word(doc,i) + "." + name
  end while
  return name
end function

/// @internal
function _tokens(code, isModern)
  arena = void
  if isModern then arena = parser.tokenize_modern(code) else arena = parser.tokenize(code) end if
  if typeof(try(arena.count)) != "int" then return [] end if
  result = tree.arr_vec_new(32)
  for i = 0 to arena.count-1
    k = arena.kinds[i]
    if k == parser.TK_EOF or k == parser.TK_NL then continue end if
    start = parser._token_pos_read(arena.positions,i)
    id = parser._token_u32_read(arena.value_ids,i)
    value = ""
    if id > 0 then value = tree.arr_vec_get(arena.texts,id-1,"") else value = parser._token_fixed_value(k) end if
    if typeof(value) != "string" then value = str(value) end if
    result = tree.arr_vec_push(result,Lexeme(k,value,start,start+len(value)))
  end for
  return tree.arr_vec_finish(result)
end function

/// @internal
function _typename(name)
  if typeof(name) == "string" then return s.split(s.split(name,"?")[0],"[")[0] end if
  return ""
end function

/// @internal
function _local(locals, name, kind, typeName, start)
  for each item in locals
    if item.name == name then
      if item.typeName == "" then item.typeName = typeName end if
      return locals
    end if
  end for
  return locals + [Symbol(name, kind, typeName, "", start, start+len(name), void, [])]
end function

/// @internal
function _locals(nodes, locals)
  if typeof(nodes) != "array" then return locals end if
  for each stmt in nodes
    if stmt.node_kind == "Assign" then
      ty = _typename(stmt.declared_type)
      if ty == "" and tree.ast_kind(stmt.expr) == "Call" and tree.ast_kind(stmt.expr.callee) == "Var" then ty = tree.ast_name(stmt.expr.callee) end if
      locals = _local(locals, stmt.name, "local", ty, stmt._pos)
    else if stmt.node_kind == "If" then
      locals = _locals(stmt.then_body, locals)
      locals = _locals(stmt.else_body, locals)
    else if stmt.node_kind == "For" or stmt.node_kind == "ForEach" then
      locals = _local(locals,stmt.var,"local","",stmt._pos)
      locals = _locals(stmt.body, locals)
    else if stmt.node_kind == "While" or stmt.node_kind == "DoWhile" then
      locals = _locals(stmt.body, locals)
    end if
  end for
  return locals
end function

/// @internal
function _routine(doc, node, owner)
  start = node._pos
  stop = len(doc.text)
  depth = 0
  for i = indexAt(doc,start) to len(doc.tokens)-1
    current = word(doc,i)
    if doc.modern then
      if current == "{" then depth = depth + 1 end if
      if current == "}" then
        depth = depth-1
        if depth == 0 then stop = doc.tokens[i].stop; break end if
      end if
    else if current == "function" then
      if word(doc,i-1) == "end" then
        depth = depth-1
        if depth == 0 then stop = doc.tokens[i].stop; break end if
      else
        depth = depth+1
      end if
    end if
  end for
  locals = []
  if owner != "" then locals = _local(locals,"this","local",owner,start) end if
  if len(node.params) > 0 then
    for j = 0 to len(node.params)-1
      ty = ""
      if j < len(node.param_types) then ty = _typename(node.param_types[j]) end if
      locals = _local(locals,node.params[j],"parameter",ty,start)
    end for
  end if
  locals = _locals(node.body,locals)
  kind = "function"
  if owner != "" then kind = "method" end if
  return Symbol(node.name,kind,_typename(node.return_type),owner,start,stop,node,locals)
end function

/// @internal
function parse(path, text)
  text = normal(text)
  isModern = s.endsWith(s.toLowerAscii(path), ".ml2")
  doc = Document(path,text,isModern,[],[],[],[],[])
  code = ""
  result = void
  if isModern then code = modern.preprocess_compile_directives(text,path) else code = parser.preprocess_compile_directives(text,path) end if
  if typeof(code) != "string" then doc.errors = [code]; return doc end if
  doc.tokens = _tokens(code,isModern)
  if isModern then result = modern.parse_program_keepgoing(code,path,12) else result = parser.parse_program_keepgoing(code,path,12) end if
  doc.nodes = result.program
  doc.errors = result.errors
  for each n in doc.nodes
    if n.node_kind == "FunctionDef" then
      doc.symbols = doc.symbols + [_routine(doc,n,"")]
    else if n.node_kind == "StructDef" then
      doc.symbols = doc.symbols + [Symbol(n.name,"type",n.name,"",n._pos,n._pos,n,[])]
      k = indexAt(doc,n._pos)
      if len(n.fields) > 0 then
        for j = 0 to len(n.fields)-1
          while k < len(doc.tokens) and word(doc,k) != n.fields[j]
            k = k+1
          end while
          pos = n._pos
          if k < len(doc.tokens) then pos = doc.tokens[k].pos; k = k+1 end if
          ty = ""
          if j < len(n.field_types) then ty = _typename(n.field_types[j]) end if
          doc.symbols = doc.symbols + [Symbol(n.fields[j],"field",ty,n.name,pos,pos+len(n.fields[j]),n,[])]
        end for
      end if
      for each method in n.methods
        doc.symbols = doc.symbols + [_routine(doc,method,n.name)]
      end for
    else if n.node_kind == "ExternFunctionDef" then
      doc.symbols = doc.symbols + [Symbol(n.name,"extern",_typename(n.ret_ty),"",n._pos,n._pos,n,[])]
    else if n.node_kind == "ConstDecl" then
      doc.symbols = doc.symbols + [Symbol(n.name,"constant","","",n._pos,n._pos,n,[])]
    else if n.node_kind == "Import" then
      alias = _typename(n.alias)
      if alias == "" then
        name = slash(n.path)
        alias = part(name,s.lastIndexOf(name,"/")+1,s.lastIndexOf(name,"."))
      end if
      doc.imports = doc.imports + [[alias,n.path,typeof(n.module) == "string"]]
    end if
  end for
  // Bind member chains after collecting type declarations, including forward references.
  for each routine in doc.symbols
    if routine.kind != "method" and routine.kind != "function" then continue end if
    for each stmt in routine.node.body
      if stmt.node_kind != "Assign" or _typename(stmt.declared_type) != "" then continue end if
      localItem = find(routine.locals,stmt.name)
      if localItem is void then continue end if
      expr = stmt.expr
      if tree.ast_kind(expr)=="Call" then expr = expr.callee end if
      suffix = ""
      while tree.ast_kind(expr)=="Member" or tree.ast_kind(expr)=="SafeMember"
        suffix = "." + expr.name + suffix
        expr = expr.target
      end while
      if tree.ast_kind(expr)=="Var" then
        inferred = resolve(doc,routine,tree.ast_name(expr)+suffix)
        if typeof(inferred)=="struct" and inferred.typeName!="" then localItem.typeName = inferred.typeName end if
      end if
    end for
  end for
  return doc
end function

/// @internal
function scope(doc, pos)
  for each def in doc.symbols
    if (def.kind == "function" or def.kind == "method") and def.start <= pos and pos < def.stop then return def end if
  end for
  return void
end function

/// @internal
function find(items, name, owner = "")
  for each item in items
    if item.name == name and item.owner == owner then return item end if
  end for
  return void
end function

/// @internal
function resolve(doc, scopeInfo, name)
  parts = s.split(name,".")
  item = void
  if typeof(scopeInfo) == "struct" then item = find(scopeInfo.locals,parts[0]) end if
  if item is void then item = find(doc.symbols,parts[0]) end if
  if len(parts) == 1 then return item end if
  for j = 1 to len(parts)-1
    if item is void or item.typeName == "" then return void end if
    item = find(doc.symbols,parts[j],item.typeName)
  end for
  return item
end function

/// @internal
function importPaths(doc, imp, roots)
  for each root in [dirname(doc.path)] + roots
    path = absolute(root,imp[1])
    options = []
    if fs.isFile(path) then options = [path] end if
    if imp[2] and fs.isFile(path + "2") then options = options + [path+"2"] end if
    if len(options) > 0 then return options end if
  end for
  return []
end function

/// @internal
function sdk()
  root = proc.environment("MINILANG_ROOT")
  if typeof(root) == "string" and root != "" then return root end if
  root = dirname(proc.executablePath())
  for i = 0 to 4
    for each name in [".","MiniLangCompilerML"]
      candidate = absolute(root,name)
      if fs.isFile(absolute(candidate,"std/string.ml")) then return candidate end if
    end for
    root = dirname(root)
  end for
  return ""
end function
