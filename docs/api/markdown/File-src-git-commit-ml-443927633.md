# `src/git/commit.ml`

[Home](README.md) · [Files](Files.md)

Native Git staging reversal, tree creation, and local commits.

Package: [`git.commit`](Package-git-commit-2014366902.md)

Reachable from entry: **yes**

## Imports

- `atomic.ml` as `atomic` → [src/git/atomic.ml](File-src-git-atomic-ml-1631177797.md)
- `hash.ml` as `hash` → [src/git/hash.ml](File-src-git-hash-ml-1954384778.md)
- `index.ml` as `index_api` → [src/git/index.ml](File-src-git-index-ml-1937934128.md)
- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `repository.ml` as `repo_api` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `status.ml` as `status_api` → [src/git/status.ml](File-src-git-status-ml-2032609028.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerML/std/time.ml` — external dependency
- `transaction.ml` as `tx` → [src/git/transaction.ml](File-src-git-transaction-ml-86729804.md)

## Declarations

<a id="function-function-git-commit-finishmerge-function-finishmerge-repo-state-head-mergedata-commitid-src-git-commit-ml-1502537202"></a>
### _finishMerge

```ml
function _finishMerge(repo, state, head, mergeData, commitId)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `state` | `dynamic` | — |  |
| `head` | `dynamic` | — |  |
| `mergeData` | `dynamic` | — |  |
| `commitId` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L243)

<a id="function-function-git-commit-identity-function-identity-repo-src-git-commit-ml-1132056639"></a>
### _identity

```ml
function _identity(repo)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L268)

<a id="constant-constant-git-commit-commit-err-const-commit-err-9407-src-git-commit-ml-921230226"></a>
### COMMIT_ERR

```ml
const COMMIT_ERR = 9407
```

Commit error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L40)

<a id="function-function-git-commit-commiterror-function-commiterror-message-src-git-commit-ml-1190340918"></a>
### commitError

```ml
function commitError(message)
```

Build a Git commit error.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L44)

<a id="function-function-git-commit-create-function-create-repo-message-src-git-commit-ml-752807540"></a>
### create

```ml
function create(repo, message)
```

Commit the exact staged index, leaving unstaged edits in the worktree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `message` | `dynamic` | — | Commit message. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L281)

<a id="function-function-git-commit-modenumber-function-modenumber-text-src-git-commit-ml-1291244056"></a>
### modeNumber

```ml
function modeNumber(text)
```

Parse an octal Git mode from a committed tree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Octal mode string. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L50)

<a id="function-function-git-commit-modetext-function-modetext-mode-src-git-commit-ml-231040104"></a>
### modeText

```ml
function modeText(mode)
```

Render a numeric index mode as Git tree octal text.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mode` | `dynamic` | — | Numeric file mode. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L63)

<a id="function-function-git-commit-nodeless-function-nodeless-left-right-src-git-commit-ml-299550606"></a>
### nodeLess

```ml
function nodeLess(left, right)
```

Compare tree child names by Git's directory-aware ordering.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `left` | `dynamic` | — | First node. |
| `right` | `dynamic` | — | Second node. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L122)

<a id="function-function-git-commit-stagedeletion-function-stagedeletion-repo-path-src-git-commit-ml-2077409864"></a>
### stageDeletion

```ml
function stageDeletion(repo, path)
```

Stage removal of a tracked worktree path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `path` | `dynamic` | — | Repository-relative path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L77)

- [git.commit.TreeNode](Type-git-commit-treenode-718733052.md) — struct
- [git.commit.TreeRecord](Type-git-commit-treerecord-600935477.md) — struct
<a id="function-function-git-commit-unstage-function-unstage-repo-path-src-git-commit-ml-1048010650"></a>
### unstage

```ml
function unstage(repo, path)
```

Restore one staged path from HEAD without touching its worktree file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `path` | `dynamic` | — | Repository-relative path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L92)

<a id="function-function-git-commit-updateref-function-updateref-repo-refname-oldid-newid-src-git-commit-ml-1688006246"></a>
### updateRef

```ml
function updateRef(repo, refName, oldId, newId)
```

Write a ref through a durable lock, checking HEAD has not moved.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `refName` | `dynamic` | — | Full branch ref. |
| `oldId` | `dynamic` | — | Expected old object ID. |
| `newId` | `dynamic` | — | New commit ID. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L217)

<a id="function-function-git-commit-valididentity-function-valididentity-value-src-git-commit-ml-1010577742"></a>
### validIdentity

```ml
function validIdentity(value)
```

Reject names that could inject a second commit header.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | Git identity field. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L205)

<a id="function-function-git-commit-writetree-function-writetree-repo-entries-prefix-depth-0-src-git-commit-ml-213366048"></a>
### writeTree

```ml
function writeTree(repo, entries, prefix = "", depth = 0)
```

Build one tree object from sorted stage-zero index entries.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `entries` | `dynamic` | — | All staged entries. |
| `prefix` | `dynamic` | <code>&#34;&#34;</code> | Current directory prefix. |
| `depth` | `dynamic` | <code>0</code> | Recursion guard. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L135)
