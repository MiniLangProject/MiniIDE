// SPDX-License-Identifier: Apache-2.0
//! Native GDB/MI2 session over the same duplex child channels as the terminal.
package debug.gdb
import std.fs as fs
import std.string as s
import std.json as json
import std.time as time
import "platform/child.ml" as child
import "debug/session.ml" as session
import "debug/values.ml" as values

/// @internal
struct Mi
  job, text, seq, pending, installed,
end struct

/// @internal
function _line(mi)
  pos = s.indexOf(mi.text,"\n",0)
  if pos < 0 then
    chunk = child.read(mi.job)
    if chunk == "" then
      if child.status(mi.job) >= 0 then return error(7905,"GDB terminated unexpectedly") end if
      time.sleep(10)
      return ""
    end if
    mi.text = mi.text + chunk
    pos = s.indexOf(mi.text,"\n",0)
    if pos < 0 then return "" end if
  end if
  line = s.trim(s.substr(mi.text,0,pos))
  mi.text = s.substr(mi.text,pos+1,len(mi.text))
  if s.startsWith(line,"~") or s.startsWith(line,"@") then
    message = json.tryParse(s.substr(line,1,len(line)))
    if typeof(message) == "string" and s.trim(message) != "" then print s.trim(message) end if
    return ""
  end if
  if line != "" and line != "(gdb)" and not s.contains("=&*^0123456789",line[0]) then print line end if
  return line
end function

/// @internal
function _request(mi, command)
  mi.seq = mi.seq + 1
  token = "" + mi.seq
  if not child.write(mi.job, token + command + "\n") then return error(7905,"GDB command failed") end if
  start = time.ticks()
  while time.ticks() - start < 15000
    line = _line(mi)
    if s.startsWith(line,token + "^") then return line end if
    if s.startsWith(line,"*stopped") then mi.pending = line end if
  end while
  return error(7905,"GDB timeout on " + command)
end function

/// @internal
function _field(text, key)
  start = 0
  while start < len(text)
    pos = s.indexOf(text,key + "=\"",start)
    if pos < 0 then return "" end if
    if pos > 0 and not s.contains(",{[",text[pos-1]) then start = pos + 1; continue end if
    pos = pos + len(key)+1
    i = pos+1
    while i < len(text)
      if text[i] == "\"" then
        result = json.tryParse(s.substr(text,pos,i-pos+1))
        if typeof(result) == "string" then return result end if
        return s.substr(text,pos+1,i-pos-1)
      end if
      if text[i] == "\\" then i = i+1 end if
      i = i+1
    end while
    break
  end while
  return ""
end function

/// @internal
function _require(mi, command)
  response = _request(mi,command)
  if s.contains(response,"^error") then return error(7905,"GDB: " + _field(response,"msg")) end if
  return response
end function

/// @internal
function locals(text)
  result = []
  for each raw in s.split(text,"{")
    name = _field(raw,"name")
    value = _field(raw,"value")
    if name == "" or value == "" or len(value) > 1024 then continue end if
    scalar = json.tryParse(value)
    if scalar is void then scalar = value end if
    if typeof(scalar) == "struct" or typeof(scalar) == "array" then continue end if
    result = result + [[name,values.primitive(scalar)]]
  end for
  return result
end function

/// @internal
function _frames(state,text)
  parts = s.split(text,"frame={")
  stack = ""
  first = ["",0,""]
  if len(parts) < 2 then return first + [stack] end if
  for i = 1 to len(parts)-1
    raw = parts[i]
    file = _field(raw,"fullname")
    if file == "" then file = _field(raw,"file") end if
    line = try(toNumber(_field(raw,"line")))
    if file == "" or typeof(line) != "int" or line < 1 then continue end if
    file = session.relative(state.root,session.slash(file))
    name = _field(raw,"func")
    if first[1] == 0 then first = [file,line,name] end if
    if stack != "" then stack = " > " + stack end if
    stack = name + "@" + file + ":" + line + stack
  end for
  return first + [stack]
end function

/// @internal
function _sync(mi,state)
  wanted = s.replaceAll(session.slash(session.read(state.breaks)),"\r","")
  keep = []
  for each entry in mi.installed
    if s.contains("\n"+wanted+"\n","\n"+entry[0]+"\n") then
      keep = keep + [entry]
    else
      _request(mi,"-break-delete " + entry[1])
    end if
  end for
  for each key in s.split(wanted,"\n")
    pos = s.lastIndexOf(key,":")
    if pos < 1 then continue end if
    file = s.substr(key,0,pos)
    number = try(toNumber(s.substr(key,pos+1,len(key))))
    if typeof(number) != "int" or number < 1 or s.contains(file,"../") or not fs.isFile(state.root+"/"+file) then continue end if
    present = false
    for each entry in keep
      if entry[0] == key then present = true; break end if
    end for
    if present then continue end if
    response = _request(mi,"-break-insert " + json.stringify(state.root+"/"+file+":"+number))
    id = _field(response,"number")
    if id != "" then
      keep = keep + [[key,id]]
    else
      print "MINIIDE_DEBUG_SKIP\t" + key + "\t" + _field(response,"msg")
    end if
  end for
  mi.installed = keep
end function

/// @internal
function _exitCode(code)
  if code == "" then return 0 end if
  base = 10
  if code[0] == "0" then base = 8 end if
  result = 0
  for i = 0 to len(code)-1
    digit = s.indexOf("0123456789",code[i],0)
    if digit < 0 or digit >= base then return 1 end if
    result = result * base + digit
  end for
  return result
end function

/// @internal
function _shutdown(job)
  if child.status(job) < 0 then
    child.write(job,"-gdb-exit\n")
    for i = 1 to 12
      if child.status(job) >= 0 then break end if
      time.sleep(10)
    end for
  end if
  child.close(job)
end function

/// @internal
function run(state,exe,output,args)
  job = child.start(state.root,exe,["--quiet","--nx","--interpreter=mi2"],true)
  defer _shutdown(job)
  mi = Mi(job,"",0,"",[])
  _require(mi,"-gdb-set pagination off")
  _require(mi,"-gdb-set confirm off")
  _require(mi,"-gdb-set startup-with-shell off")
  _require(mi,"-file-exec-and-symbols " + json.stringify(output))
  params = ""
  for each arg in args
    params = params + " " + json.stringify(arg)
  end for
  _require(mi,"-exec-arguments" + params)
  _require(mi,"-break-insert -t main")
  _sync(mi,state)
  print "MINIIDE_DEBUG_START\tnative-gdb"
  _require(mi,"-exec-run")
  last = "step"
  while true
    if session.read(state.control) == "stop" then return 1 end if
    line = mi.pending
    mi.pending = ""
    if line == "" then line = _line(mi) end if
    if not s.startsWith(line,"*stopped") then continue end if
    reason = _field(line,"reason")
    if reason == "exited-signalled" then return 1 end if
    if s.startsWith(reason,"exited") then return _exitCode(_field(line,"exit-code")) end if
    frame = _frames(state,_request(mi,"-stack-list-frames"))
    if frame[1] == 0 then frame = _frames(state,line) end if
    if frame[1] == 0 then
      if reason == "signal-received" then return error(7905,"Stopped outside project code after a signal") end if
      print "MINIIDE_DEBUG_SKIP\tnative stop without a project source line"
      _require(mi,"-exec-continue")
      continue
    end if
    items = locals(_request(mi,"-stack-list-variables --simple-values"))
    key = frame[0] + ":" + frame[1]
    id = _field(line,"bkptno")
    for each entry in mi.installed
      if entry[1] == id then key = entry[0] end if
    end for
    note = ""
    if len(items) == 0 then note = "No native locals. Use Start Debugging for probe values." end if
    if reason == "signal-received" then print "MINIIDE_DEBUG_SIGNAL\t" + _field(line,"signal-name") end if
    cmd = session.pause(state,job,key,frame[0],frame[1],frame[2],frame[3],items,last != "continue" or reason != "breakpoint-hit",note)
    if cmd == "stop" then return 1 end if
    if cmd != "skip" then _sync(mi,state) end if
    if cmd == "skip" then cmd = "continue" end if
    last = cmd
    if cmd == "out" then
      response = _request(mi,"-exec-finish")
      if s.contains(response,"^error") then
        if not s.contains(response,"outermost") then return error(7905,_field(response,"msg")) end if
        _require(mi,"-exec-continue")
      end if
    else if cmd == "over" then
      _require(mi,"-exec-next")
    else
      _require(mi,"-exec-" + cmd)
    end if
  end while
end function
