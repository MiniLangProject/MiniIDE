# `src/git/history.ml`

[Home](README.md) · [Files](Files.md)

Follow the first-parent Git commit history without external commands.

Package: [`git.history`](Package-git-history-1992346433.md)

Reachable from entry: **yes**

## Imports

- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `repository.ml` as `repo_api` → [src/git/repository.ml](File-src-git-repository-ml-1206298382.md)
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

- [git.history.CommitInfo](Type-git-history-commitinfo-1603920520.md) — struct
<a id="function-function-git-history-recent-function-recent-repo-limit-src-git-history-ml-889359822"></a>
### recent

```ml
function recent(repo, limit)
```

Read recent commits from HEAD along the first-parent chain.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `limit` | `dynamic` | — | Maximum commits to return. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/history.ml#L26)
