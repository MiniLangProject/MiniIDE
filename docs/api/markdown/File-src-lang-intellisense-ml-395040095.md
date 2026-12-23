# `src/lang/intellisense.ml`

[Home](README.md) · [Files](Files.md)

Debounced, single-flight requests to the MiniLang compiler frontend.

Package: [`lang.intellisense`](Package-lang-intellisense-2073105386.md)

Reachable from entry: **yes**

## Imports

- `build/build_service.ml` as `jobs` → [src/build/build_service.ml](File-src-build-build-service-ml-412506232.md)
- `lang/service.ml` as `language` → [src/lang/service.ml](File-src-lang-service-ml-621944297.md)
- `project/project.ml` as `projects` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `project/sdk.ml` as `sdk` → [src/project/sdk.ml](File-src-project-sdk-ml-1751756627.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/process.ml` as `process` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-lang-intellisense-discard-function-discard-worker-src-lang-intellisense-ml-1060943197"></a>
### _discard

```ml
function _discard(worker)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `worker` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L86)

<a id="function-function-lang-intellisense-poll-function-poll-now-src-lang-intellisense-ml-889384279"></a>
### _poll

```ml
function _poll(now)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `now` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L130)

<a id="global-global-lang-intellisense-request-request-src-lang-intellisense-ml-133963507"></a>
### _request

```ml
_request
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L35)

<a id="function-function-lang-intellisense-start-function-start-project-req-now-src-lang-intellisense-ml-1438294486"></a>
### _start

```ml
function _start(project, req, now)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `project` | `dynamic` | — |  |
| `req` | `dynamic` | — |  |
| `now` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L102)

<a id="global-global-lang-intellisense-worker-worker-src-lang-intellisense-ml-305391"></a>
### _worker

```ml
_worker
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L36)

- [lang.intellisense.Analysis](Type-lang-intellisense-analysis-662024302.md) — struct
<a id="function-function-lang-intellisense-apply-fix-function-apply-fix-text-fix-src-lang-intellisense-ml-2034842969"></a>
### apply_fix

```ml
function apply_fix(text, fix)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — |  |
| `fix` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L199)

<a id="function-function-lang-intellisense-decode-function-decode-output-src-lang-intellisense-ml-1234063874"></a>
### decode

```ml
function decode(output)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `output` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L46)

<a id="function-function-lang-intellisense-dispose-function-dispose-src-lang-intellisense-ml-2140916133"></a>
### dispose

```ml
function dispose()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L92)

<a id="function-function-lang-intellisense-executable-function-executable-src-lang-intellisense-ml-885749331"></a>
### executable

```ml
function executable()
```

Locate the bundled language service next to the executable.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L76)

<a id="function-function-lang-intellisense-fix-at-function-fix-at-analysis-line-src-lang-intellisense-ml-1896102347"></a>
### fix_at

```ml
function fix_at(analysis, line)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `analysis` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L190)

<a id="constant-constant-lang-intellisense-period-const-period-190-src-lang-intellisense-ml-260315392"></a>
### PERIOD

```ml
const PERIOD = 190
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L18)

<a id="constant-constant-lang-intellisense-problems-const-problems-1721-src-lang-intellisense-ml-2122474299"></a>
### PROBLEMS

```ml
const PROBLEMS = 1721
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L16)

<a id="constant-constant-lang-intellisense-quick-fix-const-quick-fix-1720-src-lang-intellisense-ml-1564695864"></a>
### QUICK_FIX

```ml
const QUICK_FIX = 1720
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L14)

- [lang.intellisense.Request](Type-lang-intellisense-request-1378310517.md) — struct
<a id="function-function-lang-intellisense-result-function-result-file-text-src-lang-intellisense-ml-1091830378"></a>
### result

```ml
function result(file, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `file` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L150)

<a id="function-function-lang-intellisense-supports-function-supports-path-src-lang-intellisense-ml-1358671016"></a>
### supports

```ml
function supports(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L39)

<a id="function-function-lang-intellisense-tick-function-tick-st-now-line-col-hover-src-lang-intellisense-ml-1624011036"></a>
### tick

```ml
function tick(st, now, line, col, hover)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `now` | `dynamic` | — |  |
| `line` | `dynamic` | — |  |
| `col` | `dynamic` | — |  |
| `hover` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/intellisense.ml#L158)

- [lang.intellisense.Worker](Type-lang-intellisense-worker-1241209138.md) — struct
