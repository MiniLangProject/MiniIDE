# `git.index.IndexEntry`

[Home](README.md) · [Source file](File-src-git-index-ml-1937934128.md)

<a id="struct-struct-git-index-indexentry-struct-indexentry-src-git-index-ml-1144574946"></a>
## IndexEntry

```ml
struct IndexEntry
```

One tracked path in the Git staging index.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L16)

## Members

<a id="field-field-git-index-indexentry-mode-mode-src-git-index-ml-1316287260"></a>
### mode

```ml
mode
```

Git file mode.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L22)

<a id="field-field-git-index-indexentry-oid-oid-src-git-index-ml-504513162"></a>
### oid

```ml
oid
```

Hex object ID.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L20)

<a id="field-field-git-index-indexentry-path-path-src-git-index-ml-274825724"></a>
### path

```ml
path
```

Repository relative UTF-8 path.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L18)

<a id="field-field-git-index-indexentry-stage-stage-src-git-index-ml-1868816334"></a>
### stage

```ml
stage
```

Merge stage 0 through 3.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L24)

<a id="field-field-git-index-indexentry-stat-stat-src-git-index-ml-729628302"></a>
### stat

```ml
stat
```

Stat fields retained from the existing index.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/index.ml#L26)
