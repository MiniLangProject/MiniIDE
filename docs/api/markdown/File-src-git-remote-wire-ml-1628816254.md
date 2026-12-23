# `src/git/remote_wire.ml`

[Home](README.md) · [Files](Files.md)

Git protocol v0 for a reviewed branch over Smart HTTPS or SSH.

Package: [`git.remote_wire`](Package-git-remote-wire-840805731.md)

Reachable from entry: **yes**

## Imports

- `remote_graph.ml` as `graph` → [src/git/remote_graph.ml](File-src-git-remote-graph-ml-424814521.md)
- `remote_http.ml` as `http` → [src/git/remote_http.ml](File-src-git-remote-http-ml-1200311369.md)
- `remote_pack.ml` as `pack` → [src/git/remote_pack.ml](File-src-git-remote-pack-ml-1573750810.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `timeline.ml` as `timeline` → [src/git/timeline.ml](File-src-git-timeline-ml-983692023.md)

## Declarations

<a id="function-function-git-remote-wire-format-function-format-repo-caps-src-git-remote-wire-ml-14301694"></a>
### _format

```ml
function _format(repo, caps)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `caps` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L67)

<a id="function-function-git-remote-wire-line-function-line-data-pos-src-git-remote-wire-ml-1943874097"></a>
### _line

```ml
function _line(data, pos)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L20)

<a id="function-function-git-remote-wire-accepted-function-accepted-data-name-src-git-remote-wire-ml-100526820"></a>
### accepted

```ml
function accepted(data, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L115)

<a id="function-function-git-remote-wire-advertised-function-advertised-repo-service-name-data-src-git-remote-wire-ml-422719337"></a>
### advertised

```ml
function advertised(repo, service, name, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `service` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L36)

<a id="function-function-git-remote-wire-checkpush-function-checkpush-repo-head-tip-action-prior-src-git-remote-wire-ml-1994263152"></a>
### checkPush

```ml
function checkPush(repo, head, tip, action, prior)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `head` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |
| `action` | `dynamic` | — |  |
| `prior` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L94)

<a id="function-function-git-remote-wire-fetched-function-fetched-repo-data-tip-prior-src-git-remote-wire-ml-707324090"></a>
### fetched

```ml
function fetched(repo, data, tip, prior)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |
| `prior` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L83)

<a id="function-function-git-remote-wire-pkt-function-pkt-line-src-git-remote-wire-ml-246256359"></a>
### pkt

```ml
function pkt(line)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L13)

<a id="function-function-git-remote-wire-transfer-function-transfer-repo-url-head-action-prior-src-git-remote-wire-ml-732212456"></a>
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


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L124)

<a id="function-function-git-remote-wire-update-function-update-repo-head-tip-caps-action-push-prior-src-git-remote-wire-ml-498631111"></a>
### update

```ml
function update(repo, head, tip, caps, action = "push", prior = "")
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `head` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |
| `caps` | `dynamic` | — |  |
| `action` | `dynamic` | <code>&#34;push&#34;</code> |  |
| `prior` | `dynamic` | <code>&#34;&#34;</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L105)

<a id="function-function-git-remote-wire-want-function-want-repo-tip-caps-prior-src-git-remote-wire-ml-1846573235"></a>
### want

```ml
function want(repo, tip, caps, prior)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — |  |
| `tip` | `dynamic` | — |  |
| `caps` | `dynamic` | — |  |
| `prior` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_wire.ml#L73)
