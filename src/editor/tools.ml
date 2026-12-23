// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Bounded editor tool calls. The subprocess returns proposals, never disk edits.
package editor.tools

import std.json as json
import "editor/search.ml" as finder
import "editor/session.ml" as session
import std.process as process
import std.fs as fs
import std.string as s
import "editor/typing.ml" as typing
import "project/project.ml" as project_model
import "build/build_service.ml" as build_service
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

/// Run a bounded editor query and discard the transient request and response files.
/// @param project Open project or initial project-scope flag.
/// @param script Path to the MiniIDE editor helper.
/// @param request Serializable operation and arguments.
/// @param timeout Deadline in milliseconds.
function _invoke(project, script, request, timeout)
  if script == "" then return [false, "MiniIDE helper script was not found."] end if
  work = project_model.path_join(project.root, "build")
  if build_service._ensure_dir(work) == false then return [false, "Cannot create editor workspace."] end if
  stem = project_model.path_join(work, "editor-" + win.ticks_ms())
  input = stem + ".json"
  output = stem + ".out"
  if fs.exists(input) or fs.exists(output) then return [false, "Editor workspace busy."] end if
  if fs.writeAllText(input, json.stringify(request)) != true then return [false, "Cannot write editor request."] end if
  job = build_service.start_tool(project.root, script, build_service._q(input), output)
  started = win.ticks_ms()
  timed_out = false
  while build_service.job_is_running(job)
    if win.ticks_ms() - started > timeout then
      job = build_service.stop_job(job)
      timed_out = true
      break
    end if
    win.sleep_ms(10)
  end while
  result = build_service.job_log(job)
  job = build_service.close_job(job)
  fs.delete(input)
  if fs.exists(output) then fs.delete(output) end if
  if timed_out then return [false, "Tool timed out. Narrow the search or check your compiler."] end if
  reply = json.tryParse(result)
  if typeof(reply) != "array" or len(reply) < 2 then return [false, "Editor tool failed. Check the native MiniIDE tools."] end if
  return reply
end function

/// Format a private copy of the unsaved buffer with the native compiler formatter.
/// @param st Current IDE state.
function format_buffer(st)
  exe = "mlfmt.exe"
#if TARGET_OS == "linux"
  exe = "mlfmt"
#endif
  path = project_model.path_join(project_model.dirname(process.executablePath()), exe)
  if not fs.isFile(path) then return [false,"Install the native mlfmt executable beside MiniIDE."] end if
  ws = session.create(st.project.root)
  if ws.dir == "" then return [false,"Private session directory unavailable."] end if
  stem = fs.joinPath(ws.dir,"fmt-" + process.id() + "-" + win.ticks_ms())
  ext = project_model.source_extension(st.current_file)
  input = stem + ext
  output = stem + "-out" + ext
  log = stem + ".log"
  original = st.open_texts[st.active_tab]
  if fs.exists(input) or fs.exists(output) or fs.exists(log) then return [false,"Formatter workspace busy."] end if
  stored = try(session._publish(input,original))
  if typeof(stored) == "error" then return [false,stored.message] end if
  job = build_service.start_tool(ws.dir,path,build_service._q(input) + " " + build_service._q(output),log)
  start = win.ticks_ms()
  while build_service.job_is_running(job) and win.ticks_ms()-start < 10000
    win.sleep_ms(10)
  end while
  result = [false,"Formatter timed out."]
  if build_service.job_is_running(job) then
    job = build_service.stop_job(job)
  else
    result = [false,"Formatting failed. " + build_service.job_log(job)]
    if build_service.job_exit_code(job) == 0 then
      formatted = try(fs.readAllText(output))
      if typeof(formatted) == "string" and (formatted != "" or original == "") then result = [true,session.normalized(formatted)] end if
    end if
    job = build_service.close_job(job)
  end if
  for each file in [input,output,log]
    if fs.exists(file) then fs.delete(file) end if
  end for
  return result
end function

/// Collect unsaved sources and compute replacement previews in memory.
/// @param st Current IDE state.
/// @param opts Search parameters returned by the dialog.
function search(st, opts)
  docs = []
  if opts[4] then
    for each file in st.project.files
      if file.is_dir or typing.source(file.path) == false then continue end if
      text = false
      for i = 0 to len(st.open_files) - 1
        if st.open_files[i] == file.path then text = st.open_texts[i]; break end if
      end for
      docs = docs + [[file.path, text]]
    end for
  else
    docs = [[st.current_file, st.open_texts[st.active_tab]]]
  end if
  caret = win.edit_getsel(st.editor)
  result = try(finder.preview(opts,caret[0],docs))
  if typeof(result) == "error" then return [false,result.message] end if
  return result
end function
