# `git.index.IndexState`

[Home](README.md) · [Source file](File-src-git-index-ml-1937934128.md)

<a id="struct-struct-git-index-indexstate-struct-indexstate-src-git-index-ml-1829284150"></a>
## IndexState

```ml
struct IndexState
```

Parsed Git staging index.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L30)

## Members

<a id="field-field-git-index-indexstate-entries-entries-src-git-index-ml-1845360209"></a>
### entries

```ml
entries
```

Sorted entries.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L34)

<a id="field-field-git-index-indexstate-sourcehash-sourcehash-src-git-index-ml-742803367"></a>
### sourceHash

```ml
sourceHash
```

Digest of the source index bytes for concurrent-update detection.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L36)

<a id="field-field-git-index-indexstate-version-version-src-git-index-ml-650837777"></a>
### version

```ml
version
```

Index version.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L32)
