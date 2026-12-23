# Copyright 2026 Nils Kopal
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

param(
  [switch]$Fast,
  [switch]$SkipUi,
  [switch]$UiOnly,
  [string]$BuiltIDE,
  [switch]$UseBuiltTools,
  [switch]$KeepArtifacts
)

$ErrorActionPreference = "Stop"
$Root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$Workspace = (Resolve-Path (Join-Path $Root "..")).Path
$TempRoot = Join-Path $env:TEMP ("mide-" + [guid]::NewGuid().ToString("N").Substring(0, 8))
$MiniGuiRoot = Join-Path $Workspace 'MiniGui'
$CompilerInclude = $env:MINILANG_ROOT
if (!$CompilerInclude) { $CompilerInclude = Join-Path $Workspace "MiniLangCompilerML" }
$Compiler = Join-Path $CompilerInclude "build\mlc_win64.exe"
$CompilerConfigPath = $Compiler
$CompilerPrefixArgs = @()
& (Join-Path $Root 'tools\prepare_minigui.ps1') -MiniGuiRoot $MiniGuiRoot
$MiniIdeExe = Join-Path $Root "build\MiniIDE.exe"
$CompiledMiniIdeExe = $null

# Assert a test condition and stop the test run with a clear message on failure.
function Assert-True($Condition, $Message) {
  if (-not $Condition) {
    throw $Message
  }
}

# Run one named test step while printing progress to the console.
function Step($Name, [scriptblock]$Body) {
  Write-Host "[test] $Name"
  & $Body
}

# Create a fresh temporary directory and refuse unsafe deletion targets.
function New-CleanDir($Path) {
  if (Test-Path -LiteralPath $Path) {
    $resolved = (Resolve-Path -LiteralPath $Path).Path
    Assert-True ($resolved.StartsWith($env:TEMP, [System.StringComparison]::OrdinalIgnoreCase)) "Refusing to remove non-temp path: $resolved"
    Remove-Item -LiteralPath $resolved -Recurse -Force
  }
  New-Item -ItemType Directory -Force -Path $Path | Out-Null
}

# Remove a temporary directory with retries for slow Windows file handles.
function Remove-WithRetry($Path) {
  if (-not (Test-Path -LiteralPath $Path)) { return }
  $resolved = (Resolve-Path -LiteralPath $Path).Path
  Assert-True ($resolved.StartsWith($env:TEMP, [System.StringComparison]::OrdinalIgnoreCase)) "Refusing to remove non-temp path: $resolved"
  for ($i = 0; $i -lt 8; $i++) {
    try {
      Remove-Item -LiteralPath $resolved -Recurse -Force -ErrorAction Stop
      return
    }
    catch {
      Start-Sleep -Milliseconds 250
    }
  }
  Remove-Item -LiteralPath $resolved -Recurse -Force
}

# Remove a compiler object directory for a known build output.
function Remove-BuildTmpDir($Path) {
  if (-not (Test-Path -LiteralPath $Path)) { return }
  $resolved = (Resolve-Path -LiteralPath $Path).Path
  $tmpRoot = (Resolve-Path -LiteralPath (Join-Path $Root "build\tmp")).Path
  Assert-True ($resolved.StartsWith($tmpRoot, [System.StringComparison]::OrdinalIgnoreCase)) "Refusing to remove non-build-tmp path: $resolved"
  Remove-Item -LiteralPath $resolved -Recurse -Force
}

# Run a command, capture output, and fail when the exit code is nonzero.
function Invoke-Checked($File, [string[]]$Arguments, $WorkingDirectory) {
  Push-Location $WorkingDirectory
  try {
    if ($Arguments[0] -notlike "*src*main.ml") { $Arguments += "--no-object-pipeline" }
    & $File @CompilerPrefixArgs @Arguments
    $exit = $LASTEXITCODE
  }
  finally {
    Pop-Location
  }
  if ($exit -ne 0) {
    throw "Command failed ($exit): $File $($CompilerPrefixArgs -join ' ') $($Arguments -join ' ')"
  }
  return "OK: wrote"
}

# Run a command with a timeout so compiler backend hangs do not stall the whole suite.
function Invoke-CheckedTimed($File, [string[]]$Arguments, $WorkingDirectory, [int]$TimeoutSeconds) {
  $name = "proc-" + [guid]::NewGuid().ToString("N")
  $stdout = Join-Path $TempRoot ($name + ".out")
  $stderr = Join-Path $TempRoot ($name + ".err")
  $allArgs = @($CompilerPrefixArgs) + @($Arguments)
  $p = Start-Process -FilePath $File -ArgumentList $allArgs -WorkingDirectory $WorkingDirectory -RedirectStandardOutput $stdout -RedirectStandardError $stderr -NoNewWindow -PassThru
  if (-not $p.WaitForExit($TimeoutSeconds * 1000)) {
    try { $p.Kill() } catch {}
    throw "Command timed out after ${TimeoutSeconds}s: $File $($allArgs -join ' ')"
  }
  $p.WaitForExit() | Out-Null
  $p.Refresh()
  $out = ""
  if (Test-Path -LiteralPath $stdout) { $out += Get-Content -LiteralPath $stdout -Raw }
  if (Test-Path -LiteralPath $stderr) { $out += Get-Content -LiteralPath $stderr -Raw }
  $exitCode = $p.ExitCode
  if ($null -eq $exitCode) {
    if ($out -match "OK: wrote") {
      $exitCode = 0
    }
    else {
      throw "Command finished without exit code: $File $($allArgs -join ' ')`n$out"
    }
  }
  if ($exitCode -ne 0) {
    throw "Command failed ($exitCode): $File $($allArgs -join ' ')`n$out"
  }
  return $out
}

# Verify static source wiring that should not regress silently.
function Test-StaticWiring {
  $main = Get-Content -LiteralPath (Join-Path $Root "src\main.ml") -Raw
  $build = Get-Content -LiteralPath (Join-Path $Root "src\build\build_service.ml") -Raw
  $service = Get-Content -LiteralPath (Join-Path $Root "src\lang\service.ml") -Raw
  $commands = Get-Content -LiteralPath (Join-Path $Root "src\ui\commands.ml") -Raw
  $assistant = Get-Content -LiteralPath (Join-Path $Root "src\ai\assistant.ml") -Raw
  $provider = Get-Content -LiteralPath (Join-Path $Root "src\ai\provider.ml") -Raw
  $projectConfig = Get-Content -LiteralPath (Join-Path $Root "src\project\config.ml") -Raw
  $win32 = Get-Content -LiteralPath (Join-Path $Root "src\platform\win32.ml") -Raw

  $ids = [regex]::Matches($main, 'const\s+(ID_[A-Z0-9_]+)\s*=\s*(\d+)') |
    ForEach-Object { [pscustomobject]@{ Name = $_.Groups[1].Value; Value = [int]$_.Groups[2].Value } }
  $dupes = $ids | Group-Object Value | Where-Object { $_.Count -gt 1 }
  Assert-True ($dupes.Count -eq 0) ("Duplicate command IDs: " + (($dupes | ForEach-Object { $_.Name }) -join ", "))

  $menuIds = [regex]::Matches($main, 'AppendMenuWId\([^`n]*win\.MF_STRING,\s*(ID_[A-Z0-9_]+)') |
    ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
  $handled = [regex]::Matches($main, 'if\s+id\s*==\s*(ID_[A-Z0-9_]+)') |
    ForEach-Object { $_.Groups[1].Value } | Sort-Object -Unique
  $missing = @($menuIds | Where-Object { $_ -notin $handled })
  Assert-True ($missing.Count -eq 0) ("Menu IDs without _perform_command dispatch: " + ($missing -join ", "))

  Assert-True ($main.Contains("start_compile_with_options")) "Build command does not use configurable build options."
  Assert-True ($main.Contains("Diagnostics are also available through Navigation > Problems.")) "Failed background builds must keep console output visible."
  Assert-True ($main.Contains("build_log_prefix")) "Chained run/test output must preserve the previous compiler log."
  Assert-True ($main.Contains("_start_run_job_with_prefix(st, st.build_last_log)")) "Run-after-build must keep compiler output visible above live program output."
  Assert-True ($main.Contains("_start_test_run_job_with_prefix(st, st.build_last_log)")) "Test run must keep test compiler output visible above live test output."
  Assert-True ($main.Contains("now - st.build_last_poll_ms < 100")) "Build/run output polling should refresh live output frequently."
  Assert-True ($main.Contains("ID_FILE_RUN")) "Run command is missing."
  Assert-True ($main.Contains("ID_FILE_TEST")) "Test command is missing."
  Assert-True ($main.Contains("ID_FILE_TEST_CURRENT")) "Run Current Test File command is missing."
  Assert-True ($main.Contains('Run Current Test &File\tCtrl+F7')) "Run Current Test File menu item is missing."
  Assert-True ($main.Contains("_run_current_test_file")) "Run Current Test File handler is missing."
  Assert-True ($main.Contains("_start_current_test_compile_job")) "Run Current Test File compile job is missing."
  Assert-True ($main.Contains("ctrl and _key_pressed(st, win.VK_F7)")) "Ctrl+F7 Run Current Test File hotkey wiring is missing."
  Assert-True ($commands.Contains("Build: Run Current Test File")) "Command palette must expose Run Current Test File."
  Assert-True ($main.Contains("ID_FILE_TEST_RELATED")) "Run Related Test File command is missing."
  Assert-True ($main.Contains('Run &Related Test File\tCtrl+Shift+F7')) "Run Related Test File menu item is missing."
  Assert-True ($main.Contains("_run_related_test_file")) "Run Related Test File handler is missing."
  Assert-True ($main.Contains("_start_related_test_compile_job")) "Run Related Test File compile job is missing."
  Assert-True ($main.Contains("lang_service.related_test_file")) "Run Related Test File must use the language service facade."
  Assert-True ($main.Contains("ctrl and shift and _key_pressed(st, win.VK_F7)")) "Ctrl+Shift+F7 Run Related Test File hotkey wiring is missing."
  Assert-True ($commands.Contains("Build: Run Related Test File")) "Command palette must expose Run Related Test File."
  Assert-True ($main.Contains("ID_FILE_CLEAN")) "Clean command is missing."
  Assert-True ($main.Contains("ID_FILE_REBUILD")) "Rebuild command is missing."
  Assert-True ($main.Contains("ID_FILE_STOP")) "Stop command is missing."
  Assert-True ($main.Contains("ID_CONFIG_PROFILE_DEBUG")) "Debug build profile command is missing."
  Assert-True ($main.Contains("ID_CONFIG_PROFILE_RELEASE")) "Release build profile command is missing."
  Assert-True ($main.Contains("ID_CONFIG_THEME_DARK")) "Dark theme command is missing."
  Assert-True ($main.Contains("ID_CONFIG_THEME_LIGHT")) "Light theme command is missing."
  Assert-True ($main.Contains("_apply_theme")) "Theme application function is missing."
  Assert-True ($main.Contains("_load_theme_mode")) "Theme config loader is missing."
  $desktop = Get-Content -LiteralPath (Join-Path $Root 'src\ui\desktop.ml') -Raw
  $layout = Get-Content -LiteralPath (Join-Path $Root 'src\ui\workspace.ml') -Raw
  Assert-True ($desktop.Contains("gui.TabControl.create")) "MiniGui document tabs are missing."
  Assert-True ($layout.Contains("dock.arrangeDock")) "MiniGui dock layout is missing."
  Assert-True (-not $win32.Contains("CreateWindowExW")) "The IDE must leave window creation to MiniGui."
  Assert-True ($desktop.Contains("gui.Button.create")) "Themeable ribbon buttons are missing."
  Assert-True ($main.Contains("ID_FILE_QUICK_OPEN")) "Quick Open command is missing."
  Assert-True ($main.Contains('Quick Open &File...\tCtrl+P')) "Quick Open menu item is missing."
  Assert-True ($main.Contains("_open_quick_open_window")) "Quick Open dialog is missing."
  Assert-True ($main.Contains("_quick_open_query")) "Quick Open query helper is missing."
  Assert-True ($main.Contains("lang_service.file_items")) "Quick Open must use the language service facade."
  Assert-True ($main.Contains('if query != "" and len(items) == 1 then return _open_file(st, items[0].path) end if')) "Quick Open should only auto-open a single filtered match."
  Assert-True ($main.Contains('"Quick Open: " + query + " (" + len(rows) + " matches)"')) "Quick Open result title must summarize filtered match count."
  Assert-True ($main.Contains("ID_FILE_RECENT_FILES")) "Recent Files command is missing."
  Assert-True ($main.Contains('Recent Fil&es\tCtrl+E')) "Recent Files menu item is missing."
  Assert-True ($main.Contains("_show_recent_files")) "Recent Files renderer is missing."
  Assert-True ($main.Contains('"recent-files"')) "Recent Files result mode is missing."
  Assert-True ($main.Contains('"Recent Files (" + len(rows) + " open)"')) "Recent Files title must summarize open file count."
  Assert-True ($main.Contains('if active_label != "" then title = title + ": " + active_label end if')) "Recent Files title must show the active file."
  Assert-True ($main.Contains("ctrl and _key_pressed(st, win.VK_E)")) "Ctrl+E Recent Files hotkey wiring is missing."
  Assert-True ($commands.Contains("File: Recent Files")) "Command palette must expose Recent Files."
  Assert-True ($win32.Contains("VK_E")) "E key constant is missing."
  Assert-True ($main.Contains("ID_FILE_SAVE_ALL")) "Save All command is missing."
  Assert-True ($main.Contains("ID_FILE_CLOSE_TAB")) "Close Tab command is missing."
  Assert-True ($main.Contains('&Close Tab')) "Close Tab menu item is missing."
  Assert-True ($main.Contains("_close_current_tab")) "Close Current Tab handler is missing."
  Assert-True ($commands.Contains("File: Close Tab")) "Command palette must expose Close Tab."
  Assert-True ($main.Contains('Save &All\tCtrl+Shift+S')) "Save All menu item is missing."
  Assert-True ($main.Contains("_save_all_open")) "Save All shared implementation is missing."
  Assert-True ($main.Contains("function _save_all(st)")) "Save All command handler is missing."
  Assert-True ($main.Contains("ctrl and shift and _key_pressed(st, win.VK_S)")) "Ctrl+Shift+S Save All hotkey is missing."
  Assert-True ($commands.Contains("File: Save All")) "Command palette must expose Save All."
  Assert-True ($commands.Contains("Window: Close Other Tabs")) "Command palette must expose Close Other Tabs."
  Assert-True ($commands.Contains("Window: Close All Tabs")) "Command palette must expose Close All Tabs."
  Assert-True ($main.Contains("if id == ID_CTX_TAB_CLOSE_OTHERS then return _close_other_tabs(st)")) "Command palette must dispatch Close Other Tabs."
  Assert-True ($main.Contains("if id == ID_CTX_TAB_CLOSE_ALL then return _close_all_tabs(st)")) "Command palette must dispatch Close All Tabs."
  Assert-True ($main.Contains("ID_FILE_NEW_PROJECT")) "New standard project command is missing."
  Assert-True ($main.Contains("ID_NAV_OUTLINE")) "Outline command is missing."
  Assert-True ($main.Contains('" functions, " + outline_type_count + " types, " + outline_const_count + " constants, " + outline_field_count + " fields, " + outline_variable_count + " variables, " + outline_scope_count + " scopes)"')) "Outline title must summarize symbol kinds."
  Assert-True ($main.Contains("ID_NAV_BACK")) "Navigation Back command is missing."
  Assert-True ($main.Contains("ID_NAV_FORWARD")) "Navigation Forward command is missing."
  Assert-True ($main.Contains("ID_NAV_TOGGLE_BOOKMARK")) "Toggle Bookmark command is missing."
  Assert-True ($main.Contains("ID_NAV_BOOKMARKS")) "Bookmarks command is missing."
  Assert-True ($main.Contains("ID_NAV_NEXT_BOOKMARK")) "Next Bookmark command is missing."
  Assert-True ($main.Contains("ID_NAV_PREV_BOOKMARK")) "Previous Bookmark command is missing."
  Assert-True ($main.Contains("ID_NAV_FILE_STRUCTURE")) "File Structure command is missing."
  Assert-True ($main.Contains("ID_NAV_REVEAL_ACTIVE_FILE")) "Reveal Active File command is missing."
  Assert-True ($main.Contains('Navigate &Back\tAlt+Left')) "Navigation Back menu item is missing."
  Assert-True ($main.Contains('Navigate &Forward\tAlt+Right')) "Navigation Forward menu item is missing."
  Assert-True ($main.Contains('Toggle &Bookmark\tCtrl+F2')) "Toggle Bookmark menu item is missing."
  Assert-True ($main.Contains('&Bookmarks\tShift+F2')) "Bookmarks menu item is missing."
  Assert-True ($main.Contains('Next Bookmark\tAlt+Down')) "Next Bookmark menu item is missing."
  Assert-True ($main.Contains('Previous Bookmark\tAlt+Up')) "Previous Bookmark menu item is missing."
  Assert-True ($main.Contains('Reveal Active &File\tAlt+F1')) "Reveal Active File menu item is missing."
  Assert-True ($main.Contains('File &Structure\tCtrl+F12')) "File Structure menu item is missing."
  Assert-True ($main.Contains("_navigate_back")) "Navigation Back handler is missing."
  Assert-True ($main.Contains("_navigate_forward")) "Navigation Forward handler is missing."
  Assert-True ($main.Contains("_toggle_bookmark")) "Toggle Bookmark handler is missing."
  Assert-True ($main.Contains("_show_bookmarks")) "Bookmarks renderer is missing."
  Assert-True ($main.Contains("_goto_bookmark")) "Bookmark jump handler is missing."
  Assert-True ($main.Contains("_open_file_structure_window")) "File Structure command handler is missing."
  Assert-True ($main.Contains("return _show_outline(st)")) "File Structure must reuse the current-file outline view."
  Assert-True ($main.Contains("_reveal_active_file")) "Reveal Active File handler is missing."
  Assert-True ($main.Contains("win.tree_select(st.tree")) "Reveal Active File must select the project tree item."
  Assert-True ($main.Contains("Reveal Active File:")) "Reveal Active File status messages are missing."
  Assert-True ($main.Contains('"bookmarks"')) "Bookmarks result mode is missing."
  Assert-True ($main.Contains("_record_navigation")) "Navigation history recorder is missing."
  Assert-True ($main.Contains("NavLocation")) "Navigation history location struct is missing."
  Assert-True ($main.Contains("nav_back")) "Navigation back stack is missing."
  Assert-True ($main.Contains("nav_forward")) "Navigation forward stack is missing."
  Assert-True ($main.Contains("bookmarks")) "Bookmarks state is missing."
  Assert-True ($main.Contains("alt and _key_pressed(st, win.VK_LEFT)")) "Alt+Left navigation hotkey is missing."
  Assert-True ($main.Contains("alt and _key_pressed(st, win.VK_RIGHT)")) "Alt+Right navigation hotkey is missing."
  Assert-True ($main.Contains("ctrl and _key_pressed(st, win.VK_F2)")) "Ctrl+F2 Toggle Bookmark hotkey is missing."
  Assert-True ($main.Contains("shift and _key_pressed(st, win.VK_F2)")) "Shift+F2 Bookmarks hotkey is missing."
  Assert-True ($main.Contains("alt and _key_pressed(st, win.VK_DOWN)")) "Alt+Down Next Bookmark hotkey is missing."
  Assert-True ($main.Contains("alt and _key_pressed(st, win.VK_UP)")) "Alt+Up Previous Bookmark hotkey is missing."
  Assert-True ($main.Contains("alt and _key_pressed(st, win.VK_F1)")) "Alt+F1 Reveal Active File hotkey is missing."
  Assert-True ($main.Contains("ctrl and _key_pressed(st, win.VK_F12)")) "Ctrl+F12 File Structure hotkey is missing."
  Assert-True ($commands.Contains("Navigation: Back")) "Command palette must expose Navigation Back."
  Assert-True ($commands.Contains("Navigation: Forward")) "Command palette must expose Navigation Forward."
  Assert-True ($commands.Contains("Navigation: Toggle Bookmark")) "Command palette must expose Toggle Bookmark."
  Assert-True ($commands.Contains("Navigation: Bookmarks")) "Command palette must expose Bookmarks."
  Assert-True ($commands.Contains("Navigation: Next Bookmark")) "Command palette must expose Next Bookmark."
  Assert-True ($commands.Contains("Navigation: Previous Bookmark")) "Command palette must expose Previous Bookmark."
  Assert-True ($commands.Contains("Navigation: Reveal Active File")) "Command palette must expose Reveal Active File."
  Assert-True ($commands.Contains("Navigation: File Structure")) "Command palette must expose File Structure."
  Assert-True ($win32.Contains("VK_MENU")) "Alt key constant is missing."
  Assert-True ($win32.Contains("VK_F1")) "F1 key support is missing."
  Assert-True ($main.Contains("ID_NAV_WORKSPACE_HEALTH")) "Workspace health command is missing."
  Assert-True ($main.Contains("ID_NAV_TODOS")) "TODO navigation command is missing."
  Assert-True ($main.Contains("ID_NAV_TEST_EXPLORER")) "Test Explorer command is missing."
  Assert-True ($main.Contains("ID_NAV_RELATED_TESTS")) "Related Tests command is missing."
  Assert-True ($main.Contains("ID_NAV_IMPORT_GRAPH")) "Import Graph command is missing."
  Assert-True ($main.Contains("ID_NAV_CALL_HIERARCHY")) "Call Hierarchy command is missing."
  Assert-True ($main.Contains("ID_NAV_SYMBOL_INFO")) "Symbol Info command is missing."
  Assert-True ($main.Contains("ID_NAV_CODE_INSPECTIONS")) "Code Inspections command is missing."
  Assert-True ($main.Contains("ID_NAV_PROJECT_INDEX")) "Project index command is missing."
  Assert-True ($main.Contains("ID_NAV_PROJECT_SYMBOLS")) "Project symbols command is missing."
  Assert-True ($main.Contains("ID_NAV_GOTO_SYMBOL")) "Go to symbol command is missing."
  Assert-True ($main.Contains("ID_NAV_GOTO_LINE")) "Go to line command is missing."
  Assert-True ($main.Contains("ID_NAV_GOTO_DEFINITION")) "Go to definition command is missing."
  Assert-True ($main.Contains("ID_NAV_FIND_REFERENCES")) "Find references command is missing."
  Assert-True ($main.Contains("ID_NAV_PROBLEMS")) "Problems command is missing."
  Assert-True ($main.Contains("ID_ASSISTANT_PANEL")) "Assistant panel command is missing."
  Assert-True ($main.Contains("ID_CONFIG_ASSISTANT_SETTINGS")) "Assistant settings command is missing."
  Assert-True ($main.Contains("_open_assistant_settings_window")) "Assistant settings window is missing."
  Assert-True ($main.Contains("_populate_provider_combo")) "Assistant provider type dropdown is missing."
  Assert-True ($main.Contains("_populate_api_key_mode_combo")) "Assistant API key source dropdown is missing."
  Assert-True ($main.Contains("ai.allowInsecureTls")) "Assistant config must persist the self-signed TLS option."
  Assert-True ($main.Contains("ID_AI_ALLOW_INSECURE_TLS")) "Assistant settings must expose the self-signed TLS toggle."
  Assert-True ($main.Contains("ID_AI_KEY_MODE")) "Assistant settings must expose the API key source selector."
  Assert-True ($main.Contains("ID_AI_API_KEY_EDIT")) "Assistant settings must expose the direct API key input."
  Assert-True ($main.Contains("cid == ID_AI_ENABLED")) "Assistant settings toggles must be handled through WM_COMMAND command IDs."
  Assert-True ($desktop.Contains("gui.Events.bindClick") -and $main.Contains("if cid == ID_AI_ENABLED then enabled = enabled == false end if")) "Assistant settings mouse clicks must toggle the assistant enabled button."
  Assert-True ($desktop.Contains("win.post_event(c.parent.handle, win.WM_COMMAND")) "Assistant settings must dispatch button releases before applying actions."
  Assert-True ($desktop.Contains("gui.PasswordBox.create")) "Direct API key input must use password edit styling."
  Assert-True ($main.Contains('import "ai/assistant.ml" as assistant')) "Assistant module import is missing."
  Assert-True ($main.Contains('import "ai/provider.ml" as ai_provider')) "Assistant provider module import is missing."
  Assert-True ($main.Contains("assistant.tool_context")) "Assistant tool context must be delegated to the AI module."
  Assert-True ($main.Contains("ai_provider.chat_completion")) "Assistant provider calls must be wired to the send action."
  Assert-True ($main.Contains("_assistant_execute_tool_calls")) "Assistant must execute model-requested tools."
  Assert-True ($main.Contains("_assistant_path_inside_project")) "Assistant file tools must guard project-root boundaries."
  Assert-True ($main.Contains("_assistant_write_project_file")) "Assistant write tools must be able to update project files."
  Assert-True ($main.Contains("_assistant_sync_written_file")) "Assistant writes must synchronize open editor tabs."
  Assert-True ($main.Contains("_assistant_diagnostics_text")) "Assistant must expose diagnostics as a read-only tool."
  Assert-True ($main.Contains("_assistant_symbols_text")) "Assistant must expose symbol search as a read-only tool."
  Assert-True ($main.Contains("_assistant_references_text")) "Assistant must expose references as a read-only tool."
  Assert-True ($main.Contains("_assistant_selection_text")) "Assistant must expose current editor selection as a read-only tool."
  Assert-True ($main.Contains("ASSISTANT_MAX_TOOL_ROUNDS = 12")) "Assistant tool loop must allow multi-step agent work while staying bounded."
  Assert-True ($main.Contains("include_tools, false") -or $main.Contains("accumulated_tool_results, false")) "Assistant must force a final answer without more tools after the round limit."
  Assert-True ($main.Contains('"Tools"')) "Assistant transcript must show local tool execution results."
  Assert-True ($assistant.Contains("function open_tabs_text")) "Assistant must expose open-tab context."
  Assert-True ($assistant.Contains("function open_tab_contents_text")) "Assistant must expose open-tab contents."
  Assert-True ($assistant.Contains("function project_files_text")) "Assistant must expose project-file context."
  Assert-True ($assistant.Contains("function build_log_text")) "Assistant must expose the latest build log."
  Assert-True ($assistant.Contains("help_lang.read_reference")) "Assistant must expose MiniLang help context."
  Assert-True ($provider.Contains("function chat_completion")) "OpenAI-compatible provider call helper is missing."
  Assert-True ($provider.Contains("/chat/completions")) "Provider call must use the OpenAI-compatible chat completions endpoint."
  Assert-True ($provider.Contains('\"tools\"')) "Provider call must advertise OpenAI-compatible tool schemas."
  Assert-True ($provider.Contains('\"tool_choice\":\"auto\"')) "Provider call must let the model choose tools."
  Assert-True ($provider.Contains("miniide_write_project_file")) "Provider schema must expose project-file write tools in write mode."
  Assert-True ($provider.Contains("Write tools are disabled")) "Provider prompt must keep read-only mode safe."
  Assert-True ($provider.Contains("function parse_tool_calls")) "Provider call must parse tool calls from assistant responses."
  Assert-True ($provider.Contains("struct ToolCall")) "Provider call must return structured tool calls."
  Assert-True ($provider.Contains("miniide_read_project_file")) "Provider tool schema must include bounded project-file reads."
  Assert-True ($provider.Contains("miniide_get_diagnostics")) "Provider tool schema must include diagnostics."
  Assert-True ($provider.Contains("miniide_search_symbols")) "Provider tool schema must include symbol search."
  Assert-True ($provider.Contains("miniide_find_references")) "Provider tool schema must include references."
  Assert-True ($provider.Contains("miniide_get_selection")) "Provider tool schema must include current selection."
  Assert-True ($provider.Contains("WinHttpOpen")) "Provider call must use native WinHTTP networking."
  Assert-True ($provider.Contains("WinHttpSendRequest")) "Provider call must send requests through WinHTTP."
  Assert-True ($provider.Contains("WinHttpSetOption")) "Provider call must support configurable WinHTTP security options."
  Assert-True ($provider.Contains("SECURITY_FLAG_IGNORE_UNKNOWN_CA")) "Provider call must support self-signed TLS for private clusters."
  Assert-True ($provider.Contains("GetEnvironmentVariableW")) "Provider call must read the API key from an environment variable."
  Assert-True ($provider.Contains("api_key_mode")) "Provider call must support selectable API key sources."
  Assert-True ($provider.Contains("Direct API key is empty")) "Provider call must validate direct API key configuration."
  Assert-True ($provider.Contains("Authorization: Bearer ")) "Provider call must send a bearer authorization header."
  Assert-True ($provider.Contains("function parse_chat_content")) "Provider call must parse chat completion content."
  Assert-True (-not $provider.ToLowerInvariant().Contains("powershell")) "Provider must not shell out through PowerShell."
  Assert-True (-not $provider.Contains("Invoke-RestMethod")) "Provider must not use Invoke-RestMethod."
  Assert-True (-not $build.Contains("start_hidden_command")) "Build service should not expose the old assistant process helper."
  Assert-True ($main.Contains("ai.apiKeyMode")) "Assistant config must store the API key source."
  Assert-True ($main.Contains("ai.apiKeyEnv")) "Assistant config must store an API key environment variable name."
  Assert-True ($main.Contains("ai.apiKey=")) "Assistant config must support direct API keys."
  Assert-True ($projectConfig.Contains("function load_value")) "Project configuration parser module is missing."
  Assert-True ($main.Contains("project_config.load_value")) "Main must use the project configuration module."
  Assert-True ($commands.Contains("Assistant: Chat Panel")) "Command palette must expose the assistant panel."
  Assert-True ($commands.Contains("Configuration: AI Assistant Settings")) "Command palette must expose assistant settings."
  Assert-True ($main.Contains("lang_service.diagnostics")) "Problems must include language service diagnostics."
  Assert-True ($main.Contains("problem_inspection_items = lang_service.code_inspection_items(snapshot, 300)")) "Problems must include language service code inspections."
  Assert-True ($main.Contains("problem_error_count")) "Problems title must summarize error count."
  Assert-True ($main.Contains('" errors, " + problem_warning_count + " warnings, " + problem_info_count + " info)"')) "Problems title must summarize warning and info counts."
  Assert-True ($main.Contains("code inspections, or the last build log")) "Problems empty-state text must mention code inspections."
  Assert-True ($main.Contains("LIVE_DIAGNOSTICS_IDLE_MS")) "Live diagnostics must wait for editor idle."
  Assert-True ($main.Contains("_update_live_diagnostics(st, now)")) "Status bar must refresh active-file live diagnostics."
  Assert-True ($main.Contains("lang_index._scan_imports(st.project.root, current, sdk.source_paths(st.project), text)")) "Live diagnostics must use lightweight active-file import checks."
  Assert-True ($main.Contains('s.indexOf(lower_line, "todo", 0)')) "Live diagnostics must surface active-file TODO hints."
  Assert-True ($main.Contains('"Live: " + error_count + " errors, " + warning_count + " warnings, " + info_count + " info"')) "Live diagnostics must summarize active-file severities."
  Assert-True ($main.Contains("text = st.open_texts[st.active_tab]")) "Live diagnostics must analyze synchronized editor text."
  Assert-True ($main.Contains("lang_service.analyze_project_with_open_files")) "Language navigation must use open editor buffers."
  Assert-True ($main.Contains("asset_preview.show_catalog")) "Visual Preview must open inside MiniIDE."
  Assert-True ($build.Contains("function workspace_compiler")) "Workspace compiler discovery is missing."
  Assert-True ($service.Contains("Project entry not found")) "Language service diagnostics must report missing project entry files."
  Assert-True ($service.Contains("Project test entry not found")) "Language service diagnostics must report missing test entry files."
  Assert-True ($service.Contains("Working directory not found")) "Language service diagnostics must report missing working directories."
  Assert-True ($service.Contains("Import path not found")) "Language service diagnostics must report missing import paths."
  Assert-True ($service.Contains("Duplicate import alias")) "Language service diagnostics must report duplicate import aliases."
  Assert-True ($main.Contains("ID_RESULT_LIST")) "Clickable result panel is missing."
  Assert-True ($main.Contains("_open_result_selection")) "Result panel double-click handler is missing."
  Assert-True ($main.Contains("_goto_line_col")) "Result navigation must jump to line and column."
  Assert-True ($main.Contains("result_cols")) "Result navigation must preserve diagnostic columns."
  Assert-True ($main.Contains("_show_result_panel")) "Result panel renderer is missing."
  Assert-True ($main.Contains("_show_workspace_health")) "Workspace health renderer is missing."
  Assert-True ($main.Contains("lang_service.workspace_health_lines")) "Workspace health must use the language service facade."
  Assert-True ($service.Contains('"Status: " + health_status')) "Workspace health must report a compact status."
  Assert-True ($service.Contains('"Tests: " + test_count')) "Workspace health must report discovered test count."
  Assert-True ($service.Contains('"Inspections: " + inspection_count')) "Workspace health must report code inspection count."
  Assert-True ($service.Contains('"Errors: " + error_count')) "Workspace health must report error count."
  Assert-True ($service.Contains('"Warnings: " + warning_count')) "Workspace health must report warning count."
  Assert-True ($service.Contains('"Info: " + info_count')) "Workspace health must report info count."
  Assert-True ($main.Contains("_show_todos")) "TODO renderer is missing."
  Assert-True ($main.Contains("lang_service.todo_items")) "TODO renderer must use the language service facade."
  Assert-True ($main.Contains('"TODOs (" + todo_count + " TODO, " + fixme_count + " FIXME)"')) "TODO renderer title must summarize TODO and FIXME counts."
  Assert-True ($main.Contains("_show_test_explorer")) "Test Explorer renderer is missing."
  Assert-True ($main.Contains("lang_service.test_items")) "Test Explorer must use the language service facade."
  Assert-True ($main.Contains('"Test Explorer (" + configured_count + " configured, " + discovered_count + " discovered, " + missing_count + " missing)"')) "Test Explorer title must summarize configured, discovered, and missing tests."
  Assert-True ($main.Contains("_show_related_tests")) "Related Tests renderer is missing."
  Assert-True ($main.Contains("lang_service.related_test_items")) "Related Tests must use the language service facade."
  Assert-True ($main.Contains('" (" + related_file_count + " files, " + related_symbol_count + " symbols)"')) "Related Tests title must summarize related files and symbols."
  Assert-True ($service.Contains("related_test_file")) "Language service related test file picker is missing."
  Assert-True ($service.Contains("_file_stem")) "Language service related tests must support naming-convention matching."
  Assert-True ($service.Contains('current_stem + "_test"')) "Related Tests must match foo.ml to foo_test.ml."
  Assert-True ($main.Contains("_show_import_graph")) "Import Graph renderer is missing."
  Assert-True ($main.Contains("lang_service.import_items")) "Import Graph must use the language service facade."
  Assert-True ($main.Contains('"Import Graph (" + resolved_import_count + " resolved, " + unresolved_import_count + " unresolved)"')) "Import Graph title must summarize resolved and unresolved imports."
  Assert-True ($main.Contains("_show_call_hierarchy")) "Call Hierarchy renderer is missing."
  Assert-True ($main.Contains("lang_service.call_hierarchy_items")) "Call Hierarchy must use the language service facade."
  Assert-True ($main.Contains('" (" + call_definition_count + " definitions, " + call_reference_count + " references)"')) "Call Hierarchy title must summarize definitions and references."
  Assert-True ($main.Contains("_show_symbol_info")) "Symbol Info renderer is missing."
  Assert-True ($main.Contains("lang_service.symbol_info")) "Symbol Info must use the language service facade."
  Assert-True ($main.Contains("_show_code_inspections")) "Code Inspections renderer is missing."
  Assert-True ($main.Contains("lang_service.code_inspection_items")) "Code Inspections must use the language service facade."
  Assert-True ($main.Contains("inspection_error_count")) "Code Inspections title must summarize error count."
  Assert-True ($main.Contains('"Code Inspections (" + inspection_error_count + " errors, " + inspection_warning_count + " warnings, " + inspection_info_count + " info)"')) "Code Inspections title must summarize severity counts."
  Assert-True ($service.Contains("_import_alias_used")) "Code inspections must detect unused import aliases."
  Assert-True ($service.Contains("Unused import alias")) "Unused import alias inspection message is missing."
  Assert-True ($service.Contains("_add_duplicate_declaration_inspections")) "Code inspections must detect duplicate declarations."
  Assert-True ($service.Contains('msg_duplicate = "Duplicate " + decl.kind')) "Duplicate declaration inspection message is missing."
  Assert-True ($main.Contains("_show_project_index")) "Project index result renderer is missing."
  Assert-True ($main.Contains("_show_project_symbols")) "Project symbols result renderer is missing."
  Assert-True ($main.Contains("_show_project_symbols_query")) "Project symbol query renderer is missing."
  Assert-True ($main.Contains("_open_goto_symbol_window")) "Go to symbol dialog is missing."
  Assert-True ($main.Contains("ID_SYMBOL_SEARCH_TEXT_EDIT")) "Go to symbol dialog edit control is missing."
  Assert-True ($main.Contains("lang_service.symbol_items")) "Project symbols must use the language service facade."
  Assert-True ($service.Contains("_query_score")) "Language service ranked query scoring is missing."
  Assert-True ($service.Contains("_is_query_subsequence")) "Language service fuzzy query matching is missing."
  Assert-True ($main.Contains("_find_references")) "Find references renderer is missing."
  Assert-True ($main.Contains("lang_service.references")) "Find references must use the language service facade."
  Assert-True ($main.Contains('"References: " + word + " (" + reference_count + " matches)"')) "Find References title must summarize match count."
  Assert-True ($main.Contains("Shift+F12")) "Find references shortcut text is missing."
  Assert-True ($main.Contains("shift and _key_pressed(st, win.VK_F12)")) "Shift+F12 hotkey wiring is missing."
  Assert-True ($main.Contains("Ctrl+T")) "Go to symbol shortcut text is missing."
  Assert-True ($main.Contains("ctrl and _key_pressed(st, win.VK_T)")) "Ctrl+T hotkey wiring is missing."
  Assert-True ($main.Contains("ID_EDIT_FIND")) "Find command is missing."
  Assert-True ($main.Contains("ID_EDIT_FIND_NEXT")) "Find next command is missing."
  Assert-True ($main.Contains("ID_EDIT_SELECT_ALL")) "Select All command is missing."
  Assert-True ($main.Contains('Select &All\tCtrl+A')) "Select All menu item is missing."
  Assert-True ($main.Contains("_edit_select_all")) "Select All handler is missing."
  Assert-True ($main.Contains("ctrl and win.msg_hwnd(msg) == st.editor and key == win.VK_A")) "Ctrl+A Select All editor hotkey is missing."
  Assert-True ($main.Contains("ctrl and win.msg_hwnd(msg) == st.editor and key == win.VK_V")) "Ctrl+V editor paste hotkey is missing."
  Assert-True (-not $main.Contains("if ctrl and _key_pressed(st, win.VK_V) then return _edit_paste(st) end if")) "Ctrl+V must not also be handled by polling hotkeys."
  Assert-True ($commands.Contains("Edit: Select All")) "Command palette must expose Select All."
  Assert-True ($win32.Contains("VK_A")) "A key constant is missing."
  Assert-True ($main.Contains("ID_EDIT_RENAME_SYMBOL")) "Rename Symbol command is missing."
  Assert-True ($main.Contains('Rename &Symbol...\tF2')) "Rename Symbol menu item is missing."
  $refactor = Get-Content -LiteralPath (Join-Path $Root "src\ui\refactor.ml") -Raw
  foreach ($mode in @("rename", "function", "variable", "imports")) {
    Assert-True ($main.Contains('_refactor(st, "' + $mode + '")')) "Missing refactoring command for $mode."
  }
  Assert-True ($refactor.Contains("function show(st, mode)") -and $refactor.Contains("function propose(")) "Missing compiler refactoring preview."
  Assert-True ($refactor.Contains("Apply to tabs") -and $refactor.Contains("name == snapshot")) "Refactoring must confirm the preview for the current name."
  Assert-True ($main.Contains("_stage_edits(st, response[2], response[1], true)")) "Rename must use undoable buffer updates."
  Assert-True ($main.Contains("st.open_texts[index] != patch[1]") -and $main.Contains("len(st.open_files) + needed > MAX_TABS")) "Guard stale edits and tab limits."
  Assert-True (-not $main.Contains("lang_service.apply_rename(")) "The IDE must not perform an unchecked disk rename."
  foreach ($cmd in @("DEBUG_OVER","DEBUG_OUT","DEBUG_INSPECT","DEBUG_CONDITION","EXTRACT_VARIABLE","EXTRACT_FUNCTION","ORGANIZE_IMPORTS","NEW_FORM")) {
    Assert-True ($main.Contains("if id == ID_$cmd then")) "Command dispatch missing for $cmd."
  }
  Assert-True ($main.Contains("gui_build.prepare(") -and $main.Contains("gui_build.compile_project(")) "Missing form build integration."
  Assert-True ($service.Contains("rename_preview_items")) "Language service rename preview is missing."
  Assert-True ($service.Contains("apply_rename")) "Language service rename apply is missing."
  Assert-True ($service.Contains("_replace_word_in_line")) "Rename apply must replace whole words by line."
  Assert-True ($win32.Contains("VK_F2")) "F2 key constant is missing."
  Assert-True ($main.Contains("win.VK_F2")) "F2 Rename Symbol hotkey wiring is missing."
  Assert-True ($main.Contains("ID_COMMAND_PALETTE")) "Command palette command is missing."
  Assert-True ($main.Contains('Command &Palette...\tCtrl+Shift+P')) "Command palette menu item is missing."
  Assert-True ($main.Contains('import "ui/commands.ml" as commands')) "Command palette metadata module import is missing."
  Assert-True ($main.Contains("_open_command_palette")) "Command palette window is missing."
  Assert-True ($main.Contains("_command_palette_ids")) "Command palette ID registry is missing."
  Assert-True ($main.Contains("commands.labels()")) "Command palette label registry module call is missing."
  Assert-True ($main.Contains("commands.search_texts()")) "Command palette search registry module call is missing."
  Assert-True ($main.Contains("commands.ranked_indices")) "Command palette filtered list must use ranked match results."
  Assert-True ($main.Contains("commands.pick")) "Command palette selection helper module call is missing."
  Assert-True ($main.Contains("_refresh_command_palette_list")) "Command palette filtered list refresh helper is missing."
  Assert-True ($main.Contains("_selected_command_palette_id")) "Command palette filtered selection helper is missing."
  Assert-True ($main.Contains("_move_command_palette_selection")) "Command palette keyboard selection helper is missing."
  Assert-True ($main.Contains("_set_command_palette_selection")) "Command palette direct selection helper is missing."
  Assert-True ($main.Contains("key == win.VK_DOWN")) "Command palette must support Down-arrow selection."
  Assert-True ($main.Contains("key == win.VK_UP")) "Command palette must support Up-arrow selection."
  Assert-True ($main.Contains("key == win.VK_NEXT")) "Command palette must support PageDown selection."
  Assert-True ($main.Contains("key == win.VK_PRIOR")) "Command palette must support PageUp selection."
  Assert-True ($main.Contains("key == win.VK_HOME")) "Command palette must support Home selection."
  Assert-True ($main.Contains("key == win.VK_END")) "Command palette must support End selection."
  Assert-True ($main.Contains("cid == ID_COMMAND_SEARCH_TEXT_EDIT and notify == win.EN_CHANGE")) "Command palette must refresh on search text changes."
  Assert-True ($main.Contains("visible_ids = _refresh_command_palette_list")) "Command palette must keep filtered command IDs."
  Assert-True ($win32.Contains("EN_CHANGE")) "Edit change notification constant is missing."
  Assert-True ($main.Contains("_perform_palette_command")) "Command palette dispatch helper is missing."
  Assert-True ($main.Contains("return _perform_command(st, id)")) "Command palette must delegate to the normal command dispatcher."
  Assert-True ($commands.Contains("function labels")) "Command palette labels helper is missing."
  Assert-True ($commands.Contains("function search_texts")) "Command palette search helper is missing."
  Assert-True ($commands.Contains("function match_score")) "Command palette match score helper is missing."
  Assert-True ($commands.Contains("function ranked_indices")) "Command palette ranked indices helper is missing."
  Assert-True ($commands.Contains("function pick")) "Command palette pick helper is missing."
  Assert-True (Test-Path -LiteralPath (Join-Path $Root "tests\commands_test.ml")) "Command palette regression test is missing."
  Assert-True ($commands.Contains("File: Quick Open File")) "Command palette must expose Quick Open."
  Assert-True ($commands.Contains("Edit: Undo")) "Command palette must expose Undo."
  Assert-True ($commands.Contains("Edit: Redo")) "Command palette must expose Redo."
  Assert-True ($commands.Contains("Edit: Cut")) "Command palette must expose Cut."
  Assert-True ($commands.Contains("Edit: Copy")) "Command palette must expose Copy."
  Assert-True ($commands.Contains("Edit: Paste")) "Command palette must expose Paste."
  Assert-True ($main.Contains("if id == ID_EDIT_UNDO then return _edit_undo(st) end if")) "Command palette must dispatch Undo."
  Assert-True ($main.Contains("if id == ID_EDIT_REDO then return _edit_redo(st) end if")) "Command palette must dispatch Redo."
  Assert-True ($main.Contains("if id == ID_EDIT_CUT then return _edit_cut(st) end if")) "Command palette must dispatch Cut."
  Assert-True ($main.Contains("if id == ID_EDIT_COPY then return _edit_copy(st) end if")) "Command palette must dispatch Copy."
  Assert-True ($main.Contains("if id == ID_EDIT_PASTE then return _edit_paste(st) end if")) "Command palette must dispatch Paste."
  Assert-True ($commands.Contains("Edit: Rename Symbol Preview")) "Command palette must expose Rename Symbol."
  Assert-True ($commands.Contains("Navigation: Workspace Health")) "Command palette must expose workspace health."
  Assert-True ($commands.Contains("Navigation: TODOs")) "Command palette must expose TODOs."
  Assert-True ($commands.Contains("Navigation: Test Explorer")) "Command palette must expose Test Explorer."
  Assert-True ($commands.Contains("Navigation: Related Tests")) "Command palette must expose Related Tests."
  Assert-True ($commands.Contains("Navigation: Import Graph")) "Command palette must expose Import Graph."
  Assert-True ($commands.Contains("Navigation: Call Hierarchy")) "Command palette must expose Call Hierarchy."
  Assert-True ($commands.Contains("Navigation: Symbol Info")) "Command palette must expose Symbol Info."
  Assert-True ($commands.Contains("Navigation: Code Inspections")) "Command palette must expose Code Inspections."
  Assert-True ($commands.Contains("Output: Copy")) "Command palette must expose log copy."
  Assert-True ($commands.Contains("Output: Select All")) "Command palette must expose log select all."
  Assert-True ($commands.Contains("Output: Clear")) "Command palette must expose log clear."
  Assert-True ($commands.Contains("Configuration: Toggle Keep-going")) "Command palette must expose Keep-going toggle."
  Assert-True ($commands.Contains("Configuration: Toggle Max Errors")) "Command palette must expose Max Errors toggle."
  Assert-True ($commands.Contains("Configuration: Toggle Subsystem")) "Command palette must expose Subsystem toggle."
  Assert-True ($main.Contains("if id == ID_CTX_LOG_COPY then return _log_copy(st) end if")) "Command palette must dispatch log copy."
  Assert-True ($main.Contains("if id == ID_CTX_LOG_SELECT_ALL then return _log_select_all(st) end if")) "Command palette must dispatch log select all."
  Assert-True ($main.Contains("if id == ID_CTX_LOG_CLEAR then return _log_clear(st) end if")) "Command palette must dispatch log clear."
  Assert-True ($main.Contains("if id == ID_CONFIG_TOGGLE_KEEP_GOING then return _toggle_keep_going(st) end if")) "Command palette must dispatch Keep-going toggle."
  Assert-True ($main.Contains("if id == ID_CONFIG_TOGGLE_MAX_ERRORS then return _toggle_max_errors(st) end if")) "Command palette must dispatch Max Errors toggle."
  Assert-True ($main.Contains("if id == ID_CONFIG_TOGGLE_SUBSYSTEM then return _toggle_subsystem(st) end if")) "Command palette must dispatch Subsystem toggle."
  Assert-True ($main.Contains("ctrl and shift and _key_pressed(st, win.VK_P)")) "Ctrl+Shift+P hotkey wiring is missing."
  Assert-True ($main.Contains("ctrl and _key_pressed(st, win.VK_P)")) "Ctrl+P Quick Open hotkey wiring is missing."
  Assert-True ($main.Contains("ID_EDIT_COMPLETE")) "Autocomplete command is missing."
  Assert-True ($main.Contains("ID_AUTOCOMPLETE_LIST")) "Autocomplete popup list is missing."
  Assert-True ($main.Contains("lang_service.completion_items_for_source(snapshot, prefix, display_text, sel[0], 24, project_model.is_modern(st.current_file))")) "Autocomplete must use contextual language service completion items."
  Assert-True ($main.Contains("_accept_autocomplete")) "Autocomplete accept handler is missing."
  Assert-True ($main.Contains("_completion_display_text")) "Autocomplete popup must render rich completion display text."
  Assert-True ($main.Contains("_project_relative_path(st, item.file)")) "Autocomplete popup must show symbol source locations."
  Assert-True ($main.Contains("_completion_insert_text")) "Autocomplete insert helper is missing."
  Assert-True ($main.Contains("item.insert_text")) "Autocomplete insert helper must use rich completion insert text."
  Assert-True ($main.Contains("_select_completion_prefix")) "Autocomplete fuzzy prefix selection helper is missing."
  Assert-True ($main.Contains("win.edit_setsel(editor, sel[0] - len(prefix), sel[0])")) "Autocomplete must replace fuzzy prefixes before inserting a selected item."
  Assert-True ($service.Contains("CompletionItem")) "Language service completion item struct is missing."
  Assert-True ($service.Contains("completion_items")) "Language service rich completion items are missing."
  Assert-True ($service.Contains("_query_score(label, prefix)")) "Language service completion must use query scoring."
  Assert-True ($main.Contains("ID_CTX_TREE_NEW_TEST")) "Tree new test-file context command is missing."
  Assert-True ($main.Contains("ID_CTX_TREE_RENAME")) "Tree rename context command is missing."
  Assert-True ($main.Contains("ID_CTX_TREE_DELETE")) "Tree delete context command is missing."
  Assert-True ($main.Contains("_new_tree_test_file")) "Tree test-file template action is missing."
  Assert-True ($main.Contains("_rename_tree_item")) "Tree rename action is missing."
  Assert-True ($main.Contains("_delete_tree_item")) "Tree delete action is missing."
  Assert-True ($main.Contains("ID_NEW_PROJECT_NAME_EDIT")) "New project dialog wiring is missing."
  Assert-True ($main.Contains("_normalize_project_kind")) "New project type normalization is missing."
  Assert-True ($main.Contains('"choice", ID_NEW_PROJECT_KIND')) "New project type must use a dropdown combo box."
  $win32 = Get-Content -LiteralPath (Join-Path $Root "src\platform\win32.ml") -Raw
  Assert-True ($desktop.Contains("gui.ComboBox.create")) "MiniGui combo boxes are missing."
  Assert-True ($win32.Contains("VK_F12")) "F12 key support is missing."
  Assert-True ($win32.Contains("VK_P")) "P key support is missing."
  Assert-True ($win32.Contains("VK_T")) "Ctrl+T key support is missing."
  Assert-True ($win32.Contains("VK_F3")) "F3 key support is missing."
  Assert-True ($win32.Contains("NM_RCLICK")) "Tree right-click notification support is missing."
  Assert-True ($win32.Contains("SetForegroundWindow")) "Popup menus should foreground the owner window."
  Assert-True ($win32.Contains("EM_SETBKGNDCOLOR")) "RichEdit background color support is missing."
  Assert-True ($win32.Contains("TVM_SETBKCOLOR")) "Tree theme color support is missing."
  Assert-True ($win32.Contains("DwmSetWindowAttribute")) "Window dark title bar support is missing."
  Assert-True ($win32.Contains("SetWindowTheme")) "Common-control theme support is missing."
  Assert-True ($main.Contains("_handle_context_menu_at_force")) "Forced context menu handler is missing."
  Assert-True ($main.Contains("_select_tree_item_at")) "Tree context selection helper is missing."
  Assert-True ($main.Contains("WM_RBUTTONDOWN")) "Tree right-button down handling is missing."
  Assert-True ($main.Contains("CONTEXT_FORCE_DUP_MS")) "Tree context menu duplicate guard is missing."
  Assert-True ($main.Contains("ID_HELP_LANGUAGE")) "Help language reference menu is missing."
  Assert-True ($main.Contains("ID_HELP_LANGUAGE_SEARCH")) "Help search menu is missing."
  Assert-True ($main.Contains("_language_help_path")) "Language help path resolver is missing."
  Assert-True ($main.Contains("_search_language_help")) "Language help search is missing."
  Assert-True ($main.Contains('import "help/language.ml" as help_lang')) "Language help module import is missing."
  $helpModule = Get-Content -LiteralPath (Join-Path $Root "src\help\language.ml") -Raw
  Assert-True ($helpModule.Contains('MiniLangCompilerML\\README.md')) "Language help must use the self-hosted compiler README."
  Assert-True ($helpModule.Contains("search_document")) "Language help search document builder is missing."
  Assert-True ($main.Contains('miniide://MiniLang Language Reference.md')) "Language help must open in an editor tab."
  Assert-True ($main.Contains('miniide://MiniLang Help Search.md')) "Language help search must open in an editor tab."
  Assert-True ($main.Contains('import "ui/markdown.ml" as markdown')) "Markdown UI module import is missing."
  $markdown = Get-Content -LiteralPath (Join-Path $Root "src\ui\markdown.ml") -Raw
  Assert-True ($markdown.Contains("_render_markdown_document")) "Markdown tabs must render Markdown to document text."
  Assert-True ($markdown.Contains("_apply_rendered_markdown_styles")) "Rendered Markdown tabs must apply document styles."
  Assert-True ($markdown.Contains("MarkdownLink")) "Rendered Markdown tabs must track clickable links."
  Assert-True ($markdown.Contains("_jump_to_markdown_anchor")) "Markdown links must jump to rendered anchors."
  Assert-True ($markdown.Contains("edit_scroll_lines(st.editor, 0, delta)")) "Markdown anchor jumps must place the target line at the top."
  Assert-True ($markdown.Contains("target_line = win.edit_line_from_char(st.editor, pos)")) "Markdown anchor jumps must use rendered display lines."
  Assert-True ($markdown.Contains("_md_add_line_style(styles, start_pos, end_pos, kind)")) "Markdown block styles must use character ranges, not drifting line numbers."
  Assert-True (-not $markdown.Contains("_md_wrap_cut")) "Markdown renderer must not split raw Markdown before inline parsing."
  Assert-True (-not $markdown.Contains("_md_append_wrapped_inline")) "Markdown renderer must not wrap raw Markdown before inline parsing."
  Assert-True ($markdown.Contains("inner_result = _md_inline")) "Markdown inline styles must parse nested formatting recursively."
  Assert-True ($markdown.Contains("_md_normalize_display_chars")) "Markdown renderer must normalize non-ASCII display text before computing style ranges."
  Assert-True ($markdown.Contains("b[0] < 128")) "Markdown renderer must keep RichEdit style offsets ASCII-safe."
  Assert-True ($markdown.Contains("function empty_doc")) "Markdown module must expose a non-void cache sentinel."
  Assert-True (-not $markdown.Contains("open_markdown_docs[idx] = void")) "Markdown cache clearing must not assign void through an array index."
  Assert-True (-not $main.Contains("open_markdown_docs = st.open_markdown_docs + [void]")) "Markdown tab creation must not store void cache entries."
  Assert-True ($markdown.Contains('if kind == "strong" or kind == "em" then color = -1 end if')) "Nested strong/emphasis must not overwrite inner link colors."
  Assert-True ($markdown.Contains("_md_add_code_spans")) "Markdown fenced MiniLang code blocks must be syntax highlighted."
  Assert-True ($markdown.Contains("if len(segments) <= 0 then return spans end if")) "Markdown code highlighting must tolerate blank code lines."
  Assert-True ($markdown.Contains("win.rich_set_format(st.editor, style.start_pos, style.end_pos")) "Markdown block styles must use RichEdit's native character positions."
  Assert-True ($markdown.Contains("win.rich_set_format(st.editor, span.start_pos, span.end_pos")) "Markdown inline styles must use RichEdit's native character positions."
  Assert-True (-not $markdown.Contains("_md_display_pos(doc.text")) "Markdown styles must not over-shift ranges for CRLF."
  Assert-True ($main.Contains('import "ui/theme.ml" as theme')) "Theme module import is missing."
  Assert-True ($main.Contains('import "lang/index.ml" as lang_index')) "Project index module import is missing."
  Assert-True ($main.Contains('import "lang/service.ml" as lang_service')) "Language service module import is missing."
  $theme = Get-Content -LiteralPath (Join-Path $Root "src\ui\theme.ml") -Raw
  Assert-True ($theme.Contains("function syntax_color")) "Theme module must provide syntax colors."
  Assert-True ($markdown.Contains('import "ui/theme.ml" as theme')) "Markdown module must use shared theme colors."
  Assert-True ($main.Contains("open_markdown_docs")) "Rendered Markdown documents must be cached per tab."
  Assert-True ($main.Contains("function _is_generated_editor_path")) "Generated Markdown/read-only tabs must be guarded from source dirty tracking."
  Assert-True ($main.Contains("function _refresh_active_markdown_view")) "Theme changes must immediately reapply Markdown formatting."
  Assert-True ($main.Contains("function _write_markdown_active_editor")) "Markdown tab switches must reuse cached RichEdit views."
  Assert-True ($main.Contains("open_markdown_views")) "Markdown tabs must cache their rendered RichEdit views."
  Assert-True ($main.Contains("open_markdown_view_themes")) "Markdown view caches must be invalidated when the theme changes."
  Assert-True ($main.Contains("st.editor = st.code_editor")) "The source editor handle must be restored after leaving cached Markdown views."
  Assert-True ($main.Contains("if _active_is_markdown(st) then st = _refresh_active_markdown_view(st, true) end if")) "Theme changes must re-render active Markdown tabs."
  Assert-True ($main.Contains("_is_generated_editor_path(st.open_files[st.active_tab])")) "Markdown/read-only tabs must not become dirty from rendered RichEdit content."
  Assert-True ($win32.Contains("edit_char_from_pos")) "RichEdit character hit-testing is missing."
  Assert-True ($win32.Contains("EM_LINESCROLL")) "RichEdit line scrolling support is missing."
  Assert-True ($win32.Contains("if color >= 0 then mask = mask | CFM_COLOR end if")) "RichEdit formatting must support style-only spans without overwriting colors."
  Assert-True ($build.Contains("CREATE_NO_WINDOW")) "Build process must be hidden."
  Assert-True ($build.Contains("CreateProcessW")) "Build service must use CreateProcessW."
  Assert-True ($build.Contains("TerminateProcess")) "Build stop must use TerminateProcess."
  Assert-True ($build.Contains("stop_job")) "Build stop job function is missing."
  Assert-True ($build.Contains("clean_project")) "Clean project function is missing."
  Assert-True ($build.Contains("extra_args")) "Build service extraArgs wiring is missing."
  Assert-True ($build.Contains("start_run_output")) "Run output capture is missing."
  Assert-True ($build.Contains("start_test_compile_with_options")) "Test build wiring is missing."
  Assert-True ($build.Contains("start_test_file_compile_with_options")) "Current test-file build wiring is missing."
  Assert-True ($build.Contains("_test_compile_paths_for_entry")) "Current test-file build must support a test entry override."
  Assert-True ($build.Contains("needs_recompile")) "Run auto-recompile check is missing."
  Assert-True ($build.Contains(" pos=")) "Diagnostic parser must handle compiler pos= locations."
  Assert-True ($build.Contains("_line_col_from_pos")) "Diagnostic parser must map pos= offsets to line/column."
  Assert-True ($build.Contains("_parse_diag_loc")) "Diagnostic parser must support multiple location formats."

  $templates = Get-Content -LiteralPath (Join-Path $Root "src\project\templates.ml") -Raw
  $projectModule = Get-Content -LiteralPath (Join-Path $Root "src\project\project.ml") -Raw
  Assert-True ($templates.Contains("create_standard_project")) "Standard project template module is missing."
  Assert-True ($templates.Contains("tests\\main_test.ml")) "Standard project template must include a test entry."
  Assert-True ($projectModule.Contains("if fs.isDir(path) then return load_project(path) end if")) "Project loader must accept a project directory in load_project_file."
  Assert-True ($projectModule.Contains("try(fs.readAllText(path))")) "Project loader must not crash on unreadable project paths."
  Assert-True ($main.Contains("created = try(templates.create_standard_project")) "New Project must catch template errors and keep the dialog open."
  Assert-True ($main.Contains("Please choose another project name.")) "New Project duplicate-name error must tell the user how to recover."

  $help = Get-Content -LiteralPath (Join-Path $Workspace "MiniLangCompilerML\README.md") -Raw
  foreach ($anchor in @("## Quick start with a release package", "## Build the compiler from source", "## Language and compiler features", "## Compile a project", "## Documentation and development")) {
    Assert-True ($help.Contains($anchor)) "Language reference README anchor missing: $anchor"
  }
  foreach ($term in @("function", "extern", "array", "try", "package")) {
    Assert-True ($help -match [regex]::Escape($term)) "Language reference README lacks expected term: $term"
  }
}

# Compile MiniIDE into a temporary executable for test isolation.
function Test-CompileMiniIde {
  $runId = [guid]::NewGuid().ToString("N").Substring(0, 8)
  $candidates = @("MiniIDE_wtest_${runId}_1.exe", "MiniIDE_wtest_${runId}_2.exe", "MiniIDE_wtest_${runId}_3.exe")
  $lastError = ""
  foreach ($candidate in $candidates) {
    $out = Join-Path $Root ("build\" + $candidate)
    $outArg = ".\build\$candidate"
    $objDir = Join-Path $Root ("build\tmp\" + [System.IO.Path]::GetFileNameWithoutExtension($candidate))
    if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
    Remove-BuildTmpDir $objDir
    $args = @(
      ".\src\main.ml",
      $outArg,
      "-I", ".\src", "-I", $MiniGuiRoot,
      "-I", $CompilerInclude,
      "--keep-going", "--max-errors", "160", "--subsystem", "windows"
    )
    try {
      $log = Invoke-Checked $Compiler $args $Root
      Assert-True (Test-Path -LiteralPath $out) "MiniIDE test build did not create $out"
      Assert-True ($log -match "OK: wrote") "Compiler output did not report success."
    }
    catch {
      $lastError = $_.Exception.Message
      continue
    }

    $script:CompiledMiniIdeExe = $out
    return
  }
  throw "MiniIDE test executable could not be compiled after multiple attempts. $lastError"
}

# Compile and run focused command palette regression tests.
function Test-DiagnosticLogging {
  $out = Join-Path $Root "build\logging_test.exe"
  $args = @(".\tests\logging_test.ml", ".\build\logging_test.exe", "-I", ".\src", "-I", $CompilerInclude, "--subsystem", "console")
  Invoke-Checked $Compiler $args $Root | Out-Null
  $fixture = Join-Path $TempRoot "logging"
  New-Item -ItemType Directory -Force -Path $fixture | Out-Null
  & $out $fixture
  Assert-True ($LASTEXITCODE -eq 0) "Diagnostic logging test failed."
}

# Compile and run focused command palette regression tests.
function Test-CommandPalette {
  $out = Join-Path $Root "build\commands_test.exe"
  if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
  $args = @(
    ".\tests\commands_test.ml",
    ".\build\commands_test.exe",
    "-I", ".\src",
    "-I", $CompilerInclude,
    "--keep-going", "--max-errors", "80", "--subsystem", "console"
  )
  Invoke-Checked $Compiler $args $Root | Out-Null
  & $out
  $exit = $LASTEXITCODE
  Assert-True ($exit -eq 0) "Command palette regression test failed."
}

# Check current MiniLang keywords and indexed class, method, field, and variable declarations.
function Test-Symbols {
  $out = Join-Path $Root "build\symbols_test.exe"
  $args = @(
    ".\tests\symbols_test.ml",
    ".\build\symbols_test.exe",
    "-I", ".\src",
    "-I", $CompilerInclude,
    "--subsystem", "console"
  )
  Invoke-Checked $Compiler $args $Root | Out-Null
  & $out
  Assert-True ($LASTEXITCODE -eq 0) "MiniLang symbol and syntax tests failed."
}

# Check compiler release ordering and selection from the workspace.
function Test-CompilerDiscovery {
  $out = Join-Path $Root "build\compiler_test.exe"
  $args = @(
    ".\tests\compiler_test.ml",
    ".\build\compiler_test.exe",
    "-I", ".\src",
    "-I", $CompilerInclude,
    "--subsystem", "console"
  )
  Invoke-Checked $Compiler $args $Root | Out-Null
  & $out
  Assert-True ($LASTEXITCODE -eq 0) "Compiler discovery tests failed."
}

# Generate a real catalog page from a manifest and assert its asset preview links.
function Test-MiniPixelsCatalog {
  $fixture = Join-Path $TempRoot "catalog"
  $assets = Join-Path $fixture "assets"
  New-Item -ItemType Directory -Force -Path $assets | Out-Null
  $png = [Convert]::FromBase64String("iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP438DwHwAGgAJ/zxIJ8QAAAABJRU5ErkJggg==")
  [IO.File]::WriteAllBytes((Join-Path $assets "player.png"), $png)
  [IO.File]::WriteAllText((Join-Path $assets "strings.json"), '{"hello":"Hello"}')
  New-Item -ItemType Directory -Force -Path (Join-Path $fixture "src") | Out-Null
  [IO.File]::WriteAllText((Join-Path $fixture "src/main.ml"), "function main()`n  return 0`nend function`n")
  @{ name = "CatalogTest"; main = "src/main.ml"; window = @{ title = "Catalog"; width = 320; height = 180; scale = 2 }; assets = @(
      @{ id = "player"; type = "image"; path = "assets/player.png"; sheet = @{ frameWidth = 1; frameHeight = 1 } },
      @{ id = "badge"; type = "procedural"; kind = "checker"; width = 4; height = 4 },
      @{ id = "strings"; type = "text"; path = "assets/strings.json" }
    ) } |
    ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $fixture "minipixels.json") -Encoding UTF8
  New-Item -ItemType Directory -Force -Path (Join-Path $fixture "build") | Out-Null
  @{ container = @(@{ id = "player"; storedBytes = 12; codec = "deflate" }); totals = @{ sourceBytes = $png.Length; containerBytes = 12 } } |
    ConvertTo-Json -Depth 5 | Set-Content -LiteralPath (Join-Path $fixture "build\asset-report.json") -Encoding UTF8
  $out = Join-Path $fixture "build\catalog"
  & (Join-Path $Root "build\miniide_pixels.exe") catalog (Join-Path $fixture "minipixels.json") $out | Out-Null
  Assert-True ($LASTEXITCODE -eq 0) "MiniPixels catalog generator failed."
  $md = Get-Content -LiteralPath (Join-Path $out "Catalog.md") -Raw
  $html = Get-Content -LiteralPath (Join-Path $out "index.html") -Raw
  $native = Get-Content -LiteralPath (Join-Path $out "Catalog.tsv") -Raw
  Assert-True ($md.Contains('stored 12 bytes, codec deflate')) "Catalog does not show packed asset details."
  Assert-True ($native.Contains("player`timage`t") -and $native.Contains("badge`tprocedural`t")) "Native asset catalog is incomplete."
  Assert-True ($native.Contains("player / frame 0`tframe`t") -and (Test-Path -LiteralPath (Join-Path $out 'previews\player-frame-000.png'))) "Sprite frame preview is missing."
  Assert-True ($html.Contains('<img') -and $html.Contains('player.png')) "Catalog does not show an image preview."
  Assert-True ((Test-Path -LiteralPath (Join-Path $out 'previews\badge.png')) -and $html.Contains('badge.png')) "Catalog does not render a procedural preview."
  Assert-True ($html.Contains('Hello') -and $html.Contains('<pre>')) "Catalog does not show a text preview."
  $previewExe = Join-Path $Root "build\asset_preview_test.exe"
  $previewArgs = @(".\tests\asset_preview_test.ml", ".\build\asset_preview_test.exe", "-I", ".\src", "-I", $MiniGuiRoot, "-I", $CompilerInclude, "--subsystem", "console")
  Invoke-Checked $Compiler $previewArgs $Root | Out-Null
  & $previewExe (Join-Path $out "Catalog.tsv") (Join-Path $assets "player.png")
  Assert-True ($LASTEXITCODE -eq 0) "Native image preview or catalog parsing failed."

  # A separate output folder ensures the source previews cannot mask a failed decode.
  $adapter = Join-Path $Root "build\miniide_pixels.exe"
  $manifest = Join-Path $fixture "minipixels.json"
  $packed = Join-Path $fixture "build\packed-catalog"
  & $adapter pack $manifest | Out-Null
  Assert-True ($LASTEXITCODE -eq 0) "MiniPixels pack failed."
  & $adapter catalog $manifest $packed | Out-Null
  Assert-True ($LASTEXITCODE -eq 0) "MiniPixels packed previews failed."
  $rows = Get-Content -LiteralPath (Join-Path $packed "Catalog.tsv") -Raw
  Assert-True ($rows.Contains("player / packed frame 0`tframe`t") -and $rows.Contains("badge / packed`tprocedural`t")) "Packed previews are missing."
  foreach ($name in 'player-packed-frame-000.png', 'badge-packed.png') {
    $image = Join-Path $packed "previews\$name"
    Assert-True ((Get-Item -LiteralPath $image).Length -gt 8) "Empty packed image $name."
  }
  $decoded = [IO.File]::ReadAllText((Join-Path $packed "previews\strings-packed.json"))
  Assert-True ($decoded -eq '{"hello":"Hello"}') "Packed JSON did not round-trip."

  $pixels = $env:MINIPIXELS_ROOT
  if (!$pixels) { $pixels = Join-Path $Workspace 'MiniPixels' }
  $sdkSources = Join-Path $pixels 'src'
  if (!(Test-Path -LiteralPath $sdkSources)) { return }
  $configuration = Get-Content -LiteralPath $manifest -Raw | ConvertFrom-Json -AsHashtable
  $configuration.assetProtection = @{enabled = $true}
  $configuration.assets += @{id = 'streamed'; type = 'audio'; path = 'assets/test.wav'}
  $wave = Join-Path $assets 'test.wav'
  $data = [byte[]]::new(340321)
  $data[262144] = 77
  [IO.File]::WriteAllBytes($wave,$data)
  $configuration | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $manifest -Encoding utf8
  $key = [Security.Cryptography.ECDsa]::Create([Security.Cryptography.ECCurve+NamedCurves]::nistP256)
  $prior = $env:MINIPIXELS_ASSET_SIGNING_KEY
  try {
    $env:MINIPIXELS_ASSET_SIGNING_KEY = $key.ExportPkcs8PrivateKeyPem()
    & $adapter pack $manifest
    Assert-True ($LASTEXITCODE -eq 0) "Protected MiniPixels pack failed."
    $hash = (Get-FileHash -LiteralPath (Join-Path $fixture 'build/assets.mpx')).Hash
    $env:MINIPIXELS_ASSET_SIGNING_KEY = 'invalid'
    & $adapter pack $manifest | Out-Null
    Assert-True ($LASTEXITCODE -ne 0) "Invalid signing key accepted."
    $configuration.assetProtection.enabled = 'true'
    $configuration | ConvertTo-Json -Depth 10 | Set-Content -LiteralPath $manifest -Encoding utf8
    & $adapter pack $manifest | Out-Null
    Assert-True ($LASTEXITCODE -ne 0) "Invalid protection settings produced a plaintext pack."
    Assert-True ((Get-FileHash -LiteralPath (Join-Path $fixture 'build/assets.mpx')).Hash -eq $hash) "Previous pack was replaced on failure."
  } finally {
    $env:MINIPIXELS_ASSET_SIGNING_KEY = $prior
    $key.Dispose()
  }
  $reader = Join-Path $Root 'build/protected_assets_test.exe'
  Invoke-Checked $Compiler @('tests/protected_assets_test.ml',$reader,'-I',$sdkSources,'-I',$CompilerInclude,'-I',(Join-Path $fixture 'build/generated')) $Root | Out-Null
  & $reader $wave
  Assert-True ($LASTEXITCODE -eq 0) "Generated MPX3 loader failed."
}

# Compile and run focused Markdown renderer regression tests.
function Test-MarkdownRenderer {
  $out = Join-Path $Root "build\markdown_test.exe"
  if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
  $args = @(
    ".\tests\markdown_test.ml",
    ".\build\markdown_test.exe",
    "-I", ".\src",
    "-I", $CompilerInclude,
    "--keep-going", "--max-errors", "80", "--subsystem", "console"
  )
  Invoke-Checked $Compiler $args $Root | Out-Null
  & $out
  $exit = $LASTEXITCODE
  Assert-True ($exit -eq 0) "Markdown renderer regression test failed."
}

# Compile and run focused project loader regression tests.
function Test-ProjectLoader {
  $fixture = Join-Path $Root "build\ProjectLoadDirTest"
  if (Test-Path -LiteralPath $fixture) {
    Remove-Item -LiteralPath $fixture -Recurse -Force
  }
  $out = Join-Path $Root "build\project_test.exe"
  if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
  $args = @(
    ".\tests\project_test.ml",
    ".\build\project_test.exe",
    "-I", ".\src",
    "-I", $CompilerInclude,
    "--keep-going", "--max-errors", "80", "--subsystem", "console"
  )
  Invoke-Checked $Compiler $args $Root | Out-Null
  & $out
  $exit = $LASTEXITCODE
  Assert-True ($exit -eq 0) "Project loader regression test failed."
}

# Compile and run focused project index regression tests.
function Test-ProjectIndex {
  $fixture = Join-Path $Root "build\IndexTestProject"
  if (Test-Path -LiteralPath $fixture) {
    Remove-Item -LiteralPath $fixture -Recurse -Force
  }
  $out = Join-Path $Root "build\index_test.exe"
  if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
  $args = @(
    ".\tests\index_test.ml",
    ".\build\index_test.exe",
    "-I", ".\src",
    "-I", $CompilerInclude,
    "--keep-going", "--max-errors", "80", "--subsystem", "console"
  )
  Invoke-Checked $Compiler $args $Root | Out-Null
  & $out
  $exit = $LASTEXITCODE
  Assert-True ($exit -eq 0) "Project index regression test failed."
}

# Compile and run focused language service regression tests.
function Test-LanguageService {
  $fixture = Join-Path $Root "build\ServiceTestProject"
  if (Test-Path -LiteralPath $fixture) {
    Remove-Item -LiteralPath $fixture -Recurse -Force
  }
  $out = Join-Path $Root "build\service_test.exe"
  if (Test-Path -LiteralPath $out) { Remove-Item -LiteralPath $out -Force }
  $args = @(
    ".\tests\service_test.ml",
    ".\build\service_test.exe",
    "-I", ".\src",
    "-I", $CompilerInclude,
    "--keep-going", "--max-errors", "80", "--subsystem", "console"
  )
  Invoke-Checked $Compiler $args $Root | Out-Null
  & $out
  $exit = $LASTEXITCODE
  Assert-True ($exit -eq 0) "Language service regression test failed."
}

# Create a small sample project used by the UI build smoke test.
function New-TestProject {
  $projectRoot = Join-Path $TempRoot "MiniIDE_Test_Project"
  New-CleanDir $projectRoot
  New-Item -ItemType Directory -Force -Path (Join-Path $projectRoot "src") | Out-Null
  New-Item -ItemType Directory -Force -Path (Join-Path $projectRoot "tests") | Out-Null
  @"
function main(args)
  print "hello from MiniIDE test"
  return 0
end function
"@ | Set-Content -LiteralPath (Join-Path $projectRoot "src\main.ml") -Encoding ASCII
  @"
function main(args)
  print "hello from MiniIDE tests"
  return 0
end function
"@ | Set-Content -LiteralPath (Join-Path $projectRoot "tests\main_test.ml") -Encoding ASCII
  @"
name=MiniIDE Test
type=console
entry=src\main.ml
output=build\hello.exe
testEntry=tests\main_test.ml
runArgs=
workingDir=.
importPath=$CompilerInclude
"@ | Set-Content -LiteralPath (Join-Path $projectRoot "MiniIDE.mlproj") -Encoding ASCII
  @"
compiler=$CompilerConfigPath
keepGoing=true
maxErrors=7
subsystem=console
extraArgs=
"@ | Set-Content -LiteralPath (Join-Path $projectRoot ".miniide.cfg") -Encoding ASCII
  return $projectRoot
}

# Type a dot in a Classic function whose closing statement is still missing.
function Test-EditorHistory($hwnd,$editor) {
  function Get-BufferText {
    $buf = [Text.StringBuilder]::new(8192)
    [MiniIdeUiSmoke]::SendMessageText($editor,13,8192,$buf) | Out-Null
    $buf.ToString()
  }
  $list = [MiniIdeUiSmoke]::GetDlgItem($hwnd,1091)
  $source = "struct Point`n  width as int`n  height as int`nend struct`nfunction main(args)`n  x = Point(1,2)`n  x"
  [MiniIdeUiSmoke]::SendMessage($editor,177,0,-1) | Out-Null
  [MiniIdeUiSmoke]::SendMessageText($editor,194,1,[Text.StringBuilder]::new($source)) | Out-Null
  [MiniIdeUiSmoke]::PostMessage($editor,258,46,0) | Out-Null
  for ($i = 0; $i -lt 80; $i++) {
    Start-Sleep -Milliseconds 75
    if ([MiniIdeUiSmoke]::PanelVisible($list) -and [MiniIdeUiSmoke]::SendMessage($list,395,0,0).ToInt64() -eq 2) { break }
  }
  Assert-True ($i -lt 80) "No automatic member popup for x."
  Assert-True ([MiniIdeUiSmoke]::ListItem($list,1).StartsWith("x.height")) "Expected Point members."
  Assert-True ([MiniIdeUiSmoke]::ClipsPopup($editor,$list)) "RichEdit can paint over the visible member popup."
  [MiniIdeUiSmoke]::PostMessage($editor,256,40,0) | Out-Null
  [MiniIdeUiSmoke]::PostMessage($editor,256,9,0) | Out-Null
  Start-Sleep -Milliseconds 250
  Assert-True ((Get-BufferText).EndsWith('x.height')) "Down and Tab did not insert the selected member."
  foreach ($id in 1013,1014,1013,1013) {
    [MiniIdeUiSmoke]::PostMessage($hwnd,273,$id,0) | Out-Null
    Start-Sleep -Milliseconds 180
    if ($id -eq 1014) { Assert-True ((Get-BufferText).EndsWith('x.height')) "Redo lost the completion." }
  }
  Assert-True ((Get-BufferText).StartsWith('function main(args)')) "Undo did not restore the original buffer."
  Write-Host "[test] Automatic member completion and undo passed"
}

# Exercise tab, group and application closes on a disposable project.
function Test-UnsavedChanges($p, $hwnd, $projectRoot) {
  function Wait-Dialog($title) {
    for ($i = 0; $i -lt 100 -and !$p.HasExited; $i++) {
      foreach ($handle in [MiniIdeUiSmoke]::TopWindowsForPid($p.Id)) {
        if ([MiniIdeUiSmoke]::Text($handle) -eq $title -and [MiniIdeUiSmoke]::PanelVisible($handle)) { return $handle }
      }
      Start-Sleep -Milliseconds 60
    }
    throw "Missing $title dialog. Workspace title is '$([MiniIdeUiSmoke]::Text($hwnd))'."
  }
  function Request-Close($command, $button) {
    [MiniIdeUiSmoke]::PostMessage($hwnd,0x111,$command,0) | Out-Null
    $dlg = Wait-Dialog "Unsaved Changes"
    $control = [MiniIdeUiSmoke]::GetDlgItem($dlg,$button)
    Assert-True ($control -ne 0) "Missing close decision button $button."
    Assert-True (![MiniIdeUiSmoke]::IsWindowEnabled($hwnd)) "Close confirmation must be modal."
    [MiniIdeUiSmoke]::PostMessage($control,0xf5,0,0) | Out-Null
    Start-Sleep -Milliseconds 350
  }
  $file = Join-Path $projectRoot 'src\main.ml'
  $original = [IO.File]::ReadAllText($file)
  [MiniIdeUiSmoke]::PostMessage($hwnd,0x111,1203,0) | Out-Null
  Start-Sleep -Milliseconds 350
  [MiniIdeUiSmoke]::PostMessage($hwnd,0x111,1003,0) | Out-Null
  Start-Sleep -Milliseconds 700
  $editor = [MiniIdeUiSmoke]::Children($hwnd) | Where-Object {
    if ([MiniIdeUiSmoke]::ClassName($_) -notlike 'RICHEDIT*' -or ![MiniIdeUiSmoke]::PanelVisible($_)) { return $false }
    $buf = [System.Text.StringBuilder]::new(8192)
    [MiniIdeUiSmoke]::SendMessageText($_,13,8192,$buf) | Out-Null
    $buf.ToString().StartsWith("function main(args)")
  } | Select-Object -First 1
  Assert-True ($editor -ne $null) "Entry editor missing after closing all tabs and reloading."
  Test-EditorHistory $hwnd $editor
  [MiniIdeUiSmoke]::PostMessage($editor,0x102,88,0) | Out-Null
  Start-Sleep -Milliseconds 250
  Assert-True ([MiniIdeUiSmoke]::Text($hwnd) -match '\*main\.ml') "Fixture edit did not modify the active file."
  Request-Close 1076 2313
  Assert-True ([MiniIdeUiSmoke]::Text($hwnd) -match '\*main\.ml') "Cancel lost the dirty tab."
  [MiniIdeUiSmoke]::PostMessage($hwnd,0x10,0,0) | Out-Null
  $prompt = Wait-Dialog "Unsaved Changes"
  [MiniIdeUiSmoke]::PostMessage($prompt,0x10,0,0) | Out-Null
  Start-Sleep -Milliseconds 350
  Assert-True ([MiniIdeUiSmoke]::Text($hwnd) -match '\*main\.ml') "Closing the dialog must cancel application exit."
  [IO.File]::WriteAllText($file, $original + "// external")
  Request-Close 1203 2311
  $errorDlg = Wait-Dialog "Save failed"
  [MiniIdeUiSmoke]::PostMessage($errorDlg,0x10,0,0) | Out-Null
  Start-Sleep -Milliseconds 350
  Assert-True ([IO.File]::ReadAllText($file).EndsWith("// external")) "Save overwrote an external change."
  Request-Close 1076 2312
  Assert-True ([MiniIdeUiSmoke]::Text($hwnd) -notmatch 'main\.ml') "Discard left the tab open."
  Assert-True ([IO.File]::ReadAllText($file) -eq ($original + "// external")) "Discard changed the file."
  [MiniIdeUiSmoke]::PostMessage($hwnd,0x111,1003,0) | Out-Null
  Start-Sleep -Milliseconds 700
  Assert-True ([MiniIdeUiSmoke]::Text($hwnd) -match ' - main\.ml$') "Discarded draft came back on reload."
  [MiniIdeUiSmoke]::PostMessage($editor,0x102,89,0) | Out-Null
  Request-Close 1004 2311
  Assert-True ($p.WaitForExit(6000)) "Save on exit did not close MiniIDE."
  Assert-True ([IO.File]::ReadAllText($file).Contains("Y")) "Save on exit lost the edit."
  Write-Host "[test] Unsaved changes dialog passed"
}

# Exercise MiniIDE background build behavior through a smoke test.
function Test-UiBuildSmoke {
  $exe = $script:CompiledMiniIdeExe
  if ([string]::IsNullOrWhiteSpace($exe)) { $exe = $MiniIdeExe }
  if (-not (Test-Path -LiteralPath $exe)) {
    throw "MiniIDE.exe not found. Build it first or run without -SkipUi after compiling."
  }

  Add-Type @"
using System;
using System.Text;
using System.Runtime.InteropServices;
using System.Collections.Generic;
public static class MiniIdeUiSmoke {
  [DllImport("user32.dll")] public static extern bool IsWindowEnabled(IntPtr hwnd);
  public delegate bool EnumWindowsProc(IntPtr hWnd, IntPtr lParam);
  [DllImport("user32.dll")] public static extern bool EnumWindows(EnumWindowsProc cb, IntPtr lp);
  [DllImport("user32.dll")] public static extern bool EnumChildWindows(IntPtr hWnd, EnumWindowsProc cb, IntPtr lp);
  [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out int pid);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetClassName(IntPtr hWnd, StringBuilder sb, int max);
  [DllImport("user32.dll", CharSet=CharSet.Unicode)] public static extern int GetWindowText(IntPtr hWnd, StringBuilder sb, int max);
  [DllImport("user32.dll")] public static extern IntPtr GetDlgItem(IntPtr hWnd, int id);
  // The host runs hidden. Check the visibility requested for each child independently.
  [DllImport("user32.dll", EntryPoint="GetWindowLongW")] static extern int GetWindowLong(IntPtr hWnd, int index);
  public static bool PanelVisible(IntPtr h) { return h != IntPtr.Zero && (GetWindowLong(h, -16) & 0x10000000) != 0; }
  [DllImport("user32.dll")] static extern IntPtr GetWindow(IntPtr h, uint cmd);
  // WS_VISIBLE alone also passes when syntax highlighting paints over the list.
  public static bool ClipsPopup(IntPtr editor, IntPtr list) {
    if ((GetWindowLong(editor, -16) & 0x04000000) == 0) return false; // WS_CLIPSIBLINGS
    for (var h = GetWindow(editor, 3); h != IntPtr.Zero; h = GetWindow(h, 3)) { // GW_HWNDPREV
      if (h == list) return true;
    }
    return false;
  }
  [DllImport("user32.dll")] public static extern bool PostMessage(IntPtr hWnd, int msg, IntPtr wParam, IntPtr lParam);
  [DllImport("user32.dll")] public static extern IntPtr SendMessage(IntPtr hWnd, int msg, IntPtr wParam, IntPtr lParam);
  [DllImport("user32.dll", EntryPoint="SendMessageW", CharSet=CharSet.Unicode)] public static extern IntPtr SendMessageText(IntPtr hWnd, int msg, IntPtr wParam, StringBuilder lParam);
  public static string ClassName(IntPtr h) { var sb = new StringBuilder(256); GetClassName(h, sb, sb.Capacity); return sb.ToString(); }
  public static string Text(IntPtr h) { var sb = new StringBuilder(8192); GetWindowText(h, sb, sb.Capacity); return sb.ToString(); }
  public static string ListItem(IntPtr h, int index) { var sb = new StringBuilder(2048); SendMessageText(h, 0x0189, new IntPtr(index), sb); return sb.ToString(); }
  public static List<IntPtr> TopWindowsForPid(int pid) { var list = new List<IntPtr>(); EnumWindows((h,l) => { int windowPid; GetWindowThreadProcessId(h, out windowPid); if (windowPid == pid) list.Add(h); return true; }, IntPtr.Zero); return list; }
  public static List<IntPtr> Children(IntPtr p) { var list = new List<IntPtr>(); EnumChildWindows(p, (h,l) => { list.Add(h); return true; }, IntPtr.Zero); return list; }
}
"@

  $projectRoot = New-TestProject
  $p = Start-Process -FilePath $exe -ArgumentList @($projectRoot) -WindowStyle Hidden -PassThru
  $childPids = @()
  try {
    $classes = @()
    $hwnd = [IntPtr]::Zero
    for ($i = 0; $i -lt 120; $i++) {
      $p.Refresh()
      Assert-True (-not $p.HasExited) "MiniIDE exited before controls appeared. Exit code: $($p.ExitCode)"
      $handles = @()
      if ($p.MainWindowHandle -ne 0) { $handles += [IntPtr]$p.MainWindowHandle }
      $handles += @([MiniIdeUiSmoke]::TopWindowsForPid($p.Id))
      foreach ($candidate in ($handles | Select-Object -Unique)) {
        if ($candidate -eq [IntPtr]::Zero) { continue }
        $candidateClasses = @([MiniIdeUiSmoke]::Children($candidate) | ForEach-Object { [MiniIdeUiSmoke]::ClassName($_) })
        $hasTree = $candidateClasses -contains "SysTreeView32"
        $hasEditor = (($candidateClasses | Where-Object { $_ -like "RICHEDIT*" }).Count -ge 1)
        $hasTabStrip = ([MiniIdeUiSmoke]::GetDlgItem($candidate, 1005) -ne [IntPtr]::Zero)
        $hasCompileButton = ([MiniIdeUiSmoke]::GetDlgItem($candidate, 1002) -ne [IntPtr]::Zero)
        # Activity log and editor handles exist before the output tabs do.
        $startup = Join-Path $projectRoot 'build/miniide.log'
        $ready = (Test-Path -LiteralPath $startup) -and ((Get-Content -LiteralPath $startup -Raw) -match 'IDE ready')
        if ($hasTree -and $hasEditor -and $hasTabStrip -and $hasCompileButton -and $ready) {
          $hwnd = $candidate
          $classes = $candidateClasses
          break
        }
        if ($classes.Count -eq 0 -and $candidateClasses.Count -gt 0) { $classes = $candidateClasses }
      }
      if ($hwnd -ne [IntPtr]::Zero) { break }
      Start-Sleep -Milliseconds 100
    }
    Assert-True ($hwnd -ne [IntPtr]::Zero) "MiniIDE main window did not appear."
    $classText = ($classes -join ", ")
    Assert-True ($classes -contains "SysTreeView32") "Project tree control missing. Classes: $classText"
    Assert-True ([MiniIdeUiSmoke]::GetDlgItem($hwnd, 1005) -ne [IntPtr]::Zero) "Tab strip control missing. Classes: $classText"
    Assert-True (($classes | Where-Object { $_ -like "RICHEDIT*" }).Count -ge 1) "RichEdit editor missing. Classes: $classText"

    foreach ($tabId in 1130..1135) {
      Assert-True ([MiniIdeUiSmoke]::GetDlgItem($hwnd, $tabId) -ne [IntPtr]::Zero) "Bottom output tab $tabId missing."
    }
    $activityLog = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1136)
    Assert-True ($activityLog -ne [IntPtr]::Zero) "Diagnostic Log control missing."
    Assert-True ([MiniIdeUiSmoke]::ClassName($hwnd) -eq 'MiniGuiWindow') "Expected a MiniGui workspace window."
    # BM_CLICK exercises the real MiniGui event binding and the queued command.
    [MiniIdeUiSmoke]::PostMessage([MiniIdeUiSmoke]::GetDlgItem($hwnd, 1131), 0x00F5, [IntPtr]0, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 250
    Assert-True ([MiniIdeUiSmoke]::PanelVisible($activityLog)) "Log tab did not show diagnostic events."
    $resultList = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1090)
    foreach ($tabId in 1132..1134) {
      [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]$tabId, [IntPtr]0) | Out-Null
      Start-Sleep -Milliseconds 100
      Assert-True ([MiniIdeUiSmoke]::PanelVisible($resultList)) "Bottom result tab $tabId did not show its list."
    }
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1135, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 100
    Assert-True ([MiniIdeUiSmoke]::PanelVisible([MiniIdeUiSmoke]::GetDlgItem($hwnd, 1077))) "Assistant tab did not show its input."
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1763, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 250
    $terminal = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1766)
    Assert-True ([MiniIdeUiSmoke]::PanelVisible($terminal)) "Terminal command field missing."
    $command = [System.Text.StringBuilder]::new("echo healthy > terminal-test.txt")
    [MiniIdeUiSmoke]::SendMessageText($terminal, 0x000C, [IntPtr]0, $command) | Out-Null
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1764, [IntPtr]0) | Out-Null
    $marker = Join-Path $projectRoot 'terminal-test.txt'
    for ($i = 0; $i -lt 80 -and -not (Test-Path -LiteralPath $marker); $i++) { Start-Sleep -Milliseconds 100 }
    Assert-True (Test-Path -LiteralPath $marker) "Terminal did not run the submitted command."
    Assert-True ((Get-Content -LiteralPath $marker -Raw).Trim() -eq "healthy") "Unexpected terminal output."
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1765, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 250
    foreach ($id in @(1761, 1705, 1705, 1761)) {
      [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]$id, [IntPtr]0) | Out-Null
      Start-Sleep -Milliseconds 150
    }
    Assert-True (-not $p.HasExited) "Workspace commands crashed MiniIDE."
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1130, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 250
    Assert-True (-not [MiniIdeUiSmoke]::PanelVisible($activityLog)) "Console tab did not hide the Log view."
    Assert-True (Test-Path -LiteralPath (Join-Path $projectRoot "build\miniide.log")) "Persistent MiniIDE log missing."
    Assert-True ((Get-Content -LiteralPath (Join-Path $projectRoot "build\miniide.log") -Raw) -match "\[INFO\] \[startup\]") "Persistent MiniIDE log lacks startup events."

    $compileButton = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1002)
    Assert-True ($compileButton -ne [IntPtr]::Zero) "Compile ribbon button missing."
    $stopButton = [MiniIdeUiSmoke]::GetDlgItem($hwnd,1042)
    foreach ($id in 1006,1001,1002,1007,1009,1042,1003,1010,1011,1012) {
      $button = [MiniIdeUiSmoke]::GetDlgItem($hwnd,$id)
      Assert-True ([MiniIdeUiSmoke]::ClassName($button) -eq 'Button') "Toolbar control $id is not a button."
      Assert-True ([MiniIdeUiSmoke]::SendMessage($button,0xF6,0,0) -ne 0) "Missing button bitmap $id."
    }
    Assert-True (![MiniIdeUiSmoke]::IsWindowEnabled($stopButton)) "Stop must be disabled when idle."
    $tree = [MiniIdeUiSmoke]::GetDlgItem($hwnd,1000)
    $rootNode = [MiniIdeUiSmoke]::SendMessage($tree,0x110A,0,0)
    Assert-True ($rootNode -ne 0 -and ([MiniIdeUiSmoke]::SendMessage($tree,0x1127,$rootNode,32).ToInt64() -band 32) -eq 0) "New projects must start collapsed."
    [MiniIdeUiSmoke]::SendMessage($tree,0x1102,2,$rootNode) | Out-Null
    [MiniIdeUiSmoke]::PostMessage([MiniIdeUiSmoke]::GetDlgItem($hwnd,1003),0xf5,0,0) | Out-Null
    Start-Sleep -Milliseconds 750
    $rootNode = [MiniIdeUiSmoke]::SendMessage($tree,0x110A,0,0)
    Assert-True (([MiniIdeUiSmoke]::SendMessage($tree,0x1127,$rootNode,32).ToInt64() -band 32) -eq 32) "Expanded project must survive Reload."
    $buildLog = Join-Path $projectRoot "build\last_build.log"
    $outputExe = Join-Path $projectRoot "build\hello.exe"
    [MiniIdeUiSmoke]::PostMessage($compileButton,0xF5,0,0) | Out-Null

    $children = @()
    $buildDone = $false
    for ($i = 0; $i -lt 240; $i++) {
      Start-Sleep -Milliseconds 500
      $children = @(Get-CimInstance Win32_Process | Where-Object { $_.ParentProcessId -eq $p.Id })
      Assert-True (($children | Where-Object { $_.Name -ieq "cmd.exe" }).Count -eq 0) "Build used cmd.exe instead of a hidden compiler process."
      if ((Test-Path -LiteralPath $outputExe) -and (Test-Path -LiteralPath $buildLog)) {
        $log = Get-Content -LiteralPath $buildLog -Raw
        if ($log -match "OK: wrote") {
          $buildDone = $true
          break
        }
      }
    }
    $childPids = @($children | ForEach-Object { $_.ProcessId })
    Assert-True $buildDone "Build command did not produce a successful output executable and log."

    for ($i = 0; $i -lt 20; $i++) {
      $children = @(Get-CimInstance Win32_Process | Where-Object { $_.ParentProcessId -eq $p.Id })
      if ($children.Count -eq 0) { break }
      Start-Sleep -Milliseconds 250
    }
    Assert-True ($children.Count -eq 0) "Compiler child process did not finish in time."
    $childPids = @()
    Start-Sleep -Milliseconds 1000

    Assert-True (Test-Path -LiteralPath $buildLog) "Build log missing."
    Assert-True (Test-Path -LiteralPath $outputExe) "Output exe missing."
    $log = Get-Content -LiteralPath $buildLog -Raw
    Assert-True ($log -match "OK: wrote") "Build log does not contain success output."
    Assert-True ($log -match '\[profile\]') "Compiler phase timings missing."
    Assert-True ([MiniIdeUiSmoke]::IsWindowEnabled($compileButton) -and ![MiniIdeUiSmoke]::IsWindowEnabled($stopButton)) "Toolbar did not return to idle."
    $outputTab = [MiniIdeUiSmoke]::GetDlgItem($hwnd,1777)
    Assert-True ($outputTab -ne 0) "Build Output tab missing."
    $transcript = [MiniIdeUiSmoke]::Children($hwnd) | Where-Object { [MiniIdeUiSmoke]::ClassName($_) -like 'RICHEDIT*' -and [MiniIdeUiSmoke]::PanelVisible($_) } | ForEach-Object {
      $buf = [System.Text.StringBuilder]::new(8192)
      [MiniIdeUiSmoke]::SendMessageText($_,13,8192,$buf) | Out-Null
      $buf.ToString()
    }
    Assert-True (($transcript -join '') -match 'Build finished: OK') "Build output was not displayed."
    if (Get-Command gdb -ErrorAction SilentlyContinue) {
      $symbols = (& gdb -q -batch -ex "info sources" $outputExe 2>&1 | Out-String)
      Assert-True ($symbols -match "main\.ml") "Debug profile build did not embed source-line symbols."
    }

    Remove-Item -LiteralPath $outputExe -Force
    $runLog = Join-Path $projectRoot "build\last_run.log"
    if (Test-Path -LiteralPath $runLog) { Remove-Item -LiteralPath $runLog -Force }

    $runButton = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1007)
    Assert-True ($runButton -ne [IntPtr]::Zero) "Run ribbon button missing."
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1007, [IntPtr]0) | Out-Null

    for ($i = 0; $i -lt 240; $i++) {
      if (Test-Path -LiteralPath $runLog) {
        $runText = Get-Content -LiteralPath $runLog -Raw
        if ($runText -match "hello from MiniIDE test") { break }
      }
      Start-Sleep -Milliseconds 500
    }
    Assert-True (Test-Path -LiteralPath $outputExe) "Run did not auto-compile missing output exe."
    Assert-True (Test-Path -LiteralPath $runLog) "Run log missing."
    $runText = Get-Content -LiteralPath $runLog -Raw
    Assert-True ($runText -match "hello from MiniIDE test") "Run log does not contain program output."

    # The child can write stdout before MiniIDE reaps it. Wait until the IDE
    # accepts another command before asking it to compile tests.
    $events = Join-Path $projectRoot "build\miniide.log"
    for ($i = 0; $i -lt 100; $i++) {
      if ((Get-Content -LiteralPath $events -Raw) -match "\[build\] run exit=0") { break }
      Start-Sleep -Milliseconds 100
    }
    Assert-True ((Get-Content -LiteralPath $events -Raw) -match "\[build\] run exit=0") "Run job did not finish."

    $testButton = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1009)
    Assert-True ($testButton -ne [IntPtr]::Zero) "Tests ribbon button missing."

    $testBuildLog = Join-Path $projectRoot "build\last_test_build.log"
    $testRunLog = Join-Path $projectRoot "build\last_test_run.log"
    if (Test-Path -LiteralPath $testBuildLog) { Remove-Item -LiteralPath $testBuildLog -Force }
    if (Test-Path -LiteralPath $testRunLog) { Remove-Item -LiteralPath $testRunLog -Force }
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1009, [IntPtr]0) | Out-Null

    for ($i = 0; $i -lt 240; $i++) {
      if (Test-Path -LiteralPath $testRunLog) {
        $testText = Get-Content -LiteralPath $testRunLog -Raw
        if ($testText -match "hello from MiniIDE tests") { break }
      }
      Start-Sleep -Milliseconds 500
    }
    Assert-True (Test-Path -LiteralPath $testBuildLog) "Test build log missing."
    Assert-True (Test-Path -LiteralPath $testRunLog) "Test run log missing."
    $testText = Get-Content -LiteralPath $testRunLog -Raw
    Assert-True ($testText -match "hello from MiniIDE tests") "Test run log does not contain test output."

    $cfg = Join-Path $projectRoot ".miniide.cfg"
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1044, [IntPtr]0) | Out-Null
    for ($i = 0; $i -lt 40; $i++) {
      if ((Get-Content -LiteralPath $cfg -Raw) -match "profile=release") { break }
      Start-Sleep -Milliseconds 100
    }
    Assert-True ((Get-Content -LiteralPath $cfg -Raw) -match "profile=release") "Release profile command did not update config."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1043, [IntPtr]0) | Out-Null
    for ($i = 0; $i -lt 40; $i++) {
      if ((Get-Content -LiteralPath $cfg -Raw) -match "profile=debug") { break }
      Start-Sleep -Milliseconds 100
    }
    Assert-True ((Get-Content -LiteralPath $cfg -Raw) -match "profile=debug") "Debug profile command did not update config."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1046, [IntPtr]0) | Out-Null
    for ($i = 0; $i -lt 40; $i++) {
      if ((Get-Content -LiteralPath $cfg -Raw) -match "theme=light") { break }
      Start-Sleep -Milliseconds 100
    }
    Assert-True ((Get-Content -LiteralPath $cfg -Raw) -match "theme=light") "Light theme command did not update config."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1047, [IntPtr]0) | Out-Null
    for ($i = 0; $i -lt 40; $i++) {
      if ((Get-Content -LiteralPath $cfg -Raw) -match "theme=dark") { break }
      Start-Sleep -Milliseconds 100
    }
    Assert-True ((Get-Content -LiteralPath $cfg -Raw) -match "theme=dark") "Dark theme command did not update config."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1040, [IntPtr]0) | Out-Null
    for ($i = 0; $i -lt 40; $i++) {
      if ((-not (Test-Path -LiteralPath $outputExe)) -and (-not (Test-Path -LiteralPath $testRunLog))) { break }
      Start-Sleep -Milliseconds 100
    }
    Assert-True (-not (Test-Path -LiteralPath $outputExe)) "Clean command did not remove output exe."
    Assert-True (-not (Test-Path -LiteralPath $testRunLog)) "Clean command did not remove test run log."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1041, [IntPtr]0) | Out-Null
    for ($i = 0; $i -lt 240; $i++) {
      if (Test-Path -LiteralPath $buildLog) {
        $rebuilt = Get-Content -LiteralPath $buildLog -Raw
        if ($rebuilt -match "OK: wrote" -and (Test-Path -LiteralPath $outputExe)) { break }
      }
      Start-Sleep -Milliseconds 500
    }
    Assert-True (Test-Path -LiteralPath $outputExe) "Rebuild command did not recreate output exe."
    Assert-True ((Get-Content -LiteralPath $buildLog -Raw) -match "OK: wrote") "Rebuild log does not contain success output."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1042, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 300
    $p.Refresh()
    Assert-True (-not $p.HasExited) "Stop command while idle crashed MiniIDE."

    # A correct title can still hide a Markdown control covering the source editor.
    function Get-RichEditHandles {
      [MiniIdeUiSmoke]::Children($hwnd) | Where-Object { [MiniIdeUiSmoke]::ClassName($_) -like 'RICHEDIT*' }
    }
    $initialEditors = @(Get-RichEditHandles)
    $sourceEditor = $initialEditors | Where-Object {
      $buf = [Text.StringBuilder]::new(128)
      [MiniIdeUiSmoke]::SendMessageText($_,13,$buf.Capacity,$buf) | Out-Null
      $buf.ToString().StartsWith('function main(args)')
    } | Select-Object -First 1
    Assert-True ([MiniIdeUiSmoke]::PanelVisible($sourceEditor)) "Missing source editor before opening Markdown."
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1023, [IntPtr]0) | Out-Null
    $helpTitle = ""
    for ($i = 0; $i -lt 30; $i++) {
      Start-Sleep -Milliseconds 500
      $p.Refresh()
      Assert-True (-not $p.HasExited) "Language reference command crashed MiniIDE."
      $helpTitle = [MiniIdeUiSmoke]::Text($hwnd)
      if ($helpTitle -match "MiniLang Language Reference\.md") { break }
    }
    Assert-True ($helpTitle -match "MiniLang Language Reference\.md") "Language reference tab did not become active before the theme smoke test."
    $previews = @(Get-RichEditHandles | Where-Object { $_ -notin $initialEditors })
    Assert-True ($previews.Count -eq 1) "Expected one new Markdown preview."
    $preview = $previews[0]
    Assert-True ([MiniIdeUiSmoke]::PanelVisible($preview) -and ![MiniIdeUiSmoke]::PanelVisible($sourceEditor)) "Markdown did not replace the source editor."

    $tabStrip = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1005)
    Assert-True ($tabStrip -ne [IntPtr]::Zero) "Tab strip missing before Markdown cache smoke test."
    $tabPointFirst = [IntPtr]((15 -bor (15 -shl 16)))
    $tabPointSecond = [IntPtr]((150 -bor (15 -shl 16)))
    [MiniIdeUiSmoke]::PostMessage($tabStrip, 0x0201, [IntPtr]1, $tabPointFirst) | Out-Null
    [MiniIdeUiSmoke]::PostMessage($tabStrip, 0x0202, [IntPtr]0, $tabPointFirst) | Out-Null
    Start-Sleep -Milliseconds 700
    $p.Refresh()
    Assert-True (-not $p.HasExited) "MiniIDE crashed after switching away from the language reference."
    Assert-True ([MiniIdeUiSmoke]::Text($hwnd) -notmatch "MiniLang Language Reference\.md") "Tab click did not switch away from the language reference."
    Assert-True (![MiniIdeUiSmoke]::PanelVisible($preview) -and [MiniIdeUiSmoke]::PanelVisible($sourceEditor)) "Markdown still covers the source editor."
    [MiniIdeUiSmoke]::PostMessage($tabStrip, 0x0201, [IntPtr]1, $tabPointSecond) | Out-Null
    [MiniIdeUiSmoke]::PostMessage($tabStrip, 0x0202, [IntPtr]0, $tabPointSecond) | Out-Null
    for ($i = 0; $i -lt 20; $i++) {
      Start-Sleep -Milliseconds 200
      $p.Refresh()
      Assert-True (-not $p.HasExited) "MiniIDE crashed after switching back to the language reference."
      if ([MiniIdeUiSmoke]::Text($hwnd) -match "MiniLang Language Reference\.md") { break }
    }
    Assert-True ([MiniIdeUiSmoke]::Text($hwnd) -match "MiniLang Language Reference\.md") "Tab click did not restore the cached language reference view."
    Assert-True ([MiniIdeUiSmoke]::PanelVisible($preview) -and @(Get-RichEditHandles).Count -eq ($initialEditors.Count + 1)) "Markdown tab did not reuse its preview."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1046, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 1200
    $p.Refresh()
    Assert-True (-not $p.HasExited) "Light theme command crashed MiniIDE while language reference was open."
    $titleAfterLight = [MiniIdeUiSmoke]::Text($hwnd)
    Assert-True ($titleAfterLight -notmatch "\*MiniLang Language Reference\.md") "Language reference was marked dirty after switching to the light theme."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1047, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 1200
    $p.Refresh()
    Assert-True (-not $p.HasExited) "Dark theme command crashed MiniIDE while language reference was open."
    $titleAfterDark = [MiniIdeUiSmoke]::Text($hwnd)
    Assert-True ($titleAfterDark -notmatch "\*MiniLang Language Reference\.md") "Language reference was marked dirty after switching to the dark theme."
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1076, [IntPtr]0) | Out-Null
    for ($i = 0; $i -lt 50; $i++) {
      Start-Sleep -Milliseconds 100
      if ([MiniIdeUiSmoke]::Text($hwnd) -match 'main\.ml$') { break }
    }
    $remainingEditors = @(Get-RichEditHandles)
    Assert-True ($preview -notin $remainingEditors -and $remainingEditors.Count -eq $initialEditors.Count) "Closing Markdown left a preview behind."
    Assert-True ([MiniIdeUiSmoke]::PanelVisible($sourceEditor)) "Closing Markdown did not show the source editor."

    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1120, [IntPtr]0) | Out-Null
    Start-Sleep -Milliseconds 250
    $p.Refresh()
    Assert-True (-not $p.HasExited) "Git Changes crashed MiniIDE for a project outside a repository."
    $fixtureGit = Join-Path $Root 'build\git_native_test.exe'
    & $fixtureGit $projectRoot init
    Assert-True ($LASTEXITCODE -eq 0) "Native repository init failed."
    & $fixtureGit $projectRoot stage (Join-Path $projectRoot 'src\main.ml') | Out-Null
    Assert-True ($LASTEXITCODE -eq 0) "Native staging failed."
    & $fixtureGit $projectRoot commit | Out-Null
    Assert-True ($LASTEXITCODE -eq 0) "Native initial commit failed."
    [IO.File]::WriteAllText((Join-Path $projectRoot "git-ui.txt"), "untracked`n")
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1120, [IntPtr]0) | Out-Null
    $gitRows = -1
    $gitChange = ""
    for ($i = 0; $i -lt 50; $i++) {
      Start-Sleep -Milliseconds 100
      $p.Refresh()
      Assert-True (-not $p.HasExited) "Git Changes command crashed MiniIDE."
      $gitList = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1090)
      if ($gitList -ne [IntPtr]::Zero) { $gitRows = [MiniIdeUiSmoke]::SendMessage($gitList, 0x018B, [IntPtr]0, [IntPtr]0).ToInt32() }
      if ($gitRows -ge 1) {
        $gitChange = (@(0..($gitRows - 1) | ForEach-Object { [MiniIdeUiSmoke]::ListItem($gitList, $_) }) | Where-Object { $_ -like '*git-ui.txt' } | Select-Object -First 1)
      }
      if ($gitChange) { break }
    }
    Assert-True $gitChange "Git Changes panel did not show the untracked file. Rows=$gitRows"

    & {
      $nativeLog = Join-Path $projectRoot "build\last_debug.log"
      $nativeExe = Join-Path $projectRoot "build\miniide-debug\native.exe"
      [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1117, [IntPtr]0) | Out-Null
      try {
        $nativeText = ""
        for ($i = 0; $i -lt 100; $i++) {
          Start-Sleep -Milliseconds 200
          $p.Refresh()
          Assert-True (-not $p.HasExited) "Native debug command crashed MiniIDE."
          if (Test-Path -LiteralPath $nativeLog) {
            $nativeText = Get-Content -LiteralPath $nativeLog -Raw
            if ($nativeText -match "MINIIDE_DEBUG_BREAK") { break }
            if ($nativeText -match "MINIIDE_DEBUG_ERROR") { break }
          }
        }
        Assert-True (Test-Path -LiteralPath $nativeExe) "Native debugging did not compile a symbol-enabled executable."
        Assert-True ($nativeText -match "MINIIDE_DEBUG_BREAK") "Native debugger did not pause at a source line: $nativeText"
        [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1114, [IntPtr]0) | Out-Null
        Start-Sleep -Milliseconds 250
        $stackList = [MiniIdeUiSmoke]::GetDlgItem($hwnd, 1090)
        $stackRow = [MiniIdeUiSmoke]::ListItem($stackList, 0)
        Assert-True ($stackRow -match "main@.*main\.ml") "Native call stack lacks source locations. Row='$stackRow'; log='$nativeText'"
        [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1112, [IntPtr]0) | Out-Null
        for ($i = 0; $i -lt 50; $i++) {
          Start-Sleep -Milliseconds 200
          $nativeText = Get-Content -LiteralPath $nativeLog -Raw
          if ($nativeText -match "MINIIDE_DEBUG_EXIT\s+0") { break }
        }
        Assert-True ($nativeText -match "MINIIDE_DEBUG_EXIT\s+0") "Native debugger did not continue to program exit."
      }
      finally {
        [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1042, [IntPtr]0) | Out-Null
        Start-Sleep -Milliseconds 200
      }
    }

    $docMarkdown = Join-Path $projectRoot "build\minidoc\markdown\README.md"
    $docHtml = Join-Path $projectRoot "build\minidoc\html\index.html"
    $docLog = Join-Path $projectRoot "build\last_minidoc-generate.log"
    [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0111, [IntPtr]1088, [IntPtr]0) | Out-Null
    $docTitle = ""
    for ($i = 0; $i -lt 100; $i++) {
      Start-Sleep -Milliseconds 200
      $p.Refresh()
      Assert-True (-not $p.HasExited) "MiniDoc view command crashed MiniIDE."
      $docTitle = [MiniIdeUiSmoke]::Text($hwnd)
      if ((Test-Path -LiteralPath $docMarkdown) -and (Test-Path -LiteralPath $docHtml) -and $docTitle -match "README\.md") { break }
    }
    $docOutput = ""
    if (Test-Path -LiteralPath $docLog) { $docOutput = Get-Content -LiteralPath $docLog -Raw }
    Assert-True (Test-Path -LiteralPath $docMarkdown) "MiniDoc did not generate Markdown: $docOutput"
    Assert-True (Test-Path -LiteralPath $docHtml) "MiniDoc did not generate HTML: $docOutput"
    Assert-True ($docTitle -match "README\.md") "MiniDoc Markdown index did not open in the editor: $docOutput"
    Test-UnsavedChanges $p $hwnd $projectRoot
  }
  finally {
    foreach ($cpid in $childPids) {
      try { Stop-Process -Id $cpid -Force -ErrorAction SilentlyContinue } catch {}
    }
    if ($p -and -not $p.HasExited) {
      if ($hwnd -ne [IntPtr]::Zero) { [MiniIdeUiSmoke]::PostMessage($hwnd, 0x0010, [IntPtr]0, [IntPtr]0) | Out-Null }
      Start-Sleep -Milliseconds 500
      if (-not $p.HasExited) { $p.Kill() }
    }
  }
}

Push-Location $Root
New-CleanDir $TempRoot
$priorState = $env:MINIIDE_STATE_DIR
$env:MINIIDE_STATE_DIR = Join-Path $TempRoot 'state'

try {
  if ($UiOnly) {
    if ($SkipUi -or !$BuiltIDE) { throw 'Use -UiOnly with -BuiltIDE and without -SkipUi.' }
    $script:CompiledMiniIdeExe = (Resolve-Path -LiteralPath $BuiltIDE).Path
    Invoke-Checked $Compiler @('tests/git_native_test.ml','build/git_native_test.exe','-I','src','-I',$CompilerInclude) $Root | Out-Null
    Step "UI background compile smoke" { Test-UiBuildSmoke }
    Write-Host "[test] OK"
    return
  }
  Step "static wiring" { Test-StaticWiring }
  if (!$UseBuiltTools) {
    Step "native tools" { & (Join-Path $Root 'tools\build.ps1') -Compiler $Compiler -ToolsOnly }
  }
  Step "diagnostic logging" { Test-DiagnosticLogging }
  Step "command palette" { Test-CommandPalette }
  Step "symbols and syntax" { Test-Symbols }
  foreach ($area in @("modern", "session", "editor", "rich_ranges", "designer", "intellisense", "gui_project", "terminal", "editor_tools", "git_workbench", "git_remote", "git_integrate", "git_ssh", "debugger", "language_tools")) {
    Step "$area regression" {
      $testExe = Join-Path $Root "build\${area}_test.exe"
      $fixture = Join-Path $TempRoot $area
      New-Item -ItemType Directory -Path $fixture -Force | Out-Null
      $testArgs = @(".\tests\${area}_test.ml", $testExe, "-I", ".\src", "-I", $MiniGuiRoot, "-I", $CompilerInclude, "--subsystem", "console")
      Invoke-Checked $Compiler $testArgs $Root | Out-Null
      $fixtureArgs = @($fixture, (Join-Path $MiniGuiRoot 'examples\hello-gui\app.mson'))
      if ($area -eq 'gui_project') { $fixtureArgs += $Compiler }
      if ($area -like 'git_*') { $fixtureArgs = @($fixture) }
      if ($area -eq 'language_tools') { $fixtureArgs = @($fixture, $CompilerInclude) }
      if ($area -eq 'debugger') { $fixtureArgs = @((Join-Path $Root 'build\miniide_debug.exe'), $Compiler, $fixture) }
      & $testExe @fixtureArgs
      Assert-True ($LASTEXITCODE -eq 0) "$area regression failed ($LASTEXITCODE)."
    }
  }
  Step "native LSP transport" {
    & (Join-Path $Root 'tests\lsp_windows.ps1') (Join-Path $Root 'build\minilang_lsp.exe') $CompilerInclude
  }
  Step "compile and run refactored examples" {
    foreach ($name in 'classic.ml', 'modern.ml2', 'method.ml2', 'block.ml2') {
      $source = Join-Path $TempRoot "language_tools\$name"
      $output = "$source.exe"
      Invoke-Checked $Compiler @($source, $output, '-I', $CompilerInclude) $Root | Out-Null
      $observed = & $output
      Assert-True ($LASTEXITCODE -eq 0 -and $observed -eq '42') "Refactoring changed $name output."
    }
  }
  Step "compiler discovery" { Test-CompilerDiscovery }
  if (Test-Path -LiteralPath (Join-Path $Root 'build\miniide_pixels.exe')) {
    Step "MiniPixels catalog" { Test-MiniPixelsCatalog }
  }
  Step "markdown renderer" { Test-MarkdownRenderer }
  Step "project loader" { Test-ProjectLoader }
  Step "project index" { Test-ProjectIndex }
  Step "language service" { Test-LanguageService }
  Step "native MiniLang Git integration" {
    & (Join-Path $Root "tests\git_native_integration.ps1") -Compiler $Compiler -CompilerInclude $CompilerInclude
    $gitArgs = @("tests/git_native_test.ml","build/git_native_test.exe","-I","src","-I",$CompilerInclude)
    Invoke-Checked $Compiler $gitArgs $Root | Out-Null
  }
  if ($BuiltIDE) {
    $script:CompiledMiniIdeExe = (Resolve-Path -LiteralPath $BuiltIDE).Path
  } else {
    Step "compile MiniIDE to temp" { Test-CompileMiniIde }
  }
  if (-not $SkipUi) {
    Step "UI background compile smoke" { Test-UiBuildSmoke }
  }
  Write-Host "[test] OK"
}
finally {
  $env:MINIIDE_STATE_DIR = $priorState
  if (-not $KeepArtifacts) {
    if (Test-Path -LiteralPath $TempRoot) {
      Remove-WithRetry $TempRoot
    }
  }
  Pop-Location
}
