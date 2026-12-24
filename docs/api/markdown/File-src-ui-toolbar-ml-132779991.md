# `src/ui/toolbar.ml`

[Home](README.md) · [Files](Files.md)

Native MiniGui push buttons with icons, shortcuts and job-dependent state.

Package: [`ui.toolbar`](Package-ui-toolbar-2126916038.md)

Reachable from entry: **yes**

## Imports

- `MiniGuiLib/minigui.ml` as `gui` → `../MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="function-function-ui-toolbar-attachtip-function-attachtip-button-index-src-ui-toolbar-ml-861906947"></a>
### _attachTip

```ml
function _attachTip(button, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `button` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L34)

<a id="function-function-ui-toolbar-image-function-image-button-font-icons-label-code-color-src-ui-toolbar-ml-461199110"></a>
### _image

```ml
function _image(button, font, icons, label, code, color)
```

Use a native bitmap button so icon and caption also work without a common-controls v6 manifest. Its actual text remains the accessible name.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `button` | `dynamic` | — |  |
| `font` | `dynamic` | — |  |
| `icons` | `dynamic` | — |  |
| `label` | `dynamic` | — |  |
| `code` | `dynamic` | — |  |
| `color` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L71)

<a id="global-global-ui-toolbar-images-images-src-ui-toolbar-ml-594478369"></a>
### _images

```ml
_images
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L28)

<a id="global-global-ui-toolbar-last-last-src-ui-toolbar-ml-1237617681"></a>
### _last

```ml
_last
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L189)

<a id="global-global-ui-toolbar-texts-texts-src-ui-toolbar-ml-1355500923"></a>
### _texts

```ml
_texts
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L30)

<a id="global-global-ui-toolbar-tools-tools-src-ui-toolbar-ml-1270977493"></a>
### _tools

```ml
_tools
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L31)

<a id="global-global-ui-toolbar-tooltip-tooltip-src-ui-toolbar-ml-1099239965"></a>
### _tooltip

```ml
_tooltip
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L29)

<a id="function-function-ui-toolbar-create-function-create-hwnd-font-commands-src-ui-toolbar-ml-530779287"></a>
### create

```ml
function create(hwnd, font, commands)
```

Create the workspace command buttons and attach accessible names and tooltips.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | MiniGui workspace window. |
| `font` | `dynamic` | — | UI font used for labels. |
| `commands` | `dynamic` | — | Ordered ID and label pairs. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L138)

<a id="extern_function-extern-function-ui-toolbar-createcompatiblebitmap-extern-function-createcompatiblebitmap-dc-as-ptr-width-as-int-height-as-int-from-gdi32-dll-returns-ptr-src-ui-toolbar-ml-340301130"></a>
### CreateCompatibleBitmap

```ml
extern function CreateCompatibleBitmap(dc as ptr, width as int, height as int) from "gdi32.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dc` | `ptr` | — |  |
| `width` | `int` | — |  |
| `height` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L16)

<a id="extern_function-extern-function-ui-toolbar-createcompatibledc-extern-function-createcompatibledc-dc-as-ptr-from-gdi32-dll-returns-ptr-src-ui-toolbar-ml-1922539381"></a>
### CreateCompatibleDC

```ml
extern function CreateCompatibleDC(dc as ptr) from "gdi32.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dc` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L14)

<a id="extern_function-extern-function-ui-toolbar-deletedc-extern-function-deletedc-dc-as-ptr-from-gdi32-dll-returns-bool-src-ui-toolbar-ml-1972947019"></a>
### DeleteDC

```ml
extern function DeleteDC(dc as ptr) from "gdi32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dc` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L18)

<a id="function-function-ui-toolbar-dispose-function-dispose-src-ui-toolbar-ml-1307398421"></a>
### dispose

```ml
function dispose()
```

Release the bitmaps after the last toolbar button is destroyed.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L115)

<a id="extern_function-extern-function-ui-toolbar-getsyscolor-extern-function-getsyscolor-index-as-int-from-user32-dll-returns-u32-src-ui-toolbar-ml-2131371084"></a>
### GetSysColor

```ml
extern function GetSysColor(index as int) from "user32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L24)

<a id="extern_function-extern-function-ui-toolbar-gettextextentpoint32w-extern-function-gettextextentpoint32w-dc-as-ptr-text-as-wstr-n-as-int-size-as-bytes-from-gdi32-dll-returns-bool-src-ui-toolbar-ml-1960413755"></a>
### GetTextExtentPoint32W

```ml
extern function GetTextExtentPoint32W(dc as ptr, text as wstr, n as int, size as bytes) from "gdi32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dc` | `ptr` | — |  |
| `text` | `wstr` | — |  |
| `n` | `int` | — |  |
| `size` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L26)

<a id="extern_function-extern-function-ui-toolbar-getwindowlongw-extern-function-getwindowlongw-hwnd-as-ptr-index-as-int-from-user32-dll-returns-u32-src-ui-toolbar-ml-861800089"></a>
### GetWindowLongW

```ml
extern function GetWindowLongW(hwnd as ptr, index as int) from "user32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L20)

<a id="extern_function-extern-function-ui-toolbar-setwindowlongw-extern-function-setwindowlongw-hwnd-as-ptr-index-as-int-value-as-u32-from-user32-dll-returns-u32-src-ui-toolbar-ml-87305794"></a>
### SetWindowLongW

```ml
extern function SetWindowLongW(hwnd as ptr, index as int, value as u32) from "user32.dll" returns u32
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `index` | `int` | — |  |
| `value` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L22)

<a id="function-function-ui-toolbar-update-function-update-st-src-ui-toolbar-ml-1738057318"></a>
### update

```ml
function update(st)
```

Project changes and competing jobs are unavailable while a job runs. Editing and saving stay available for the next build.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/toolbar.ml#L194)
