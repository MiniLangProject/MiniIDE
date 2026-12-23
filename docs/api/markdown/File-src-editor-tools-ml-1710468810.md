# `src/editor/tools.ml`

[Home](README.md) · [Files](Files.md)

Bounded editor tool calls. The subprocess returns proposals, never disk edits.

Package: [`editor.tools`](Package-editor-tools-1977133773.md)

Reachable from entry: **yes**

## Imports

- `build/build_service.ml` as `build_service` → [src/build/build_service.ml](File-src-build-build-service-ml-412506232.md)
- `editor/search.ml` as `finder` → [src/editor/search.ml](File-src-editor-search-ml-1518446243.md)
- `editor/session.ml` as `session` → [src/editor/session.ml](File-src-editor-session-ml-1737070667.md)
- `editor/typing.ml` as `typing` → [src/editor/typing.ml](File-src-editor-typing-ml-1677597522.md)
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `project/project.ml` as `project_model` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/process.ml` as `process` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-editor-tools-invoke-function-invoke-project-script-request-timeout-src-editor-tools-ml-1569024273"></a>
### _invoke

```ml
function _invoke(project, script, request, timeout)
```

Run a bounded editor query and discard the transient request and response files.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `project` | `dynamic` | — | Open project or initial project-scope flag. |
| `script` | `dynamic` | — | Path to the MiniIDE editor helper. |
| `request` | `dynamic` | — | Serializable operation and arguments. |
| `timeout` | `dynamic` | — | Deadline in milliseconds. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/tools.ml#L25)

<a id="function-function-editor-tools-format-buffer-function-format-buffer-st-src-editor-tools-ml-1736606302"></a>
### format_buffer

```ml
function format_buffer(st)
```

Format a private copy of the unsaved buffer with the native compiler formatter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/tools.ml#L57)

<a id="function-function-editor-tools-search-function-search-st-opts-src-editor-tools-ml-2081644244"></a>
### search

```ml
function search(st, opts)
```

Collect unsaved sources and compute replacement previews in memory.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `opts` | `dynamic` | — | Search parameters returned by the dialog. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/tools.ml#L100)
