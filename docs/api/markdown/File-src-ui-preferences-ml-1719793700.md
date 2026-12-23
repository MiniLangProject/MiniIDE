# `src/ui/preferences.ml`

[Home](README.md) · [Files](Files.md)

Per-user workspace arrangement and extra command bindings.

Package: [`ui.preferences`](Package-ui-preferences-1422785987.md)

Reachable from entry: **yes**

## Imports

- `editor/session.ml` as `session` → [src/editor/session.ml](File-src-editor-session-ml-1737070667.md)
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `ui/choices.ml` as `choices` → [src/ui/choices.ml](File-src-ui-choices-ml-1578822454.md)
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="global-global-ui-preferences-bindings-bindings-src-ui-preferences-ml-1360429639"></a>
### _bindings

```ml
_bindings
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L19)

<a id="global-global-ui-preferences-keys-keys-src-ui-preferences-ml-1937717319"></a>
### _keys

```ml
_keys
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L20)

<a id="global-global-ui-preferences-path-path-src-ui-preferences-ml-1973757775"></a>
### _path

```ml
_path
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L17)

<a id="function-function-ui-preferences-store-function-store-st-src-ui-preferences-ml-1242157886"></a>
### _store

```ml
function _store(st)
```

Publish workspace preferences alongside the current session.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L122)

<a id="global-global-ui-preferences-treefile-treefile-src-ui-preferences-ml-366890015"></a>
### _treeFile

```ml
_treeFile
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L22)

<a id="global-global-ui-preferences-treelast-treelast-src-ui-preferences-ml-623433479"></a>
### _treeLast

```ml
_treeLast
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L23)

<a id="global-global-ui-preferences-values-values-src-ui-preferences-ml-1115890623"></a>
### _values

```ml
_values
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L18)

<a id="function-function-ui-preferences-configure-function-configure-st-src-ui-preferences-ml-129243070"></a>
### configure

```ml
function configure(st)
```

Edit and persist panel layout choices.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L143)

<a id="function-function-ui-preferences-drop-function-drop-st-tree-x-y-src-ui-preferences-ml-523857291"></a>
### drop

```ml
function drop(st, tree, x, y)
```

Snap a dropped panel divider to the closest available size and edge.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `tree` | `dynamic` | — | True for a tree divider drag, false for the tool panel. |
| `x` | `dynamic` | — | Horizontal client coordinate. |
| `y` | `dynamic` | — | Vertical client coordinate. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L236)

<a id="function-function-ui-preferences-layout-function-layout-src-ui-preferences-ml-68990011"></a>
### layout

```ml
function layout()
```

Read the current docking positions, minimap state and size presets.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L115)

<a id="function-function-ui-preferences-load-function-load-dir-src-ui-preferences-ml-679276564"></a>
### load

```ml
function load(dir)
```

Read validated indices only. Commands are looked up in the current palette.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dir` | `dynamic` | — | Private project session directory. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L84)

<a id="function-function-ui-preferences-lookup-function-lookup-key-src-ui-preferences-ml-1532953444"></a>
### lookup

```ml
function lookup(key)
```

Resolve a Ctrl+Shift key to an assigned command ID or zero.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `key` | `dynamic` | — | Virtual key code. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L185)

<a id="function-function-ui-preferences-relocate-function-relocate-st-dir-src-ui-preferences-ml-1154102835"></a>
### relocate

```ml
function relocate(st, dir)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `dir` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L43)

<a id="function-function-ui-preferences-restoretree-function-restoretree-st-src-ui-preferences-ml-298955202"></a>
### restoreTree

```ml
function restoreTree(st)
```

Ignore stale paths and never open a file from saved tree metadata.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L59)

<a id="function-function-ui-preferences-savetree-function-savetree-st-src-ui-preferences-ml-286068790"></a>
### saveTree

```ml
function saveTree(st)
```

Persist directory paths only. Native item handles change on every reload.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L27)

<a id="function-function-ui-preferences-shortcuts-function-shortcuts-st-ids-labels-src-ui-preferences-ml-9238207"></a>
### shortcuts

```ml
function shortcuts(st, ids, labels)
```

Choose an available key and a command from the current palette.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `ids` | `dynamic` | — | Command identifiers in palette order. |
| `labels` | `dynamic` | — | Matching command captions. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L202)

<a id="function-function-ui-preferences-togglemap-function-togglemap-st-src-ui-preferences-ml-2136729522"></a>
### toggleMap

```ml
function toggleMap(st)
```

Show or hide the code overview for this project.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/preferences.ml#L135)
