// SPDX-License-Identifier: Apache-2.0
//! Git protocol v0 for a reviewed branch over Smart HTTPS or SSH.
package git.remote_wire

import std.bytes as by
import std.string as s
import "remote_graph.ml" as graph
import "remote_http.ml" as http
import "remote_pack.ml" as pack
import "timeline.ml" as timeline

/// @internal
function pkt(line)
  n = bytes(2,0)
  by.writeU16BE(n,0,len(bytes(line))+4)
  return by.toHex(n)+line
end function

/// @internal
function _line(data,pos)
  i = pos[0]
  if i+4>len(data) then return error(9434,"Missing Git packet header.") end if
  raw = by.fromHex(decode(slice(data,i,4),"utf-8"))
  if typeof(raw)!="bytes" or len(raw)!=2 then return error(9434,"Malformed Git packet size.") end if
  count = by.readU16BE(raw,0)
  if count==0 then pos[0]=i+4; return "" end if
  if count<=4 or count>65520 or i+count>len(data) then return error(9434,"Invalid Git packet size.") end if
  pos[0] = i+count
  line = decode(slice(data,i+4,count-4),"utf-8")
  if s.endsWith(line,"\n") then line = s.substr(line,0,len(line)-1) end if
  if line=="" or s.startsWith(line,"ERR ") then return error(9434,"Origin rejected the Git request.") end if
  return line
end function

/// @internal
function advertised(repo,service,name,data)
  pos = [0]
  if service != "" then
    if _line(data,pos)!="# service="+service or _line(data,pos)!="" then return error(9434,"Origin does not support Smart HTTP.") end if
  end if
  result = ""
  caps = " "
  first = true
  while true
    line = _line(data,pos)
    if line=="" then break end if
    if first then
      pair = s.split(line,"\0")
      if len(pair)==2 then caps = " "+pair[1]+" " end if
      line = pair[0]
      first = false
    end if
    fields = s.split(line," ")
    if len(fields)!=2 then return error(9434,"Malformed remote ref advertisement.") end if
    graph.checkId(repo,fields[0])
    if fields[1]==name then
      if result!="" then return error(9434,"Duplicate remote ref.") end if
      result = fields[0]
    end if
  end while
  if pos[0]!=len(data) then return error(9434,"Trailing remote advertisement data.") end if
  if repo.algorithm=="sha256" and not s.contains(caps," object-format=sha256 ") then return error(9434,"Server does not advertise SHA-256.") end if
  return [result,caps]
end function

/// @internal
function _format(repo,caps)
  if s.contains(caps," object-format="+repo.algorithm+" ") then return " object-format="+repo.algorithm end if
  return ""
end function

/// @internal
function want(repo,tip,caps,prior)
  options = ""
  if s.contains(caps," ofs-delta ") then options = " ofs-delta" end if
  if s.contains(caps," no-progress ") then options = options+" no-progress" end if
  body = pkt("want "+tip+options+_format(repo,caps)+"\n")+"0000"
  if prior!="" then body = body + pkt("have "+prior+"\n") end if
  return bytes(body+pkt("done\n"))
end function

/// @internal
function fetched(repo,data,tip,prior)
  pos = [0]
  answer = _line(data,pos)
  if answer!="NAK" and (prior=="" or answer!="ACK "+prior) then return error(9434,"Invalid upload-pack acknowledgement.") end if
  incoming = pack.unpack(repo,slice(data,pos[0],len(data)-pos[0]))
  selected = graph.collect(repo,tip,prior,incoming)
  graph.install(repo,selected)
  return tip
end function

/// @internal
function checkPush(repo,head,tip,action,prior)
  if action == "force" then
    if prior == "" or prior != tip then return error(9434,"Push refused. Origin differs from the reviewed commit. Fetch and review the remote changes.") end if
    return true
  end if
  if action != "push" then return error(9434,"Expected a push operation.") end if
  if tip!="" and not timeline.merged(repo,head[1],tip) then return error(9434,"Non-fast-forward push refused. Fetch and integrate the remote changes first.") end if
  return true
end function

/// @internal
function update(repo,head,tip,caps,action = "push",prior = "")
  if not s.contains(caps," report-status ") then return error(9434,"Server cannot confirm the pushed ref.") end if
  checkPush(repo,head,tip,action,prior)
  old = tip
  if old=="" then old = by.toHex(bytes(graph.width(repo),0)) end if
  line = old+" "+head[1]+" "+head[2]+"\0 report-status"+_format(repo,caps)+"\n"
  return by.concat(bytes(pkt(line)+"0000"),pack.encode(repo,graph.collect(repo,head[1],tip)))
end function

/// @internal
function accepted(data,name)
  pos = [0]
  if _line(data,pos)!="unpack ok" or _line(data,pos)!="ok "+name or _line(data,pos)!="" or pos[0]!=len(data) then
    return error(9434,"Origin did not confirm the pushed branch. Fetch before retrying.")
  end if
  return true
end function

/// @internal
function transfer(repo,url,head,action,prior)
  service = "git-upload-pack"
  if action!="fetch" then service = "git-receive-pack" end if
  refs = advertised(repo,service,head[2],http.request(url,service))
  tip = refs[0]
  if action=="fetch" then
    if tip=="" then return error(9434,"Origin has no matching branch.") end if
    if tip==prior then return tip end if
    return fetched(repo,http.request(url,service,want(repo,tip,refs[1],prior)),tip,prior)
  end if
  checkPush(repo,head,tip,action,prior)
  if tip==head[1] then return tip end if
  accepted(http.request(url,service,update(repo,head,tip,refs[1],action,prior)),head[2])
  return head[1]
end function
