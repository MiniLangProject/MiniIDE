// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

import std.fs as fs
import std.string as s
import "build/build_service.ml" as build_service
import "project/project.ml" as project_model

function main(args)
  if build_service._release_compiler_version("release_1_3_16_ml", "ml") <= build_service._release_compiler_version("release_1_3_9_ml", "ml") then return 1 end if
  if build_service._release_compiler_version("release_1_3_16_py", "python") != 1003016 then return 2 end if
  if build_service._release_compiler_version("release_bad_ml", "ml") >= 0 then return 3 end if
  project = project_model.load_project(".")
  ml = build_service.workspace_compiler(project, "ml")
  py = build_service.workspace_compiler(project, "python")
  if fs.exists(ml) == false or fs.exists(py) == false then return 4 end if
  siblings = fs.listDir("..")
  newestMl = ""
  newestMlVersion = -1
  newestPython = ""
  newestVersion = -1
  if typeof(siblings) == "array" and len(siblings) > 0 then
    for i = 0 to len(siblings) - 1
      mlVersion = build_service._release_compiler_version(siblings[i], "ml")
      if mlVersion > newestMlVersion and fs.exists("..\\" + siblings[i] + "\\build\\mlc_win64.exe") then
        newestMl = siblings[i]
        newestMlVersion = mlVersion
      end if
      version = build_service._release_compiler_version(siblings[i], "python")
      if version > newestVersion and fs.exists("..\\" + siblings[i] + "\\mlc_win64.py") then
        newestPython = siblings[i]
        newestVersion = version
      end if
    end for
  end if
  if newestMl != "" and s.indexOf(ml, newestMl, 0) < 0 then return 5 end if
  if newestPython != "" and s.indexOf(py, newestPython, 0) < 0 then return 6 end if
  print "Compiler discovery tests OK"
  return 0
end function
