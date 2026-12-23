// SPDX-License-Identifier: Apache-2.0
//! Rename a project directory and its matching MiniLang manifest.
package project.rename

import std.fs as fs
import std.string as s
import std.process as process
import "project/project.ml" as projects
import "git/atomic.ml" as atomic
import "editor/session.ml" as session

/// @internal
function rebase(path, old, dest)
  if typeof(path) != "string" or len(path) < len(old) then return path end if
  prefix = s.substr(path,0,len(old))
#if TARGET_OS == "windows"
  if s.toLowerAscii(s.replaceAll(prefix,"/","\\")) != s.toLowerAscii(old) then return path end if
#else
  if prefix != old then return path end if
#endif
  if len(path) == len(old) then return dest end if
  if path[len(old)] != "/" and path[len(old)] != "\\" then return path end if
  return dest + s.substr(path,len(old),len(path)-len(old))
end function

/// @internal
function paths(items, old, dest)
  result = []
  for each path in items
    result = result + [rebase(path,old,dest)]
  end for
  return result
end function

/// @internal
function valid(name)
  if name == "" or name != s.trim(name) or s.endsWith(name,".") then return false end if
  for each ch in ["\\","/",":","*","?","\"","<",">","|","\r","\n","\t"]
    if s.contains(name,ch) then return false end if
  end for
  base = s.toLowerAscii(s.split(name,".")[0])
  for each device in ["con","prn","aux","nul","com1","com2","com3","com4","com5","com6","com7","com8","com9","lpt1","lpt2","lpt3","lpt4","lpt5","lpt6","lpt7","lpt8","lpt9"]
    if base == device then return false end if
  end for
  return true
end function

/// @internal
function _rewrite(raw, project, dest, name, linked)
  lines = s.split(raw,"\n")
  found = false
  for i = 0 to len(lines)-1
    row = lines[i]
    eq = s.indexOf(row,"=",0)
    if eq < 1 then continue end if
    key = s.trim(s.substr(row,0,eq))
    value = s.trim(s.substr(row,eq+1,len(row)))
    replacement = value
    if key == "name" and linked then
      found = true
      replacement = name
    else if key == "output" or key == "entry" or key == "workingDir" or key == "testEntry" or key == "importPath" then
      replacement = rebase(value,project.root,dest)
      if linked and key == "output" and s.replaceAll(value,"\\","/") == "build/"+project.name+".exe" then
        replacement = s.substr(value,0,6)+name+".exe"
      end if
    end if
    if replacement != value then
      start = s.indexOf(row,value,eq+1)
      if value == "" then start = eq+1 end if
      lines[i] = s.substr(row,0,start)+replacement+s.substr(row,start+len(value),len(row))
    end if
  end for
  text = s.join(lines,"\n")
  if linked and not found then
    newline = "\n"
    if s.contains(raw,"\r\n") then newline = "\r\n" end if
    text = "name="+name+newline+text
  end if
  return text
end function

/// @internal
function _move(old, dest)
  if old == dest then return true end if
  moved = try(atomic.publish(old,dest,false))
  return typeof(moved) != "error"
end function

/// Return the actual root, manifest and an optional diagnostic, including on rollback failure.
/// @internal
function run(project, name, linked)
  old = project.root
  base = projects.basename(old)
  original = project.manifest
  if base == "" or not valid(name) then return [old,original,"Choose a valid folder name."] end if
  dest = s.substr(old,0,len(old)-len(base))+name
  if dest == old then return [old,original,""] end if
  collision = fs.exists(dest)
#if TARGET_OS == "windows"
  if s.toLowerAscii(dest) == s.toLowerAscii(old) then collision = false end if
#endif
  if collision then return [old,original,"A file or folder already exists at "+dest] end if
  manifest = rebase(original,old,dest)
  target = manifest
  raw = ""
  text = ""
  if projects.has_ext(original,".mlproj") and fs.isFile(original) then
    raw = try(fs.readAllText(original))
    if typeof(raw) != "string" then return [old,original,"Cannot read "+original] end if
    text = _rewrite(raw,project,dest,name,linked)
    if linked and projects.basename(original) == base+".mlproj" then
      target = projects.path_join(dest,name+".mlproj")
    end if
  end if
  cwd = process.currentDirectory()
  next = rebase(cwd,old,dest)
  if cwd != next then
    changed = try(process.setCurrentDirectory(s.substr(old,0,len(old)-len(base))))
    if typeof(changed) == "error" then return [old,original,"Could not leave the project directory."] end if
  end if
  if not _move(old,dest) then
    if cwd != next then restored = try(process.setCurrentDirectory(cwd)) end if
    return [old,original,"Cannot move the project folder. Check permissions and close programs using it."]
  end if
  message = ""
  if not _move(manifest,target) then
    message = "Cannot rename the project file to "+projects.basename(target)
  else if raw != text then
    written = try(session._publish(target,text,raw))
    if typeof(written) == "error" then
      message = written.message
      if not _move(target,manifest) then manifest = target end if
    end if
  end if
  if message != "" then
    if _move(dest,old) then
      if cwd != next then restored = try(process.setCurrentDirectory(cwd)) end if
      return [old,rebase(manifest,dest,old),message]
    end if
    target = manifest
    message = message + "\nThe folder is now at "+dest
  end if
  if cwd != next then restored = try(process.setCurrentDirectory(next)) end if
  return [dest,target,message]
end function
