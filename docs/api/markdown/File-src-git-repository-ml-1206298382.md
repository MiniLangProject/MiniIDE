# `src/git/repository.ml`

[Home](README.md) · [Files](Files.md)

Discover a Git worktree and resolve its native repository metadata.

Package: [`git.repository`](Package-git-repository-197228483.md)

Reachable from entry: **yes**

## Imports

- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-git-repository-absolute-function-absolute-path-src-git-repository-ml-588579700"></a>
### absolute

```ml
function absolute(path)
```

Normalize a path to an absolute Windows path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Input path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L37)

<a id="function-function-git-repository-configfilevalue-function-configfilevalue-path-requestedsection-requestedkey-src-git-repository-ml-1348717078"></a>
### configFileValue

```ml
function configFileValue(path, requestedSection, requestedKey)
```

Read a simple key from one Git configuration file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Config file path. |
| `requestedSection` | `dynamic` | — | Section name without brackets. |
| `requestedKey` | `dynamic` | — | Key name. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L86)

<a id="function-function-git-repository-configvalue-function-configvalue-repo-section-key-src-git-repository-ml-1329447109"></a>
### configValue

```ml
function configValue(repo, section, key)
```

Resolve a Git setting through system, user, repository, and worktree files.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `section` | `dynamic` | — | Lowercase section name. |
| `key` | `dynamic` | — | Lowercase setting name. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L111)

<a id="extern_function-extern-function-git-repository-getfullpathnamew-extern-function-getfullpathnamew-path-as-wstr-capacity-as-u32-result-as-buffer-filepart-as-ptr-from-kernel32-dll-symbol-getfullpathnamew-returns-u32-src-git-repository-ml-741087738"></a>
### GetFullPathNameW

```ml
extern function GetFullPathNameW(path as wstr, capacity as u32, result as buffer, filePart as ptr) from "kernel32.dll" symbol "GetFullPathNameW" returns u32
```

Resolve a Windows path without invoking an external command.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |
| `capacity` | `u32` | — |  |
| `result` | `buffer` | — |  |
| `filePart` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L17)

<a id="function-function-git-repository-head-function-head-repo-src-git-repository-ml-1713472517"></a>
### head

```ml
function head(repo)
```

Return the current branch name and commit ID; detached HEAD has no branch.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L211)

<a id="function-function-git-repository-objectalgorithm-function-objectalgorithm-commondir-src-git-repository-ml-1346751963"></a>
### objectAlgorithm

```ml
function objectAlgorithm(commonDir)
```

Parse the object algorithm from repository config.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `commonDir` | `dynamic` | — | Shared Git directory. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L62)

<a id="function-function-git-repository-open-function-open-start-src-git-repository-ml-1736989631"></a>
### open

```ml
function open(start)
```

Find the enclosing Git worktree, including gitfiles and linked worktrees.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `start` | `dynamic` | — | Project folder or file inside a repository. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L141)

<a id="constant-constant-git-repository-repo-err-const-repo-err-9402-src-git-repository-ml-1632233543"></a>
### REPO_ERR

```ml
const REPO_ERR = 9402
```

Repository error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L33)

- [git.repository.Repository](Type-git-repository-repository-2127985115.md) — struct
<a id="function-function-git-repository-resolve-function-resolve-base-target-src-git-repository-ml-634158933"></a>
### resolve

```ml
function resolve(base, target)
```

Return a path relative to a base directory or preserve an absolute path.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `base` | `dynamic` | — | Base directory. |
| `target` | `dynamic` | — | Relative or absolute target. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L52)

<a id="function-function-git-repository-resolveref-function-resolveref-repo-name-src-git-repository-ml-1561145596"></a>
### resolveRef

```ml
function resolveRef(repo, name)
```

Resolve a ref from loose refs or packed-refs.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `name` | `dynamic` | — | Full ref name such as refs/heads/main. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L178)
