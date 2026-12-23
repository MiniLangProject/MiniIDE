# `src/lang/lsp.ml`

[Home](README.md) · [Files](Files.md)

Full-document MiniLang JSON-RPC server. Binary pipe I/O preserves byte lengths.

Package: [`lang.lsp`](Package-lang-lsp-2065494196.md)

Reachable from entry: **no**

## Imports

- `lang/analysis.ml` as `a` → [src/lang/analysis.ml](File-src-lang-analysis-ml-314234520.md)
- `lang/queries.ml` as `q` → [src/lang/queries.ml](File-src-lang-queries-ml-673165856.md)
- `mlc/tools.ml` as `tree` → `../MiniLangCompilerML/mlc/tools.ml` — external dependency
- `std/bytes.ml` as `bin` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-lang-lsp-failure-function-failure-id-code-text-src-lang-lsp-ml-331200374"></a>
### _failure

```ml
function _failure(id, code, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `id` | `dynamic` | — |  |
| `code` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L172)

<a id="function-function-lang-lsp-lookup-function-lookup-doc-position-method-roots-src-lang-lsp-ml-441655918"></a>
### _lookup

```ml
function _lookup(doc, position, method, roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `doc` | `dynamic` | — |  |
| `position` | `dynamic` | — |  |
| `method` | `dynamic` | — |  |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L119)

<a id="function-function-lang-lsp-path-function-path-uri-src-lang-lsp-ml-1724077865"></a>
### _path

```ml
function _path(uri)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `uri` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L81)

<a id="function-function-lang-lsp-point-function-point-line-col-src-lang-lsp-ml-807952611"></a>
### _point

```ml
function _point(line, col)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — |  |
| `col` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L71)

<a id="function-function-lang-lsp-publish-function-publish-uri-doc-version-src-lang-lsp-ml-836551979"></a>
### _publish

```ml
function _publish(uri, doc, version)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `uri` | `dynamic` | — |  |
| `doc` | `dynamic` | — |  |
| `version` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L102)

<a id="function-function-lang-lsp-range-function-range-line-start-stop-src-lang-lsp-ml-1530810609"></a>
### _range

```ml
function _range(line, start, stop)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — |  |
| `start` | `dynamic` | — |  |
| `stop` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L76)

<a id="function-function-lang-lsp-read-function-read-src-lang-lsp-ml-1406220969"></a>
### _read

```ml
function _read()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L28)

<a id="function-function-lang-lsp-reply-function-reply-id-result-src-lang-lsp-ml-196122475"></a>
### _reply

```ml
function _reply(id, result)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `id` | `dynamic` | — |  |
| `result` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L177)

<a id="function-function-lang-lsp-write-function-write-text-src-lang-lsp-ml-2055155186"></a>
### _write

```ml
function _write(text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L42)

<a id="function-function-lang-lsp-create-function-create-roots-src-lang-lsp-ml-1375569804"></a>
### create

```ml
function create(roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L167)

<a id="function-function-lang-lsp-dispatch-function-dispatch-server-request-src-lang-lsp-ml-1938130787"></a>
### dispatch

```ml
function dispatch(server, request)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `server` | `dynamic` | — |  |
| `request` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L182)

<a id="extern_function-extern-function-lang-lsp-handle-extern-function-handle-id-as-u32-from-kernel32-dll-symbol-getstdhandle-returns-ptr-src-lang-lsp-ml-1348226921"></a>
### handle

```ml
extern function handle(id as u32) from "kernel32.dll" symbol "GetStdHandle" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `id` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L15)

<a id="function-function-lang-lsp-object-function-object-fields-src-lang-lsp-ml-1088314708"></a>
### object

```ml
function object(fields)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `fields` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L60)

<a id="extern_function-extern-function-lang-lsp-readpipe-extern-function-readpipe-h-as-ptr-b-as-bytes-n-as-u32-used-as-bytes-overlap-as-ptr-from-kernel32-dll-symbol-readfile-returns-bool-src-lang-lsp-ml-996747531"></a>
### readPipe

```ml
extern function readPipe(h as ptr, b as bytes, n as u32, used as bytes, overlap as ptr) from "kernel32.dll" symbol "ReadFile" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `b` | `bytes` | — |  |
| `n` | `u32` | — |  |
| `used` | `bytes` | — |  |
| `overlap` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L17)

<a id="function-function-lang-lsp-serve-function-serve-roots-src-lang-lsp-ml-929810002"></a>
### serve

```ml
function serve(roots)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `roots` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L227)

- [lang.lsp.Server](Type-lang-lsp-server-750165417.md) — struct
<a id="extern_function-extern-function-lang-lsp-writepipe-extern-function-writepipe-h-as-ptr-b-as-bytes-n-as-u32-used-as-bytes-overlap-as-ptr-from-kernel32-dll-symbol-writefile-returns-bool-src-lang-lsp-ml-1176178336"></a>
### writePipe

```ml
extern function writePipe(h as ptr, b as bytes, n as u32, used as bytes, overlap as ptr) from "kernel32.dll" symbol "WriteFile" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |
| `b` | `bytes` | — |  |
| `n` | `u32` | — |  |
| `used` | `bytes` | — |  |
| `overlap` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/lsp.ml#L19)
