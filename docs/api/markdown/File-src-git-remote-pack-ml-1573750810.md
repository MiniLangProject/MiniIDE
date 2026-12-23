# `src/git/remote_pack.ml`

[Home](README.md) · [Files](Files.md)

Bounded Git pack streams for Smart HTTP. Decode independently before publishing objects.

Package: [`git.remote_pack`](Package-git-remote-pack-264102191.md)

Reachable from entry: **yes**

## Imports

- `deflate.ml` as `z` → [src/git/deflate.ml](File-src-git-deflate-ml-1200560269.md)
- `hash.ml` as `hash` → [src/git/hash.ml](File-src-git-hash-ml-1954384778.md)
- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `remote_graph.ml` as `graph` → [src/git/remote_graph.ml](File-src-git-remote-graph-ml-424814521.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/ds/list.ml` as `lists` → `../MiniLangCompilerML/std/ds/list.ml` — external dependency

## Declarations

<a id="function-function-git-remote-pack-add-function-add-r-offset-obj-src-git-remote-pack-ml-943219837"></a>
### _add

```ml
function _add(r, offset, obj)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — |  |
| `offset` | `dynamic` | — |  |
| `obj` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_pack.ml#L69)

<a id="function-function-git-remote-pack-delta-function-delta-r-entry-src-git-remote-pack-ml-507526885"></a>
### _delta

```ml
function _delta(r, entry)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — |  |
| `entry` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_pack.ml#L76)

<a id="function-function-git-remote-pack-entry-function-entry-r-deferred-src-git-remote-pack-ml-715618904"></a>
### _entry

```ml
function _entry(r, deferred)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — |  |
| `deferred` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_pack.ml#L95)

<a id="function-function-git-remote-pack-header-function-header-kind-size-src-git-remote-pack-ml-1719894908"></a>
### _header

```ml
function _header(kind, size)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `kind` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_pack.ml#L14)

<a id="function-function-git-remote-pack-next-function-next-r-src-git-remote-pack-ml-627138607"></a>
### _next

```ml
function _next(r)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_pack.ml#L62)

<a id="function-function-git-remote-pack-encode-function-encode-repo-selected-src-git-remote-pack-ml-1230990418"></a>
### encode

```ml
function encode(repo, selected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `selected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_pack.ml#L33)

- [git.remote_pack.Reader](Type-git-remote-pack-reader-1548096988.md) — struct
<a id="function-function-git-remote-pack-unpack-function-unpack-repo-raw-src-git-remote-pack-ml-75579075"></a>
### unpack

```ml
function unpack(repo, raw)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `raw` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_pack.ml#L138)
