# `src/git/diff.ml`

[Home](README.md) · [Files](Files.md)

Native line diff for Git working and staged file previews.

Package: [`git.diff`](Package-git-diff-278114740.md)

Reachable from entry: **yes**

## Imports

- `index.ml` as `index_api` → [src/git/index.ml](File-src-git-index-ml-1937934128.md)
- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `status.ml` as `status_api` → [src/git/status.ml](File-src-git-status-ml-2032609028.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="constant-constant-git-diff-diff-err-const-diff-err-9406-src-git-diff-ml-1450457125"></a>
### DIFF_ERR

```ml
const DIFF_ERR = 9406
```

Diff error code.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/diff.ml#L14)

<a id="function-function-git-diff-render-function-render-before-after-oldname-newname-src-git-diff-ml-2002327513"></a>
### render

```ml
function render(before, after, oldName, newName)
```

Build a readable line diff with the whole file as context.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `before` | `dynamic` | — | Previous file bytes. |
| `after` | `dynamic` | — | New file bytes. |
| `oldName` | `dynamic` | — | Previous label. |
| `newName` | `dynamic` | — | New label. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/diff.ml#L21)

<a id="function-function-git-diff-staged-function-staged-repo-path-src-git-diff-ml-1880810296"></a>
### staged

```ml
function staged(repo, path)
```

Return a staged diff against the committed HEAD tree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `path` | `dynamic` | — | Repository-relative file. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/diff.ml#L113)

<a id="function-function-git-diff-working-function-working-repo-path-src-git-diff-ml-2088694290"></a>
### working

```ml
function working(repo, path)
```

Return a working-tree diff against the index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `path` | `dynamic` | — | Repository-relative file. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/diff.ml#L86)
