# `src/main.ml`

[Home](README.md) · [Files](Files.md)

Native MiniIDE window, commands, editor layout, project tools, and debugger integration.

Package: [`(global)`](Package-global-1952375359.md)

Reachable from entry: **yes**

## Imports

- `ai/assistant.ml` as `assistant` → [src/ai/assistant.ml](File-src-ai-assistant-ml-1857925730.md)
- `ai/provider.ml` as `ai_provider` → [src/ai/provider.ml](File-src-ai-provider-ml-178084207.md)
- `build/build_service.ml` as `build_service` → [src/build/build_service.ml](File-src-build-build-service-ml-412506232.md)
- `build/gui_project.ml` as `gui_build` → [src/build/gui_project.ml](File-src-build-gui-project-ml-1764321063.md)
- `diagnostics/logging.ml` as `diagnostic_log` → [src/diagnostics/logging.ml](File-src-diagnostics-logging-ml-1029477099.md)
- `editor/actions.ml` as `gestures` → [src/editor/actions.ml](File-src-editor-actions-ml-1606765986.md)
- `editor/session.ml` as `session` → [src/editor/session.ml](File-src-editor-session-ml-1737070667.md)
- `editor/tools.ml` as `edit_tools` → [src/editor/tools.ml](File-src-editor-tools-ml-1710468810.md)
- `editor/typing.ml` as `typing` → [src/editor/typing.ml](File-src-editor-typing-ml-1677597522.md)
- `editor/viewport.ml` as `viewport` → [src/editor/viewport.ml](File-src-editor-viewport-ml-2063221121.md)
- `git/commit.ml` as `git_commit` → [src/git/commit.ml](File-src-git-commit-ml-443927633.md)
- `git/diff.ml` as `git_diff` → [src/git/diff.ml](File-src-git-diff-ml-550465383.md)
- `git/history.ml` as `git_history` → [src/git/history.ml](File-src-git-history-ml-1860158668.md)
- `git/index.ml` as `git_index` → [src/git/index.ml](File-src-git-index-ml-1937934128.md)
- `git/repository.ml` as `git_repository` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `git/status.ml` as `git_status` → [src/git/status.ml](File-src-git-status-ml-2032609028.md)
- `help/language.ml` as `help_lang` → [src/help/language.ml](File-src-help-language-ml-591952903.md)
- `lang/index.ml` as `lang_index` → [src/lang/index.ml](File-src-lang-index-ml-680000828.md)
- `lang/intellisense.ml` as `hints` → [src/lang/intellisense.ml](File-src-lang-intellisense-ml-395040095.md)
- `lang/service.ml` as `lang_service` → [src/lang/service.ml](File-src-lang-service-ml-621944297.md)
- `lang/symbols.ml` as `symbols` → [src/lang/symbols.ml](File-src-lang-symbols-ml-2023047483.md)
- `lang/syntax.ml` as `syntax` → [src/lang/syntax.ml](File-src-lang-syntax-ml-2103667443.md)
- `MiniGuiLib/minigui.ml` as `gui` → `../MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `project/config.ml` as `project_config` → [src/project/config.ml](File-src-project-config-ml-1589199733.md)
- `project/project.ml` as `project_model` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `project/rename.ml` as `root_rename` → [src/project/rename.ml](File-src-project-rename-ml-1096511433.md)
- `project/sdk.ml` as `sdk` → [src/project/sdk.ml](File-src-project-sdk-ml-1751756627.md)
- `project/templates.ml` as `templates` → [src/project/templates.ml](File-src-project-templates-ml-1433524490.md)
- `std/encoding/base64.ml` as `b64` → `../MiniLangCompilerML/std/encoding/base64.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/process.ml` as `process` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/asset_preview.ml` as `asset_preview` → [src/ui/asset_preview.ml](File-src-ui-asset-preview-ml-1162640623.md)
- `ui/choices.ml` as `choices` → [src/ui/choices.ml](File-src-ui-choices-ml-1578822454.md)
- `ui/commands.ml` as `commands` → [src/ui/commands.ml](File-src-ui-commands-ml-847810634.md)
- `ui/debug_inspector.ml` as `debugger_ui` → [src/ui/debug_inspector.ml](File-src-ui-debug-inspector-ml-562643997.md)
- `ui/designer.ml` as `designer` → [src/ui/designer.ml](File-src-ui-designer-ml-1278133811.md)
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)
- `ui/editor_search.ml` as `edit_search` → [src/ui/editor_search.ml](File-src-ui-editor-search-ml-1353261952.md)
- `ui/git_workbench.ml` as `workbench` → [src/ui/git_workbench.ml](File-src-ui-git-workbench-ml-1646403012.md)
- `ui/intelli.ml` as `hints_ui` → [src/ui/intelli.ml](File-src-ui-intelli-ml-424543567.md)
- `ui/markdown.ml` as `markdown` → [src/ui/markdown.ml](File-src-ui-markdown-ml-707379131.md)
- `ui/output.ml` as `transcript` → [src/ui/output.ml](File-src-ui-output-ml-1498279203.md)
- `ui/preferences.ml` as `prefs` → [src/ui/preferences.ml](File-src-ui-preferences-ml-1719793700.md)
- `ui/refactor.ml` as `refactor_ui` → [src/ui/refactor.ml](File-src-ui-refactor-ml-625155442.md)
- `ui/terminal.ml` as `terminal` → [src/ui/terminal.ml](File-src-ui-terminal-ml-503677160.md)
- `ui/theme.ml` as `theme` → [src/ui/theme.ml](File-src-ui-theme-ml-499196665.md)
- `ui/toolbar.ml` as `toolbar` → [src/ui/toolbar.ml](File-src-ui-toolbar-ml-132779991.md)
- `ui/workspace.ml` as `workspace` → [src/ui/workspace.ml](File-src-ui-workspace-ml-497727125.md)

## Declarations

<a id="function-function-about-function-about-st-src-main-ml-595391558"></a>
### _about

```ml
function _about(st)
```

Show the MiniIDE About dialog.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7580)

<a id="function-function-accept-autocomplete-function-accept-autocomplete-st-src-main-ml-247667462"></a>
### _accept_autocomplete

```ml
function _accept_autocomplete(st)
```

Accept autocomplete.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5940)

<a id="function-function-activate-tab-function-activate-tab-st-idx-src-main-ml-437663059"></a>
### _activate_tab

```ml
function _activate_tab(st, idx)
```

Switch to tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `idx` | `dynamic` | — | idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2867)

<a id="function-function-active-dirty-function-active-dirty-st-src-main-ml-1132970574"></a>
### _active_dirty

```ml
function _active_dirty(st)
```

Return true when the active tab has unsaved changes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L867)

<a id="function-function-active-folds-function-active-folds-st-src-main-ml-540173886"></a>
### _active_folds

```ml
function _active_folds(st)
```

Return the active folds.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1959)

<a id="function-function-active-is-markdown-function-active-is-markdown-st-src-main-ml-1676987966"></a>
### _active_is_markdown

```ml
function _active_is_markdown(st)
```

Return true when the active tab displays Markdown content.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2186)

<a id="function-function-active-live-diagnostics-text-function-active-live-diagnostics-text-st-src-main-ml-890238588"></a>
### _active_live_diagnostics_text

```ml
function _active_live_diagnostics_text(st)
```

Count lightweight diagnostics for the active file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8658)

<a id="function-function-all-line-numbers-text-function-all-line-numbers-text-count-src-main-ml-1228934064"></a>
### _all_line_numbers_text

```ml
function _all_line_numbers_text(count)
```

Return the all line numbers text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `count` | `dynamic` | — | Number of items or units to process. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8563)

<a id="function-function-alt-down-function-alt-down-src-main-ml-509192441"></a>
### _alt_down

```ml
function _alt_down()
```

Return the alt down.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7738)

<a id="function-function-api-key-mode-combo-index-function-api-key-mode-combo-index-mode-src-main-ml-1018505324"></a>
### _api_key_mode_combo_index

```ml
function _api_key_mode_combo_index(mode)
```

Return the combo-box index for the assistant API-key source.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mode` | `dynamic` | — | Mode selecting the requested behavior. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5086)

<a id="function-function-api-key-mode-from-combo-function-api-key-mode-from-combo-key-mode-combo-src-main-ml-1189444117"></a>
### _api_key_mode_from_combo

```ml
function _api_key_mode_from_combo(key_mode_combo)
```

Return the API-key source represented by the combo-box selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key_mode_combo` | `dynamic` | — | key_mode_combo value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5094)

<a id="function-function-apply-compile-settings-function-apply-compile-settings-st-dlg-values-keep-going-subsystem-src-main-ml-172881274"></a>
### _apply_compile_settings

```ml
function _apply_compile_settings(st, dlg, values, keep_going, subsystem)
```

Apply compile settings.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `dlg` | `dynamic` | — | dlg value consumed by this operation. |
| `values` | `dynamic` | — | values value consumed by this operation. |
| `keep_going` | `dynamic` | — | keep_going value consumed by this operation. |
| `subsystem` | `dynamic` | — | subsystem value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5326)

<a id="function-function-apply-syntax-highlight-function-apply-syntax-highlight-st-src-main-ml-1922084294"></a>
### _apply_syntax_highlight

```ml
function _apply_syntax_highlight(st)
```

Apply syntax highlight.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2215)

<a id="function-function-apply-theme-function-apply-theme-st-src-main-ml-8455698"></a>
### _apply_theme

```ml
function _apply_theme(st)
```

Apply theme.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2503)

<a id="function-function-assistant-append-function-assistant-append-st-role-text-src-main-ml-260957019"></a>
### _assistant_append

```ml
function _assistant_append(st, role, text)
```

Append text to the assistant transcript.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `role` | `dynamic` | — | role value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1261)

<a id="function-function-assistant-diagnostics-text-function-assistant-diagnostics-text-st-src-main-ml-2071938194"></a>
### _assistant_diagnostics_text

```ml
function _assistant_diagnostics_text(st)
```

Return project diagnostics in assistant-friendly text form.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1401)

<a id="function-function-assistant-execute-tool-call-function-assistant-execute-tool-call-st-call-src-main-ml-1969974418"></a>
### _assistant_execute_tool_call

```ml
function _assistant_execute_tool_call(st, call)
```

Execute one assistant tool call against the current IDE state.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `call` | `dynamic` | — | call value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1506)

<a id="function-function-assistant-execute-tool-calls-function-assistant-execute-tool-calls-st-calls-src-main-ml-439741637"></a>
### _assistant_execute_tool_calls

```ml
function _assistant_execute_tool_calls(st, calls)
```

Execute tool calls requested by the assistant model.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `calls` | `dynamic` | — | calls value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1558)

<a id="function-function-assistant-json-arg-function-assistant-json-arg-args-name-src-main-ml-963833491"></a>
### _assistant_json_arg

```ml
function _assistant_json_arg(args, name)
```

Return a simple string argument from a JSON object produced by tool calling.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command-line or caller-supplied arguments. |
| `name` | `dynamic` | — | Name of the affected item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1279)

<a id="function-function-assistant-path-inside-project-function-assistant-path-inside-project-st-path-src-main-ml-628246135"></a>
### _assistant_path_inside_project

```ml
function _assistant_path_inside_project(st, path)
```

Return true when a resolved path stays inside the current project root.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1286)

<a id="function-function-assistant-references-text-function-assistant-references-text-st-word-src-main-ml-2065973894"></a>
### _assistant_references_text

```ml
function _assistant_references_text(st, word)
```

Return references for a symbol in assistant-friendly text form.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `word` | `dynamic` | — | word value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1452)

<a id="function-function-assistant-replace-in-project-file-function-assistant-replace-in-project-file-st-rel-path-old-text-new-text-src-main-ml-325833132"></a>
### _assistant_replace_in_project_file

```ml
function _assistant_replace_in_project_file(st, rel_path, old_text, new_text)
```

Replace exact text in a project file for small assistant edits.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `rel_path` | `dynamic` | — | Path associated with rel. |
| `old_text` | `dynamic` | — | old_text value consumed by this operation. |
| `new_text` | `dynamic` | — | new_text value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1373)

<a id="function-function-assistant-resolve-project-tool-path-function-assistant-resolve-project-tool-path-st-rel-path-src-main-ml-1278915215"></a>
### _assistant_resolve_project_tool_path

```ml
function _assistant_resolve_project_tool_path(st, rel_path)
```

Resolve a tool path against the project root and reject paths outside it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `rel_path` | `dynamic` | — | Path associated with rel. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1308)

<a id="function-function-assistant-selection-text-function-assistant-selection-text-st-src-main-ml-848158542"></a>
### _assistant_selection_text

```ml
function _assistant_selection_text(st)
```

Return current selection or cursor context.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1474)

<a id="function-function-assistant-send-function-assistant-send-st-src-main-ml-775016238"></a>
### _assistant_send

```ml
function _assistant_send(st)
```

Handle one assistant prompt through local read-only tooling.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1596)

<a id="function-function-assistant-show-context-function-assistant-show-context-st-src-main-ml-2096636560"></a>
### _assistant_show_context

```ml
function _assistant_show_context(st)
```

Show assistant tool context in the assistant panel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1661)

<a id="function-function-assistant-symbols-text-function-assistant-symbols-text-st-query-src-main-ml-434226332"></a>
### _assistant_symbols_text

```ml
function _assistant_symbols_text(st, query)
```

Return project symbols matching a query in assistant-friendly text form.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `query` | `dynamic` | — | query value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1434)

<a id="function-function-assistant-sync-written-file-function-assistant-sync-written-file-st-path-text-src-main-ml-1955420686"></a>
### _assistant_sync_written_file

```ml
function _assistant_sync_written_file(st, path, text)
```

Keep open editor state in sync after an assistant file write.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1329)

<a id="function-function-assistant-tool-context-function-assistant-tool-context-st-src-main-ml-1205491374"></a>
### _assistant_tool_context

```ml
function _assistant_tool_context(st)
```

Return the current assistant tool context assembled by the AI module.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1272)

<a id="function-function-assistant-write-project-file-function-assistant-write-project-file-st-rel-path-content-src-main-ml-1077274930"></a>
### _assistant_write_project_file

```ml
function _assistant_write_project_file(st, rel_path, content)
```

Write an assistant-provided project file after project-boundary validation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `rel_path` | `dynamic` | — | Path associated with rel. |
| `content` | `dynamic` | — | content value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1354)

<a id="function-function-assistant-write-tools-enabled-function-assistant-write-tools-enabled-st-src-main-ml-1874810510"></a>
### _assistant_write_tools_enabled

```ml
function _assistant_write_tools_enabled(st)
```

Return true when assistant tools may modify project files.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1319)

<a id="function-function-autocomplete-function-autocomplete-st-src-main-ml-1355203952"></a>
### _autocomplete

```ml
function _autocomplete(st)
```

Return the autocomplete.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6013)

<a id="function-function-basename-function-basename-path-src-main-ml-1671612980"></a>
### _basename

```ml
function _basename(path)
```

Return the file name portion of a path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L820)

<a id="function-function-build-project-function-build-project-st-src-main-ml-817561290"></a>
### _build_project

```ml
function _build_project(st)
```

Build project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3810)

<a id="global-global-buildstart-buildstart-src-main-ml-365348809"></a>
### _buildStart

```ml
_buildStart
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1080)

<a id="function-function-caret-status-text-function-caret-status-text-st-src-main-ml-1924560030"></a>
### _caret_status_text

```ml
function _caret_status_text(st)
```

Return the caret status text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8632)

<a id="function-function-check-editor-dirty-function-check-editor-dirty-st-src-main-ml-2093041946"></a>
### _check_editor_dirty

```ml
function _check_editor_dirty(st)
```

Check editor dirty.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3080)

<a id="function-function-clean-project-function-clean-project-st-src-main-ml-1882043930"></a>
### _clean_project

```ml
function _clean_project(st)
```

Clean project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4234)

<a id="function-function-close-all-tabs-function-close-all-tabs-st-src-main-ml-236750150"></a>
### _close_all_tabs

```ml
function _close_all_tabs(st)
```

Close all tabs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7962)

<a id="function-function-close-current-tab-function-close-current-tab-st-src-main-ml-1932962966"></a>
### _close_current_tab

```ml
function _close_current_tab(st)
```

Close the active editor tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7900)

<a id="function-function-close-other-tabs-function-close-other-tabs-st-src-main-ml-2031262628"></a>
### _close_other_tabs

```ml
function _close_other_tabs(st)
```

Close other tabs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7906)

<a id="function-function-close-tab-function-close-tab-st-idx-src-main-ml-1621358731"></a>
### _close_tab

```ml
function _close_tab(st, idx)
```

Close tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `idx` | `dynamic` | — | idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7814)

<a id="function-function-command-palette-ids-function-command-palette-ids-src-main-ml-1880811487"></a>
### _command_palette_ids

```ml
function _command_palette_ids()
```

Return the command IDs exposed by the command palette.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6057)

<a id="function-function-compile-source-function-compile-source-st-mode-src-main-ml-836485343"></a>
### _compile_source

```ml
function _compile_source(st, mode)
```

Compile the generated wrapper with the selected build profile and import paths.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `mode` | `dynamic` | — | Requested operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3659)

<a id="function-function-compiler-log-function-compiler-log-st-value-activate-src-main-ml-1142815112"></a>
### _compiler_log

```ml
function _compiler_log(st, value, activate)
```

Keep the latest compiler transcript available after a chained run or test.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |
| `activate` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1089)

<a id="global-global-compileroutput-compileroutput-src-main-ml-2122942213"></a>
### _compilerOutput

```ml
_compilerOutput
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1079)

<a id="function-function-compiling-function-compiling-mode-src-main-ml-1331167490"></a>
### _compiling

```ml
function _compiling(mode)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mode` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1083)

<a id="function-function-completion-display-text-function-completion-display-text-st-item-src-main-ml-515642563"></a>
### _completion_display_text

```ml
function _completion_display_text(st, item)
```

Return the popup display text for a completion item.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `item` | `dynamic` | — | item value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5903)

<a id="function-function-completion-insert-text-function-completion-insert-text-item-prefix-src-main-ml-1807631268"></a>
### _completion_insert_text

```ml
function _completion_insert_text(item, prefix)
```

Return the text to insert for a completion item.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `item` | `dynamic` | — | item value consumed by this operation. |
| `prefix` | `dynamic` | — | prefix value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5916)

<a id="function-function-completion-item-label-function-completion-item-label-item-src-main-ml-2080472914"></a>
### _completion_item_label

```ml
function _completion_item_label(item)
```

Return the user-facing label for a completion item.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `item` | `dynamic` | — | item value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5890)

<a id="function-function-confirm-close-function-confirm-close-st-only-1-keep-1-src-main-ml-636365651"></a>
### _confirm_close

```ml
function _confirm_close(st, only = -1, keep = -1)
```

Collect decisions before saving anything. The caller closes tabs only on success.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `only` | `dynamic` | <code>&#45;1</code> | Index of the single tab being closed, or -1 for a group. |
| `keep` | `dynamic` | <code>&#45;1</code> | Index of a tab excluded from the group. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3360)

<a id="function-function-copy-path-recursive-function-copy-path-recursive-src-dest-src-main-ml-207467447"></a>
### _copy_path_recursive

```ml
function _copy_path_recursive(src, dest)
```

Copy path recursive.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `src` | `dynamic` | — | src value consumed by this operation. |
| `dest` | `dynamic` | — | dest value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8134)

<a id="function-function-copy-tree-item-function-copy-tree-item-st-src-main-ml-1550352320"></a>
### _copy_tree_item

```ml
function _copy_tree_item(st)
```

Copy tree item.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8453)

<a id="function-function-create-markdown-view-function-create-markdown-view-st-src-main-ml-1132134868"></a>
### _create_markdown_view

```ml
function _create_markdown_view(st)
```

Create a hidden RichEdit view used to cache one rendered Markdown tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L986)

<a id="function-function-create-menus-function-create-menus-src-main-ml-1273555695"></a>
### _create_menus

```ml
function _create_menus()
```

Create menus.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2557)

<a id="function-function-create-state-function-create-state-root-src-main-ml-1123921625"></a>
### _create_state

```ml
function _create_state(root)
```

Create state.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | root value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7587)

<a id="function-function-ctrl-down-function-ctrl-down-src-main-ml-976891319"></a>
### _ctrl_down

```ml
function _ctrl_down()
```

Return the control down.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7728)

<a id="function-function-current-nav-location-function-current-nav-location-st-src-main-ml-600292210"></a>
### _current_nav_location

```ml
function _current_nav_location(st)
```

Return the current editor location for navigation history.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1679)

<a id="function-function-debug-breakpoint-key-function-debug-breakpoint-key-st-file-line-no-src-main-ml-277471536"></a>
### _debug_breakpoint_key

```ml
function _debug_breakpoint_key(st, file, line_no)
```

Normalize a source file and line to the debugger's breakpoint key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `file` | `dynamic` | — | Source path. |
| `line_no` | `dynamic` | — | One-based source line. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3885)

<a id="function-function-debug-condition-function-debug-condition-st-src-main-ml-414647558"></a>
### _debug_condition

```ml
function _debug_condition(st)
```

Edit a condition or create a new breakpoint at the cursor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3866)

<a id="function-function-debug-dir-function-debug-dir-st-src-main-ml-256246982"></a>
### _debug_dir

```ml
function _debug_dir(st)
```

Return the per-project debug-control directory.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3839)

<a id="function-function-debug-inspect-function-debug-inspect-st-src-main-ml-32082962"></a>
### _debug_inspect

```ml
function _debug_inspect(st)
```

Inspect the current frame or prepare watches for the next stop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3852)

<a id="function-function-debug-line-numbers-text-function-debug-line-numbers-text-st-first-count-src-main-ml-632644601"></a>
### _debug_line_numbers_text

```ml
function _debug_line_numbers_text(st, first, count)
```

Render source breakpoint and stopped-line markers beside editor line numbers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `first` | `dynamic` | — | Zero-based top row. |
| `count` | `dynamic` | — | Visible editor line count. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8579)

<a id="function-function-debug-poll-break-function-debug-poll-break-st-log-text-src-main-ml-23145374"></a>
### _debug_poll_break

```ml
function _debug_poll_break(st, log_text)
```

Navigate to a newly reported source-level debugger stop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `log_text` | `dynamic` | — | Captured debugger output. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4392)

<a id="function-function-debug-resume-function-debug-resume-st-command-src-main-ml-338838361"></a>
### _debug_resume

```ml
function _debug_resume(st, command)
```

Continue to the next breakpoint or step to the next source probe.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `command` | `dynamic` | — | continue, step, over or out. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4012)

<a id="function-function-debug-runner-function-debug-runner-src-main-ml-1127295133"></a>
### _debug_runner

```ml
function _debug_runner()
```

Locate the bundled native runner beside the IDE.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3939)

<a id="function-function-debug-settings-function-debug-settings-st-src-main-ml-848055558"></a>
### _debug_settings

```ml
function _debug_settings(st)
```

Keep watch expressions and conditions with the current user's project preferences.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3845)

<a id="function-function-debug-show-breakpoints-function-debug-show-breakpoints-st-src-main-ml-680379680"></a>
### _debug_show_breakpoints

```ml
function _debug_show_breakpoints(st)
```

List active source breakpoints and let users jump to them.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4082)

<a id="function-function-debug-show-stack-function-debug-show-stack-st-src-main-ml-1611878760"></a>
### _debug_show_stack

```ml
function _debug_show_stack(st)
```

Show the call stack at the current source stop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4024)

<a id="function-function-debug-show-variables-function-debug-show-variables-st-src-main-ml-1902089318"></a>
### _debug_show_variables

```ml
function _debug_show_variables(st)
```

Show the runtime values captured at the current source stop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4063)

<a id="function-function-debug-source-path-function-debug-source-path-st-path-src-main-ml-1544807559"></a>
### _debug_source_path

```ml
function _debug_source_path(st, path)
```

Resolve a debugger source path from project-relative or absolute GDB output.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `path` | `dynamic` | — | Reported source path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3892)

<a id="function-function-debug-start-function-debug-start-st-native-false-generated-false-snapshots-false-src-main-ml-42025605"></a>
### _debug_start

```ml
function _debug_start(st, native = false, generated = false, snapshots = false)
```

Compile and launch a source-level debug session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `native` | `dynamic` | <code>false</code> | Select the built-in source debugger. |
| `generated` | `dynamic` | <code>false</code> | Include MiniGui sources for a generated application. |
| `snapshots` | `dynamic` | <code>false</code> | Capture locals in a private native debug build. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3952)

<a id="function-function-debug-toggle-breakpoint-function-debug-toggle-breakpoint-st-src-main-ml-599367134"></a>
### _debug_toggle_breakpoint

```ml
function _debug_toggle_breakpoint(st)
```

Toggle a source-line breakpoint at the editor caret.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3916)

<a id="function-function-default-root-function-default-root-args-src-main-ml-312573278"></a>
### _default_root

```ml
function _default_root(args)
```

Return the default project root used at startup.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command-line or caller-supplied arguments. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9855)

<a id="function-function-delete-path-recursive-function-delete-path-recursive-path-src-main-ml-2062469630"></a>
### _delete_path_recursive

```ml
function _delete_path_recursive(path)
```

Delete path recursive.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8161)

<a id="function-function-delete-tree-item-function-delete-tree-item-st-src-main-ml-778002360"></a>
### _delete_tree_item

```ml
function _delete_tree_item(st)
```

Delete tree item.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8438)

<a id="function-function-design-form-function-design-form-st-path-src-main-ml-1520914519"></a>
### _design_form

```ml
function _design_form(st, path)
```

Open a MiniGui form without replacing the active editor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `path` | `dynamic` | — | Local file path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2920)

<a id="function-function-destroy-all-markdown-views-function-destroy-all-markdown-views-st-src-main-ml-559407690"></a>
### _destroy_all_markdown_views

```ml
function _destroy_all_markdown_views(st)
```

Destroy all cached Markdown views.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1006)

<a id="function-function-destroy-markdown-view-function-destroy-markdown-view-view-src-main-ml-706470744"></a>
### _destroy_markdown_view

```ml
function _destroy_markdown_view(view)
```

Destroy a cached Markdown view when its tab is removed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | view value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1000)

<a id="function-function-diagnostic-near-log-line-function-diagnostic-near-log-line-lines-line-idx-src-main-ml-321296060"></a>
### _diagnostic_near_log_line

```ml
function _diagnostic_near_log_line(lines, line_idx)
```

Find the diagnostic associated with a result-log line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `lines` | `dynamic` | — | lines value consumed by this operation. |
| `line_idx` | `dynamic` | — | line_idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1895)

<a id="function-function-dirty-tab-names-function-dirty-tab-names-st-src-main-ml-1958523406"></a>
### _dirty_tab_names

```ml
function _dirty_tab_names(st)
```

Return the dirty tab names.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3324)

<a id="function-function-display-to-source-line-function-display-to-source-line-text-folds-display-line-src-main-ml-578233489"></a>
### _display_to_source_line

```ml
function _display_to_source_line(text, folds, display_line)
```

Map a visible editor line back to its original source line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `folds` | `dynamic` | — | folds value consumed by this operation. |
| `display_line` | `dynamic` | — | display_line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2058)

<a id="function-function-edit-copy-function-edit-copy-st-src-main-ml-933702714"></a>
### _edit_copy

```ml
function _edit_copy(st)
```

Send the copy operation to a edit control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7450)

<a id="function-function-edit-cut-function-edit-cut-st-src-main-ml-1319391898"></a>
### _edit_cut

```ml
function _edit_cut(st)
```

Send the cut operation to a edit control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7441)

<a id="function-function-edit-paste-function-edit-paste-st-src-main-ml-1669736348"></a>
### _edit_paste

```ml
function _edit_paste(st)
```

Send the paste operation to a edit control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7458)

<a id="function-function-edit-redo-function-edit-redo-st-src-main-ml-79510078"></a>
### _edit_redo

```ml
function _edit_redo(st)
```

Send the redo operation to a edit control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7530)

<a id="function-function-edit-select-all-function-edit-select-all-st-src-main-ml-2037089086"></a>
### _edit_select_all

```ml
function _edit_select_all(st)
```

Send the select all operation to a edit control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7467)

<a id="function-function-edit-undo-function-edit-undo-st-src-main-ml-2128150322"></a>
### _edit_undo

```ml
function _edit_undo(st)
```

Send the undo operation to a edit control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7509)

<a id="function-function-editor-command-function-editor-command-st-id-src-main-ml-724408305"></a>
### _editor_command

```ml
function _editor_command(st, id)
```

Dispatch gestures from keyboard, menu or palette.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `id` | `dynamic` | — | Editor command identifier. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5771)

<a id="function-function-editor-display-text-function-editor-display-text-text-src-main-ml-1839864682"></a>
### _editor_display_text

```ml
function _editor_display_text(text)
```

Convert internal editor text to the display form expected by RichEdit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1952)

<a id="function-function-editor-replace-function-editor-replace-st-value-caret-src-main-ml-1383489208"></a>
### _editor_replace

```ml
function _editor_replace(st, value, caret)
```

Replace the active source in one undo step.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `value` | `dynamic` | — | Replacement document text. |
| `caret` | `dynamic` | — | Caret offset after the edit. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5682)

<a id="function-function-editor-search-function-editor-search-st-id-src-main-ml-1763221053"></a>
### _editor_search

```ml
function _editor_search(st, id)
```

Present project matches or stage replacements in unsaved tabs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `id` | `dynamic` | — | Editor command identifier. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5709)

<a id="function-function-effective-compiler-function-effective-compiler-st-src-main-ml-1703856018"></a>
### _effective_compiler

```ml
function _effective_compiler(st)
```

Return the effective compiler.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2496)

<a id="function-function-ensure-markdown-view-slots-function-ensure-markdown-view-slots-st-src-main-ml-1258654872"></a>
### _ensure_markdown_view_slots

```ml
function _ensure_markdown_view_slots(st)
```

Ensure the Markdown view cache arrays match the open tab list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1016)

<a id="function-function-entry-file-function-entry-file-p-src-main-ml-1659885693"></a>
### _entry_file

```ml
function _entry_file(p)
```

Return the entry file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2758)

<a id="function-function-find-fold-end-function-find-fold-end-lines-start-line-src-main-ml-1195746453"></a>
### _find_fold_end

```ml
function _find_fold_end(lines, start_line)
```

Find the matching end line for a fold starting at start_line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `lines` | `dynamic` | — | lines value consumed by this operation. |
| `start_line` | `dynamic` | — | start_line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2012)

<a id="function-function-find-next-function-find-next-st-src-main-ml-1072890150"></a>
### _find_next

```ml
function _find_next(st)
```

Find next.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7366)

<a id="function-function-find-next-in-editor-function-find-next-in-editor-st-query-src-main-ml-1321585178"></a>
### _find_next_in_editor

```ml
function _find_next_in_editor(st, query)
```

Find next in editor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `query` | `dynamic` | — | query value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7263)

<a id="function-function-find-references-function-find-references-st-src-main-ml-1292080110"></a>
### _find_references

```ml
function _find_references(st)
```

Find references for the current symbol-like word.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6998)

<a id="function-function-find-symbol-function-find-symbol-index-name-src-main-ml-1841440104"></a>
### _find_symbol

```ml
function _find_symbol(index, name)
```

Find symbol.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Zero-based index of the affected item. |
| `name` | `dynamic` | — | Name of the affected item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7386)

<a id="function-function-find-workspace-tool-function-find-workspace-tool-st-relative-path-src-main-ml-634076952"></a>
### _find_workspace_tool

```ml
function _find_workspace_tool(st, relative_path)
```

Find a workspace tool relative to the project, IDE executable, or launch directory.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `relative_path` | `dynamic` | — | Workspace-relative tool path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3438)

<a id="function-function-first-project-file-function-first-project-file-p-src-main-ml-377292685"></a>
### _first_project_file

```ml
function _first_project_file(p)
```

Return the first project file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2743)

<a id="function-function-fold-end-at-function-fold-end-at-folds-source-line-src-main-ml-126617131"></a>
### _fold_end_at

```ml
function _fold_end_at(folds, source_line)
```

Return the fold end at the requested location.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `folds` | `dynamic` | — | folds value consumed by this operation. |
| `source_line` | `dynamic` | — | source_line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1979)

<a id="function-function-fold-end-kind-function-fold-end-kind-line-src-main-ml-1508690901"></a>
### _fold_end_kind

```ml
function _fold_end_kind(line)
```

Return the fold end kind.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1999)

<a id="function-function-fold-index-at-function-fold-index-at-folds-source-line-src-main-ml-732935307"></a>
### _fold_index_at

```ml
function _fold_index_at(folds, source_line)
```

Return the fold index at the requested location.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `folds` | `dynamic` | — | folds value consumed by this operation. |
| `source_line` | `dynamic` | — | source_line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1966)

<a id="function-function-fold-start-kind-function-fold-start-kind-line-src-main-ml-267904513"></a>
### _fold_start_kind

```ml
function _fold_start_kind(line)
```

Return the fold start kind.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1987)

<a id="function-function-follow-markdown-link-function-follow-markdown-link-st-x-y-src-main-ml-687350089"></a>
### _follow_markdown_link

```ml
function _follow_markdown_link(st, x, y)
```

Follow a Markdown link to another local page, an anchor, or an external file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `x` | `dynamic` | — | Horizontal click coordinate. |
| `y` | `dynamic` | — | Vertical click coordinate. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3005)

<a id="function-function-format-build-log-function-format-build-log-st-log-text-running-exit-code-src-main-ml-1097486985"></a>
### _format_build_log

```ml
function _format_build_log(st, log_text, running, exit_code)
```

Format build log.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `log_text` | `dynamic` | — | log_text value consumed by this operation. |
| `running` | `dynamic` | — | running value consumed by this operation. |
| `exit_code` | `dynamic` | — | exit_code value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4313)

<a id="function-function-format-current-function-format-current-st-src-main-ml-1359701830"></a>
### _format_current

```ml
function _format_current(st)
```

Format a copy of the active buffer using the compiler's Classic/Modern formatter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5695)

<a id="function-function-generate-minidoc-function-generate-minidoc-st-src-main-ml-842647414"></a>
### _generate_minidoc

```ml
function _generate_minidoc(st)
```

Generate MiniDoc for the active project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3546)

<a id="function-function-generate-pixels-catalog-function-generate-pixels-catalog-st-preview-src-main-ml-1824888726"></a>
### _generate_pixels_catalog

```ml
function _generate_pixels_catalog(st, preview)
```

Build the local asset catalog and optional visual gallery.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `preview` | `dynamic` | — | Open the visual gallery after generation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3529)

<a id="function-function-git-commit-dialog-function-git-commit-dialog-st-src-main-ml-961948934"></a>
### _git_commit_dialog

```ml
function _git_commit_dialog(st)
```

Prompt for a commit subject and write exactly the staged index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9185)

<a id="function-function-git-selected-file-function-git-selected-file-st-src-main-ml-302998110"></a>
### _git_selected_file

```ml
function _git_selected_file(st)
```

Return the Git file selected in Changes, or the active source file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8985)

<a id="function-function-git-show-diff-function-git-show-diff-st-staged-src-main-ml-172459936"></a>
### _git_show_diff

```ml
function _git_show_diff(st, staged)
```

Open a read-only virtual tab with a native Git line diff.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `staged` | `dynamic` | — | Whether to compare HEAD against the index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9103)

<a id="function-function-git-show-history-function-git-show-history-st-src-main-ml-1097244222"></a>
### _git_show_history

```ml
function _git_show_history(st)
```

Display the first-parent local commit history.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9157)

<a id="function-function-git-show-status-function-git-show-status-st-src-main-ml-691273686"></a>
### _git_show_status

```ml
function _git_show_status(st)
```

Show staged, working, and untracked paths from the native MiniLang engine.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8996)

<a id="function-function-git-stage-selected-function-git-stage-selected-st-src-main-ml-877826566"></a>
### _git_stage_selected

```ml
function _git_stage_selected(st)
```

Stage a selected file or its removal from the worktree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9125)

<a id="function-function-git-unstage-selected-function-git-unstage-selected-st-src-main-ml-1955988232"></a>
### _git_unstage_selected

```ml
function _git_unstage_selected(st)
```

Restore the selected path in the index from HEAD.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9143)

<a id="function-function-git-workbench-function-git-workbench-st-id-src-main-ml-587881509"></a>
### _git_workbench

```ml
function _git_workbench(st, id)
```

Keep review operations separate from staging and from branch changes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `id` | `dynamic` | — | Selected Git command ID. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9031)

<a id="function-function-goto-bookmark-function-goto-bookmark-st-step-src-main-ml-531822804"></a>
### _goto_bookmark

```ml
function _goto_bookmark(st, step)
```

Jump to the next or previous session bookmark.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `step` | `dynamic` | — | step value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1821)

<a id="function-function-goto-definition-function-goto-definition-st-src-main-ml-1142371270"></a>
### _goto_definition

```ml
function _goto_definition(st)
```

Move the editor caret to definition.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7408)

<a id="function-function-goto-line-col-function-goto-line-col-st-line-no-col-no-src-main-ml-896558158"></a>
### _goto_line_col

```ml
function _goto_line_col(st, line_no, col_no)
```

Move the editor caret to line col.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `line_no` | `dynamic` | — | line_no value consumed by this operation. |
| `col_no` | `dynamic` | — | col_no value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7124)

<a id="function-function-goto-line-number-function-goto-line-number-st-line-no-src-main-ml-889140700"></a>
### _goto_line_number

```ml
function _goto_line_number(st, line_no)
```

Move the editor caret to line number.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `line_no` | `dynamic` | — | line_no value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7133)

<a id="function-function-guard-no-dirty-function-guard-no-dirty-st-action-name-src-main-ml-1943146140"></a>
### _guard_no_dirty

```ml
function _guard_no_dirty(st, action_name)
```

Guard no dirty.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `action_name` | `dynamic` | — | action_name value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3348)

<a id="function-function-handle-command-function-handle-command-st-msg-src-main-ml-1588832023"></a>
### _handle_command

```ml
function _handle_command(st, msg)
```

Handle command.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `msg` | `dynamic` | — | msg value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9412)

<a id="function-function-handle-context-menu-function-handle-context-menu-st-src-main-ml-281597994"></a>
### _handle_context_menu

```ml
function _handle_context_menu(st)
```

Handle context menu.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8968)

<a id="function-function-handle-context-menu-at-function-handle-context-menu-at-st-mx-my-src-main-ml-1767988033"></a>
### _handle_context_menu_at

```ml
function _handle_context_menu_at(st, mx, my)
```

Handle context menu at.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8962)

<a id="function-function-handle-context-menu-at-force-function-handle-context-menu-at-force-st-mx-my-force-src-main-ml-1819419538"></a>
### _handle_context_menu_at_force

```ml
function _handle_context_menu_at_force(st, mx, my, force)
```

Handle context menu at the force.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |
| `force` | `dynamic` | — | force value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8938)

<a id="function-function-handle-hotkeys-function-handle-hotkeys-st-src-main-ml-24960216"></a>
### _handle_hotkeys

```ml
function _handle_hotkeys(st)
```

Handle hotkeys.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9556)

<a id="function-function-handle-set-cursor-function-handle-set-cursor-st-msg-src-main-ml-1525399997"></a>
### _handle_set_cursor

```ml
function _handle_set_cursor(st, msg)
```

Handle set cursor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `msg` | `dynamic` | — | msg value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9469)

<a id="function-function-handle-syscommand-function-handle-syscommand-st-msg-src-main-ml-635825021"></a>
### _handle_syscommand

```ml
function _handle_syscommand(st, msg)
```

Handle syscommand.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `msg` | `dynamic` | — | msg value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9527)

<a id="function-function-handle-tab-selection-function-handle-tab-selection-st-src-main-ml-1548112314"></a>
### _handle_tab_selection

```ml
function _handle_tab_selection(st)
```

Handle tab selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7770)

<a id="function-function-handle-window-button-function-handle-window-button-st-hit-src-main-ml-1023682507"></a>
### _handle_window_button

```ml
function _handle_window_button(st, hit)
```

Handle window button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `hit` | `dynamic` | — | hit value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9503)

<a id="function-function-has-dirty-tabs-function-has-dirty-tabs-st-src-main-ml-1928797524"></a>
### _has_dirty_tabs

```ml
function _has_dirty_tabs(st)
```

Return true when any open tab has unsaved changes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3341)

<a id="function-function-has-disabled-phase-function-has-disabled-phase-phases-name-src-main-ml-800134386"></a>
### _has_disabled_phase

```ml
function _has_disabled_phase(phases, name)
```

Return whether a recovery phase is already disabled.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `phases` | `dynamic` | — | Disabled phase names. |
| `name` | `dynamic` | — | Phase to find. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1190)

<a id="function-function-has-open-path-under-function-has-open-path-under-st-path-src-main-ml-1207731887"></a>
### _has_open_path_under

```ml
function _has_open_path_under(st, path)
```

Return true when open path under.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8094)

<a id="function-function-hide-autocomplete-function-hide-autocomplete-st-src-main-ml-350476678"></a>
### _hide_autocomplete

```ml
function _hide_autocomplete(st)
```

Hide autocomplete.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5837)

<a id="function-function-hide-markdown-views-except-function-hide-markdown-views-except-st-keep-idx-src-main-ml-25152705"></a>
### _hide_markdown_views_except

```ml
function _hide_markdown_views_except(st, keep_idx)
```

Hide every cached Markdown view except the requested tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `keep_idx` | `dynamic` | — | keep_idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1037)

<a id="function-function-initial-find-text-function-initial-find-text-st-src-main-ml-1869683366"></a>
### _initial_find_text

```ml
function _initial_find_text(st)
```

Return the initial find text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7249)

<a id="function-function-initial-symbol-search-text-function-initial-symbol-search-text-st-src-main-ml-142189424"></a>
### _initial_symbol_search_text

```ml
function _initial_symbol_search_text(st)
```

Return the initial symbol search text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6506)

<a id="function-function-inline-action-function-inline-action-st-fix-mode-src-main-ml-402249915"></a>
### _inline_action

```ml
function _inline_action(st, fix_mode)
```

Show active-file compiler diagnostics or apply one confirmed fix as an undoable edit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `fix_mode` | `dynamic` | — | Apply a suggestion on the caret line. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5799)

<a id="function-function-invalidate-highlight-function-invalidate-highlight-st-src-main-ml-2127992256"></a>
### _invalidate_highlight

```ml
function _invalidate_highlight(st)
```

Clear cached syntax highlighting so it will be recomputed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L934)

<a id="function-function-invalidate-markdown-view-function-invalidate-markdown-view-st-idx-src-main-ml-1398792731"></a>
### _invalidate_markdown_view

```ml
function _invalidate_markdown_view(st, idx)
```

Mark one cached Markdown view stale without destroying the rendered document cache.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `idx` | `dynamic` | — | idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1050)

<a id="function-function-is-abs-function-is-abs-path-src-main-ml-1295470934"></a>
### _is_abs

```ml
function _is_abs(path)
```

Return true when a path is already absolute.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L803)

<a id="function-function-is-generated-editor-path-function-is-generated-editor-path-path-src-main-ml-1104378632"></a>
### _is_generated_editor_path

```ml
function _is_generated_editor_path(path)
```

Return true when a tab shows generated editor text instead of editable source.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L860)

<a id="function-function-is-markdown-path-function-is-markdown-path-path-src-main-ml-386481376"></a>
### _is_markdown_path

```ml
function _is_markdown_path(path)
```

Return true when a path names a Markdown document.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L846)

<a id="function-function-is-readonly-tab-path-function-is-readonly-tab-path-path-src-main-ml-610721950"></a>
### _is_readonly_tab_path

```ml
function _is_readonly_tab_path(path)
```

Return true when a tab path is read-only.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L854)

<a id="function-function-is-test-file-path-function-is-test-file-path-path-src-main-ml-287009850"></a>
### _is_test_file_path

```ml
function _is_test_file_path(path)
```

Return true when a path looks like a MiniLang test file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4120)

<a id="function-function-is-virtual-doc-path-function-is-virtual-doc-path-path-src-main-ml-1200992914"></a>
### _is_virtual_doc_path

```ml
function _is_virtual_doc_path(path)
```

Return true when a path refers to a built-in virtual document.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L840)

<a id="function-function-is-word-char-function-is-word-char-ch-src-main-ml-1018606672"></a>
### _is_word_char

```ml
function _is_word_char(ch)
```

Return true when a character belongs to an editor word.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | ch value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5631)

<a id="function-function-join-imports-function-join-imports-imports-src-main-ml-530298815"></a>
### _join_imports

```ml
function _join_imports(imports)
```

Join imports.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `imports` | `dynamic` | — | imports value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2545)

<a id="function-function-jump-to-line-col-function-jump-to-line-col-st-line-no-col-no-src-main-ml-1027528648"></a>
### _jump_to_line_col

```ml
function _jump_to_line_col(st, line_no, col_no)
```

Move the editor caret to line col.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `line_no` | `dynamic` | — | line_no value consumed by this operation. |
| `col_no` | `dynamic` | — | col_no value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7101)

<a id="function-function-key-pressed-function-key-pressed-st-vk-src-main-ml-744012791"></a>
### _key_pressed

```ml
function _key_pressed(st, vk)
```

Return the key pressed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `vk` | `dynamic` | — | vk value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7715)

<a id="function-function-language-help-path-function-language-help-path-st-src-main-ml-1596887068"></a>
### _language_help_path

```ml
function _language_help_path(st)
```

Return the language help path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5525)

<a id="function-function-language-snapshot-function-language-snapshot-st-src-main-ml-503559694"></a>
### _language_snapshot

```ml
function _language_snapshot(st)
```

Build a project language snapshot using the current open editor buffers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1394)

<a id="function-function-layout-function-layout-st-src-main-ml-191920880"></a>
### _layout

```ml
function _layout(st)
```

Arrange the MiniGui dock regions for the current document.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7701)

<a id="function-function-line-label-function-line-label-line-no-marker-src-main-ml-1249255787"></a>
### _line_label

```ml
function _line_label(line_no, marker)
```

Return the line label.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line_no` | `dynamic` | — | line_no value consumed by this operation. |
| `marker` | `dynamic` | — | marker value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8535)

<a id="function-function-live-diagnostics-key-function-live-diagnostics-key-st-src-main-ml-1122687862"></a>
### _live_diagnostics_key

```ml
function _live_diagnostics_key(st)
```

Return a key that invalidates the active-file live diagnostics cache.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8647)

<a id="function-function-load-assistant-allow-insecure-tls-function-load-assistant-allow-insecure-tls-p-src-main-ml-858354285"></a>
### _load_assistant_allow_insecure_tls

```ml
function _load_assistant_allow_insecure_tls(p)
```

Load whether assistant HTTPS certificate validation may be relaxed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2406)

<a id="function-function-load-assistant-api-key-function-load-assistant-api-key-p-src-main-ml-1526661587"></a>
### _load_assistant_api_key

```ml
function _load_assistant_api_key(p)
```

Load the optional direct assistant API key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2388)

<a id="function-function-load-assistant-api-key-env-function-load-assistant-api-key-env-p-src-main-ml-1049790111"></a>
### _load_assistant_api_key_env

```ml
function _load_assistant_api_key_env(p)
```

Load assistant API key environment variable name.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2382)

<a id="function-function-load-assistant-api-key-mode-function-load-assistant-api-key-mode-p-src-main-ml-1414728929"></a>
### _load_assistant_api_key_mode

```ml
function _load_assistant_api_key_mode(p)
```

Load whether the assistant API key is read from an environment variable or config.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2376)

<a id="function-function-load-assistant-base-url-function-load-assistant-base-url-p-src-main-ml-508941741"></a>
### _load_assistant_base_url

```ml
function _load_assistant_base_url(p)
```

Load assistant base URL.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2370)

<a id="function-function-load-assistant-model-function-load-assistant-model-p-src-main-ml-9244233"></a>
### _load_assistant_model

```ml
function _load_assistant_model(p)
```

Load assistant model.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2394)

<a id="function-function-load-assistant-provider-function-load-assistant-provider-p-src-main-ml-966527369"></a>
### _load_assistant_provider

```ml
function _load_assistant_provider(p)
```

Load assistant provider.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2364)

<a id="function-function-load-assistant-tool-mode-function-load-assistant-tool-mode-p-src-main-ml-415087275"></a>
### _load_assistant_tool_mode

```ml
function _load_assistant_tool_mode(p)
```

Load assistant tool mode.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2400)

<a id="function-function-load-build-config-function-load-build-config-st-src-main-ml-1579889566"></a>
### _load_build_config

```ml
function _load_build_config(st)
```

Load build configuration.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2412)

<a id="function-function-load-build-extra-args-function-load-build-extra-args-p-src-main-ml-1647935005"></a>
### _load_build_extra_args

```ml
function _load_build_extra_args(p)
```

Load build extra args.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2358)

<a id="function-function-load-build-keep-going-function-load-build-keep-going-p-src-main-ml-1384310777"></a>
### _load_build_keep_going

```ml
function _load_build_keep_going(p)
```

Load build keep going.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2336)

<a id="function-function-load-build-max-errors-function-load-build-max-errors-p-src-main-ml-1558007649"></a>
### _load_build_max_errors

```ml
function _load_build_max_errors(p)
```

Load build max errors.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2342)

<a id="function-function-load-build-profile-function-load-build-profile-p-src-main-ml-868623209"></a>
### _load_build_profile

```ml
function _load_build_profile(p)
```

Load build profile.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2296)

<a id="function-function-load-build-subsystem-function-load-build-subsystem-p-src-main-ml-1499050301"></a>
### _load_build_subsystem

```ml
function _load_build_subsystem(p)
```

Load build subsystem.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2350)

<a id="function-function-load-compiler-path-function-load-compiler-path-p-src-main-ml-844049375"></a>
### _load_compiler_path

```ml
function _load_compiler_path(p)
```

Load compiler path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2324)

<a id="function-function-load-theme-mode-function-load-theme-mode-p-src-main-ml-2139519421"></a>
### _load_theme_mode

```ml
function _load_theme_mode(p)
```

Load theme mode.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2304)

<a id="function-function-log-clear-function-log-clear-st-src-main-ml-1544598422"></a>
### _log_clear

```ml
function _log_clear(st)
```

Return the log clear.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7571)

<a id="function-function-log-copy-function-log-copy-st-src-main-ml-235302320"></a>
### _log_copy

```ml
function _log_copy(st)
```

Return the log copy.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7551)

<a id="function-function-log-diagnostic-at-function-log-diagnostic-at-st-x-y-src-main-ml-39743723"></a>
### _log_diagnostic_at

```ml
function _log_diagnostic_at(st, x, y)
```

Return the log diagnostic at the requested location.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1926)

<a id="function-function-log-lines-function-log-lines-text-src-main-ml-714716210"></a>
### _log_lines

```ml
function _log_lines(text)
```

Split the result log into individual display lines.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1885)

<a id="function-function-log-select-all-function-log-select-all-st-src-main-ml-1438328266"></a>
### _log_select_all

```ml
function _log_select_all(st)
```

Return the log select all.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7561)

<a id="function-function-mark-active-dirty-pending-function-mark-active-dirty-pending-st-src-main-ml-40573402"></a>
### _mark_active_dirty_pending

```ml
function _mark_active_dirty_pending(st)
```

Mark the active tab dirty after a pending editor notification.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1060)

<a id="function-function-markdown-view-is-live-function-markdown-view-is-live-view-src-main-ml-1243441284"></a>
### _markdown_view_is_live

```ml
function _markdown_view_is_live(view)
```

Return true when a cached Markdown view handle is still a live window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — | view value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L978)

<a id="function-function-mask-secret-function-mask-secret-text-src-main-ml-221373266"></a>
### _mask_secret

```ml
function _mask_secret(text)
```

Return a redacted value for secrets shown in diagnostics dialogs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4928)

<a id="function-function-minidoc-is-stale-function-minidoc-is-stale-st-path-src-main-ml-1614238197"></a>
### _minidoc_is_stale

```ml
function _minidoc_is_stale(st, path)
```

Return true when generated MiniDoc predates a relevant source file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `path` | `dynamic` | — | Generated Markdown index path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3600)

<a id="function-function-module-source-function-module-source-path-src-main-ml-680738110"></a>
### _module_source

```ml
function _module_source(path)
```

Return the module source.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8118)

<a id="function-function-mouse-over-log-diagnostic-function-mouse-over-log-diagnostic-st-x-y-src-main-ml-33962299"></a>
### _mouse_over_log_diagnostic

```ml
function _mouse_over_log_diagnostic(st, x, y)
```

Return true when the mouse is over a clickable log diagnostic.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1937)

<a id="function-function-move-command-palette-selection-function-move-command-palette-selection-command-list-visible-ids-delta-src-main-ml-1530093710"></a>
### _move_command_palette_selection

```ml
function _move_command_palette_selection(command_list, visible_ids, delta)
```

Move the selected command palette row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `command_list` | `dynamic` | — | command_list value consumed by this operation. |
| `visible_ids` | `dynamic` | — | visible_ids value consumed by this operation. |
| `delta` | `dynamic` | — | delta value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6121)

<a id="function-function-navigate-back-function-navigate-back-st-src-main-ml-884770530"></a>
### _navigate_back

```ml
function _navigate_back(st)
```

Navigate backward through jump history.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1749)

<a id="function-function-navigate-forward-function-navigate-forward-st-src-main-ml-1880854766"></a>
### _navigate_forward

```ml
function _navigate_forward(st)
```

Navigate forward through jump history.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1761)

<a id="function-function-new-project-create-from-dialog-function-new-project-create-from-dialog-dlg-name-edit-parent-edit-kind-combo-default-parent-src-main-ml-151921598"></a>
### _new_project_create_from_dialog

```ml
function _new_project_create_from_dialog(dlg, name_edit, parent_edit, kind_combo, default_parent)
```

Try to create a project from the New Project dialog fields.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dlg` | `dynamic` | — | dlg value consumed by this operation. |
| `name_edit` | `dynamic` | — | name_edit value consumed by this operation. |
| `parent_edit` | `dynamic` | — | parent_edit value consumed by this operation. |
| `kind_combo` | `dynamic` | — | kind_combo value consumed by this operation. |
| `default_parent` | `dynamic` | — | default_parent value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4692)

<a id="function-function-new-standard-project-function-new-standard-project-st-src-main-ml-2134624164"></a>
### _new_standard_project

```ml
function _new_standard_project(st)
```

Create standard project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4725)

<a id="function-function-new-tree-file-function-new-tree-file-st-ext-ml-src-main-ml-792874741"></a>
### _new_tree_file

```ml
function _new_tree_file(st, ext = ".ml")
```

Create tree file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `ext` | `dynamic` | <code>&#34;&#46;ml&#34;</code> | File extension including the leading dot. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8183)

<a id="function-function-new-tree-folder-function-new-tree-folder-st-src-main-ml-1977349258"></a>
### _new_tree_folder

```ml
function _new_tree_folder(st)
```

Create tree folder.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8208)

<a id="function-function-new-tree-test-file-function-new-tree-test-file-st-ext-ml-src-main-ml-2099472185"></a>
### _new_tree_test_file

```ml
function _new_tree_test_file(st, ext = ".ml")
```

Create tree test file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `ext` | `dynamic` | <code>&#34;&#46;ml&#34;</code> | File extension including the leading dot. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8196)

<a id="function-function-norm-path-key-function-norm-path-key-path-src-main-ml-1469665026"></a>
### _norm_path_key

```ml
function _norm_path_key(path)
```

Return the norm path key.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8069)

<a id="function-function-normalize-editor-text-function-normalize-editor-text-text-src-main-ml-1899146826"></a>
### _normalize_editor_text

```ml
function _normalize_editor_text(text)
```

Normalize editor text so RichEdit and MiniLang use the same line endings.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1943)

<a id="function-function-normalize-project-kind-function-normalize-project-kind-value-src-main-ml-591124080"></a>
### _normalize_project_kind

```ml
function _normalize_project_kind(value)
```

Normalize project kind.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | Value consumed or transformed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4670)

<a id="function-function-on-off-function-on-off-value-src-main-ml-946182698"></a>
### _on_off

```ml
function _on_off(value)
```

Return a compact On/Off label for toggle buttons.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | Value consumed or transformed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5044)

<a id="function-function-open-assistant-settings-window-function-open-assistant-settings-window-st-src-main-ml-303035896"></a>
### _open_assistant_settings_window

```ml
function _open_assistant_settings_window(st)
```

Open assistant settings window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5159)

<a id="function-function-open-command-palette-function-open-command-palette-st-src-main-ml-729060748"></a>
### _open_command_palette

```ml
function _open_command_palette(st)
```

Open command palette window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6143)

<a id="function-function-open-compile-settings-window-function-open-compile-settings-window-st-src-main-ml-1999713518"></a>
### _open_compile_settings_window

```ml
function _open_compile_settings_window(st)
```

Open compile settings window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5383)

<a id="function-function-open-designer-function-open-designer-st-src-main-ml-1404666314"></a>
### _open_designer

```ml
function _open_designer(st)
```

Edit the startup form when available, otherwise create a new form.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2903)

<a id="function-function-open-file-function-open-file-st-path-restore-text-false-src-main-ml-1961348491"></a>
### _open_file

```ml
function _open_file(st, path, restore_text = false)
```

Open file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |
| `restore_text` | `dynamic` | <code>false</code> | Open MSON as text when restoring a tab. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2945)

<a id="function-function-open-file-structure-window-function-open-file-structure-window-st-src-main-ml-1715576376"></a>
### _open_file_structure_window

```ml
function _open_file_structure_window(st)
```

Show current file structure.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6595)

<a id="function-function-open-find-window-function-open-find-window-st-src-main-ml-1508121906"></a>
### _open_find_window

```ml
function _open_find_window(st)
```

Open find window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7291)

<a id="function-function-open-goto-line-window-function-open-goto-line-window-st-src-main-ml-1249447094"></a>
### _open_goto_line_window

```ml
function _open_goto_line_window(st)
```

Open goto line window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7152)

<a id="function-function-open-goto-symbol-window-function-open-goto-symbol-window-st-src-main-ml-1726160226"></a>
### _open_goto_symbol_window

```ml
function _open_goto_symbol_window(st)
```

Open goto symbol window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6517)

<a id="function-function-open-language-help-function-open-language-help-st-src-main-ml-824251998"></a>
### _open_language_help

```ml
function _open_language_help(st)
```

Open language help.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5533)

<a id="function-function-open-language-help-search-function-open-language-help-search-st-src-main-ml-1552731006"></a>
### _open_language_help_search

```ml
function _open_language_help_search(st)
```

Open language help search.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5557)

<a id="function-function-open-log-diagnostic-at-function-open-log-diagnostic-at-st-x-y-src-main-ml-2002806539"></a>
### _open_log_diagnostic_at

```ml
function _open_log_diagnostic_at(st, x, y)
```

Open log diagnostic at.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1916)

<a id="function-function-open-nav-location-function-open-nav-location-st-loc-src-main-ml-1124933600"></a>
### _open_nav_location

```ml
function _open_nav_location(st, loc)
```

Open a navigation location without recording a new history entry.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `loc` | `dynamic` | — | loc value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1741)

<a id="function-function-open-problem-location-function-open-problem-location-st-file-line-no-col-no-src-main-ml-223425820"></a>
### _open_problem_location

```ml
function _open_problem_location(st, file, line_no, col_no)
```

Open problem location.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `file` | `dynamic` | — | file value consumed by this operation. |
| `line_no` | `dynamic` | — | line_no value consumed by this operation. |
| `col_no` | `dynamic` | — | col_no value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1856)

<a id="function-function-open-project-dialog-function-open-project-dialog-st-src-main-ml-508812574"></a>
### _open_project_dialog

```ml
function _open_project_dialog(st)
```

Open project dialog.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4662)

<a id="function-function-open-project-file-function-open-project-file-st-path-src-main-ml-1162812783"></a>
### _open_project_file

```ml
function _open_project_file(st, path)
```

Open project file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4579)

<a id="function-function-open-quick-open-window-function-open-quick-open-window-st-src-main-ml-202808096"></a>
### _open_quick_open_window

```ml
function _open_quick_open_window(st)
```

Open quick file window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6324)

<a id="function-function-open-result-selection-function-open-result-selection-st-src-main-ml-725046766"></a>
### _open_result_selection

```ml
function _open_result_selection(st)
```

Open result selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1870)

<a id="function-function-open-selected-tree-file-function-open-selected-tree-file-st-src-main-ml-333962654"></a>
### _open_selected_tree_file

```ml
function _open_selected_tree_file(st)
```

Open selected tree file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7781)

<a id="function-function-open-tree-file-at-function-open-tree-file-at-st-mx-my-src-main-ml-429161815"></a>
### _open_tree_file_at

```ml
function _open_tree_file_at(st, mx, my)
```

Open tree file at.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7758)

<a id="function-function-open-tree-file-index-function-open-tree-file-index-st-idx-src-main-ml-1187143927"></a>
### _open_tree_file_index

```ml
function _open_tree_file_index(st, idx)
```

Open tree file index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `idx` | `dynamic` | — | idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7745)

<a id="function-function-open-virtual-tab-function-open-virtual-tab-st-path-text-src-main-ml-2044004648"></a>
### _open_virtual_tab

```ml
function _open_virtual_tab(st, path, text)
```

Open virtual tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3041)

<a id="global-global-page-page-src-main-ml-1050542337"></a>
### _page

```ml
_page
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L930)

<a id="function-function-panel-activate-function-panel-activate-st-tab-src-main-ml-1791944665"></a>
### _panel_activate

```ml
function _panel_activate(st, tab)
```

Select and restore one of the persistent bottom views.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `tab` | `dynamic` | — | Tab index: Console, Log, Problems, Git, Results, or Assistant. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1113)

<a id="function-function-paste-tree-item-function-paste-tree-item-st-src-main-ml-661176362"></a>
### _paste_tree_item

```ml
function _paste_tree_item(st)
```

Paste tree item.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8463)

<a id="function-function-path-index-function-path-index-paths-path-src-main-ml-175101182"></a>
### _path_index

```ml
function _path_index(paths, path)
```

Return the index of a path in an array, or -1 when absent.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `paths` | `dynamic` | — | paths value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L827)

<a id="function-function-perform-command-function-perform-command-st-id-src-main-ml-1331466893"></a>
### _perform_command

```ml
function _perform_command(st, id)
```

Dispatch a menu, toolbar, or context-menu command.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `id` | `dynamic` | — | Stable identifier of the affected item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9239)

<a id="function-function-perform-palette-command-function-perform-palette-command-st-id-src-main-ml-907337497"></a>
### _perform_palette_command

```ml
function _perform_palette_command(st, id)
```

Dispatch a command selected through the command palette through the normal command path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `id` | `dynamic` | — | Stable identifier of the affected item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6080)

<a id="function-function-phase-disabled-function-phase-disabled-st-phase-src-main-ml-1786171641"></a>
### _phase_disabled

```ml
function _phase_disabled(st, phase)
```

Return whether a repeatedly failing background phase is disabled.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `phase` | `dynamic` | — | Background phase name. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1230)

<a id="function-function-pixels-sdk-function-pixels-sdk-src-main-ml-1434160513"></a>
### _pixels_sdk

```ml
function _pixels_sdk()
```

Locate the SDK source tree for compiling MiniPixels applications.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3493)

<a id="function-function-pixels-tool-function-pixels-tool-src-main-ml-1021076463"></a>
### _pixels_tool

```ml
function _pixels_tool()
```

Locate the optional MiniPixels adapter beside the installed IDE.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3484)

<a id="function-function-poll-build-function-poll-build-st-src-main-ml-2014312196"></a>
### _poll_build

```ml
function _poll_build(st)
```

Poll build_service.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4419)

<a id="function-function-pop-nav-stack-function-pop-nav-stack-stack-src-main-ml-134556125"></a>
### _pop_nav_stack

```ml
function _pop_nav_stack(stack)
```

Return a stack without the last navigation item.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stack` | `dynamic` | — | stack value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1719)

<a id="function-function-pop-snapshot-function-pop-snapshot-stack-src-main-ml-206123363"></a>
### _pop_snapshot

```ml
function _pop_snapshot(stack)
```

Remove the top snapshot from an undo or redo stack.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stack` | `dynamic` | — | stack value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L920)

<a id="function-function-populate-api-key-mode-combo-function-populate-api-key-mode-combo-key-mode-combo-mode-src-main-ml-1222477224"></a>
### _populate_api_key_mode_combo

```ml
function _populate_api_key_mode_combo(key_mode_combo, mode)
```

Populate the API-key source combo box.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key_mode_combo` | `dynamic` | — | key_mode_combo value consumed by this operation. |
| `mode` | `dynamic` | — | Mode selecting the requested behavior. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5103)

<a id="function-function-populate-project-tree-function-populate-project-tree-st-src-main-ml-1662014862"></a>
### _populate_project_tree

```ml
function _populate_project_tree(st)
```

Populate project tree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3129)

<a id="function-function-populate-provider-combo-function-populate-provider-combo-provider-combo-provider-src-main-ml-348447080"></a>
### _populate_provider_combo

```ml
function _populate_provider_combo(provider_combo, provider)
```

Populate the provider type combo box.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `provider_combo` | `dynamic` | — | provider_combo value consumed by this operation. |
| `provider` | `dynamic` | — | provider value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5078)

<a id="function-function-popup-command-function-popup-command-st-menu-mx-my-src-main-ml-812835082"></a>
### _popup_command

```ml
function _popup_command(st, menu, mx, my)
```

Return the popup command.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `menu` | `dynamic` | — | menu value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8792)

<a id="function-function-popup-existing-command-function-popup-existing-command-st-menu-mx-my-src-main-ml-1971134428"></a>
### _popup_existing_command

```ml
function _popup_existing_command(st, menu, mx, my)
```

Return the popup existing command.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `menu` | `dynamic` | — | menu value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8807)

<a id="function-function-profile-compile-args-function-profile-compile-args-st-src-main-ml-2116709654"></a>
### _profile_compile_args

```ml
function _profile_compile_args(st)
```

Add native source symbols for the Debug profile without changing Release builds.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3632)

<a id="function-function-profile-config-value-function-profile-config-value-p-profile-key-default-value-src-main-ml-1756069804"></a>
### _profile_config_value

```ml
function _profile_config_value(p, profile, key, default_value)
```

Return the profile config value.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | p value consumed by this operation. |
| `profile` | `dynamic` | — | profile value consumed by this operation. |
| `key` | `dynamic` | — | key value consumed by this operation. |
| `default_value` | `dynamic` | — | default_value value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2315)

<a id="function-function-project-index-summary-function-project-index-summary-st-src-main-ml-274498982"></a>
### _project_index_summary

```ml
function _project_index_summary(st)
```

Return a compact project index summary.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4716)

<a id="function-function-project-relative-path-function-project-relative-path-st-path-src-main-ml-1906652167"></a>
### _project_relative_path

```ml
function _project_relative_path(st, path)
```

Return the project relative path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5274)

<a id="function-function-provider-combo-index-function-provider-combo-index-provider-src-main-ml-432410792"></a>
### _provider_combo_index

```ml
function _provider_combo_index(provider)
```

Return the combo-box index for a provider type.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `provider` | `dynamic` | — | provider value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5061)

<a id="function-function-provider-from-combo-function-provider-from-combo-provider-combo-src-main-ml-1839556667"></a>
### _provider_from_combo

```ml
function _provider_from_combo(provider_combo)
```

Return the provider type represented by the combo-box selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `provider_combo` | `dynamic` | — | provider_combo value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5069)

<a id="function-function-pump-messages-function-pump-messages-st-src-main-ml-859811970"></a>
### _pump_messages

```ml
function _pump_messages(st)
```

Run the Win32 message loop and dispatch MiniIDE UI events.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9613)

<a id="function-function-push-nav-stack-function-push-nav-stack-stack-loc-src-main-ml-760002081"></a>
### _push_nav_stack

```ml
function _push_nav_stack(stack, loc)
```

Push one location onto a bounded navigation stack.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stack` | `dynamic` | — | stack value consumed by this operation. |
| `loc` | `dynamic` | — | loc value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1704)

<a id="function-function-push-snapshot-function-push-snapshot-stack-text-src-main-ml-1119687064"></a>
### _push_snapshot

```ml
function _push_snapshot(stack, text)
```

Push a text snapshot onto an undo or redo stack.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `stack` | `dynamic` | — | stack value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L903)

<a id="function-function-quick-open-query-function-quick-open-query-st-query-src-main-ml-621466438"></a>
### _quick_open_query

```ml
function _quick_open_query(st, query)
```

Show or open project files matching a query.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `query` | `dynamic` | — | query value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6257)

<a id="function-function-read-assistant-dialog-config-function-read-assistant-dialog-config-provider-combo-base-url-edit-key-mode-combo-key-env-edit-api-key-edit-model-edit-tool-mode-edit-enabled-allow-insecure-tls-include-tabs-include-project-include-help-src-main-ml-138291923"></a>
### _read_assistant_dialog_config

```ml
function _read_assistant_dialog_config(provider_combo, base_url_edit, key_mode_combo, key_env_edit, api_key_edit, model_edit, tool_mode_edit, enabled, allow_insecure_tls, include_tabs, include_project, include_help)
```

Read assistant settings from controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `provider_combo` | `dynamic` | — | provider_combo value consumed by this operation. |
| `base_url_edit` | `dynamic` | — | base_url_edit value consumed by this operation. |
| `key_mode_combo` | `dynamic` | — | key_mode_combo value consumed by this operation. |
| `key_env_edit` | `dynamic` | — | key_env_edit value consumed by this operation. |
| `api_key_edit` | `dynamic` | — | api_key_edit value consumed by this operation. |
| `model_edit` | `dynamic` | — | model_edit value consumed by this operation. |
| `tool_mode_edit` | `dynamic` | — | tool_mode_edit value consumed by this operation. |
| `enabled` | `dynamic` | — | enabled value consumed by this operation. |
| `allow_insecure_tls` | `dynamic` | — | allow_insecure_tls value consumed by this operation. |
| `include_tabs` | `dynamic` | — | include_tabs value consumed by this operation. |
| `include_project` | `dynamic` | — | include_project value consumed by this operation. |
| `include_help` | `dynamic` | — | include_help value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5141)

<a id="function-function-read-compile-settings-values-function-read-compile-settings-values-st-controls-entry-value-output-value-compiler-value-src-main-ml-1364637042"></a>
### _read_compile_settings_values

```ml
function _read_compile_settings_values(st, controls, entry_value, output_value, compiler_value)
```

Read compile settings values.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `controls` | `dynamic` | — | controls value consumed by this operation. |
| `entry_value` | `dynamic` | — | entry_value value consumed by this operation. |
| `output_value` | `dynamic` | — | output_value value consumed by this operation. |
| `compiler_value` | `dynamic` | — | compiler_value value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5296)

<a id="function-function-read-editor-function-read-editor-st-src-main-ml-840975866"></a>
### _read_editor

```ml
function _read_editor(st)
```

Read the active editor, routing Markdown tabs through their cached source.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2104)

<a id="function-function-read-goto-line-function-read-goto-line-dlg-edit-src-main-ml-1884011250"></a>
### _read_goto_line

```ml
function _read_goto_line(dlg, edit)
```

Read goto line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dlg` | `dynamic` | — | dlg value consumed by this operation. |
| `edit` | `dynamic` | — | edit value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7140)

<a id="function-function-read-rename-name-function-read-rename-name-dlg-edit-src-main-ml-760783678"></a>
### _read_rename_name

```ml
function _read_rename_name(dlg, edit)
```

Read rename name.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dlg` | `dynamic` | — | dlg value consumed by this operation. |
| `edit` | `dynamic` | — | edit value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8220)

<a id="function-function-rebuild-project-function-rebuild-project-st-src-main-ml-296939974"></a>
### _rebuild_project

```ml
function _rebuild_project(st)
```

Rebuild project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4244)

<a id="function-function-record-edit-activity-function-record-edit-activity-st-src-main-ml-1305677580"></a>
### _record_edit_activity

```ml
function _record_edit_activity(st)
```

Record editor activity used for undo and dirty tracking.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L945)

<a id="function-function-record-event-function-record-event-st-level-component-message-src-main-ml-1229376512"></a>
### _record_event

```ml
function _record_event(st, level, component, message)
```

Record one durable event and update the Log tab if it is visible.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `level` | `dynamic` | — | INFO, WARN, or ERROR. |
| `component` | `dynamic` | — | Subsystem name. |
| `message` | `dynamic` | — | Short event description. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1176)

<a id="function-function-record-navigation-function-record-navigation-st-src-main-ml-881007626"></a>
### _record_navigation

```ml
function _record_navigation(st)
```

Record the current location before an explicit navigation jump.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1730)

<a id="function-function-record-undo-snapshot-function-record-undo-snapshot-st-idx-src-main-ml-394977715"></a>
### _record_undo_snapshot

```ml
function _record_undo_snapshot(st, idx)
```

Capture the current editor state on the undo stack when needed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `idx` | `dynamic` | — | idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L956)

<a id="function-function-recover-error-function-recover-error-st-phase-err-src-main-ml-1143188940"></a>
### _recover_error

```ml
function _recover_error(st, phase, err)
```

Keep the IDE responsive after a failed UI operation and preserve diagnostics.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Last usable IDE state. |
| `phase` | `dynamic` | — | Operation that failed. |
| `err` | `dynamic` | — | Caught MiniLang error. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1202)

<a id="function-function-refactor-function-refactor-st-mode-src-main-ml-1767492837"></a>
### _refactor

```ml
function _refactor(st, mode)
```

Request a compiler-backed preview using the latest unsaved editor buffers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `mode` | `dynamic` | — | Requested operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6986)

<a id="function-function-refresh-active-markdown-view-function-refresh-active-markdown-view-st-preserve-view-src-main-ml-908576804"></a>
### _refresh_active_markdown_view

```ml
function _refresh_active_markdown_view(st, preserve_view)
```

Re-render the active Markdown tab with the current theme.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `preserve_view` | `dynamic` | — | preserve_view value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2194)

<a id="function-function-refresh-assistant-settings-buttons-function-refresh-assistant-settings-buttons-enabled-btn-tls-btn-tabs-btn-project-btn-help-btn-enabled-allow-insecure-tls-include-tabs-include-project-include-help-src-main-ml-218617612"></a>
### _refresh_assistant_settings_buttons

```ml
function _refresh_assistant_settings_buttons(enabled_btn, tls_btn, tabs_btn, project_btn, help_btn, enabled, allow_insecure_tls, include_tabs, include_project, include_help)
```

Refresh assistant settings toggle buttons.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `enabled_btn` | `dynamic` | — | enabled_btn value consumed by this operation. |
| `tls_btn` | `dynamic` | — | tls_btn value consumed by this operation. |
| `tabs_btn` | `dynamic` | — | tabs_btn value consumed by this operation. |
| `project_btn` | `dynamic` | — | project_btn value consumed by this operation. |
| `help_btn` | `dynamic` | — | help_btn value consumed by this operation. |
| `enabled` | `dynamic` | — | enabled value consumed by this operation. |
| `allow_insecure_tls` | `dynamic` | — | allow_insecure_tls value consumed by this operation. |
| `include_tabs` | `dynamic` | — | include_tabs value consumed by this operation. |
| `include_project` | `dynamic` | — | include_project value consumed by this operation. |
| `include_help` | `dynamic` | — | include_help value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5120)

<a id="function-function-refresh-command-palette-list-function-refresh-command-palette-list-command-list-ids-labels-search-texts-query-src-main-ml-603283361"></a>
### _refresh_command_palette_list

```ml
function _refresh_command_palette_list(command_list, ids, labels, search_texts, query)
```

Refresh the visible command palette list and return visible command IDs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `command_list` | `dynamic` | — | command_list value consumed by this operation. |
| `ids` | `dynamic` | — | ids value consumed by this operation. |
| `labels` | `dynamic` | — | labels value consumed by this operation. |
| `search_texts` | `dynamic` | — | search_texts value consumed by this operation. |
| `query` | `dynamic` | — | query value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6090)

<a id="function-function-refresh-settings-buttons-function-refresh-settings-buttons-keep-btn-subsystem-btn-keep-going-subsystem-src-main-ml-1793651784"></a>
### _refresh_settings_buttons

```ml
function _refresh_settings_buttons(keep_btn, subsystem_btn, keep_going, subsystem)
```

Refresh settings buttons.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `keep_btn` | `dynamic` | — | keep_btn value consumed by this operation. |
| `subsystem_btn` | `dynamic` | — | subsystem_btn value consumed by this operation. |
| `keep_going` | `dynamic` | — | keep_going value consumed by this operation. |
| `subsystem` | `dynamic` | — | subsystem value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5054)

<a id="function-function-refresh-tabs-function-refresh-tabs-st-src-main-ml-2099618008"></a>
### _refresh_tabs

```ml
function _refresh_tabs(st)
```

Refresh tabs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2787)

<a id="function-function-reload-config-function-reload-config-st-src-main-ml-2111335322"></a>
### _reload_config

```ml
function _reload_config(st)
```

Reload config.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4888)

<a id="function-function-reload-project-function-reload-project-st-src-main-ml-1259745494"></a>
### _reload_project

```ml
function _reload_project(st)
```

Reload project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4521)

<a id="function-function-reload-tree-only-function-reload-tree-only-st-src-main-ml-1911749854"></a>
### _reload_tree_only

```ml
function _reload_tree_only(st)
```

Reload tree only.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8026)

<a id="function-function-relocate-project-function-relocate-project-st-name-linked-src-main-ml-2065548456"></a>
### _relocate_project

```ml
function _relocate_project(st, name, linked)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `linked` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8234)

<a id="function-function-remember-caret-function-remember-caret-st-src-main-ml-704951458"></a>
### _remember_caret

```ml
function _remember_caret(st)
```

Remember the caret separately for each mounted document.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3181)

<a id="function-function-remove-fold-at-function-remove-fold-at-folds-source-line-src-main-ml-207729265"></a>
### _remove_fold_at

```ml
function _remove_fold_at(folds, source_line)
```

Return the remove fold at the requested location.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `folds` | `dynamic` | — | folds value consumed by this operation. |
| `source_line` | `dynamic` | — | source_line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8490)

<a id="function-function-rename-root-function-rename-root-st-src-main-ml-1009232966"></a>
### _rename_root

```ml
function _rename_root(st)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8310)

<a id="function-function-rename-tree-item-function-rename-tree-item-st-src-main-ml-1181556206"></a>
### _rename_tree_item

```ml
function _rename_tree_item(st)
```

Return the rename tree item.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8358)

<a id="function-function-replace-active-text-function-replace-active-text-st-text-fromhistory-false-src-main-ml-1016870793"></a>
### _replace_active_text

```ml
function _replace_active_text(st, text, fromHistory = false)
```

Replace active text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `fromHistory` | `dynamic` | <code>false</code> | Restore the caret relative to the unchanged text after it. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7477)

<a id="function-function-replace-pin-function-replace-pin-st-idx-text-src-main-ml-1591424778"></a>
### _replace_pin

```ml
function _replace_pin(st, idx, text)
```

Transfer a secondary edit to the tab and refresh the dirty marker.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `idx` | `dynamic` | — | Index of the pinned tab. |
| `text` | `dynamic` | — | Normalized document or transcript text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2815)

<a id="function-function-request-exit-function-request-exit-st-src-main-ml-75301100"></a>
### _request_exit

```ml
function _request_exit(st)
```

Request application shutdown after checking unsaved tabs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8975)

<a id="function-function-rerun-failed-test-case-function-rerun-failed-test-case-st-src-main-ml-522775700"></a>
### _rerun_failed_test_case

```ml
function _rerun_failed_test_case(st)
```

Rerun every individual test case that is currently failing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4223)

<a id="function-function-reset-compiler-function-reset-compiler-st-src-main-ml-22958510"></a>
### _reset_compiler

```ml
function _reset_compiler(st)
```

Reset compiler.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4880)

<a id="function-function-resolve-function-resolve-root-path-src-main-ml-416104222"></a>
### _resolve

```ml
function _resolve(root, path)
```

Resolve a possibly relative path against the project root.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | root value consumed by this operation. |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L813)

<a id="function-function-resolve-result-file-function-resolve-result-file-st-file-src-main-ml-1690335952"></a>
### _resolve_result_file

```ml
function _resolve_result_file(st, file)
```

Resolve result file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `file` | `dynamic` | — | file value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1669)

<a id="function-function-restore-session-function-restore-session-st-src-main-ml-961930502"></a>
### _restore_session

```ml
function _restore_session(st)
```

Restore only files from this workspace, never execute a saved command.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3190)

<a id="function-function-restore-version-function-restore-version-st-from-history-src-main-ml-1278882091"></a>
### _restore_version

```ml
function _restore_version(st, from_history)
```

Reload a changed file with confirmation, or stage its previous save for review.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `from_history` | `dynamic` | — | Read the previous saved version instead of the current disk file. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3254)

<a id="function-function-reveal-active-file-function-reveal-active-file-st-src-main-ml-299051750"></a>
### _reveal_active_file

```ml
function _reveal_active_file(st)
```

Reveal the active editor file in the project tree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7793)

<a id="function-function-run-function-run-root-src-main-ml-2131536183"></a>
### _run

```ml
function _run(root)
```

Initialize MiniIDE, open the initial project, and start the message loop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | root value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9866)

<a id="function-function-run-current-test-file-function-run-current-test-file-st-src-main-ml-37558098"></a>
### _run_current_test_file

```ml
function _run_current_test_file(st)
```

Run the currently open test file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4126)

<a id="function-function-run-next-queued-test-function-run-next-queued-test-st-src-main-ml-724925508"></a>
### _run_next_queued_test

```ml
function _run_next_queued_test(st)
```

Start the next queued individual test case.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4200)

<a id="function-function-run-pixels-command-function-run-pixels-command-st-action-src-main-ml-200642512"></a>
### _run_pixels_command

```ml
function _run_pixels_command(st, action)
```

Run the native MiniPixels project adapter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `action` | `dynamic` | — | MiniPixels command. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3508)

<a id="function-function-run-project-function-run-project-st-src-main-ml-831703146"></a>
### _run_project

```ml
function _run_project(st)
```

Run project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3823)

<a id="function-function-run-related-test-file-function-run-related-test-file-st-src-main-ml-2035078646"></a>
### _run_related_test_file

```ml
function _run_related_test_file(st)
```

Run the first test file related to the currently open source file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4140)

<a id="function-function-run-selected-test-case-function-run-selected-test-case-st-src-main-ml-538912838"></a>
### _run_selected_test_case

```ml
function _run_selected_test_case(st)
```

Run the test case selected in the Test Explorer results.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4184)

<a id="function-function-run-test-case-function-run-test-case-st-file-name-line-no-src-main-ml-296711935"></a>
### _run_test_case

```ml
function _run_test_case(st, file, name, line_no)
```

Compile and run one selected zero-argument test function in an isolated harness.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `file` | `dynamic` | — | Source test file. |
| `name` | `dynamic` | — | Test function name. |
| `line_no` | `dynamic` | — | Source line of the function. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4159)

<a id="function-function-run-tests-function-run-tests-st-src-main-ml-1674662298"></a>
### _run_tests

```ml
function _run_tests(st)
```

Run tests.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4108)

<a id="function-function-safe-identifier-function-safe-identifier-name-src-main-ml-356882274"></a>
### _safe_identifier

```ml
function _safe_identifier(name)
```

Return the safe identifier.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — | Name of the affected item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8105)

<a id="function-function-same-nav-location-function-same-nav-location-a-b-src-main-ml-1555975602"></a>
### _same_nav_location

```ml
function _same_nav_location(a, b)
```

Return true when two navigation locations point to the same place.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `a` | `dynamic` | — | a value consumed by this operation. |
| `b` | `dynamic` | — | b value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1696)

<a id="function-function-same-or-child-path-function-same-or-child-path-parent-child-src-main-ml-906080627"></a>
### _same_or_child_path

```ml
function _same_or_child_path(parent, child)
```

Return the same or child path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | parent value consumed by this operation. |
| `child` | `dynamic` | — | child value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8082)

<a id="function-function-save-all-function-save-all-st-src-main-ml-586890774"></a>
### _save_all

```ml
function _save_all(st)
```

Save all dirty editable tabs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3426)

<a id="function-function-save-all-open-function-save-all-open-st-only-1-src-main-ml-542146373"></a>
### _save_all_open

```ml
function _save_all_open(st, only = -1)
```

Save all open.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `only` | `dynamic` | <code>&#45;1</code> | Tab to save, or -1 for all dirty tabs. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3399)

<a id="function-function-save-compiler-path-function-save-compiler-path-st-src-main-ml-2706318"></a>
### _save_compiler_path

```ml
function _save_compiler_path(st)
```

Save compiler path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2490)

<a id="function-function-save-config-function-save-config-st-src-main-ml-5561254"></a>
### _save_config

```ml
function _save_config(st)
```

Save configuration.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2449)

<a id="function-function-save-current-function-save-current-st-src-main-ml-1688176070"></a>
### _save_current

```ml
function _save_current(st)
```

Save current.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3285)

<a id="function-function-saved-text-at-function-saved-text-at-st-idx-src-main-ml-28914891"></a>
### _saved_text_at

```ml
function _saved_text_at(st, idx)
```

Return the saved text at the requested location.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `idx` | `dynamic` | — | idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L879)

<a id="function-function-search-current-word-function-search-current-word-st-src-main-ml-450950174"></a>
### _search_current_word

```ml
function _search_current_word(st)
```

Search current word.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6942)

<a id="function-function-search-language-help-function-search-language-help-st-query-src-main-ml-404659562"></a>
### _search_language_help

```ml
function _search_language_help(st, query)
```

Search language help.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `query` | `dynamic` | — | query value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5544)

<a id="function-function-select-build-profile-function-select-build-profile-st-profile-src-main-ml-1223256805"></a>
### _select_build_profile

```ml
function _select_build_profile(st, profile)
```

Select build profile.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `profile` | `dynamic` | — | profile value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4292)

<a id="function-function-select-compiler-function-select-compiler-st-src-main-ml-2115275034"></a>
### _select_compiler

```ml
function _select_compiler(st)
```

Select compiler.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4858)

<a id="function-function-select-completion-prefix-function-select-completion-prefix-editor-prefix-src-main-ml-1467221710"></a>
### _select_completion_prefix

```ml
function _select_completion_prefix(editor, prefix)
```

Select the current prefix when a fuzzy completion replaces it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `editor` | `dynamic` | — | editor value consumed by this operation. |
| `prefix` | `dynamic` | — | prefix value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5930)

<a id="function-function-select-theme-function-select-theme-st-mode-src-main-ml-1323079537"></a>
### _select_theme

```ml
function _select_theme(st, mode)
```

Select theme.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mode` | `dynamic` | — | Mode selecting the requested behavior. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2534)

<a id="function-function-select-tree-item-at-function-select-tree-item-at-st-mx-my-src-main-ml-1889650983"></a>
### _select_tree_item_at

```ml
function _select_tree_item_at(st, mx, my)
```

Select tree item at.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8850)

<a id="function-function-select-workspace-compiler-function-select-workspace-compiler-st-kind-src-main-ml-87640796"></a>
### _select_workspace_compiler

```ml
function _select_workspace_compiler(st, kind)
```

Select a compiler supplied by the current workspace.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `kind` | `dynamic` | — | Native compiler family. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4870)

<a id="function-function-selected-command-palette-id-function-selected-command-palette-id-visible-ids-selected-src-main-ml-1119301027"></a>
### _selected_command_palette_id

```ml
function _selected_command_palette_id(visible_ids, selected)
```

Return the selected command ID from a filtered command palette list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `visible_ids` | `dynamic` | — | visible_ids value consumed by this operation. |
| `selected` | `dynamic` | — | selected value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6112)

<a id="function-function-selected-editor-text-function-selected-editor-text-st-src-main-ml-1220796106"></a>
### _selected_editor_text

```ml
function _selected_editor_text(st)
```

Return the selected editor text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7238)

<a id="function-function-selected-project-kind-function-selected-project-kind-kind-combo-src-main-ml-190537982"></a>
### _selected_project_kind

```ml
function _selected_project_kind(kind_combo)
```

Return the selected project kind.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `kind_combo` | `dynamic` | — | kind_combo value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4679)

<a id="function-function-selected-tree-index-function-selected-tree-index-st-src-main-ml-1655432118"></a>
### _selected_tree_index

```ml
function _selected_tree_index(st)
```

Return the selected tree index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8002)

<a id="function-function-semantic-members-function-semantic-members-st-source-cursor-receiver-src-main-ml-717676878"></a>
### _semantic_members

```ml
function _semantic_members(st, source, cursor, receiver)
```

Ask the native MiniLang frontend for scoped members of a receiver.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `source` | `dynamic` | — | Current editor source, including unsaved edits. |
| `cursor` | `dynamic` | — | Editor character offset. |
| `receiver` | `dynamic` | — | Dotted expression before the requested member. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5965)

<a id="function-function-session-tick-function-session-tick-st-force-discard-src-main-ml-938213677"></a>
### _session_tick

```ml
function _session_tick(st, force, discard)
```

Periodically write a private snapshot. Never save a draft into the project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `force` | `dynamic` | — | Bypass the periodic checkpoint delay. |
| `discard` | `dynamic` | — | Remove recovery drafts when true. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3224)

<a id="function-function-set-command-palette-selection-function-set-command-palette-selection-command-list-visible-ids-selected-src-main-ml-1583443797"></a>
### _set_command_palette_selection

```ml
function _set_command_palette_selection(command_list, visible_ids, selected)
```

Set the selected command palette row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `command_list` | `dynamic` | — | command_list value consumed by this operation. |
| `visible_ids` | `dynamic` | — | visible_ids value consumed by this operation. |
| `selected` | `dynamic` | — | selected value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6134)

<a id="function-function-set-dirty-from-saved-function-set-dirty-from-saved-st-idx-src-main-ml-536614333"></a>
### _set_dirty_from_saved

```ml
function _set_dirty_from_saved(st, idx)
```

Update a tab dirty flag by comparing it with the saved snapshot.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `idx` | `dynamic` | — | idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L888)

<a id="function-function-set-log-function-set-log-st-text-src-main-ml-57992207"></a>
### _set_log

```ml
function _set_log(st, text)
```

Replace the console output and switch to its tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `text` | `dynamic` | — | Complete console text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1166)

<a id="function-function-set-title-function-set-title-st-src-main-ml-1241015966"></a>
### _set_title

```ml
function _set_title(st)
```

Refresh the window title with project, active file, and dirty marker.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2282)

<a id="function-function-settings-button-function-settings-button-parent-font-text-x-y-w-h-control-id-src-main-ml-1280737976"></a>
### _settings_button

```ml
function _settings_button(parent, font, text, x, y, w, h, control_id)
```

Return the settings button.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | parent value consumed by this operation. |
| `font` | `dynamic` | — | font value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |
| `w` | `dynamic` | — | w value consumed by this operation. |
| `h` | `dynamic` | — | h value consumed by this operation. |
| `control_id` | `dynamic` | — | Identifier of control. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5038)

<a id="function-function-settings-combo-id-function-settings-combo-id-parent-font-x-y-w-h-control-id-src-main-ml-1109912017"></a>
### _settings_combo_id

```ml
function _settings_combo_id(parent, font, x, y, w, h, control_id)
```

Create a settings combo box with fixed choices.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | parent value consumed by this operation. |
| `font` | `dynamic` | — | font value consumed by this operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |
| `w` | `dynamic` | — | w value consumed by this operation. |
| `h` | `dynamic` | — | h value consumed by this operation. |
| `control_id` | `dynamic` | — | Identifier of control. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5025)

<a id="function-function-settings-edit-function-settings-edit-parent-font-text-x-y-w-h-src-main-ml-924790037"></a>
### _settings_edit

```ml
function _settings_edit(parent, font, text, x, y, w, h)
```

Create a standard settings edit control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | parent value consumed by this operation. |
| `font` | `dynamic` | — | font value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |
| `w` | `dynamic` | — | w value consumed by this operation. |
| `h` | `dynamic` | — | h value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4987)

<a id="function-function-settings-edit-id-function-settings-edit-id-parent-font-text-x-y-w-h-control-id-src-main-ml-1720279534"></a>
### _settings_edit_id

```ml
function _settings_edit_id(parent, font, text, x, y, w, h, control_id)
```

Create a settings edit control with a stable command ID.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | parent value consumed by this operation. |
| `font` | `dynamic` | — | font value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |
| `w` | `dynamic` | — | w value consumed by this operation. |
| `h` | `dynamic` | — | h value consumed by this operation. |
| `control_id` | `dynamic` | — | Identifier of control. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5000)

<a id="function-function-settings-label-function-settings-label-parent-font-text-x-y-w-h-src-main-ml-1054364343"></a>
### _settings_label

```ml
function _settings_label(parent, font, text, x, y, w, h)
```

Create a static label for settings dialogs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | parent value consumed by this operation. |
| `font` | `dynamic` | — | font value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |
| `w` | `dynamic` | — | w value consumed by this operation. |
| `h` | `dynamic` | — | h value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4975)

<a id="function-function-settings-password-id-function-settings-password-id-parent-font-text-x-y-w-h-control-id-src-main-ml-1393772476"></a>
### _settings_password_id

```ml
function _settings_password_id(parent, font, text, x, y, w, h, control_id)
```

Create a password-style settings edit control for direct API keys.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `dynamic` | — | parent value consumed by this operation. |
| `font` | `dynamic` | — | font value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `x` | `dynamic` | — | Horizontal coordinate used by the operation. |
| `y` | `dynamic` | — | Vertical coordinate used by the operation. |
| `w` | `dynamic` | — | w value consumed by this operation. |
| `h` | `dynamic` | — | h value consumed by this operation. |
| `control_id` | `dynamic` | — | Identifier of control. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5013)

<a id="function-function-shift-down-function-shift-down-src-main-ml-388012879"></a>
### _shift_down

```ml
function _shift_down()
```

Return the shift down.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7733)

<a id="function-function-short-symbol-name-function-short-symbol-name-name-src-main-ml-627778598"></a>
### _short_symbol_name

```ml
function _short_symbol_name(name)
```

Return the short symbol name.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — | Name of the affected item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7373)

<a id="function-function-show-assistant-panel-function-show-assistant-panel-st-src-main-ml-1906043522"></a>
### _show_assistant_panel

```ml
function _show_assistant_panel(st)
```

Show the assistant panel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1581)

<a id="function-function-show-autocomplete-popup-function-show-autocomplete-popup-st-items-prefix-automatic-false-src-main-ml-2050120179"></a>
### _show_autocomplete_popup

```ml
function _show_autocomplete_popup(st, items, prefix, automatic = false)
```

Show autocomplete popup.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `items` | `dynamic` | — | Items consumed or updated by the operation. |
| `prefix` | `dynamic` | — | prefix value consumed by this operation. |
| `automatic` | `dynamic` | <code>false</code> | Whether typing triggered completion. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5853)

<a id="function-function-show-bookmarks-function-show-bookmarks-st-src-main-ml-1569385422"></a>
### _show_bookmarks

```ml
function _show_bookmarks(st)
```

Show all session bookmarks in the result panel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1798)

<a id="function-function-show-call-hierarchy-function-show-call-hierarchy-st-src-main-ml-445555762"></a>
### _show_call_hierarchy

```ml
function _show_call_hierarchy(st)
```

Show call hierarchy for the current symbol-like word.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7032)

<a id="function-function-show-code-inspections-function-show-code-inspections-st-src-main-ml-1259593906"></a>
### _show_code_inspections

```ml
function _show_code_inspections(st)
```

Show code inspections.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6910)

<a id="function-function-show-config-function-show-config-st-src-main-ml-1958844490"></a>
### _show_config

```ml
function _show_config(st)
```

Show configuration.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4936)

<a id="function-function-show-editor-context-function-show-editor-context-st-mx-my-src-main-ml-191270407"></a>
### _show_editor_context

```ml
function _show_editor_context(st, mx, my)
```

Show editor context.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8892)

<a id="function-function-show-import-graph-function-show-import-graph-st-src-main-ml-1050117070"></a>
### _show_import_graph

```ml
function _show_import_graph(st)
```

Show import graph.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6743)

<a id="function-function-show-log-context-function-show-log-context-st-mx-my-src-main-ml-979710041"></a>
### _show_log_context

```ml
function _show_log_context(st, mx, my)
```

Show log context.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8922)

<a id="function-function-show-outline-function-show-outline-st-src-main-ml-1561230168"></a>
### _show_outline

```ml
function _show_outline(st)
```

Show outline.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6400)

<a id="function-function-show-problems-function-show-problems-st-src-main-ml-2033388970"></a>
### _show_problems

```ml
function _show_problems(st)
```

Show problems.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6843)

<a id="function-function-show-project-index-function-show-project-index-st-src-main-ml-420009088"></a>
### _show_project_index

```ml
function _show_project_index(st)
```

Show project index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6782)

<a id="function-function-show-project-symbols-function-show-project-symbols-st-src-main-ml-1586098206"></a>
### _show_project_symbols

```ml
function _show_project_symbols(st)
```

Show all project symbols.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6500)

<a id="function-function-show-project-symbols-query-function-show-project-symbols-query-st-query-src-main-ml-670133024"></a>
### _show_project_symbols_query

```ml
function _show_project_symbols_query(st, query)
```

Show project symbols matching a query.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `query` | `dynamic` | — | query value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6469)

<a id="function-function-show-recent-files-function-show-recent-files-st-src-main-ml-499337446"></a>
### _show_recent_files

```ml
function _show_recent_files(st)
```

Show the files currently open in this session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6291)

<a id="function-function-show-related-tests-function-show-related-tests-st-src-main-ml-1926171626"></a>
### _show_related_tests

```ml
function _show_related_tests(st)
```

Show tests related to the current file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6712)

<a id="function-function-show-result-panel-function-show-result-panel-st-mode-title-rows-files-lines-cols-src-main-ml-1473942255"></a>
### _show_result_panel

```ml
function _show_result_panel(st, mode, title, rows, files, lines, cols)
```

Show result panel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mode` | `dynamic` | — | Mode selecting the requested behavior. |
| `title` | `dynamic` | — | Human-readable title presented to the user. |
| `rows` | `dynamic` | — | rows value consumed by this operation. |
| `files` | `dynamic` | — | files value consumed by this operation. |
| `lines` | `dynamic` | — | lines value consumed by this operation. |
| `cols` | `dynamic` | — | cols value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1242)

<a id="function-function-show-symbol-info-function-show-symbol-info-st-src-main-ml-1222166910"></a>
### _show_symbol_info

```ml
function _show_symbol_info(st)
```

Show symbol info for the current symbol-like word.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L7068)

<a id="function-function-show-tab-context-function-show-tab-context-st-mx-my-src-main-ml-1023893991"></a>
### _show_tab_context

```ml
function _show_tab_context(st, mx, my)
```

Show tab context.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8829)

<a id="function-function-show-test-explorer-function-show-test-explorer-st-src-main-ml-1793345884"></a>
### _show_test_explorer

```ml
function _show_test_explorer(st)
```

Show test explorer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6680)

<a id="function-function-show-todos-function-show-todos-st-src-main-ml-579652630"></a>
### _show_todos

```ml
function _show_todos(st)
```

Show TODO and FIXME items.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6650)

<a id="function-function-show-top-menu-function-show-top-menu-st-idx-src-main-ml-301257907"></a>
### _show_top_menu

```ml
function _show_top_menu(st, idx)
```

Open a native command popup from the MiniGui menu bar.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `idx` | `dynamic` | — | Selected menu index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8819)

<a id="function-function-show-tree-context-function-show-tree-context-st-mx-my-src-main-ml-439959619"></a>
### _show_tree_context

```ml
function _show_tree_context(st, mx, my)
```

Show tree context.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8865)

<a id="function-function-show-variables-function-show-variables-st-src-main-ml-500162114"></a>
### _show_variables

```ml
function _show_variables(st)
```

Show source-level variables, parameters and fields in the current file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6444)

<a id="function-function-show-welcome-function-show-welcome-st-src-main-ml-97178664"></a>
### _show_welcome

```ml
function _show_welcome(st)
```

Show welcome.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4825)

<a id="function-function-show-workspace-health-function-show-workspace-health-st-src-main-ml-1374051326"></a>
### _show_workspace_health

```ml
function _show_workspace_health(st)
```

Show workspace health.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L6601)

<a id="function-function-simple-line-numbers-text-function-simple-line-numbers-text-first-visible-count-src-main-ml-1154241615"></a>
### _simple_line_numbers_text

```ml
function _simple_line_numbers_text(first_visible, count)
```

Return the simple line numbers text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `first_visible` | `dynamic` | — | first_visible value consumed by this operation. |
| `count` | `dynamic` | — | Number of items or units to process. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8546)

<a id="function-function-source-line-to-display-line-function-source-line-to-display-line-text-folds-source-line-src-main-ml-964933066"></a>
### _source_line_to_display_line

```ml
function _source_line_to_display_line(text, folds, source_line)
```

Map an original source line to its visible editor line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `folds` | `dynamic` | — | folds value consumed by this operation. |
| `source_line` | `dynamic` | — | source_line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2083)

<a id="function-function-stage-edits-function-stage-edits-st-patches-summary-keep-active-src-main-ml-98781416"></a>
### _stage_edits

```ml
function _stage_edits(st, patches, summary, keep_active)
```

Apply a confirmed batch to undoable editor buffers after validating the entire set.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `patches` | `dynamic` | — | File paths, original texts, replacements and caret offsets. |
| `summary` | `dynamic` | — | Message to show after applying the edits. |
| `keep_active` | `dynamic` | — | Restore the original active tab when true. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5746)

<a id="function-function-start-compile-job-function-start-compile-job-st-mode-src-main-ml-588347787"></a>
### _start_compile_job

```ml
function _start_compile_job(st, mode)
```

Start compile job.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mode` | `dynamic` | — | Mode selecting the requested behavior. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3647)

<a id="function-function-start-current-test-compile-job-function-start-current-test-compile-job-st-test-file-src-main-ml-1621032623"></a>
### _start_current_test_compile_job

```ml
function _start_current_test_compile_job(st, test_file)
```

Start compiling the current test file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `test_file` | `dynamic` | — | test_file value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3769)

<a id="function-function-start-integration-job-function-start-integration-job-st-mode-tool-args-src-main-ml-1399535302"></a>
### _start_integration_job

```ml
function _start_integration_job(st, mode, tool, args)
```

Start a background integration command with captured output.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `mode` | `dynamic` | — | Name of the running integration. |
| `tool` | `dynamic` | — | Native executable path. |
| `args` | `dynamic` | — | Quoted argument tail. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3471)

<a id="function-function-start-related-test-compile-job-function-start-related-test-compile-job-st-test-file-src-main-ml-1627473399"></a>
### _start_related_test_compile_job

```ml
function _start_related_test_compile_job(st, test_file)
```

Start compiling a related test file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `test_file` | `dynamic` | — | test_file value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3776)

<a id="function-function-start-run-job-function-start-run-job-st-src-main-ml-1996813534"></a>
### _start_run_job

```ml
function _start_run_job(st)
```

Start run job.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3713)

<a id="function-function-start-run-job-with-prefix-function-start-run-job-with-prefix-st-prefix-src-main-ml-1410858130"></a>
### _start_run_job_with_prefix

```ml
function _start_run_job_with_prefix(st, prefix)
```

Start run job, optionally keeping a previous compile log above live program output.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `prefix` | `dynamic` | — | prefix value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3691)

<a id="function-function-start-test-compile-job-function-start-test-compile-job-st-src-main-ml-521785102"></a>
### _start_test_compile_job

```ml
function _start_test_compile_job(st)
```

Start test compile job.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3719)

<a id="function-function-start-test-file-compile-job-function-start-test-file-compile-job-st-test-file-mode-label-src-main-ml-826145728"></a>
### _start_test_file_compile_job

```ml
function _start_test_file_compile_job(st, test_file, mode, label)
```

Start compiling a specific test file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `test_file` | `dynamic` | — | test_file value consumed by this operation. |
| `mode` | `dynamic` | — | Mode selecting the requested behavior. |
| `label` | `dynamic` | — | label value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3744)

<a id="function-function-start-test-run-job-function-start-test-run-job-st-src-main-ml-1079048694"></a>
### _start_test_run_job

```ml
function _start_test_run_job(st)
```

Start test run job.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3804)

<a id="function-function-start-test-run-job-with-prefix-function-start-test-run-job-with-prefix-st-prefix-src-main-ml-790358222"></a>
### _start_test_run_job_with_prefix

```ml
function _start_test_run_job_with_prefix(st, prefix)
```

Start test run job, optionally keeping a previous test compile log above live test output.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `prefix` | `dynamic` | — | prefix value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3783)

<a id="function-function-stop-build-job-function-stop-build-job-st-src-main-ml-2060677274"></a>
### _stop_build_job

```ml
function _stop_build_job(st)
```

Stop build job.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4262)

<a id="function-function-strip-cr-function-strip-cr-line-src-main-ml-1460663231"></a>
### _strip_cr

```ml
function _strip_cr(line)
```

Remove carriage returns from editor or log text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2176)

<a id="function-function-sync-active-tab-function-sync-active-tab-st-src-main-ml-1351469566"></a>
### _sync_active_tab

```ml
function _sync_active_tab(st)
```

Synchronize active tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2826)

<a id="function-function-sync-line-numbers-function-sync-line-numbers-st-first-src-main-ml-581795408"></a>
### _sync_line_numbers

```ml
function _sync_line_numbers(st, first)
```

Synchronize line numbers.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `first` | `dynamic` | — | Zero-based top row. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8604)

<a id="function-function-sync-pin-function-sync-pin-st-src-main-ml-513231710"></a>
### _sync_pin

```ml
function _sync_pin(st)
```

Keep the right editor in the same undo, save and recovery model as other tabs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2802)

<a id="function-function-tab-at-function-tab-at-st-mx-my-src-main-ml-841649383"></a>
### _tab_at

```ml
function _tab_at(st, mx, my)
```

Return the tab at the requested location.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `mx` | `dynamic` | — | mx value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8778)

<a id="function-function-tab-label-function-tab-label-st-idx-src-main-ml-736461399"></a>
### _tab_label

```ml
function _tab_label(st, idx)
```

Send the label operation to a tab control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `idx` | `dynamic` | — | idx value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2771)

<a id="function-function-test-file-source-function-test-file-source-path-src-main-ml-581848130"></a>
### _test_file_source

```ml
function _test_file_source(path)
```

Return the test file source.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8126)

<a id="function-function-toggle-bookmark-function-toggle-bookmark-st-src-main-ml-2118430486"></a>
### _toggle_bookmark

```ml
function _toggle_bookmark(st)
```

Toggle a bookmark at the current editor line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1773)

<a id="function-function-toggle-fold-at-caret-function-toggle-fold-at-caret-st-src-main-ml-132541872"></a>
### _toggle_fold_at_caret

```ml
function _toggle_fold_at_caret(st)
```

Toggle fold at the caret.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8512)

<a id="function-function-toggle-fold-from-y-function-toggle-fold-from-y-st-my-src-main-ml-1984466220"></a>
### _toggle_fold_from_y

```ml
function _toggle_fold_from_y(st, my)
```

Toggle fold from the y.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `my` | `dynamic` | — | my value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8523)

<a id="function-function-toggle-fold-line-function-toggle-fold-line-st-source-line-src-main-ml-1125220762"></a>
### _toggle_fold_line

```ml
function _toggle_fold_line(st, source_line)
```

Toggle fold line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `source_line` | `dynamic` | — | source_line value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8506)

<a id="function-function-toggle-keep-going-function-toggle-keep-going-st-src-main-ml-444939158"></a>
### _toggle_keep_going

```ml
function _toggle_keep_going(st)
```

Toggle keep going.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4896)

<a id="function-function-toggle-max-errors-function-toggle-max-errors-st-src-main-ml-1496391742"></a>
### _toggle_max_errors

```ml
function _toggle_max_errors(st)
```

Toggle max errors.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4916)

<a id="function-function-toggle-subsystem-function-toggle-subsystem-st-src-main-ml-1796767288"></a>
### _toggle_subsystem

```ml
function _toggle_subsystem(st)
```

Toggle subsystem.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L4904)

<a id="function-function-tree-handle-index-function-tree-handle-index-st-handle-src-main-ml-1076516332"></a>
### _tree_handle_index

```ml
function _tree_handle_index(st, handle)
```

Send the handle index operation to a tree-view control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `handle` | `dynamic` | — | Native or runtime handle used by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3108)

<a id="function-function-tree-icon-function-tree-icon-path-is-dir-src-main-ml-989646790"></a>
### _tree_icon

```ml
function _tree_icon(path, is_dir)
```

Send the icon operation to a tree-view control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Path of the file or directory used by the operation. |
| `is_dir` | `dynamic` | — | is_dir value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3121)

<a id="function-function-tree-target-dir-function-tree-target-dir-st-src-main-ml-367805610"></a>
### _tree_target_dir

```ml
function _tree_target_dir(st)
```

Send the target directory operation to a tree-view control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8013)

<a id="function-function-unfold-all-function-unfold-all-st-src-main-ml-578469848"></a>
### _unfold_all

```ml
function _unfold_all(st)
```

Return the unfold all.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8483)

<a id="function-function-unique-file-path-function-unique-file-path-dir-stem-ext-src-main-ml-283577682"></a>
### _unique_file_path

```ml
function _unique_file_path(dir, stem, ext)
```

Return the unique file path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dir` | `dynamic` | — | dir value consumed by this operation. |
| `stem` | `dynamic` | — | stem value consumed by this operation. |
| `ext` | `dynamic` | — | ext value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8040)

<a id="function-function-unique-named-path-function-unique-named-path-dir-name-src-main-ml-1357012997"></a>
### _unique_named_path

```ml
function _unique_named_path(dir, name)
```

Return the unique named path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dir` | `dynamic` | — | dir value consumed by this operation. |
| `name` | `dynamic` | — | Name of the affected item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8055)

<a id="function-function-update-console-function-update-console-st-value-src-main-ml-109694541"></a>
### _update_console

```ml
function _update_console(st, value)
```

Update console output without switching the user's selected bottom tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `value` | `dynamic` | — | Complete console output. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L1102)

<a id="function-function-update-cursor-for-mouse-function-update-cursor-for-mouse-st-msg-src-main-ml-81221917"></a>
### _update_cursor_for_mouse

```ml
function _update_cursor_for_mouse(st, msg)
```

Update cursor for mouse.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `msg` | `dynamic` | — | msg value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9437)

<a id="function-function-update-editor-aux-function-update-editor-aux-st-src-main-ml-637552906"></a>
### _update_editor_aux

```ml
function _update_editor_aux(st)
```

Update editor aux.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8732)

<a id="function-function-update-live-diagnostics-function-update-live-diagnostics-st-now-src-main-ml-766187670"></a>
### _update_live_diagnostics

```ml
function _update_live_diagnostics(st, now)
```

Refresh cached active-file live diagnostics after editor idle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `now` | `dynamic` | — | now value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L8715)

<a id="function-function-view-minidoc-function-view-minidoc-st-src-main-ml-767372302"></a>
### _view_minidoc

```ml
function _view_minidoc(st)
```

Open fresh generated documentation, regenerating it after source changes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3624)

<a id="function-function-visible-rows-function-visible-rows-st-src-main-ml-1793422228"></a>
### _visible_rows

```ml
function _visible_rows(st)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2275)

<a id="function-function-visible-text-from-source-function-visible-text-from-source-text-folds-src-main-ml-1353164778"></a>
### _visible_text_from_source

```ml
function _visible_text_from_source(text, folds)
```

Return source text with folded line ranges collapsed.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `folds` | `dynamic` | — | folds value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2034)

<a id="function-function-word-at-pos-function-word-at-pos-text-pos-src-main-ml-772395396"></a>
### _word_at_pos

```ml
function _word_at_pos(text, pos)
```

Return the word at position.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `pos` | `dynamic` | — | pos value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5660)

<a id="function-function-word-prefix-before-function-word-prefix-before-text-pos-src-main-ml-386316244"></a>
### _word_prefix_before

```ml
function _word_prefix_before(text, pos)
```

Return the word prefix before.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `pos` | `dynamic` | — | pos value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L5643)

<a id="global-global-workspace-workspace-src-main-ml-206424481"></a>
### _workspace

```ml
_workspace
```

One workspace is attached to each running IDE instance.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3175)

<a id="function-function-write-active-editor-function-write-active-editor-st-text-src-main-ml-237693171"></a>
### _write_active_editor

```ml
function _write_active_editor(st, text)
```

Write active editor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2164)

<a id="function-function-write-debug-breakpoints-function-write-debug-breakpoints-st-src-main-ml-2090758982"></a>
### _write_debug_breakpoints

```ml
function _write_debug_breakpoints(st)
```

Persist source breakpoints for the instrumented child process.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3901)

<a id="function-function-write-editor-function-write-editor-st-text-src-main-ml-233319079"></a>
### _write_editor

```ml
function _write_editor(st, text)
```

Write text to the active editor control without changing tab metadata.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2111)

<a id="function-function-write-markdown-active-editor-function-write-markdown-active-editor-st-text-preserve-view-src-main-ml-1189793531"></a>
### _write_markdown_active_editor

```ml
function _write_markdown_active_editor(st, text, preserve_view)
```

Activate and populate the cached view for the current Markdown tab.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | st value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `preserve_view` | `dynamic` | — | preserve_view value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L2126)

- [AppState](Type-appstate-1337352337.md) — struct
<a id="constant-constant-assistant-max-tool-rounds-const-assistant-max-tool-rounds-12-src-main-ml-2138977251"></a>
### ASSISTANT_MAX_TOOL_ROUNDS

```ml
const ASSISTANT_MAX_TOOL_ROUNDS = 12
```

Defines the assistant max tool rounds constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L766)

- [CompileSettingsControls](Type-compilesettingscontrols-1542950461.md) — struct
- [CompileSettingsValues](Type-compilesettingsvalues-949458977.md) — struct
<a id="constant-constant-context-force-dup-ms-const-context-force-dup-ms-120-src-main-ml-1271456233"></a>
### CONTEXT_FORCE_DUP_MS

```ml
const CONTEXT_FORCE_DUP_MS = 120
```

Defines the context force dup ms constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L413)

<a id="constant-constant-context-suppress-ms-const-context-suppress-ms-650-src-main-ml-1974782217"></a>
### CONTEXT_SUPPRESS_MS

```ml
const CONTEXT_SUPPRESS_MS = 650
```

Defines the context suppress ms constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L411)

<a id="constant-constant-edit-sync-idle-ms-const-edit-sync-idle-ms-85-src-main-ml-1339912799"></a>
### EDIT_SYNC_IDLE_MS

```ml
const EDIT_SYNC_IDLE_MS = 85
```

Defines the edit sync idle ms constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L405)

- [FoldRange](Type-foldrange-865374199.md) — struct
<a id="constant-constant-highlight-visible-lines-const-highlight-visible-lines-56-src-main-ml-1560399527"></a>
### HIGHLIGHT_VISIBLE_LINES

```ml
const HIGHLIGHT_VISIBLE_LINES = 56
```

Defines the highlight visible lines constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L409)

<a id="constant-constant-id-activity-log-const-id-activity-log-1136-src-main-ml-1052745323"></a>
### ID_ACTIVITY_LOG

```ml
const ID_ACTIVITY_LOG = 1136
```

Read-only structured activity log control.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L432)

<a id="constant-constant-id-ai-allow-insecure-tls-const-id-ai-allow-insecure-tls-1602-src-main-ml-1198985405"></a>
### ID_AI_ALLOW_INSECURE_TLS

```ml
const ID_AI_ALLOW_INSECURE_TLS = 1602
```

Defines the id ai allow insecure tls constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L760)

<a id="constant-constant-id-ai-api-key-edit-const-id-ai-api-key-edit-1604-src-main-ml-394397361"></a>
### ID_AI_API_KEY_EDIT

```ml
const ID_AI_API_KEY_EDIT = 1604
```

Defines the id ai api key edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L764)

<a id="constant-constant-id-ai-base-url-edit-const-id-ai-base-url-edit-1592-src-main-ml-212925129"></a>
### ID_AI_BASE_URL_EDIT

```ml
const ID_AI_BASE_URL_EDIT = 1592
```

Defines the id ai base url edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L740)

<a id="constant-constant-id-ai-enabled-const-id-ai-enabled-1596-src-main-ml-772836237"></a>
### ID_AI_ENABLED

```ml
const ID_AI_ENABLED = 1596
```

Defines the id ai enabled constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L748)

<a id="constant-constant-id-ai-include-help-const-id-ai-include-help-1599-src-main-ml-1623439332"></a>
### ID_AI_INCLUDE_HELP

```ml
const ID_AI_INCLUDE_HELP = 1599
```

Defines the id ai include help constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L754)

<a id="constant-constant-id-ai-include-project-const-id-ai-include-project-1598-src-main-ml-1908176587"></a>
### ID_AI_INCLUDE_PROJECT

```ml
const ID_AI_INCLUDE_PROJECT = 1598
```

Defines the id ai include project constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L752)

<a id="constant-constant-id-ai-include-tabs-const-id-ai-include-tabs-1597-src-main-ml-1348099320"></a>
### ID_AI_INCLUDE_TABS

```ml
const ID_AI_INCLUDE_TABS = 1597
```

Defines the id ai include tabs constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L750)

<a id="constant-constant-id-ai-key-env-edit-const-id-ai-key-env-edit-1593-src-main-ml-215456462"></a>
### ID_AI_KEY_ENV_EDIT

```ml
const ID_AI_KEY_ENV_EDIT = 1593
```

Defines the id ai key env edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L742)

<a id="constant-constant-id-ai-key-mode-const-id-ai-key-mode-1603-src-main-ml-1927086248"></a>
### ID_AI_KEY_MODE

```ml
const ID_AI_KEY_MODE = 1603
```

Defines the id ai key mode constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L762)

<a id="constant-constant-id-ai-model-edit-const-id-ai-model-edit-1594-src-main-ml-532776255"></a>
### ID_AI_MODEL_EDIT

```ml
const ID_AI_MODEL_EDIT = 1594
```

Defines the id ai model edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L744)

<a id="constant-constant-id-ai-provider-edit-const-id-ai-provider-edit-1591-src-main-ml-208670724"></a>
### ID_AI_PROVIDER_EDIT

```ml
const ID_AI_PROVIDER_EDIT = 1591
```

Defines the id ai provider edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L738)

<a id="constant-constant-id-ai-settings-cancel-const-id-ai-settings-cancel-1601-src-main-ml-724406748"></a>
### ID_AI_SETTINGS_CANCEL

```ml
const ID_AI_SETTINGS_CANCEL = 1601
```

Defines the id ai settings cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L758)

<a id="constant-constant-id-ai-settings-ok-const-id-ai-settings-ok-1600-src-main-ml-1680266943"></a>
### ID_AI_SETTINGS_OK

```ml
const ID_AI_SETTINGS_OK = 1600
```

Defines the id ai settings ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L756)

<a id="constant-constant-id-ai-tool-mode-edit-const-id-ai-tool-mode-edit-1595-src-main-ml-1571760102"></a>
### ID_AI_TOOL_MODE_EDIT

```ml
const ID_AI_TOOL_MODE_EDIT = 1595
```

Defines the id ai tool mode edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L746)

<a id="constant-constant-id-assistant-context-const-id-assistant-context-1079-src-main-ml-324741619"></a>
### ID_ASSISTANT_CONTEXT

```ml
const ID_ASSISTANT_CONTEXT = 1079
```

Defines the id assistant context constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L644)

<a id="constant-constant-id-assistant-panel-const-id-assistant-panel-1077-src-main-ml-1797607299"></a>
### ID_ASSISTANT_PANEL

```ml
const ID_ASSISTANT_PANEL = 1077
```

Defines the id assistant panel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L640)

<a id="constant-constant-id-assistant-send-const-id-assistant-send-1078-src-main-ml-1322276346"></a>
### ID_ASSISTANT_SEND

```ml
const ID_ASSISTANT_SEND = 1078
```

Defines the id assistant send constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L642)

<a id="constant-constant-id-autocomplete-list-const-id-autocomplete-list-1091-src-main-ml-97784131"></a>
### ID_AUTOCOMPLETE_LIST

```ml
const ID_AUTOCOMPLETE_LIST = 1091
```

Defines the id autocomplete list constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L422)

<a id="constant-constant-id-command-cancel-const-id-command-cancel-1564-src-main-ml-1473141264"></a>
### ID_COMMAND_CANCEL

```ml
const ID_COMMAND_CANCEL = 1564
```

Defines the id command cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L730)

<a id="constant-constant-id-command-list-const-id-command-list-1562-src-main-ml-889065486"></a>
### ID_COMMAND_LIST

```ml
const ID_COMMAND_LIST = 1562
```

Defines the id command list constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L726)

<a id="constant-constant-id-command-palette-const-id-command-palette-1052-src-main-ml-1431373546"></a>
### ID_COMMAND_PALETTE

```ml
const ID_COMMAND_PALETTE = 1052
```

Defines the id command palette constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L522)

<a id="constant-constant-id-command-run-const-id-command-run-1563-src-main-ml-13351065"></a>
### ID_COMMAND_RUN

```ml
const ID_COMMAND_RUN = 1563
```

Defines the id command run constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L728)

<a id="constant-constant-id-command-search-text-edit-const-id-command-search-text-edit-1561-src-main-ml-493633207"></a>
### ID_COMMAND_SEARCH_TEXT_EDIT

```ml
const ID_COMMAND_SEARCH_TEXT_EDIT = 1561
```

Defines the id command search text edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L724)

<a id="constant-constant-id-config-assistant-settings-const-id-config-assistant-settings-1080-src-main-ml-1826395845"></a>
### ID_CONFIG_ASSISTANT_SETTINGS

```ml
const ID_CONFIG_ASSISTANT_SETTINGS = 1080
```

Defines the id config assistant settings constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L646)

<a id="constant-constant-id-config-compile-settings-const-id-config-compile-settings-1024-src-main-ml-1862275653"></a>
### ID_CONFIG_COMPILE_SETTINGS

```ml
const ID_CONFIG_COMPILE_SETTINGS = 1024
```

Defines the id config compile settings constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L498)

<a id="constant-constant-id-config-compiler-ml-const-id-config-compiler-ml-1089-src-main-ml-470185482"></a>
### ID_CONFIG_COMPILER_ML

```ml
const ID_CONFIG_COMPILER_ML = 1089
```

Defines the self-hosted compiler selection command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L582)

<a id="constant-constant-id-config-compiler-reset-const-id-config-compiler-reset-1016-src-main-ml-2032452308"></a>
### ID_CONFIG_COMPILER_RESET

```ml
const ID_CONFIG_COMPILER_RESET = 1016
```

Defines the id config compiler reset constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L480)

<a id="constant-constant-id-config-compiler-select-const-id-config-compiler-select-1015-src-main-ml-1106117159"></a>
### ID_CONFIG_COMPILER_SELECT

```ml
const ID_CONFIG_COMPILER_SELECT = 1015
```

Defines the id config compiler select constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L478)

<a id="constant-constant-id-config-profile-debug-const-id-config-profile-debug-1043-src-main-ml-265678104"></a>
### ID_CONFIG_PROFILE_DEBUG

```ml
const ID_CONFIG_PROFILE_DEBUG = 1043
```

Defines the id config profile debug constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L500)

<a id="constant-constant-id-config-profile-release-const-id-config-profile-release-1044-src-main-ml-1884138033"></a>
### ID_CONFIG_PROFILE_RELEASE

```ml
const ID_CONFIG_PROFILE_RELEASE = 1044
```

Defines the id config profile release constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L502)

<a id="constant-constant-id-config-reload-const-id-config-reload-1018-src-main-ml-1622709438"></a>
### ID_CONFIG_RELOAD

```ml
const ID_CONFIG_RELOAD = 1018
```

Defines the id config reload constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L484)

<a id="constant-constant-id-config-show-const-id-config-show-1017-src-main-ml-1566647091"></a>
### ID_CONFIG_SHOW

```ml
const ID_CONFIG_SHOW = 1017
```

Defines the id config show constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L482)

<a id="constant-constant-id-config-theme-dark-const-id-config-theme-dark-1047-src-main-ml-1748697552"></a>
### ID_CONFIG_THEME_DARK

```ml
const ID_CONFIG_THEME_DARK = 1047
```

Defines the id config theme dark constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L506)

<a id="constant-constant-id-config-theme-light-const-id-config-theme-light-1046-src-main-ml-2072100079"></a>
### ID_CONFIG_THEME_LIGHT

```ml
const ID_CONFIG_THEME_LIGHT = 1046
```

Defines the id config theme light constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L504)

<a id="constant-constant-id-config-toggle-keep-going-const-id-config-toggle-keep-going-1019-src-main-ml-491057075"></a>
### ID_CONFIG_TOGGLE_KEEP_GOING

```ml
const ID_CONFIG_TOGGLE_KEEP_GOING = 1019
```

Defines the id config toggle keep going constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L486)

<a id="constant-constant-id-config-toggle-max-errors-const-id-config-toggle-max-errors-1022-src-main-ml-1000362445"></a>
### ID_CONFIG_TOGGLE_MAX_ERRORS

```ml
const ID_CONFIG_TOGGLE_MAX_ERRORS = 1022
```

Defines the id config toggle max errors constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L490)

<a id="constant-constant-id-config-toggle-subsystem-const-id-config-toggle-subsystem-1021-src-main-ml-1535810692"></a>
### ID_CONFIG_TOGGLE_SUBSYSTEM

```ml
const ID_CONFIG_TOGGLE_SUBSYSTEM = 1021
```

Defines the id config toggle subsystem constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L488)

<a id="constant-constant-id-ctx-editor-select-all-const-id-ctx-editor-select-all-1220-src-main-ml-1971508199"></a>
### ID_CTX_EDITOR_SELECT_ALL

```ml
const ID_CTX_EDITOR_SELECT_ALL = 1220
```

Defines the id ctx editor select all constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L793)

<a id="constant-constant-id-ctx-log-clear-const-id-ctx-log-clear-1232-src-main-ml-1770433348"></a>
### ID_CTX_LOG_CLEAR

```ml
const ID_CTX_LOG_CLEAR = 1232
```

Defines the id ctx log clear constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L799)

<a id="constant-constant-id-ctx-log-copy-const-id-ctx-log-copy-1230-src-main-ml-1600569996"></a>
### ID_CTX_LOG_COPY

```ml
const ID_CTX_LOG_COPY = 1230
```

Defines the id ctx log copy constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L795)

<a id="constant-constant-id-ctx-log-select-all-const-id-ctx-log-select-all-1231-src-main-ml-1817166811"></a>
### ID_CTX_LOG_SELECT_ALL

```ml
const ID_CTX_LOG_SELECT_ALL = 1231
```

Defines the id ctx log select all constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L797)

<a id="constant-constant-id-ctx-tab-close-const-id-ctx-tab-close-1201-src-main-ml-2089024010"></a>
### ID_CTX_TAB_CLOSE

```ml
const ID_CTX_TAB_CLOSE = 1201
```

Defines the id ctx tab close constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L769)

<a id="constant-constant-id-ctx-tab-close-all-const-id-ctx-tab-close-all-1203-src-main-ml-1686548644"></a>
### ID_CTX_TAB_CLOSE_ALL

```ml
const ID_CTX_TAB_CLOSE_ALL = 1203
```

Defines the id ctx tab close all constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L773)

<a id="constant-constant-id-ctx-tab-close-others-const-id-ctx-tab-close-others-1202-src-main-ml-1162848345"></a>
### ID_CTX_TAB_CLOSE_OTHERS

```ml
const ID_CTX_TAB_CLOSE_OTHERS = 1202
```

Defines the id ctx tab close others constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L771)

<a id="constant-constant-id-ctx-tree-copy-const-id-ctx-tree-copy-1213-src-main-ml-354742509"></a>
### ID_CTX_TREE_COPY

```ml
const ID_CTX_TREE_COPY = 1213
```

Defines the id ctx tree copy constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L783)

<a id="constant-constant-id-ctx-tree-delete-const-id-ctx-tree-delete-1216-src-main-ml-1082100930"></a>
### ID_CTX_TREE_DELETE

```ml
const ID_CTX_TREE_DELETE = 1216
```

Defines the id ctx tree delete constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L789)

<a id="constant-constant-id-ctx-tree-new-file-const-id-ctx-tree-new-file-1211-src-main-ml-408823483"></a>
### ID_CTX_TREE_NEW_FILE

```ml
const ID_CTX_TREE_NEW_FILE = 1211
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L779)

<a id="constant-constant-id-ctx-tree-new-folder-const-id-ctx-tree-new-folder-1212-src-main-ml-325213386"></a>
### ID_CTX_TREE_NEW_FOLDER

```ml
const ID_CTX_TREE_NEW_FOLDER = 1212
```

Defines the id ctx tree new folder constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L781)

<a id="constant-constant-id-ctx-tree-new-test-const-id-ctx-tree-new-test-1217-src-main-ml-1394293541"></a>
### ID_CTX_TREE_NEW_TEST

```ml
const ID_CTX_TREE_NEW_TEST = 1217
```

Defines the id ctx tree new test constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L791)

<a id="constant-constant-id-ctx-tree-open-const-id-ctx-tree-open-1210-src-main-ml-1007374898"></a>
### ID_CTX_TREE_OPEN

```ml
const ID_CTX_TREE_OPEN = 1210
```

Defines the id ctx tree open constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L775)

<a id="constant-constant-id-ctx-tree-paste-const-id-ctx-tree-paste-1214-src-main-ml-1750595890"></a>
### ID_CTX_TREE_PASTE

```ml
const ID_CTX_TREE_PASTE = 1214
```

Defines the id ctx tree paste constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L785)

<a id="constant-constant-id-ctx-tree-rename-const-id-ctx-tree-rename-1215-src-main-ml-1786694453"></a>
### ID_CTX_TREE_RENAME

```ml
const ID_CTX_TREE_RENAME = 1215
```

Defines the id ctx tree rename constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L787)

<a id="constant-constant-id-debug-breakpoints-const-id-debug-breakpoints-1116-src-main-ml-219449163"></a>
### ID_DEBUG_BREAKPOINTS

```ml
const ID_DEBUG_BREAKPOINTS = 1116
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L597)

<a id="constant-constant-id-debug-condition-const-id-debug-condition-1743-src-main-ml-798944609"></a>
### ID_DEBUG_CONDITION

```ml
const ID_DEBUG_CONDITION = 1743
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L456)

<a id="constant-constant-id-debug-continue-const-id-debug-continue-1112-src-main-ml-557424337"></a>
### ID_DEBUG_CONTINUE

```ml
const ID_DEBUG_CONTINUE = 1112
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L593)

<a id="constant-constant-id-debug-inspect-const-id-debug-inspect-1742-src-main-ml-771384796"></a>
### ID_DEBUG_INSPECT

```ml
const ID_DEBUG_INSPECT = 1742
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L455)

<a id="constant-constant-id-debug-native-const-id-debug-native-1117-src-main-ml-1684174718"></a>
### ID_DEBUG_NATIVE

```ml
const ID_DEBUG_NATIVE = 1117
```

Start a source-level session using compiler-emitted DWARF records.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L599)

<a id="constant-constant-id-debug-native-locals-const-id-debug-native-locals-1776-src-main-ml-1818726715"></a>
### ID_DEBUG_NATIVE_LOCALS

```ml
const ID_DEBUG_NATIVE_LOCALS = 1776
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L600)

<a id="constant-constant-id-debug-out-const-id-debug-out-1741-src-main-ml-792482741"></a>
### ID_DEBUG_OUT

```ml
const ID_DEBUG_OUT = 1741
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L454)

<a id="constant-constant-id-debug-over-const-id-debug-over-1740-src-main-ml-1632199592"></a>
### ID_DEBUG_OVER

```ml
const ID_DEBUG_OVER = 1740
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L453)

<a id="constant-constant-id-debug-stack-const-id-debug-stack-1114-src-main-ml-1358521577"></a>
### ID_DEBUG_STACK

```ml
const ID_DEBUG_STACK = 1114
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L595)

<a id="constant-constant-id-debug-start-const-id-debug-start-1110-src-main-ml-1811577089"></a>
### ID_DEBUG_START

```ml
const ID_DEBUG_START = 1110
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L591)

<a id="constant-constant-id-debug-step-const-id-debug-step-1113-src-main-ml-1836222498"></a>
### ID_DEBUG_STEP

```ml
const ID_DEBUG_STEP = 1113
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L594)

<a id="constant-constant-id-debug-toggle-breakpoint-const-id-debug-toggle-breakpoint-1111-src-main-ml-685508454"></a>
### ID_DEBUG_TOGGLE_BREAKPOINT

```ml
const ID_DEBUG_TOGGLE_BREAKPOINT = 1111
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L592)

<a id="constant-constant-id-debug-variables-const-id-debug-variables-1115-src-main-ml-530339404"></a>
### ID_DEBUG_VARIABLES

```ml
const ID_DEBUG_VARIABLES = 1115
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L596)

<a id="constant-constant-id-designer-const-id-designer-1700-src-main-ml-1816953336"></a>
### ID_DESIGNER

```ml
const ID_DESIGNER = 1700
```

Open a MiniGui designer window.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L448)

<a id="constant-constant-id-edit-complete-const-id-edit-complete-1033-src-main-ml-790106657"></a>
### ID_EDIT_COMPLETE

```ml
const ID_EDIT_COMPLETE = 1033
```

Defines the id edit complete constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L626)

<a id="constant-constant-id-edit-copy-const-id-edit-copy-1011-src-main-ml-325072209"></a>
### ID_EDIT_COPY

```ml
const ID_EDIT_COPY = 1011
```

Defines the id edit copy constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L470)

<a id="constant-constant-id-edit-cut-const-id-edit-cut-1010-src-main-ml-1443805228"></a>
### ID_EDIT_CUT

```ml
const ID_EDIT_CUT = 1010
```

Defines the id edit cut constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L468)

<a id="constant-constant-id-edit-find-const-id-edit-find-1037-src-main-ml-1504762225"></a>
### ID_EDIT_FIND

```ml
const ID_EDIT_FIND = 1037
```

Defines the id edit find constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L634)

<a id="constant-constant-id-edit-find-next-const-id-edit-find-next-1038-src-main-ml-1340995298"></a>
### ID_EDIT_FIND_NEXT

```ml
const ID_EDIT_FIND_NEXT = 1038
```

Defines the id edit find next constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L636)

<a id="constant-constant-id-edit-format-const-id-edit-format-1034-src-main-ml-1336778024"></a>
### ID_EDIT_FORMAT

```ml
const ID_EDIT_FORMAT = 1034
```

Defines the id edit format constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L628)

<a id="constant-constant-id-edit-paste-const-id-edit-paste-1012-src-main-ml-1631805334"></a>
### ID_EDIT_PASTE

```ml
const ID_EDIT_PASTE = 1012
```

Defines the id edit paste constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L472)

<a id="constant-constant-id-edit-redo-const-id-edit-redo-1014-src-main-ml-1301103536"></a>
### ID_EDIT_REDO

```ml
const ID_EDIT_REDO = 1014
```

Defines the id edit redo constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L476)

<a id="constant-constant-id-edit-rename-symbol-const-id-edit-rename-symbol-1062-src-main-ml-324183453"></a>
### ID_EDIT_RENAME_SYMBOL

```ml
const ID_EDIT_RENAME_SYMBOL = 1062
```

Defines the id edit rename symbol constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L540)

<a id="constant-constant-id-edit-select-all-const-id-edit-select-all-1075-src-main-ml-991827597"></a>
### ID_EDIT_SELECT_ALL

```ml
const ID_EDIT_SELECT_ALL = 1075
```

Defines the id edit select all constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L586)

<a id="constant-constant-id-edit-undo-const-id-edit-undo-1013-src-main-ml-2138737409"></a>
### ID_EDIT_UNDO

```ml
const ID_EDIT_UNDO = 1013
```

Defines the id edit undo constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L474)

<a id="constant-constant-id-editor-tabs-const-id-editor-tabs-1005-src-main-ml-155476856"></a>
### ID_EDITOR_TABS

```ml
const ID_EDITOR_TABS = 1005
```

Defines the id editor tabs constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L418)

<a id="constant-constant-id-extract-function-const-id-extract-function-1732-src-main-ml-1432864349"></a>
### ID_EXTRACT_FUNCTION

```ml
const ID_EXTRACT_FUNCTION = 1732
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L451)

<a id="constant-constant-id-extract-variable-const-id-extract-variable-1731-src-main-ml-1463956448"></a>
### ID_EXTRACT_VARIABLE

```ml
const ID_EXTRACT_VARIABLE = 1731
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L450)

<a id="constant-constant-id-file-build-const-id-file-build-1002-src-main-ml-484335591"></a>
### ID_FILE_BUILD

```ml
const ID_FILE_BUILD = 1002
```

Defines the id file build constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L438)

<a id="constant-constant-id-file-clean-const-id-file-clean-1040-src-main-ml-1653506105"></a>
### ID_FILE_CLEAN

```ml
const ID_FILE_CLEAN = 1040
```

Defines the id file clean constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L460)

<a id="constant-constant-id-file-close-tab-const-id-file-close-tab-1076-src-main-ml-1169184436"></a>
### ID_FILE_CLOSE_TAB

```ml
const ID_FILE_CLOSE_TAB = 1076
```

Defines the id file close tab constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L588)

<a id="constant-constant-id-file-exit-const-id-file-exit-1004-src-main-ml-992954605"></a>
### ID_FILE_EXIT

```ml
const ID_FILE_EXIT = 1004
```

Defines the id file exit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L442)

<a id="constant-constant-id-file-new-project-const-id-file-new-project-1008-src-main-ml-1931188385"></a>
### ID_FILE_NEW_PROJECT

```ml
const ID_FILE_NEW_PROJECT = 1008
```

Defines the id file new project constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L446)

<a id="constant-constant-id-file-open-project-const-id-file-open-project-1006-src-main-ml-102444275"></a>
### ID_FILE_OPEN_PROJECT

```ml
const ID_FILE_OPEN_PROJECT = 1006
```

Defines the id file open project constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L434)

<a id="constant-constant-id-file-quick-open-const-id-file-quick-open-1056-src-main-ml-1984866218"></a>
### ID_FILE_QUICK_OPEN

```ml
const ID_FILE_QUICK_OPEN = 1056
```

Defines the id file quick open constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L466)

<a id="constant-constant-id-file-rebuild-const-id-file-rebuild-1041-src-main-ml-1354944698"></a>
### ID_FILE_REBUILD

```ml
const ID_FILE_REBUILD = 1041
```

Defines the id file rebuild constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L462)

<a id="constant-constant-id-file-recent-files-const-id-file-recent-files-1065-src-main-ml-1571725206"></a>
### ID_FILE_RECENT_FILES

```ml
const ID_FILE_RECENT_FILES = 1065
```

Defines the id file recent files constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L546)

<a id="constant-constant-id-file-reload-const-id-file-reload-1003-src-main-ml-1925060746"></a>
### ID_FILE_RELOAD

```ml
const ID_FILE_RELOAD = 1003
```

Defines the id file reload constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L440)

<a id="constant-constant-id-file-run-const-id-file-run-1007-src-main-ml-1096683864"></a>
### ID_FILE_RUN

```ml
const ID_FILE_RUN = 1007
```

Defines the id file run constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L444)

<a id="constant-constant-id-file-save-const-id-file-save-1001-src-main-ml-1230067852"></a>
### ID_FILE_SAVE

```ml
const ID_FILE_SAVE = 1001
```

Defines the id file save constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L436)

<a id="constant-constant-id-file-save-all-const-id-file-save-all-1074-src-main-ml-1735413640"></a>
### ID_FILE_SAVE_ALL

```ml
const ID_FILE_SAVE_ALL = 1074
```

Defines the id file save all constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L564)

<a id="constant-constant-id-file-stop-const-id-file-stop-1042-src-main-ml-310027243"></a>
### ID_FILE_STOP

```ml
const ID_FILE_STOP = 1042
```

Defines the id file stop constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L464)

<a id="constant-constant-id-file-test-const-id-file-test-1009-src-main-ml-1125409358"></a>
### ID_FILE_TEST

```ml
const ID_FILE_TEST = 1009
```

Defines the id file test constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L458)

<a id="constant-constant-id-file-test-current-const-id-file-test-current-1063-src-main-ml-2046706442"></a>
### ID_FILE_TEST_CURRENT

```ml
const ID_FILE_TEST_CURRENT = 1063
```

Defines the id file test current constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L542)

<a id="constant-constant-id-file-test-related-const-id-file-test-related-1064-src-main-ml-831448775"></a>
### ID_FILE_TEST_RELATED

```ml
const ID_FILE_TEST_RELATED = 1064
```

Defines the id file test related constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L544)

<a id="constant-constant-id-file-test-rerun-failed-const-id-file-test-rerun-failed-1095-src-main-ml-2055097835"></a>
### ID_FILE_TEST_RERUN_FAILED

```ml
const ID_FILE_TEST_RERUN_FAILED = 1095
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L590)

<a id="constant-constant-id-file-test-selected-const-id-file-test-selected-1094-src-main-ml-1804570220"></a>
### ID_FILE_TEST_SELECTED

```ml
const ID_FILE_TEST_SELECTED = 1094
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L589)

<a id="constant-constant-id-find-cancel-const-id-find-cancel-1523-src-main-ml-204219527"></a>
### ID_FIND_CANCEL

```ml
const ID_FIND_CANCEL = 1523
```

Defines the id find cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L704)

<a id="constant-constant-id-find-ok-const-id-find-ok-1522-src-main-ml-1376521108"></a>
### ID_FIND_OK

```ml
const ID_FIND_OK = 1522
```

Defines the id find ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L702)

<a id="constant-constant-id-find-text-edit-const-id-find-text-edit-1521-src-main-ml-929827675"></a>
### ID_FIND_TEXT_EDIT

```ml
const ID_FIND_TEXT_EDIT = 1521
```

Defines the id find text edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L700)

<a id="constant-constant-id-git-branches-const-id-git-branches-1752-src-main-ml-769106923"></a>
### ID_GIT_BRANCHES

```ml
const ID_GIT_BRANCHES = 1752
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L610)

<a id="constant-constant-id-git-browser-const-id-git-browser-1753-src-main-ml-400247988"></a>
### ID_GIT_BROWSER

```ml
const ID_GIT_BROWSER = 1753
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L611)

<a id="constant-constant-id-git-commit-const-id-git-commit-1125-src-main-ml-1461039807"></a>
### ID_GIT_COMMIT

```ml
const ID_GIT_COMMIT = 1125
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L606)

<a id="constant-constant-id-git-conflicts-const-id-git-conflicts-1754-src-main-ml-1036187519"></a>
### ID_GIT_CONFLICTS

```ml
const ID_GIT_CONFLICTS = 1754
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L612)

<a id="constant-constant-id-git-diff-staged-const-id-git-diff-staged-1122-src-main-ml-1026598482"></a>
### ID_GIT_DIFF_STAGED

```ml
const ID_GIT_DIFF_STAGED = 1122
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L603)

<a id="constant-constant-id-git-diff-working-const-id-git-diff-working-1121-src-main-ml-1289243323"></a>
### ID_GIT_DIFF_WORKING

```ml
const ID_GIT_DIFF_WORKING = 1121
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L602)

<a id="constant-constant-id-git-fetch-const-id-git-fetch-1756-src-main-ml-2129083439"></a>
### ID_GIT_FETCH

```ml
const ID_GIT_FETCH = 1756
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L614)

<a id="constant-constant-id-git-force-const-id-git-force-1775-src-main-ml-182149950"></a>
### ID_GIT_FORCE

```ml
const ID_GIT_FORCE = 1775
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L618)

<a id="constant-constant-id-git-history-const-id-git-history-1126-src-main-ml-7074618"></a>
### ID_GIT_HISTORY

```ml
const ID_GIT_HISTORY = 1126
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L607)

<a id="constant-constant-id-git-merge-const-id-git-merge-1758-src-main-ml-203869157"></a>
### ID_GIT_MERGE

```ml
const ID_GIT_MERGE = 1758
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L616)

<a id="constant-constant-id-git-message-cancel-const-id-git-message-cancel-1129-src-main-ml-201194607"></a>
### ID_GIT_MESSAGE_CANCEL

```ml
const ID_GIT_MESSAGE_CANCEL = 1129
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L624)

<a id="constant-constant-id-git-message-edit-const-id-git-message-edit-1127-src-main-ml-1587190433"></a>
### ID_GIT_MESSAGE_EDIT

```ml
const ID_GIT_MESSAGE_EDIT = 1127
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L622)

<a id="constant-constant-id-git-message-ok-const-id-git-message-ok-1128-src-main-ml-1052899912"></a>
### ID_GIT_MESSAGE_OK

```ml
const ID_GIT_MESSAGE_OK = 1128
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L623)

<a id="constant-constant-id-git-push-const-id-git-push-1757-src-main-ml-657959040"></a>
### ID_GIT_PUSH

```ml
const ID_GIT_PUSH = 1757
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L615)

<a id="constant-constant-id-git-rebase-const-id-git-rebase-1759-src-main-ml-6915270"></a>
### ID_GIT_REBASE

```ml
const ID_GIT_REBASE = 1759
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L617)

<a id="constant-constant-id-git-resolved-const-id-git-resolved-1755-src-main-ml-579341374"></a>
### ID_GIT_RESOLVED

```ml
const ID_GIT_RESOLVED = 1755
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L613)

<a id="constant-constant-id-git-stage-const-id-git-stage-1123-src-main-ml-2046547865"></a>
### ID_GIT_STAGE

```ml
const ID_GIT_STAGE = 1123
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L604)

<a id="constant-constant-id-git-staged-view-const-id-git-staged-view-1751-src-main-ml-595943942"></a>
### ID_GIT_STAGED_VIEW

```ml
const ID_GIT_STAGED_VIEW = 1751
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L609)

<a id="constant-constant-id-git-status-const-id-git-status-1120-src-main-ml-1541877856"></a>
### ID_GIT_STATUS

```ml
const ID_GIT_STATUS = 1120
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L601)

<a id="constant-constant-id-git-unstage-const-id-git-unstage-1124-src-main-ml-1441249358"></a>
### ID_GIT_UNSTAGE

```ml
const ID_GIT_UNSTAGE = 1124
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L605)

<a id="constant-constant-id-git-visual-const-id-git-visual-1750-src-main-ml-2077411777"></a>
### ID_GIT_VISUAL

```ml
const ID_GIT_VISUAL = 1750
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L608)

<a id="constant-constant-id-goto-line-cancel-const-id-goto-line-cancel-1513-src-main-ml-1219644982"></a>
### ID_GOTO_LINE_CANCEL

```ml
const ID_GOTO_LINE_CANCEL = 1513
```

Defines the id goto line cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L698)

<a id="constant-constant-id-goto-line-edit-const-id-goto-line-edit-1511-src-main-ml-1889761812"></a>
### ID_GOTO_LINE_EDIT

```ml
const ID_GOTO_LINE_EDIT = 1511
```

Defines the id goto line edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L694)

<a id="constant-constant-id-goto-line-ok-const-id-goto-line-ok-1512-src-main-ml-848601441"></a>
### ID_GOTO_LINE_OK

```ml
const ID_GOTO_LINE_OK = 1512
```

Defines the id goto line ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L696)

<a id="constant-constant-id-help-about-const-id-help-about-1020-src-main-ml-968691227"></a>
### ID_HELP_ABOUT

```ml
const ID_HELP_ABOUT = 1020
```

Defines the id help about constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L492)

<a id="constant-constant-id-help-language-const-id-help-language-1023-src-main-ml-591659096"></a>
### ID_HELP_LANGUAGE

```ml
const ID_HELP_LANGUAGE = 1023
```

Defines the id help language constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L494)

<a id="constant-constant-id-help-language-search-const-id-help-language-search-1045-src-main-ml-506133754"></a>
### ID_HELP_LANGUAGE_SEARCH

```ml
const ID_HELP_LANGUAGE_SEARCH = 1045
```

Defines the id help language search constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L496)

<a id="constant-constant-id-help-search-cancel-const-id-help-search-cancel-1543-src-main-ml-795674887"></a>
### ID_HELP_SEARCH_CANCEL

```ml
const ID_HELP_SEARCH_CANCEL = 1543
```

Defines the id help search cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L716)

<a id="constant-constant-id-help-search-ok-const-id-help-search-ok-1542-src-main-ml-1506533808"></a>
### ID_HELP_SEARCH_OK

```ml
const ID_HELP_SEARCH_OK = 1542
```

Defines the id help search ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L714)

<a id="constant-constant-id-help-search-text-edit-const-id-help-search-text-edit-1541-src-main-ml-981478145"></a>
### ID_HELP_SEARCH_TEXT_EDIT

```ml
const ID_HELP_SEARCH_TEXT_EDIT = 1541
```

Defines the id help search text edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L712)

<a id="constant-constant-id-help-welcome-const-id-help-welcome-1035-src-main-ml-693788429"></a>
### ID_HELP_WELCOME

```ml
const ID_HELP_WELCOME = 1035
```

Defines the id help welcome constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L630)

<a id="constant-constant-id-keys-const-id-keys-1762-src-main-ml-600180832"></a>
### ID_KEYS

```ml
const ID_KEYS = 1762
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L621)

<a id="constant-constant-id-layout-const-id-layout-1760-src-main-ml-1162902742"></a>
### ID_LAYOUT

```ml
const ID_LAYOUT = 1760
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L619)

<a id="constant-constant-id-minidoc-generate-const-id-minidoc-generate-1087-src-main-ml-665503812"></a>
### ID_MINIDOC_GENERATE

```ml
const ID_MINIDOC_GENERATE = 1087
```

Defines the MiniDoc generation command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L578)

<a id="constant-constant-id-minidoc-view-const-id-minidoc-view-1088-src-main-ml-409793509"></a>
### ID_MINIDOC_VIEW

```ml
const ID_MINIDOC_VIEW = 1088
```

Defines the MiniDoc documentation view command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L580)

<a id="constant-constant-id-minimap-const-id-minimap-1761-src-main-ml-787045733"></a>
### ID_MINIMAP

```ml
const ID_MINIMAP = 1761
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L620)

<a id="constant-constant-id-nav-back-const-id-nav-back-1066-src-main-ml-986321105"></a>
### ID_NAV_BACK

```ml
const ID_NAV_BACK = 1066
```

Defines the id nav back constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L548)

<a id="constant-constant-id-nav-bookmarks-const-id-nav-bookmarks-1069-src-main-ml-1203769632"></a>
### ID_NAV_BOOKMARKS

```ml
const ID_NAV_BOOKMARKS = 1069
```

Defines the id nav bookmarks constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L554)

<a id="constant-constant-id-nav-call-hierarchy-const-id-nav-call-hierarchy-1058-src-main-ml-955614204"></a>
### ID_NAV_CALL_HIERARCHY

```ml
const ID_NAV_CALL_HIERARCHY = 1058
```

Defines the id nav call hierarchy constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L532)

<a id="constant-constant-id-nav-code-inspections-const-id-nav-code-inspections-1060-src-main-ml-190310135"></a>
### ID_NAV_CODE_INSPECTIONS

```ml
const ID_NAV_CODE_INSPECTIONS = 1060
```

Defines the id nav code inspections constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L536)

<a id="constant-constant-id-nav-file-structure-const-id-nav-file-structure-1072-src-main-ml-1476398192"></a>
### ID_NAV_FILE_STRUCTURE

```ml
const ID_NAV_FILE_STRUCTURE = 1072
```

Defines the id nav file structure constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L560)

<a id="constant-constant-id-nav-find-references-const-id-nav-find-references-1049-src-main-ml-1831729216"></a>
### ID_NAV_FIND_REFERENCES

```ml
const ID_NAV_FIND_REFERENCES = 1049
```

Defines the id nav find references constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L516)

<a id="constant-constant-id-nav-forward-const-id-nav-forward-1067-src-main-ml-2064938070"></a>
### ID_NAV_FORWARD

```ml
const ID_NAV_FORWARD = 1067
```

Defines the id nav forward constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L550)

<a id="constant-constant-id-nav-goto-definition-const-id-nav-goto-definition-1039-src-main-ml-886940585"></a>
### ID_NAV_GOTO_DEFINITION

```ml
const ID_NAV_GOTO_DEFINITION = 1039
```

Defines the id nav goto definition constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L638)

<a id="constant-constant-id-nav-goto-line-const-id-nav-goto-line-1036-src-main-ml-243862326"></a>
### ID_NAV_GOTO_LINE

```ml
const ID_NAV_GOTO_LINE = 1036
```

Defines the id nav goto line constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L632)

<a id="constant-constant-id-nav-goto-symbol-const-id-nav-goto-symbol-1051-src-main-ml-1383134685"></a>
### ID_NAV_GOTO_SYMBOL

```ml
const ID_NAV_GOTO_SYMBOL = 1051
```

Defines the id nav goto symbol constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L520)

<a id="constant-constant-id-nav-import-graph-const-id-nav-import-graph-1057-src-main-ml-1388589941"></a>
### ID_NAV_IMPORT_GRAPH

```ml
const ID_NAV_IMPORT_GRAPH = 1057
```

Defines the id nav import graph constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L530)

<a id="constant-constant-id-nav-next-bookmark-const-id-nav-next-bookmark-1070-src-main-ml-1904707360"></a>
### ID_NAV_NEXT_BOOKMARK

```ml
const ID_NAV_NEXT_BOOKMARK = 1070
```

Defines the id nav next bookmark constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L556)

<a id="constant-constant-id-nav-outline-const-id-nav-outline-1030-src-main-ml-1111564356"></a>
### ID_NAV_OUTLINE

```ml
const ID_NAV_OUTLINE = 1030
```

Defines the id nav outline constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L508)

<a id="constant-constant-id-nav-prev-bookmark-const-id-nav-prev-bookmark-1071-src-main-ml-359099811"></a>
### ID_NAV_PREV_BOOKMARK

```ml
const ID_NAV_PREV_BOOKMARK = 1071
```

Defines the id nav prev bookmark constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L558)

<a id="constant-constant-id-nav-problems-const-id-nav-problems-1032-src-main-ml-1966361420"></a>
### ID_NAV_PROBLEMS

```ml
const ID_NAV_PROBLEMS = 1032
```

Defines the id nav problems constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L512)

<a id="constant-constant-id-nav-project-index-const-id-nav-project-index-1048-src-main-ml-150321431"></a>
### ID_NAV_PROJECT_INDEX

```ml
const ID_NAV_PROJECT_INDEX = 1048
```

Defines the id nav project index constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L514)

<a id="constant-constant-id-nav-project-symbols-const-id-nav-project-symbols-1050-src-main-ml-1752210432"></a>
### ID_NAV_PROJECT_SYMBOLS

```ml
const ID_NAV_PROJECT_SYMBOLS = 1050
```

Defines the id nav project symbols constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L518)

<a id="constant-constant-id-nav-related-tests-const-id-nav-related-tests-1061-src-main-ml-127401420"></a>
### ID_NAV_RELATED_TESTS

```ml
const ID_NAV_RELATED_TESTS = 1061
```

Defines the id nav related tests constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L538)

<a id="constant-constant-id-nav-reveal-active-file-const-id-nav-reveal-active-file-1073-src-main-ml-1743165739"></a>
### ID_NAV_REVEAL_ACTIVE_FILE

```ml
const ID_NAV_REVEAL_ACTIVE_FILE = 1073
```

Defines the id nav reveal active file constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L562)

<a id="constant-constant-id-nav-search-word-const-id-nav-search-word-1031-src-main-ml-775676837"></a>
### ID_NAV_SEARCH_WORD

```ml
const ID_NAV_SEARCH_WORD = 1031
```

Defines the id nav search word constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L510)

<a id="constant-constant-id-nav-symbol-info-const-id-nav-symbol-info-1059-src-main-ml-275004167"></a>
### ID_NAV_SYMBOL_INFO

```ml
const ID_NAV_SYMBOL_INFO = 1059
```

Defines the id nav symbol info constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L534)

<a id="constant-constant-id-nav-test-explorer-const-id-nav-test-explorer-1055-src-main-ml-1380925225"></a>
### ID_NAV_TEST_EXPLORER

```ml
const ID_NAV_TEST_EXPLORER = 1055
```

Defines the id nav test explorer constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L528)

<a id="constant-constant-id-nav-todos-const-id-nav-todos-1054-src-main-ml-592015956"></a>
### ID_NAV_TODOS

```ml
const ID_NAV_TODOS = 1054
```

Defines the id nav todos constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L526)

<a id="constant-constant-id-nav-toggle-bookmark-const-id-nav-toggle-bookmark-1068-src-main-ml-1154910875"></a>
### ID_NAV_TOGGLE_BOOKMARK

```ml
const ID_NAV_TOGGLE_BOOKMARK = 1068
```

Defines the id nav toggle bookmark constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L552)

<a id="constant-constant-id-nav-variables-const-id-nav-variables-1093-src-main-ml-595612353"></a>
### ID_NAV_VARIABLES

```ml
const ID_NAV_VARIABLES = 1093
```

Defines the active-file variable preview command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L584)

<a id="constant-constant-id-nav-workspace-health-const-id-nav-workspace-health-1053-src-main-ml-938208265"></a>
### ID_NAV_WORKSPACE_HEALTH

```ml
const ID_NAV_WORKSPACE_HEALTH = 1053
```

Defines the id nav workspace health constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L524)

<a id="constant-constant-id-new-form-const-id-new-form-1730-src-main-ml-999175159"></a>
### ID_NEW_FORM

```ml
const ID_NEW_FORM = 1730
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L449)

<a id="constant-constant-id-new-modern-file-const-id-new-modern-file-1440-src-main-ml-227836977"></a>
### ID_NEW_MODERN_FILE

```ml
const ID_NEW_MODERN_FILE = 1440
```

Defines the id ctx tree new file constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L777)

<a id="constant-constant-id-new-modern-test-const-id-new-modern-test-1441-src-main-ml-1335396914"></a>
### ID_NEW_MODERN_TEST

```ml
const ID_NEW_MODERN_TEST = 1441
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L778)

<a id="constant-constant-id-new-project-cancel-const-id-new-project-cancel-1505-src-main-ml-1043388169"></a>
### ID_NEW_PROJECT_CANCEL

```ml
const ID_NEW_PROJECT_CANCEL = 1505
```

Defines the id new project cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L692)

<a id="constant-constant-id-new-project-kind-const-id-new-project-kind-1503-src-main-ml-595303419"></a>
### ID_NEW_PROJECT_KIND

```ml
const ID_NEW_PROJECT_KIND = 1503
```

Defines the id new project kind constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L688)

<a id="constant-constant-id-new-project-name-edit-const-id-new-project-name-edit-1501-src-main-ml-929835917"></a>
### ID_NEW_PROJECT_NAME_EDIT

```ml
const ID_NEW_PROJECT_NAME_EDIT = 1501
```

Defines the id new project name edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L684)

<a id="constant-constant-id-new-project-ok-const-id-new-project-ok-1504-src-main-ml-1895906170"></a>
### ID_NEW_PROJECT_OK

```ml
const ID_NEW_PROJECT_OK = 1504
```

Defines the id new project ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L690)

<a id="constant-constant-id-new-project-parent-edit-const-id-new-project-parent-edit-1502-src-main-ml-1152804702"></a>
### ID_NEW_PROJECT_PARENT_EDIT

```ml
const ID_NEW_PROJECT_PARENT_EDIT = 1502
```

Defines the id new project parent edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L686)

<a id="constant-constant-id-organize-imports-const-id-organize-imports-1733-src-main-ml-24005934"></a>
### ID_ORGANIZE_IMPORTS

```ml
const ID_ORGANIZE_IMPORTS = 1733
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L452)

<a id="constant-constant-id-panel-activity-const-id-panel-activity-1131-src-main-ml-1524910594"></a>
### ID_PANEL_ACTIVITY

```ml
const ID_PANEL_ACTIVITY = 1131
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L426)

<a id="constant-constant-id-panel-assistant-const-id-panel-assistant-1135-src-main-ml-1109668762"></a>
### ID_PANEL_ASSISTANT

```ml
const ID_PANEL_ASSISTANT = 1135
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L430)

<a id="constant-constant-id-panel-build-const-id-panel-build-1777-src-main-ml-1477023318"></a>
### ID_PANEL_BUILD

```ml
const ID_PANEL_BUILD = 1777
```

Bottom output tab command IDs.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L424)

<a id="constant-constant-id-panel-console-const-id-panel-console-1130-src-main-ml-1460150343"></a>
### ID_PANEL_CONSOLE

```ml
const ID_PANEL_CONSOLE = 1130
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L425)

<a id="constant-constant-id-panel-git-const-id-panel-git-1133-src-main-ml-903767972"></a>
### ID_PANEL_GIT

```ml
const ID_PANEL_GIT = 1133
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L428)

<a id="constant-constant-id-panel-problems-const-id-panel-problems-1132-src-main-ml-383730171"></a>
### ID_PANEL_PROBLEMS

```ml
const ID_PANEL_PROBLEMS = 1132
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L427)

<a id="constant-constant-id-panel-results-const-id-panel-results-1134-src-main-ml-1166675773"></a>
### ID_PANEL_RESULTS

```ml
const ID_PANEL_RESULTS = 1134
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L429)

<a id="constant-constant-id-pixels-build-const-id-pixels-build-1083-src-main-ml-1444466232"></a>
### ID_PIXELS_BUILD

```ml
const ID_PIXELS_BUILD = 1083
```

Defines the MiniPixels build command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L570)

<a id="constant-constant-id-pixels-catalog-const-id-pixels-catalog-1085-src-main-ml-760847854"></a>
### ID_PIXELS_CATALOG

```ml
const ID_PIXELS_CATALOG = 1085
```

Defines the MiniPixels asset catalog command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L574)

<a id="constant-constant-id-pixels-pack-const-id-pixels-pack-1082-src-main-ml-1071153527"></a>
### ID_PIXELS_PACK

```ml
const ID_PIXELS_PACK = 1082
```

Defines the MiniPixels pack command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L568)

<a id="constant-constant-id-pixels-preview-const-id-pixels-preview-1086-src-main-ml-1420784931"></a>
### ID_PIXELS_PREVIEW

```ml
const ID_PIXELS_PREVIEW = 1086
```

Defines the MiniPixels visual gallery command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L576)

<a id="constant-constant-id-pixels-run-const-id-pixels-run-1084-src-main-ml-37495093"></a>
### ID_PIXELS_RUN

```ml
const ID_PIXELS_RUN = 1084
```

Defines the MiniPixels run command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L572)

<a id="constant-constant-id-pixels-validate-const-id-pixels-validate-1081-src-main-ml-206422284"></a>
### ID_PIXELS_VALIDATE

```ml
const ID_PIXELS_VALIDATE = 1081
```

Defines the MiniPixels validation command.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L566)

<a id="constant-constant-id-project-tree-const-id-project-tree-1000-src-main-ml-757123793"></a>
### ID_PROJECT_TREE

```ml
const ID_PROJECT_TREE = 1000
```

Defines the id project tree constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L416)

<a id="constant-constant-id-quick-open-cancel-const-id-quick-open-cancel-1573-src-main-ml-196241920"></a>
### ID_QUICK_OPEN_CANCEL

```ml
const ID_QUICK_OPEN_CANCEL = 1573
```

Defines the id quick open cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L736)

<a id="constant-constant-id-quick-open-ok-const-id-quick-open-ok-1572-src-main-ml-1861083099"></a>
### ID_QUICK_OPEN_OK

```ml
const ID_QUICK_OPEN_OK = 1572
```

Defines the id quick open ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L734)

<a id="constant-constant-id-quick-open-text-edit-const-id-quick-open-text-edit-1571-src-main-ml-1748495126"></a>
### ID_QUICK_OPEN_TEXT_EDIT

```ml
const ID_QUICK_OPEN_TEXT_EDIT = 1571
```

Defines the id quick open text edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L732)

<a id="constant-constant-id-reload-disk-const-id-reload-disk-1442-src-main-ml-1563416739"></a>
### ID_RELOAD_DISK

```ml
const ID_RELOAD_DISK = 1442
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3176)

<a id="constant-constant-id-rename-cancel-const-id-rename-cancel-1533-src-main-ml-1621810512"></a>
### ID_RENAME_CANCEL

```ml
const ID_RENAME_CANCEL = 1533
```

Defines the id rename cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L710)

<a id="constant-constant-id-rename-ok-const-id-rename-ok-1532-src-main-ml-1022684535"></a>
### ID_RENAME_OK

```ml
const ID_RENAME_OK = 1532
```

Defines the id rename ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L708)

<a id="constant-constant-id-rename-text-edit-const-id-rename-text-edit-1531-src-main-ml-1178086942"></a>
### ID_RENAME_TEXT_EDIT

```ml
const ID_RENAME_TEXT_EDIT = 1531
```

Defines the id rename text edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L706)

<a id="constant-constant-id-restore-previous-const-id-restore-previous-1443-src-main-ml-2035305880"></a>
### ID_RESTORE_PREVIOUS

```ml
const ID_RESTORE_PREVIOUS = 1443
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L3177)

<a id="constant-constant-id-result-list-const-id-result-list-1090-src-main-ml-1049555986"></a>
### ID_RESULT_LIST

```ml
const ID_RESULT_LIST = 1090
```

Defines the id result list constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L420)

<a id="constant-constant-id-settings-cancel-const-id-settings-cancel-1406-src-main-ml-653908689"></a>
### ID_SETTINGS_CANCEL

```ml
const ID_SETTINGS_CANCEL = 1406
```

Defines the id settings cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L665)

<a id="constant-constant-id-settings-compiler-browse-const-id-settings-compiler-browse-1402-src-main-ml-1592472911"></a>
### ID_SETTINGS_COMPILER_BROWSE

```ml
const ID_SETTINGS_COMPILER_BROWSE = 1402
```

Defines the id settings compiler browse constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L657)

<a id="constant-constant-id-settings-compiler-edit-const-id-settings-compiler-edit-1413-src-main-ml-1009862733"></a>
### ID_SETTINGS_COMPILER_EDIT

```ml
const ID_SETTINGS_COMPILER_EDIT = 1413
```

Defines the id settings compiler edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L671)

<a id="constant-constant-id-settings-entry-browse-const-id-settings-entry-browse-1401-src-main-ml-1997822894"></a>
### ID_SETTINGS_ENTRY_BROWSE

```ml
const ID_SETTINGS_ENTRY_BROWSE = 1401
```

Defines the id settings entry browse constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L655)

<a id="constant-constant-id-settings-entry-edit-const-id-settings-entry-edit-1411-src-main-ml-1759667231"></a>
### ID_SETTINGS_ENTRY_EDIT

```ml
const ID_SETTINGS_ENTRY_EDIT = 1411
```

Defines the id settings entry edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L667)

<a id="constant-constant-id-settings-extra-edit-const-id-settings-extra-edit-1415-src-main-ml-1012224427"></a>
### ID_SETTINGS_EXTRA_EDIT

```ml
const ID_SETTINGS_EXTRA_EDIT = 1415
```

Defines the id settings extra edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L675)

<a id="constant-constant-id-settings-keep-going-const-id-settings-keep-going-1403-src-main-ml-1144581730"></a>
### ID_SETTINGS_KEEP_GOING

```ml
const ID_SETTINGS_KEEP_GOING = 1403
```

Defines the id settings keep going constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L659)

<a id="constant-constant-id-settings-max-edit-const-id-settings-max-edit-1414-src-main-ml-640215764"></a>
### ID_SETTINGS_MAX_EDIT

```ml
const ID_SETTINGS_MAX_EDIT = 1414
```

Defines the id settings max edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L673)

<a id="constant-constant-id-settings-ok-const-id-settings-ok-1405-src-main-ml-1700950928"></a>
### ID_SETTINGS_OK

```ml
const ID_SETTINGS_OK = 1405
```

Defines the id settings ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L663)

<a id="constant-constant-id-settings-output-edit-const-id-settings-output-edit-1412-src-main-ml-1240890790"></a>
### ID_SETTINGS_OUTPUT_EDIT

```ml
const ID_SETTINGS_OUTPUT_EDIT = 1412
```

Defines the id settings output edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L669)

<a id="constant-constant-id-settings-run-args-edit-const-id-settings-run-args-edit-1417-src-main-ml-1126668193"></a>
### ID_SETTINGS_RUN_ARGS_EDIT

```ml
const ID_SETTINGS_RUN_ARGS_EDIT = 1417
```

Defines the id settings run args edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L679)

<a id="constant-constant-id-settings-subsystem-const-id-settings-subsystem-1404-src-main-ml-1044785057"></a>
### ID_SETTINGS_SUBSYSTEM

```ml
const ID_SETTINGS_SUBSYSTEM = 1404
```

Defines the id settings subsystem constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L661)

<a id="constant-constant-id-settings-test-edit-const-id-settings-test-edit-1416-src-main-ml-1923241022"></a>
### ID_SETTINGS_TEST_EDIT

```ml
const ID_SETTINGS_TEST_EDIT = 1416
```

Defines the id settings test edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L677)

<a id="constant-constant-id-settings-workdir-edit-const-id-settings-workdir-edit-1418-src-main-ml-1712791668"></a>
### ID_SETTINGS_WORKDIR_EDIT

```ml
const ID_SETTINGS_WORKDIR_EDIT = 1418
```

Defines the id settings workdir edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L681)

<a id="constant-constant-id-symbol-search-cancel-const-id-symbol-search-cancel-1553-src-main-ml-1062014338"></a>
### ID_SYMBOL_SEARCH_CANCEL

```ml
const ID_SYMBOL_SEARCH_CANCEL = 1553
```

Defines the id symbol search cancel constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L722)

<a id="constant-constant-id-symbol-search-ok-const-id-symbol-search-ok-1552-src-main-ml-221678961"></a>
### ID_SYMBOL_SEARCH_OK

```ml
const ID_SYMBOL_SEARCH_OK = 1552
```

Defines the id symbol search ok constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L720)

<a id="constant-constant-id-symbol-search-text-edit-const-id-symbol-search-text-edit-1551-src-main-ml-1675680050"></a>
### ID_SYMBOL_SEARCH_TEXT_EDIT

```ml
const ID_SYMBOL_SEARCH_TEXT_EDIT = 1551
```

Defines the id symbol search text edit constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L718)

<a id="constant-constant-id-window-maximize-const-id-window-maximize-1102-src-main-ml-115901512"></a>
### ID_WINDOW_MAXIMIZE

```ml
const ID_WINDOW_MAXIMIZE = 1102
```

Defines the id window maximize constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L650)

<a id="constant-constant-id-window-minimize-const-id-window-minimize-1101-src-main-ml-1482583945"></a>
### ID_WINDOW_MINIMIZE

```ml
const ID_WINDOW_MINIMIZE = 1101
```

Defines the id window minimize constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L648)

<a id="constant-constant-id-window-restore-const-id-window-restore-1103-src-main-ml-1394889447"></a>
### ID_WINDOW_RESTORE

```ml
const ID_WINDOW_RESTORE = 1103
```

Defines the id window restore constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L652)

<a id="constant-constant-live-diagnostics-idle-ms-const-live-diagnostics-idle-ms-850-src-main-ml-1654836199"></a>
### LIVE_DIAGNOSTICS_IDLE_MS

```ml
const LIVE_DIAGNOSTICS_IDLE_MS = 850
```

Defines the live diagnostics idle ms constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L407)

<a id="function-function-main-function-main-args-src-main-ml-776500952"></a>
### main

```ml
function main(args)
```

Run the program entry point.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `args` | `dynamic` | — | Command-line or caller-supplied arguments. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L9921)

<a id="constant-constant-max-tabs-const-max-tabs-32-src-main-ml-1346607269"></a>
### MAX_TABS

```ml
const MAX_TABS = 32
```

Defines the max tabs constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L399)

<a id="constant-constant-max-undo-const-max-undo-80-src-main-ml-289961476"></a>
### MAX_UNDO

```ml
const MAX_UNDO = 80
```

Defines the max undo constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L401)

- [NavLocation](Type-navlocation-813613489.md) — struct
- [PanelState](Type-panelstate-350126326.md) — struct
- [PanelView](Type-panelview-1229663992.md) — struct
<a id="constant-constant-undo-group-ms-const-undo-group-ms-900-src-main-ml-1576397413"></a>
### UNDO_GROUP_MS

```ml
const UNDO_GROUP_MS = 900
```

Defines the undo group ms constant used by the main module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L403)
