# `src/platform/child.ml`

[Home](README.md) · [Files](Files.md)

Interactive processes for the terminal and debug adapter. No intermediate files.

Package: [`platform.child`](Package-platform-child-7230434.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-platform-child-quote-function-quote-arg-src-platform-child-ml-938914267"></a>
### _quote

```ml
function _quote(arg)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L121)

<a id="function-function-platform-child-start-function-start-dir-exe-args-sharedgroup-debugchild-false-src-platform-child-ml-1404433126"></a>
### _start

```ml
function _start(dir, exe, args, sharedGroup, debugChild = false)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dir` | `dynamic` | — |  |
| `exe` | `dynamic` | — |  |
| `args` | `dynamic` | — |  |
| `sharedGroup` | `dynamic` | — |  |
| `debugChild` | `dynamic` | <code>false</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L139)

<a id="extern_function-extern-function-platform-child-assignprocesstojobobject-extern-function-assignprocesstojobobject-job-as-ptr-process-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-1111082085"></a>
### AssignProcessToJobObject

```ml
extern function AssignProcessToJobObject(job as ptr, process as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `ptr` | — |  |
| `process` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L100)

<a id="function-function-platform-child-close-function-close-job-src-platform-child-ml-1509066138"></a>
### close

```ml
function close(job)
```

Stop remaining descendants and release the owned resources.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — | Process and channel handles. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L267)

<a id="extern_function-extern-function-platform-child-closehandle-extern-function-closehandle-h-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-423470275"></a>
### CloseHandle

```ml
extern function CloseHandle(h as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L108)

<a id="extern_function-extern-function-platform-child-createjobobjectw-extern-function-createjobobjectw-attr-as-ptr-name-as-ptr-from-kernel32-dll-returns-ptr-src-platform-child-ml-1927894545"></a>
### CreateJobObjectW

```ml
extern function CreateJobObjectW(attr as ptr, name as ptr) from "kernel32.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `attr` | `ptr` | — |  |
| `name` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L96)

<a id="extern_function-extern-function-platform-child-createpipe-extern-function-createpipe-reader-as-bytes-writer-as-bytes-sa-as-bytes-size-as-int-from-kernel32-dll-returns-bool-src-platform-child-ml-492047658"></a>
### CreatePipe

```ml
extern function CreatePipe(reader as bytes, writer as bytes, sa as bytes, size as int) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `bytes` | — |  |
| `writer` | `bytes` | — |  |
| `sa` | `bytes` | — |  |
| `size` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L92)

<a id="extern_function-extern-function-platform-child-createprocessw-extern-function-createprocessw-app-as-ptr-command-as-wstr-pa-as-ptr-ta-as-ptr-inherit-as-bool-flags-as-int-env-as-ptr-cwd-as-wstr-si-as-bytes-pi-as-bytes-from-kernel32-dll-returns-bool-src-platform-child-ml-1965547944"></a>
### CreateProcessW

```ml
extern function CreateProcessW(app as ptr, command as wstr, pa as ptr, ta as ptr, inherit as bool, flags as int, env as ptr, cwd as wstr, si as bytes, pi as bytes) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `ptr` | — |  |
| `command` | `wstr` | — |  |
| `pa` | `ptr` | — |  |
| `ta` | `ptr` | — |  |
| `inherit` | `bool` | — |  |
| `flags` | `int` | — |  |
| `env` | `ptr` | — |  |
| `cwd` | `wstr` | — |  |
| `si` | `bytes` | — |  |
| `pi` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L102)

<a id="extern_function-extern-function-platform-child-getexitcodeprocess-extern-function-getexitcodeprocess-h-as-ptr-code-as-bytes-from-kernel32-dll-returns-bool-src-platform-child-ml-1718439737"></a>
### GetExitCodeProcess

```ml
extern function GetExitCodeProcess(h as ptr, code as bytes) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `code` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L110)

- [platform.child.Job](Type-platform-child-job-1677071687.md) — struct
<a id="extern_function-extern-function-platform-child-peeknamedpipe-extern-function-peeknamedpipe-h-as-ptr-data-as-ptr-size-as-int-got-as-ptr-available-as-bytes-left-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-612928302"></a>
### PeekNamedPipe

```ml
extern function PeekNamedPipe(h as ptr, data as ptr, size as int, got as ptr, available as bytes, left as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `data` | `ptr` | — |  |
| `size` | `int` | — |  |
| `got` | `ptr` | — |  |
| `available` | `bytes` | — |  |
| `left` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L114)

<a id="function-function-platform-child-read-function-read-job-src-platform-child-ml-295541014"></a>
### read

```ml
function read(job)
```

Drain one available output chunk, carrying incomplete UTF-8 sequences forward.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — | Process and channel handles. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L232)

<a id="extern_function-extern-function-platform-child-readfile-extern-function-readfile-h-as-ptr-data-as-bytes-size-as-int-got-as-bytes-overlapped-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-297463285"></a>
### ReadFile

```ml
extern function ReadFile(h as ptr, data as bytes, size as int, got as bytes, overlapped as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `data` | `bytes` | — |  |
| `size` | `int` | — |  |
| `got` | `bytes` | — |  |
| `overlapped` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L116)

<a id="extern_function-extern-function-platform-child-resumethread-extern-function-resumethread-thread-as-ptr-from-kernel32-dll-returns-u32-src-platform-child-ml-1757839099"></a>
### ResumeThread

```ml
extern function ResumeThread(thread as ptr) from "kernel32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `thread` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L104)

<a id="extern_function-extern-function-platform-child-sethandleinformation-extern-function-sethandleinformation-h-as-ptr-mask-as-int-flags-as-int-from-kernel32-dll-returns-bool-src-platform-child-ml-1419534688"></a>
### SetHandleInformation

```ml
extern function SetHandleInformation(h as ptr, mask as int, flags as int) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `mask` | `int` | — |  |
| `flags` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L94)

<a id="extern_function-extern-function-platform-child-setinformationjobobject-extern-function-setinformationjobobject-h-as-ptr-kind-as-int-info-as-bytes-size-as-int-from-kernel32-dll-returns-bool-src-platform-child-ml-1850972729"></a>
### SetInformationJobObject

```ml
extern function SetInformationJobObject(h as ptr, kind as int, info as bytes, size as int) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `kind` | `int` | — |  |
| `info` | `bytes` | — |  |
| `size` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L98)

<a id="function-function-platform-child-start-function-start-cwd-executable-args-sharedgroup-false-src-platform-child-ml-197790808"></a>
### start

```ml
function start(cwd, executable, args, sharedGroup = false)
```

Start a process without shell interpolation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `cwd` | `dynamic` | — | Working directory. |
| `executable` | `dynamic` | — | Native executable name or path. |
| `args` | `dynamic` | — | String argument vector excluding the executable. |
| `sharedGroup` | `dynamic` | <code>false</code> | Keep the caller’s Linux process group for nested build jobs. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L194)

<a id="function-function-platform-child-status-function-status-job-src-platform-child-ml-1720025638"></a>
### status

```ml
function status(job)
```

Query the exit code without blocking, returning -1 while running.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — | Process and channel handles. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L200)

<a id="extern_function-extern-function-platform-child-terminateprocess-extern-function-terminateprocess-process-as-ptr-code-as-int-from-kernel32-dll-returns-bool-src-platform-child-ml-941862490"></a>
### TerminateProcess

```ml
extern function TerminateProcess(process as ptr, code as int) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `process` | `ptr` | — |  |
| `code` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L106)

<a id="extern_function-extern-function-platform-child-waitforsingleobject-extern-function-waitforsingleobject-h-as-ptr-timeout-as-int-from-kernel32-dll-returns-u32-src-platform-child-ml-1227765375"></a>
### WaitForSingleObject

```ml
extern function WaitForSingleObject(h as ptr, timeout as int) from "kernel32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `timeout` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L112)

<a id="function-function-platform-child-write-function-write-job-text-src-platform-child-ml-2013436289"></a>
### write

```ml
function write(job, text)
```

Submit input to a running process. Callers supply any line terminators.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — | Process and channel handles. |
| `text` | `dynamic` | — | UTF-8 input to transmit. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L219)

<a id="extern_function-extern-function-platform-child-writefile-extern-function-writefile-h-as-ptr-data-as-bytes-size-as-int-sent-as-bytes-overlapped-as-ptr-from-kernel32-dll-returns-bool-src-platform-child-ml-215804881"></a>
### WriteFile

```ml
extern function WriteFile(h as ptr, data as bytes, size as int, sent as bytes, overlapped as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `data` | `bytes` | — |  |
| `size` | `int` | — |  |
| `sent` | `bytes` | — |  |
| `overlapped` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/child.ml#L118)
