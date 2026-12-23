# `src/ui/desktop.ml`

[Home](README.md) · [Files](Files.md)

MiniGui window lifetime, controls and event delivery for the IDE.

Package: [`ui.desktop`](Package-ui-desktop-625834853.md)

Reachable from entry: **yes**

## Imports

- `MiniGuiLib/minigui.ml` as `gui` → `../MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)

## Declarations

<a id="function-function-ui-desktop-action-function-action-notification-event-src-ui-desktop-ml-1681533748"></a>
### _action

```ml
function _action(notification, event)
```

Let the IDE process actions after MiniGui returns from its native callback. This keeps file I/O, dialogs and command execution outside the window proc. Queue a bound action for the IDE controller after the native callback returns.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `notification` | `dynamic` | — | Notification code to encode with the command. |
| `event` | `dynamic` | — | MiniGui event containing the source control. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L60)

<a id="global-global-ui-desktop-app-app-src-ui-desktop-ml-385494375"></a>
### _app

```ml
_app
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L13)

<a id="global-global-ui-desktop-brush-brush-src-ui-desktop-ml-1868566377"></a>
### _brush

```ml
_brush
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L16)

<a id="function-function-ui-desktop-close-function-close-context-event-src-ui-desktop-ml-1766478164"></a>
### _close

```ml
function _close(context, event)
```

Defer closing until the IDE has checked for unsaved documents.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `context` | `dynamic` | — | Unused callback context. |
| `event` | `dynamic` | — | MiniGui event containing the source control. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L68)

<a id="global-global-ui-desktop-dark-dark-src-ui-desktop-ml-1352273479"></a>
### _dark

```ml
_dark
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L15)

<a id="function-function-ui-desktop-menu-function-menu-first-event-src-ui-desktop-ml-1851289701"></a>
### _menu

```ml
function _menu(first, event)
```

Translate a selected menu caption to its command identifier.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `first` | `dynamic` | — | Command range and corresponding menu captions. |
| `event` | `dynamic` | — | MiniGui event containing the source control. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L76)

<a id="global-global-ui-desktop-serial-serial-src-ui-desktop-ml-1615229107"></a>
### _serial

```ml
_serial
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L14)

<a id="function-function-ui-desktop-window-function-window-hwnd-src-ui-desktop-ml-741791076"></a>
### _window

```ml
function _window(hwnd)
```

Look up a mounted MiniGui window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L106)

<a id="function-function-ui-desktop-about-function-about-src-ui-desktop-ml-1338640097"></a>
### about

```ml
function about()
```

Show application information in a MiniGui message dialog.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L261)

<a id="function-function-ui-desktop-application-function-application-src-ui-desktop-ml-1447720091"></a>
### application

```ml
function application()
```

Return the current MiniGui application for additional workspace controls.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L398)

<a id="function-function-ui-desktop-bounds-function-bounds-hwnd-x-y-w-h-src-ui-desktop-ml-737415094"></a>
### bounds

```ml
function bounds(hwnd, x, y, w, h)
```

Place a control in client coordinates, clamping dimensions to one pixel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |
| `x` | `dynamic` | — | Left position in client pixels. |
| `y` | `dynamic` | — | Top position in client pixels. |
| `w` | `dynamic` | — | Control width in pixels. |
| `h` | `dynamic` | — | Control height in pixels. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L244)

<a id="function-function-ui-desktop-colors-function-colors-hwnd-fg-bg-src-ui-desktop-ml-587933502"></a>
### colors

```ml
function colors(hwnd, fg, bg)
```

Set MiniGui foreground and background colors.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |
| `fg` | `dynamic` | — | Foreground in hexadecimal RGB. |
| `bg` | `dynamic` | — | Background in hexadecimal RGB. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L254)

<a id="function-function-ui-desktop-control-function-control-hwnd-src-ui-desktop-ml-1031874312"></a>
### control

```ml
function control(hwnd)
```

Find a mounted MiniGui control by its backend handle.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L212)

<a id="function-function-ui-desktop-dialog-function-dialog-title-width-height-src-ui-desktop-ml-572703096"></a>
### dialog

```ml
function dialog(title, width, height)
```

Create a secondary window with the requested client area.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `title` | `dynamic` | — | Dialog caption. |
| `width` | `dynamic` | — | Available width in pixels. |
| `height` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L149)

<a id="function-function-ui-desktop-dispose-function-dispose-src-ui-desktop-ml-180280469"></a>
### dispose

```ml
function dispose()
```

Release application windows, callbacks and shared MiniGui resources.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L204)

<a id="extern_function-extern-function-ui-desktop-enablewindow-extern-function-enablewindow-hwnd-as-ptr-enabled-as-bool-from-user32-dll-returns-bool-src-ui-desktop-ml-1518551833"></a>
### EnableWindow

```ml
extern function EnableWindow(hwnd as ptr, enabled as bool) from "user32.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `enabled` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L53)

<a id="function-function-ui-desktop-finishdialog-function-finishdialog-hwnd-src-ui-desktop-ml-917235050"></a>
### finishDialog

```ml
function finishDialog(hwnd)
```

Release the modal controls and their bindings, then restore workspace input.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L172)

<a id="function-function-ui-desktop-menuanchor-function-menuanchor-hwnd-index-src-ui-desktop-ml-350420918"></a>
### menuAnchor

```ml
function menuAnchor(hwnd, index)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — |  |
| `index` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L289)

<a id="function-function-ui-desktop-menubar-function-menubar-hwnd-font-names-first-src-ui-desktop-ml-377226323"></a>
### menuBar

```ml
function menuBar(hwnd, font, names, first)
```

Bind the shared menu bar to the workspace command range.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |
| `font` | `dynamic` | — | Shared font handle or void. |
| `names` | `dynamic` | — | Ordered menu captions. |
| `first` | `dynamic` | — | First command identifier in menu order. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L278)

<a id="function-function-ui-desktop-release-function-release-hwnd-src-ui-desktop-ml-1600503512"></a>
### release

```ml
function release(hwnd)
```

Unmount a cached document control and detach its event bindings.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L226)

<a id="extern_function-extern-function-ui-desktop-setclasslongptrw-extern-function-setclasslongptrw-hwnd-as-ptr-index-as-int-value-as-ptr-from-user32-dll-returns-ptr-src-ui-desktop-ml-1374308290"></a>
### SetClassLongPtrW

```ml
extern function SetClassLongPtrW(hwnd as ptr, index as int, value as ptr) from "user32.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `index` | `int` | — |  |
| `value` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L28)

<a id="function-function-ui-desktop-show-function-show-hwnd-src-ui-desktop-ml-1395200094"></a>
### show

```ml
function show(hwnd)
```

Apply dialog colors and show a fully populated MiniGui window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L116)

<a id="function-function-ui-desktop-start-function-start-src-ui-desktop-ml-416477423"></a>
### start

```ml
function start()
```

Create the MiniGui application and its initially hidden workspace.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L88)

<a id="function-function-ui-desktop-theme-function-theme-dark-src-ui-desktop-ml-382479021"></a>
### theme

```ml
function theme(dark)
```

The MiniGui Windows class owns the workspace and every custom dialog. A class brush paints the gaps without an overlapping, input-blocking label. Set the shared background for MiniGui workspace and dialog windows.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dark` | `dynamic` | — | Whether the dark theme is active. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L34)

<a id="function-function-ui-desktop-title-function-title-value-src-ui-desktop-ml-717195622"></a>
### title

```ml
function title(value)
```

Update the workspace caption for the active project and document.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `value` | `dynamic` | — | New property value. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L268)

<a id="function-function-ui-desktop-visible-function-visible-hwnd-value-src-ui-desktop-ml-2881345"></a>
### visible

```ml
function visible(hwnd, value)
```

Change the visibility of one mounted control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |
| `value` | `dynamic` | — | New property value. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L234)

<a id="function-function-ui-desktop-widget-function-widget-hwnd-kind-id-text-font-x-0-y-0-w-10-h-10-src-ui-desktop-ml-1451952363"></a>
### widget

```ml
function widget(hwnd, kind, id, text, font, x = 0, y = 0, w = 10, h = 10)
```

Explicit command IDs keep menu, keyboard and control actions identical. Unnamed controls use a separate range to avoid colliding with those IDs. Create a MiniGui widget and return its handle for native editor operations.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |
| `kind` | `dynamic` | — | IDE control role. |
| `id` | `dynamic` | — | Command identifier or zero for an anonymous control. |
| `text` | `dynamic` | — | Initial control text. |
| `font` | `dynamic` | — | Shared font handle or void. |
| `x` | `dynamic` | <code>0</code> | Left position in client pixels. |
| `y` | `dynamic` | <code>0</code> | Top position in client pixels. |
| `w` | `dynamic` | <code>10</code> | Control width in pixels. |
| `h` | `dynamic` | <code>10</code> | Control height in pixels. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/desktop.ml#L326)
