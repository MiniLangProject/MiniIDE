# `src/lang/refactoring.ml`

[Home](README.md) · [Files](Files.md)

Conservative compiler-backed source transformations. Only return preview patches.

Package: [`lang.refactoring`](Package-lang-refactoring-982111881.md)

Reachable from entry: **no**

## Imports

- `lang/analysis.ml` as `a` → [src/lang/analysis.ml](File-src-lang-analysis-ml-314234520.md)
- `mlc/minilang_parser.ml` as `parser` → `../MiniLangCompilerML/mlc/minilang_parser.ml` — external dependency
- `mlc/tools.ml` as `tree` → `../MiniLangCompilerML/mlc/tools.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-lang-refactoring-binding-function-binding-path-text-owner-old-name-src-lang-refactoring-ml-1157214286"></a>
### _binding

```ml
function _binding(path, text, owner, old, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |
| `owner` | `dynamic` | — |  |
| `old` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L184)

<a id="function-function-lang-refactoring-compare-function-compare-x-y-src-lang-refactoring-ml-217932494"></a>
### _compare

```ml
function _compare(x, y)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L318)

<a id="function-function-lang-refactoring-contents-function-contents-path-buffers-src-lang-refactoring-ml-26007157"></a>
### _contents

```ml
function _contents(path, buffers)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `buffers` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L64)

<a id="function-function-lang-refactoring-extract-function-extract-doc-start-stop-name-mode-src-lang-refactoring-ml-897847521"></a>
### _extract

```ml
function _extract(doc, start, stop, name, mode)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `start` | `dynamic` | — |  |
| `stop` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `mode` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L421)

<a id="function-function-lang-refactoring-has-function-has-items-name-src-lang-refactoring-ml-1027570984"></a>
### _has

```ml
function _has(items, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L24)

<a id="function-function-lang-refactoring-imports-function-imports-doc-src-lang-refactoring-ml-1722239631"></a>
### _imports

```ml
function _imports(doc)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L87)

<a id="function-function-lang-refactoring-joinstatement-function-joinstatement-doc-start-stop-name-fn-stmt-variable-src-lang-refactoring-ml-1010593622"></a>
### _joinStatement

```ml
function _joinStatement(doc, start, stop, name, fn, stmt, variable)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `start` | `dynamic` | — |  |
| `stop` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `fn` | `dynamic` | — |  |
| `stmt` | `dynamic` | — |  |
| `variable` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L330)

<a id="function-function-lang-refactoring-module-function-module-docs-doc-alias-roots-src-lang-refactoring-ml-1198056925"></a>
### _module

```ml
function _module(docs, doc, alias, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `docs` | `dynamic` | — |  |
| `doc` | `dynamic` | — |  |
| `alias` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L118)

<a id="function-function-lang-refactoring-order-function-order-line-src-lang-refactoring-ml-1777465877"></a>
### _order

```ml
function _order(line)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L81)

<a id="function-function-lang-refactoring-patch-function-patch-doc-updated-caret-src-lang-refactoring-ml-751904989"></a>
### _patch

```ml
function _patch(doc, updated, caret)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `updated` | `dynamic` | — |  |
| `caret` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L73)

<a id="function-function-lang-refactoring-preview-function-preview-patches-mode-src-lang-refactoring-ml-536201546"></a>
### _preview

```ml
function _preview(patches, mode)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `patches` | `dynamic` | — |  |
| `mode` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L32)

<a id="function-function-lang-refactoring-rename-function-rename-doc-pos-name-request-src-lang-refactoring-ml-2021154103"></a>
### _rename

```ml
function _rename(doc, pos, name, request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L229)

<a id="function-function-lang-refactoring-require-function-require-ok-message-src-lang-refactoring-ml-19504398"></a>
### _require

```ml
function _require(ok, message)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ok` | `dynamic` | — |  |
| `message` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L19)

<a id="function-function-lang-refactoring-target-function-target-docs-doc-i-roots-src-lang-refactoring-ml-2145972844"></a>
### _target

```ml
function _target(docs, doc, i, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `docs` | `dynamic` | — |  |
| `doc` | `dynamic` | — |  |
| `i` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L133)

<a id="function-function-lang-refactoring-propose-function-propose-request-src-lang-refactoring-ml-530488574"></a>
### propose

```ml
function propose(request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L443)

<a id="constant-constant-lang-refactoring-utf16-const-utf16-true-src-lang-refactoring-ml-687083828"></a>
### UTF16

```ml
const UTF16 = true
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/refactoring.ml#L13)
