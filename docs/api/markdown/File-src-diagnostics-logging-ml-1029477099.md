# `src/diagnostics/logging.ml`

[Home](README.md) · [Files](Files.md)

Persistent, bounded diagnostic logging for MiniIDE.

Package: [`diagnostics.logging`](Package-diagnostics-logging-23998356.md)

Reachable from entry: **yes**

## Imports

- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-diagnostics-logging-append-function-append-logpath-level-component-message-src-diagnostics-logging-ml-408517082"></a>
### append

```ml
function append(logPath, level, component, message)
```

Append a structured record; logging failures never terminate the IDE.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `logPath` | `dynamic` | — | Absolute diagnostic log path. |
| `level` | `dynamic` | — | INFO, WARN, or ERROR. |
| `component` | `dynamic` | — | Subsystem or operation. |
| `message` | `dynamic` | — | Short event description without secrets or source text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L81)

<a id="extern_function-extern-function-diagnostics-logging-closehandle-extern-function-closehandle-handle-as-ptr-from-kernel32-dll-returns-bool-src-diagnostics-logging-ml-1162645111"></a>
### CloseHandle

```ml
extern function CloseHandle(handle as ptr) from "kernel32.dll" returns bool
```

Close the diagnostic file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L29)

<a id="function-function-diagnostics-logging-configure-function-configure-root-src-diagnostics-logging-ml-1200871081"></a>
### configure

```ml
function configure(root)
```

Select the current project's build/miniide.log file.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — | Project root, or the current directory on startup. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L39)

<a id="extern_function-extern-function-diagnostics-logging-createdirectoryw-extern-function-createdirectoryw-path-as-wstr-security-as-ptr-from-kernel32-dll-returns-bool-src-diagnostics-logging-ml-1419688692"></a>
### CreateDirectoryW

```ml
extern function CreateDirectoryW(path as wstr, security as ptr) from "kernel32.dll" returns bool
```

Create a log directory without depending on the project build system.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |
| `security` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L17)

<a id="extern_function-extern-function-diagnostics-logging-createfilew-extern-function-createfilew-path-as-wstr-access-as-u32-share-as-u32-security-as-ptr-creation-as-u32-flags-as-u32-template-as-ptr-from-kernel32-dll-returns-ptr-src-diagnostics-logging-ml-865493933"></a>
### CreateFileW

```ml
extern function CreateFileW(path as wstr, access as u32, share as u32, security as ptr, creation as u32, flags as u32, template as ptr) from "kernel32.dll" returns ptr
```

Open the append-only diagnostic log.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — |  |
| `access` | `u32` | — |  |
| `share` | `u32` | — |  |
| `security` | `ptr` | — |  |
| `creation` | `u32` | — |  |
| `flags` | `u32` | — |  |
| `template` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L20)

<a id="function-function-diagnostics-logging-errortext-function-errortext-err-src-diagnostics-logging-ml-486949404"></a>
### errorText

```ml
function errorText(err)
```

Describe an error with the MiniLang source location when available.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `err` | `dynamic` | — | Caught MiniLang error value. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L106)

<a id="extern_function-extern-function-diagnostics-logging-flushfilebuffers-extern-function-flushfilebuffers-handle-as-ptr-from-kernel32-dll-returns-bool-src-diagnostics-logging-ml-1146527965"></a>
### FlushFileBuffers

```ml
extern function FlushFileBuffers(handle as ptr) from "kernel32.dll" returns bool
```

Flush a diagnostic record before returning.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L26)

<a id="constant-constant-diagnostics-logging-max-log-bytes-const-max-log-bytes-2097152-src-diagnostics-logging-ml-703166598"></a>
### MAX_LOG_BYTES

```ml
const MAX_LOG_BYTES = 2097152
```

Maximum size of the active log before one backup is made.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L33)

<a id="function-function-diagnostics-logging-oneline-function-oneline-value-src-diagnostics-logging-ml-1571982460"></a>
### oneLine

```ml
function oneLine(value)
```

Replace control characters so every event occupies one physical line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | Event text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L60)

<a id="function-function-diagnostics-logging-recent-function-recent-logpath-src-diagnostics-logging-ml-805556212"></a>
### recent

```ml
function recent(logPath)
```

Read the newest diagnostic records for the Log panel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `logPath` | `dynamic` | — | Absolute diagnostic log path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L117)

<a id="function-function-diagnostics-logging-timestamp-function-timestamp-src-diagnostics-logging-ml-664808237"></a>
### timestamp

```ml
function timestamp()
```

Return the current local wall-clock timestamp.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L68)

<a id="constant-constant-diagnostics-logging-view-chars-const-view-chars-100000-src-diagnostics-logging-ml-1551274323"></a>
### VIEW_CHARS

```ml
const VIEW_CHARS = 100000
```

Maximum number of characters read into the Log panel.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L35)

<a id="extern_function-extern-function-diagnostics-logging-writefile-extern-function-writefile-handle-as-ptr-input-as-bytes-count-as-u32-actual-as-bytes-overlapped-as-ptr-from-kernel32-dll-returns-bool-src-diagnostics-logging-ml-660713520"></a>
### WriteFile

```ml
extern function WriteFile(handle as ptr, input as bytes, count as u32, actual as bytes, overlapped as ptr) from "kernel32.dll" returns bool
```

Append one UTF-8 record.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `input` | `bytes` | — |  |
| `count` | `u32` | — |  |
| `actual` | `bytes` | — |  |
| `overlapped` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/diagnostics/logging.ml#L23)
