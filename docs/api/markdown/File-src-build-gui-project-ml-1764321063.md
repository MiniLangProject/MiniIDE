# `src/build/gui_project.ml`

[Home](README.md) · [Files](Files.md)

Turn a MiniGui form entry into a native MiniLang build without editing the project.

Package: [`build.gui_project`](Package-build-gui-project-238501812.md)

Reachable from entry: **yes**

## Imports

- `build/build_service.ml` as `jobs` → [src/build/build_service.ml](File-src-build-build-service-ml-412506232.md)
- `project/project.ml` as `projects` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `project/sdk.ml` as `sdk` → [src/project/sdk.ml](File-src-project-sdk-ml-1751756627.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-build-gui-project-code-file-function-code-file-p-src-build-gui-project-ml-414029693"></a>
### code_file

```ml
function code_file(p)
```

Open the editable code-behind on startup. A modal designer is opened explicitly.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | Loaded project configuration. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/build/gui_project.ml#L21)

<a id="function-function-build-gui-project-compile-project-function-compile-project-p-compiler-src-build-gui-project-ml-2119883058"></a>
### compile_project

```ml
function compile_project(p, compiler)
```

Build the generated entry point using the same profile, output and import roots.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | Loaded project configuration. |
| `compiler` | `dynamic` | — | Selected compiler path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/build/gui_project.ml#L85)

<a id="function-function-build-gui-project-enabled-function-enabled-p-src-build-gui-project-ml-1906231095"></a>
### enabled

```ml
function enabled(p)
```

Return true for a project with an MSON entry point.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | Loaded project configuration. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/build/gui_project.ml#L15)

<a id="function-function-build-gui-project-generated-function-generated-p-src-build-gui-project-ml-238588271"></a>
### generated

```ml
function generated(p)
```

Keep Windows and Linux builds of a shared project independent.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | Loaded project configuration. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/build/gui_project.ml#L43)

<a id="function-function-build-gui-project-generator-function-generator-src-build-gui-project-ml-1754324223"></a>
### generator

```ml
function generator()
```

Use the CLI built alongside the IDE for the current host.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/build/gui_project.ml#L33)

<a id="function-function-build-gui-project-prepare-function-prepare-p-debug-dir-src-build-gui-project-ml-505093995"></a>
### prepare

```ml
function prepare(p, debug_dir = "")
```

Prepare the runtime and return a command for the asynchronous generation stage.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `p` | `dynamic` | — | Loaded project configuration. |
| `debug_dir` | `dynamic` | <code>&#34;&#34;</code> | Directory for generated debugging files. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/build/gui_project.ml#L50)
