// SPDX-License-Identifier: Apache-2.0
//! Linux transport for the MiniLLM worker's remote session (non-streaming HTTP).
package ai.linux_remote
import std.llm_chat as chat
import std.llm_json as json
import std.ds.list as list
import std.string as s
import std.bytes as raw
import std.process as proc

/// @internal
extern function ide_post(url as cstr, key as cstr, body as cstr, insecure as bool, status as bytes) from "$ORIGIN/libminiide.so" returns cstr

/// @internal
struct RemoteCall
  id, name, arguments
end struct

/// @internal
struct Model
  function close() return true end function
end struct

/// @internal
function _message(role, content)
  return json.object(["role", "content"], [json.string(role), json.string(content)])
end function

/// @internal
function _string(obj, field)
  value = json.get(obj, field)
  if value is void or value.kind != "string" then return "" end if
  return value.stringValue
end function

/// @internal
struct Session
  url, key, answer, pending, calls, history, finishReason

  function begin(settings, messages, summary, schemas)
    entries = [_message("system", settings.systemPrompt + "\n" + summary)]
    for each msg in messages
      item = _message(msg.role, msg.content)
      if msg.remoteCalls != "" then
        item = json.object(["role","content","tool_calls"], [json.string("assistant"),json.string(msg.content),json.parse(msg.remoteCalls)])
      else if msg.remoteCallId != "" then
        item = json.object(["role","content","tool_call_id"], [json.string("tool"),json.string(msg.content),json.string(msg.remoteCallId)])
      end if
      entries = entries + [item]
    end for
    limit = "max_tokens"
    if s.startsWith(this.url, "https://api.openai.com/") then limit = "max_completion_tokens" end if
    payload = json.object(["model","messages","tools","stream",limit], [json.string(settings.remoteModel),json.array(entries),json.array(schemas),json.bool(false),json.number(settings.maxTokens)])
    status = bytes(4,0)
    response = ide_post(this.url, this.key, json.stringify(payload), false, status)
    code = raw.readU32LE(status,0)
    if code == 0 then return error(7905, "MiniLLM connection failed: " + response) end if
    if code < 200 or code >= 300 then return error(7906, "MiniLLM HTTP " + code) end if
    choices = json.get(json.parse(response), "choices")
    if choices is void or choices.kind != "array" or len(choices.arrayItems) == 0 then return error(7907, "Missing response choices.") end if
    choice = choices.arrayItems[0]
    message = json.get(choice, "message")
    this.finishReason = _string(choice, "finish_reason")
    this.answer = _string(message, "content")
    this.pending = this.answer != ""
    this.calls = []
    this.history = ""
    calls = json.get(message, "tool_calls")
    if calls is not void and calls.kind == "array" then
      if len(calls.arrayItems) > settings.maxToolCalls then return error(7908, "Tool limit exceeded.") end if
      this.history = json.stringify(calls)
      for each call in calls.arrayItems
        id = _string(call,"id")
        fn = json.get(call,"function")
        args = _string(fn,"arguments")
        if id == "" or len(args) > settings.maxToolArgumentChars then return error(7909, "Invalid remote tool call.") end if
        this.calls = this.calls + [RemoteCall(id,_string(fn,"name"),args)]
      end for
    end if
    if not this.pending and len(this.calls) == 0 then return error(7910, "Empty model reply.") end if
    return true
  end function

  function nextPiece()
    if not this.pending then return end if
    this.pending = false
    return this.answer
  end function

  function completedCalls() return this.calls end function
  function callHistory() return this.history end function
  function stats() return this end function
  function resultText() return this.answer end function
  function cancel() return true end function
  function close() return true end function
end struct

/// @internal
function open(settings, key)
  settings.validate()
  url = settings.remoteEndpoint
  if settings.keyEnvironment != "" then
    key = proc.environment(settings.keyEnvironment)
    if typeof(key) != "string" or key == "" then return error(7911, "Missing key in " + settings.keyEnvironment) end if
  end if
  if not s.startsWith(url,"https://") and not s.startsWith(url,"http://") then return error(7912,"Expected HTTP(S) URL.") end if
  host = s.split(s.split(url,"//")[1],"/")[0]
  if host == "" or s.contains(url," ") or s.contains(url,"\r") or s.contains(url,"\n") then return error(7913,"Invalid base URL.") end if
  if s.contains(host,"@") or s.contains(url,"\\") or s.contains(url,"?") or s.contains(url,"#") then return error(7913,"Invalid base URL.") end if
  if key != "" and not s.startsWith(url,"https://") and s.split(host,":")[0] != "localhost" and s.split(host,":")[0] != "127.0.0.1" then return error(7914,"API keys require HTTPS outside localhost.") end if
  while s.endsWith(url,"/")
    url = s.substr(url,0,len(url)-1)
  end while
  if s.endsWith(url,"//" + host) then url = url + "/v1" end if
  if not s.endsWith(url,"/chat/completions") then url = url + "/chat/completions" end if
  session = Session(url,key,"",false,[],"","")
  return chat.Chat(Model(),session,settings,"remote",list.List.new(),list.List.new(),[],0,false,0,void,void,"",false)
end function
