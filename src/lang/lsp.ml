// SPDX-License-Identifier: Apache-2.0
//! Full-document MiniLang JSON-RPC server. Binary pipe I/O preserves byte lengths.
package lang.lsp

import std.ds.hashmap as hm
import std.string as s
import std.json as json
import std.bytes as bin
import "lang/analysis.ml" as a
import "lang/queries.ml" as q
import mlc.tools as tree

#if TARGET_OS == "windows"
/// @internal
extern function handle(id as u32) from "kernel32.dll" symbol "GetStdHandle" returns ptr
/// @internal
extern function readPipe(h as ptr,b as bytes,n as u32,used as bytes,overlap as ptr) from "kernel32.dll" symbol "ReadFile" returns bool
/// @internal
extern function writePipe(h as ptr,b as bytes,n as u32,used as bytes,overlap as ptr) from "kernel32.dll" symbol "WriteFile" returns bool
#else
/// @internal
extern function readPipe(fd as int,b as bytes,n as u64) from "libc.so.6" symbol "read" returns i64
/// @internal
extern function writePipe(fd as int,b as bytes,n as u64) from "libc.so.6" symbol "write" returns i64
#endif

/// @internal
function _read()
  buf = bytes(8192,0)
#if TARGET_OS == "windows"
  used = bytes(4,0)
  if not readPipe(handle(0xfffffff6),buf,len(buf),used,void) then return "" end if
  n = bin.readU32LE(used,0)
#else
  n = readPipe(0,buf,len(buf))
#endif
  if n <= 0 then return "" end if
  return decode(slice(buf,0,n))
end function

/// @internal
function _write(text)
  data = bytes("Content-Length: "+len(text)+"\r\n\r\n"+text)
  while len(data)>0
#if TARGET_OS == "windows"
    used = bytes(4,0)
    if not writePipe(handle(0xfffffff5),data,len(data),used,void) then return false end if
    n = bin.readU32LE(used,0)
#else
    n = writePipe(1,data,len(data))
#endif
    if n <= 0 then return false end if
    if n >= len(data) then return true end if
    data = slice(data,n,len(data)-n)
  end while
  return true
end function

/// @internal
function object(fields)
  result = hm.HashMap.new()
  i = 0
  while i+1 < len(fields)
    result.set(fields[i],fields[i+1])
    i = i+2
  end while
  return result
end function

/// @internal
function _point(line,col)
  return object(["line",line,"character",col])
end function

/// @internal
function _range(line,start,stop)
  return object(["start",_point(line,start),"end",_point(line,stop)])
end function

/// @internal
function _path(uri)
  if typeof(uri)!="string" or not s.startsWith(uri,"file:///") then return "" end if
#if TARGET_OS == "windows"
  i = 8
#else
  i = 7
#endif
  path = ""
  while i<len(uri)
    if uri[i]=="%" and i+2<len(uri) then
      path = path + decode(bin.fromHex(s.substr(uri,i+1,2)))
      i = i+3
    else
      path = path+uri[i]
      i = i+1
    end if
  end while
  return path
end function

/// @internal
function _publish(uri,doc,version)
  errors = []
  if typeof(doc) == "struct" then
    lines = s.split(doc.text,"\n")
    for each row in q.diagnostics(doc)
      if row[0] != "ERROR" then continue end if
      ln = row[1]-1
      col = a.units(a.part(lines[ln],0,row[2]-1),true)
      errors = errors + [object(["range",_range(ln,col,col+1),"severity",1,"source","MiniLang","message",row[3]])]
    end for
  end if
  params = object(["uri",uri,"diagnostics",errors])
  if typeof(version) == "int" then params.set("version",version) end if
  return object(["jsonrpc","2.0","method","textDocument/publishDiagnostics","params",params])
end function

/// @internal
function _lookup(doc,position,method,roots)
  ln = position.get("line")
  col = position.get("character")
  cursor = a.position(doc.text,ln+1,col+1,true)
  hover = ""
  if method == "textDocument/hover" then
    i = a.indexAt(doc,cursor)
    if i == len(doc.tokens) or doc.tokens[i].pos > cursor or not a.identifier(a.word(doc,i)) then i = i-1 end if
    if i >= 0 and doc.tokens[i].stop >= cursor then hover = a.qualified(doc,i) end if
  end if
  rows = q.analyze(doc,cursor,hover,roots)
  items = []
  kinds = object(["function",3,"method",2,"type",7,"module",9,"field",5,"local",6])
  for each r in rows
    if r[0] == "HOVER" and method == "textDocument/hover" then
      return object(["contents",object(["kind","plaintext","value",r[1]])])
    end if
    if r[0] == "CALL" and method == "textDocument/signatureHelp" then
      pieces = s.split(r[1],"  |  ")
      active = toNumber(s.substr(pieces[0],9,len(pieces[0])))-1
      label = pieces[1]
      raw = a.part(label,s.indexOf(label,"(",0)+1,s.lastIndexOf(label,")"))
      params = []
      for each part in s.split(raw,",")
        if s.trim(part)!="" then params = params + [object(["label",s.trim(part)])] end if
      end for
      if active >= len(params) then active = len(params)-1 end if
      if active < 0 then active = 0 end if
      sig = object(["label",label,"parameters",params])
      return object(["signatures",[sig],"activeSignature",0,"activeParameter",active])
    end if
    if r[0]=="ITEM" and method=="textDocument/completion" then
      suffix = s.lastIndexOf(r[1],".")+1
      text = s.substr(r[2],suffix,len(r[2]))
      edit = object(["range",_range(ln,col-(len(r[1])-suffix),col),"newText",text])
      items = items + [object(["label",text,"kind",kinds.getOr(r[3],1),"textEdit",edit])]
    end if
  end for
  if method == "textDocument/completion" then return object(["isIncomplete",true,"items",items]) end if
  return void
end function

/// @internal
struct Server
  roots, documents, ready, stopped, exiting
end struct

/// @internal
function create(roots)
  return Server(roots,hm.HashMap.new(),false,false,false)
end function

/// @internal
function _failure(id,code,text)
  return object(["jsonrpc","2.0","id",id,"error",object(["code",code,"message",text])])
end function

/// @internal
function _reply(id,result)
  return object(["jsonrpc","2.0","id",id,"result",result])
end function

/// @internal
function dispatch(server,request)
  method = request.get("method")
  id = request.getOr("id",void)
  params = request.getOr("params",hm.HashMap.new())
  if method == "exit" then server.exiting = true; return void end if
  if method == "initialize" then
    root = _path(params.getOr("rootUri",""))
    if root != "" then server.roots = [root]+server.roots end if
    server.ready = true
    return _reply(id,json.parse("{\"capabilities\":{\"textDocumentSync\":{\"openClose\":true,\"change\":1},\"positionEncoding\":\"utf-16\",\"hoverProvider\":true,\"completionProvider\":{\"triggerCharacters\":[\".\"]},\"signatureHelpProvider\":{\"triggerCharacters\":[\"(\",\",\"]}}}"))
  end if
  if method == "shutdown" then server.stopped = true; return _reply(id,void) end if
  if not server.ready or server.stopped then return _failure(id,-32002,"Server is not active") end if
  if method != "textDocument/didOpen" and method != "textDocument/didChange" and method != "textDocument/didClose" and method != "textDocument/completion" and method != "textDocument/signatureHelp" and method != "textDocument/hover" then
    if not request.has("id") then return void end if
    return _failure(id,-32601,"Method not found")
  end if
  header = params.get("textDocument")
  uri = header.get("uri")
  path = _path(uri)
  if not s.endsWith(path,".ml") and not s.endsWith(path,".ml2") then return _failure(id,-32602,"Expected a local .ml or .ml2 URI") end if
  if method == "textDocument/didClose" then
    server.documents.remove(uri)
    return _publish(uri,void,void)
  end if
  if method == "textDocument/didOpen" then
    server.documents.set(uri,[header.get("version"),header.get("text")])
  end if
  if not server.documents.has(uri) then return _failure(id,-32602,"Document is not open") end if
  state = server.documents.get(uri)
  if method == "textDocument/didChange" then
    changes = params.get("contentChanges")
    if len(changes)==0 or header.get("version")<=state[0] then return void end if
    for each change in changes
      if change.has("range") then return void end if
    end for
    state = [header.get("version"),changes[len(changes)-1].get("text")]
    server.documents.set(uri,state)
  end if
  doc = a.parse(path,state[1])
  if method == "textDocument/didOpen" or method == "textDocument/didChange" then return _publish(uri,doc,state[0]) end if
  return _reply(id,_lookup(doc,params.get("position"),method,server.roots))
end function

/// @internal
function serve(roots)
  server = create(roots)
  pending = ""
  while not server.exiting
    header = s.indexOf(pending,"\r\n\r\n",0)
    if header < 0 then
      if len(pending)>8192 then return 1 end if
      chunk = _read()
      if chunk == "" then break end if
      pending = pending + chunk
      continue
    end if
    size = -1
    for each row in s.split(a.part(pending,0,header),"\r\n")
      if s.startsWith(s.toLowerAscii(row),"content-length:") then size = toNumber(s.trim(s.substr(row,15,len(row)))) end if
    end for
    if typeof(size)!="int" or size<0 or size>8388608 then return 1 end if
    stop = header+4+size
    while len(pending)<stop
      more = _read()
      if more == "" then return 1 end if
      pending = pending+more
    end while
    request = json.tryParse(a.part(pending,header+4,stop))
    pending = s.substr(pending,stop,len(pending))
    reply = void
    if typeof(request) != "struct" then
      reply = _failure(void,-32700,"Malformed JSON")
    else
      reply = try(dispatch(server,request))
      if typeof(reply)=="error" then reply = _failure(request.getOr("id",void),-32602,"Invalid request") end if
      if not request.has("id") and typeof(reply)=="struct" and reply.has("error") then reply = void end if
    end if
    if typeof(reply)=="struct" and not _write(json.stringify(reply)) then return 1 end if
    tree.ast_arena_release()
  end while
  if server.stopped then return 0 end if
  return 1
end function
