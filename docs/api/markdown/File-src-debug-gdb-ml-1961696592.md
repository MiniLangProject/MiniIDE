# `src/debug/gdb.ml`

[Home](README.md) · [Files](Files.md)

Native GDB/MI2 session over the same duplex child channels as the terminal.

Package: [`debug.gdb`](Package-debug-gdb-1287369305.md)

Reachable from entry: **no**

## Imports

- `debug/session.ml` as `session` → [src/debug/session.ml](File-src-debug-session-ml-1698829509.md)
- `debug/values.ml` as `values` → [src/debug/values.ml](File-src-debug-values-ml-458686383.md)
- `platform/child.ml` as `child` → [src/platform/child.ml](File-src-platform-child-ml-513694659.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-debug-gdb-exitcode-function-exitcode-code-src-debug-gdb-ml-1711514270"></a>
### _exitCode

```ml
function _exitCode(code)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `code` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L156)

<a id="function-function-debug-gdb-field-function-field-text-key-src-debug-gdb-ml-1943111599"></a>
### _field

```ml
function _field(text, key)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `key` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L57)

<a id="function-function-debug-gdb-frames-function-frames-state-text-src-debug-gdb-ml-1645224517"></a>
### _frames

```ml
function _frames(state, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L102)

<a id="function-function-debug-gdb-line-function-line-mi-src-debug-gdb-ml-627671179"></a>
### _line

```ml
function _line(mi)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mi` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L18)

<a id="function-function-debug-gdb-request-function-request-mi-command-src-debug-gdb-ml-2022022278"></a>
### _request

```ml
function _request(mi, command)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mi` | `dynamic` | — |  |
| `command` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L43)

<a id="function-function-debug-gdb-require-function-require-mi-command-src-debug-gdb-ml-1404191934"></a>
### _require

```ml
function _require(mi, command)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mi` | `dynamic` | — |  |
| `command` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L80)

<a id="function-function-debug-gdb-shutdown-function-shutdown-job-src-debug-gdb-ml-1799762440"></a>
### _shutdown

```ml
function _shutdown(job)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L170)

<a id="function-function-debug-gdb-sync-function-sync-mi-state-src-debug-gdb-ml-754789690"></a>
### _sync

```ml
function _sync(mi, state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mi` | `dynamic` | — |  |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L123)

<a id="function-function-debug-gdb-locals-function-locals-text-src-debug-gdb-ml-875918316"></a>
### locals

```ml
function locals(text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L87)

- [debug.gdb.Mi](Type-debug-gdb-mi-739841395.md) — struct
<a id="function-function-debug-gdb-run-function-run-state-exe-output-args-src-debug-gdb-ml-1865235970"></a>
### run

```ml
function run(state, exe, output, args)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `exe` | `dynamic` | — |  |
| `output` | `dynamic` | — |  |
| `args` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/gdb.ml#L182)
