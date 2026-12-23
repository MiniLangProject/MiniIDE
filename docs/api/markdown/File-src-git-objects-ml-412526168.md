# `src/git/objects.ml`

[Home](README.md) · [Files](Files.md)

Read and write Git loose objects and version-two packed objects.

Package: [`git.objects`](Package-git-objects-1262522237.md)

Reachable from entry: **yes**

## Imports

- `atomic.ml` as `atomic` → [src/git/atomic.ml](File-src-git-atomic-ml-1631177797.md)
- `deflate.ml` as `deflate` → [src/git/deflate.ml](File-src-git-deflate-ml-1200560269.md)
- `hash.ml` as `hash` → [src/git/hash.ml](File-src-git-hash-ml-1954384778.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerML/std/crypto.ml` — external dependency
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-git-objects-applydelta-function-applydelta-base-delta-src-git-objects-ml-458390860"></a>
### applyDelta

```ml
function applyDelta(base, delta)
```

Apply Git's copy/insert delta program to a base object.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `base` | `dynamic` | — | Uncompressed base object bytes. |
| `delta` | `dynamic` | — | Uncompressed delta instruction bytes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L161)

<a id="function-function-git-objects-compareoid-function-compareoid-index-offset-target-src-git-objects-ml-1354660215"></a>
### compareOid

```ml
function compareOid(index, offset, target)
```

Compare a pack-index object name to an OID without allocating a slice.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Index bytes. |
| `offset` | `dynamic` | — | OID byte offset. |
| `target` | `dynamic` | — | Requested object ID bytes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L106)

<a id="function-function-git-objects-deltavarint-function-deltavarint-data-cursor-src-git-objects-ml-1498574197"></a>
### deltaVarint

```ml
function deltaVarint(data, cursor)
```

Read a Git variable-length integer in delta instruction bytes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Delta bytes. |
| `cursor` | `dynamic` | — | One-element mutable byte position. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L145)

<a id="function-function-git-objects-equalrange-function-equalrange-source-offset-target-src-git-objects-ml-1251391508"></a>
### equalRange

```ml
function equalRange(source, offset, target)
```

Return an exact bytewise comparison for a range in a buffer.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `source` | `dynamic` | — | Source bytes. |
| `offset` | `dynamic` | — | Start offset. |
| `target` | `dynamic` | — | Expected bytes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L38)

- [git.objects.GitObject](Type-git-objects-gitobject-352060244.md) — struct
<a id="function-function-git-objects-loosepath-function-loosepath-repo-oid-src-git-objects-ml-877772115"></a>
### loosePath

```ml
function loosePath(repo, oid)
```

Return the object path in a Git object database.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Lowercase hex object ID. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L60)

<a id="constant-constant-git-objects-max-object-const-max-object-268435456-src-git-objects-ml-1234441383"></a>
### MAX_OBJECT

```ml
const MAX_OBJECT = 268435456
```

Largest decoded object accepted by the IDE.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L26)

<a id="constant-constant-git-objects-object-err-const-object-err-9403-src-git-objects-ml-827675638"></a>
### OBJECT_ERR

```ml
const OBJECT_ERR = 9403
```

Object-store error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L24)

<a id="function-function-git-objects-objecterror-function-objecterror-message-src-git-objects-ml-1388045376"></a>
### objectError

```ml
function objectError(message)
```

Build an error describing an unsupported or malformed object.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `message` | `dynamic` | — | Diagnostic text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L30)

<a id="function-function-git-objects-packoffset-function-packoffset-index-target-src-git-objects-ml-876287052"></a>
### packOffset

```ml
function packOffset(index, target)
```

Find the byte offset of an object in a version-two pack index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `dynamic` | — | Complete .idx bytes. |
| `target` | `dynamic` | — | Requested OID bytes. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L117)

<a id="function-function-git-objects-parsecanonical-function-parsecanonical-canonical-src-git-objects-ml-1871147151"></a>
### parseCanonical

```ml
function parseCanonical(canonical)
```

Parse a loose Git object after zlib inflation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `canonical` | `dynamic` | — | Object header and body. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L69)

<a id="function-function-git-objects-read-function-read-repo-oid-depth-0-src-git-objects-ml-1971844509"></a>
### read

```ml
function read(repo, oid, depth = 0)
```

Read an object by ID from loose storage or a packed archive.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Lowercase hex object ID. |
| `depth` | `dynamic` | <code>0</code> | Maximum recursion guard for reference deltas. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L298)

<a id="function-function-git-objects-readloose-function-readloose-repo-oid-src-git-objects-ml-1043901825"></a>
### readLoose

```ml
function readLoose(repo, oid)
```

Read and verify a loose object.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Object ID. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L90)

<a id="function-function-git-objects-readpacked-function-readpacked-repo-oid-src-git-objects-ml-731661865"></a>
### readPacked

```ml
function readPacked(repo, oid)
```

Find an object in available version-two pack indexes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Requested hex object ID. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L270)

<a id="function-function-git-objects-readpackentry-function-readpackentry-repo-pack-offset-depth-src-git-objects-ml-726666368"></a>
### readPackEntry

```ml
function readPackEntry(repo, pack, offset, depth)
```

Decode an entry in a Git pack, resolving offset and reference deltas.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `pack` | `dynamic` | — | Complete .pack bytes. |
| `offset` | `dynamic` | — | Entry byte offset. |
| `depth` | `dynamic` | — | Maximum recursion guard. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L209)

<a id="function-function-git-objects-readu64-function-readu64-data-offset-src-git-objects-ml-245578306"></a>
### readU64

```ml
function readU64(data, offset)
```

Read a big-endian unsigned 64-bit offset.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `data` | `dynamic` | — | Source bytes. |
| `offset` | `dynamic` | — | First byte. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L49)

<a id="function-function-git-objects-write-function-write-repo-kind-data-src-git-objects-ml-1642037515"></a>
### write

```ml
function write(repo, kind, data)
```

Write a canonical object as a new loose Git object.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `kind` | `dynamic` | — | Object type. |
| `data` | `dynamic` | — | Uncompressed body. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/objects.ml#L311)
