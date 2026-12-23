# `src/git/remote.ml`

[Home](README.md) · [Files](Files.md)

Fetch, ordinary push and explicit force-with-lease for the current branch.

Package: [`git.remote`](Package-git-remote-237022669.md)

Reachable from entry: **yes**

## Imports

- `branches.ml` as `branches` → [src/git/branches.ml](File-src-git-branches-ml-411523570.md)
- `commit.ml` as `commit` → [src/git/commit.ml](File-src-git-commit-ml-443927633.md)
- `remote_graph.ml` as `graph` → [src/git/remote_graph.ml](File-src-git-remote-graph-ml-424814521.md)
- `remote_http.ml` as `http` → [src/git/remote_http.ml](File-src-git-remote-http-ml-1200311369.md)
- `remote_ssh.ml` as `ssh` → [src/git/remote_ssh.ml](File-src-git-remote-ssh-ml-2021327367.md)
- `remote_wire.ml` as `wire` → [src/git/remote_wire.ml](File-src-git-remote-wire-ml-1628816254.md)
- `repository.ml` as `repository` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `timeline.ml` as `timeline` → [src/git/timeline.ml](File-src-git-timeline-ml-983692023.md)
- `transaction.ml` as `tx` → [src/git/transaction.ml](File-src-git-transaction-ml-86729804.md)

## Declarations

<a id="function-function-git-remote-address-function-address-repo-action-src-git-remote-ml-348043191"></a>
### _address

```ml
function _address(repo, action)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L18)

<a id="function-function-git-remote-display-function-display-head-url-action-prior-src-git-remote-ml-1923830848"></a>
### _display

```ml
function _display(head, url, action, prior)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `head` | `dynamic` | — |  |
| `url` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |
| `prior` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L61)

<a id="function-function-git-remote-head-function-head-repo-src-git-remote-ml-1192846711"></a>
### _head

```ml
function _head(repo)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L53)

<a id="function-function-git-remote-local-function-local-path-action-src-git-remote-ml-2050587470"></a>
### _local

```ml
function _local(path, action)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L83)

<a id="function-function-git-remote-publish-function-publish-repo-name-old-tip-src-git-remote-ml-729076414"></a>
### _publish

```ml
function _publish(repo, name, old, tip)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `old` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L120)

<a id="function-function-git-remote-ref-function-ref-repo-name-src-git-remote-ml-2124580620"></a>
### _ref

```ml
function _ref(repo, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L111)

<a id="function-function-git-remote-transfer-function-transfer-repo-url-head-action-prior-src-git-remote-ml-169364856"></a>
### _transfer

```ml
function _transfer(repo, url, head, action, prior)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `url` | `dynamic` | — |  |
| `head` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |
| `prior` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L127)

<a id="function-function-git-remote-destination-function-destination-repo-action-src-git-remote-ml-2053358639"></a>
### destination

```ml
function destination(repo, action)
```

Describe the origin destination for a user confirmation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open source repository. |
| `action` | `dynamic` | — | Fetch, push, or force with a lease. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L75)

<a id="function-function-git-remote-sync-function-sync-repo-action-confirmed-src-git-remote-ml-94370617"></a>
### sync

```ml
function sync(repo, action, confirmed = "")
```

Fetch or push the current branch, retaining the local checkout and index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open worktree repository. |
| `action` | `dynamic` | — | Fetch, push, or force with a lease. |
| `confirmed` | `dynamic` | <code>&#34;&#34;</code> | Reviewed destination from the confirmation dialog for pushes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote.ml#L150)
