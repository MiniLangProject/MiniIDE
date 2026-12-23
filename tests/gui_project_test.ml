// SPDX-License-Identifier: Apache-2.0
import "build/gui_project.ml" as gui_build
import "build/build_service.ml" as jobs
import "project/project.ml" as model
import "project/templates.ml" as templates
import std.fs as fs
import "lang/index.ml" as idx
import std.time as clock

function main(args)
  if len(args) < 1 then return 99 end if
  root = templates.create_standard_project(args[0], "FormDemo", "minigui", true)
  p = model.load_project(root)
  if not gui_build.enabled(p) or p.kind != "minigui" then return 1 end if
  if gui_build.code_file(p) != model.path_join(root, "form.ml2") then return 2 end if
  if not fs.isFile(model.project_test_entry_path(p)) then return 3 end if
  if len(args) > 2 then
    index = idx.build_project_index(p)
    if len(index.imports) < 1 or len(index.unresolved_imports) > 0 then return 9 end if
    compiler = args[2]
    if not fs.isFile(jobs.default_compiler(p)) then return 10 end if
    gen = try(gui_build.prepare(p))
    if typeof(gen) == "error" then print gen.message; return 4 end if
    log = model.path_join(root, "build/last_generate.log")
    job = jobs.start_tool(root, gui_build.generator(), gen, log)
    while jobs.job_is_running(job)
      clock.sleep(15)
    end while
    rc = jobs.job_exit_code(job)
    print jobs.job_log(job)
    jobs.close_job(job)
    if rc != 0 or not fs.isFile(gui_build.generated(p)) then return 5 end if
    q = gui_build.compile_project(p, compiler)
    if p.entry == q.entry then return 6 end if
    result = jobs.compile_with_compiler(q, compiler)
    print result.log_text
    if result.exit_code != 0 or not fs.isFile(model.project_output_path(p)) then return 7 end if
    if jobs.needs_recompile(p) then return 8 end if
  end if
  print "MiniGui project template OK"
  return 0
end function
