# `src/debug/trace.ml`

[Home](README.md) · [Files](Files.md)

x64 execution breakpoints for a debuggee created by this runner. Keep execution state separately for every thread of the launched program.

Package: [`debug.trace`](Package-debug-trace-1494818047.md)

Reachable from entry: **no**

## Imports

- `debug/session.ml` as `session` → [src/debug/session.ml](File-src-debug-session-ml-1698829509.md)
- `platform/child.ml` as `child` → [src/platform/child.ml](File-src-platform-child-ml-513694659.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-debug-trace-add-function-add-t-tid-handle-src-debug-trace-ml-205492956"></a>
### _add

```ml
function _add(t, tid, handle)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `tid` | `dynamic` | — |  |
| `handle` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L31)

<a id="function-function-debug-trace-context-function-context-t-write-src-debug-trace-ml-359553640"></a>
### _context

```ml
function _context(t, write)
```

CONTEXT must be aligned on 16 bytes, unlike MiniLang byte sequences.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `write` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L181)

<a id="extern_function-extern-function-debug-trace-copyin-extern-function-copyin-dst-as-ptr-src-as-bytes-n-as-u64-from-kernel32-dll-symbol-rtlmovememory-returns-void-src-debug-trace-ml-1557379062"></a>
### _copyIn

```ml
extern function _copyIn(dst as ptr, src as bytes, n as u64) from "kernel32.dll" symbol "RtlMoveMemory" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dst` | `ptr` | — |  |
| `src` | `bytes` | — |  |
| `n` | `u64` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L171)

<a id="extern_function-extern-function-debug-trace-copyout-extern-function-copyout-dst-as-bytes-src-as-ptr-n-as-u64-from-kernel32-dll-symbol-rtlmovememory-returns-void-src-debug-trace-ml-1954747838"></a>
### _copyOut

```ml
extern function _copyOut(dst as bytes, src as ptr, n as u64) from "kernel32.dll" symbol "RtlMoveMemory" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dst` | `bytes` | — |  |
| `src` | `ptr` | — |  |
| `n` | `u64` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L173)

<a id="function-function-debug-trace-require-function-require-ok-src-debug-trace-ml-1854731233"></a>
### _require

```ml
function _require(ok)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ok` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L37)

<a id="function-function-debug-trace-select-function-select-t-tid-src-debug-trace-ml-1143309748"></a>
### _select

```ml
function _select(t, tid)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `tid` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L23)

<a id="function-function-debug-trace-wait-function-wait-t-src-debug-trace-ml-633335825"></a>
### _wait

```ml
function _wait(t)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L201)

<a id="function-function-debug-trace-close-function-close-t-src-debug-trace-ml-1436261513"></a>
### close

```ml
function close(t)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L288)

<a id="extern_function-extern-function-debug-trace-continuedebugevent-extern-function-continuedebugevent-pid-as-u32-tid-as-u32-status-as-u32-from-kernel32-dll-returns-bool-src-debug-trace-ml-1179529447"></a>
### ContinueDebugEvent

```ml
extern function ContinueDebugEvent(pid as u32, tid as u32, status as u32) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `pid` | `u32` | — |  |
| `tid` | `u32` | — |  |
| `status` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L161)

<a id="extern_function-extern-function-debug-trace-getlasterror-extern-function-getlasterror-from-kernel32-dll-returns-u32-src-debug-trace-ml-1686845381"></a>
### GetLastError

```ml
extern function GetLastError() from "kernel32.dll" returns u32
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L177)

<a id="extern_function-extern-function-debug-trace-getthreadcontext-extern-function-getthreadcontext-thread-as-ptr-context-as-ptr-from-kernel32-dll-returns-bool-src-debug-trace-ml-240750366"></a>
### GetThreadContext

```ml
extern function GetThreadContext(thread as ptr, context as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `thread` | `ptr` | — |  |
| `context` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L163)

<a id="extern_function-extern-function-debug-trace-localalloc-extern-function-localalloc-flags-as-int-size-as-u64-from-kernel32-dll-returns-ptr-src-debug-trace-ml-156162159"></a>
### LocalAlloc

```ml
extern function LocalAlloc(flags as int, size as u64) from "kernel32.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `flags` | `int` | — |  |
| `size` | `u64` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L167)

<a id="extern_function-extern-function-debug-trace-localfree-extern-function-localfree-mem-as-ptr-from-kernel32-dll-returns-ptr-src-debug-trace-ml-602212040"></a>
### LocalFree

```ml
extern function LocalFree(mem as ptr) from "kernel32.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `mem` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L169)

<a id="extern_function-extern-function-debug-trace-readprocessmemory-extern-function-readprocessmemory-process-as-ptr-address-as-ptr-data-as-bytes-size-as-u64-count-as-ptr-from-kernel32-dll-returns-bool-src-debug-trace-ml-1274756730"></a>
### ReadProcessMemory

```ml
extern function ReadProcessMemory(process as ptr, address as ptr, data as bytes, size as u64, count as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `process` | `ptr` | — |  |
| `address` | `ptr` | — |  |
| `data` | `bytes` | — |  |
| `size` | `u64` | — |  |
| `count` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L175)

<a id="function-function-debug-trace-resume-function-resume-t-sites-stepping-src-debug-trace-ml-918043585"></a>
### resume

```ml
function resume(t, sites, stepping)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `sites` | `dynamic` | — |  |
| `stepping` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L256)

<a id="function-function-debug-trace-returnpc-function-returnpc-t-address-src-debug-trace-ml-1564241763"></a>
### returnPC

```ml
function returnPC(t, address)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `address` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L279)

<a id="extern_function-extern-function-debug-trace-setthreadcontext-extern-function-setthreadcontext-thread-as-ptr-context-as-ptr-from-kernel32-dll-returns-bool-src-debug-trace-ml-2028935822"></a>
### SetThreadContext

```ml
extern function SetThreadContext(thread as ptr, context as ptr) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `thread` | `ptr` | — |  |
| `context` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L165)

<a id="function-function-debug-trace-start-function-start-state-output-args-image-src-debug-trace-ml-645232205"></a>
### start

```ml
function start(state, output, args, image)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `output` | `dynamic` | — |  |
| `args` | `dynamic` | — |  |
| `image` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L195)

- [debug.trace.Target](Type-debug-trace-target-1564971814.md) — struct
<a id="function-function-debug-trace-wait-function-wait-t-state-src-debug-trace-ml-1662708742"></a>
### wait

```ml
function wait(t, state)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `state` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L298)

<a id="extern_function-extern-function-debug-trace-waitfordebugevent-extern-function-waitfordebugevent-data-as-bytes-timeout-as-u32-from-kernel32-dll-returns-bool-src-debug-trace-ml-1072309959"></a>
### WaitForDebugEvent

```ml
extern function WaitForDebugEvent(data as bytes, timeout as u32) from "kernel32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `bytes` | — |  |
| `timeout` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/trace.ml#L159)

- [debug.trace.Worker](Type-debug-trace-worker-443236777.md) — struct
