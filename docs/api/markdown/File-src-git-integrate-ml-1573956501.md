# `src/git/integrate.ml`

[Home](README.md) · [Files](Files.md)

Three-way merges and linear rebases with a single checkout transaction.

Package: [`git.integrate`](Package-git-integrate-1100231322.md)

Reachable from entry: **yes**

## Imports

- `branches.ml` as `branches` → [src/git/branches.ml](File-src-git-branches-ml-411523570.md)
- `changes.ml` as `changes` → [src/git/changes.ml](File-src-git-changes-ml-1167977147.md)
- `checkout.ml` as `checkout` → [src/git/checkout.ml](File-src-git-checkout-ml-1473956678.md)
- `commit.ml` as `commit` → [src/git/commit.ml](File-src-git-commit-ml-443927633.md)
- `index.ml` as `idx` → [src/git/index.ml](File-src-git-index-ml-1937934128.md)
- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `repository.ml` as `repository` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `status.ml` as `status` → [src/git/status.ml](File-src-git-status-ml-2032609028.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/ds/queue.ml` as `queue` → `../MiniLangCompilerML/std/ds/queue.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `timeline.ml` as `timeline` → [src/git/timeline.ml](File-src-git-timeline-ml-983692023.md)
- `transaction.ml` as `tx` → [src/git/transaction.ml](File-src-git-transaction-ml-86729804.md)

## Declarations

<a id="function-function-git-integrate-base-function-base-repo-left-right-src-git-integrate-ml-294085080"></a>
### _base

```ml
function _base(repo, left, right)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `left` | `dynamic` | — |  |
| `right` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L52)

<a id="function-function-git-integrate-combine-function-combine-base-left-right-path-src-git-integrate-ml-29568876"></a>
### _combine

```ml
function _combine(base, left, right, path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `base` | `dynamic` | — |  |
| `left` | `dynamic` | — |  |
| `right` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L121)

<a id="function-function-git-integrate-conflict-function-conflict-path-src-git-integrate-ml-683094516"></a>
### _conflict

```ml
function _conflict(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L95)

<a id="function-function-git-integrate-files-function-files-repo-tree-paths-src-git-integrate-ml-1993174401"></a>
### _files

```ml
function _files(repo, tree, paths)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `tree` | `dynamic` | — |  |
| `paths` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L182)

<a id="function-function-git-integrate-head-function-head-repo-src-git-integrate-ml-1931105499"></a>
### _head

```ml
function _head(repo)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L22)

<a id="function-function-git-integrate-hunks-function-hunks-base-text-src-git-integrate-ml-701509235"></a>
### _hunks

```ml
function _hunks(base, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `base` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L110)

<a id="function-function-git-integrate-rebase-function-rebase-repo-base-tip-target-src-git-integrate-ml-836243012"></a>
### _rebase

```ml
function _rebase(repo, base, tip, target)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `base` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |
| `target` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L240)

<a id="function-function-git-integrate-replay-function-replay-repo-original-tree-parent-identity-src-git-integrate-ml-1433123688"></a>
### _replay

```ml
function _replay(repo, original, tree, parent, identity)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `original` | `dynamic` | — |  |
| `tree` | `dynamic` | — |  |
| `parent` | `dynamic` | — |  |
| `identity` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L222)

<a id="function-function-git-integrate-result-function-result-repo-action-tip-ref-target-src-git-integrate-ml-2011425240"></a>
### _result

```ml
function _result(repo, action, tip, ref, target)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |
| `ref` | `dynamic` | — |  |
| `target` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L272)

<a id="function-function-git-integrate-same-function-same-a-b-src-git-integrate-ml-697103452"></a>
### _same

```ml
function _same(a, b)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `a` | `dynamic` | — |  |
| `b` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L158)

<a id="function-function-git-integrate-select-function-select-repo-path-base-left-right-src-git-integrate-ml-139091860"></a>
### _select

```ml
function _select(repo, path, base, left, right)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `path` | `dynamic` | — |  |
| `base` | `dynamic` | — |  |
| `left` | `dynamic` | — |  |
| `right` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L164)

<a id="function-function-git-integrate-text-function-text-repo-entry-src-git-integrate-ml-752824437"></a>
### _text

```ml
function _text(repo, entry)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `entry` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L100)

<a id="function-function-git-integrate-tree-function-tree-repo-basetree-lefttree-righttree-src-git-integrate-ml-210289857"></a>
### _tree

```ml
function _tree(repo, baseTree, leftTree, rightTree)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `baseTree` | `dynamic` | — |  |
| `leftTree` | `dynamic` | — |  |
| `rightTree` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L197)

<a id="function-function-git-integrate-run-function-run-repo-action-ref-target-currentref-currentoid-src-git-integrate-ml-78512368"></a>
### run

```ml
function run(repo, action, ref, target, currentRef = "", currentOid = "")
```

Merge or rebase a clean local branch onto a confirmed local or origin tip.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open worktree. |
| `action` | `dynamic` | — | Operation name, merge or rebase. |
| `ref` | `dynamic` | — | Selected full ref. |
| `target` | `dynamic` | — | Expected selected commit. |
| `currentRef` | `dynamic` | <code>&#34;&#34;</code> | Expected checked-out ref. |
| `currentOid` | `dynamic` | <code>&#34;&#34;</code> | Expected checked-out commit. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L291)

<a id="function-function-git-integrate-targets-function-targets-repo-src-git-integrate-ml-1695251993"></a>
### targets

```ml
function targets(repo)
```

List candidate branches and record both tips for a stale selection check.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open worktree. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/integrate.ml#L32)
