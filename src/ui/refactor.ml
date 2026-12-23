// Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
//! Preview scoped code transformations before staging them in editor tabs.
package ui.refactor

import std.fs as fs
import std.process as proc
import std.string as s
import "editor/tools.ml" as edit_tools
import "project/project.ml" as projects
import "ui/desktop.ml" as desktop
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

/// @internal
const PREVIEW = 2201
/// @internal
const APPLY = 2202
/// @internal
const CANCEL = 2203

/// Resolve helpers relative to MiniIDE rather than the project being edited.
function _tools()
  base = projects.dirname(proc.executablePath())
  for i = 0 to 4
    script = projects.path_join(base, "tools/refactor.py")
    if fs.isFile(script) then
      compiler = proc.environment("MINILANG_ROOT")
      if typeof(compiler) != "string" or compiler == "" then compiler = projects.path_join(base, "../MiniLangCompilerPy") end if
      if fs.isFile(projects.path_join(compiler, "mlc/frontend.py")) then
        return [projects.abspath(script), projects.abspath(compiler)]
      end if
    end if
    base = projects.dirname(base)
  end for
  return []
end function

/// Query the compiler frontend with open buffers layered over the project.
/// @param st Synchronized IDE state.
/// @param mode Requested operation.
/// @param name Target identifier, empty for sorting imports.
/// @param sel Selection as native offsets in the active document.
function propose(st, mode, name, sel)
  paths = _tools()
  if len(paths) == 0 then return [false, "Install tools/refactor.py and set MINILANG_ROOT to MiniLangCompilerPy."] end if
  docs = []
  if mode == "rename" then
    for each file in st.project.files
      if file.is_dir or (not projects.is_source(file.path) and not projects.has_ext(file.path, ".mson")) then continue end if
      docs = docs + [file.path]
    end for
  end if
  buffers = []
  for i = 0 to len(st.open_files) - 1
    if projects.is_source(st.open_files[i]) or projects.has_ext(st.open_files[i], ".mson") then buffers = buffers + [[st.open_files[i], st.open_texts[i]]] end if
  end for
  request = [paths[1], st.project.root, st.current_file, mode, name, sel, docs, buffers, st.project.import_paths]
  return edit_tools._invoke(st.project, paths[0], request, 15000)
end function

/// Request a name, show a read-only diff and return only explicitly approved patches.
/// @param st IDE state with an active editable source file.
/// @param mode One of rename, variable, function or imports.
function show(st, mode)
  sel = win.edit_getsel(st.editor)
  if (mode == "variable" or mode == "function") and sel[0] == sel[1] then
    return [false, "Select an expression or complete statements to extract first."]
  end if
  title = "Rename Symbol"
  caption = "New name"
  initial = ""
  if mode == "variable" then title = "Extract Variable"; initial = "value" end if
  if mode == "function" then title = "Extract Function or Method"; initial = "calculate" end if
  if mode == "imports" then title = "Organize Imports"; caption = "Sort import groups and remove exact duplicates" end if
  dlg = desktop.dialog(title, 800, 538)
  if dlg is void then return [false, "Could not open refactoring preview."] end if
  font = st.font_ui
  width = 110
  if mode == "imports" then width = 570 end if
  desktop.widget(dlg, "label", 0, caption, font, 18, 19, width, 26)
  field = void
  if mode != "imports" then field = desktop.widget(dlg, "input", 2200, initial, font, 139, 14, 460, 32) end if
  button = desktop.widget(dlg, "button", PREVIEW, "Preview", font, 618, 14, 164, 32)
  status = desktop.widget(dlg, "label", 0, "Review the proposed edits before applying them.", font, 18, 59, 764, 23)
  diff = desktop.widget(dlg, "output", 2204, "", st.font_code, 18, 89, 764, 377)
  desktop.widget(dlg, "label", 0, "Changes stay in unsaved tabs until you save them.", font, 18, 490, 443, 25)
  desktop.widget(dlg, "button", APPLY, "Apply to tabs", font, 475, 483, 151, 36)
  desktop.widget(dlg, "button", CANCEL, "Cancel", font, 639, 483, 143, 36)
  desktop.show(dlg)
  pending = 0
  if mode == "imports" then
    win.focus_control(button)
    pending = PREVIEW
  else
    win.focus_control(field)
    win.edit_select_all(field)
  end if
  snapshot = ""
  proposal = [false, "Preview first."]
  result = [false, "Refactoring cancelled."]
  while win.is_alive(dlg)
    msg = bytes(48, 0)
    while pending == 0 and win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      if code == win.WM_QUIT or (code == win.WM_CLOSE and hwnd == dlg) then
        pending = CANCEL
      else if code == win.WM_KEYDOWN and win.msg_wparam_u32(msg) == win.VK_ESCAPE then
        pending = CANCEL
      else if code == win.WM_KEYDOWN and win.msg_wparam_u32(msg) == win.VK_RETURN then
        pending = PREVIEW
      else if code == win.WM_COMMAND and hwnd == dlg then
        id = win.msg_command_id(msg)
        if id == PREVIEW or id == APPLY or id == CANCEL then pending = id end if
      else
        win.dispatch_event(msg)
      end if
    end while
    if pending == CANCEL then break end if
    if pending == PREVIEW or pending == APPLY then
      name = ""
      if mode != "imports" then name = s.trim(win.get_control_text(field)) end if
      if pending == APPLY and proposal[0] and name == snapshot then
        result = [true, proposal[1], proposal[2]]
        break
      end if
      snapshot = name
      proposal = try(propose(st, mode, name, sel))
      if typeof(proposal) != "array" then proposal = [false, "Could not prepare preview."] end if
      if proposal[0] then
        win.set_window_text(status, proposal[1])
        win.set_window_text(diff, proposal[3])
        win.edit_setsel(diff, 0, 0)
        win.edit_scroll_caret(diff)
      else
        win.set_window_text(status, "No changes applied.")
        win.set_window_text(diff, proposal[1])
      end if
      pending = 0
    end if
    win.sleep_ms(15)
  end while
  desktop.finishDialog(dlg)
  win.focus_control(st.editor)
  return result
end function
