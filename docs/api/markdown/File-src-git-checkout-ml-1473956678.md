# `src/git/checkout.ml`

[Home](README.md) · [Files](Files.md)

Prepare a clean checkout without overwriting untracked or modified files.

Package: [`git.checkout`](Package-git-checkout-1224239947.md)

Reachable from entry: **yes**

## Imports

- `commit.ml` as `commit` → [src/git/commit.ml](File-src-git-commit-ml-443927633.md)
- `hash.ml` as `hash` → [src/git/hash.ml](File-src-git-hash-ml-1954384778.md)
- `index.ml` as `idx` → [src/git/index.ml](File-src-git-index-ml-1937934128.md)
- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `repository.ml` as `repository` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `status.ml` as `status` → [src/git/status.ml](File-src-git-status-ml-2032609028.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `timeline.ml` as `timeline` → [src/git/timeline.ml](File-src-git-timeline-ml-983692023.md)
- `transaction.ml` as `tx` → [src/git/transaction.ml](File-src-git-transaction-ml-86729804.md)

## Declarations

<a id="function-function-git-checkout-materialize-function-materialize-repo-oid-crlf-src-git-checkout-ml-1323691982"></a>
### _materialize

```ml
function _materialize(repo, oid, crlf)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `oid` | `dynamic` | — |  |
| `crlf` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/checkout.ml#L19)

<a id="function-function-git-checkout-readclean-function-readclean-repo-entry-full-checkmode-src-git-checkout-ml-206537937"></a>
### _readClean

```ml
function _readClean(repo, entry, full, checkMode)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `entry` | `dynamic` | — |  |
| `full` | `dynamic` | — |  |
| `checkMode` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/checkout.ml#L33)

<a id="function-function-git-checkout-plan-function-plan-repo-state-target-src-git-checkout-ml-709915307"></a>
### plan

```ml
function plan(repo, state, target)
```

Build a transaction for regular files and the Git index. HEAD is published last by the caller.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `state` | `dynamic` | — | Validated index snapshot. |
| `target` | `dynamic` | — | Selected branch tip. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/checkout.ml#L52)
