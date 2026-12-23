# `src/ui/output.ml`

[Home](README.md) · [Files](Files.md)

Format compiler, console, diagnostic and terminal transcripts.

Package: [`ui.output`](Package-ui-output-879787010.md)

Reachable from entry: **yes**

## Imports

- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/theme.ml` as `theme` → [src/ui/theme.ml](File-src-ui-theme-ml-499196665.md)

## Declarations

<a id="function-function-ui-output-paint-function-paint-st-control-first-finish-src-ui-output-ml-1063166318"></a>
### _paint

```ml
function _paint(st, control, first, finish)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `control` | `dynamic` | — |  |
| `first` | `dynamic` | — |  |
| `finish` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/output.ml#L30)

<a id="function-function-ui-output-render-function-render-st-control-text-previous-preserve-false-src-ui-output-ml-954888104"></a>
### render

```ml
function render(st, control, text, previous = "", preserve = false)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `control` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |
| `previous` | `dynamic` | <code>&#34;&#34;</code> |  |
| `preserve` | `dynamic` | <code>false</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/output.ml#L61)

<a id="function-function-ui-output-severity-function-severity-row-src-ui-output-ml-1353963855"></a>
### severity

```ml
function severity(row)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `row` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/output.ml#L14)
