# `src/ui/git_workbench.ml`

[Home](README.md) · [Files](Files.md)

Visual comparisons, local branch operations and reviewed conflict resolution.

Package: [`ui.git_workbench`](Package-ui-git-workbench-1794641207.md)

Reachable from entry: **yes**

## Imports

- `editor/session.ml` as `session` → [src/editor/session.ml](File-src-editor-session-ml-1737070667.md)
- `git/workbench.ml` as `git` → [src/git/workbench.ml](File-src-git-workbench-ml-375011347.md)
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/choices.ml` as `choices` → [src/ui/choices.ml](File-src-ui-choices-ml-1578822454.md)
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="function-function-ui-git-workbench-write-function-write-handle-value-src-ui-git-workbench-ml-1896690732"></a>
### _write

```ml
function _write(handle, value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/git_workbench.ml#L99)

<a id="function-function-ui-git-workbench-branches-function-branches-st-src-ui-git-workbench-ml-2034712182"></a>
### branches

```ml
function branches(st)
```

Choose a local branch and propose one operation. No automatic checkout on creation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/git_workbench.ml#L49)

<a id="function-function-ui-git-workbench-choose-function-choose-st-request-title-action-src-ui-git-workbench-ml-507746643"></a>
### choose

```ml
function choose(st, request, title, action)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `request` | `dynamic` | — |  |
| `title` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/git_workbench.ml#L203)

<a id="function-function-ui-git-workbench-compare-function-compare-st-mode-file-src-ui-git-workbench-ml-1693218255"></a>
### compare

```ml
function compare(st, mode, file)
```

Follow history to a changed file, or select an unresolved worktree file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `mode` | `dynamic` | — | Working, staged, commit or conflict comparison. |
| `file` | `dynamic` | — | Selected file path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/git_workbench.ml#L216)

<a id="function-function-ui-git-workbench-integrate-function-integrate-st-action-src-ui-git-workbench-ml-91902762"></a>
### integrate

```ml
function integrate(st, action)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/git_workbench.ml#L26)

<a id="function-function-ui-git-workbench-query-function-query-st-args-src-ui-git-workbench-ml-1356401421"></a>
### query

```ml
function query(st, args)
```

Run a native repository operation and present errors as actionable messages.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `args` | `dynamic` | — | Git operation and positional arguments. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/git_workbench.ml#L19)

<a id="function-function-ui-git-workbench-review-function-review-st-diff-conflict-src-ui-git-workbench-ml-453176841"></a>
### review

```ml
function review(st, diff, conflict)
```

Show one independently editable change at a time. Never modify the repository here.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `diff` | `dynamic` | — | Git comparison response with per-change text and line numbers. |
| `conflict` | `dynamic` | — | Require an explicit choice for each conflict. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/git_workbench.ml#L109)
