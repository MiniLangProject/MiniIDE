# `src/debug/native.ml`

[Home](README.md) · [Files](Files.md)

Built-in x64 source debugger for the compiler's DWARF 2 records.

Package: [`debug.native`](Package-debug-native-1203536973.md)

Reachable from entry: **no**

## Imports

- `debug/dwarf.ml` as `dw` → [src/debug/dwarf.ml](File-src-debug-dwarf-ml-79269401.md)
- `debug/session.ml` as `session` → [src/debug/session.ml](File-src-debug-session-ml-1698829509.md)
- `debug/trace.ml` as `trace` → [src/debug/trace.ml](File-src-debug-trace-ml-1882382678.md)
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-debug-native-breakpoints-function-breakpoints-state-image-src-debug-native-ml-2030596147"></a>
### _breakpoints

```ml
function _breakpoints(state, image)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `image` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L36)

<a id="function-function-debug-native-cfa-function-cfa-t-row-src-debug-native-ml-1103309177"></a>
### _cfa

```ml
function _cfa(t, row)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `t` | `dynamic` | — |  |
| `row` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L68)

<a id="function-function-debug-native-has-function-has-sites-pc-src-debug-native-ml-2128730036"></a>
### _has

```ml
function _has(sites, pc)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `sites` | `dynamic` | — |  |
| `pc` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L60)

<a id="function-function-debug-native-key-function-key-row-src-debug-native-ml-1342041575"></a>
### _key

```ml
function _key(row)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `row` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L31)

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


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L11)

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


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/native.ml#L74)
