# `src/ui/designer.ml`

[Home](README.md) · [Files](Files.md)

Visual MiniGui form editor. The preview mounts native controls and never runs project code.

Package: [`ui.designer`](Package-ui-designer-1061764846.md)

Reachable from entry: **yes**

## Imports

- `designer/catalog.ml` as `catalog` → [src/designer/catalog.ml](File-src-designer-catalog-ml-1832282030.md)
- `designer/form.ml` as `form` → [src/designer/form.ml](File-src-designer-form-ml-1909357429.md)
- `editor/session.ml` as `session` → [src/editor/session.ml](File-src-editor-session-ml-1737070667.md)
- `MiniGuiLib/minigui.ml` as `gui` → `../MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `project/project.ml` as `project_model` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="function-function-ui-designer-actions-function-actions-d-id-src-ui-designer-ml-1219183866"></a>
### _actions

```ml
function _actions(d, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L659)

<a id="function-function-ui-designer-add-function-add-d-tool-x-y-src-ui-designer-ml-1401182130"></a>
### _add

```ml
function _add(d, tool, x, y)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `tool` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L646)

<a id="function-function-ui-designer-apply-function-apply-d-src-ui-designer-ml-202115487"></a>
### _apply

```ml
function _apply(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L603)

<a id="function-function-ui-designer-button-function-button-d-id-label-x-y-w-src-ui-designer-ml-1784076406"></a>
### _button

```ml
function _button(d, id, label, x, y, w)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |
| `label` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `w` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L171)

<a id="function-function-ui-designer-choose-function-choose-d-id-x-y-w-items-src-ui-designer-ml-522411946"></a>
### _choose

```ml
function _choose(d, id, x, y, w, items)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `w` | `dynamic` | — |  |
| `items` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L137)

<a id="function-function-ui-designer-chrome-function-chrome-d-src-ui-designer-ml-1606734689"></a>
### _chrome

```ml
function _chrome(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L226)

<a id="function-function-ui-designer-close-function-close-d-src-ui-designer-ml-350797099"></a>
### _close

```ml
function _close(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L926)

<a id="function-function-ui-designer-command-function-command-d-id-src-ui-designer-ml-511518674"></a>
### _command

```ml
function _command(d, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L886)

<a id="function-function-ui-designer-descendants-function-descendants-d-index-left-top-src-ui-designer-ml-1051024539"></a>
### _descendants

```ml
function _descendants(d, index, left, top)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |
| `left` | `dynamic` | — |  |
| `top` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L431)

<a id="function-function-ui-designer-enable-function-enable-hwnd-flag-src-ui-designer-ml-112203446"></a>
### _enable

```ml
function _enable(hwnd, flag)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — |  |
| `flag` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L118)

<a id="function-function-ui-designer-event-function-event-d-ordinal-src-ui-designer-ml-275788010"></a>
### _event

```ml
function _event(d, ordinal)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `ordinal` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L147)

<a id="function-function-ui-designer-extras-function-extras-d-src-ui-designer-ml-409361255"></a>
### _extras

```ml
function _extras(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L176)

<a id="function-function-ui-designer-field-function-field-d-label-x-y-w-src-ui-designer-ml-960705341"></a>
### _field

```ml
function _field(d, label, x, y, w)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `label` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `w` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L110)

<a id="function-function-ui-designer-guides-function-guides-d-index-src-ui-designer-ml-1609190587"></a>
### _guides

```ml
function _guides(d, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L199)

<a id="function-function-ui-designer-inside-function-inside-f-x-y-src-ui-designer-ml-1094807892"></a>
### _inside

```ml
function _inside(f, x, y)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L814)

<a id="function-function-ui-designer-item-function-item-d-kind-id-label-x-y-w-h-src-ui-designer-ml-987162072"></a>
### _item

```ml
function _item(d, kind, id, label, x, y, w, h)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |
| `label` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `w` | `dynamic` | — |  |
| `h` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L100)

<a id="function-function-ui-designer-label-function-label-d-label-x-y-w-src-ui-designer-ml-714823789"></a>
### _label

```ml
function _label(d, label, x, y, w)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `label` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `w` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L105)

<a id="function-function-ui-designer-layout-changed-function-layout-changed-d-src-ui-designer-ml-694574639"></a>
### _layout_changed

```ml
function _layout_changed(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L723)

<a id="function-function-ui-designer-loop-function-loop-d-src-ui-designer-ml-348328385"></a>
### _loop

```ml
function _loop(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L934)

<a id="function-function-ui-designer-mount-function-mount-d-i-offset-x-0-offset-y-0-src-ui-designer-ml-1892545759"></a>
### _mount

```ml
function _mount(d, i, offset_x = 0, offset_y = 0)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `i` | `dynamic` | — |  |
| `offset_x` | `dynamic` | <code>0</code> |  |
| `offset_y` | `dynamic` | <code>0</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L293)

<a id="function-function-ui-designer-note-function-note-d-text-src-ui-designer-ml-1394241266"></a>
### _note

```ml
function _note(d, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L95)

<a id="function-function-ui-designer-offer-stubs-function-offer-stubs-d-src-ui-designer-ml-1787076395"></a>
### _offer_stubs

```ml
function _offer_stubs(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L757)

<a id="function-function-ui-designer-palette-function-palette-d-page-src-ui-designer-ml-1898718600"></a>
### _palette

```ml
function _palette(d, page)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `page` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L123)

<a id="function-function-ui-designer-pending-function-pending-d-src-ui-designer-ml-788561963"></a>
### _pending

```ml
function _pending(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L591)

<a id="global-global-ui-designer-pending-handlers-pending-handlers-src-ui-designer-ml-418343931"></a>
### _pending_handlers

```ml
_pending_handlers
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L70)

<a id="function-function-ui-designer-pointer-function-pointer-d-src-ui-designer-ml-2117508383"></a>
### _pointer

```ml
function _pointer(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L819)

<a id="function-function-ui-designer-pressed-function-pressed-src-ui-designer-ml-823619423"></a>
### _pressed

```ml
function _pressed()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L36)

<a id="function-function-ui-designer-remember-function-remember-d-state-src-ui-designer-ml-584930"></a>
### _remember

```ml
function _remember(d, state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L541)

<a id="function-function-ui-designer-render-function-render-d-src-ui-designer-ml-157809773"></a>
### _render

```ml
function _render(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L489)

<a id="function-function-ui-designer-restore-function-restore-d-undo-src-ui-designer-ml-1999899533"></a>
### _restore

```ml
function _restore(d, undo)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `undo` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L555)

<a id="function-function-ui-designer-save-function-save-d-src-ui-designer-ml-213000419"></a>
### _save

```ml
function _save(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L796)

<a id="function-function-ui-designer-scale-function-scale-d-x-src-ui-designer-ml-1320435719"></a>
### _scale

```ml
function _scale(d, x)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L166)

<a id="function-function-ui-designer-select-function-select-d-index-src-ui-designer-ml-1436488085"></a>
### _select

```ml
function _select(d, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L457)

<a id="function-function-ui-designer-snapshot-function-snapshot-d-src-ui-designer-ml-514453449"></a>
### _snapshot

```ml
function _snapshot(d)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L536)

<a id="function-function-ui-designer-values-function-values-d-index-src-ui-designer-ml-2086982513"></a>
### _values

```ml
function _values(d, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `d` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L449)

<a id="constant-constant-ui-designer-apply-const-apply-1803-src-ui-designer-ml-372330498"></a>
### APPLY

```ml
const APPLY = 1803
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L60)

<a id="constant-constant-ui-designer-close-const-close-1802-src-ui-designer-ml-1000831267"></a>
### CLOSE

```ml
const CLOSE = 1802
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L58)

- [ui.designer.Designer](Type-ui-designer-designer-1639158529.md) — struct
<a id="constant-constant-ui-designer-left-const-left-186-src-ui-designer-ml-1230448401"></a>
### LEFT

```ml
const LEFT = 186
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L50)

<a id="function-function-ui-designer-pending-handlers-function-pending-handlers-src-ui-designer-ml-367221063"></a>
### pending_handlers

```ml
function pending_handlers()
```

Consume a user-approved code-behind proposal for an open editor buffer.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L73)

<a id="constant-constant-ui-designer-preview-const-preview-1805-src-ui-designer-ml-2130224576"></a>
### PREVIEW

```ml
const PREVIEW = 1805
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L64)

<a id="constant-constant-ui-designer-redo-const-redo-1807-src-ui-designer-ml-903722996"></a>
### REDO

```ml
const REDO = 1807
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L68)

<a id="constant-constant-ui-designer-remove-const-remove-1804-src-ui-designer-ml-1266334039"></a>
### REMOVE

```ml
const REMOVE = 1804
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L62)

<a id="constant-constant-ui-designer-save-const-save-1801-src-ui-designer-ml-142719000"></a>
### SAVE

```ml
const SAVE = 1801
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L56)

<a id="function-function-ui-designer-show-function-show-root-path-font-dark-false-open-files-void-open-texts-void-src-ui-designer-ml-2074649294"></a>
### show

```ml
function show(root, path, font, dark = false, open_files = void, open_texts = void)
```

Edit a supported MSON file or create a new form at the project root. Returns saved path, or an empty string if no files were written.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | Project directory for new forms. |
| `path` | `dynamic` | — | Existing MSON path or an empty string. |
| `font` | `dynamic` | — | IDE font handle. |
| `dark` | `dynamic` | <code>false</code> | Use dark preview colors when the surrounding IDE theme is dark. |
| `open_files` | `dynamic` | <code>void</code> | Open source buffers excluded from automatic handler generation. |
| `open_texts` | `dynamic` | <code>void</code> | Current editor source for preserving unsaved code-behind edits. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L975)

- [ui.designer.Toolbox](Type-ui-designer-toolbox-1883962471.md) — struct
<a id="constant-constant-ui-designer-tools-const-tools-1820-src-ui-designer-ml-1611829271"></a>
### TOOLS

```ml
const TOOLS = 1820
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L54)

<a id="constant-constant-ui-designer-top-const-top-106-src-ui-designer-ml-2077375541"></a>
### TOP

```ml
const TOP = 106
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L52)

<a id="constant-constant-ui-designer-undo-const-undo-1806-src-ui-designer-ml-886449741"></a>
### UNDO

```ml
const UNDO = 1806
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/designer.ml#L66)
