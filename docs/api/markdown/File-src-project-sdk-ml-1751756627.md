# `src/project/sdk.ml`

[Home](README.md) · [Files](Files.md)

Resolve implicit MiniGui dependencies without writing host paths to .mlproj.

Package: [`project.sdk`](Package-project-sdk-2075305636.md)

Reachable from entry: **yes**

## Imports

- `project/project.ml` as `projects` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency

## Declarations

<a id="function-function-project-sdk-minigui-function-minigui-src-project-sdk-ml-178739133"></a>
### minigui

```ml
function minigui()
```

Locate an installed SDK, independently of the project being edited.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/project/sdk.ml#L10)

<a id="function-function-project-sdk-source-paths-function-source-paths-p-src-project-sdk-ml-289561973"></a>
### source_paths

```ml
function source_paths(p)
```

Give the project index, completion and compiler the same implicit SDK root.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | Loaded project configuration. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/project/sdk.ml#L24)
