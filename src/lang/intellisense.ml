// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Debounced, single-flight requests to the MiniLang Python frontend.
package lang.intellisense

import std.fs as fs
import std.process as process
import std.string as s
import "project/sdk.ml" as sdk
import "project/project.ml" as projects
import "build/build_service.ml" as jobs
import "lang/service.ml" as language

/// @internal
const QUICK_FIX = 1720
/// @internal
const PROBLEMS = 1721
/// @internal
const PERIOD = 190

/// @internal
struct Analysis
  errors, fixes, call_hint, doc, prefix, items
end struct

/// @internal
struct Request
  file, text, line, col, hover, changed, editing, done, result
end struct

/// @internal
struct Worker
  job, snapshot, log, started, request
end struct

_request = void
_worker = void
_tools = void

/// @internal
function supports(path)
  if typeof(path) != "string" then return false end if
  name = s.toLowerAscii(path)
  return s.endsWith(name, ".ml") or s.endsWith(name, ".ml2")
end function

/// @internal
function decode(output)
  result = Analysis([], [], "", "", "", [])
  rows = s.split(s.replaceAll(output, "\r\n", "\n"), "\n")
  for each row in rows
    fields = s.split(row, "\t")
    if len(fields) < 2 then continue end if
    kind = fields[0]
    if kind == "CALL" then result.call_hint = fields[1] end if
    if kind == "HOVER" then result.doc = fields[1] end if
    if len(fields) < 4 then continue end if
    if kind == "ITEM" then
      result.prefix = fields[1]
      item = language.CompletionItem(fields[2], fields[2], fields[3], "", 0)
      result.items = result.items + [item]
    else if kind == "ERROR" or kind == "INSERT" or kind == "IMPORT" then
      line = toNumber(fields[1])
      col = toNumber(fields[2])
      if typeof(line) != "int" or typeof(col) != "int" then continue end if
      if line < 1 or col < 1 then continue end if
      if kind == "ERROR" then
        result.errors = result.errors + [[line, col, fields[3]]]
      else
        result.fixes = result.fixes + [[line, col, fields[3], kind]]
      end if
    end if
  end for
  return result
end function

// Resolve background tools relative to the installed IDE. Never select a
// script from a newly opened project's tools/ directory automatically.
/// @internal
function _locate()
  base = projects.dirname(process.executablePath())
  for i = 0 to 3
    tool = projects.path_join(base, "tools/intellisense.py")
    if fs.isFile(tool) then
      compiler = process.environment("MINILANG_ROOT")
      if typeof(compiler) != "string" or compiler == "" then compiler = projects.path_join(base, "../MiniLangCompilerPy") end if
      if fs.isFile(projects.path_join(compiler, "mlc/frontend.py")) then
        return [projects.abspath(tool), projects.abspath(compiler), projects.abspath(base)]
      end if
    end if
    base = projects.dirname(base)
  end for
  return []
end function

/// @internal
function _discard(worker)
  if fs.exists(worker.snapshot) then fs.delete(worker.snapshot) end if
  if fs.exists(worker.log) then fs.delete(worker.log) end if
end function

/// @internal
function dispose()
  global _worker
  if typeof(_worker) == "struct" then
    jobs.stop_job(_worker.job)
    _discard(_worker)
    _worker = void
  end if
end function

/// @internal
function _start(project, req, now)
  global _tools
  global _worker
  if _tools is void then _tools = _locate() end if
  if len(_tools) == 0 then return end if
  root = projects.abspath(project.root)
  build = projects.path_join(root, "build")
  if not jobs._ensure_dir(build) then return end if
  base = projects.path_join(build, "miniide-live-" + process.id())
  snapshot = base + ".tmp"
  log = base + ".log"
  written = try(fs.writeAllText(snapshot, req.text))
  if typeof(written) == "error" then return end if
  args = jobs._q(root) + " " + jobs._q(_tools[1]) + " " + jobs._q(req.file) + " " + jobs._q(snapshot)
  args = args + " " + req.line + " " + req.col
  if req.hover != "" then args = args + " --hover " + jobs._q(req.hover) end if
  for each path in sdk.source_paths(project)
    args = args + " --include " + jobs._q(projects.resolve_project_path(project, path))
  end for
  job = jobs.start_tool(_tools[2], _tools[0], args, log)
  worker = Worker(job, snapshot, log, now, req)
  if jobs.job_started(job) then
    _worker = worker
  else
    _discard(worker)
  end if
end function

/// @internal
function _poll(now)
  global _request
  global _worker
  if typeof(_worker) != "struct" then return false end if
  worker = _worker
  if jobs.job_is_running(worker.job) then
    if now - worker.started > 8000 then dispose() end if
    return false
  end if
  accept = worker.request == _request and jobs.job_exit_code(worker.job) == 0
  output = ""
  if accept then output = jobs.job_log(worker.job) end if
  jobs.close_job(worker.job)
  _discard(worker)
  _worker = void
  if accept then _request.result = decode(output) end if
  return accept
end function

/// @internal
function result(file, text)
  global _request
  if typeof(_request) != "struct" then return void end if
  if _request.file != file or _request.text != text then return void end if
  return _request.result
end function

/// @internal
function tick(st, now, line, col, hover)
  global _request
  global _worker
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) or not supports(st.current_file) then
    _request = void
    _poll(now)
    return [void, false]
  end if
  text = st.open_texts[st.active_tab]
  if typeof(_request) != "struct" or _request.file != st.current_file or _request.text != text or _request.line != line or _request.col != col or _request.hover != hover then
    editing = false
    previous = void
    if typeof(_request) == "struct" and _request.file == st.current_file then
      editing = _request.text != text
      if not editing then
        previous = _request.result
        if _request.line == line and _request.col == col then editing = _request.editing end if
      end if
    end if
    _request = Request(st.current_file, text, line, col, hover, now, editing, false, previous)
  end if
  updated = _poll(now)
  if _worker is void and not _request.done and now - _request.changed >= 210 then
    _request.done = true
    _start(st.project, _request, now)
  end if
  return [_request, updated]
end function

/// @internal
function fix_at(analysis, line)
  if typeof(analysis) != "struct" then return void end if
  for each fix in analysis.fixes
    if fix[0] == line then return fix end if
  end for
  return void
end function

/// @internal
function apply_fix(text, fix)
  rows = s.split(text, "\n")
  ln = fix[0] - 1
  if fix[3] == "IMPORT" then ln = fix[1] - 1 end if
  if ln < 0 or ln >= len(rows) then return text end if
  row = rows[ln]
  if fix[3] == "IMPORT" then
    rows[ln] = fix[2] + "\n" + row
  else
    p = fix[1] - 1
    if p < 0 or p > len(row) then return text end if
    rows[ln] = s.substr(row, 0, p) + fix[2] + s.substr(row, p, len(row) - p)
  end if
  return s.join(rows, "\n")
end function
