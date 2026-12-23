# `src/lang/queries.ml`

[Home](README.md) · [Files](Files.md)

Resolve completion, hover, signatures and parser diagnostics from source snapshots.

Package: [`lang.queries`](Package-lang-queries-1311664527.md)

Reachable from entry: **no**

## Imports

- `lang/analysis.ml` as `a` → [src/lang/analysis.ml](File-src-lang-analysis-ml-314234520.md)
- `mlc/minilang_parser.ml` as `parser` → `../MiniLangCompilerML/mlc/minilang_parser.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-lang-queries-call-function-call-doc-cursor-src-lang-queries-ml-1951279047"></a>
### _call

```ml
function _call(doc, cursor)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `cursor` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L58)

<a id="function-function-lang-queries-definition-function-definition-doc-scopeinfo-name-roots-src-lang-queries-ml-1484401111"></a>
### _definition

```ml
function _definition(doc, scopeInfo, name, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `scopeInfo` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L116)

<a id="function-function-lang-queries-describe-function-describe-doc-item-src-lang-queries-ml-500469174"></a>
### _describe

```ml
function _describe(doc, item)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `item` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L38)

<a id="function-function-lang-queries-imported-function-imported-doc-alias-roots-src-lang-queries-ml-1711417538"></a>
### _imported

```ml
function _imported(doc, alias, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `alias` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L102)

<a id="function-function-lang-queries-prefix-function-prefix-doc-cursor-src-lang-queries-ml-1460847783"></a>
### _prefix

```ml
function _prefix(doc, cursor)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `cursor` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L255)

<a id="function-function-lang-queries-receiverhint-function-receiverhint-doc-cursor-receiver-fn-src-lang-queries-ml-1321947856"></a>
### _receiverHint

```ml
function _receiverHint(doc, cursor, receiver, fn)
```

A missing terminator can make the parser drop the function being edited. Recover only explicit declarations and constructor calls in the current scope.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `cursor` | `dynamic` | — |  |
| `receiver` | `dynamic` | — |  |
| `fn` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L128)

<a id="function-function-lang-queries-signature-function-signature-doc-item-src-lang-queries-ml-1295335922"></a>
### _signature

```ml
function _signature(doc, item)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `item` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L11)

<a id="function-function-lang-queries-suggest-function-suggest-doc-cursor-fn-roots-src-lang-queries-ml-1116266860"></a>
### _suggest

```ml
function _suggest(doc, cursor, fn, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `cursor` | `dynamic` | — |  |
| `fn` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L203)

<a id="function-function-lang-queries-analyze-function-analyze-doc-cursor-hover-roots-src-lang-queries-ml-1733333992"></a>
### analyze

```ml
function analyze(doc, cursor, hover, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `cursor` | `dynamic` | — |  |
| `hover` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L270)

<a id="function-function-lang-queries-diagnostics-function-diagnostics-doc-src-lang-queries-ml-662619423"></a>
### diagnostics

```ml
function diagnostics(doc)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L81)

<a id="function-function-lang-queries-members-function-members-doc-cursor-receiver-roots-src-lang-queries-ml-203298855"></a>
### members

```ml
function members(doc, cursor, receiver, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `cursor` | `dynamic` | — |  |
| `receiver` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/queries.ml#L158)
