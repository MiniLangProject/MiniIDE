// SPDX-License-Identifier: Apache-2.0
import "ai/assistant.ml" as assistant
import "ai/channel.ml" as channel
import "editor/session.ml" as session
import std.fs as fs
import std.string as s

function main(args)
  root = args[0]
  if assistant.normalize_provider("MiniLLM") != "minillm" then return 1 end if
  if not assistant.is_local(assistant.normalize_provider("MiniLLM-Vulkan")) then return 11 end if
  if not assistant.is_local("minillm") or assistant.is_local("openai-compatible") then return 12 end if
  if assistant.normalize_tool_mode("unknown") != "read-only" then return 2 end if
  for each name in ["../outside.ml","..\\outside.ml","/root.ml","C:\\other.ml",".miniide.cfg",".env",".git/config.ml","file.ml:ads.ml","hidden/.secret.txt","data.bin"]
    if assistant.resolve(root,name) != "" then return 3 end if
  end for
  path = fs.joinPath(root,"file.ml2")
  if assistant.resolve(root,"file.ml2") != path then return 4 end if
  if not session._publish(path,"original",void,false) then return 5 end if
  // A file created externally during review must survive the confirmation.
  conflict = try(session._publish(path,"overwritten",void,false))
  if typeof(conflict) != "error" or fs.readAllText(path) != "original" then return 6 end if
  draft = "print \"Grüße\"\n"
  context = assistant.active_file_text(root,path,0,[draft])
  if not s.contains(context,draft) then return 7 end if
  hidden = fs.joinPath(root,".miniide.cfg")
  if s.contains(assistant.active_file_text(root,hidden,0,["secret"]),"secret") then return 8 end if
  if fs.exists(fs.joinPath(root,"linked.ml")) and assistant.resolve(root,"linked.ml") != "" then return 9 end if
  inbox = fs.joinPath(root,"test.request")
  channel.put(inbox,["tool","read",[["text",draft]]])
  event = channel.take(inbox)
  if event[2][0][1] != draft or fs.exists(inbox) or channel.take(inbox) is not void then return 10 end if
  print "Assistant paths, safe creation, unsaved context and UTF-8 messages OK"
  return 0
end function
