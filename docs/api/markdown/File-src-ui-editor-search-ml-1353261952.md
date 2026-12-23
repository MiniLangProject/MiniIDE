# `src/ui/editor_search.ml`

[Home](README.md) · [Files](Files.md)

Find and replace dialog for one open document or project sources.

Package: [`ui.editor_search`](Package-ui-editor-search-677374759.md)

Reachable from entry: **yes**

## Imports

- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="function-function-ui-editor-search-choice-function-choice-dlg-font-x-y-w-items-selected-src-ui-editor-search-ml-982098998"></a>
### _choice

```ml
function _choice(dlg, font, x, y, w, items, selected)
```

Create a labeled-option selector with an initial choice.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dlg` | `dynamic` | — | MiniGui dialog window. |
| `font` | `dynamic` | — | Shared UI font. |
| `x` | `dynamic` | — | Left edge in pixels. |
| `y` | `dynamic` | — | Top edge in pixels. |
| `w` | `dynamic` | — | Widget width in pixels. |
| `items` | `dynamic` | — | Option captions. |
| `selected` | `dynamic` | — | Initial zero-based selection index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/editor_search.ml#L19)

<a id="function-function-ui-editor-search-show-function-show-st-initial-project-search-only-src-ui-editor-search-ml-243498362"></a>
### show

```ml
function show(st, initial, project, search_only)
```

Collect the query, replacement, search scope, flags and requested operation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `initial` | `dynamic` | — | Initial search text. |
| `project` | `dynamic` | — | Open project or initial project-scope flag. |
| `search_only` | `dynamic` | — | Default to finding matches on Enter. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/editor_search.ml#L33)
