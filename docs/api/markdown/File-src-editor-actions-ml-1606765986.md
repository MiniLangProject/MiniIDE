# `src/editor/actions.ml`

[Home](README.md) · [Files](Files.md)

Editor gestures shared by MiniGui on Windows and GTK.

Package: [`editor.actions`](Package-editor-actions-1939976473.md)

Reachable from entry: **yes**

## Imports

- `editor/typing.ml` as `typing` → [src/editor/typing.ml](File-src-editor-typing-ml-1677597522.md)
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `project/project.ml` as `project_model` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)
- `ui/theme.ml` as `theme` → [src/ui/theme.ml](File-src-ui-theme-ml-499196665.md)

## Declarations

<a id="function-function-editor-actions-activate-function-activate-st-spans-src-editor-actions-ml-788402605"></a>
### _activate

```ml
function _activate(st, spans)
```

Move the native selection to the last linked range.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `spans` | `dynamic` | — | Linked selection ranges. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L140)

<a id="global-global-editor-actions-cache-cache-src-editor-actions-ml-1983057765"></a>
### _cache

```ml
_cache
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L50)

<a id="global-global-editor-actions-caption-caption-src-editor-actions-ml-220095713"></a>
### _caption

```ml
_caption
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L48)

<a id="global-global-editor-actions-column-column-src-editor-actions-ml-1453390479"></a>
### _column

```ml
_column
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L45)

<a id="global-global-editor-actions-current-current-src-editor-actions-ml-1541246023"></a>
### _current

```ml
_current
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L44)

<a id="global-global-editor-actions-needle-needle-src-editor-actions-ml-131336943"></a>
### _needle

```ml
_needle
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L42)

<a id="global-global-editor-actions-origin-origin-src-editor-actions-ml-896653975"></a>
### _origin

```ml
_origin
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L43)

<a id="global-global-editor-actions-palette-palette-src-editor-actions-ml-511588055"></a>
### _palette

```ml
_palette
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L51)

<a id="global-global-editor-actions-pin-pin-src-editor-actions-ml-1344425787"></a>
### _pin

```ml
_pin
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L47)

<a id="global-global-editor-actions-pinned-path-pinned-path-src-editor-actions-ml-829241177"></a>
### _pinned_path

```ml
_pinned_path
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L49)

<a id="global-global-editor-actions-ranges-ranges-src-editor-actions-ml-1224415611"></a>
### _ranges

```ml
_ranges
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L41)

<a id="global-global-editor-actions-width-width-src-editor-actions-ml-1660526437"></a>
### _width

```ml
_width
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L46)

<a id="function-function-editor-actions-accepts-function-accepts-msg-src-editor-actions-ml-29617064"></a>
### accepts

```ml
function accepts(msg)
```

Check whether the editor owns this character event.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `msg` | `dynamic` | — | Current event record. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L212)

<a id="function-function-editor-actions-apply-function-apply-editor-edit-src-editor-actions-ml-1511771632"></a>
### apply

```ml
function apply(editor, edit)
```

Apply one replacement and restore the requested selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `editor` | `dynamic` | — | MiniGui editor handle. |
| `edit` | `dynamic` | — | Replacement and post-edit selection. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L367)

<a id="function-function-editor-actions-arrange-function-arrange-st-changed-src-editor-actions-ml-1164284290"></a>
### arrange

```ml
function arrange(st, changed)
```

Update the reference split after workspace layout or a buffer change.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `changed` | `dynamic` | — | Whether the workspace just arranged its controls. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L414)

<a id="function-function-editor-actions-cancel-function-cancel-st-src-editor-actions-ml-1288758138"></a>
### cancel

```ml
function cancel(st)
```

End linked editing and schedule restoration of syntax colors.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L95)

<a id="constant-constant-editor-actions-column-down-const-column-down-1709-src-editor-actions-ml-1052823787"></a>
### COLUMN_DOWN

```ml
const COLUMN_DOWN = 1709
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L35)

<a id="constant-constant-editor-actions-column-left-const-column-left-1706-src-editor-actions-ml-1629370182"></a>
### COLUMN_LEFT

```ml
const COLUMN_LEFT = 1706
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L29)

<a id="constant-constant-editor-actions-column-right-const-column-right-1708-src-editor-actions-ml-329093552"></a>
### COLUMN_RIGHT

```ml
const COLUMN_RIGHT = 1708
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L33)

<a id="constant-constant-editor-actions-column-up-const-column-up-1707-src-editor-actions-ml-1088660477"></a>
### COLUMN_UP

```ml
const COLUMN_UP = 1707
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L31)

<a id="constant-constant-editor-actions-comment-const-comment-1703-src-editor-actions-ml-1563260561"></a>
### COMMENT

```ml
const COMMENT = 1703
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L23)

<a id="function-function-editor-actions-decorate-function-decorate-st-src-editor-actions-ml-520956558"></a>
### decorate

```ml
function decorate(st)
```

Mark extra carets without modifying the source or its undo state.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L118)

<a id="function-function-editor-actions-enterline-function-enterline-editor-path-src-editor-actions-ml-336015993"></a>
### enterLine

```ml
function enterLine(editor, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `editor` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L276)

<a id="function-function-editor-actions-extend-function-extend-st-text-id-word-src-editor-actions-ml-1580649328"></a>
### extend

```ml
function extend(st, text, id, word)
```

Select successive occurrences, or rectangular columns with Alt+Shift+arrows.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `id` | `dynamic` | — | Editor command code. |
| `word` | `dynamic` | — | Identifier at the caret. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L159)

<a id="constant-constant-editor-actions-format-const-format-1710-src-editor-actions-ml-309439389"></a>
### FORMAT

```ml
const FORMAT = 1710
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L37)

<a id="function-function-editor-actions-indent-function-indent-editor-modern-reverse-src-editor-actions-ml-254216329"></a>
### indent

```ml
function indent(editor, modern, reverse)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `editor` | `dynamic` | — |  |
| `modern` | `dynamic` | — |  |
| `reverse` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L224)

<a id="function-function-editor-actions-menu-function-menu-edit-menu-src-editor-actions-ml-1155240211"></a>
### menu

```ml
function menu(edit_menu)
```

Register the editor actions on the MiniGui Edit menu.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `edit_menu` | `dynamic` | — | Native Edit popup handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L55)

<a id="function-function-editor-actions-multiple-function-multiple-src-editor-actions-ml-1915393967"></a>
### multiple

```ml
function multiple()
```

Check whether a linked selection is active.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L88)

<a id="constant-constant-editor-actions-next-const-next-1704-src-editor-actions-ml-1872101492"></a>
### NEXT

```ml
const NEXT = 1704
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L25)

<a id="function-function-editor-actions-pinchange-function-pinchange-st-src-editor-actions-ml-985398420"></a>
### pinChange

```ml
function pinChange(st)
```

Consume an edited secondary buffer and return its tab and normalized text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L478)

<a id="function-function-editor-actions-pinned-function-pinned-st-focused-src-editor-actions-ml-2064728329"></a>
### pinned

```ml
function pinned(st, focused)
```

Return the editable secondary tab, optionally requiring keyboard focus.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `focused` | `dynamic` | — | Require keyboard focus in the pinned pane. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L465)

<a id="constant-constant-editor-actions-project-const-project-1702-src-editor-actions-ml-1762567386"></a>
### PROJECT

```ml
const PROJECT = 1702
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L21)

<a id="constant-constant-editor-actions-project-find-const-project-find-1711-src-editor-actions-ml-556736286"></a>
### PROJECT_FIND

```ml
const PROJECT_FIND = 1711
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L39)

<a id="function-function-editor-actions-relocatepin-function-relocatepin-paths-replacements-src-editor-actions-ml-2033917946"></a>
### relocatePin

```ml
function relocatePin(paths, replacements)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `paths` | `dynamic` | — |  |
| `replacements` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L403)

<a id="constant-constant-editor-actions-replace-const-replace-1701-src-editor-actions-ml-2139992879"></a>
### REPLACE

```ml
const REPLACE = 1701
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L19)

<a id="function-function-editor-actions-shortcut-function-shortcut-msg-src-editor-actions-ml-1932708754"></a>
### shortcut

```ml
function shortcut(msg)
```

Translate a key event to an editor action, or return zero to continue dispatch.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `msg` | `dynamic` | — | Current event record. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L68)

<a id="constant-constant-editor-actions-split-const-split-1705-src-editor-actions-ml-285480455"></a>
### SPLIT

```ml
const SPLIT = 1705
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L27)

<a id="function-function-editor-actions-split-function-split-st-src-editor-actions-ml-1465101594"></a>
### split

```ml
function split(st)
```

Pin a buffer. Only one pane can write a given document at a time.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L379)

<a id="function-function-editor-actions-status-function-status-src-editor-actions-ml-195522779"></a>
### status

```ml
function status()
```

Describe the linked selection for the workspace status bar.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L110)

<a id="function-function-editor-actions-type-key-function-type-key-st-text-key-src-editor-actions-ml-979544596"></a>
### type_key

```ml
function type_key(st, text, key)
```

Return true when this event was consumed by the editor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `key` | `dynamic` | — | Typed character code. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/actions.ml#L315)
