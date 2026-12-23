# `src/lang/analysis.ml`

[Home](README.md) · [Files](Files.md)

In-memory Classic and Modern source model shared by the IDE and stdio server.

Package: [`lang.analysis`](Package-lang-analysis-2090634991.md)

Reachable from entry: **no**

## Imports

- `mlc/minilang_parser.ml` as `parser` → `../MiniLangCompilerML/mlc/minilang_parser.ml` — external dependency
- `mlc/modern_parser.ml` as `modern` → `../MiniLangCompilerML/mlc/modern_parser.ml` — external dependency
- `mlc/tools.ml` as `tree` → `../MiniLangCompilerML/mlc/tools.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-lang-analysis-local-function-local-locals-name-kind-typename-start-src-lang-analysis-ml-1892533557"></a>
### _local

```ml
function _local(locals, name, kind, typeName, start)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `locals` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `kind` | `dynamic` | — |  |
| `typeName` | `dynamic` | — |  |
| `start` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L198)

<a id="function-function-lang-analysis-locals-function-locals-nodes-locals-src-lang-analysis-ml-1426946240"></a>
### _locals

```ml
function _locals(nodes, locals)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `nodes` | `dynamic` | — |  |
| `locals` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L209)

<a id="function-function-lang-analysis-routine-function-routine-doc-node-owner-src-lang-analysis-ml-179177332"></a>
### _routine

```ml
function _routine(doc, node, owner)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `node` | `dynamic` | — |  |
| `owner` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L230)

<a id="function-function-lang-analysis-tokens-function-tokens-code-ismodern-src-lang-analysis-ml-1234106933"></a>
### _tokens

```ml
function _tokens(code, isModern)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `code` | `dynamic` | — |  |
| `isModern` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L173)

<a id="function-function-lang-analysis-typename-function-typename-name-src-lang-analysis-ml-717721090"></a>
### _typename

```ml
function _typename(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L192)

<a id="function-function-lang-analysis-absolute-function-absolute-base-path-src-lang-analysis-ml-1660973567"></a>
### absolute

```ml
function absolute(base, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `base` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L53)

<a id="function-function-lang-analysis-dirname-function-dirname-path-src-lang-analysis-ml-720878262"></a>
### dirname

```ml
function dirname(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L44)

- [lang.analysis.Document](Type-lang-analysis-document-801949030.md) — struct
<a id="function-function-lang-analysis-find-function-find-items-name-owner-src-lang-analysis-ml-964057112"></a>
### find

```ml
function find(items, name, owner = "")
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `owner` | `dynamic` | <code>&#34;&#34;</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L345)

<a id="function-function-lang-analysis-identifier-function-identifier-name-src-lang-analysis-ml-388214434"></a>
### identifier

```ml
function identifier(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L151)

<a id="function-function-lang-analysis-importpaths-function-importpaths-doc-imp-roots-src-lang-analysis-ml-619693968"></a>
### importPaths

```ml
function importPaths(doc, imp, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `imp` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L367)

<a id="function-function-lang-analysis-indexat-function-indexat-doc-pos-src-lang-analysis-ml-1467654383"></a>
### indexAt

```ml
function indexAt(doc, pos)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L140)

- [lang.analysis.Lexeme](Type-lang-analysis-lexeme-2104978505.md) — struct
<a id="function-function-lang-analysis-lineend-function-lineend-text-pos-src-lang-analysis-ml-935274810"></a>
### lineEnd

```ml
function lineEnd(text, pos)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L127)

<a id="function-function-lang-analysis-lineof-function-lineof-text-pos-src-lang-analysis-ml-681820048"></a>
### lineOf

```ml
function lineOf(text, pos)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L117)

<a id="function-function-lang-analysis-linestart-function-linestart-text-pos-src-lang-analysis-ml-797115648"></a>
### lineStart

```ml
function lineStart(text, pos)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L122)

<a id="function-function-lang-analysis-normal-function-normal-text-src-lang-analysis-ml-2071637362"></a>
### normal

```ml
function normal(text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L28)

<a id="function-function-lang-analysis-offset-function-offset-text-pos-count-utf16-oneline-false-src-lang-analysis-ml-570233739"></a>
### offset

```ml
function offset(text, pos, count, utf16, oneLine = false)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |
| `count` | `dynamic` | — |  |
| `utf16` | `dynamic` | — |  |
| `oneLine` | `dynamic` | <code>false</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L89)

<a id="function-function-lang-analysis-parse-function-parse-path-text-src-lang-analysis-ml-986308355"></a>
### parse

```ml
function parse(path, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L267)

<a id="function-function-lang-analysis-part-function-part-text-start-stop-src-lang-analysis-ml-1309911806"></a>
### part

```ml
function part(text, start, stop)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `start` | `dynamic` | — |  |
| `stop` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L33)

<a id="function-function-lang-analysis-position-function-position-text-line-col-utf16-src-lang-analysis-ml-72887172"></a>
### position

```ml
function position(text, line, col, utf16)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |
| `col` | `dynamic` | — |  |
| `utf16` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L77)

<a id="function-function-lang-analysis-qualified-function-qualified-doc-i-src-lang-analysis-ml-724082684"></a>
### qualified

```ml
function qualified(doc, i)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `i` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L162)

<a id="function-function-lang-analysis-resolve-function-resolve-doc-scopeinfo-name-src-lang-analysis-ml-1961887536"></a>
### resolve

```ml
function resolve(doc, scopeInfo, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `scopeInfo` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L353)

<a id="function-function-lang-analysis-scope-function-scope-doc-pos-src-lang-analysis-ml-2116186477"></a>
### scope

```ml
function scope(doc, pos)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L337)

<a id="function-function-lang-analysis-sdk-function-sdk-src-lang-analysis-ml-743868461"></a>
### sdk

```ml
function sdk()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L379)

<a id="function-function-lang-analysis-slash-function-slash-path-src-lang-analysis-ml-1244040932"></a>
### slash

```ml
function slash(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L39)

- [lang.analysis.Symbol](Type-lang-analysis-symbol-1803366083.md) — struct
<a id="function-function-lang-analysis-units-function-units-text-utf16-src-lang-analysis-ml-2079836974"></a>
### units

```ml
function units(text, utf16)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `utf16` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L105)

<a id="function-function-lang-analysis-word-function-word-doc-i-src-lang-analysis-ml-1285951016"></a>
### word

```ml
function word(doc, i)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `i` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/analysis.ml#L134)
