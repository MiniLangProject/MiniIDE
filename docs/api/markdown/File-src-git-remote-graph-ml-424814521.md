# `src/git/remote_graph.ml`

[Home](README.md) · [Files](Files.md)

Walk the reachable commit and tree graph without enumerating unrelated local objects.

Package: [`git.remote_graph`](Package-git-remote-graph-804662494.md)

Reachable from entry: **yes**

## Imports

- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/ds/list.ml` as `lists` → `../MiniLangCompilerML/std/ds/list.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `transaction.ml` as `tx` → [src/git/transaction.ml](File-src-git-transaction-ml-86729804.md)

## Declarations

<a id="function-function-git-remote-graph-commit-function-commit-data-pending-src-git-remote-graph-ml-551338392"></a>
### _commit

```ml
function _commit(data, pending)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — |  |
| `pending` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_graph.ml#L52)

<a id="function-function-git-remote-graph-tree-function-tree-data-size-pending-src-git-remote-graph-ml-2071387027"></a>
### _tree

```ml
function _tree(data, size, pending)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |
| `pending` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_graph.ml#L28)

<a id="function-function-git-remote-graph-checkid-function-checkid-repo-oid-src-git-remote-graph-ml-1956881183"></a>
### checkId

```ml
function checkId(repo, oid)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `oid` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_graph.ml#L20)

<a id="function-function-git-remote-graph-collect-function-collect-repo-tip-boundary-incoming-void-src-git-remote-graph-ml-371144347"></a>
### collect

```ml
function collect(repo, tip, boundary, incoming = void)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |
| `boundary` | `dynamic` | — |  |
| `incoming` | `dynamic` | <code>void</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_graph.ml#L64)

<a id="function-function-git-remote-graph-install-function-install-repo-selected-src-git-remote-graph-ml-1436242540"></a>
### install

```ml
function install(repo, selected)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `selected` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_graph.ml#L100)

<a id="function-function-git-remote-graph-width-function-width-repo-src-git-remote-graph-ml-1074812493"></a>
### width

```ml
function width(repo)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_graph.ml#L14)
