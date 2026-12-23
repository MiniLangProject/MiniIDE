# `src/project/rename.ml`

[Home](README.md) · [Files](Files.md)

Rename a project directory and its matching MiniLang manifest.

Package: [`project.rename`](Package-project-rename-631344978.md)

Reachable from entry: **yes**

## Imports

- `editor/session.ml` as `session` → [src/editor/session.ml](File-src-editor-session-ml-1737070667.md)
- `git/atomic.ml` as `atomic` → [src/git/atomic.ml](File-src-git-atomic-ml-1631177797.md)
- `project/project.ml` as `projects` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/process.ml` as `process` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-project-rename-move-function-move-old-dest-src-project-rename-ml-1260295286"></a>
### _move

```ml
function _move(old, dest)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `old` | `dynamic` | — |  |
| `dest` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/project/rename.ml#L84)

<a id="function-function-project-rename-rewrite-function-rewrite-raw-project-dest-name-linked-src-project-rename-ml-1074454194"></a>
### _rewrite

```ml
function _rewrite(raw, project, dest, name, linked)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `raw` | `dynamic` | — |  |
| `project` | `dynamic` | — |  |
| `dest` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `linked` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/project/rename.ml#L49)

<a id="function-function-project-rename-paths-function-paths-items-old-dest-src-project-rename-ml-398634638"></a>
### paths

```ml
function paths(items, old, dest)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `items` | `dynamic` | — |  |
| `old` | `dynamic` | — |  |
| `dest` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/project/rename.ml#L27)

<a id="function-function-project-rename-rebase-function-rebase-path-old-dest-src-project-rename-ml-1045302089"></a>
### rebase

```ml
function rebase(path, old, dest)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `old` | `dynamic` | — |  |
| `dest` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/project/rename.ml#L13)

<a id="function-function-project-rename-run-function-run-project-name-linked-src-project-rename-ml-1899864410"></a>
### run

```ml
function run(project, name, linked)
```

Return the actual root, manifest and an optional diagnostic, including on rollback failure.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `project` | `dynamic` | — |  |
| `name` | `dynamic` | — |  |
| `linked` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/project/rename.ml#L92)

<a id="function-function-project-rename-valid-function-valid-name-src-project-rename-ml-1005579708"></a>
### valid

```ml
function valid(name)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/project/rename.ml#L36)
