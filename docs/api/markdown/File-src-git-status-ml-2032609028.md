# `src/git/status.ml`

[Home](README.md) · [Files](Files.md)

Compare Git HEAD, the staging index, and the MiniIDE worktree.

Package: [`git.status`](Package-git-status-1111870217.md)

Reachable from entry: **yes**

## Imports

- `hash.ml` as `hash` → [src/git/hash.ml](File-src-git-hash-ml-1954384778.md)
- `index.ml` as `index_api` → [src/git/index.ml](File-src-git-index-ml-1937934128.md)
- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `repository.ml` as `repo_api` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

- [git.status.Change](Type-git-status-change-1472835133.md) — struct
<a id="function-function-git-status-changes-function-changes-repo-src-git-status-ml-426594743"></a>
### changes

```ml
function changes(repo)
```

Report staged, working, and untracked changes in the current repository.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L249)

<a id="function-function-git-status-committreeid-function-committreeid-commit-src-git-status-ml-896511946"></a>
### commitTreeId

```ml
function commitTreeId(commit)
```

Parse the tree ID from an uncompressed commit object.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `commit` | `dynamic` | — | Commit object. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L60)

<a id="function-function-git-status-findtree-function-findtree-entries-path-src-git-status-ml-182831018"></a>
### findTree

```ml
function findTree(entries, path)
```

Find one path in a committed tree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `entries` | `dynamic` | — | Committed paths. |
| `path` | `dynamic` | — | Repository relative path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L127)

<a id="function-function-git-status-glob-function-glob-pattern-pi-path-si-src-git-status-ml-889152557"></a>
### glob

```ml
function glob(pattern, pi, path, si)
```

Match a Gitignore glob against slash-separated relative paths.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `pattern` | `dynamic` | — | Pattern bytes. |
| `pi` | `dynamic` | — | Current pattern position. |
| `path` | `dynamic` | — | Candidate path. |
| `si` | `dynamic` | — | Current candidate position. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L140)

<a id="function-function-git-status-headentries-function-headentries-repo-src-git-status-ml-899282665"></a>
### headEntries

```ml
function headEntries(repo)
```

Return the complete file tree at HEAD, or an empty tree for an unborn branch.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L113)

<a id="function-function-git-status-ignored-function-ignored-rules-path-directory-src-git-status-ml-1754205280"></a>
### ignored

```ml
function ignored(rules, path, directory)
```

Evaluate scoped ignore rules in their original order.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `rules` | `dynamic` | — | Active rules. |
| `path` | `dynamic` | — | Repository relative path. |
| `directory` | `dynamic` | — | Whether candidate is a directory. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L193)

- [git.status.IgnoreRule](Type-git-status-ignorerule-885555293.md) — struct
<a id="function-function-git-status-readrules-function-readrules-source-base-src-git-status-ml-642098475"></a>
### readRules

```ml
function readRules(source, base)
```

Read ignore rules from a .gitignore or info/exclude file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `source` | `dynamic` | — | Absolute rule file. |
| `base` | `dynamic` | — | Repository-relative directory prefix. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L170)

<a id="constant-constant-git-status-status-err-const-status-err-9405-src-git-status-ml-251109674"></a>
### STATUS_ERR

```ml
const STATUS_ERR = 9405
```

Status error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L50)

<a id="function-function-git-status-statuserror-function-statuserror-message-src-git-status-ml-761407242"></a>
### statusError

```ml
function statusError(message)
```

Return an error from Git status traversal.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L54)

<a id="function-function-git-status-treeentries-function-treeentries-repo-oid-prefix-depth-0-src-git-status-ml-1797344400"></a>
### treeEntries

```ml
function treeEntries(repo, oid, prefix = "", depth = 0)
```

Recursively decode a Git tree into complete paths.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Tree object ID. |
| `prefix` | `dynamic` | <code>&#34;&#34;</code> | Directory prefix. |
| `depth` | `dynamic` | <code>0</code> | Recursion guard. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L74)

- [git.status.TreeEntry](Type-git-status-treeentry-1861272771.md) — struct
<a id="function-function-git-status-workfiles-function-workfiles-repo-directory-prefix-inherited-depth-0-src-git-status-ml-22266538"></a>
### workFiles

```ml
function workFiles(repo, directory, prefix = "", inherited = [], depth = 0)
```

Enumerate visible worktree files with nested .gitignore rules.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `directory` | `dynamic` | — | Absolute directory. |
| `prefix` | `dynamic` | <code>&#34;&#34;</code> | Repository-relative prefix. |
| `inherited` | `dynamic` | <code>&#91;&#93;</code> | Parent ignore rules. |
| `depth` | `dynamic` | <code>0</code> | Directory nesting limit. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L221)
