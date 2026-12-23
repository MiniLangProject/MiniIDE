# `src/git/atomic.ml`

[Home](README.md) · [Files](Files.md)

Durable Windows file publication for the native MiniLang Git engine.

Package: [`git.atomic`](Package-git-atomic-788717866.md)

Reachable from entry: **yes**

## Imports

- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency

## Declarations

<a id="constant-constant-git-atomic-atomic-err-const-atomic-err-9409-src-git-atomic-ml-2129546040"></a>
### ATOMIC_ERR

```ml
const ATOMIC_ERR = 9409
```

File operation error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L40)

<a id="extern_function-extern-function-git-atomic-closehandle-extern-function-closehandle-handle-as-ptr-from-kernel32-dll-returns-bool-src-git-atomic-ml-1577758793"></a>
### CloseHandle

```ml
extern function CloseHandle(handle as ptr) from "kernel32.dll" returns bool
```

Close a file handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L30)

<a id="extern_function-extern-function-git-atomic-createdirectoryw-extern-function-createdirectoryw-path-as-wstr-security-as-ptr-from-kernel32-dll-returns-bool-src-git-atomic-ml-655646096"></a>
### CreateDirectoryW

```ml
extern function CreateDirectoryW(path as wstr, security as ptr) from "kernel32.dll" returns bool
```

Create a Git object subdirectory.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |
| `security` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L36)

<a id="extern_function-extern-function-git-atomic-createfilew-extern-function-createfilew-path-as-wstr-access-as-u32-share-as-u32-security-as-ptr-creation-as-u32-flags-as-u32-template-as-ptr-from-kernel32-dll-returns-ptr-src-git-atomic-ml-550258411"></a>
### CreateFileW

```ml
extern function CreateFileW(path as wstr, access as u32, share as u32, security as ptr, creation as u32, flags as u32, template as ptr) from "kernel32.dll" returns ptr
```

Open a new lock or temporary file exclusively.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |
| `access` | `u32` | — |  |
| `share` | `u32` | — |  |
| `security` | `ptr` | — |  |
| `creation` | `u32` | — |  |
| `flags` | `u32` | — |  |
| `template` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L21)

<a id="function-function-git-atomic-ensuredirectory-function-ensuredirectory-path-src-git-atomic-ml-942725618"></a>
### ensureDirectory

```ml
function ensureDirectory(path)
```

Ensure a two-character Git loose-object directory exists.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Absolute directory path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L105)

<a id="function-function-git-atomic-finish-function-finish-handle-data-src-git-atomic-ml-382337375"></a>
### finish

```ml
function finish(handle, data)
```

Write, flush, and close a reserved file handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — | Reserved Windows file handle. |
| `data` | `dynamic` | — | Complete file bytes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L58)

<a id="extern_function-extern-function-git-atomic-flushfilebuffers-extern-function-flushfilebuffers-handle-as-ptr-from-kernel32-dll-returns-bool-src-git-atomic-ml-1970424123"></a>
### FlushFileBuffers

```ml
extern function FlushFileBuffers(handle as ptr) from "kernel32.dll" returns bool
```

Persist written bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L27)

<a id="extern_function-extern-function-git-atomic-movefileexw-extern-function-movefileexw-source-as-wstr-destination-as-wstr-flags-as-u32-from-kernel32-dll-returns-bool-src-git-atomic-ml-18368985"></a>
### MoveFileExW

```ml
extern function MoveFileExW(source as wstr, destination as wstr, flags as u32) from "kernel32.dll" returns bool
```

Publish a lock file through an atomic rename.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `source` | `wstr` | — |  |
| `destination` | `wstr` | — |  |
| `flags` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L33)

<a id="function-function-git-atomic-publish-function-publish-source-destination-replaceexisting-src-git-atomic-ml-1430609367"></a>
### publish

```ml
function publish(source, destination, replaceExisting)
```

Publish a flushed temporary file, optionally replacing the destination.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `source` | `dynamic` | — | Lock or temporary file. |
| `destination` | `dynamic` | — | Final path. |
| `replaceExisting` | `dynamic` | — | Whether an existing destination may be replaced. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L90)

<a id="function-function-git-atomic-reserve-function-reserve-path-src-git-atomic-ml-1998354864"></a>
### reserve

```ml
function reserve(path)
```

Reserve a new durable lock or temporary file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Absolute path that must not exist yet. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L44)

<a id="extern_function-extern-function-git-atomic-writefile-extern-function-writefile-handle-as-ptr-input-as-ptr-count-as-u32-actual-as-bytes-overlapped-as-ptr-from-kernel32-dll-returns-bool-src-git-atomic-ml-487075193"></a>
### WriteFile

```ml
extern function WriteFile(handle as ptr, input as ptr, count as u32, actual as bytes, overlapped as ptr) from "kernel32.dll" returns bool
```

Write a byte range to a file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `input` | `ptr` | — |  |
| `count` | `u32` | — |  |
| `actual` | `bytes` | — |  |
| `overlapped` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/atomic.ml#L24)
