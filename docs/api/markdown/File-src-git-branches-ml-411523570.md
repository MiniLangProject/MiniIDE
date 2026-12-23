# `src/git/branches.ml`

[Home](README.md) · [Files](Files.md)

Local branch discovery, creation, checkout, rename and merged-only deletion.

Package: [`git.branches`](Package-git-branches-816189175.md)

Reachable from entry: **yes**

## Imports

- `checkout.ml` as `checkout` → [src/git/checkout.ml](File-src-git-checkout-ml-1473956678.md)
- `index.ml` as `idx` → [src/git/index.ml](File-src-git-index-ml-1937934128.md)
- `repository.ml` as `repository` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `timeline.ml` as `timeline` → [src/git/timeline.ml](File-src-git-timeline-ml-983692023.md)
- `transaction.ml` as `tx` → [src/git/transaction.ml](File-src-git-transaction-ml-86729804.md)

## Declarations

<a id="function-function-git-branches-busy-function-busy-repo-name-src-git-branches-ml-473521760"></a>
### _busy

```ml
function _busy(repo, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/branches.ml#L89)

<a id="function-function-git-branches-bytes-function-bytes-path-src-git-branches-ml-973319944"></a>
### _bytes

```ml
function _bytes(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/branches.ml#L43)

<a id="function-function-git-branches-loose-function-loose-directory-prefix-found-depth-src-git-branches-ml-466390709"></a>
### _loose

```ml
function _loose(directory, prefix, found, depth)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `directory` | `dynamic` | — |  |
| `prefix` | `dynamic` | — |  |
| `found` | `dynamic` | — |  |
| `depth` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/branches.ml#L27)

<a id="function-function-git-branches-refs-function-refs-repo-packed-prefix-refs-heads-src-git-branches-ml-1424865105"></a>
### _refs

```ml
function _refs(repo, packed, prefix = "refs/heads/")
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `packed` | `dynamic` | — |  |
| `prefix` | `dynamic` | <code>&#34;refs&#47;heads&#47;&#34;</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/branches.ml#L49)

<a id="function-function-git-branches-valid-function-valid-name-src-git-branches-ml-1103254724"></a>
### _valid

```ml
function _valid(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/branches.ml#L15)

<a id="function-function-git-branches-without-function-without-packed-name-src-git-branches-ml-1865563364"></a>
### _without

```ml
function _without(packed, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `packed` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/branches.ml#L105)

<a id="function-function-git-branches-list-function-list-repo-src-git-branches-ml-620683105"></a>
### list

```ml
function list(repo)
```

Combine packed and loose local branches. The current branch is shown first.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/branches.ml#L72)

<a id="function-function-git-branches-update-function-update-repo-action-name-proposed-src-git-branches-ml-879327016"></a>
### update

```ml
function update(repo, action, name, proposed)
```

Perform one confirmed branch operation using the current repository snapshot.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `action` | `dynamic` | — | Operation selected in the branch dialog. |
| `name` | `dynamic` | — | Existing local branch. |
| `proposed` | `dynamic` | — | New branch name for creation or renaming. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/branches.ml#L122)
