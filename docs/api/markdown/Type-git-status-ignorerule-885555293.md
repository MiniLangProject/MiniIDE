# `git.status.IgnoreRule`

[Home](README.md) · [Source file](File-src-git-status-ml-2032609028.md)

<a id="struct-struct-git-status-ignorerule-struct-ignorerule-src-git-status-ml-1982886064"></a>
## IgnoreRule

```ml
struct IgnoreRule
```

Ignore rule scoped to one directory.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L38)

## Members

<a id="field-field-git-status-ignorerule-base-base-src-git-status-ml-879901020"></a>
### base

```ml
base
```

Repository relative directory prefix.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L40)

<a id="field-field-git-status-ignorerule-directoryonly-directoryonly-src-git-status-ml-1927268110"></a>
### directoryOnly

```ml
directoryOnly
```

Whether the rule matches directories only.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L46)

<a id="field-field-git-status-ignorerule-negative-negative-src-git-status-ml-1379047224"></a>
### negative

```ml
negative
```

Whether the rule re-includes a path.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L44)

<a id="field-field-git-status-ignorerule-pattern-pattern-src-git-status-ml-611576886"></a>
### pattern

```ml
pattern
```

Gitignore glob pattern.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L42)
