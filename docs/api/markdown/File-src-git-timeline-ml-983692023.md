# `src/git/timeline.ml`

[Home](README.md) · [Files](Files.md)

Commit graph traversal and changed paths for the interactive history view.

Package: [`git.timeline`](Package-git-timeline-1345242244.md)

Reachable from entry: **yes**

## Imports

- `objects.ml` as `objects` → [src/git/objects.ml](File-src-git-objects-ml-412526168.md)
- `status.ml` as `status` → [src/git/status.ml](File-src-git-status-ml-2032609028.md)
- `std/ds/hashmap.ml` as `hm` → `../MiniLangCompilerML/std/ds/hashmap.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `std/time.ml` as `time` → `../MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

<a id="function-function-git-timeline-merged-function-merged-repo-start-wanted-src-git-timeline-ml-1748920028"></a>
### merged

```ml
function merged(repo, start, wanted)
```

Check reachability before deleting a local branch.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `start` | `dynamic` | — | Current branch tip. |
| `wanted` | `dynamic` | — | Tip of the branch to be deleted. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/timeline.ml#L86)

<a id="function-function-git-timeline-pair-function-pair-repo-oid-src-git-timeline-ml-51308309"></a>
### pair

```ml
function pair(repo, oid)
```

Load a commit and its first parent's file tree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Commit shown in the history browser. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/timeline.ml#L108)

<a id="function-function-git-timeline-paths-function-paths-repo-oid-src-git-timeline-ml-1157872313"></a>
### paths

```ml
function paths(repo, oid)
```

List all added, removed and modified paths in a commit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Selected commit ID. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/timeline.ml#L118)

<a id="function-function-git-timeline-recent-function-recent-repo-oid-src-git-timeline-ml-1069402021"></a>
### recent

```ml
function recent(repo, oid)
```

Traverse both sides of merges, preferring the newest available commit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Start commit ID. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/timeline.ml#L53)

<a id="function-function-git-timeline-revision-function-revision-repo-oid-src-git-timeline-ml-1528212701"></a>
### revision

```ml
function revision(repo, oid)
```

Read commit metadata including all merge parents.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `repo` | `dynamic` | — | Open repository. |
| `oid` | `dynamic` | — | Commit object ID. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/timeline.ml#L19)

- [git.timeline.Revision](Type-git-timeline-revision-448357239.md) — struct
