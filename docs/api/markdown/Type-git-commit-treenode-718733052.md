# `git.commit.TreeNode`

[Home](README.md) · [Source file](File-src-git-commit-ml-443927633.md)

<a id="struct-struct-git-commit-treenode-struct-treenode-src-git-commit-ml-801589064"></a>
## TreeNode

```ml
struct TreeNode
```

One child in a Git tree being created.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L19)

## Members

<a id="field-field-git-commit-treenode-directory-directory-src-git-commit-ml-1623906774"></a>
### directory

```ml
directory
```

Whether this node represents a subdirectory.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L23)

<a id="field-field-git-commit-treenode-entry-entry-src-git-commit-ml-1476318126"></a>
### entry

```ml
entry
```

Existing index entry for a file.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L25)

<a id="field-field-git-commit-treenode-name-name-src-git-commit-ml-1738283844"></a>
### name

```ml
name
```

Entry name within its parent tree.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/commit.ml#L21)
