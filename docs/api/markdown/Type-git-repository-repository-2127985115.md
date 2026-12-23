# `git.repository.Repository`

[Home](README.md) · [Source file](File-src-git-repository-ml-1206298382.md)

<a id="struct-struct-git-repository-repository-struct-repository-src-git-repository-ml-377784664"></a>
## Repository

```ml
struct Repository
```

Repository metadata required by the Git object store.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L21)

## Members

<a id="field-field-git-repository-repository-algorithm-algorithm-src-git-repository-ml-2123276810"></a>
### algorithm

```ml
algorithm
```

Object algorithm: sha1 or sha256.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L29)

<a id="field-field-git-repository-repository-commondir-commondir-src-git-repository-ml-1140893102"></a>
### commonDir

```ml
commonDir
```

Shared Git metadata directory for linked worktrees.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L27)

<a id="field-field-git-repository-repository-gitdir-gitdir-src-git-repository-ml-1631195952"></a>
### gitDir

```ml
gitDir
```

Per-worktree Git metadata directory.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L25)

<a id="field-field-git-repository-repository-root-root-src-git-repository-ml-386010650"></a>
### root

```ml
root
```

Worktree root containing the project.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/repository.ml#L23)
