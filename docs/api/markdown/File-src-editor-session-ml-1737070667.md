# `src/editor/session.ml`

[Home](README.md) · [Files](Files.md)

Per-user session snapshots, recovery buffers and conflict-aware editor saves.

Package: [`editor.session`](Package-editor-session-1800153574.md)

Reachable from entry: **yes**

## Imports

- `git/atomic.ml` as `atomic` → [src/git/atomic.ml](File-src-git-atomic-ml-1631177797.md)
- `git/hash.ml` as `digest` → [src/git/hash.ml](File-src-git-hash-ml-1954384778.md)
- `project/project.ml` as `projects` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-editor-session-allowed-function-allowed-ws-path-src-editor-session-ml-1346603596"></a>
### _allowed

```ml
function _allowed(ws, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ws` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L147)

<a id="function-function-editor-session-history-path-function-history-path-ws-path-src-editor-session-ml-549532802"></a>
### _history_path

```ml
function _history_path(ws, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ws` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L113)

<a id="function-function-editor-session-key-function-key-path-src-editor-session-ml-59066986"></a>
### _key

```ml
function _key(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L33)

<a id="function-function-editor-session-make-dir-function-make-dir-path-src-editor-session-ml-1562545204"></a>
### _make_dir

```ml
function _make_dir(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L79)

<a id="function-function-editor-session-publish-function-publish-path-text-original-void-replace-true-src-editor-session-ml-117887006"></a>
### _publish

```ml
function _publish(path, text, original = void, replace = true)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |
| `original` | `dynamic` | <code>void</code> |  |
| `replace` | `dynamic` | <code>true</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L44)

<a id="function-function-editor-session-checkpoint-function-checkpoint-ws-st-discard-src-editor-session-ml-1785019592"></a>
### checkpoint

```ml
function checkpoint(ws, st, discard)
```

Capture unsaved text together with its original base for conflict checks.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ws` | `dynamic` | — | Per-project session and recovery state. |
| `st` | `dynamic` | — | Current IDE state. |
| `discard` | `dynamic` | — | Remove recovery drafts when true. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L193)

<a id="function-function-editor-session-create-function-create-root-src-editor-session-ml-1019926191"></a>
### create

```ml
function create(root)
```

Keep private drafts outside the working tree and out of version control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | Project root directory. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L90)

<a id="extern_function-extern-function-editor-session-getfileattributesw-extern-function-getfileattributesw-path-as-wstr-from-kernel32-dll-returns-u32-src-editor-session-ml-778439332"></a>
### GetFileAttributesW

```ml
extern function GetFileAttributesW(path as wstr) from "kernel32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L24)

<a id="function-function-editor-session-load-function-load-ws-src-editor-session-ml-1414100509"></a>
### load

```ml
function load(ws)
```

Session metadata contains only local project paths, never commands.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ws` | `dynamic` | — | Per-project session and recovery state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L162)

<a id="function-function-editor-session-normalized-function-normalized-text-src-editor-session-ml-1597596530"></a>
### normalized

```ml
function normalized(text)
```

Canonical editor representation, preserving the original disk line endings on save.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Document contents. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L39)

<a id="function-function-editor-session-previous-function-previous-ws-path-src-editor-session-ml-1308517108"></a>
### previous

```ml
function previous(ws, path)
```

Read the version immediately before the most recent successful editor write.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ws` | `dynamic` | — | Per-project session and recovery state. |
| `path` | `dynamic` | — | Local file path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L120)

<a id="function-function-editor-session-save-function-save-ws-path-text-expected-src-editor-session-ml-169815733"></a>
### save

```ml
function save(ws, path, text, expected)
```

Reject stale buffers even if a build or Save All triggered the write.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ws` | `dynamic` | — | Per-project session and recovery state. |
| `path` | `dynamic` | — | Local file path. |
| `text` | `dynamic` | — | Document contents. |
| `expected` | `dynamic` | — | Last saved text used to detect external changes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/session.ml#L130)

- [editor.session.Workspace](Type-editor-session-workspace-1395427237.md) — struct
