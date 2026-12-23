// SPDX-License-Identifier: Apache-2.0
//! Fetch, ordinary push and explicit force-with-lease for the current branch.
package git.remote

import std.fs as fs
import std.string as s
import "branches.ml" as branches
import "commit.ml" as commit
import "remote_graph.ml" as graph
import "remote_wire.ml" as wire
import "remote_http.ml" as http
import "repository.ml" as repository
import "timeline.ml" as timeline
import "remote_ssh.ml" as ssh
import "transaction.ml" as tx

/// @internal
function _address(repo,action)
  config = tx.checked(repo.commonDir,"config")
  section = "remote \"origin\""
  url = repository.configFileValue(config,section,"url")
  if action == "push" or action == "force" then
    separate = repository.configFileValue(config,section,"pushurl")
    if typeof(separate) == "string" then url = separate end if
  end if
  if typeof(url) != "string" or url == "" then return error(9430,"Configure an origin URL in .git/config first.") end if
  if s.startsWith(url,"\"") and s.endsWith(url,"\"") and len(url)>2 then url = s.substr(url,1,len(url)-2) end if
  if s.contains(url,"\r") or s.contains(url,"\n") or s.contains(url,"\t") or s.contains(url,"\0") then return error(9430,"Invalid origin URL.") end if
  if s.startsWith(url,"https://") then
    if s.endsWith(url,"/") then url = s.substr(url,0,len(url)-1) end if
    http.parse(url)
    return url
  end if
  if ssh.matches(url) then
    ssh.parse(url)
    return url
  end if
  if s.startsWith(url,"file:///") then
    url = s.substr(url,7,len(url)-7)
#if TARGET_OS == "windows"
    if len(url)>3 and url[2]==":" then url = s.substr(url,1,len(url)-1) end if
#endif
  end if
  if s.contains(url,"://") or s.startsWith(url,"//") or s.startsWith(url,"\\\\") or s.indexOf(url,":",0)>1 then
    return error(9430,"Use a local directory, HTTPS without embedded credentials or an SSH remote.")
  end if
  path = repository.resolve(repo.root,url)
  if path == "" or not fs.isDir(path) then return error(9430,"Local origin directory not found.") end if
  return path
end function

/// @internal
function _head(repo)
  head = repository.head(repo)
  if head[2] != "refs/heads/"+head[0] or not branches._valid(head[0]) then return error(9430,"Check out a named branch first.") end if
  if head[1] != "" then graph.checkId(repo,head[1]) end if
  return head
end function

/// @internal
function _display(head,url,action,prior)
  tip = head[1]
  if tip == "" then tip = "unborn" end if
  if action == "force" then
    if prior == "" then return error(9430,"Fetch this branch first. An existing remote commit is required for a lease.") end if
    if head[1] == "" then return error(9430,"Create a commit before pushing.") end if
    return "Force with lease: "+head[0]+"\nDestination: "+url+"\nExpected remote: "+prior+"\nNew commit: "+tip
  end if
  return head[0] + " (" + tip + ") -> " + url
end function

/// Describe the origin destination for a user confirmation.
/// @param repo Open source repository.
/// @param action Fetch, push, or force with a lease.
function destination(repo,action)
  head = _head(repo)
  prior = ""
  if action == "force" then prior = _ref(repo,"refs/remotes/origin/"+head[0]) end if
  return _display(head,_address(repo,action),action,prior)
end function

/// @internal
function _local(path,action)
  if tx.kind(path) != "directory" then return error(9430,"Origin must be a regular directory.") end if
  if fs.exists(fs.joinPath(path,".git")) then
    if action != "fetch" then return error(9430,"Local push requires a bare destination.") end if
    return repository.open(path)
  end if
  if not fs.isFile(tx.checked(path,"HEAD")) or tx.kind(fs.joinPath(path,"objects")) != "directory" or tx.kind(fs.joinPath(path,"refs")) != "directory" then
    return error(9430,"Expected a Git repository as origin.")
  end if
  config = tx.checked(path,"config")
  bare = repository.configFileValue(config,"core","bare")
  if typeof(bare) != "string" or s.toLowerAscii(bare) != "true" then return error(9430,"Expected a bare Git origin.") end if
  if action != "fetch" then
    policy = repository.configFileValue(config,"receive","denynonfastforwards")
    if action == "force" and typeof(policy) == "string" and not s.contains("|false|no|off|0|","|"+s.toLowerAscii(policy)+"|") then
      return error(9430,"Local origin disallows forced updates.")
    end if
    if fs.exists(fs.joinPath(path,"worktrees")) or typeof(repository.configFileValue(config,"core","hookspath")) == "string" then
      return error(9430,"Cannot push directly to a repository with worktrees or custom hooks.")
    end if
    for each name in ["pre-receive","update","post-receive","post-update","proc-receive","reference-transaction"]
      if fs.exists(tx.checked(path,"hooks/"+name)) then return error(9430,"Local receive hooks require a Git server.") end if
    end for
  end if
  return repository.Repository(path,path,path,repository.objectAlgorithm(path))
end function

/// @internal
function _ref(repo,name)
  tx.checked(repo.commonDir,name)
  tx.checked(repo.commonDir,"packed-refs")
  oid = repository.resolveRef(repo,name)
  if oid != "" then graph.checkId(repo,oid) end if
  return oid
end function

/// @internal
function _publish(repo,name,old,tip)
  tx.checked(repo.commonDir,name,true)
  commit.updateRef(repo,name,old,tip)
  return true
end function

/// @internal
function _transfer(repo,url,head,action,prior)
  if s.startsWith(url,"https://") then return wire.transfer(repo,url,head,action,prior) end if
  if ssh.matches(url) then return ssh.transfer(repo,url,head,action,prior) end if
  origin = _local(url,action)
  if repo.algorithm != origin.algorithm then return error(9430,"Incompatible object formats.") end if
  if repo.commonDir == origin.commonDir then return error(9430,"Origin is the current repository.") end if
  tip = _ref(origin,head[2])
  if action == "fetch" then
    if tip == "" then return error(9430,"Branch does not exist on origin.") end if
    graph.install(repo,graph.collect(origin,tip,prior))
    return tip
  end if
  wire.checkPush(repo,head,tip,action,prior)
  if tip == head[1] then return tip end if
  graph.install(origin,graph.collect(repo,head[1],tip))
  _publish(origin,head[2],tip,head[1])
  return head[1]
end function

/// Fetch or push the current branch, retaining the local checkout and index.
/// @param repo Open worktree repository.
/// @param action Fetch, push, or force with a lease.
/// @param confirmed Reviewed destination from the confirmation dialog for pushes.
function sync(repo,action,confirmed = "")
  if action != "fetch" and action != "push" and action != "force" then return error(9430,"Invalid remote action.") end if
  url = _address(repo,action)
  head = _head(repo)
  name = "refs/remotes/origin/"+head[0]
  prior = _ref(repo,name)
  if (action != "fetch" or confirmed != "") and confirmed != _display(head,url,action,prior) then
    return error(9430,"Branch, tracked commit or origin changed. Review the current destination first.")
  end if
  if action != "fetch" then
    if head[1] == "" then return error(9430,"Create a commit before pushing.") end if
  end if
  if prior != "" then timeline.revision(repo,prior) end if
  tip = _transfer(repo,url,head,action,prior)
  if tip != prior then
    saved = try(_publish(repo,name,prior,tip))
    if typeof(saved) == "error" then
      if action != "fetch" then return error(9430,"Push succeeded, but the tracking ref changed or is locked. Fetch again.") end if
      return saved
    end if
  end if
  result = "Fetched origin/"
  if action == "push" then result = "Pushed origin/" end if
  if action == "force" then result = "Pushed with lease to origin/" end if
  return result+head[0]+" at "+s.substr(tip,0,12)
end function
