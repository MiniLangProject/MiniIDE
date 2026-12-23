# `src/debug/snapshots.ml`

[Home](README.md) · [Files](Files.md)

Native source debugging with per-thread local snapshots from a mirrored build.

Package: [`debug.snapshots`](Package-debug-snapshots-930154087.md)

Reachable from entry: **no**

## Imports

- `debug/dwarf.ml` as `dw` → [src/debug/dwarf.ml](File-src-debug-dwarf-ml-79269401.md)
- `debug/native.ml` as `native` → [src/debug/native.ml](File-src-debug-native-ml-1120378396.md)
- `debug/session.ml` as `session` → [src/debug/session.ml](File-src-debug-session-ml-1698829509.md)
- `debug/trace.ml` as `trace` → [src/debug/trace.ml](File-src-debug-trace-ml-1882382678.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-debug-snapshots-gate-function-gate-image-src-debug-snapshots-ml-1762035144"></a>
### _gate

```ml
function _gate(image)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/snapshots.ml#L30)

<a id="function-function-debug-snapshots-stack-function-stack-image-target-row-item-src-debug-snapshots-ml-799785896"></a>
### _stack

```ml
function _stack(image, target, row, item)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `dynamic` | — |  |
| `target` | `dynamic` | — |  |
| `row` | `dynamic` | — |  |
| `item` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/snapshots.ml#L13)

<a id="function-function-debug-snapshots-run-function-run-state-output-args-src-debug-snapshots-ml-228097322"></a>
### run

```ml
function run(state, output, args)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `state` | `dynamic` | — |  |
| `output` | `dynamic` | — |  |
| `args` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/snapshots.ml#L38)
