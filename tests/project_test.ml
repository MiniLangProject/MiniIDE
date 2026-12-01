// Copyright 2026 Nils Kopal
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

import std.fs as fs
import std.string as s
import "project/project.ml" as project_model
import "project/templates.ml" as templates
import "lang/symbols.ml" as symbols

extern function CreateDirectoryW(path as wstr, securityAttributes as ptr) from "kernel32.dll" symbol "CreateDirectoryW" returns bool

function _has_file(files, name)
  if typeof(files) != "array" then return false end if
  for i = 0 to len(files) - 1
    if files[i].name == name then return true end if
  end for
  return false
end function

function _has_symbol(items, name)
  if typeof(items) != "array" then return false end if
  for i = 0 to len(items) - 1
    if items[i].name == name then return true end if
  end for
  return false
end function

// Print a failed assertion and return false.
function _assert_true(name, condition)
  if condition then return true end if
  print "FAIL: " + name
  return false
end function

// Run focused project-loading regression checks.
function main(args)
  ok = true
  suffix = 0
  name = "ProjectLoadDirTest"
  while fs.exists(project_model.path_join("build", name))
    suffix = suffix + 1
    name = "ProjectLoadDirTest_" + suffix
  end while
  created = templates.create_standard_project("build", name, "console")
  if _assert_true("standard project template creates a project folder", typeof(created) == "string") == false then ok = false end if
  if ok == false then return 1 end if

  duplicate = try(templates.create_standard_project("build", name, "console"))
  if _assert_true("duplicate project creation returns an error value", typeof(duplicate) == "error") == false then ok = false end if

  loaded_from_dir = try(project_model.load_project_file(created))
  if _assert_true("project directory passed to load_project_file does not crash", typeof(loaded_from_dir) == "struct") == false then ok = false end if
  if typeof(loaded_from_dir) == "struct" then
    if _assert_true("project name is read from generated mlproj", loaded_from_dir.name == name) == false then ok = false end if
    if _assert_true("generated entry file exists", fs.exists(project_model.project_entry_path(loaded_from_dir))) == false then ok = false end if
  end if

  loaded_from_root = try(project_model.load_project(created))
  if _assert_true("project root loads through load_project", typeof(loaded_from_root) == "struct") == false then ok = false end if
  if typeof(loaded_from_root) == "struct" then
    if _assert_true("load_project keeps the same project name", loaded_from_root.name == name) == false then ok = false end if
  end if

  pixel_name = "PixelLoadTest"
  pixel_root = project_model.path_join("build", pixel_name)
  pixel_suffix = 0
  while fs.exists(pixel_root)
    pixel_suffix = pixel_suffix + 1
    pixel_root = project_model.path_join("build", pixel_name + pixel_suffix)
  end while
  CreateDirectoryW(pixel_root, void)
  pixel_src = project_model.path_join(pixel_root, "src")
  pixel_assets = project_model.path_join(pixel_root, "assets")
  CreateDirectoryW(pixel_src, void)
  CreateDirectoryW(pixel_assets, void)
  fs.writeAllText(project_model.path_join(pixel_src, "game.ml"), "function main(args) return 0 end function\n")
  fs.writeAllText(project_model.path_join(pixel_assets, "sprite.png"), "fixture")
  pixel_manifest = project_model.path_join(pixel_root, "minipixels.json")
  fs.writeAllText(pixel_manifest, "{\"name\": \"Pixel Test\", \"main\": \"src/game.ml\", \"assets\": [{\"id\": \"sprite\", \"type\": \"image\", \"path\": \"assets/sprite.png\"}]}")
  pixels = project_model.load_project(pixel_root)
  if _assert_true("MiniPixels directory loads without mlproj", pixels.kind == "minipixels") == false then ok = false end if
  if _assert_true("MiniPixels name comes from manifest", pixels.name == "Pixel Test") == false then ok = false end if
  if _assert_true("MiniPixels custom main is used", pixels.entry == "src/game.ml") == false then ok = false end if
  if _assert_true("MiniPixels assets appear in tree", _has_file(pixels.files, "sprite.png")) == false then ok = false end if
  pixels_from_manifest = project_model.load_project(pixel_manifest)
  if _assert_true("MiniPixels manifest path loads directly", pixels_from_manifest.kind == "minipixels") == false then ok = false end if
  if fs.exists("..\\MiniPixels\\src\\minipixels.ml") then
    sdk_index = symbols.build_index(pixels)
    if _assert_true("MiniPixels SDK functions are indexed", _has_symbol(sdk_index.symbols, "createConfig")) == false then ok = false end if
  end if

  if ok == false then return 1 end if
  print "Project loader tests OK"
  return 0
end function
