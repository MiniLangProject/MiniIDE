# `src/lang/syntax.ml`

[Home](README.md) · [Files](Files.md)

Provides lang syntax facilities for this project.

Package: [`lang.syntax`](Package-lang-syntax-1463074878.md)

Reachable from entry: **yes**

## Imports

- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-lang-syntax-char-code-function-char-code-ch-src-lang-syntax-ml-860763200"></a>
### _char_code

```ml
function _char_code(ch)
```

Return the byte value for a one-character string.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | ch value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L62)

<a id="function-function-lang-syntax-is-alpha-function-is-alpha-ch-src-lang-syntax-ml-1939120672"></a>
### _is_alpha

```ml
function _is_alpha(ch)
```

Return true when a character is an ASCII letter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | ch value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L70)

<a id="function-function-lang-syntax-is-digit-function-is-digit-ch-src-lang-syntax-ml-1876598942"></a>
### _is_digit

```ml
function _is_digit(ch)
```

Return true when a character is an ASCII digit.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | ch value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L77)

<a id="function-function-lang-syntax-is-ident-part-function-is-ident-part-ch-src-lang-syntax-ml-191627788"></a>
### _is_ident_part

```ml
function _is_ident_part(ch)
```

Return true when a character can continue a MiniLang identifier.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | ch value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L90)

<a id="function-function-lang-syntax-is-ident-start-function-is-ident-start-ch-src-lang-syntax-ml-1761014926"></a>
### _is_ident_start

```ml
function _is_ident_start(ch)
```

Return true when a character can start a MiniLang identifier.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `ch` | `dynamic` | — | ch value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L84)

<a id="function-function-lang-syntax-is-keyword-function-is-keyword-word-src-lang-syntax-ml-1611168093"></a>
### _is_keyword

```ml
function _is_keyword(word)
```

Return true when a word is a MiniLang keyword.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `word` | `dynamic` | — | word value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L96)

<a id="global-global-lang-syntax-keywords-keywords-src-lang-syntax-ml-1651839231"></a>
### _keywords

```ml
_keywords
```

Stores module-wide keywords state for the lang syntax module.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L32)

<a id="global-global-lang-syntax-modern-keywords-modern-keywords-src-lang-syntax-ml-189786409"></a>
### _modern_keywords

```ml
_modern_keywords
```

Keep Modern-only keywords out of Classic completion lists. In particular


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L43)

<a id="function-function-lang-syntax-push-seg-function-push-seg-segments-text-kind-src-lang-syntax-ml-1563477006"></a>
### _push_seg

```ml
function _push_seg(segments, text, kind)
```

Append a non-empty syntax segment to the segment list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `segments` | `dynamic` | — | segments value consumed by this operation. |
| `text` | `dynamic` | — | Text consumed by the operation. |
| `kind` | `dynamic` | — | kind value consumed by this operation. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L108)

<a id="function-function-lang-syntax-keywords-function-keywords-modern-false-src-lang-syntax-ml-548507944"></a>
### keywords

```ml
function keywords(modern = false)
```

Return the MiniLang keywords known by the syntax highlighter.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `modern` | `dynamic` | <code>false</code> | Use the .ml2 dialect when true. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L55)

<a id="function-function-lang-syntax-line-segments-function-line-segments-line-modern-false-src-lang-syntax-ml-1757083348"></a>
### line_segments

```ml
function line_segments(line, modern = false)
```

Tokenize a standalone MiniLang source line into syntax-highlight segments.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | line value consumed by this operation. |
| `modern` | `dynamic` | <code>false</code> | Use the .ml2 dialect when true. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L252)

<a id="function-function-lang-syntax-line-segments-with-state-function-line-segments-with-state-line-in-block-modern-false-src-lang-syntax-ml-140131055"></a>
### line_segments_with_state

```ml
function line_segments_with_state(line, in_block, modern = false)
```

Tokenize one MiniLang source line and carry a block comment across lines.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `line` | `dynamic` | — | line value consumed by this operation. |
| `in_block` | `dynamic` | — | Whether an earlier line opened a block comment. |
| `modern` | `dynamic` | <code>false</code> | Use the .ml2 dialect when true. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/lang/syntax.ml#L117)

- [lang.syntax.Segment](Type-lang-syntax-segment-652467537.md) — struct
