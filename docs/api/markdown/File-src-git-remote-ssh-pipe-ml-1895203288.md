# `src/git/remote_ssh_pipe.ml`

[Home](README.md) · [Files](Files.md)

Binary, bounded, duplex pipes for Git over OpenSSH. SSH diagnostics must never enter a pack.

Package: [`git.remote_ssh_pipe`](Package-git-remote-ssh-pipe-585325213.md)

Reachable from entry: **yes**

## Imports

- `platform/child.ml` as `child` → [src/platform/child.ml](File-src-platform-child-ml-513694659.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/time.ml` as `clock` → `../MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-git-remote-ssh-pipe-read-function-read-job-buf-src-git-remote-ssh-pipe-ml-1969632289"></a>
### _read

```ml
function _read(job, buf)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |
| `buf` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L154)

<a id="function-function-git-remote-ssh-pipe-write-function-write-job-data-src-git-remote-ssh-pipe-ml-1797839442"></a>
### _write

```ml
function _write(job, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L118)

<a id="function-function-git-remote-ssh-pipe-close-function-close-job-src-git-remote-ssh-pipe-ml-561059766"></a>
### close

```ml
function close(job)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L217)

<a id="extern_function-extern-function-git-remote-ssh-pipe-createfilew-extern-function-createfilew-path-as-wstr-access-as-u32-share-as-u32-sa-as-bytes-disposition-as-u32-flags-as-u32-template-as-ptr-from-kernel32-dll-returns-ptr-src-git-remote-ssh-pipe-ml-760547846"></a>
### CreateFileW

```ml
extern function CreateFileW(path as wstr, access as u32, share as u32, sa as bytes, disposition as u32, flags as u32, template as ptr) from "kernel32.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |
| `access` | `u32` | — |  |
| `share` | `u32` | — |  |
| `sa` | `bytes` | — |  |
| `disposition` | `u32` | — |  |
| `flags` | `u32` | — |  |
| `template` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L49)

<a id="extern_function-extern-function-git-remote-ssh-pipe-getsystemdirectoryw-extern-function-getsystemdirectoryw-buf-as-bytes-n-as-u32-from-kernel32-dll-returns-u32-src-git-remote-ssh-pipe-ml-622345821"></a>
### GetSystemDirectoryW

```ml
extern function GetSystemDirectoryW(buf as bytes, n as u32) from "kernel32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `buf` | `bytes` | — |  |
| `n` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L53)

<a id="function-function-git-remote-ssh-pipe-receive-function-receive-job-advertisement-src-git-remote-ssh-pipe-ml-575061329"></a>
### receive

```ml
function receive(job, advertisement)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |
| `advertisement` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L169)

<a id="function-function-git-remote-ssh-pipe-send-function-send-job-payload-src-git-remote-ssh-pipe-ml-1385465360"></a>
### send

```ml
function send(job, payload)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |
| `payload` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L129)

<a id="extern_function-extern-function-git-remote-ssh-pipe-setnamedpipehandlestate-extern-function-setnamedpipehandlestate-h-as-ptr-mode-as-bytes-count-as-ptr-timeout-as-ptr-from-kernel32-dll-returns-bool-src-git-remote-ssh-pipe-ml-401605187"></a>
### SetNamedPipeHandleState

```ml
extern function SetNamedPipeHandleState(h as ptr, mode as bytes, count as ptr, timeout as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `mode` | `bytes` | — |  |
| `count` | `ptr` | — |  |
| `timeout` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L51)

<a id="function-function-git-remote-ssh-pipe-start-function-start-exe-args-src-git-remote-ssh-pipe-ml-1648665080"></a>
### start

```ml
function start(exe, args)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `exe` | `dynamic` | — |  |
| `args` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L64)

<a id="function-function-git-remote-ssh-pipe-systemdir-function-systemdir-src-git-remote-ssh-pipe-ml-661641743"></a>
### systemDir

```ml
function systemDir()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_ssh_pipe.ml#L56)
