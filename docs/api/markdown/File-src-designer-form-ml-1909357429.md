# `src/designer/form.ml`

[Home](README.md) · [Files](Files.md)

Edit MSON forms in place, retaining unedited metadata, events and resources.

Package: [`designer.form`](Package-designer-form-1603054632.md)

Reachable from entry: **yes**

## Imports

- `designer/catalog.ml` as `catalog` → [src/designer/catalog.ml](File-src-designer-catalog-ml-1832282030.md)
- `git/atomic.ml` as `atomic` → [src/git/atomic.ml](File-src-git-atomic-ml-1631177797.md)
- `lang/symbols.ml` as `symbols` → [src/lang/symbols.ml](File-src-lang-symbols-ml-2023047483.md)
- `lang/syntax.ml` as `syntax` → [src/lang/syntax.ml](File-src-lang-syntax-ml-2103667443.md)
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-designer-form-check-function-check-node-depth-ids-src-designer-form-ml-1468422010"></a>
### _check

```ml
function _check(node, depth, ids)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `node` | `dynamic` | — |  |
| `depth` | `dynamic` | — |  |
| `ids` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L174)

<a id="function-function-designer-form-fits-function-fits-f-rect-src-designer-form-ml-2045687125"></a>
### _fits

```ml
function _fits(f, rect)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `rect` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L169)

<a id="function-function-designer-form-handlers-function-handlers-node-names-src-designer-form-ml-1519573999"></a>
### _handlers

```ml
function _handlers(node, names)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `node` | `dynamic` | — |  |
| `names` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L475)

<a id="function-function-designer-form-has-function-has-node-id-src-designer-form-ml-387165078"></a>
### _has

```ml
function _has(node, id)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `node` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L52)

<a id="function-function-designer-form-id-function-id-value-src-designer-form-ml-463418534"></a>
### _id

```ml
function _id(value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L30)

<a id="function-function-designer-form-number-function-number-value-fallback-src-designer-form-ml-1844571492"></a>
### _number

```ml
function _number(value, fallback)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — |  |
| `fallback` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L61)

<a id="function-function-designer-form-positive-function-positive-value-src-designer-form-ml-1648040466"></a>
### _positive

```ml
function _positive(value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L95)

<a id="function-function-designer-form-publish-function-publish-path-text-replace-src-designer-form-ml-525273943"></a>
### _publish

```ml
function _publish(path, text, replace)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |
| `replace` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L596)

<a id="function-function-designer-form-resolve-function-resolve-f-value-src-designer-form-ml-382251136"></a>
### _resolve

```ml
function _resolve(f, value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L67)

<a id="function-function-designer-form-snap-function-snap-v-limit-src-designer-form-ml-1940472108"></a>
### _snap

```ml
function _snap(v, limit)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `v` | `dynamic` | — |  |
| `limit` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L323)

<a id="function-function-designer-form-unique-function-unique-f-id-exclude-src-designer-form-ml-842672948"></a>
### _unique

```ml
function _unique(f, id, exclude)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `id` | `dynamic` | — |  |
| `exclude` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L45)

<a id="function-function-designer-form-add-function-add-f-kind-x-y-src-designer-form-ml-184406134"></a>
### add

```ml
function add(f, kind, x, y)
```

Add a new native widget. Its ID is unique within this form. Returns new control index or -1 if the window is full.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — | Current form. |
| `kind` | `dynamic` | — | MiniGui control type. |
| `x` | `dynamic` | — | Horizontal drop coordinate. |
| `y` | `dynamic` | — | Vertical drop coordinate. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L381)

<a id="function-function-designer-form-align-function-align-f-index-mode-src-designer-form-ml-468532692"></a>
### align

```ml
function align(f, index, mode)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |
| `mode` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L247)

<a id="function-function-designer-form-bind-function-bind-node-event-value-src-designer-form-ml-493203474"></a>
### bind

```ml
function bind(node, event, value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `node` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L458)

<a id="function-function-designer-form-blank-function-blank-root-src-designer-form-ml-1969827719"></a>
### blank

```ml
function blank(root)
```

Create a new application with a modern MiniLang code-behind module. Returns an empty form in design mode.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | Project directory for the two new files. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L318)

<a id="function-function-designer-form-box-function-box-f-index-src-designer-form-ml-1030203531"></a>
### box

```ml
function box(f, index)
```

Compute sibling slots using the same placement rules as the MiniGui generator.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — | Current form model. |
| `index` | `dynamic` | — | Control index in the form. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L103)

<a id="function-function-designer-form-enter-function-enter-f-index-src-designer-form-ml-548431025"></a>
### enter

```ml
function enter(f, index)
```

Drill into a layout without detaching it from the serialized tree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — | Current form model. |
| `index` | `dynamic` | — | Control index in the form. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L213)

<a id="function-function-designer-form-extra-function-extra-f-index-src-designer-form-ml-687347105"></a>
### extra

```ml
function extra(f, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L512)

- [designer.form.Form](Type-designer-form-form-1090092516.md) — struct
<a id="function-function-designer-form-handler-function-handler-node-event-src-designer-form-ml-2001212111"></a>
### handler

```ml
function handler(node, event)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `node` | `dynamic` | — |  |
| `event` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L451)

<a id="constant-constant-designer-form-height-const-height-428-src-designer-form-ml-2076092448"></a>
### HEIGHT

```ml
const HEIGHT = 428
```

Maximum client height in the design surface.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L17)

<a id="function-function-designer-form-move-function-move-f-i-x-y-src-designer-form-ml-1698732417"></a>
### move

```ml
function move(f, i, x, y)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `i` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L331)

<a id="function-function-designer-form-parse-function-parse-root-path-source-src-designer-form-ml-145912651"></a>
### parse

```ml
function parse(root, path, source)
```

Parse a single-window form with recursive layouts. Other documents open in the source editor. Returns editable form or error 7710 for unsupported layouts.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | Project directory. |
| `path` | `dynamic` | — | Absolute path, or empty for a new form. |
| `source` | `dynamic` | — | Complete MSON text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L295)

<a id="function-function-designer-form-remove-function-remove-f-index-src-designer-form-ml-1003253785"></a>
### remove

```ml
function remove(f, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L434)

<a id="function-function-designer-form-resize-function-resize-f-width-height-src-designer-form-ml-458351230"></a>
### resize

```ml
function resize(f, width, height)
```

Update the client area while keeping all controls inside it. Returns true when the new bounds fit the surface and its children.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — | The form being resized. |
| `width` | `dynamic` | — | New client width in pixels. |
| `height` | `dynamic` | — | New client height in pixels. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L269)

<a id="function-function-designer-form-save-function-save-f-stem-src-designer-form-ml-1643477368"></a>
### save

```ml
function save(f, stem)
```

Save a form and create its handler module once. Never replace a code file. Returns error message, empty on success.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — | Current form. |
| `stem` | `dynamic` | — | New form name without a file extension. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L610)

<a id="function-function-designer-form-set-extra-function-set-extra-node-value-src-designer-form-ml-581266360"></a>
### set_extra

```ml
function set_extra(node, value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `node` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L529)

<a id="function-function-designer-form-set-title-function-set-title-f-value-src-designer-form-ml-1953013234"></a>
### set_title

```ml
function set_title(f, value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L85)

<a id="function-function-designer-form-size-control-function-size-control-f-i-w-h-src-designer-form-ml-1336061889"></a>
### size_control

```ml
function size_control(f, i, w, h)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `i` | `dynamic` | — |  |
| `w` | `dynamic` | — |  |
| `h` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L340)

<a id="function-function-designer-form-stubs-function-stubs-f-source-modern-src-designer-form-ml-1997541997"></a>
### stubs

```ml
function stubs(f, source, modern)
```

Generate only missing declarations, preserving existing handler implementations.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — | Current form model. |
| `source` | `dynamic` | — | Current code-behind text. |
| `modern` | `dynamic` | — | Use the .ml2 dialect when true. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L493)

<a id="function-function-designer-form-target-function-target-f-index-src-designer-form-ml-1513130617"></a>
### target

```ml
function target(f, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L445)

<a id="function-function-designer-form-text-function-text-f-i-src-designer-form-ml-1772855610"></a>
### text

```ml
function text(f, i)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |
| `i` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L90)

<a id="function-function-designer-form-title-function-title-f-src-designer-form-ml-335938145"></a>
### title

```ml
function title(f)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L80)

<a id="function-function-designer-form-types-function-types-src-designer-form-ml-1052145549"></a>
### types

```ml
function types()
```

MiniGui control types exposed in the toolbox. Returns names in the same order as the toolbox buttons.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L25)

<a id="function-function-designer-form-up-function-up-f-src-designer-form-ml-1263493165"></a>
### up

```ml
function up(f)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L228)

<a id="function-function-designer-form-update-function-update-f-index-id-caption-rect-value-src-designer-form-ml-133161337"></a>
### update

```ml
function update(f, index, id, caption, rect, value)
```

Apply validated changes only after checking all fields. Returns validation message, empty on success.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — | Current form. |
| `index` | `dynamic` | — | Control being edited. |
| `id` | `dynamic` | — | Unique MiniLang identifier. |
| `caption` | `dynamic` | — | The control text. |
| `rect` | `dynamic` | — | Four integers for x, y, width and height. |
| `value` | `dynamic` | — | Type-specific inspector value. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L568)

<a id="function-function-designer-form-vacant-function-vacant-f-kind-src-designer-form-ml-1930744407"></a>
### vacant

```ml
function vacant(f, kind)
```

Find the next vacant slot when a toolbox button is clicked. Returns an x/y pair, or an empty array if no standard slot fits.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `f` | `dynamic` | — | Current form. |
| `kind` | `dynamic` | — | MiniGui control type. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L353)

<a id="constant-constant-designer-form-width-const-width-660-src-designer-form-ml-397926318"></a>
### WIDTH

```ml
const WIDTH = 660
```

Maximum client width in the design surface.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/designer/form.ml#L15)
