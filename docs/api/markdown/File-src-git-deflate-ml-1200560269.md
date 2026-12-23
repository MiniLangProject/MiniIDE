# `src/git/deflate.ml`

[Home](README.md) · [Files](Files.md)

Portable RFC 1950/1951 decoder reused from MiniPixels' Apache-2.0 PNG reader.

Package: [`git.deflate`](Package-git-deflate-1516434626.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency

## Declarations

<a id="function-function-git-deflate-adler32-function-adler32-data-src-git-deflate-ml-1303054051"></a>
### adler32

```ml
function adler32(data)
```

Computes an Adler-32 checksum over decoded zlib output.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Uncompressed byte sequence. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L255)

<a id="function-function-git-deflate-alignbits-function-alignbits-reader-src-git-deflate-ml-1721880688"></a>
### alignBits

```ml
function alignBits(reader)
```

Aligns a Deflate reader to the next byte boundary.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — | Mutable bit reader. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L86)

- [git.deflate.BitReader](Type-git-deflate-bitreader-1555135248.md) — struct
<a id="function-function-git-deflate-buildhuffman-function-buildhuffman-lengths-src-git-deflate-ml-1236030736"></a>
### buildHuffman

```ml
function buildHuffman(lengths)
```

Builds a canonical Huffman table from symbol bit lengths.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `lengths` | `dynamic` | — | Bit length for every symbol. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L93)

<a id="function-function-git-deflate-decodesymbol-function-decodesymbol-reader-table-src-git-deflate-ml-2134335120"></a>
### decodeSymbol

```ml
function decodeSymbol(reader, table)
```

Decodes one symbol from a canonical Deflate table.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — | Mutable bit reader. |
| `table` | `dynamic` | — | Canonical decoding table. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L125)

<a id="function-function-git-deflate-distancebase-function-distancebase-index-src-git-deflate-ml-831028873"></a>
### distanceBase

```ml
function distanceBase(index)
```

Returns the RFC 1951 base distance for a distance symbol.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Zero-based distance-code index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L241)

<a id="function-function-git-deflate-distanceextra-function-distanceextra-index-src-git-deflate-ml-399563031"></a>
### distanceExtra

```ml
function distanceExtra(index)
```

Returns the RFC 1951 extra-bit count for a distance symbol.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Zero-based distance-code index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L248)

<a id="function-function-git-deflate-dynamictables-function-dynamictables-reader-src-git-deflate-ml-1658938854"></a>
### dynamicTables

```ml
function dynamicTables(reader)
```

Reads dynamic Deflate Huffman tables.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — | Mutable bit reader positioned after the block type. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L170)

<a id="function-function-git-deflate-encodestored-function-encodestored-raw-src-git-deflate-ml-52322115"></a>
### encodeStored

```ml
function encodeStored(raw)
```

Encode valid zlib using stored Deflate blocks for Git loose objects.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `raw` | `dynamic` | — | Uncompressed object bytes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L393)

<a id="global-global-git-deflate-fixeddistancecache-fixeddistancecache-src-git-deflate-ml-1296342051"></a>
### fixedDistanceCache

```ml
fixedDistanceCache
```

Lazily initialized fixed Deflate distance table.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L16)

<a id="function-function-git-deflate-fixeddistancetable-function-fixeddistancetable-src-git-deflate-ml-68309849"></a>
### fixedDistanceTable

```ml
function fixedDistanceTable()
```

Creates the fixed Deflate distance table.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L161)

<a id="global-global-git-deflate-fixedliteralcache-fixedliteralcache-src-git-deflate-ml-816437537"></a>
### fixedLiteralCache

```ml
fixedLiteralCache
```

Lazily initialized fixed Deflate literal/length table.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L14)

<a id="function-function-git-deflate-fixedliteraltable-function-fixedliteraltable-src-git-deflate-ml-1162134955"></a>
### fixedLiteralTable

```ml
function fixedLiteralTable()
```

Creates the fixed Deflate literal/length table.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L148)

<a id="constant-constant-git-deflate-git-deflate-err-const-git-deflate-err-9301-src-git-deflate-ml-1096142793"></a>
### GIT_DEFLATE_ERR

```ml
const GIT_DEFLATE_ERR = 9301
```

Git Deflate decoding error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L10)

<a id="function-function-git-deflate-giterror-function-giterror-message-src-git-deflate-ml-1348992442"></a>
### gitError

```ml
function gitError(message)
```

Creates a consistent Deflate error value.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Human-readable decoding failure. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L44)

<a id="function-function-git-deflate-hasrange-function-hasrange-data-offset-size-src-git-deflate-ml-922573879"></a>
### hasRange

```ml
function hasRange(data, offset, size)
```

Returns whether an exact byte range is available.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Byte buffer to inspect. |
| `offset` | `dynamic` | — | Starting byte offset. |
| `size` | `dynamic` | — | Required byte count. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L52)

- [git.deflate.Huffman](Type-git-deflate-huffman-1144028693.md) — struct
<a id="function-function-git-deflate-inflateraw-function-inflateraw-data-offset-expectedsize-src-git-deflate-ml-689848735"></a>
### inflateRaw

```ml
function inflateRaw(data, offset, expectedSize)
```

Inflate a raw Deflate stream at an arbitrary byte offset.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Complete buffer containing the compressed stream. |
| `offset` | `dynamic` | — | Start of the raw Deflate stream. |
| `expectedSize` | `dynamic` | — | Maximum uncompressed byte count. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L271)

<a id="function-function-git-deflate-inflatezlib-function-inflatezlib-data-expectedsize-src-git-deflate-ml-777552760"></a>
### inflateZlib

```ml
function inflateZlib(data, expectedSize)
```

Decode a complete zlib stream and check its Adler-32 trailer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Complete zlib stream. |
| `expectedSize` | `dynamic` | — | Required uncompressed byte count. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L340)

<a id="function-function-git-deflate-inflatezlibat-function-inflatezlibat-data-offset-expectedsize-src-git-deflate-ml-1469479865"></a>
### inflateZlibAt

```ml
function inflateZlibAt(data, offset, expectedSize)
```

Decode one zlib stream embedded at an offset in a Git pack.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Pack bytes. |
| `offset` | `dynamic` | — | Start of the zlib header. |
| `expectedSize` | `dynamic` | — | Expected decoded byte count. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L351)

<a id="function-function-git-deflate-inflatezlibauto-function-inflatezlibauto-data-maximum-src-git-deflate-ml-1176633781"></a>
### inflateZlibAuto

```ml
function inflateZlibAuto(data, maximum)
```

Inflate a loose Git object whose decoded size is not known before reading.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Complete zlib stream. |
| `maximum` | `dynamic` | — | Hard decoded byte limit. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L368)

<a id="function-function-git-deflate-integerdivide-function-integerdivide-value-divisor-src-git-deflate-ml-673421706"></a>
### integerDivide

```ml
function integerDivide(value, divisor)
```

Divides non-negative integers while retaining an integer result.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | Dividend. |
| `divisor` | `dynamic` | — | Positive divisor. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L59)

<a id="function-function-git-deflate-lengthbase-function-lengthbase-index-src-git-deflate-ml-1059369361"></a>
### lengthBase

```ml
function lengthBase(index)
```

Returns the RFC 1951 base length for a length symbol.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Zero-based length-code index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L227)

<a id="function-function-git-deflate-lengthextra-function-lengthextra-index-src-git-deflate-ml-1014162313"></a>
### lengthExtra

```ml
function lengthExtra(index)
```

Returns the RFC 1951 extra-bit count for a length symbol.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Zero-based length-code index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L234)

<a id="constant-constant-git-deflate-max-bits-const-max-bits-15-src-git-deflate-ml-1646742914"></a>
### MAX_BITS

```ml
const MAX_BITS = 15
```

Maximum canonical Deflate Huffman code length.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L12)

<a id="function-function-git-deflate-readbits-function-readbits-reader-count-src-git-deflate-ml-588645935"></a>
### readBits

```ml
function readBits(reader, count)
```

Reads bits from a Deflate stream.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `reader` | `dynamic` | — | Mutable bit reader. |
| `count` | `dynamic` | — | Number of low-order bits to consume. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/deflate.ml#L66)
