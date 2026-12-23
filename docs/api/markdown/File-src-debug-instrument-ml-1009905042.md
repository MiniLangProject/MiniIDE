# `src/debug/instrument.ml`

[Home](README.md) · [Files](Files.md)

Build statement probes from the self-hosted compiler AST, retaining source lines.

Package: [`debug.instrument`](Package-debug-instrument-1629776779.md)

Reachable from entry: **no**

## Imports

- `mlc/frontend.ml` as `front` → `../MiniLangCompilerML/mlc/frontend.ml` — external dependency
- `mlc/minilang_parser.ml` as `parser` → `../MiniLangCompilerML/mlc/minilang_parser.ml` — external dependency
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-debug-instrument-add-function-add-names-name-src-debug-instrument-ml-1854194462"></a>
### _add

```ml
function _add(names, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `names` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L50)

<a id="function-function-debug-instrument-body-function-body-file-body-names-fn-first-src-debug-instrument-ml-479232807"></a>
### _body

```ml
function _body(file, body, names, fn, first)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `body` | `dynamic` | — |  |
| `names` | `dynamic` | — |  |
| `fn` | `dynamic` | — |  |
| `first` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L78)

<a id="function-function-debug-instrument-hit-function-hit-file-fn-line-names-src-debug-instrument-ml-644424659"></a>
### _hit

```ml
function _hit(file, fn, line, names)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `fn` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |
| `names` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L59)

<a id="function-function-debug-instrument-line-function-line-file-pos-src-debug-instrument-ml-1795867065"></a>
### _line

```ml
function _line(file, pos)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L16)

<a id="function-function-debug-instrument-method-function-method-file-node-owner-src-debug-instrument-ml-1377696916"></a>
### _method

```ml
function _method(file, node, owner)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `node` | `dynamic` | — |  |
| `owner` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L120)

<a id="function-function-debug-instrument-replace-function-replace-file-pos-count-label-src-debug-instrument-ml-1694522950"></a>
### _replace

```ml
function _replace(file, pos, count, label)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |
| `count` | `dynamic` | — |  |
| `label` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L145)

<a id="function-function-debug-instrument-scan-function-scan-file-pos-wanted-src-debug-instrument-ml-2092119178"></a>
### _scan

```ml
function _scan(file, pos, wanted)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |
| `wanted` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L38)

<a id="function-function-debug-instrument-token-function-token-file-pos-src-debug-instrument-ml-2077571615"></a>
### _token

```ml
function _token(file, pos)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L27)

<a id="function-function-debug-instrument-prepare-function-prepare-source-relative-selected-layouts-src-debug-instrument-ml-1591813496"></a>
### prepare

```ml
function prepare(source, relative, selected, layouts)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `source` | `dynamic` | — |  |
| `relative` | `dynamic` | — |  |
| `selected` | `dynamic` | — |  |
| `layouts` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/instrument.ml#L151)

- [debug.instrument.Source](Type-debug-instrument-source-168722234.md) — struct
