// SPDX-License-Identifier: Apache-2.0
//! Visual comparisons, local branch operations and reviewed conflict resolution.
package ui.git_workbench

import std.string as s
import "git/workbench.ml" as git
import "editor/session.ml" as session
import "ui/desktop.ml" as desktop
import "ui/choices.ml" as choices
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif

/// Run a native repository operation and present errors as actionable messages.
/// @param st Current IDE state.
/// @param args Git operation and positional arguments.
function query(st, args)
  reply = try(git.request(st.project.root,args))
  if typeof(reply) == "error" then return [false,reply.message] end if
  return reply
end function

/// @internal
function integrate(st,action)
  reply = query(st,["targets"])
  if not reply[0] then return reply end if
  rows = reply[1]
  if len(rows) == 0 then return [false,"Create another branch or fetch from origin first."] end if
  title = "Merge into current branch"
  if action == "rebase" then title = "Rebase current branch onto" end if
  selected = choices.pick(st,title,rows,"Review")
  for each row in rows
    if row[1] == selected then
      prompt = "Merge " + row[1] + " into " + row[3] + "?"
      if action == "rebase" then
        prompt = "Replay " + row[3] + " on " + row[1] + "?\nThis rewrites local commit history. Avoid rebasing published commits."
      end if
      if not choices.confirm(st.hwnd,title,prompt + "\nTarget commit " + row[2]) then break end if
      return query(st,[action,row])
    end if
  end for
  return [false,"Integration cancelled."]
end function

/// Choose a local branch and propose one operation. No automatic checkout on creation.
/// @param st Current IDE state.
function branches(st)
  reply = query(st, ["branches"])
  if not reply[0] then return reply end if
  rows = reply[1]
  if len(rows) == 0 then return [false, "Make an initial commit first."] end if
  dlg = desktop.dialog("Local branches", 824, 488)
  if dlg is void then return [false, "Could not open branch manager."] end if
  font = st.font_ui
  desktop.widget(dlg, "label", 0, "Select a branch. The current branch is marked with a star.", font, 18, 14, 786, 24)
  list = desktop.widget(dlg, "list", 2310, "", st.font_code, 16, 48, 792, 264)
  for each row in rows
    win.listbox_add(list, s.replaceAll(row[0], "\t", "    "))
  end for
  win.listbox_setsel(list, 0)
  desktop.widget(dlg, "label", 0, "New name", font, 18, 335, 100, 26)
  field = desktop.widget(dlg, "input", 2311, "", font, 120, 330, 688, 32)
  desktop.widget(dlg, "label", 0, "Switch requires a clean index and worktree. Only merged branches can be deleted.", font, 18, 378, 790, 26)
  actions = ["Create from", "Switch to", "Rename", "Delete merged", "Cancel"]
  modes = ["create", "switch", "rename", "delete"]
  for i = 0 to 4
    desktop.widget(dlg, "button", 2312 + i, actions[i], font, 16 + 161*i, 427, 148, 36)
  end for
  desktop.show(dlg)
  win.focus_control(list)
  result = [false, "Branch operation cancelled."]
  while true
    command = choices.poll(dlg)
    if command == 0 or command == 2316 then break end if
    index = win.listbox_getsel(list)
    if command >= 2312 and command <= 2315 and index >= 0 and index < len(rows) then
      name = rows[index][1]
      next_name = s.trim(win.get_control_text(field))
      mode = modes[command-2312]
      prompt = actions[command-2312] + " " + name
      if mode == "create" or mode == "rename" then
        if next_name == "" then win.focus_control(field); continue end if
        prompt = prompt + "\nNew name: " + next_name
      end if
      if choices.confirm(dlg, "Local branches", prompt + "?") then
        response = query(st, ["branch", mode, name, next_name])
        if response[0] then result = [true, mode, name, next_name]; break end if
        win.message_box(dlg, response[1], "Git", 0)
      end if
    end if
  end while
  desktop.finishDialog(dlg)
  return result
end function

/// @internal
function _write(handle, value)
  win.set_window_text(handle, s.replaceAll(value, "\n", "\r\n"))
  win.edit_setsel(handle, 0, 0)
  win.edit_scroll_caret(handle)
end function

/// Show one independently editable change at a time. Never modify the repository here.
/// @param st Current IDE state.
/// @param diff Git comparison response with per-change text and line numbers.
/// @param conflict Require an explicit choice for each conflict.
function review(st, diff, conflict)
  chunks = diff[4]
  labels = diff[6]
  editable = diff[7]
  title = "Visual diff"
  if conflict then title = "Resolve conflicts" end if
  dlg = desktop.dialog(title, 1024, 654)
  if dlg is void then return [false, "Cannot open comparison."] end if
  font = st.font_ui
  header = desktop.widget(dlg, "label", 0, "", font, 16, 18, 704, 28)
  desktop.widget(dlg, "button", 2321, "Previous", font, 744, 12, 124, 32)
  desktop.widget(dlg, "button", 2322, "Next", font, 880, 12, 128, 32)
  oldLabel = desktop.widget(dlg, "label", 0, "", font, 16, 58, 489, 26)
  newLabel = desktop.widget(dlg, "label", 0, "", font, 517, 58, 491, 26)
  desktop.colors(oldLabel, "#ffffff", "#8d3747")
  desktop.colors(newLabel, "#ffffff", "#20664e")
  left = desktop.widget(dlg, "output", 2330, "", st.font_code, 16, 84, 489, 240)
  right = desktop.widget(dlg, "output", 2331, "", st.font_code, 517, 84, 491, 240)
  hint = desktop.widget(dlg, "label", 0, "", font, 16, 350, 438, 28)
  result = desktop.widget(dlg, "editor", 2332, "", st.font_code, 16, 394, 992, 178)
  win.edit_set_readonly(result, not editable)
  if editable then
    desktop.widget(dlg, "button", 2323, "Use " + labels[0], font, 458, 343, 174, 34)
    desktop.widget(dlg, "button", 2324, "Use " + labels[1], font, 642, 343, 186, 34)
    if conflict then desktop.widget(dlg, "button", 2325, "Keep both", font, 838, 343, 170, 34) end if
    desktop.widget(dlg, "button", 2326, "Apply to editor", font, 685, 596, 177, 36)
    desktop.widget(dlg, "label", 0, "Review each result below. Save the edited file separately.", font, 16, 603, 646, 26)
  end if
  desktop.widget(dlg, "button", 2327, "Close", font, 876, 596, 132, 36)
  values = []
  accepted = []
  for each chunk in chunks
    values = values + [chunk[2]]
    accepted = accepted + [not conflict]
  end for
  desktop.show(dlg)
  index = 0
  refresh = true
  answer = [false, "Comparison closed."]
  while true
    chunk = chunks[index]
    if refresh then
      win.set_window_text(header, "Change " + (index+1) + " / " + len(chunks) + "    " + diff[1])
      win.set_window_text(oldLabel, "   " + labels[0] + "   |   line " + chunk[3])
      win.set_window_text(newLabel, "   " + labels[1] + "   |   line " + chunk[4])
      _write(left, chunk[1])
      _write(right, chunk[2])
      if editable then
        _write(result, values[index])
        win.edit_set_modified(result, false)
        if accepted[index] then win.set_window_text(hint, "Result for this change") else win.set_window_text(hint, "Unresolved. Choose a side or edit the result.") end if
      else
        win.set_window_text(hint, "Surrounding text after change")
        context = diff[5]
        if index+1 < len(chunks) then context = chunks[index+1][0] end if
        _write(result, chunk[2] + context)
      end if
      refresh = false
    end if
    cmd = choices.poll(dlg)
    if cmd == 0 or cmd == 2327 then break end if
    if editable and win.edit_is_modified(result) then
      values[index] = session.normalized(win.edit_get_text(result))
      accepted[index] = true
      win.edit_set_modified(result, false)
      win.set_window_text(hint, "Edited result")
    end if
    if cmd == 2321 and index > 0 then index = index-1; refresh = true end if
    if cmd == 2322 and index+1 < len(chunks) then index = index+1; refresh = true end if
    if editable and cmd >= 2323 and cmd <= 2325 then
      if cmd == 2323 then values[index] = chunk[1] end if
      if cmd == 2324 then values[index] = chunk[2] end if
      if cmd == 2325 then values[index] = chunk[1] + chunk[2] end if
      accepted[index] = true
      refresh = true
    end if
    if editable and cmd == 2326 then
      pieces = []
      for j = 0 to len(chunks)-1
        if not accepted[j] then index = j; refresh = true; break end if
        pieces = pieces + [chunks[j][0], values[j]]
      end for
      if not refresh then
        updated = s.join(pieces, "") + diff[5]
        if updated == diff[3] then answer = [false, "No changes."] else answer = [true, [diff[2], diff[3], updated, len(chunks[0][0])]] end if
        break
      end if
    end if
  end while
  desktop.finishDialog(dlg)
  return answer
end function

/// @internal
function choose(st, request, title, action)
  reply = query(st, request)
  if not reply[0] then return reply end if
  if len(reply[1]) == 0 then return [false, "No entries in " + title + "."] end if
  value = choices.pick(st, title, reply[1], action)
  if value == "" then return [false, "Selection cancelled."] end if
  return [true, value]
end function

/// Follow history to a changed file, or select an unresolved worktree file.
/// @param st Current IDE state.
/// @param mode Working, staged, commit or conflict comparison.
/// @param file Selected file path.
function compare(st, mode, file)
  revision = ""
  if mode == "commit" then
    choice = choose(st, ["history"], "Commit browser", "Changed files")
    if not choice[0] then return choice end if
    revision = choice[1]
    selected = choose(st, ["files", revision], "Files changed in " + s.substr(revision,0,10), "Compare")
    if not selected[0] then return selected end if
    file = selected[1]
  else if mode == "conflict" then
    selected = choose(st, ["conflicts"], "Unresolved conflicts", "Resolve")
    if not selected[0] then return selected end if
    file = selected[1]
  end if
  if file == "" then return [false, "Select a change or open a project file."] end if
  overlay = void
  for i = 0 to len(st.open_files)-1
    if st.open_files[i] == file then overlay = st.open_texts[i] end if
  end for
  response = query(st, ["compare", mode, file, revision, overlay])
  if not response[0] then return response end if
  return review(st, response, mode == "conflict")
end function
