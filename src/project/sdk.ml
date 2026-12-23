// SPDX-License-Identifier: Apache-2.0
//! Resolve implicit MiniGui dependencies without writing host paths to .mlproj.
package project.sdk

import std.fs as fs
import std.process as proc
import "project/project.ml" as projects

/// Locate an installed SDK, independently of the project being edited.
function minigui()
  root = proc.environment("MINIGUI_ROOT")
  if typeof(root) == "string" and root != "" then return projects.abspath(root) end if
  base = projects.dirname(proc.executablePath())
  for i = 0 to 4
    root = projects.path_join(base, "MiniGui")
    if fs.isFile(projects.path_join(root, "MiniGuiLib/minigui.ml")) then return root end if
    base = projects.dirname(base)
  end for
  return ""
end function

/// Give the project index, completion and compiler the same implicit SDK root.
/// @param p Loaded project configuration.
function source_paths(p)
  if not projects.has_ext(p.entry, ".mson") then return p.import_paths end if
  kit = minigui()
  if kit == "" then return p.import_paths end if
  return p.import_paths + [kit]
end function
