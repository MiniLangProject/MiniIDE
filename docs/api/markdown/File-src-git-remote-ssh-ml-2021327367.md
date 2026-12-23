# `src/git/remote_ssh.ml`

[Home](README.md) · [Files](Files.md)

Native Git packet exchange through the system OpenSSH client and a verified host key.

Package: [`git.remote_ssh`](Package-git-remote-ssh-2079496612.md)

Reachable from entry: **yes**

## Imports

- `remote_ssh_pipe.ml` as `pipe` → [src/git/remote_ssh_pipe.ml](File-src-git-remote-ssh-pipe-ml-1895203288.md)
- `remote_wire.ml` as `wire` → [src/git/remote_wire.ml](File-src-git-remote-wire-ml-1628816254.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-git-remote-ssh-done-function-done-job-tip-src-git-remote-ssh-ml-764996915"></a>
### _done

```ml
function _done(job, tip)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh.ml#L86)

<a id="function-function-git-remote-ssh-valid-function-valid-part-extra-src-git-remote-ssh-ml-793196078"></a>
### _valid

```ml
function _valid(part, extra)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `part` | `dynamic` | — |  |
| `extra` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh.ml#L20)

<a id="function-function-git-remote-ssh-arguments-function-arguments-url-action-src-git-remote-ssh-ml-1359775816"></a>
### arguments

```ml
function arguments(url, action)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `url` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh.ml#L72)

<a id="function-function-git-remote-ssh-exchange-function-exchange-job-repo-head-action-prior-src-git-remote-ssh-ml-965210414"></a>
### exchange

```ml
function exchange(job, repo, head, action, prior)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |
| `repo` | `dynamic` | — |  |
| `head` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |
| `prior` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh.ml#L93)

<a id="function-function-git-remote-ssh-matches-function-matches-url-src-git-remote-ssh-ml-1004335500"></a>
### matches

```ml
function matches(url)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `url` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh.ml#L11)

<a id="function-function-git-remote-ssh-parse-function-parse-url-src-git-remote-ssh-ml-1351954408"></a>
### parse

```ml
function parse(url)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `url` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh.ml#L30)

<a id="function-function-git-remote-ssh-transfer-function-transfer-repo-url-head-action-prior-src-git-remote-ssh-ml-1646454444"></a>
### transfer

```ml
function transfer(repo, url, head, action, prior)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `url` | `dynamic` | — |  |
| `head` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |
| `prior` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh.ml#L110)
