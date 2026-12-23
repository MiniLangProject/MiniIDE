# `src/platform/rich_ranges.ml`

[Home](README.md) · [Files](Files.md)

Windows x64 Text Object Model adapter for MiniGui RichTextBox. Formatting an independent range avoids moving the caret for every token.

Package: [`platform.rich_ranges`](Package-platform-rich-ranges-965605877.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency

## Declarations

<a id="function-function-platform-rich-ranges-call-function-call-batch-obj-slot-n-x-0-y-0-z-0-src-platform-rich-ranges-ml-815026690"></a>
### _call

```ml
function _call(batch, obj, slot, n, x = 0, y = 0, z = 0)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `batch` | `dynamic` | — |  |
| `obj` | `dynamic` | — |  |
| `slot` | `dynamic` | — |  |
| `n` | `dynamic` | — |  |
| `x` | `dynamic` | <code>0</code> |  |
| `y` | `dynamic` | <code>0</code> |  |
| `z` | `dynamic` | <code>0</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L31)

- [platform.rich_ranges.Batch](Type-platform-rich-ranges-batch-1956185255.md) — struct
<a id="function-function-platform-rich-ranges-beginpaint-function-beginpaint-hwnd-src-platform-rich-ranges-ml-1729374150"></a>
### beginPaint

```ml
function beginPaint(hwnd)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L43)

<a id="extern_function-extern-function-platform-rich-ranges-dispcallfunc-extern-function-dispcallfunc-instance-as-ptr-offset-as-u64-convention-as-u32-returntype-as-u32-count-as-u32-types-as-bytes-arguments-as-bytes-result-as-bytes-from-oleaut32-dll-returns-i32-src-platform-rich-ranges-ml-643427016"></a>
### DispCallFunc

```ml
extern function DispCallFunc(instance as ptr, offset as u64, convention as u32, returnType as u32, count as u32, types as bytes, arguments as bytes, result as bytes) from "oleaut32.dll" returns i32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `instance` | `ptr` | — |  |
| `offset` | `u64` | — |  |
| `convention` | `u32` | — |  |
| `returnType` | `u32` | — |  |
| `count` | `u32` | — |  |
| `types` | `bytes` | — |  |
| `arguments` | `bytes` | — |  |
| `result` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L10)

<a id="extern_function-extern-function-platform-rich-ranges-document-ole-extern-function-document-ole-hwnd-as-ptr-msg-as-u32-wp-as-int-outbuf-as-bytes-from-user32-dll-symbol-sendmessagew-returns-int-src-platform-rich-ranges-ml-807743870"></a>
### document_ole

```ml
extern function document_ole(hwnd as ptr, msg as u32, wp as int, outbuf as bytes) from "user32.dll" symbol "SendMessageW" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `msg` | `u32` | — |  |
| `wp` | `int` | — |  |
| `outbuf` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L8)

<a id="function-function-platform-rich-ranges-finish-function-finish-batch-src-platform-rich-ranges-ml-1628472701"></a>
### finish

```ml
function finish(batch)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `batch` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L79)

<a id="constant-constant-platform-rich-ranges-freeze-const-freeze-18-src-platform-rich-ranges-ml-2073333057"></a>
### FREEZE

```ml
const FREEZE = 18
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L20)

<a id="constant-constant-platform-rich-ranges-get-font-const-get-font-18-src-platform-rich-ranges-ml-824120155"></a>
### GET_FONT

```ml
const GET_FONT = 18
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L24)

<a id="function-function-platform-rich-ranges-paint-function-paint-batch-start-stop-color-src-platform-rich-ranges-ml-1022106880"></a>
### paint

```ml
function paint(batch, start, stop, color)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `batch` | `dynamic` | — |  |
| `start` | `dynamic` | — |  |
| `stop` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L69)

<a id="constant-constant-platform-rich-ranges-range-const-range-24-src-platform-rich-ranges-ml-581371414"></a>
### RANGE

```ml
const RANGE = 24
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L23)

<a id="constant-constant-platform-rich-ranges-release-const-release-2-src-platform-rich-ranges-ml-1086405920"></a>
### RELEASE

```ml
const RELEASE = 2
```

TOM.h, ITextDocument, ITextRange and ITextFont vtable positions. All used methods return a 32-bit result and take only pointers or LONGs.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L19)

<a id="constant-constant-platform-rich-ranges-set-color-const-set-color-25-src-platform-rich-ranges-ml-1175909833"></a>
### SET_COLOR

```ml
const SET_COLOR = 25
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L26)

<a id="constant-constant-platform-rich-ranges-set-range-const-set-range-28-src-platform-rich-ranges-ml-1747370054"></a>
### SET_RANGE

```ml
const SET_RANGE = 28
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L25)

<a id="constant-constant-platform-rich-ranges-tom-resume-const-tom-resume-4284967302-src-platform-rich-ranges-ml-1843649227"></a>
### TOM_RESUME

```ml
const TOM_RESUME = 4284967302
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L28)

<a id="constant-constant-platform-rich-ranges-tom-suspend-const-tom-suspend-4284967301-src-platform-rich-ranges-ml-1882361728"></a>
### TOM_SUSPEND

```ml
const TOM_SUSPEND = 4284967301
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L27)

<a id="constant-constant-platform-rich-ranges-undo-const-undo-22-src-platform-rich-ranges-ml-1626704422"></a>
### UNDO

```ml
const UNDO = 22
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L22)

<a id="constant-constant-platform-rich-ranges-unfreeze-const-unfreeze-19-src-platform-rich-ranges-ml-1370605820"></a>
### UNFREEZE

```ml
const UNFREEZE = 19
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/rich_ranges.ml#L21)
