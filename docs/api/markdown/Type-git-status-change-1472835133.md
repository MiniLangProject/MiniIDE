# `git.status.Change`

[Home](README.md) · [Source file](File-src-git-status-ml-2032609028.md)

<a id="struct-struct-git-status-change-struct-change-src-git-status-ml-865813396"></a>
## Change

```ml
struct Change
```

Git status for one repository path.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L26)

## Members

<a id="field-field-git-status-change-path-path-src-git-status-ml-2131977716"></a>
### path

```ml
path
```

Repository relative path.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L28)

<a id="field-field-git-status-change-staged-staged-src-git-status-ml-671409242"></a>
### staged

```ml
staged
```

Staged A, M, D, or blank.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L30)

<a id="field-field-git-status-change-untracked-untracked-src-git-status-ml-603263590"></a>
### untracked

```ml
untracked
```

Whether this path is untracked.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L34)

<a id="field-field-git-status-change-working-working-src-git-status-ml-23539934"></a>
### working

```ml
working
```

Worktree M, D, or blank.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/status.ml#L32)
