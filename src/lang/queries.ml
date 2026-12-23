// SPDX-License-Identifier: Apache-2.0
//! Resolve completion, hover, signatures and parser diagnostics from source snapshots.
package lang.queries

import std.fs as fs
import std.string as s
import mlc.minilang_parser as parser
import "lang/analysis.ml" as a

/// @internal
function _signature(doc, item)
  fn = item.node
  if item.kind == "extern" then
    names = []
    for each arg in fn.params
      names = names + [arg.name+" as "+arg.ty]
    end for
    return item.name+"("+s.join(names,", ")+") returns "+item.typeName
  end if
  if item.kind != "function" and item.kind != "method" then return item.name end if
  params = []
  if len(fn.params) > 0 then
    for i = 0 to len(fn.params)-1
      name = fn.params[i]
      if i < len(fn.param_types) and typeof(fn.param_types[i]) == "string" and fn.param_types[i] != "" then
        if doc.modern then name = fn.param_types[i] + " " + name else name = name + " as " + fn.param_types[i] end if
      end if
      params = params + [name]
    end for
  end if
  label = item.name + "(" + s.join(params,", ") + ")"
  if item.typeName == "" then return label end if
  if doc.modern then return item.typeName + " " + label end if
  return label + " returns " + item.typeName
end function

/// @internal
function _describe(doc, item)
  label = _signature(doc,item)
  start = a.lineStart(doc.text,item.start)
  notes = ""
  while start > 0 and len(notes) < 400
    stop = start-1
    start = a.lineStart(doc.text,stop)
    row = s.trim(a.part(doc.text,start,stop))
    if not s.startsWith(row,"//") then break end if
    while s.startsWith(row,"/") or s.startsWith(row,"!")
      row = s.substr(row,1,len(row))
    end while
    row = s.trim(row)
    if row != "" and not s.startsWith(row,"@") and not s.startsWith(row,"SPDX") and not s.startsWith(row,"Copyright") then notes = row + " " + notes end if
  end while
  if notes != "" then label = label + "  |  " + s.trim(notes) end if
  return label
end function

/// @internal
function _call(doc, cursor)
  depth = 0
  arg = 1
  i = a.indexAt(doc,cursor)-1
  while i >= 0
    v = a.word(doc,i)
    if v == ")" or v == "}" or v == "]" then depth = depth+1 end if
    if v == "," and depth == 0 then arg = arg+1 end if
    if v == "(" or v == "[" or v == "{" then
      if depth == 0 then
        name = a.qualified(doc,i-1)
        if v == "(" and name != "" then return [name,arg] end if
        if v == "{" then break end if
      else
        depth = depth-1
      end if
    end if
    i = i-1
  end while
  return ["",0]
end function

/// @internal
function diagnostics(doc)
  rows = []
  for each problem in doc.errors
    pos = problem.pos
    insert = false
    if doc.modern and s.startsWith(problem.message,"Expected SEMI") then
      i = a.indexAt(doc,pos)-1
      if i >= 0 then
        pos = doc.tokens[i].stop
        insert = true
      end if
    end if
    line = a.lineOf(doc.text,pos)
    column = 1 + pos - a.lineStart(doc.text,pos)
    if insert then rows = rows + [["INSERT",line,column,";"]] end if
    rows = rows + [["ERROR",line,column,problem.message]]
  end for
  return rows
end function

/// @internal
function _imported(doc, alias, roots)
  for each imp in doc.imports
    if imp[0] == alias then
      paths = a.importPaths(doc,imp,roots)
      if len(paths) == 1 and fs.fileSize(paths[0]) <= 1048576 then
        raw = try(fs.readAllText(paths[0]))
        if typeof(raw) == "string" then return a.parse(paths[0],raw) end if
      end if
    end if
  end for
  return void
end function

/// @internal
function _definition(doc, scopeInfo, name, roots)
  dot = s.indexOf(name,".",0)
  if dot > 0 then
    other = _imported(doc,a.part(name,0,dot),roots)
    if other is void == false then return [other,a.resolve(other,void,s.substr(name,dot+1,len(name)))] end if
  end if
  return [doc,a.resolve(doc,scopeInfo,name)]
end function

// A missing terminator can make the parser drop the function being edited.
// Recover only explicit declarations and constructor calls in the current scope.
/// @internal
function _receiverHint(doc, cursor, receiver, fn)
  if not a.identifier(receiver) then return "" end if
  i = a.indexAt(doc,cursor)-1
  while i >= 0
    token = doc.tokens[i]
    if typeof(fn) == "struct" and token.pos < fn.start then break end if
    if token.value == "function" or (doc.modern and token.value == "}") then break end if
    if token.value == receiver and token.kind == parser.TK_IDENT and a.word(doc,i-1) != "." then
      if a.word(doc,i+1) == "as" then return a.word(doc,i+2) end if
      if doc.modern and i > 0 and doc.tokens[i-1].kind == parser.TK_IDENT and a.word(doc,i-1) != "var" then
        return a.qualified(doc,i-1)
      end if
      if a.word(doc,i+1) == "=" then
        k = i+2
        if a.word(doc,k) == "new" then k = k+1 end if
        if a.word(doc,k+1) == "." then k = k+2 end if
        if a.word(doc,k+1) == "(" then
          candidate = a.qualified(doc,k)
          item = a.find(doc.symbols,candidate)
          if typeof(item) == "struct" and item.typeName != "" then return item.typeName end if
          return candidate
        end if
      end if
    end if
    i = i-1
  end while
  return ""
end function

/// @internal
function members(doc, cursor, receiver, roots)
  fn = a.scope(doc,cursor)
  target = a.resolve(doc,fn,receiver)
  owner = ""
  module = doc
  if typeof(target) == "struct" then owner = target.typeName end if
  if owner == "" then owner = _receiverHint(doc,cursor,receiver,fn) end if
  if owner == "" then
    if typeof(target) == "struct" then return [] end if
    module = _imported(doc,receiver,roots)
    if module is void then return [] end if
  else
    pos = s.indexOf(owner,".",0)
    if pos > 0 then
      module = _imported(doc,a.part(owner,0,pos),roots)
      if module is void then return [] end if
      owner = s.substr(owner,pos+1,len(owner))
      factory = a.find(module.symbols,owner)
      if typeof(factory) == "struct" and factory.kind == "function" then
        if factory.typeName == "" then return [] end if
        owner = factory.typeName
      end if
    else if a.find(doc.symbols,owner) is void then
      candidate = void
      for each imp in doc.imports
        other = _imported(doc,imp[0],roots)
        if typeof(other)=="struct" and typeof(a.find(other.symbols,owner))=="struct" then
          if typeof(candidate)=="struct" then return [] end if
          candidate = other
        end if
      end for
      if candidate is void then return [] end if
      module = candidate
    end if
  end if
  rows = [["TYPE",owner]]
  for each member in module.symbols
    if member.owner == owner then
      rows = rows + [["MEMBER",member.name,member.kind,member.typeName,module.path,a.lineOf(module.text,member.start)]]
    end if
  end for
  return rows
end function

/// @internal
function _suggest(doc, cursor, fn, roots)
  first = a.lineStart(doc.text,cursor)
  stop = a.lineEnd(doc.text,cursor)
  if a.indexAt(doc,first) >= a.indexAt(doc,stop) then return [] end if
  alias = ""
  for i = a.indexAt(doc,first) to a.indexAt(doc,stop)-1
    v = a.word(doc,i)
    if v == "import" or v == "package" then return [] end if
    if a.word(doc,i+1) != "." or a.word(doc,i-1) == "." or not a.identifier(v) then continue end if
    if typeof(a.resolve(doc,fn,v)) == "struct" then continue end if
    found = false
    for each imp in doc.imports
      if imp[0] == v then found = true end if
    end for
    if not found then
      if alias != "" and alias != v then return [] end if
      alias = v
    end if
  end for
  if alias == "" then return [] end if
  candidates = []
  files = []
  for each dir in [a.dirname(doc.path)] + roots
    for each ext in [".ml",".ml2"]
      for each stem in ["","std/"]
        path = a.absolute(dir,stem+alias+ext)
        if not fs.isFile(path) or path == doc.path then continue end if
        duplicate = false
        for each old in files
          if old == path then duplicate = true end if
        end for
        if duplicate then continue end if
        files = files + [path]
        spec = "\"" + alias + ext + "\""
        if stem == "std/" then spec = "std." + alias end if
        candidates = candidates + [spec]
      end for
    end for
  end for
  if len(candidates) != 1 then return [] end if
  at = 1
  lines = s.split(doc.text,"\n")
  for i = 0 to len(lines)-1
    row = s.trim(lines[i])
    if s.startsWith(row,"package ") or s.startsWith(row,"import ") then at = i+2 end if
  end for
  fix = "import " + candidates[0] + " as " + alias
  if doc.modern then fix = fix + ";" end if
  return [["IMPORT",a.lineOf(doc.text,cursor),at,fix]]
end function

/// @internal
function _prefix(doc, cursor)
  i = a.indexAt(doc,cursor)-1
  if i < 0 or doc.tokens[i].stop < cursor then return "" end if
  k = doc.tokens[i].kind
  if k != parser.TK_IDENT and k != parser.TK_KW and k != parser.TK_DOT then return "" end if
  start = cursor
  while start > 0
    ch = doc.text[start-1]
    if ch != "." and ch != "_" and not s.contains("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789",ch) then break end if
    start = start-1
  end while
  return a.part(doc.text,start,cursor)
end function

/// @internal
function analyze(doc, cursor, hover, roots)
  rows = diagnostics(doc)
  prefix = _prefix(doc,cursor)
  call = _call(doc,cursor)
  if len(doc.errors) > 0 and s.endsWith(prefix,".") then
    doc = a.parse(doc.path,a.part(doc.text,0,cursor)+"_member"+s.substr(doc.text,cursor,len(doc.text)))
  end if
  fn = a.scope(doc,cursor)
  rows = rows + _suggest(doc,cursor,fn,roots)
  found = []
  if call[0] != "" then
    found = _definition(doc,fn,call[0],roots)
    if typeof(found[1]) == "struct" then rows = rows + [["CALL","Argument "+call[1]+"  |  "+_signature(found[0],found[1])]] end if
  end if
  if hover != "" then
    found = _definition(doc,fn,hover,roots)
    if typeof(found[1]) == "struct" then rows = rows + [["HOVER",_describe(found[0],found[1])]] end if
  end if
  dot = s.lastIndexOf(prefix,".")
  options = []
  if dot > 0 then
    receiver = a.part(prefix,0,dot)
    for each member in members(doc,cursor,receiver,roots)
      if member[0] == "MEMBER" then options = options + [[receiver + "." + member[1],member[2]]] end if
    end for
  else if len(prefix) >= 2 then
    if typeof(fn) == "struct" then
      for each item in fn.locals
        options = options + [[item.name,"local"]]
      end for
    end if
    for each imp in doc.imports
      options = options + [[imp[0],"module"]]
    end for
    for each item in doc.symbols
      if item.owner == "" then options = options + [[item.name,item.kind]] end if
    end for
  end if
  count = 0
  for each pair in options
    if pair[0] != prefix and s.startsWith(s.toLowerAscii(pair[0]),s.toLowerAscii(prefix)) then
      rows = rows + [["ITEM",prefix,pair[0],pair[1]]]
      count = count+1
      if count >= 12 then break end if
    end if
  end for
  return rows
end function
