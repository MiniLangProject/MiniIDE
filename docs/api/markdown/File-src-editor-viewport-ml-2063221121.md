# `src/editor/viewport.ml`

[Home](README.md) · [Files](Files.md)

Cache source lines and block comment state independently of the scroll position.

Package: [`editor.viewport`](Package-editor-viewport-2053762772.md)

Reachable from entry: **yes**

## Imports

- `lang/syntax.ml` as `syntax` → [src/lang/syntax.ml](File-src-lang-syntax-ml-2103667443.md)
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-editor-viewport-index-function-index-text-modern-prior-src-editor-viewport-ml-743841707"></a>
### index

```ml
function index(text, modern, prior)
```

Reuse formatting for unchanged lines. RichEdit retains character formats when text moves, but a replaced line can inherit its neighbour's style.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Normalized editor text. |
| `modern` | `dynamic` | — | Whether to use the .ml2 lexer. |
| `prior` | `dynamic` | — | Previous index of this document, or void on initial opening. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/viewport.ml#L17)

- [editor.viewport.Page](Type-editor-viewport-page-2067821909.md) — struct
