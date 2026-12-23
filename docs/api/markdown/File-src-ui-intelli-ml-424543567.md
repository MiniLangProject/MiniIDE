# `src/ui/intelli.ml`

[Home](README.md) · [Files](Files.md)

Presentation of background compiler results for the active MiniGui document.

Package: [`ui.intelli`](Package-ui-intelli-1222212738.md)

Reachable from entry: **yes**

## Imports

- `lang/intellisense.ml` as `hints` → [src/lang/intellisense.ml](File-src-lang-intellisense-ml-395040095.md)
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="global-global-ui-intelli-auto-auto-src-ui-intelli-ml-2065115885"></a>
### _auto

```ml
_auto
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L13)

<a id="global-global-ui-intelli-edited-edited-src-ui-intelli-ml-1420011665"></a>
### _edited

```ml
_edited
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L14)

<a id="global-global-ui-intelli-hover-hover-src-ui-intelli-ml-1827574867"></a>
### _hover

```ml
_hover
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L15)

<a id="global-global-ui-intelli-hover-ms-hover-ms-src-ui-intelli-ml-125457341"></a>
### _hover_ms

```ml
_hover_ms
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L16)

<a id="function-function-ui-intelli-accept-function-accept-st-src-ui-intelli-ml-973601174"></a>
### accept

```ml
function accept(st)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L39)

<a id="function-function-ui-intelli-dismiss-function-dismiss-src-ui-intelli-ml-944605339"></a>
### dismiss

```ml
function dismiss()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L27)

<a id="function-function-ui-intelli-mark-function-mark-st-text-first-last-rows-src-ui-intelli-ml-882466750"></a>
### mark

```ml
function mark(st, text, first, last, rows)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |
| `first` | `dynamic` | — |  |
| `last` | `dynamic` | — |  |
| `rows` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L51)

<a id="function-function-ui-intelli-mouse-function-mouse-word-src-ui-intelli-ml-776864149"></a>
### mouse

```ml
function mouse(word)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `word` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L19)

<a id="function-function-ui-intelli-showing-function-showing-src-ui-intelli-ml-1785030169"></a>
### showing

```ml
function showing()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L33)

<a id="function-function-ui-intelli-update-function-update-st-now-modified-src-ui-intelli-ml-601194721"></a>
### update

```ml
function update(st, now, modified)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `now` | `dynamic` | — |  |
| `modified` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/intelli.ml#L71)
