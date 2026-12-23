# `src/git/transaction.ml`

[Home](README.md) · [Files](Files.md)

Guarded repository paths and rollback for local branch operations.

Package: [`git.transaction`](Package-git-transaction-906227009.md)

Reachable from entry: **yes**

## Imports

- `atomic.ml` as `atomic` → [src/git/atomic.ml](File-src-git-atomic-ml-1631177797.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-git-transaction-apply-function-apply-updates-src-git-transaction-ml-983599227"></a>
### _apply

```ml
function _apply(updates)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `updates` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L122)

<a id="function-function-git-transaction-matches-function-matches-path-expected-src-git-transaction-ml-1139696128"></a>
### _matches

```ml
function _matches(path, expected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `expected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L113)

<a id="function-function-git-transaction-apply-function-apply-updates-src-git-transaction-ml-1889581171"></a>
### apply

```ml
function apply(updates)
```

Publish prepared changes in order, undoing earlier moves on failure.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `updates` | `dynamic` | — | Ordered file changes ending in the index or HEAD. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L152)

<a id="function-function-git-transaction-change-function-change-path-before-after-metadata-true-executable-false-src-git-transaction-ml-987533103"></a>
### change

```ml
function change(path, before, after, metadata = true, executable = false)
```

Prepare a file change, using a void byte sequence for absence.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Validated destination. |
| `before` | `dynamic` | — | Expected file bytes. |
| `after` | `dynamic` | — | Replacement file bytes. |
| `metadata` | `dynamic` | <code>true</code> | Use a Git-compatible lock file. |
| `executable` | `dynamic` | <code>false</code> | Set the Linux executable bit on checkout. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L97)

<a id="function-function-git-transaction-checked-function-checked-root-name-create-false-src-git-transaction-ml-460886070"></a>
### checked

```ml
function checked(root, name, create = false)
```

Resolve only regular file paths inside the supplied root.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | Repository worktree or metadata directory. |
| `name` | `dynamic` | — | Slash-separated relative path. |
| `create` | `dynamic` | <code>false</code> | Whether to create missing parent directories. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L65)

<a id="extern_function-extern-function-git-transaction-getfileattributesw-extern-function-getfileattributesw-path-as-wstr-from-kernel32-dll-returns-u32-src-git-transaction-ml-684827626"></a>
### GetFileAttributesW

```ml
extern function GetFileAttributesW(path as wstr) from "kernel32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L17)

<a id="function-function-git-transaction-guard-function-guard-path-before-src-git-transaction-ml-1415150609"></a>
### guard

```ml
function guard(path, before)
```

Hold a Git lock and verify a source file without replacing it.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | File used in planning the transaction. |
| `before` | `dynamic` | — | Expected bytes or void for an absent file. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L106)

<a id="function-function-git-transaction-kind-function-kind-path-src-git-transaction-ml-1254629088"></a>
### kind

```ml
function kind(path)
```

Read the kind of a path without following symbolic links or junctions.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Absolute path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L22)

- [git.transaction.Update](Type-git-transaction-update-495337356.md) — struct
<a id="function-function-git-transaction-valid-function-valid-name-src-git-transaction-ml-1040200700"></a>
### valid

```ml
function valid(name)
```

Validate a single path component before joining it with its parent.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — | Directory or file component. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/transaction.ml#L42)
