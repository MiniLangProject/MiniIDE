# `src/debug/probe.ml`

[Home](README.md) · [Files](Files.md)

Embedded debuggee runtime. Inject only statically known public fields.

Package: [`debug.probe`](Package-debug-probe-1131379724.md)

Reachable from entry: **no**

## Imports

- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-debug-probe-readers-function-readers-layouts-src-debug-probe-ml-1037226190"></a>
### _readers

```ml
function _readers(layouts)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `layouts` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/probe.ml#L8)

<a id="function-function-debug-probe-source-function-source-dir-layouts-snapshots-false-src-debug-probe-ml-1647978434"></a>
### source

```ml
function source(dir, layouts, snapshots = false)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dir` | `dynamic` | — |  |
| `layouts` | `dynamic` | — |  |
| `snapshots` | `dynamic` | <code>false</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/probe.ml#L28)
