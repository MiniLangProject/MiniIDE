# `src/ui/debug_inspector.ml`

[Home](README.md) · [Files](Files.md)

Debugger settings and read-only inspection of a paused snapshot.

Package: [`ui.debug_inspector`](Package-ui-debug-inspector-685127836.md)

Reachable from entry: **yes**

## Imports

- `editor/session.ml` as `session` → [src/editor/session.ml](File-src-editor-session-ml-1737070667.md)
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="function-function-ui-debug-inspector-branch-function-branch-rows-i-src-ui-debug-inspector-ml-700869589"></a>
### _branch

```ml
function _branch(rows, i)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `rows` | `dynamic` | — |  |
| `i` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L148)

<a id="function-function-ui-debug-inspector-contains-function-contains-items-target-src-ui-debug-inspector-ml-1236221584"></a>
### _contains

```ml
function _contains(items, target)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `dynamic` | — |  |
| `target` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L153)

<a id="function-function-ui-debug-inspector-event-function-event-dlg-msg-primary-cancel-src-ui-debug-inspector-ml-1741972053"></a>
### _event

```ml
function _event(dlg, msg, primary, cancel)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dlg` | `dynamic` | — |  |
| `msg` | `dynamic` | — |  |
| `primary` | `dynamic` | — |  |
| `cancel` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L70)

<a id="function-function-ui-debug-inspector-fill-function-fill-view-rows-expanded-selected-src-ui-debug-inspector-ml-1412114315"></a>
### _fill

```ml
function _fill(view, rows, expanded, selected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `view` | `dynamic` | — |  |
| `rows` | `dynamic` | — |  |
| `expanded` | `dynamic` | — |  |
| `selected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L170)

<a id="function-function-ui-debug-inspector-load-function-load-path-src-ui-debug-inspector-ml-935173812"></a>
### _load

```ml
function _load(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L24)

<a id="function-function-ui-debug-inspector-snapshot-function-snapshot-raw-watches-src-ui-debug-inspector-ml-1613940914"></a>
### _snapshot

```ml
function _snapshot(raw, watches)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `raw` | `dynamic` | — |  |
| `watches` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L129)

<a id="function-function-ui-debug-inspector-without-function-without-items-index-src-ui-debug-inspector-ml-812094311"></a>
### _without

```ml
function _without(items, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L161)

<a id="function-function-ui-debug-inspector-condition-function-condition-st-key-initial-src-ui-debug-inspector-ml-1115708359"></a>
### condition

```ml
function condition(st, key, initial)
```

Prompt for a side-effect-free expression at the selected source line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `key` | `dynamic` | — | Breakpoint lookup key. |
| `initial` | `dynamic` | — | Initial expression shown in the input field. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L91)

<a id="function-function-ui-debug-inspector-conditions-function-conditions-path-src-ui-debug-inspector-ml-2003193462"></a>
### conditions

```ml
function conditions(path)
```

Return saved conditions keyed by the same source locations used by F9.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Local file path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L40)

<a id="function-function-ui-debug-inspector-inspect-function-inspect-st-directory-path-initial-src-ui-debug-inspector-ml-92731386"></a>
### inspect

```ml
function inspect(st, directory, path, initial)
```

Inspect local variables, expand captured objects and edit the watch list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `directory` | `dynamic` | — | Debugger session directory. |
| `path` | `dynamic` | — | Local file path. |
| `initial` | `dynamic` | — | Initial expression shown in the input field. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L208)

<a id="function-function-ui-debug-inspector-lookup-function-lookup-items-key-src-ui-debug-inspector-ml-2018532054"></a>
### lookup

```ml
function lookup(items, key)
```

Return an empty string for unconditional breakpoints.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `dynamic` | — | Entries to search or extend. |
| `key` | `dynamic` | — | Breakpoint lookup key. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L47)

<a id="function-function-ui-debug-inspector-set-condition-function-set-condition-path-key-expr-src-ui-debug-inspector-ml-2003314624"></a>
### set_condition

```ml
function set_condition(path, key, expr)
```

Save one condition, removing an old condition for the same location.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Local file path. |
| `key` | `dynamic` | — | Breakpoint lookup key. |
| `expr` | `dynamic` | — | Conditional expression, or empty to clear it. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L58)

<a id="function-function-ui-debug-inspector-settings-path-function-settings-path-ws-directory-src-ui-debug-inspector-ml-35407686"></a>
### settings_path

```ml
function settings_path(ws, directory)
```

Settings are private to the user and project, independently of build products.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ws` | `dynamic` | — | Per-project session and recovery state. |
| `directory` | `dynamic` | — | Debugger session directory. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/debug_inspector.ml#L18)
