# `src/editor/typing.ml`

[Home](README.md) · [Files](Files.md)

Pure text operations for the Classic and Modern source editors.

Package: [`editor.typing`](Package-editor-typing-279843445.md)

Reachable from entry: **yes**

## Imports

- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-editor-typing-classic-end-function-classic-end-line-src-editor-typing-ml-2108417175"></a>
### _classic_end

```ml
function _classic_end(line)
```

Choose a matching Classic block terminator for an unfinished header.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | Source line without its newline. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L79)

<a id="function-function-editor-typing-lex-function-lex-line-src-editor-typing-ml-1998329719"></a>
### _lex

```ml
function _lex(line)
```

Classify the current source line without treating comment/string text as code.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | Source line without its newline. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L54)

<a id="function-function-editor-typing-pair-function-pair-ch-src-editor-typing-ml-1295925452"></a>
### _pair

```ml
function _pair(ch)
```

Look up the closing delimiter of the supplied opening character.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | Character being inspected. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L141)

<a id="function-function-editor-typing-prefix-function-prefix-line-src-editor-typing-ml-1460718669"></a>
### _prefix

```ml
function _prefix(line)
```

Copy leading spaces and tabs without changing the indentation style.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | Source line without its newline. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L44)

<a id="function-function-editor-typing-word-char-function-word-char-ch-src-editor-typing-ml-1492406314"></a>
### _word_char

```ml
function _word_char(ch)
```

Identify ASCII identifier characters beside a potential pair.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | Character being inspected. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L151)

<a id="function-function-editor-typing-comment-function-comment-text-a-b-src-editor-typing-ml-428792767"></a>
### comment

```ml
function comment(text, a, b)
```

Toggle a line comment on every nonempty selected line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `a` | `dynamic` | — | First included selection offset. |
| `b` | `dynamic` | — | Exclusive selection end. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L189)

- [editor.typing.Edit](Type-editor-typing-edit-219195285.md) — struct
<a id="function-function-editor-typing-line-end-function-line-end-text-pos-src-editor-typing-ml-465448576"></a>
### line_end

```ml
function line_end(text, pos)
```

Locate the newline or document end after the cursor.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `pos` | `dynamic` | — | Document character offset. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L36)

<a id="function-function-editor-typing-line-start-function-line-start-text-pos-src-editor-typing-ml-718662984"></a>
### line_start

```ml
function line_start(text, pos)
```

Walk back to the first character of the containing line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `pos` | `dynamic` | — | Document character offset. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L26)

<a id="function-function-editor-typing-newline-function-newline-text-a-b-modern-src-editor-typing-ml-1603655570"></a>
### newline

```ml
function newline(text, a, b, modern)
```

Insert indentation and a matching closer for an empty source block.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `a` | `dynamic` | — | First included selection offset. |
| `b` | `dynamic` | — | Exclusive selection end. |
| `modern` | `dynamic` | — | True for .ml2 syntax. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L98)

<a id="function-function-editor-typing-parallel-edit-function-parallel-edit-text-ranges-input-backspace-src-editor-typing-ml-1614421063"></a>
### parallel_edit

```ml
function parallel_edit(text, ranges, input, backspace)
```

Replace all sorted, non-overlapping selections in a single undoable edit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `ranges` | `dynamic` | — | Sorted non-overlapping selections. |
| `input` | `dynamic` | — | Text to insert at each selection. |
| `backspace` | `dynamic` | — | Delete the preceding character at empty carets. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L243)

<a id="function-function-editor-typing-rectangle-function-rectangle-text-origin-current-col-width-src-editor-typing-ml-1296698941"></a>
### rectangle

```ml
function rectangle(text, origin, current, col, width)
```

Rectangular range clipped independently at each end of line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `origin` | `dynamic` | — | Starting line offset. |
| `current` | `dynamic` | — | End line offset. |
| `col` | `dynamic` | — | Zero-based starting column. |
| `width` | `dynamic` | — | Selection width in characters. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L221)

<a id="function-function-editor-typing-smart-function-smart-text-a-b-key-modern-src-editor-typing-ml-418275917"></a>
### smart

```ml
function smart(text, a, b, key, modern)
```

Handle quotes, delimiters, indentation and paired deletion. Void means native editing.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `text` | `dynamic` | — | Source text with normalized line endings. |
| `a` | `dynamic` | — | First included selection offset. |
| `b` | `dynamic` | — | Exclusive selection end. |
| `key` | `dynamic` | — | Typed character code. |
| `modern` | `dynamic` | — | True for .ml2 syntax. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L161)

<a id="function-function-editor-typing-source-function-source-path-src-editor-typing-ml-2111554046"></a>
### source

```ml
function source(path)
```

Recognize editable MiniLang Classic and Modern source extensions.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | File path to test. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/editor/typing.ml#L17)
