# `src/editor/pattern.ml`

[Home](README.md) · [Files](Files.md)

Bounded regular expressions for editor previews. Branches preserve capture positions.

Package: [`editor.pattern`](Package-editor-pattern-195065768.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-editor-pattern-accept-function-accept-node-ch-src-editor-pattern-ml-888544792"></a>
### _accept

```ml
function _accept(node, ch)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `node` | `dynamic` | — |  |
| `ch` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L249)

<a id="function-function-editor-pattern-atom-function-atom-p-depth-src-editor-pattern-ml-353785152"></a>
### _atom

```ml
function _atom(p, depth)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |
| `depth` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L53)

<a id="function-function-editor-pattern-compile-function-compile-p-branches-rest-backward-false-src-editor-pattern-ml-951137150"></a>
### _compile

```ml
function _compile(p, branches, rest, backward = false)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |
| `branches` | `dynamic` | — |  |
| `rest` | `dynamic` | — |  |
| `backward` | `dynamic` | <code>false</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L196)

<a id="function-function-editor-pattern-emit-function-emit-p-node-rest-backward-src-editor-pattern-ml-287984578"></a>
### _emit

```ml
function _emit(p, node, rest, backward)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |
| `node` | `dynamic` | — |  |
| `rest` | `dynamic` | — |  |
| `backward` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L175)

<a id="function-function-editor-pattern-escape-function-escape-ch-src-editor-pattern-ml-245744754"></a>
### _escape

```ml
function _escape(ch)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L32)

<a id="function-function-editor-pattern-localrefs-function-localrefs-branches-inherited-src-editor-pattern-ml-947893701"></a>
### _localRefs

```ml
function _localRefs(branches, inherited)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `branches` | `dynamic` | — |  |
| `inherited` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L161)

<a id="function-function-editor-pattern-number-function-number-p-src-editor-pattern-ml-1771469171"></a>
### _number

```ml
function _number(p)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L115)

<a id="function-function-editor-pattern-parse-function-parse-p-depth-src-editor-pattern-ml-195597288"></a>
### _parse

```ml
function _parse(p, depth)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |
| `depth` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L127)

<a id="function-function-editor-pattern-peek-function-peek-p-src-editor-pattern-ml-768921427"></a>
### _peek

```ml
function _peek(p)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L18)

<a id="function-function-editor-pattern-run-function-run-p-text-start-entry-inherited-anchored-backward-false-finish-1-src-editor-pattern-ml-643668903"></a>
### _run

```ml
function _run(p, text, start, entry, inherited, anchored, backward = false, finish = -1)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |
| `start` | `dynamic` | — |  |
| `entry` | `dynamic` | — |  |
| `inherited` | `dynamic` | — |  |
| `anchored` | `dynamic` | — |  |
| `backward` | `dynamic` | <code>false</code> |  |
| `finish` | `dynamic` | <code>&#45;1</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L300)

<a id="function-function-editor-pattern-slot-function-slot-p-chain-index-src-editor-pattern-ml-400463412"></a>
### _slot

```ml
function _slot(p, chain, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |
| `chain` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L270)

<a id="function-function-editor-pattern-take-function-take-p-src-editor-pattern-ml-1009246243"></a>
### _take

```ml
function _take(p)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L24)

<a id="function-function-editor-pattern-unit-function-unit-p-src-editor-pattern-ml-1355207617"></a>
### _unit

```ml
function _unit(p)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L40)

<a id="function-function-editor-pattern-word-function-word-ch-src-editor-pattern-ml-2042497124"></a>
### _word

```ml
function _word(ch)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L244)

<a id="function-function-editor-pattern-expand-function-expand-text-slots-replacement-src-editor-pattern-ml-609037663"></a>
### expand

```ml
function expand(text, slots, replacement)
```

Expand numbered capture references in a replacement.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Original source text. |
| `slots` | `dynamic` | — | Character offset pairs for each group. |
| `replacement` | `dynamic` | — | User replacement template. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L397)

<a id="function-function-editor-pattern-find-function-find-p-text-start-src-editor-pattern-ml-1100444800"></a>
### find

```ml
function find(p, text, start)
```

Find the next match. Assertions share the backtracking budget.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | Compiled search program. |
| `text` | `dynamic` | — | Subject, already folded for insensitive searches. |
| `start` | `dynamic` | — | First candidate character. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L284)

- [editor.pattern.Op](Type-editor-pattern-op-58134229.md) — struct
<a id="function-function-editor-pattern-prepare-function-prepare-query-sensitive-src-editor-pattern-ml-103440441"></a>
### prepare

```ml
function prepare(query, sensitive)
```

Prepare a reusable pattern for a project search.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `query` | `dynamic` | — | Regular expression. |
| `sensitive` | `dynamic` | — | Match letter case exactly. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/pattern.ml#L234)

- [editor.pattern.Program](Type-editor-pattern-program-1237730514.md) — struct
