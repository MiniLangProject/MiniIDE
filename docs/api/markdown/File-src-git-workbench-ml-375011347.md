# `src/git/workbench.ml`

[Home](README.md) · [Files](Files.md)

Native repository queries for the MiniGui Git workbench.

Package: [`git.workbench`](Package-git-workbench-1594115888.md)

Reachable from entry: **yes**

## Imports

- `branches.ml` as `branches` → [src/git/branches.ml](File-src-git-branches-ml-411523570.md)
- `changes.ml` as `changes` → [src/git/changes.ml](File-src-git-changes-ml-1167977147.md)
- `index.ml` as `idx` → [src/git/index.ml](File-src-git-index-ml-1937934128.md)
- `integrate.ml` as `integrate` → [src/git/integrate.ml](File-src-git-integrate-ml-1573956501.md)
- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `remote.ml` as `remote` → [src/git/remote.ml](File-src-git-remote-ml-1276268632.md)
- `repository.ml` as `repository` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `status.ml` as `status` → [src/git/status.ml](File-src-git-status-ml-2032609028.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `timeline.ml` as `timeline` → [src/git/timeline.ml](File-src-git-timeline-ml-983692023.md)
- `transaction.ml` as `tx` → [src/git/transaction.ml](File-src-git-transaction-ml-86729804.md)

## Declarations

<a id="function-function-git-workbench-blob-function-blob-repo-entry-src-git-workbench-ml-659260557"></a>
### _blob

```ml
function _blob(repo, entry)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `entry` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/workbench.ml#L32)

<a id="function-function-git-workbench-compare-function-compare-repo-state-path-full-mode-revision-overlay-src-git-workbench-ml-548502754"></a>
### _compare

```ml
function _compare(repo, state, path, full, mode, revision, overlay)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `state` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |
| `full` | `dynamic` | — |  |
| `mode` | `dynamic` | — |  |
| `revision` | `dynamic` | — |  |
| `overlay` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/workbench.ml#L77)

<a id="function-function-git-workbench-conflicts-function-conflicts-state-src-git-workbench-ml-593614088"></a>
### _conflicts

```ml
function _conflicts(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/workbench.ml#L40)

<a id="function-function-git-workbench-resolve-function-resolve-repo-state-path-full-expected-src-git-workbench-ml-1665990794"></a>
### _resolve

```ml
function _resolve(repo, state, path, full, expected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `state` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |
| `full` | `dynamic` | — |  |
| `expected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/workbench.ml#L49)

<a id="function-function-git-workbench-text-function-text-data-src-git-workbench-ml-474366529"></a>
### _text

```ml
function _text(data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/workbench.ml#L20)

<a id="function-function-git-workbench-request-function-request-root-args-src-git-workbench-ml-1572449802"></a>
### request

```ml
function request(root, args)
```

Execute a workbench action with checked paths and an open repository.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | Project directory inside the worktree. |
| `args` | `dynamic` | — | Operation and arguments supplied by the UI. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/workbench.ml#L126)
