# `src/debug/dwarf.ml`

[Home](README.md) · [Files](Files.md)

The DWARF 2 subset emitted by MiniLang's mlc/debug_info.ml on x64.

Package: [`debug.dwarf`](Package-debug-dwarf-761062426.md)

Reachable from entry: **no**

## Imports

- `debug/session.ml` as `session` → [src/debug/session.ml](File-src-debug-session-ml-1698829509.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/ds/list.ml` as `lists` → `../MiniLangCompilerML/std/ds/list.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-debug-dwarf-check-function-check-ok-src-debug-dwarf-ml-1872316087"></a>
### _check

```ml
function _check(ok)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ok` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L31)

<a id="function-function-debug-dwarf-leb-function-leb-c-signed-src-debug-dwarf-ml-1996570268"></a>
### _leb

```ml
function _leb(c, signed)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `c` | `dynamic` | — |  |
| `signed` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L47)

<a id="function-function-debug-dwarf-routines-function-routines-image-src-debug-dwarf-ml-1342834176"></a>
### _routines

```ml
function _routines(image)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L124)

<a id="function-function-debug-dwarf-rows-function-rows-image-root-src-debug-dwarf-ml-863894840"></a>
### _rows

```ml
function _rows(image, root)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `dynamic` | — |  |
| `root` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L160)

<a id="function-function-debug-dwarf-section-function-section-image-data-name-pc-pos-size-src-debug-dwarf-ml-1014001507"></a>
### _section

```ml
function _section(image, data, name, pc, pos, size)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `pc` | `dynamic` | — |  |
| `pos` | `dynamic` | — |  |
| `size` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L65)

<a id="function-function-debug-dwarf-sections-function-sections-image-data-src-debug-dwarf-ml-1550413010"></a>
### _sections

```ml
function _sections(image, data)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `dynamic` | — |  |
| `data` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L79)

<a id="function-function-debug-dwarf-string-function-string-c-src-debug-dwarf-ml-1161705844"></a>
### _string

```ml
function _string(c)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `c` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L36)

- [debug.dwarf.Cursor](Type-debug-dwarf-cursor-825869790.md) — struct
<a id="function-function-debug-dwarf-find-function-find-rows-pc-src-debug-dwarf-ml-1540969201"></a>
### find

```ml
function find(rows, pc)
```

Find the last address not greater than the instruction pointer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `rows` | `dynamic` | — |  |
| `pc` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L112)

- [debug.dwarf.Image](Type-debug-dwarf-image-1725615865.md) — struct
<a id="function-function-debug-dwarf-load-function-load-file-root-src-debug-dwarf-ml-1398480471"></a>
### load

```ml
function load(file, root)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `root` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/debug/dwarf.ml#L197)

- [debug.dwarf.Routine](Type-debug-dwarf-routine-504662828.md) — struct
- [debug.dwarf.Row](Type-debug-dwarf-row-970594968.md) — struct
