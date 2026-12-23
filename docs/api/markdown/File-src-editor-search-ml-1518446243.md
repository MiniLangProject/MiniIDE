# `src/editor/search.ml`

[Home](README.md) · [Files](Files.md)

Search disk sources and open editor overlays without changing either.

Package: [`editor.search`](Package-editor-search-1771600970.md)

Reachable from entry: **yes**

## Imports

- `editor/pattern.ml` as `pattern` → [src/editor/pattern.ml](File-src-editor-pattern-ml-301134793.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `std/string_builder.ml` as `sb` → `../MiniLangCompilerML/std/string_builder.ml` — external dependency

## Declarations

<a id="function-function-editor-search-preview-function-preview-opts-cursor-docs-src-editor-search-ml-212682356"></a>
### preview

```ml
function preview(opts, cursor, docs)
```

Compute locations and undoable replacement proposals.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `opts` | `dynamic` | — | Query, replacement, regex, match case, project and operation. |
| `cursor` | `dynamic` | — | First position for a single replacement. |
| `docs` | `dynamic` | — | Path and optional editor text pairs. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/search.ml#L13)
