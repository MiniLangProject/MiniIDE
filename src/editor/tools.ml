// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Bounded editor tool calls. The subprocess returns proposals, never disk edits.
package editor.tools

import std.json as json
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
  if script == "" then return [false, "MiniIDE tools/editor_search.py was not found."] end if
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
  if typeof(reply) != "array" or len(reply) < 2 then return [false, "Editor tool failed. Check Python 3 and the MiniIDE installation."] end if
  return reply
end function

/// Request mlfmt output for the unsaved active buffer.
/// @param st Current IDE state.
/// @param script Path to the MiniIDE editor helper.
function format_buffer(st, script)
  exe = "mlfmt.exe"
#if TARGET_OS == "linux"
  exe = "mlfmt"
#endif
  formatter_path = project_model.path_join(project_model.dirname(process.executablePath()), exe)
  compiler = build_service.workspace_compiler(st.project, "python")
  return _invoke(st.project, script, ["format", st.current_file, st.open_texts[st.active_tab], compiler, formatter_path], 18000)
end function

/// Collect unsaved sources and send the scoped query for preview.
/// @param st Current IDE state.
/// @param script Path to the MiniIDE editor helper.
/// @param opts Search parameters returned by the dialog.
function search(st, script, opts)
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
  return _invoke(st.project, script, ["search", opts[0], opts[2], opts[3], opts[5], opts[1], caret[0], docs], 5000)
end function
