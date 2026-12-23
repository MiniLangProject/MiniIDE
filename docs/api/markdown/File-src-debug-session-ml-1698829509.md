# `src/debug/session.ml`

[Home](README.md) · [Files](Files.md)

Debugger protocol, snapshots and process lifecycle shared by both backends.

Package: [`debug.session`](Package-debug-session-442689926.md)

Reachable from entry: **no**

## Imports

- `debug/values.ml` as `values` → [src/debug/values.ml](File-src-debug-values-ml-458686383.md)
- `platform/child.ml` as `child` → [src/platform/child.ml](File-src-platform-child-ml-513694659.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/path.ml` as `path` → `../MiniLangCompilerML/std/path.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-debug-session-clear-function-clear-state-src-debug-session-ml-325532106"></a>
### clear

```ml
function clear(state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L96)

<a id="function-function-debug-session-create-function-create-root-dir-settings-src-debug-session-ml-1972057667"></a>
### create

```ml
function create(root, dir, settings)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — |  |
| `dir` | `dynamic` | — |  |
| `settings` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L84)

<a id="extern_function-extern-function-debug-session-createdirectoryw-extern-function-createdirectoryw-name-as-wstr-attrs-as-ptr-from-kernel32-dll-returns-bool-src-debug-session-ml-479903370"></a>
### CreateDirectoryW

```ml
extern function CreateDirectoryW(name as wstr, attrs as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `wstr` | — |  |
| `attrs` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L19)

<a id="function-function-debug-session-drain-function-drain-job-src-debug-session-ml-2136468690"></a>
### drain

```ml
function drain(job)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `job` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L125)

<a id="function-function-debug-session-ensure-function-ensure-name-src-debug-session-ml-339976542"></a>
### ensure

```ml
function ensure(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L51)

<a id="function-function-debug-session-execute-function-execute-state-exe-args-monitor-src-debug-session-ml-734187027"></a>
### execute

```ml
function execute(state, exe, args, monitor)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `exe` | `dynamic` | — |  |
| `args` | `dynamic` | — |  |
| `monitor` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L134)

<a id="extern_function-extern-function-debug-session-getfileattributesw-extern-function-getfileattributesw-name-as-wstr-from-kernel32-dll-returns-u32-src-debug-session-ml-244015690"></a>
### GetFileAttributesW

```ml
extern function GetFileAttributesW(name as wstr) from "kernel32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `wstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L21)

<a id="function-function-debug-session-link-function-link-name-src-debug-session-ml-1016187506"></a>
### link

```ml
function link(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L41)

<a id="function-function-debug-session-pause-function-pause-state-job-key-file-line-fn-stack-locals-stepping-note-src-debug-session-ml-1848504998"></a>
### pause

```ml
function pause(state, job, key, file, line, fn, stack, locals, stepping, note)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `job` | `dynamic` | — |  |
| `key` | `dynamic` | — |  |
| `file` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |
| `fn` | `dynamic` | — |  |
| `stack` | `dynamic` | — |  |
| `locals` | `dynamic` | — |  |
| `stepping` | `dynamic` | — |  |
| `note` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L101)

<a id="function-function-debug-session-read-function-read-name-src-debug-session-ml-1148064454"></a>
### read

```ml
function read(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L77)

<a id="function-function-debug-session-relative-function-relative-root-name-src-debug-session-ml-707656690"></a>
### relative

```ml
function relative(root, name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `root` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L35)

<a id="function-function-debug-session-slash-function-slash-name-src-debug-session-ml-1158577268"></a>
### slash

```ml
function slash(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L30)

- [debug.session.State](Type-debug-session-state-96576413.md) — struct
<a id="function-function-debug-session-write-function-write-name-text-src-debug-session-ml-2127278927"></a>
### write

```ml
function write(name, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/session.ml#L66)
