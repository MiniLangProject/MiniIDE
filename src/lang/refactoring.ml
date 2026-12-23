// SPDX-License-Identifier: Apache-2.0
//! Conservative compiler-backed source transformations. Only return preview patches.
package lang.refactoring

import std.fs as fs
import std.string as s
import std.json as json
import mlc.minilang_parser as parser
import mlc.tools as tree
import "lang/analysis.ml" as a

#if TARGET_OS == "windows"
const UTF16 = true
#else
const UTF16 = false
#endif

/// @internal
function _require(ok, message)
  if not ok then return error(7610,message) end if
end function

/// @internal
function _has(items, name)
  for each item in items
    if item == name then return true end if
  end for
  return false
end function

/// @internal
function _preview(patches, mode)
  _require(len(patches)>0,"No changes needed.")
  _require(len(patches)<=32,"Too many affected files.")
  preview = []
  for each patch in patches
    old = s.split(patch[1],"\n")
    updated = s.split(patch[2],"\n")
    first = 0
    while first < len(old) and first < len(updated) and old[first] == updated[first]
      first = first+1
    end while
    tail = 0
    while tail+first < len(old) and tail+first < len(updated) and old[len(old)-1-tail] == updated[len(updated)-1-tail]
      tail = tail+1
    end while
    preview = preview + ["--- "+patch[0],"@@ line "+(first+1)+" @@"]
    if first < len(old)-tail then
      for i = first to len(old)-tail-1
        preview = preview + ["- "+old[i]]
      end for
    end if
    if first < len(updated)-tail then
      for j = first to len(updated)-tail-1
        preview = preview + ["+ "+updated[j]]
      end for
    end if
    patch[3] = a.units(a.part(patch[2],0,patch[3]),UTF16)
  end for
  return [true,mode+"   |   "+len(patches)+" file(s)",patches,s.join(preview,"\r\n")]
end function

/// @internal
function _contents(path, buffers)
  for each buffer in buffers
    if buffer[0] == path then return a.normal(buffer[1]) end if
  end for
  _require(fs.isFile(path) and fs.fileSize(path) <= 1048576,"Missing or oversized document: "+path)
  return a.normal(fs.readAllText(path))
end function

/// @internal
function _patch(doc, updated, caret)
  if updated == doc.text then return [] end if
  checked = a.parse(doc.path,updated)
  _require(len(checked.errors)==0,"The proposed change does not parse in "+doc.path)
  return [[doc.path,doc.text,updated,caret]]
end function

/// @internal
function _order(line)
  key = s.trim(s.substr(s.trim(line),7,len(line)))
  return s.toLowerAscii(s.removeAll(key,"\""))
end function

/// @internal
function _imports(doc)
  lines = s.split(doc.text,"\n")
  result = []
  group = []
  at = 0
  for each line in lines + [""]
    i = a.indexAt(doc,at)
    at = at+len(line)+1
    if s.startsWith(s.trim(line),"import ") and a.word(doc,i)=="import" and doc.tokens[i].pos<at then
      if _has(group,line) and not s.contains(line,"//") then continue end if
      ordered = []
      inserted = false
      for each old in group
        if not inserted and _compare(_order(line),_order(old)) < 0 then
          ordered = ordered+[line]
          inserted = true
        end if
        ordered = ordered + [old]
      end for
      if not inserted then ordered = ordered + [line] end if
      group = ordered
    else
      result = result + group + [line]
      group = []
    end if
  end for
  text = s.join(result,"\n")
  return _patch(doc,a.part(text,0,len(text)-1),0)
end function

/// @internal
function _module(docs, doc, alias, roots)
  for each imp in doc.imports
    if imp[0] != alias then continue end if
    paths = a.importPaths(doc,imp,roots)
    _require(len(paths) <= 1,"Ambiguous import "+alias)
    if len(paths) == 1 then
      for each other in docs
        if other.path == paths[0] then return other end if
      end for
    end if
  end for
  return void
end function

/// @internal
function _target(docs,doc,i,roots)
  name = a.word(doc,i)
  if not a.identifier(name) then return void end if
  fn = a.scope(doc,doc.tokens[i].pos)
  before = a.word(doc,i-1)
  after = a.word(doc,i+1)
  if _has(["package","import","as","namespace","struct"],before) then return void end if
  if (before == "(" or before == ",") and ((doc.modern and after == ":") or (not doc.modern and after == "=")) then
    j = i-1
    depth = 0
    while j > 0
      v = a.word(doc,j)
      if v == ")" then depth = depth+1 end if
      if v == "(" then
        if depth == 0 then
          callee = _target(docs,doc,j-1,roots)
          if callee is void then return void end if
          param = a.find(callee[1].locals,name)
          if typeof(param) == "struct" and param.kind == "parameter" then return [callee[0],param,callee[1]] end if
          return void
        end if
        depth = depth-1
      end if
      j = j-1
    end while
  end if
  item = void
  owner = doc
  if before == "." or before == "?." then
    receiver = a.qualified(doc,i-2)
    if a.resolve(doc,fn,receiver) is void then owner = _module(docs,doc,receiver,roots) end if
    if owner is void then return void end if
    if owner == doc then
      item = a.resolve(doc,fn,receiver+"."+name)
    else
      item = a.find(owner.symbols,name)
    end if
  else
    if typeof(fn) == "struct" then
      if fn.name == name and after == "(" then return [doc,fn,void] end if
      localItem = a.find(fn.locals,name)
      if typeof(localItem) == "struct" then return [doc,localItem,fn] end if
      if fn.owner != "" and after == "(" then item = a.find(doc.symbols,name,fn.owner) end if
    end if
    if item is void then item = a.find(doc.symbols,name) end if
  end if
  if item is void or item.kind == "type" or item.kind == "field" or item.kind == "extern" then return void end if
  return [owner,item,void]
end function

/// @internal
function _binding(path, text, owner, old, name)
  data = json.tryParse(text)
  _require(typeof(data)=="struct","Invalid form "+path)
  code = data.getOr("codeBehind","")
  if typeof(code) != "string" or code == "" or a.absolute(a.dirname(path),code) != owner then return [] end if
  // Track JSON delimiters and quoted strings. Never reformat other properties.
  pieces = []
  i = 0
  start = 0
  depth = 0
  events = -1
  prev = ""
  pending = ""
  while i < len(text)
    ch = text[i]
    if ch == "\"" then
      j = i+1
      while j < len(text) and text[j] != "\""
        if text[j] == "\\" then j = j+1 end if
        j = j+1
      end while
      value = json.tryParse(a.part(text,i,j+1))
      if depth == events and prev == ":" and value == old then
        pieces = pieces + [a.part(text,start,i),json.stringify(name)]
        start = j+1
      end if
      pending = value
      i = j
    else if ch == "{" then
      depth = depth+1
      if pending == "events" and prev == ":" then events = depth end if
    else if ch == "}" then
      if events == depth then events = -1 end if
      depth = depth-1
    end if
    if s.trim(ch) != "" then prev = ch end if
    i = i+1
  end while
  if len(pieces) == 0 then return [] end if
  updated = s.join(pieces,"")+s.substr(text,start,len(text))
  _require(typeof(json.tryParse(updated))=="struct","Cannot update form "+path)
  return [[path,text,updated,len(pieces[0])+1]]
end function

/// @internal
function _rename(doc, pos, name, request)
  root = request[1]
  docs = [doc]
  forms = []
  paths = [doc.path]
  roots = [root]
  for each dir in request[8]
    roots = roots+[a.absolute(root,dir)]
  end for
  files = request[6]
  for each pair in request[7]
    files = files+[pair[0]]
  end for
  i = a.indexAt(doc,pos)
  if i >= len(doc.tokens) or doc.tokens[i].pos > pos then i = i-1 end if
  _require(i >= 0 and doc.tokens[i].stop >= pos and doc.tokens[i].kind == parser.TK_IDENT,"Select an identifier.")
  old = doc.tokens[i].value
  _require(old != name,"Enter a different name.")
  for each path in files
    if _has(paths,path) then continue end if
    paths = paths+[path]
    raw = _contents(path,request[7])
    if not s.contains(raw,old) then continue end if
    if s.endsWith(s.toLowerAscii(path),".mson") then
      forms = forms + [[path,raw]]
    else
      other = a.parse(path,raw)
      _require(len(other.errors)==0,"Fix syntax errors before renaming: "+path)
      docs = docs + [other]
    end if
  end for
  target = _target(docs,doc,i,roots)
  _require(typeof(target)=="array","Cannot resolve a unique declaration.")
  item = target[1]
  owner = target[0]
  _require(item.kind != "function" or old != "main","The entry point must remain named main.")
  _require(a.find(owner.symbols,name,item.owner) is void,"The new name already exists.")
  if typeof(target[2]) == "struct" then _require(a.find(target[2].locals,name) is void,"The new name is in scope.") end if
  for each imp in owner.imports
    _require(imp[0] != name,"The name conflicts with an import.")
  end for
  if item.kind=="method" then
    cls = a.find(owner.symbols,item.owner)
    if typeof(cls)=="struct" then
      _require(a._typename(cls.node.base)=="" and (typeof(cls.node.interfaces)!="array" or len(cls.node.interfaces)==0),"Check inherited methods manually.")
    end if
    for each sourceDoc in docs
      for each info in sourceDoc.symbols
        if info.kind=="type" then _require(a._typename(info.node.base)!=item.owner,"Check inherited methods manually.") end if
      end for
    end for
  end if
  matches = 0
  for each def in owner.symbols
    if def.name == old and def.owner == item.owner then matches = matches+1 end if
  end for
  _require(matches <= 1,"Multiple declarations share this name.")
  patches = []
  for each otherDoc in docs
    start = 0
    pieces = []
    idx = -1
    for each tk in otherDoc.tokens
      idx = idx+1
      if tk.kind != parser.TK_IDENT or tk.value != old then continue end if
      hit = _target(docs,otherDoc,idx,roots)
      if typeof(hit) != "array" or hit[1] != item then continue end if
      fn = a.scope(otherDoc,tk.pos)
      if typeof(fn) == "struct" and a.word(otherDoc,idx-1) != "." then
        _require(a.find(fn.locals,name) is void,"A local variable would shadow the new name.")
      end if
      pieces = pieces + [a.part(otherDoc.text,start,tk.pos),name]
      start = tk.stop
    end for
    if len(pieces) > 0 then
      updated = s.join(pieces,"")+s.substr(otherDoc.text,start,len(otherDoc.text))
      patches = patches + _patch(otherDoc,updated,len(pieces[0])+len(name))
    end if
  end for
  if item.kind == "function" then
    for each form in forms
      patches = patches + _binding(form[0],form[1],owner.path,old,name)
    end for
  end if
  return patches
end function


/// @internal
function _compare(x,y)
  left = bytes(x)
  right = bytes(y)
  i = 0
  while i < len(left) and i < len(right)
    if left[i] != right[i] then return left[i]-right[i] end if
    i = i+1
  end while
  return len(left)-len(right)
end function

/// @internal
function _joinStatement(doc,start,stop,name,fn,stmt,variable)
  selected = a.part(doc.text,start,stop)
  semi = ""
  unit = "  "
  if doc.modern then semi = ";"; unit = "    " end if
  params = []
  typed = []
  outputs = []
  written = []
  declaration = ""
  isBlock = stmt._pos == start
  firstToken = a.indexAt(doc,start)
  until = a.indexAt(doc,stop)
  _require(firstToken < until and doc.tokens[firstToken].pos == start and doc.tokens[until-1].stop == stop,"Select whole tokens.")
  before = a.word(doc,firstToken-1)
  after = a.word(doc,until)
  if not isBlock then
    expr = parser.parse_expression(selected,doc.path,doc.modern)
    _require(typeof(try(expr.message)) != "string","Select a complete expression.")
    _require(_has(["return","print","(",",","=","[",":"],before),"Select the complete expression to preserve precedence.")
    _require(_has([";",")","]",","],after) or (not doc.modern and stop == a.lineEnd(doc.text,stop)),"Select the complete expression to preserve precedence.")
  else
    _require(not variable,"Select an expression inside the statement.")
    _require((doc.modern and a.word(doc,until-1)==";") or (not doc.modern and a.lineEnd(doc.text,stop)==stop),"Select complete statements.")
    for each n in fn.node.body
      if n._pos >= start and n._pos < stop then
        _require(_has(["Print","Assign","ExprStmt"],n.node_kind),"Select only assignments, calls or print statements.")
        if n.node_kind == "Assign" then
          j = until
          while j < len(doc.tokens) and doc.tokens[j].pos < fn.stop
            if a.word(doc,j) == n.name and not _has(outputs,n.name) then
              outputs = outputs+[n.name]
              if doc.modern and a._typename(n.declared_type) != "" then declaration = n.declared_type+" " end if
              _require(doc.modern or a._typename(n.declared_type)=="","Select the right-hand expression of the typed assignment.")
            end if
            j = j+1
          end while
        end if
      end if
    end for
    _require(len(outputs)<=1,"The selection writes several values used later.")
  end if
  indent = a.part(doc.text,a.lineStart(doc.text,stmt._pos),stmt._pos)
  if variable then
    intro = name+" = "+selected+semi
    if doc.modern then intro = "dynamic "+intro end if
    prefix = a.part(doc.text,stmt._pos,start)
    _require(not s.contains(prefix,")") and not s.contains(prefix,"&&") and not s.contains(prefix,"||") and not s.contains(prefix," and ") and not s.contains(prefix," or "),"Extraction can change evaluation order.")
    sep = "\n"+indent
    if s.trim(indent) != "" then sep = " " end if
    text = a.part(doc.text,0,stmt._pos)+intro+sep+prefix+name+s.substr(doc.text,stop,len(doc.text))
    return _patch(doc,text,stmt._pos+s.indexOf(intro,name,0)+len(name))
  end if
  for i = firstToken to until-1
    v = a.word(doc,i)
    _require(not _has(["await","global","=>","lambda"],v),"Cannot extract asynchronous, global or captured values.")
    if doc.tokens[i].kind != parser.TK_IDENT or a.word(doc,i-1)=="." or v=="this" then continue end if
    if a.word(doc,i+1)=="=" and isBlock then
      written = written + [v]
    else if typeof(a.find(fn.locals,v))=="struct" and not _has(written,v) and not _has(params,v) then
      params = params + [v]
      typed = typed + ["dynamic "+v]
    end if
  end for
  call = name+"("+s.join(params,", ")+")"
  if fn.owner != "" then
    _require(not fn.node.is_static,"Select an instance method.")
    call = "this."+call
  end if
  base = a.part(doc.text,a.lineStart(doc.text,fn.start),fn.start)
  if s.trim(base) != "" then base = unit end if
  body = "return "+selected+semi
  if isBlock then
    _require(s.trim(indent)=="","Start on a separate line.")
    body = s.replaceAll(selected,"\n"+indent,"\n")
    if len(outputs)==1 then
      call = declaration+outputs[0]+" = "+call
      body = body + "\nreturn "+outputs[0]+semi
    else if doc.modern then
      body = body + "\nreturn null;"
    end if
    call = call+semi
  end if
  body = base+unit+s.replaceAll(body,"\n","\n"+base+unit)
  helper = base+"function "+name+"("+s.join(params,", ")+")\n"+body+"\n"+base+"end function"
  if doc.modern then helper = base+"dynamic "+name+"("+s.join(typed,", ")+")\n"+base+"{\n"+body+"\n"+base+"}" end if
  updated = a.part(doc.text,0,start)+call+a.part(doc.text,stop,fn.stop)+"\n\n"+helper+s.substr(doc.text,fn.stop,len(doc.text))
  return _patch(doc,updated,start+s.indexOf(call,name,0)+len(name))
end function

/// @internal
function _extract(doc,start,stop,name,mode)
  while start < stop and s.trim(doc.text[start]) == ""
    start = start+1
  end while
  while stop > start and s.trim(doc.text[stop-1]) == ""
    stop = stop-1
  end while
  fn = a.scope(doc,start)
  _require(typeof(fn)=="struct" and stop > start and stop < fn.stop,"Select code in one routine.")
  _require(a.find(doc.symbols,name) is void and a.find(doc.symbols,name,fn.owner) is void and a.find(fn.locals,name) is void,"Name already in use.")
  for each imp in doc.imports
    _require(imp[0] != name,"Conflict with an import.")
  end for
  stmt = void
  for each n in fn.node.body
    if n._pos <= start then stmt = n end if
  end for
  _require(typeof(stmt)=="struct" and _has(["Print","Return","Assign","ExprStmt"],stmt.node_kind),"Select a top-level statement or its expression.")
  return _joinStatement(doc,start,stop,name,fn,stmt,mode=="variable")
end function

/// @internal
function propose(request)
  path = request[2]
  mode = request[3]
  name = request[4]
  text = _contents(path,request[7])
  doc = a.parse(path,text)
  _require(len(doc.errors)==0,"Fix syntax errors before refactoring.")
  if mode == "imports" then return _preview(_imports(doc),mode) end if
  _require(a.identifier(name) and not _has(["function","struct","import","global","return","print","null","this","void","int","dynamic","string","bool"],name),"Enter a valid identifier.")
  start = a.offset(text,0,request[5][0],UTF16)
  stop = a.offset(text,0,request[5][1],UTF16)
  if mode == "rename" then return _preview(_rename(doc,start,name,request),mode) end if
  _require(mode == "variable" or mode == "function","Unsupported transformation.")
  return _preview(_extract(doc,start,stop,name,mode),mode)
end function
