# `src/git/hash.ml`

[Home](README.md) · [Files](Files.md)

Git object identity using Windows CNG for the SHA-1 and SHA-256 primitives.

Package: [`git.hash`](Package-git-hash-47182991.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/crypto.ml` as `crypto` → `../MiniLangCompilerML/std/crypto.ml` — external dependency

## Declarations

<a id="extern_function-extern-function-git-hash-bcryptclosealgorithmprovider-extern-function-bcryptclosealgorithmprovider-handle-as-ptr-flags-as-u32-from-bcrypt-dll-returns-i32-src-git-hash-ml-870635570"></a>
### BCryptCloseAlgorithmProvider

```ml
extern function BCryptCloseAlgorithmProvider(handle as ptr, flags as u32) from "bcrypt.dll" returns i32
```

Close a Windows cryptographic hash provider.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `flags` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/hash.ml#L22)

<a id="extern_function-extern-function-git-hash-bcrypthash-extern-function-bcrypthash-handle-as-ptr-secret-as-ptr-secretlength-as-u32-input-as-ptr-inputlength-as-u32-output-as-ptr-outputlength-as-u32-from-bcrypt-dll-returns-i32-src-git-hash-ml-1142856597"></a>
### BCryptHash

```ml
extern function BCryptHash(handle as ptr, secret as ptr, secretLength as u32, input as ptr, inputLength as u32, output as ptr, outputLength as u32) from "bcrypt.dll" returns i32
```

Hash one byte sequence with a CNG provider.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `ptr` | — |  |
| `secret` | `ptr` | — |  |
| `secretLength` | `u32` | — |  |
| `input` | `ptr` | — |  |
| `inputLength` | `u32` | — |  |
| `output` | `ptr` | — |  |
| `outputLength` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/hash.ml#L19)

<a id="extern_function-extern-function-git-hash-bcryptopenalgorithmprovider-extern-function-bcryptopenalgorithmprovider-result-as-bytes-algorithm-as-wstr-implementation-as-ptr-flags-as-u32-from-bcrypt-dll-returns-i32-src-git-hash-ml-1727004739"></a>
### BCryptOpenAlgorithmProvider

```ml
extern function BCryptOpenAlgorithmProvider(result as bytes, algorithm as wstr, implementation as ptr, flags as u32) from "bcrypt.dll" returns i32
```

Open a Windows cryptographic hash provider.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `result` | `bytes` | — |  |
| `algorithm` | `wstr` | — |  |
| `implementation` | `ptr` | — |  |
| `flags` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/hash.ml#L16)

<a id="function-function-git-hash-digest-function-digest-input-algorithm-src-git-hash-ml-2026389354"></a>
### digest

```ml
function digest(input, algorithm)
```

Return the object digest selected by this repository.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `input` | `dynamic` | — | Canonical object bytes. |
| `algorithm` | `dynamic` | — | SHA-1 or SHA-256. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/hash.ml#L52)

<a id="constant-constant-git-hash-hash-err-const-hash-err-9401-src-git-hash-ml-733306906"></a>
### HASH_ERR

```ml
const HASH_ERR = 9401
```

Hash error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/hash.ml#L26)

<a id="function-function-git-hash-objectid-function-objectid-kind-payload-algorithm-src-git-hash-ml-339696570"></a>
### objectId

```ml
function objectId(kind, payload, algorithm)
```

Hash a Git object header and payload and return its hex object ID.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `kind` | `dynamic` | — | Git object type. |
| `payload` | `dynamic` | — | Uncompressed object body. |
| `algorithm` | `dynamic` | — | SHA-1 or SHA-256. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/hash.ml#L62)

<a id="function-function-git-hash-sha1-function-sha1-input-src-git-hash-ml-874228671"></a>
### sha1

```ml
function sha1(input)
```

Return SHA-1 bytes for traditional Git repositories.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `input` | `dynamic` | — | Bytes to hash. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/hash.ml#L30)
