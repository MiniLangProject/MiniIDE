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

//! Command palette labels, search terms, and fuzzy matching for IDE actions.

package ui.commands

// Command palette display metadata and search helpers.

import std.string as s

/// Return true when a character belongs to an ASCII command word.
/// @param ch ch value consumed by this operation.
function _is_word_char(ch)
  if typeof(ch) != "string" or ch == "" then return false end if
  b = bytes(ch)
  if len(b) <= 0 then return false end if
  c = b[0]
  return (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or (c >= 48 and c <= 57)
end function

/// Return a lower-case acronym built from command label word starts.
/// @param text Text consumed by the operation.
function _acronym(text)
  if typeof(text) != "string" then return "" end if
  result = ""
  in_word = false
  for i = 0 to len(text) - 1
    ch = text[i]
    if _is_word_char(ch) then
      if in_word == false then result = result + s.toLowerAscii(ch) end if
      in_word = true
    else
      in_word = false
    end if
  end for
  return result
end function

/// Return text without spaces and punctuation, lower-cased for fuzzy matching.
/// @param text Text consumed by the operation.
function _compact(text)
  if typeof(text) != "string" then return "" end if
  result = ""
  for i = 0 to len(text) - 1
    ch = text[i]
    if _is_word_char(ch) then result = result + s.toLowerAscii(ch) end if
  end for
  return result
end function

/// Return true when needle characters appear in order inside haystack.
/// @param haystack haystack value consumed by this operation.
/// @param needle needle value consumed by this operation.
function _is_subsequence(haystack, needle)
  if typeof(haystack) != "string" or typeof(needle) != "string" then return false end if
  if needle == "" then return true end if
  pos = 0
  for i = 0 to len(haystack) - 1
    if haystack[i] == needle[pos] then
      pos = pos + 1
      if pos >= len(needle) then return true end if
    end if
  end for
  return false
end function

/// Return the display labels exposed by the command palette.
function labels()
  return [
    "Workspace Layout", "Toggle Minimap", "Keyboard Shortcuts", "Panel: Terminal", "Panel: Build Output",
    "Panel: Console", "Panel: Log", "Panel: Problems", "Panel: Git", "Panel: Results", "Panel: Assistant",
    "File: Open Project", "File: Quick Open File", "File: Recent Files", "File: New Project", "File: MiniGui Designer", "File: New MiniGui Form", "File: Reload Project", "File: Close Tab", "File: Save", "File: Save All", "Window: Close Other Tabs", "Window: Close All Tabs", "Output: Copy", "Output: Select All", "Output: Clear",
    "Build: Clean", "Build: Build", "Build: Rebuild", "Build: Run", "Build: Stop", "Build: Run Tests", "Build: Run Current Test File", "Build: Run Related Test File", "Build: Run Selected Test Case", "Build: Rerun Failed Test Cases", "Debug: Start", "Debug: Start Native", "Debug: Start Native with Locals", "Debug: Toggle Breakpoint", "Debug: Continue", "Debug: Step Into", "Debug: Step Over", "Debug: Step Out", "Debug: Watch and Inspect", "Debug: Conditional Breakpoint", "Debug: Call Stack", "Debug: Variables", "Debug: Breakpoints", "MiniPixels: Validate", "MiniPixels: Pack Assets", "MiniPixels: Build", "MiniPixels: Run", "MiniPixels: Asset Catalog", "MiniPixels: Visual Preview", "Git: Changes", "Git: Working Diff", "Git: Staged Diff", "Git: Stage Selected File", "Git: Unstage Selected File", "Git: Commit Staged Changes", "Git: Commit History",
    "Git: Visual Diff", "Git: Visual Staged Diff", "Git: Local Branches", "Git: Commit Browser", "Git: Resolve Conflicts", "Git: Mark Resolved",
    "Git: Fetch Current Branch", "Git: Push Current Branch", "Git: Merge Branch", "Git: Rebase Current Branch", "Git: Force Push with Lease",
    "Edit: Undo", "Edit: Redo", "Edit: Cut", "Edit: Copy", "Edit: Paste", "Edit: Find", "Edit: Find Next", "Edit: Select All", "Edit: Rename Symbol Preview", "Edit: Extract Variable", "Edit: Extract Function", "Edit: Organize Imports", "Edit: Complete", "Edit: Format Document",
    "Edit: Replace", "Edit: Find in Project", "Edit: Replace in Project", "Edit: Toggle Comment", "Edit: Select Next Occurrence", "Edit: Extend Column", "Edit: Toggle Split Editor",
    "Edit: Quick Fix", "Edit: Live Compiler Problems", "File: Reload from Disk", "File: Restore Previous Save",
    "Navigation: Back", "Navigation: Forward", "Navigation: Toggle Bookmark", "Navigation: Bookmarks", "Navigation: Next Bookmark", "Navigation: Previous Bookmark", "Navigation: Reveal Active File", "Navigation: Outline", "Navigation: File Structure", "Navigation: Variables and Attributes", "Navigation: Workspace Health", "Navigation: TODOs", "Navigation: Test Explorer", "Navigation: Related Tests", "Navigation: Import Graph", "Navigation: Call Hierarchy", "Navigation: Symbol Info", "Navigation: Code Inspections", "Navigation: Project Index", "Navigation: Project Symbols", "Navigation: Go to Symbol",
    "Navigation: Go to Line", "Navigation: Go to Definition", "Navigation: Find References", "Navigation: Search Word in Project", "Navigation: Problems", "Assistant: Chat Panel", "Assistant: Tool Context",
    "Configuration: Compile Settings", "Configuration: Build Profile Debug", "Configuration: Build Profile Release",
    "Configuration: Theme Dark", "Configuration: Theme Light", "Configuration: Select Compiler", "Configuration: Use ML Compiler", "Configuration: Reset Compiler",
    "Configuration: Toggle Keep-going", "Configuration: Toggle Max Errors", "Configuration: Toggle Subsystem", "Configuration: Reload Configuration", "Configuration: AI Assistant Settings", "Configuration: Show Configuration",
    "Help: Home", "Help: MiniLang Language Reference", "Help: Search MiniLang Help", "MiniDoc: Generate Project Documentation", "MiniDoc: View Project Documentation", "Help: About MiniIDE",
  ]
end function

/// Return additional search aliases for command palette labels.
function search_texts()
  return [
    "workspace layout panel docking", "toggle minimap overview", "keyboard shortcuts bindings", "terminal shell command", "build output compiler messages timings",
    "output console", "activity diagnostic log", "errors problems", "git status history", "results tests navigation", "assistant chat",
    "file open project workspace ctrl o", "file quick open find file ctrl p", "file recent files switch ctrl e", "file new project create", "file minigui designer mson form preview drag drop ctrl shift m", "file new minigui form mson", "file reload project refresh", "file close tab ctrl w editor", "file save ctrl s", "file save all ctrl shift s", "window close other tabs editor", "window close all tabs editor", "output log copy results", "output log select all results", "output log clear results",
    "build clean", "build compile f5", "build rebuild clean compile", "build run execute f6", "build stop cancel", "build test tests f7", "build test current file ctrl f7", "build test related file ctrl shift f7", "build test selected case function", "build rerun failed test case", "debug start ctrl f6 probe launch", "debug native symbols dwarf source lines ctrl shift f6", "debug native inspect local variables watches snapshots", "debug toggle breakpoint f9", "debug continue ctrl f5 resume", "debug step into f10", "debug step over f11", "debug step out shift f11", "debug watch inspect object tree shift f9", "debug conditional breakpoint ctrl shift f9", "debug call stack frames", "debug variables runtime values", "debug breakpoints list", "minipixels manifest validate check", "minipixels assets mpx package pack", "minipixels compile game build", "minipixels game run", "minipixels catalog assets report", "minipixels image audio video gallery preview", "git status source control changes", "git working diff unstaged", "git staged diff index head", "git add stage selected file", "git unstage selected file", "git commit staged changes", "git log commit history",
    "git visual diff compare index working editor", "git visual staged diff compare staged index HEAD", "git local branches manage switch create delete rename", "git commit browser history changed files", "git resolve conflicts merge editor ours theirs", "git mark resolved stage resolution",
    "git fetch origin remote tracking", "git push origin publish commits", "git merge integrate branch", "git rebase branch replay commits", "git force push with lease rewrite history origin",
    "edit undo ctrl z revert", "edit redo ctrl y repeat", "edit cut ctrl x clipboard", "edit copy ctrl c clipboard", "edit paste ctrl v clipboard", "edit find search ctrl f", "edit find next f3", "edit select all ctrl a", "edit rename symbol refactor f2 preview", "refactor extract variable ctrl shift e", "refactor extract function method ctrl shift t", "refactor organize imports ctrl shift i", "edit complete autocomplete ctrl space", "edit format document ctrl alt f",
    "find replace regex ctrl h", "find all regex project ctrl shift f", "find replace project regex ctrl shift h", "toggle line comment ctrl slash", "multi cursor select next occurrence ctrl d", "column selection alt shift arrows", "split editor reference side by side",
    "quick fix compiler suggestion", "live compiler problems errors diagnostics", "reload file external changes disk", "restore previous save history backup",
    "navigation back alt left history previous", "navigation forward alt right history next", "navigation toggle bookmark ctrl f2 marker favorite", "navigation bookmarks shift f2 markers favorites", "navigation next bookmark alt down marker favorite", "navigation previous bookmark alt up marker favorite", "navigation reveal active file project tree select alt f1", "navigation outline symbols current file", "navigation file structure ctrl f12 current symbols", "navigation variables attributes parameters fields local assignments preview", "navigation workspace health dashboard status diagnostics", "navigation todo todos fixme tasks", "navigation test explorer tests runner", "navigation related tests current file", "navigation import graph imports dependencies", "navigation call hierarchy callers references", "navigation symbol info quick documentation inspect", "navigation code inspections unused symbols lint analysis", "navigation project index imports files", "navigation project symbols", "navigation goto symbol ctrl t",
    "navigation goto line ctrl g", "navigation goto definition f12", "navigation find references shift f12", "navigation search word project", "navigation problems diagnostics errors warnings", "assistant chat ai llm copilot", "assistant tool context tabs files minilang help",
    "configuration compile settings compiler build", "configuration build profile debug", "configuration build profile release",
    "configuration theme dark", "configuration theme light", "configuration compiler select", "configuration self hosted minilang ml compiler", "configuration compiler reset default",
    "configuration toggle keep going compiler errors", "configuration toggle max errors 20 80 compiler", "configuration toggle subsystem windows console gui cui", "configuration reload", "configuration assistant ai llm provider model openai", "configuration show",
    "help home welcome", "help minilang language reference", "help search minilang language", "minidoc documentation generate markdown html", "minidoc documentation view browse", "help about miniide",
  ]
end function

/// Return the match score for a command palette entry.
/// @param labels labels value consumed by this operation.
/// @param search_texts search_texts value consumed by this operation.
/// @param idx idx value consumed by this operation.
/// @param query query value consumed by this operation.
function match_score(labels, search_texts, idx, query)
  if typeof(labels) != "array" or idx < 0 or idx >= len(labels) then return 0 end if
  if typeof(query) != "string" or query == "" then return 3 end if
  extra = ""
  if typeof(search_texts) == "array" and idx < len(search_texts) then extra = search_texts[idx] end if
  q = s.toLowerAscii(s.trim(query))
  if q == "" then return 3 end if
  hay = s.toLowerAscii(labels[idx] + " " + extra)
  if s.indexOf(hay, q, 0) >= 0 then return 3 end if
  if s.indexOf(q, " ", 0) >= 0 then return 0 end if
  if s.indexOf(_acronym(labels[idx]), q, 0) >= 0 then return 2 end if
  if _is_subsequence(_compact(labels[idx]), _compact(q)) then return 1 end if
  return 0
end function

/// Return true when a command palette entry matches the query.
/// @param labels labels value consumed by this operation.
/// @param search_texts search_texts value consumed by this operation.
/// @param idx idx value consumed by this operation.
/// @param query query value consumed by this operation.
function matches(labels, search_texts, idx, query)
  return match_score(labels, search_texts, idx, query) > 0
end function

/// Return matching command indices ordered by match strength.
/// @param labels labels value consumed by this operation.
/// @param search_texts search_texts value consumed by this operation.
/// @param query query value consumed by this operation.
function ranked_indices(labels, search_texts, query)
  result = []
  if typeof(labels) != "array" then return result end if
  count = len(labels)
  for i = 0 to count - 1
    if match_score(labels, search_texts, i, query) == 3 then result = result + [i] end if
  end for
  for i = 0 to count - 1
    if match_score(labels, search_texts, i, query) == 2 then result = result + [i] end if
  end for
  for i = 0 to count - 1
    if match_score(labels, search_texts, i, query) == 1 then result = result + [i] end if
  end for
  return result
end function

/// Return the command selected by query or list selection.
/// @param ids ids value consumed by this operation.
/// @param labels labels value consumed by this operation.
/// @param search_texts search_texts value consumed by this operation.
/// @param query query value consumed by this operation.
/// @param selected selected value consumed by this operation.
function pick(ids, labels, search_texts, query, selected)
  if typeof(ids) != "array" or typeof(labels) != "array" or len(ids) <= 0 then return 0 end if
  if typeof(query) != "string" then query = "" end if
  query = s.trim(query)
  if query == "" and selected >= 0 and selected < len(ids) then return ids[selected] end if
  count = len(ids)
  if len(labels) < count then count = len(labels) end if
  best_id = 0
  best_score = 0
  for i = 0 to count - 1
    score = match_score(labels, search_texts, i, query)
    if score > best_score then
      best_score = score
      best_id = ids[i]
    end if
  end for
  if best_id != 0 then return best_id end if
  if selected >= 0 and selected < len(ids) then return ids[selected] end if
  return 0
end function
