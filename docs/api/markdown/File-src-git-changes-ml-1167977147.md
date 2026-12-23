# `src/git/changes.ml`

[Home](README.md) · [Files](Files.md)

Bounded line comparisons and merge-marker parsing for visual Git review.

Package: [`git.changes`](Package-git-changes-1023495832.md)

Reachable from entry: **yes**

## Imports

- `std/array.ml` as `arr` → `../MiniLangCompilerML/std/array.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-git-changes-anchor-function-anchor-a-b-x-y-n-m-src-git-changes-ml-1073573000"></a>
### _anchor

```ml
function _anchor(a, b, x, y, n, m)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `a` | `dynamic` | — |  |
| `b` | `dynamic` | — |  |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `n` | `dynamic` | — |  |
| `m` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/changes.ml#L27)

<a id="function-function-git-changes-lines-function-lines-text-src-git-changes-ml-149004010"></a>
### _lines

```ml
function _lines(text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/changes.ml#L9)

<a id="function-function-git-changes-marker-function-marker-line-src-git-changes-ml-1509842273"></a>
### _marker

```ml
function _marker(line)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/changes.ml#L76)

<a id="function-function-git-changes-part-function-part-lines-first-last-src-git-changes-ml-761182962"></a>
### _part

```ml
function _part(lines, first, last)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `lines` | `dynamic` | — |  |
| `first` | `dynamic` | — |  |
| `last` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/changes.ml#L21)

<a id="function-function-git-changes-chunks-function-chunks-before-after-src-git-changes-ml-410461218"></a>
### chunks

```ml
function chunks(before, after)
```

Partition a comparison into context and independently reviewable edits.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `before` | `dynamic` | — | Baseline text with normalized line endings. |
| `after` | `dynamic` | — | New document or unsaved editor contents. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/changes.ml#L52)

<a id="function-function-git-changes-conflicts-function-conflicts-text-src-git-changes-ml-2012340116"></a>
### conflicts

```ml
function conflicts(text)
```

Parse merge and diff3 conflicts while retaining unchanged text verbatim.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Worktree or editor contents with normalized line endings. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/changes.ml#L97)

<a id="function-function-git-changes-hasmarkers-function-hasmarkers-text-src-git-changes-ml-747124530"></a>
### hasMarkers

```ml
function hasMarkers(text)
```

Reject unresolved markers when staging a reviewed file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Saved document with normalized line endings. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/changes.ml#L88)
