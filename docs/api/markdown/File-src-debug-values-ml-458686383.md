# `src/debug/values.ml`

[Home](README.md) · [Files](Files.md)

Interpret watch expressions over captured data. No user calls or debugger evaluation.

Package: [`debug.values`](Package-debug-values-464116264.md)

Reachable from entry: **no**

## Imports

- `mlc/minilang_parser.ml` as `parser` → `../MiniLangCompilerML/mlc/minilang_parser.ml` — external dependency
- `mlc/tools.ml` as `ast` → `../MiniLangCompilerML/mlc/tools.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-debug-values-append-function-append-rows-depth-key-item-watch-src-debug-values-ml-1930400612"></a>
### _append

```ml
function _append(rows, depth, key, item, watch)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `rows` | `dynamic` | — |  |
| `depth` | `dynamic` | — |  |
| `key` | `dynamic` | — |  |
| `item` | `dynamic` | — |  |
| `watch` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L130)

<a id="function-function-debug-values-binary-function-binary-a-op-b-src-debug-values-ml-1963146491"></a>
### _binary

```ml
function _binary(a, op, b)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `a` | `dynamic` | — |  |
| `op` | `dynamic` | — |  |
| `b` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L49)

<a id="function-function-debug-values-eval-function-eval-expr-locals-depth-src-debug-values-ml-806447463"></a>
### _eval

```ml
function _eval(expr, locals, depth)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `expr` | `dynamic` | — |  |
| `locals` | `dynamic` | — |  |
| `depth` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L69)

<a id="function-function-debug-values-matches-function-matches-expr-locals-src-debug-values-ml-817441404"></a>
### _matches

```ml
function _matches(expr, locals)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `expr` | `dynamic` | — |  |
| `locals` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L151)

<a id="function-function-debug-values-member-function-member-items-key-src-debug-values-ml-1784056518"></a>
### _member

```ml
function _member(items, key)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `dynamic` | — |  |
| `key` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L33)

<a id="function-function-debug-values-scalar-function-scalar-item-src-debug-values-ml-191936210"></a>
### _scalar

```ml
function _scalar(item)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `item` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L18)

<a id="function-function-debug-values-summary-function-summary-item-src-debug-values-ml-1962759412"></a>
### _summary

```ml
function _summary(item)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `item` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L117)

<a id="function-function-debug-values-truth-function-truth-value-src-debug-values-ml-515263634"></a>
### _truth

```ml
function _truth(value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L41)

<a id="function-function-debug-values-condition-function-condition-config-key-locals-src-debug-values-ml-632512272"></a>
### condition

```ml
function condition(config, key, locals)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `config` | `dynamic` | — |  |
| `key` | `dynamic` | — |  |
| `locals` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L156)

<a id="function-function-debug-values-details-function-details-locals-note-src-debug-values-ml-1963225153"></a>
### details

```ml
function details(locals, note)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `locals` | `dynamic` | — |  |
| `note` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L191)

<a id="function-function-debug-values-evaluate-function-evaluate-text-locals-src-debug-values-ml-1724447968"></a>
### evaluate

```ml
function evaluate(text, locals)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `locals` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L109)

<a id="function-function-debug-values-primitive-function-primitive-value-src-debug-values-ml-892200592"></a>
### primitive

```ml
function primitive(value)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L12)

<a id="function-function-debug-values-refresh-function-refresh-path-config-locals-note-previous-src-debug-values-ml-5190791"></a>
### refresh

```ml
function refresh(path, config, locals, note, previous)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `config` | `dynamic` | — |  |
| `locals` | `dynamic` | — |  |
| `note` | `dynamic` | — |  |
| `previous` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L168)

<a id="function-function-debug-values-settings-function-settings-path-src-debug-values-ml-1352067596"></a>
### settings

```ml
function settings(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/values.ml#L143)
