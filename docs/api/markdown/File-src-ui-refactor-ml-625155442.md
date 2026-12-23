# `src/ui/refactor.ml`

[Home](README.md) · [Files](Files.md)

Preview scoped code transformations before staging them in editor tabs.

Package: [`ui.refactor`](Package-ui-refactor-1069407697.md)

Reachable from entry: **yes**

## Imports

- `editor/tools.ml` as `edit_tools` → [src/editor/tools.ml](File-src-editor-tools-ml-1710468810.md)
- `lang/intellisense.ml` as `hints` → [src/lang/intellisense.ml](File-src-lang-intellisense-ml-395040095.md)
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `project/project.ml` as `projects` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="constant-constant-ui-refactor-apply-const-apply-2202-src-ui-refactor-ml-789208830"></a>
### APPLY

```ml
const APPLY = 2202
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/refactor.ml#L20)

<a id="constant-constant-ui-refactor-cancel-const-cancel-2203-src-ui-refactor-ml-852021849"></a>
### CANCEL

```ml
const CANCEL = 2203
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/refactor.ml#L22)

<a id="constant-constant-ui-refactor-preview-const-preview-2201-src-ui-refactor-ml-1831632421"></a>
### PREVIEW

```ml
const PREVIEW = 2201
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/refactor.ml#L18)

<a id="function-function-ui-refactor-propose-function-propose-st-mode-name-sel-src-ui-refactor-ml-1136075614"></a>
### propose

```ml
function propose(st, mode, name, sel)
```

Query the compiler frontend with open buffers layered over the project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Synchronized IDE state. |
| `mode` | `dynamic` | — | Requested operation. |
| `name` | `dynamic` | — | Target identifier, empty for sorting imports. |
| `sel` | `dynamic` | — | Selection as native offsets in the active document. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/refactor.ml#L29)

<a id="function-function-ui-refactor-show-function-show-st-mode-src-ui-refactor-ml-716757541"></a>
### show

```ml
function show(st, mode)
```

Request a name, show a read-only diff and return only explicitly approved patches.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | IDE state with an active editable source file. |
| `mode` | `dynamic` | — | One of rename, variable, function or imports. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/refactor.ml#L50)
