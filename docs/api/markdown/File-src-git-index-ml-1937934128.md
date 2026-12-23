# `src/git/index.ml`

[Home](README.md) · [Files](Files.md)

Git index version two and three with checked, atomic staging updates.

Package: [`git.index`](Package-git-index-333027301.md)

Reachable from entry: **yes**

## Imports

- `atomic.ml` as `atomic` → [src/git/atomic.ml](File-src-git-atomic-ml-1631177797.md)
- `hash.ml` as `hash` → [src/git/hash.ml](File-src-git-hash-ml-1954384778.md)
- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `repository.ml` as `repo_api` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-git-index-find-function-find-state-path-src-git-index-ml-847215723"></a>
### find

```ml
function find(state, path)
```

Return one stage-zero entry for a path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — | Parsed index. |
| `path` | `dynamic` | — | Repository relative path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L124)

<a id="constant-constant-git-index-index-err-const-index-err-9404-src-git-index-ml-1161588049"></a>
### INDEX_ERR

```ml
const INDEX_ERR = 9404
```

Index error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L40)

- [git.index.IndexEntry](Type-git-index-indexentry-424631617.md) — struct
<a id="function-function-git-index-indexerror-function-indexerror-message-src-git-index-ml-239384506"></a>
### indexError

```ml
function indexError(message)
```

Return an index-specific error.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L44)

- [git.index.IndexState](Type-git-index-indexstate-1476824456.md) — struct
<a id="function-function-git-index-load-function-load-repo-src-git-index-ml-1870999571"></a>
### load

```ml
function load(repo)
```

Read and validate Git's DIRC index format.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L65)

<a id="function-function-git-index-normalizedblob-function-normalizedblob-repo-path-data-src-git-index-ml-101121680"></a>
### normalizedBlob

```ml
function normalizedBlob(repo, path, data)
```

Apply Git's core.autocrlf text conversion before hashing a worktree file. Binary files containing NUL are kept byte-for-byte.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `path` | `dynamic` | — | Repository relative path. |
| `data` | `dynamic` | — | Raw worktree bytes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L243)

<a id="function-function-git-index-pathless-function-pathless-left-right-src-git-index-ml-441582688"></a>
### pathLess

```ml
function pathLess(left, right)
```

Return whether a path sorts before another by Git's unsigned UTF-8 bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `left` | `dynamic` | — | First relative path. |
| `right` | `dynamic` | — | Second relative path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L51)

<a id="function-function-git-index-relativepath-function-relativepath-repo-file-src-git-index-ml-1440299469"></a>
### relativePath

```ml
function relativePath(repo, file)
```

Convert an absolute worktree file path into a safe Git relative path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `file` | `dynamic` | — | Absolute or project relative file. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L223)

<a id="function-function-git-index-save-function-save-repo-entries-previous-src-git-index-ml-767691228"></a>
### save

```ml
function save(repo, entries, previous)
```

Atomically replace .git/index while respecting an existing index.lock.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `entries` | `dynamic` | — | New sorted entries. |
| `previous` | `dynamic` | — | Index state read before the update. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L181)

<a id="function-function-git-index-serialize-function-serialize-repo-entries-src-git-index-ml-1163469101"></a>
### serialize

```ml
function serialize(repo, entries)
```

Serialize sorted entries into a checksummed Git index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `entries` | `dynamic` | — | Sorted entries. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L137)

<a id="function-function-git-index-stage-function-stage-repo-file-src-git-index-ml-2035965473"></a>
### stage

```ml
function stage(repo, file)
```

Stage exactly one worktree file as a Git blob.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `file` | `dynamic` | — | Absolute worktree file. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L269)
