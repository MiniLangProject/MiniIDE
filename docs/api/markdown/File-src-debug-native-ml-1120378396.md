# `src/debug/native.ml`

[Home](README.md) · [Files](Files.md)

Built-in x64 source debugger for the compiler's DWARF 2 records.

Package: [`debug.native`](Package-debug-native-1203536973.md)

Reachable from entry: **no**

## Imports

- `debug/dwarf.ml` as `dw` → [src/debug/dwarf.ml](File-src-debug-dwarf-ml-79269401.md)
- `debug/session.ml` as `session` → [src/debug/session.ml](File-src-debug-session-ml-1698829509.md)
- `debug/trace.ml` as `trace` → [src/debug/trace.ml](File-src-debug-trace-ml-1882382678.md)
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-debug-native-breakpoints-function-breakpoints-state-image-prior-src-debug-native-ml-1303012473"></a>
### _breakpoints

```ml
function _breakpoints(state, image, prior)
```

Every DWARF row is a location, even when the compiler unrolls a loop or emits several statements for the same source line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `image` | `dynamic` | — |  |
| `prior` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L44)

<a id="function-function-debug-native-cfa-function-cfa-t-row-src-debug-native-ml-1103309177"></a>
### _cfa

```ml
function _cfa(t, row)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `row` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L81)

<a id="function-function-debug-native-external-function-external-t-image-plan-src-debug-native-ml-1724705231"></a>
### _external

```ml
function _external(t, image, plan)
```

Skip time in the runtime and system libraries when every function with requested breakpoints can be covered along with the caller return address.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `image` | `dynamic` | — |  |
| `plan` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L89)

<a id="function-function-debug-native-has-function-has-sites-pc-src-debug-native-ml-2128730036"></a>
### _has

```ml
function _has(sites, pc)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sites` | `dynamic` | — |  |
| `pc` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L73)

<a id="function-function-debug-native-key-function-key-row-src-debug-native-ml-1342041575"></a>
### _key

```ml
function _key(row)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `row` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L32)

<a id="function-function-debug-native-resume-function-resume-t-plan-stepping-src-debug-native-ml-989237456"></a>
### _resume

```ml
function _resume(t, plan, stepping)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `plan` | `dynamic` | — |  |
| `stepping` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L103)

<a id="function-function-debug-native-stack-function-stack-image-t-row-src-debug-native-ml-1301177376"></a>
### _stack

```ml
function _stack(image, t, row)
```

Walk caller return addresses via the compiler's canonical frame offsets.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `dynamic` | — |  |
| `t` | `dynamic` | — |  |
| `row` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L12)

- [debug.native.Plan](Type-debug-native-plan-1593544294.md) — struct
<a id="function-function-debug-native-run-function-run-state-output-args-src-debug-native-ml-111146706"></a>
### run

```ml
function run(state, output, args)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `output` | `dynamic` | — |  |
| `args` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L114)
