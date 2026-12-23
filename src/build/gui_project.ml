// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Turn a MiniGui form entry into a native MiniLang build without editing the project.
package build.gui_project

import std.fs as fs
import std.json as json
import std.process as proc
import std.string as s
import "project/project.ml" as projects
import "project/sdk.ml" as sdk
import "build/build_service.ml" as jobs

/// Return true for a project with an MSON entry point.
/// @param p Loaded project configuration.
function enabled(p)
  return typeof(p) == "struct" and projects.has_ext(p.entry, ".mson")
end function

/// Open the editable code-behind on startup. A modal designer is opened explicitly.
/// @param p Loaded project configuration.
function code_file(p)
  entry = projects.project_entry_path(p)
  data = try(json.parse(fs.readAllText(entry)))
  if typeof(data) == "error" then return "" end if
  name = try(data.get("codeBehind"))
  if typeof(name) != "string" or not projects.is_source(name) then return "" end if
  path = projects.abspath(projects.path_join(projects.dirname(entry), name))
  if fs.isFile(path) then return path end if
  return ""
end function

/// Use the CLI built alongside the IDE for the current host.
function generator()
#if TARGET_OS == "linux"
  return projects.path_join(projects.dirname(proc.executablePath()), "minigui")
#else
  return projects.path_join(projects.dirname(proc.executablePath()), "minigui.exe")
#endif
end function

/// Keep Windows and Linux builds of a shared project independent.
/// @param p Loaded project configuration.
function generated(p)
  return projects.path_join(projects.dirname(projects.project_output_path(p)), "generated/application.gui.ml")
end function

/// Prepare the runtime and return a command for the asynchronous generation stage.
/// @param p Loaded project configuration.
/// @param debug_dir Directory for generated debugging files.
function prepare(p, debug_dir = "")
  kit = sdk.minigui()
  if kit == "" or not fs.isFile(projects.path_join(kit, "MiniGuiLib/minigui.ml")) then return error(7640, "MiniGui SDK unavailable. Set MINIGUI_ROOT to the SDK folder.") end if
  if not fs.isFile(generator()) then return error(7641, "Missing MiniGui generator. Rebuild MiniIDE with its build script.") end if
#if TARGET_OS == "linux"
  lib = "libminigui_gtk.so"
  subdir = "build/native/linux-x64"
#else
  lib = "minigui_extra.dll"
  subdir = "build/native/windows-x64"
#endif
  source = projects.path_join(projects.path_join(kit, subdir), lib)
  if not fs.isFile(source) then source = projects.path_join(projects.dirname(proc.executablePath()), lib) end if
  if not fs.isFile(source) then return error(7642, "Build the MiniGui native runtime first: " + lib) end if
  out_dir = projects.dirname(projects.project_output_path(p))
  if not jobs._ensure_dir(out_dir) or not jobs._ensure_dir(projects.dirname(generated(p))) then return error(7643, "Cannot create the MiniGui output directory.") end if
  if debug_dir != "" then
    out_dir = debug_dir
    if not jobs._ensure_dir(out_dir) then return error(7647, "Cannot create the MiniGui debug directory.") end if
  end if
  dest = projects.path_join(out_dir, lib)
  if projects.abspath(source) != projects.abspath(dest) then
    copied = try(fs.copyFile(source, dest, true))
    if typeof(copied) == "error" or copied != true then return error(7644, "Cannot deploy the MiniGui runtime. Close any running copy of the application. " + dest) end if
  end if
  args = "generate " + jobs._q(projects.project_entry_path(p)) + " --output " + jobs._q(generated(p))
  for each inc in p.import_paths
    args = args + " --include-dir " + jobs._q(projects.resolve_project_path(p, inc))
  end for
  return args
end function

/// Build the generated entry point using the same profile, output and import roots.
/// @param p Loaded project configuration.
/// @param compiler Selected compiler path.
function compile_project(p, compiler)
  q = projects.with_compile_settings(p, generated(p), p.output)
  q.import_paths = sdk.source_paths(p)
  base = projects.dirname(projects.resolve_project_path(p, compiler))
  for i = 0 to 3
    if fs.isDir(projects.path_join(base, "std")) then
      q.import_paths = q.import_paths + [base]
      break
    end if
    base = projects.dirname(base)
  end for
  return q
end function
