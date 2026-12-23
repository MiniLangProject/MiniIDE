// SPDX-License-Identifier: Apache-2.0
//! Binary Smart HTTP requests with platform TLS validation and no redirects.
package git.remote_http

import std.bytes as by
import std.encoding.base64 as b64
import std.process as proc
import std.string as s

#if TARGET_OS == "linux"
/// @internal
extern function soup_session_new() from "libsoup-3.0.so.0" returns ptr
/// @internal
extern function soup_session_set_timeout(session as ptr,n as u32) from "libsoup-3.0.so.0" returns void
/// @internal
extern function soup_message_new(method as cstr,url as cstr) from "libsoup-3.0.so.0" returns ptr
/// @internal
extern function soup_message_add_flags(msg as ptr,flags as u32) from "libsoup-3.0.so.0" returns void
/// @internal
extern function soup_message_get_request_headers(msg as ptr) from "libsoup-3.0.so.0" returns ptr
/// @internal
extern function soup_message_headers_replace(headers as ptr,name as cstr,content as cstr) from "libsoup-3.0.so.0" returns void
/// @internal
extern function soup_message_set_request_body_from_bytes(msg as ptr,mime as cstr,data as ptr) from "libsoup-3.0.so.0" returns void
/// @internal
extern function soup_session_send(session as ptr,msg as ptr,cancel as ptr,err as ptr) from "libsoup-3.0.so.0" returns ptr
/// @internal
extern function soup_message_get_status(msg as ptr) from "libsoup-3.0.so.0" returns u32
/// @internal
extern function g_bytes_new(data as bytes,n as u64) from "libglib-2.0.so.0" returns ptr
/// @internal
extern function g_bytes_unref(data as ptr) from "libglib-2.0.so.0" returns void
/// @internal
extern function g_object_unref(obj as ptr) from "libgobject-2.0.so.0" returns void
/// @internal
extern function g_input_stream_read(stream as ptr,data as bytes,n as u64,cancel as ptr,err as ptr) from "libgio-2.0.so.0" returns i64
#else
/// @internal
extern function WinHttpOpen(name as wstr,n as u32,proxy as ptr,bypass as ptr,flags as u32) from "winhttp.dll" returns ptr
/// @internal
extern function WinHttpConnect(session as ptr,host as wstr,port as int,reserved as u32) from "winhttp.dll" returns ptr
/// @internal
extern function WinHttpOpenRequest(conn as ptr,method as wstr,path as wstr,version as ptr,referrer as ptr,accept as ptr,flags as u32) from "winhttp.dll" returns ptr
/// @internal
extern function WinHttpSetOption(req as ptr,option as u32,value as bytes,n as u32) from "winhttp.dll" returns bool
/// @internal
extern function WinHttpSetTimeouts(session as ptr,a as int,b as int,c as int,d as int) from "winhttp.dll" returns bool
/// @internal
extern function WinHttpSendRequest(req as ptr,headers as wstr,n as u32,data as bytes,count as u32,size as u32,ctx as ptr) from "winhttp.dll" returns bool
/// @internal
extern function WinHttpReceiveResponse(req as ptr,reserved as ptr) from "winhttp.dll" returns bool
/// @internal
extern function WinHttpQueryHeaders(req as ptr,level as u32,name as ptr,result as bytes,n as bytes,index as ptr) from "winhttp.dll" returns bool
/// @internal
extern function WinHttpReadData(req as ptr,data as bytes,n as u32,used as bytes) from "winhttp.dll" returns bool
/// @internal
extern function WinHttpCloseHandle(h as ptr) from "winhttp.dll" returns bool
#endif

/// @internal
function parse(url)
  if not s.startsWith(url,"https://") or len(url)>4096 then return error(9433,"Expected HTTPS origin.") end if
  i = s.indexOf(url,"/",8)
  if i<=8 or i+1>=len(url) then return error(9433,"Expected a remote repository path.") end if
  authority = s.substr(url,8,i-8)
  splitHost = s.split(authority,":")
  host = splitHost[0]
  if len(splitHost)>2 or host=="" then return error(9433,"Invalid HTTPS origin.") end if
  path = s.substr(url,i,len(url)-i)
  allowed = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ.-"
  for n = 0 to len(host)-1
    if not s.contains(allowed,host[n]) then return error(9433,"Use a DNS host without embedded credentials.") end if
  end for
  for n = 0 to len(path)-1
    if not s.contains(allowed+"/_~%",path[n]) then return error(9433,"Use a URL-encoded HTTPS path without a query or credentials.") end if
  end for
  if s.contains(path,"..") or s.contains(path,"//") then return error(9433,"Invalid origin path.") end if
  port = 443
  if len(splitHost)==2 then
    port = toNumber(splitHost[1])
    if typeof(port)!="int" or port<1 or port>65535 or (""+port)!=splitHost[1] then return error(9433,"Invalid HTTPS port.") end if
  end if
  return [host,port,path]
end function

/// @internal
function _credential(url)
  configured = try(proc.environment("MINIIDE_GIT_URL"))
  if typeof(configured) != "string" or configured != url then return "" end if
  user = try(proc.environment("MINIIDE_GIT_USERNAME"))
  token = try(proc.environment("MINIIDE_GIT_TOKEN"))
  if typeof(user)!="string" or user=="" or typeof(token)!="string" or token=="" then return "" end if
  return "Basic "+b64.toBase64(bytes(user+":"+token))
end function

/// @internal
function _valid(handle)
  return typeof(handle)=="int" and handle!=0
end function

/// @internal
function _read(handle,buffer)
#if TARGET_OS == "linux"
  return g_input_stream_read(handle,buffer,len(buffer),0,0)
#else
  n = bytes(4,0)
  if not WinHttpReadData(handle,buffer,len(buffer),n) then return -1 end if
  return by.readU32LE(n,0)
#endif
end function

/// @internal
function _bytes(handle,status)
  if status!=200 then return error(9433,"Origin returned HTTP "+status+". Verify the exact remote URL and credentials.") end if
  block = bytes(65536,0)
  data = bytes(65536,0)
  size = 0
  while true
    n = _read(handle,block)
    if n<0 or n>len(block) then return error(9433,"Cannot read origin response.") end if
    if n==0 then return slice(data,0,size) end if
    if size+n>134217728 then return error(9433,"Origin response exceeds 128 MiB.") end if
    if size+n>len(data) then
      larger = bytes(len(data)*2,0)
      copyBytes(larger,0,data,0,size)
      data = larger
    end if
    copyBytes(data,size,block,0,n)
    size = size+n
  end while
end function

/// @internal
function _send(handles,parts,url,method,suffix,auth,mime,accept,payload)
#if TARGET_OS == "linux"
  handles[0] = soup_session_new()
  if not _valid(handles[0]) then return error(9433,"Cannot open HTTPS session.") end if
  soup_session_set_timeout(handles[0],60)
  handles[1] = soup_message_new(method,url+suffix)
  msg = handles[1]
  if not _valid(msg) then return error(9433,"Cannot prepare HTTPS request.") end if
  soup_message_add_flags(msg,2)
  headers = soup_message_get_request_headers(msg)
  soup_message_headers_replace(headers,"Accept",accept)
  soup_message_headers_replace(headers,"User-Agent","MiniIDE/1.0")
  if auth!="" then soup_message_headers_replace(headers,"Authorization",auth) end if
  if method=="POST" then
    body = g_bytes_new(payload,len(payload))
    soup_message_set_request_body_from_bytes(msg,mime,body)
    g_bytes_unref(body)
  end if
  handles[2] = soup_session_send(handles[0],msg,0,0)
  if not _valid(handles[2]) then return error(9433,"HTTPS request failed. Check connectivity and TLS trust.") end if
  return _bytes(handles[2],soup_message_get_status(msg))
#else
  handles[0] = WinHttpOpen("MiniIDE/1.0",0,0,0,0)
  if not _valid(handles[0]) then return error(9433,"Cannot open HTTPS session.") end if
  WinHttpSetTimeouts(handles[0],15000,15000,60000,60000)
  handles[1] = WinHttpConnect(handles[0],parts[0],parts[1],0)
  if not _valid(handles[1]) then return error(9433,"Cannot connect to origin.") end if
  handles[2] = WinHttpOpenRequest(handles[1],method,parts[2]+suffix,0,0,0,0x00800000)
  req = handles[2]
  if not _valid(req) then return error(9433,"Cannot prepare HTTPS request.") end if
  // WINHTTP_OPTION_REDIRECT_POLICY = NEVER, disable cookies and automatic credentials.
  if not WinHttpSetOption(req,88,bytes(4,0),4) or not WinHttpSetOption(req,63,by.fromHex("05000000"),4) then return error(9433,"Cannot set HTTPS redirect or authentication policy.") end if
  headers = "Accept: "+accept+"\r\n"
  if auth!="" then headers = headers+"Authorization: "+auth+"\r\n" end if
  if method=="POST" then headers = headers+"Content-Type: "+mime+"\r\n" end if
  if not WinHttpSendRequest(req,headers,len(headers),payload,len(payload),len(payload),0) then return error(9433,"HTTPS request failed. Check connectivity and TLS trust.") end if
  if not WinHttpReceiveResponse(req,0) then return error(9433,"No HTTPS response.") end if
  code = bytes(4,0)
  if not WinHttpQueryHeaders(req,0x20000013,0,code,by.fromHex("04000000"),0) then return error(9433,"Missing HTTPS status.") end if
  return _bytes(req,by.readU32LE(code,0))
#endif
end function

/// @internal
function request(url,service,payload = void)
  parts = parse(url)
  method = "POST"
  suffix = "/"+service
  mime = "application/x-"+service
  accept = mime+"-result"
  if payload is void then
    method = "GET"
    suffix = "/info/refs?service="+service
    accept = mime+"-advertisement"
    payload = bytes(0,0)
  end if
  handles = [0,0,0]
  response = try(_send(handles,parts,url,method,suffix,_credential(url),mime+"-request",accept,payload))
  for each i in [2,1,0]
    if _valid(handles[i]) then
#if TARGET_OS == "linux"
      g_object_unref(handles[i])
#else
      WinHttpCloseHandle(handles[i])
#endif
    end if
  end for
  return response
end function
