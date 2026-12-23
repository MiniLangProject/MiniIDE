// SPDX-License-Identifier: Apache-2.0
//! Native Git packet exchange through the system OpenSSH client and a verified host key.
package git.remote_ssh

import std.fs as fs
import std.string as s
import "remote_ssh_pipe.ml" as pipe
import "remote_wire.ml" as wire

/// @internal
function matches(url)
  if s.startsWith(url,"ssh://") then return true end if
  i = s.indexOf(url,":",0)
  if i<=1 or s.contains(url,"://") then return false end if
  host = s.substr(url,0,i)
  return not s.contains(host,"/") and not s.contains(host,"\\")
end function

/// @internal
function _valid(part,extra)
  if part=="" or part[0]=="-" or part=="." or part==".." then return false end if
  allowed = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ.-_"+extra
  for i = 0 to len(part)-1
    if not s.contains(allowed,part[i]) then return false end if
  end for
  return true
end function

/// @internal
function parse(url)
  if len(url)>4096 or not matches(url) then return error(9461,"Expected an SSH repository URL.") end if
  uri = s.startsWith(url,"ssh://")
  port = "22"
  authority = ""
  path = ""
  if uri then
    slash = s.indexOf(url,"/",6)
    if slash<=6 then return error(9461,"Missing SSH repository path.") end if
    authority = s.substr(url,6,slash-6)
    path = s.substr(url,slash,len(url)-slash)
    parts = s.split(authority,":")
    if len(parts)>2 then return error(9461,"Use a DNS name or IPv4 address without a password.") end if
    if len(parts)==2 then
      port = parts[1]
      n = toNumber(port)
      if typeof(n)!="int" or n<1 or n>65535 or (""+n)!=port then return error(9461,"Invalid SSH port.") end if
    end if
    authority = parts[0]
  else
    i = s.indexOf(url,":",0)
    authority = s.substr(url,0,i)
    path = s.substr(url,i+1,len(url)-i-1)
  end if
  userHost = s.split(authority,"@")
  if len(userHost)>2 then return error(9461,"Expected one SSH user and host.") end if
  for each item in userHost
    if not _valid(item,"") or len(item)>253 then return error(9461,"Invalid SSH username or host.") end if
  end for
  // Only validated portable components may enter the single remote command argument.
  if s.endsWith(path,"/") then path = s.substr(path,0,len(path)-1) end if
  relative = path
  if s.startsWith(path,"//") then return error(9461,"Invalid SSH repository path.") end if
  if s.startsWith(path,"/") then relative = s.substr(path,1,len(path)-1) end if
  if relative=="" or s.contains(relative,"//") then return error(9461,"Missing SSH repository name.") end if
  for each part in s.split(relative,"/")
    if not _valid(part,"+") then return error(9461,"Use a simple SSH repository path without shell characters.") end if
  end for
  return [authority,port,path]
end function

/// @internal
function arguments(url,action)
  address = parse(url)
  service = "git-upload-pack"
  if action=="push" or action=="force" then
    service = "git-receive-pack"
  else if action!="fetch" then
    return error(9461,"Invalid SSH operation.")
  end if
  // Disable configuration-driven proxies, forwarding, prompts and automatic host key updates.
  options = ["-T","-F","none","-o","StrictHostKeyChecking=yes","-o","BatchMode=yes","-o","UpdateHostKeys=no","-o","PreferredAuthentications=publickey","-o","ClearAllForwardings=yes","-o","ForwardAgent=no","-o","ConnectionAttempts=1","-o","ConnectTimeout=15","-o","ServerAliveInterval=20","-o","ServerAliveCountMax=3"]
  return options+["-p",address[1],"--",address[0],service+" '"+address[2]+"'"]
end function

/// @internal
function _done(job,tip)
  pipe.send(job,bytes("0000"))
  pipe.receive(job,false)
  return tip
end function

/// @internal
function exchange(job,repo,head,action,prior)
  refs = wire.advertised(repo,"",head[2],pipe.receive(job,true))
  tip = refs[0]
  if action=="fetch" then
    if tip=="" then return error(9461,"Origin has no matching branch.") end if
    if tip==prior then return _done(job,tip) end if
    pipe.send(job,wire.want(repo,tip,refs[1],prior))
    return wire.fetched(repo,pipe.receive(job,false),tip,prior)
  end if
  wire.checkPush(repo,head,tip,action,prior)
  if tip==head[1] then return _done(job,tip) end if
  pipe.send(job,wire.update(repo,head,tip,refs[1],action,prior))
  wire.accepted(pipe.receive(job,false),head[2])
  return head[1]
end function

/// @internal
function transfer(repo,url,head,action,prior)
#if TARGET_OS == "linux"
  exe = "/usr/bin/ssh"
#else
  exe = fs.joinPath(pipe.systemDir(),"OpenSSH\\ssh.exe")
#endif
  if not fs.isFile(exe) then return error(9461,"Install the system OpenSSH client for SSH remotes.") end if
  job = pipe.start(exe,arguments(url,action))
  result = try(exchange(job,repo,head,action,prior))
  pipe.close(job)
  return result
end function
