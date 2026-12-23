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

//! Provides project templates facilities for this project.

package project.templates

import std.fs as fs
import "designer/form.ml" as forms
import std.string as s

#if TARGET_OS == "linux"
/// @internal
extern function ide_mkdir(path as cstr) from "$ORIGIN/libminiide.so" returns bool
#else
/// Creates the directory tree for a generated project template.
/// @param path Path of the file or directory used by the operation.
/// @param securityAttributes securityAttributes value consumed by this operation.
/// @returns Native bool result produced by the call.
extern function CreateDirectoryW(path as wstr, securityAttributes as ptr) from "kernel32.dll" symbol "CreateDirectoryW" returns bool
#endif

/// Joins path fragments used while materializing a project template.
/// @param a a value consumed by this operation.
/// @param b b value consumed by this operation.
function path_join(a, b)
#if TARGET_OS == "linux"
  if typeof(b) != "string" or b == "" then return a end if
  b = s.replaceAll(b, "\\", "/")
  if typeof(a) != "string" or a == "" or s.startsWith(b, "/") then return b end if
  return fs.joinPath(a, b)
#else
  if typeof(a) != "string" or a == "" then return b end if
  if typeof(b) != "string" or b == "" then return a end if
  last = a[len(a) - 1]
  if last == "\\" or last == "/" then return a + b end if
  return a + "\\" + b
#endif
end function

/// Create a directory when it does not already exist.
/// @param path Path of the file or directory used by the operation.
function _mkdir(path)
  if typeof(path) != "string" or path == "" then return false end if
  if fs.exists(path) then return true end if
#if TARGET_OS == "linux"
  ide_mkdir(path)
#else
  CreateDirectoryW(path, void)
#endif
  return fs.exists(path)
end function

/// Convert a project name into a safe folder and module name.
/// @param name Name of the affected item.
function _safe_name(name)
  if typeof(name) != "string" or name == "" then return "MiniLangProject" end if
  result = s.replaceAll(name, " ", "")
  result = s.replaceAll(result, ".", "")
  result = s.replaceAll(result, "\\", "")
  result = s.replaceAll(result, "/", "")
  if result == "" then result = "MiniLangProject" end if
  return result
end function

/// Build the starter MiniLang source for a new project.
/// @param name Name of the affected item.
/// @param kind kind value consumed by this operation.
function _main_source(name, kind)
  if kind == "library" then
    return "package " + name + "\n\nfunction hello()\n  return \"Hello from " + name + "\"\nend function\n"
  end if
  return "function main(args)\n  print \"Hello from " + name + "\"\n  return 0\nend function\n"
end function

/// Build the starter MiniLang test source for a new project.
/// @param name Name of the affected item.
function _test_source(name)
  return "import \"../src/main.ml\" as app\n\nfunction main(args)\n  print \"Running tests for " + name + "\"\n  return 0\nend function\n"
end function

/// Build the project metadata file for a new project.
/// @param name Name of the affected item.
/// @param kind kind value consumed by this operation.
function _project_file(name, kind)
  return "name=" + name + "\n" +
    "type=" + kind + "\n" +
    "entry=src\\main.ml\n" +
    "output=build\\" + name + ".exe\n" +
    "testEntry=tests\\main_test.ml\n" +
    "runArgs=\n" +
    "workingDir=.\n" +
    "importPath=src\n" +
    "importPath=lib\n" +
    "importPath=..\\..\\MiniLangCompilerML\n"
end function

/// Build the default MiniIDE configuration file for a new project.
function _config_file()
  return "compiler=\nkeepGoing=true\nmaxErrors=20\nsubsystem=console\nextraArgs=\n"
end function

/// Build the starter README for a new project.
/// @param name Name of the affected item.
function _readme(name)
  return "# " + name + "\n\nMiniLang project created by MiniIDE.\n\n## Build\nUse `File > Build`.\n\n## Run\nUse `File > Run`.\n\n## Tests\nUse `File > Run Tests`.\n"
end function

/// Create standard project.
/// @param parent parent value consumed by this operation.
/// @param name Name of the affected item.
/// @param kind kind value consumed by this operation.
/// @param modern Use the .ml2 dialect when true.
function create_standard_project(parent, name, kind, modern = false)
  if typeof(parent) != "string" or parent == "" then parent = "." end if
  name = _safe_name(name)
  if typeof(kind) != "string" or kind == "" then kind = "console" end if
  root = path_join(parent, name)
  if fs.exists(root) then return error(1, "Project folder already exists: " + root) end if

  _mkdir(root)
  _mkdir(path_join(root, "src"))
  _mkdir(path_join(root, "src\\app"))
  _mkdir(path_join(root, "src\\lib"))
  _mkdir(path_join(root, "lib"))
  _mkdir(path_join(root, "tests"))
  _mkdir(path_join(root, "assets"))
  _mkdir(path_join(root, "assets\\data"))
  _mkdir(path_join(root, "assets\\icons"))
  _mkdir(path_join(root, "build"))

  manifest = _project_file(name, kind)
  if kind == "minigui" then
    f = forms.blank(root)
    forms.set_title(f, name)
    index = forms.add(f, "Button", 24, 24)
    if index < 0 then return error(7645, "Cannot create the initial button.") end if
    msg = forms.save(f, "form")
    if msg != "" then return error(7646, msg) end if
    manifest = s.replaceAll(manifest, "src\\main.ml\n", "form.mson\n")
    manifest = s.replaceAll(manifest, "main_test.ml\n", "main_test.ml2\n")
    manifest = s.replaceAll(manifest, "importPath=src\nimportPath=lib\nimportPath=..\\..\\MiniLangCompilerML\n", "importPath=.\n")
    fs.writeAllText(path_join(root, name + ".mlproj"), manifest)
    fs.writeAllText(path_join(root, ".miniide.cfg"), s.replaceAll(_config_file(), "subsystem=console", "subsystem=windows"))
    fs.writeAllText(path_join(root, "tests\\main_test.ml2"), "int main(dynamic args) {\n    print(\"GUI project tests\");\n    return 0;\n}\n")
    fs.writeAllText(path_join(root, "README.md"), "# " + name + "\n\nOpen form.mson in MiniGui Designer. Edit event handlers in form.ml2.\nUse F5 to build and F6 to run.\n")
    return root
  end if
  if modern then
    manifest = s.replaceAll(manifest, "main.ml\n", "main.ml2\n")
    manifest = s.replaceAll(manifest, "main_test.ml\n", "main_test.ml2\n")
  end if
  fs.writeAllText(path_join(root, name + ".mlproj"), manifest)
  fs.writeAllText(path_join(root, ".miniide.cfg"), _config_file())
  if modern then
    source = "int main(dynamic args) {\n    print(\"Hello from " + name + "\");\n    return 0;\n}\n"
    if kind == "library" then source = "package " + name + ";\n\nstring hello() {\n    return \"Hello from " + name + "\";\n}\n" end if
    fs.writeAllText(path_join(root, "src\\main.ml2"), source)
    fs.writeAllText(path_join(root, "tests\\main_test.ml2"), "int main(dynamic args) {\n    print(\"Running tests for " + name + "\");\n    return 0;\n}\n")
  else
    fs.writeAllText(path_join(root, "src\\main.ml"), _main_source(name, kind))
    fs.writeAllText(path_join(root, "tests\\main_test.ml"), _test_source(name))
  end if
  fs.writeAllText(path_join(root, "README.md"), _readme(name))
  return root
end function
