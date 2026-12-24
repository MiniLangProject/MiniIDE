// SPDX-License-Identifier: Apache-2.0
//! Asynchronous client for the per-project MiniLLM helper.
package ai.provider

import std.fs as fs
import std.process as proc
import std.time as clock
import "ai/channel.ml" as channel
import "build/build_service.ml" as jobs
import "project/project.ml" as projects

/// @internal
struct ToolCall
  name, arguments
end struct

/// @internal
struct Client
  job, prefix, root, busy, waiting, streaming, last
end struct

/// @internal
function create()
  return Client(void, "", "", false, false, false, 0)
end function

/// @internal
function stop(client)
  if typeof(client.job) == "struct" then jobs.stop_job(client.job) end if
  if client.prefix != "" then
    for each suffix in [".request",".event",".result",".log",".request.tmp",".event.tmp",".result.tmp"]
      path = client.prefix + suffix
      if fs.exists(path) then ignored = try(fs.delete(path)) end if
    end for
  end if
  client.job = void
  client.prefix = ""
  client.root = ""
  client.busy = false
  client.waiting = false
  client.streaming = false
end function

/// @internal
function start(client, ws, config, prompt, context)
  if ws.dir == "" then return error(7920, "Session directory unavailable.") end if
  if client.busy then return error(7921, "Assistant already busy.") end if
  if client.root != ws.root then stop(client) end if
  if client.job is void then
    base = projects.dirname(proc.executablePath())
    tool = fs.joinPath(base,"miniide_agent")
    if config.provider == "minillm-vulkan" then tool = tool + "_vulkan" end if
#if TARGET_OS == "windows"
    tool = tool + ".exe"
#endif
    if config.provider == "minillm-vulkan" and not fs.isFile(tool) then return error(7924, "Vulkan helper missing. Build the Vulkan agent or choose MiniLLM local (CPU).") end if
    if not fs.isFile(tool) then return error(7922, "MiniLLM helper missing. Rebuild MiniIDE with MiniLLM.") end if
    client.prefix = fs.joinPath(ws.dir,"agent-" + proc.id() + "-" + clock.ticks())
    client.job = jobs.start_tool(base, tool, jobs._q(client.prefix), client.prefix + ".log")
    if not jobs.job_started(client.job) then return error(7923, "Could not launch MiniLLM.") end if
    client.root = ws.root
  end if
  channel.put(client.prefix + ".request", [prompt, context, ws.root, config.provider, config.model, config.base_url, config.api_key_mode, config.api_key_env, config.tool_mode == "write"])
  client.busy = true
  client.streaming = false
  return true
end function

/// @internal
function poll(client)
  if client.job is void then return end if
  now = clock.ticks()
  if now - client.last < 40 then return end if
  client.last = now
  if client.busy and not client.waiting then
    event = channel.take(client.prefix + ".event")
    if event is not void then return event end if
  end if
  if not jobs.job_is_running(client.job) then
    busy = client.busy
    stop(client)
    if busy then return ["error", "MiniLLM exited unexpectedly. Check the model and available memory."] end if
    return ["idle", "Session ended. Next message starts a new conversation."]
  end if
end function

/// @internal
function reply(client, text)
  channel.put(client.prefix + ".result", [text])
  client.waiting = false
end function
