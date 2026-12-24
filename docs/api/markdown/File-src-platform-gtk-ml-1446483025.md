# `src/platform/gtk.ml`

[Home](README.md) · [Files](Files.md)

MiniGui GTK implementation of the IDE's window and editor operations.

Package: [`platform.gtk`](Package-platform-gtk-2045613636.md)

Reachable from entry: **no**

## Imports

- `MiniGuiLib/minigui.ml` as `gui` → `../MiniGui/MiniGuiLib/minigui.ml` — external dependency

## Declarations

<a id="global-global-platform-gtk-app-app-src-platform-gtk-ml-913805313"></a>
### _app

```ml
_app
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L241)

<a id="extern_function-extern-function-platform-gtk-append-output-extern-function-append-output-hwnd-as-ptr-text-as-cstr-from-origin-libminigui-gtk-so-symbol-ide-append-output-returns-void-src-platform-gtk-ml-1230764031"></a>
### append_output

```ml
extern function append_output(hwnd as ptr, text as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_append_output" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `text` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L189)

<a id="function-function-platform-gtk-attach-function-attach-app-src-platform-gtk-ml-1683836602"></a>
### attach

```ml
function attach(app)
```

Attach the MiniGui application to the shared controller loop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `app` | `dynamic` | — | MiniGui application instance. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L245)

<a id="function-function-platform-gtk-client-size-function-client-size-hwnd-src-platform-gtk-ml-936125604"></a>
### client_size

```ml
function client_size(hwnd)
```

Measure the usable width and height in client pixels.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L281)

<a id="function-function-platform-gtk-combo-add-function-combo-add-hwnd-value-src-platform-gtk-ml-1563794771"></a>
### combo_add

```ml
function combo_add(hwnd, value)
```

Append a choice to the drop-down list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |
| `value` | `dynamic` | — | Display text for the new item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L426)

<a id="function-function-platform-gtk-combo-getsel-function-combo-getsel-hwnd-src-platform-gtk-ml-606198178"></a>
### combo_getsel

```ml
function combo_getsel(hwnd)
```

Read the index of the selected choice.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L432)

<a id="function-function-platform-gtk-combo-setsel-function-combo-setsel-hwnd-value-src-platform-gtk-ml-1732453731"></a>
### combo_setsel

```ml
function combo_setsel(hwnd, value)
```

Select an option in the drop-down list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |
| `value` | `dynamic` | — | Zero-based selection index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L439)

<a id="extern_function-extern-function-platform-gtk-completion-keys-extern-function-completion-keys-active-as-bool-from-origin-libminigui-gtk-so-symbol-ide-completion-keys-returns-void-src-platform-gtk-ml-407844480"></a>
### completion_keys

```ml
extern function completion_keys(active as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_completion_keys" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `active` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L15)

<a id="extern_function-extern-function-platform-gtk-create-directory-extern-function-create-directory-path-as-cstr-from-origin-libminiide-so-symbol-ide-mkdir-returns-bool-src-platform-gtk-ml-1500363267"></a>
### create_directory

```ml
extern function create_directory(path as cstr) from "$ORIGIN/libminiide.so" symbol "ide_mkdir" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L237)

<a id="extern_function-extern-function-platform-gtk-create-menu-extern-function-create-menu-from-origin-libminigui-gtk-so-symbol-ide-create-menu-returns-ptr-src-platform-gtk-ml-1765662797"></a>
### create_menu

```ml
extern function create_menu() from "$ORIGIN/libminigui_gtk.so" symbol "ide_create_menu" returns ptr
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L225)

<a id="extern_function-extern-function-platform-gtk-create-popup-menu-extern-function-create-popup-menu-from-origin-libminigui-gtk-so-symbol-ide-create-popup-menu-returns-ptr-src-platform-gtk-ml-2136179424"></a>
### create_popup_menu

```ml
extern function create_popup_menu() from "$ORIGIN/libminigui_gtk.so" symbol "ide_create_popup_menu" returns ptr
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L227)

<a id="extern_function-extern-function-platform-gtk-cursor-extern-function-cursor-arg0-as-cstr-from-origin-libminigui-gtk-so-symbol-ide-cursor-returns-void-src-platform-gtk-ml-2082420543"></a>
### cursor

```ml
extern function cursor(arg0 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_cursor" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L123)

<a id="function-function-platform-gtk-destroy-menu-function-destroy-menu-hwnd-src-platform-gtk-ml-1859834194"></a>
### destroy_menu

```ml
function destroy_menu(hwnd)
```

Release the native popup menu.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L372)

<a id="extern_function-extern-function-platform-gtk-destroymenu-extern-function-destroymenu-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-destroymenu-returns-void-src-platform-gtk-ml-1078425172"></a>
### DestroyMenu

```ml
extern function DestroyMenu(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_DestroyMenu" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L235)

<a id="extern_function-extern-function-platform-gtk-dimension-extern-function-dimension-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-dimension-returns-int-src-platform-gtk-ml-949761"></a>
### dimension

```ml
extern function dimension(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_dimension" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L119)

<a id="function-function-platform-gtk-dispatch-event-function-dispatch-event-msg-src-platform-gtk-ml-160275892"></a>
### dispatch_event

```ml
function dispatch_event(msg)
```

GTK has already dispatched native events during Application.pump.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `msg` | `dynamic` | — | Native event buffer. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L263)

<a id="extern_function-extern-function-platform-gtk-divider-capture-extern-function-divider-capture-hwnd-as-ptr-mode-as-int-from-origin-libminigui-gtk-so-symbol-ide-divider-capture-returns-void-src-platform-gtk-ml-22751252"></a>
### divider_capture

```ml
extern function divider_capture(hwnd as ptr, mode as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_divider_capture" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `mode` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L127)

<a id="extern_function-extern-function-platform-gtk-divider-cursor-extern-function-divider-cursor-hwnd-as-ptr-mode-as-int-from-origin-libminigui-gtk-so-symbol-ide-divider-cursor-returns-void-src-platform-gtk-ml-1529601590"></a>
### divider_cursor

```ml
extern function divider_cursor(hwnd as ptr, mode as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_divider_cursor" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `mode` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L125)

<a id="extern_function-extern-function-platform-gtk-edit-char-from-pos-extern-function-edit-char-from-pos-arg0-as-ptr-arg1-as-int-arg2-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-char-from-pos-returns-int-src-platform-gtk-ml-244542600"></a>
### edit_char_from_pos

```ml
extern function edit_char_from_pos(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_char_from_pos" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L179)

<a id="extern_function-extern-function-platform-gtk-edit-copy-extern-function-edit-copy-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-copy-returns-void-src-platform-gtk-ml-2100469105"></a>
### edit_copy

```ml
extern function edit_copy(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_copy" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L191)

<a id="extern_function-extern-function-platform-gtk-edit-cut-extern-function-edit-cut-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-cut-returns-void-src-platform-gtk-ml-1940716360"></a>
### edit_cut

```ml
extern function edit_cut(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_cut" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L193)

<a id="extern_function-extern-function-platform-gtk-edit-first-visible-line-extern-function-edit-first-visible-line-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-first-visible-line-returns-int-src-platform-gtk-ml-1879683393"></a>
### edit_first_visible_line

```ml
extern function edit_first_visible_line(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_first_visible_line" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L183)

<a id="function-function-platform-gtk-edit-get-scroll-pos-function-edit-get-scroll-pos-hwnd-src-platform-gtk-ml-41914202"></a>
### edit_get_scroll_pos

```ml
function edit_get_scroll_pos(hwnd)
```

Read the horizontal and vertical text view offsets.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L308)

<a id="extern_function-extern-function-platform-gtk-edit-get-text-extern-function-edit-get-text-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-get-text-returns-cstr-src-platform-gtk-ml-1247982696"></a>
### edit_get_text

```ml
extern function edit_get_text(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_get_text" returns cstr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L153)

<a id="function-function-platform-gtk-edit-getsel-function-edit-getsel-hwnd-src-platform-gtk-ml-1150580712"></a>
### edit_getsel

```ml
function edit_getsel(hwnd)
```

Read both ends of the text selection.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L302)

<a id="extern_function-extern-function-platform-gtk-edit-is-modified-extern-function-edit-is-modified-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-is-modified-returns-bool-src-platform-gtk-ml-1412709220"></a>
### edit_is_modified

```ml
extern function edit_is_modified(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_is_modified" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L167)

<a id="extern_function-extern-function-platform-gtk-edit-line-count-extern-function-edit-line-count-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-line-count-returns-int-src-platform-gtk-ml-386535597"></a>
### edit_line_count

```ml
extern function edit_line_count(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_count" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L173)

<a id="extern_function-extern-function-platform-gtk-edit-line-from-char-extern-function-edit-line-from-char-arg0-as-ptr-arg1-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-line-from-char-returns-int-src-platform-gtk-ml-1197502625"></a>
### edit_line_from_char

```ml
extern function edit_line_from_char(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_from_char" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L177)

<a id="extern_function-extern-function-platform-gtk-edit-line-from-pos-extern-function-edit-line-from-pos-arg0-as-ptr-arg1-as-int-arg2-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-line-from-pos-returns-int-src-platform-gtk-ml-490257658"></a>
### edit_line_from_pos

```ml
extern function edit_line_from_pos(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_from_pos" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L181)

<a id="extern_function-extern-function-platform-gtk-edit-line-index-extern-function-edit-line-index-arg0-as-ptr-arg1-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-line-index-returns-int-src-platform-gtk-ml-539636550"></a>
### edit_line_index

```ml
extern function edit_line_index(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_index" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L175)

<a id="extern_function-extern-function-platform-gtk-edit-line-offset-extern-function-edit-line-offset-hwnd-as-ptr-line-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-line-offset-returns-int-src-platform-gtk-ml-878489625"></a>
### edit_line_offset

```ml
extern function edit_line_offset(hwnd as ptr, line as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_line_offset" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `line` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L185)

<a id="extern_function-extern-function-platform-gtk-edit-paste-extern-function-edit-paste-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-paste-returns-void-src-platform-gtk-ml-121429645"></a>
### edit_paste

```ml
extern function edit_paste(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_paste" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L195)

<a id="extern_function-extern-function-platform-gtk-edit-replace-sel-extern-function-edit-replace-sel-arg0-as-ptr-arg1-as-cstr-from-origin-libminigui-gtk-so-symbol-ide-edit-replace-sel-returns-void-src-platform-gtk-ml-861369948"></a>
### edit_replace_sel

```ml
extern function edit_replace_sel(arg0 as ptr, arg1 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_replace_sel" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L199)

<a id="extern_function-extern-function-platform-gtk-edit-row-extern-function-edit-row-hwnd-as-ptr-line-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-row-returns-cstr-src-platform-gtk-ml-1124627572"></a>
### edit_row

```ml
extern function edit_row(hwnd as ptr, line as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_row" returns cstr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `line` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L187)

<a id="extern_function-extern-function-platform-gtk-edit-scroll-caret-extern-function-edit-scroll-caret-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-scroll-caret-returns-void-src-platform-gtk-ml-1395158193"></a>
### edit_scroll_caret

```ml
extern function edit_scroll_caret(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_scroll_caret" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L159)

<a id="extern_function-extern-function-platform-gtk-edit-scroll-lines-extern-function-edit-scroll-lines-arg0-as-ptr-arg1-as-int-arg2-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-scroll-lines-returns-void-src-platform-gtk-ml-1131169158"></a>
### edit_scroll_lines

```ml
extern function edit_scroll_lines(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_scroll_lines" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L165)

<a id="extern_function-extern-function-platform-gtk-edit-select-all-extern-function-edit-select-all-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-edit-select-all-returns-void-src-platform-gtk-ml-415698468"></a>
### edit_select_all

```ml
extern function edit_select_all(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_select_all" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L197)

<a id="extern_function-extern-function-platform-gtk-edit-set-background-extern-function-edit-set-background-arg0-as-ptr-arg1-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-set-background-returns-void-src-platform-gtk-ml-244212651"></a>
### edit_set_background

```ml
extern function edit_set_background(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_background" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L149)

<a id="extern_function-extern-function-platform-gtk-edit-set-modified-extern-function-edit-set-modified-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-edit-set-modified-returns-void-src-platform-gtk-ml-1446509157"></a>
### edit_set_modified

```ml
extern function edit_set_modified(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_modified" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L169)

<a id="extern_function-extern-function-platform-gtk-edit-set-readonly-extern-function-edit-set-readonly-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-edit-set-readonly-returns-void-src-platform-gtk-ml-79822380"></a>
### edit_set_readonly

```ml
extern function edit_set_readonly(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_readonly" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L171)

<a id="extern_function-extern-function-platform-gtk-edit-set-redraw-extern-function-edit-set-redraw-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-edit-set-redraw-returns-void-src-platform-gtk-ml-1462897717"></a>
### edit_set_redraw

```ml
extern function edit_set_redraw(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_redraw" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L201)

<a id="extern_function-extern-function-platform-gtk-edit-set-scroll-pos-extern-function-edit-set-scroll-pos-arg0-as-ptr-arg1-as-int-arg2-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-set-scroll-pos-returns-void-src-platform-gtk-ml-1719242922"></a>
### edit_set_scroll_pos

```ml
extern function edit_set_scroll_pos(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_set_scroll_pos" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L163)

<a id="extern_function-extern-function-platform-gtk-edit-setsel-extern-function-edit-setsel-arg0-as-ptr-arg1-as-int-arg2-as-int-from-origin-libminigui-gtk-so-symbol-ide-edit-setsel-returns-void-src-platform-gtk-ml-1266353023"></a>
### edit_setsel

```ml
extern function edit_setsel(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_edit_setsel" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L157)

<a id="extern_function-extern-function-platform-gtk-editor-length-extern-function-editor-length-hwnd-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-editor-length-returns-int-src-platform-gtk-ml-980228777"></a>
### editor_length

```ml
extern function editor_length(hwnd as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_editor_length" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L12)

<a id="constant-constant-platform-gtk-en-change-const-en-change-768-src-platform-gtk-ml-289795191"></a>
### EN_CHANGE

```ml
const EN_CHANGE = 768
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L91)

<a id="function-function-platform-gtk-event-modifier-function-event-modifier-vk-src-platform-gtk-ml-971195666"></a>
### event_modifier

```ml
function event_modifier(vk)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `vk` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L18)

<a id="extern_function-extern-function-platform-gtk-focus-control-extern-function-focus-control-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-focus-control-returns-void-src-platform-gtk-ml-2058916311"></a>
### focus_control

```ml
extern function focus_control(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_focus_control" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L129)

<a id="function-function-platform-gtk-get-control-text-function-get-control-text-hwnd-src-platform-gtk-ml-1959226838"></a>
### get_control_text

```ml
function get_control_text(hwnd)
```

Read the current text from a MiniGui control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L366)

<a id="extern_function-extern-function-platform-gtk-has-focus-extern-function-has-focus-hwnd-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-has-focus-returns-bool-src-platform-gtk-ml-1763855349"></a>
### has_focus

```ml
extern function has_focus(hwnd as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_has_focus" returns bool
```

Query keyboard focus on the underlying GTK widget.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — | Window or control handle. |


**Returns:** True for the focused control.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L288)

<a id="constant-constant-platform-gtk-idyes-const-idyes-6-src-platform-gtk-ml-314261066"></a>
### IDYES

```ml
const IDYES = 6
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L29)

<a id="extern_function-extern-function-platform-gtk-invalidate-extern-function-invalidate-arg0-as-ptr-arg1-as-ptr-arg2-as-bool-from-origin-libminigui-gtk-so-symbol-ide-invalidate-returns-void-src-platform-gtk-ml-1953963499"></a>
### invalidate

```ml
extern function invalidate(arg0 as ptr, arg1 as ptr, arg2 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_invalidate" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `ptr` | — |  |
| `arg2` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L133)

<a id="function-function-platform-gtk-is-alive-function-is-alive-hwnd-src-platform-gtk-ml-1622797210"></a>
### is_alive

```ml
function is_alive(hwnd)
```

Check whether the native control still exists.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L360)

<a id="extern_function-extern-function-platform-gtk-key-down-extern-function-key-down-arg0-as-int-from-origin-libminigui-gtk-so-symbol-ide-key-down-returns-bool-src-platform-gtk-ml-1180021854"></a>
### key_down

```ml
extern function key_down(arg0 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_key_down" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L111)

<a id="constant-constant-platform-gtk-lbn-dblclk-const-lbn-dblclk-2-src-platform-gtk-ml-1806454950"></a>
### LBN_DBLCLK

```ml
const LBN_DBLCLK = 2
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L90)

<a id="constant-constant-platform-gtk-lbn-selchange-const-lbn-selchange-1-src-platform-gtk-ml-539238299"></a>
### LBN_SELCHANGE

```ml
const LBN_SELCHANGE = 1
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L89)

<a id="function-function-platform-gtk-listbox-add-function-listbox-add-hwnd-value-src-platform-gtk-ml-1515649013"></a>
### listbox_add

```ml
function listbox_add(hwnd, value)
```

Append a row to the list.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |
| `value` | `dynamic` | — | Display text for the new item. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L406)

<a id="function-function-platform-gtk-listbox-getsel-function-listbox-getsel-hwnd-src-platform-gtk-ml-1036918298"></a>
### listbox_getsel

```ml
function listbox_getsel(hwnd)
```

Read the selected list row index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L412)

<a id="function-function-platform-gtk-listbox-reset-function-listbox-reset-hwnd-src-platform-gtk-ml-2019570068"></a>
### listbox_reset

```ml
function listbox_reset(hwnd)
```

Remove list rows before repopulating a results view.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L384)

<a id="function-function-platform-gtk-listbox-setsel-function-listbox-setsel-hwnd-value-src-platform-gtk-ml-1631933091"></a>
### listbox_setsel

```ml
function listbox_setsel(hwnd, value)
```

Select a list row by index.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |
| `value` | `dynamic` | — | Zero-based selection index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L419)

<a id="function-function-platform-gtk-make-font-function-make-font-height-face-bold-src-platform-gtk-ml-1562809804"></a>
### make_font

```ml
function make_font(height, face, bold)
```

Select the GTK style for interface text, code or the minimap.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `height` | `dynamic` | — | Requested font height. |
| `face` | `dynamic` | — | Requested font family. |
| `bold` | `dynamic` | — | Weight hint from the shared interface. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L324)

<a id="constant-constant-platform-gtk-mb-defbutton2-const-mb-defbutton2-256-src-platform-gtk-ml-287200221"></a>
### MB_DEFBUTTON2

```ml
const MB_DEFBUTTON2 = 256
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L28)

<a id="constant-constant-platform-gtk-mb-iconwarning-const-mb-iconwarning-48-src-platform-gtk-ml-270874228"></a>
### MB_ICONWARNING

```ml
const MB_ICONWARNING = 48
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L27)

<a id="constant-constant-platform-gtk-mb-yesno-const-mb-yesno-4-src-platform-gtk-ml-1791382458"></a>
### MB_YESNO

```ml
const MB_YESNO = 4
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L26)

<a id="extern_function-extern-function-platform-gtk-menu-item-extern-function-menu-item-arg0-as-ptr-arg1-as-int-arg2-as-int-arg3-as-cstr-from-origin-libminigui-gtk-so-symbol-ide-menu-item-returns-void-src-platform-gtk-ml-2001553700"></a>
### menu_item

```ml
extern function menu_item(arg0 as ptr, arg1 as int, arg2 as int, arg3 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_menu_item" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |
| `arg3` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L229)

<a id="extern_function-extern-function-platform-gtk-menu-offset-extern-function-menu-offset-bar-as-ptr-index-as-int-from-origin-libminigui-gtk-so-symbol-ide-menu-offset-returns-int-src-platform-gtk-ml-1290961857"></a>
### menu_offset

```ml
extern function menu_offset(bar as ptr, index as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_menu_offset" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `bar` | `ptr` | — |  |
| `index` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L8)

<a id="extern_function-extern-function-platform-gtk-menu-submenu-extern-function-menu-submenu-arg0-as-ptr-arg1-as-int-arg2-as-ptr-arg3-as-cstr-from-origin-libminigui-gtk-so-symbol-ide-menu-submenu-returns-void-src-platform-gtk-ml-132999129"></a>
### menu_submenu

```ml
extern function menu_submenu(arg0 as ptr, arg1 as int, arg2 as ptr, arg3 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_menu_submenu" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `ptr` | — |  |
| `arg3` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L231)

<a id="function-function-platform-gtk-message-box-function-message-box-hwnd-message-title-flags-src-platform-gtk-ml-1301495880"></a>
### message_box

```ml
function message_box(hwnd, message, title, flags)
```

Show an informational dialog or a confirmation prompt.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |
| `message` | `dynamic` | — | Message to display. |
| `title` | `dynamic` | — | Dialog caption. |
| `flags` | `dynamic` | — | Button and icon options. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L335)

<a id="constant-constant-platform-gtk-mf-popup-const-mf-popup-16-src-platform-gtk-ml-846671897"></a>
### MF_POPUP

```ml
const MF_POPUP = 16
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L94)

<a id="constant-constant-platform-gtk-mf-separator-const-mf-separator-2048-src-platform-gtk-ml-16403094"></a>
### MF_SEPARATOR

```ml
const MF_SEPARATOR = 2048
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L93)

<a id="constant-constant-platform-gtk-mf-string-const-mf-string-0-src-platform-gtk-ml-1594223644"></a>
### MF_STRING

```ml
const MF_STRING = 0
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L92)

<a id="extern_function-extern-function-platform-gtk-modal-extern-function-modal-arg0-as-ptr-arg1-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-modal-returns-void-src-platform-gtk-ml-936110677"></a>
### modal

```ml
extern function modal(arg0 as ptr, arg1 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_modal" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L115)

<a id="function-function-platform-gtk-mouse-client-function-mouse-client-hwnd-src-platform-gtk-ml-468112638"></a>
### mouse_client

```ml
function mouse_client(hwnd)
```

Read pointer coordinates relative to the window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L296)

<a id="function-function-platform-gtk-msg-command-id-function-msg-command-id-msg-src-platform-gtk-ml-501691712"></a>
### msg_command_id

```ml
function msg_command_id(msg)
```

Extract the command identifier from a translated control event.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `msg` | `dynamic` | — | Native event buffer. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L269)

<a id="function-function-platform-gtk-msg-command-notify-function-msg-command-notify-msg-src-platform-gtk-ml-342519004"></a>
### msg_command_notify

```ml
function msg_command_notify(msg)
```

Read the notification code from a command message.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `msg` | `dynamic` | — | Native event buffer. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L275)

<a id="extern_function-extern-function-platform-gtk-msg-hwnd-extern-function-msg-hwnd-arg0-as-bytes-from-origin-libminigui-gtk-so-symbol-ide-msg-hwnd-returns-ptr-src-platform-gtk-ml-612025227"></a>
### msg_hwnd

```ml
extern function msg_hwnd(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_hwnd" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L101)

<a id="extern_function-extern-function-platform-gtk-msg-lparam-x-extern-function-msg-lparam-x-arg0-as-bytes-from-origin-libminigui-gtk-so-symbol-ide-msg-lparam-x-returns-int-src-platform-gtk-ml-1781816673"></a>
### msg_lparam_x

```ml
extern function msg_lparam_x(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_lparam_x" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L107)

<a id="extern_function-extern-function-platform-gtk-msg-lparam-y-extern-function-msg-lparam-y-arg0-as-bytes-from-origin-libminigui-gtk-so-symbol-ide-msg-lparam-y-returns-int-src-platform-gtk-ml-722877446"></a>
### msg_lparam_y

```ml
extern function msg_lparam_y(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_lparam_y" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L109)

<a id="extern_function-extern-function-platform-gtk-msg-message-extern-function-msg-message-arg0-as-bytes-from-origin-libminigui-gtk-so-symbol-ide-msg-message-returns-int-src-platform-gtk-ml-575333264"></a>
### msg_message

```ml
extern function msg_message(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_message" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L103)

<a id="extern_function-extern-function-platform-gtk-msg-wparam-u32-extern-function-msg-wparam-u32-arg0-as-bytes-from-origin-libminigui-gtk-so-symbol-ide-msg-wparam-u32-returns-int-src-platform-gtk-ml-1084193164"></a>
### msg_wparam_u32

```ml
extern function msg_wparam_u32(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_msg_wparam_u32" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L105)

<a id="function-function-platform-gtk-next-event-function-next-event-msg-src-platform-gtk-ml-1055136280"></a>
### next_event

```ml
function next_event(msg)
```

Pump MiniGui callbacks and return one translated event at a time.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `msg` | `dynamic` | — | Native event buffer. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L252)

<a id="function-function-platform-gtk-open-compiler-dialog-function-open-compiler-dialog-hwnd-src-platform-gtk-ml-574284262"></a>
### open_compiler_dialog

```ml
function open_compiler_dialog(hwnd)
```

Select a local compiler executable or script.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L354)

<a id="extern_function-extern-function-platform-gtk-open-external-extern-function-open-external-arg0-as-ptr-arg1-as-cstr-from-origin-libminigui-gtk-so-symbol-ide-open-external-returns-void-src-platform-gtk-ml-559269320"></a>
### open_external

```ml
extern function open_external(arg0 as ptr, arg1 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_open_external" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L117)

<a id="function-function-platform-gtk-open-minilang-file-dialog-function-open-minilang-file-dialog-hwnd-src-platform-gtk-ml-95991914"></a>
### open_minilang_file_dialog

```ml
function open_minilang_file_dialog(hwnd)
```

Choose a classic or modern MiniLang entry point.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L348)

<a id="function-function-platform-gtk-open-project-dialog-function-open-project-dialog-hwnd-src-platform-gtk-ml-636961636"></a>
### open_project_dialog

```ml
function open_project_dialog(hwnd)
```

Choose a MiniIDE project or a MiniPixels manifest.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L342)

<a id="extern_function-extern-function-platform-gtk-output-bottom-extern-function-output-bottom-control-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-output-bottom-returns-void-src-platform-gtk-ml-2059941549"></a>
### output_bottom

```ml
extern function output_bottom(control as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_output_bottom" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `control` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L10)

<a id="extern_function-extern-function-platform-gtk-pointer-pos-extern-function-pointer-pos-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-pointer-pos-returns-int-src-platform-gtk-ml-753982333"></a>
### pointer_pos

```ml
extern function pointer_pos(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_pointer_pos" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L121)

<a id="extern_function-extern-function-platform-gtk-post-event-extern-function-post-event-arg0-as-ptr-arg1-as-int-arg2-as-int-arg3-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-post-event-returns-void-src-platform-gtk-ml-180274752"></a>
### post_event

```ml
extern function post_event(arg0 as ptr, arg1 as int, arg2 as int, arg3 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_post_event" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |
| `arg3` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L97)

<a id="extern_function-extern-function-platform-gtk-pressed-extern-function-pressed-hwnd-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-pressed-returns-bool-src-platform-gtk-ml-705306784"></a>
### pressed

```ml
extern function pressed(hwnd as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_pressed" returns bool
```

Check the primary mouse button in the active IDE window.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — | Window or control handle. |


**Returns:** True during a foreground pointer drag.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L292)

<a id="extern_function-extern-function-platform-gtk-raise-control-extern-function-raise-control-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-raise-control-returns-void-src-platform-gtk-ml-1369354871"></a>
### raise_control

```ml
extern function raise_control(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_raise_control" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L131)

<a id="extern_function-extern-function-platform-gtk-remove-directory-extern-function-remove-directory-path-as-cstr-from-origin-libminiide-so-symbol-ide-rmdir-returns-bool-src-platform-gtk-ml-1275822360"></a>
### remove_directory

```ml
extern function remove_directory(path as cstr) from "$ORIGIN/libminiide.so" symbol "ide_rmdir" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L239)

<a id="function-function-platform-gtk-rgb-function-rgb-r-g-b-src-platform-gtk-ml-774784820"></a>
### rgb

```ml
function rgb(r, g, b)
```

Pack red, green and blue components for the shared theme.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `r` | `dynamic` | — | Red component from 0 to 255. |
| `g` | `dynamic` | — | Green component from 0 to 255. |
| `b` | `dynamic` | — | Blue component from 0 to 255. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L316)

<a id="extern_function-extern-function-platform-gtk-rich-set-all-color-extern-function-rich-set-all-color-arg0-as-ptr-arg1-as-int-from-origin-libminigui-gtk-so-symbol-ide-rich-set-all-color-returns-void-src-platform-gtk-ml-66318188"></a>
### rich_set_all_color

```ml
extern function rich_set_all_color(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_rich_set_all_color" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L203)

<a id="extern_function-extern-function-platform-gtk-rich-set-color-extern-function-rich-set-color-arg0-as-ptr-arg1-as-int-arg2-as-int-arg3-as-int-from-origin-libminigui-gtk-so-symbol-ide-rich-set-color-returns-void-src-platform-gtk-ml-223281805"></a>
### rich_set_color

```ml
extern function rich_set_color(arg0 as ptr, arg1 as int, arg2 as int, arg3 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_rich_set_color" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |
| `arg3` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L207)

<a id="extern_function-extern-function-platform-gtk-rich-set-format-extern-function-rich-set-format-arg0-as-ptr-arg1-as-int-arg2-as-int-arg3-as-int-arg4-as-int-arg5-as-bool-arg6-as-bool-arg7-as-bool-from-origin-libminigui-gtk-so-symbol-ide-rich-set-format-returns-void-src-platform-gtk-ml-1670290872"></a>
### rich_set_format

```ml
extern function rich_set_format(arg0 as ptr, arg1 as int, arg2 as int, arg3 as int, arg4 as int, arg5 as bool, arg6 as bool, arg7 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_rich_set_format" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |
| `arg3` | `int` | — |  |
| `arg4` | `int` | — |  |
| `arg5` | `bool` | — |  |
| `arg6` | `bool` | — |  |
| `arg7` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L205)

<a id="extern_function-extern-function-platform-gtk-scroll-pos-extern-function-scroll-pos-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-scroll-pos-returns-int-src-platform-gtk-ml-1064797811"></a>
### scroll_pos

```ml
extern function scroll_pos(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_scroll_pos" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L161)

<a id="extern_function-extern-function-platform-gtk-selection-end-extern-function-selection-end-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-selection-end-returns-int-src-platform-gtk-ml-416318105"></a>
### selection_end

```ml
extern function selection_end(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_selection_end" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L155)

<a id="extern_function-extern-function-platform-gtk-set-control-dark-theme-extern-function-set-control-dark-theme-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-set-control-dark-theme-returns-void-src-platform-gtk-ml-289330731"></a>
### set_control_dark_theme

```ml
extern function set_control_dark_theme(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_set_control_dark_theme" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L143)

<a id="extern_function-extern-function-platform-gtk-set-control-font-extern-function-set-control-font-arg0-as-ptr-arg1-as-int-from-origin-libminigui-gtk-so-symbol-ide-set-control-font-returns-void-src-platform-gtk-ml-1552662573"></a>
### set_control_font

```ml
extern function set_control_font(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_set_control_font" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L145)

<a id="function-function-platform-gtk-set-cursor-arrow-function-set-cursor-arrow-src-platform-gtk-ml-1712932107"></a>
### set_cursor_arrow

```ml
function set_cursor_arrow()
```

Restore the default pointer shape.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L394)

<a id="function-function-platform-gtk-set-cursor-hand-function-set-cursor-hand-src-platform-gtk-ml-362614333"></a>
### set_cursor_hand

```ml
function set_cursor_hand()
```

Indicate a clickable target with the pointer cursor.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L389)

<a id="function-function-platform-gtk-set-cursor-ibeam-function-set-cursor-ibeam-src-platform-gtk-ml-1600873699"></a>
### set_cursor_ibeam

```ml
function set_cursor_ibeam()
```

Use the text insertion cursor over selectable text.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L399)

<a id="extern_function-extern-function-platform-gtk-set-window-dark-mode-extern-function-set-window-dark-mode-arg0-as-ptr-arg1-as-bool-from-origin-libminigui-gtk-so-symbol-ide-set-window-dark-mode-returns-void-src-platform-gtk-ml-1115313116"></a>
### set_window_dark_mode

```ml
extern function set_window_dark_mode(arg0 as ptr, arg1 as bool) from "$ORIGIN/libminigui_gtk.so" symbol "ide_set_window_dark_mode" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `bool` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L141)

<a id="extern_function-extern-function-platform-gtk-set-window-text-extern-function-set-window-text-arg0-as-ptr-arg1-as-cstr-from-origin-libminigui-gtk-so-symbol-ide-set-window-text-returns-void-src-platform-gtk-ml-839474859"></a>
### set_window_text

```ml
extern function set_window_text(arg0 as ptr, arg1 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_set_window_text" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L151)

<a id="extern_function-extern-function-platform-gtk-show-window-extern-function-show-window-arg0-as-ptr-arg1-as-int-from-origin-libminigui-gtk-so-symbol-ide-show-window-returns-void-src-platform-gtk-ml-498291661"></a>
### show_window

```ml
extern function show_window(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_show_window" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L135)

<a id="extern_function-extern-function-platform-gtk-sleep-ms-extern-function-sleep-ms-arg0-as-int-from-origin-libminigui-gtk-so-symbol-ide-sleep-ms-returns-void-src-platform-gtk-ml-1661125356"></a>
### sleep_ms

```ml
extern function sleep_ms(arg0 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_sleep_ms" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L139)

<a id="constant-constant-platform-gtk-sw-maximize-const-sw-maximize-3-src-platform-gtk-ml-1776672853"></a>
### SW_MAXIMIZE

```ml
const SW_MAXIMIZE = 3
```

Controller event codes, key identifiers and menu options.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L23)

<a id="constant-constant-platform-gtk-sw-minimize-const-sw-minimize-6-src-platform-gtk-ml-1014971178"></a>
### SW_MINIMIZE

```ml
const SW_MINIMIZE = 6
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L24)

<a id="constant-constant-platform-gtk-sw-restore-const-sw-restore-9-src-platform-gtk-ml-1268059215"></a>
### SW_RESTORE

```ml
const SW_RESTORE = 9
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L25)

<a id="extern_function-extern-function-platform-gtk-tab-clear-extern-function-tab-clear-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-tab-clear-returns-void-src-platform-gtk-ml-462798656"></a>
### tab_clear

```ml
extern function tab_clear(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tab_clear" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L221)

<a id="extern_function-extern-function-platform-gtk-tab-hit-test-extern-function-tab-hit-test-arg0-as-ptr-arg1-as-int-arg2-as-int-from-origin-libminigui-gtk-so-symbol-ide-tab-hit-test-returns-int-src-platform-gtk-ml-944751629"></a>
### tab_hit_test

```ml
extern function tab_hit_test(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tab_hit_test" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L223)

<a id="extern_function-extern-function-platform-gtk-take-extern-function-take-arg0-as-bytes-from-origin-libminigui-gtk-so-symbol-ide-take-returns-bool-src-platform-gtk-ml-1360828473"></a>
### take

```ml
extern function take(arg0 as bytes) from "$ORIGIN/libminigui_gtk.so" symbol "ide_take" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L99)

<a id="constant-constant-platform-gtk-tcn-selchange-const-tcn-selchange-551-src-platform-gtk-ml-1597040592"></a>
### TCN_SELCHANGE

```ml
const TCN_SELCHANGE = -551
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L88)

<a id="extern_function-extern-function-platform-gtk-ticks-ms-extern-function-ticks-ms-from-origin-libminigui-gtk-so-symbol-ide-ticks-ms-returns-int-src-platform-gtk-ml-1907156195"></a>
### ticks_ms

```ml
extern function ticks_ms() from "$ORIGIN/libminigui_gtk.so" symbol "ide_ticks_ms" returns int
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L137)

<a id="extern_function-extern-function-platform-gtk-track-popup-extern-function-track-popup-arg0-as-ptr-arg1-as-ptr-arg2-as-int-arg3-as-int-from-origin-libminigui-gtk-so-symbol-ide-track-popup-returns-int-src-platform-gtk-ml-1142511048"></a>
### track_popup

```ml
extern function track_popup(arg0 as ptr, arg1 as ptr, arg2 as int, arg3 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_track_popup" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `ptr` | — |  |
| `arg2` | `int` | — |  |
| `arg3` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L233)

<a id="function-function-platform-gtk-tree-clear-function-tree-clear-hwnd-src-platform-gtk-ml-1104127290"></a>
### tree_clear

```ml
function tree_clear(hwnd)
```

Remove all project tree nodes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L378)

<a id="extern_function-extern-function-platform-gtk-tree-expand-extern-function-tree-expand-arg0-as-ptr-arg1-as-int-from-origin-libminigui-gtk-so-symbol-ide-tree-expand-returns-void-src-platform-gtk-ml-1892812778"></a>
### tree_expand

```ml
extern function tree_expand(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_expand" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L215)

<a id="extern_function-extern-function-platform-gtk-tree-expanded-extern-function-tree-expanded-hwnd-as-ptr-item-as-int-from-origin-libminigui-gtk-so-symbol-ide-tree-expanded-returns-bool-src-platform-gtk-ml-837656118"></a>
### tree_expanded

```ml
extern function tree_expanded(hwnd as ptr, item as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_expanded" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `ptr` | — |  |
| `item` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L217)

<a id="extern_function-extern-function-platform-gtk-tree-get-selection-extern-function-tree-get-selection-arg0-as-ptr-from-origin-libminigui-gtk-so-symbol-ide-tree-get-selection-returns-int-src-platform-gtk-ml-1971312802"></a>
### tree_get_selection

```ml
extern function tree_get_selection(arg0 as ptr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_get_selection" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L211)

<a id="extern_function-extern-function-platform-gtk-tree-hit-test-extern-function-tree-hit-test-arg0-as-ptr-arg1-as-int-arg2-as-int-from-origin-libminigui-gtk-so-symbol-ide-tree-hit-test-returns-int-src-platform-gtk-ml-1788241800"></a>
### tree_hit_test

```ml
extern function tree_hit_test(arg0 as ptr, arg1 as int, arg2 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_hit_test" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L213)

<a id="extern_function-extern-function-platform-gtk-tree-insert-extern-function-tree-insert-arg0-as-ptr-arg1-as-int-arg2-as-cstr-arg3-as-int-arg4-as-int-from-origin-libminigui-gtk-so-symbol-ide-tree-insert-returns-int-src-platform-gtk-ml-507685469"></a>
### tree_insert

```ml
extern function tree_insert(arg0 as ptr, arg1 as int, arg2 as cstr, arg3 as int, arg4 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_insert" returns int
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `cstr` | — |  |
| `arg3` | `int` | — |  |
| `arg4` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L209)

<a id="extern_function-extern-function-platform-gtk-tree-select-extern-function-tree-select-arg0-as-ptr-arg1-as-int-from-origin-libminigui-gtk-so-symbol-ide-tree-select-returns-void-src-platform-gtk-ml-1760035590"></a>
### tree_select

```ml
extern function tree_select(arg0 as ptr, arg1 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_select" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L219)

<a id="extern_function-extern-function-platform-gtk-tree-set-colors-extern-function-tree-set-colors-arg0-as-ptr-arg1-as-int-arg2-as-int-arg3-as-int-from-origin-libminigui-gtk-so-symbol-ide-tree-set-colors-returns-void-src-platform-gtk-ml-810238824"></a>
### tree_set_colors

```ml
extern function tree_set_colors(arg0 as ptr, arg1 as int, arg2 as int, arg3 as int) from "$ORIGIN/libminigui_gtk.so" symbol "ide_tree_set_colors" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `int` | — |  |
| `arg2` | `int` | — |  |
| `arg3` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L147)

<a id="constant-constant-platform-gtk-tvi-root-const-tvi-root-65536-src-platform-gtk-ml-127781774"></a>
### TVI_ROOT

```ml
const TVI_ROOT = -65536
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L87)

<a id="constant-constant-platform-gtk-vk-a-const-vk-a-65-src-platform-gtk-ml-1238206049"></a>
### VK_A

```ml
const VK_A = 65
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L62)

<a id="constant-constant-platform-gtk-vk-back-const-vk-back-8-src-platform-gtk-ml-649839580"></a>
### VK_BACK

```ml
const VK_BACK = 8
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L45)

<a id="constant-constant-platform-gtk-vk-c-const-vk-c-67-src-platform-gtk-ml-535048011"></a>
### VK_C

```ml
const VK_C = 67
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L63)

<a id="constant-constant-platform-gtk-vk-control-const-vk-control-17-src-platform-gtk-ml-381242616"></a>
### VK_CONTROL

```ml
const VK_CONTROL = 17
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L49)

<a id="constant-constant-platform-gtk-vk-delete-const-vk-delete-46-src-platform-gtk-ml-607028150"></a>
### VK_DELETE

```ml
const VK_DELETE = 46
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L61)

<a id="constant-constant-platform-gtk-vk-down-const-vk-down-40-src-platform-gtk-ml-494882492"></a>
### VK_DOWN

```ml
const VK_DOWN = 40
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L60)

<a id="constant-constant-platform-gtk-vk-e-const-vk-e-69-src-platform-gtk-ml-243740469"></a>
### VK_E

```ml
const VK_E = 69
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L64)

<a id="constant-constant-platform-gtk-vk-end-const-vk-end-35-src-platform-gtk-ml-413713472"></a>
### VK_END

```ml
const VK_END = 35
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L55)

<a id="constant-constant-platform-gtk-vk-escape-const-vk-escape-27-src-platform-gtk-ml-1582445019"></a>
### VK_ESCAPE

```ml
const VK_ESCAPE = 27
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L51)

<a id="constant-constant-platform-gtk-vk-f-const-vk-f-70-src-platform-gtk-ml-680936553"></a>
### VK_F

```ml
const VK_F = 70
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L65)

<a id="constant-constant-platform-gtk-vk-f1-const-vk-f1-112-src-platform-gtk-ml-808884488"></a>
### VK_F1

```ml
const VK_F1 = 112
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L76)

<a id="constant-constant-platform-gtk-vk-f10-const-vk-f10-121-src-platform-gtk-ml-1119178110"></a>
### VK_F10

```ml
const VK_F10 = 121
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L83)

<a id="constant-constant-platform-gtk-vk-f11-const-vk-f11-122-src-platform-gtk-ml-1299093005"></a>
### VK_F11

```ml
const VK_F11 = 122
```

Debugger step-over key.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L85)

<a id="constant-constant-platform-gtk-vk-f12-const-vk-f12-123-src-platform-gtk-ml-1135676028"></a>
### VK_F12

```ml
const VK_F12 = 123
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L86)

<a id="constant-constant-platform-gtk-vk-f2-const-vk-f2-113-src-platform-gtk-ml-994233711"></a>
### VK_F2

```ml
const VK_F2 = 113
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L77)

<a id="constant-constant-platform-gtk-vk-f3-const-vk-f3-114-src-platform-gtk-ml-1897120006"></a>
### VK_F3

```ml
const VK_F3 = 114
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L78)

<a id="constant-constant-platform-gtk-vk-f5-const-vk-f5-116-src-platform-gtk-ml-1430691180"></a>
### VK_F5

```ml
const VK_F5 = 116
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L79)

<a id="constant-constant-platform-gtk-vk-f6-const-vk-f6-117-src-platform-gtk-ml-945039395"></a>
### VK_F6

```ml
const VK_F6 = 117
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L80)

<a id="constant-constant-platform-gtk-vk-f7-const-vk-f7-118-src-platform-gtk-ml-1596831994"></a>
### VK_F7

```ml
const VK_F7 = 118
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L81)

<a id="constant-constant-platform-gtk-vk-f9-const-vk-f9-120-src-platform-gtk-ml-96670693"></a>
### VK_F9

```ml
const VK_F9 = 120
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L82)

<a id="constant-constant-platform-gtk-vk-g-const-vk-g-71-src-platform-gtk-ml-326193848"></a>
### VK_G

```ml
const VK_G = 71
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L66)

<a id="constant-constant-platform-gtk-vk-home-const-vk-home-36-src-platform-gtk-ml-1537422801"></a>
### VK_HOME

```ml
const VK_HOME = 36
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L56)

<a id="constant-constant-platform-gtk-vk-left-const-vk-left-37-src-platform-gtk-ml-1925699286"></a>
### VK_LEFT

```ml
const VK_LEFT = 37
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L57)

<a id="constant-constant-platform-gtk-vk-menu-const-vk-menu-18-src-platform-gtk-ml-732957437"></a>
### VK_MENU

```ml
const VK_MENU = 18
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L50)

<a id="constant-constant-platform-gtk-vk-next-const-vk-next-34-src-platform-gtk-ml-973482363"></a>
### VK_NEXT

```ml
const VK_NEXT = 34
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L54)

<a id="constant-constant-platform-gtk-vk-o-const-vk-o-79-src-platform-gtk-ml-135612320"></a>
### VK_O

```ml
const VK_O = 79
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L67)

<a id="constant-constant-platform-gtk-vk-p-const-vk-p-80-src-platform-gtk-ml-435211138"></a>
### VK_P

```ml
const VK_P = 80
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L68)

<a id="constant-constant-platform-gtk-vk-prior-const-vk-prior-33-src-platform-gtk-ml-326951140"></a>
### VK_PRIOR

```ml
const VK_PRIOR = 33
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L53)

<a id="constant-constant-platform-gtk-vk-r-const-vk-r-82-src-platform-gtk-ml-416209288"></a>
### VK_R

```ml
const VK_R = 82
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L69)

<a id="constant-constant-platform-gtk-vk-return-const-vk-return-13-src-platform-gtk-ml-431482456"></a>
### VK_RETURN

```ml
const VK_RETURN = 13
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L47)

<a id="constant-constant-platform-gtk-vk-right-const-vk-right-39-src-platform-gtk-ml-410547202"></a>
### VK_RIGHT

```ml
const VK_RIGHT = 39
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L59)

<a id="constant-constant-platform-gtk-vk-s-const-vk-s-83-src-platform-gtk-ml-1219081589"></a>
### VK_S

```ml
const VK_S = 83
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L70)

<a id="constant-constant-platform-gtk-vk-shift-const-vk-shift-16-src-platform-gtk-ml-1367942721"></a>
### VK_SHIFT

```ml
const VK_SHIFT = 16
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L48)

<a id="constant-constant-platform-gtk-vk-space-const-vk-space-32-src-platform-gtk-ml-1175412691"></a>
### VK_SPACE

```ml
const VK_SPACE = 32
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L52)

<a id="constant-constant-platform-gtk-vk-t-const-vk-t-84-src-platform-gtk-ml-2009568766"></a>
### VK_T

```ml
const VK_T = 84
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L71)

<a id="constant-constant-platform-gtk-vk-tab-const-vk-tab-9-src-platform-gtk-ml-904298371"></a>
### VK_TAB

```ml
const VK_TAB = 9
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L46)

<a id="constant-constant-platform-gtk-vk-up-const-vk-up-38-src-platform-gtk-ml-1522257863"></a>
### VK_UP

```ml
const VK_UP = 38
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L58)

<a id="constant-constant-platform-gtk-vk-v-const-vk-v-86-src-platform-gtk-ml-2087910116"></a>
### VK_V

```ml
const VK_V = 86
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L72)

<a id="constant-constant-platform-gtk-vk-x-const-vk-x-88-src-platform-gtk-ml-1768819962"></a>
### VK_X

```ml
const VK_X = 88
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L73)

<a id="constant-constant-platform-gtk-vk-y-const-vk-y-89-src-platform-gtk-ml-1218355767"></a>
### VK_Y

```ml
const VK_Y = 89
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L74)

<a id="constant-constant-platform-gtk-vk-z-const-vk-z-90-src-platform-gtk-ml-894611887"></a>
### VK_Z

```ml
const VK_Z = 90
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L75)

<a id="extern_function-extern-function-platform-gtk-watch-extern-function-watch-arg0-as-ptr-arg1-as-cstr-from-origin-libminigui-gtk-so-symbol-ide-watch-returns-void-src-platform-gtk-ml-960553861"></a>
### watch

```ml
extern function watch(arg0 as ptr, arg1 as cstr) from "$ORIGIN/libminigui_gtk.so" symbol "ide_watch" returns void
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `arg0` | `ptr` | — |  |
| `arg1` | `cstr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L113)

<a id="constant-constant-platform-gtk-wm-char-const-wm-char-258-src-platform-gtk-ml-1244074311"></a>
### WM_CHAR

```ml
const WM_CHAR = 258
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L35)

<a id="constant-constant-platform-gtk-wm-close-const-wm-close-16-src-platform-gtk-ml-1324521251"></a>
### WM_CLOSE

```ml
const WM_CLOSE = 16
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L31)

<a id="constant-constant-platform-gtk-wm-command-const-wm-command-273-src-platform-gtk-ml-1719944102"></a>
### WM_COMMAND

```ml
const WM_COMMAND = 273
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L44)

<a id="constant-constant-platform-gtk-wm-contextmenu-const-wm-contextmenu-123-src-platform-gtk-ml-781677176"></a>
### WM_CONTEXTMENU

```ml
const WM_CONTEXTMENU = 123
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L34)

<a id="constant-constant-platform-gtk-wm-destroy-const-wm-destroy-2-src-platform-gtk-ml-1622909890"></a>
### WM_DESTROY

```ml
const WM_DESTROY = 2
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L32)

<a id="constant-constant-platform-gtk-wm-keydown-const-wm-keydown-256-src-platform-gtk-ml-28144035"></a>
### WM_KEYDOWN

```ml
const WM_KEYDOWN = 256
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L36)

<a id="constant-constant-platform-gtk-wm-lbuttondblclk-const-wm-lbuttondblclk-515-src-platform-gtk-ml-1969813233"></a>
### WM_LBUTTONDBLCLK

```ml
const WM_LBUTTONDBLCLK = 515
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L39)

<a id="constant-constant-platform-gtk-wm-lbuttondown-const-wm-lbuttondown-513-src-platform-gtk-ml-629233803"></a>
### WM_LBUTTONDOWN

```ml
const WM_LBUTTONDOWN = 513
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L37)

<a id="constant-constant-platform-gtk-wm-lbuttonup-const-wm-lbuttonup-514-src-platform-gtk-ml-990648188"></a>
### WM_LBUTTONUP

```ml
const WM_LBUTTONUP = 514
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L38)

<a id="constant-constant-platform-gtk-wm-mbuttonup-const-wm-mbuttonup-520-src-platform-gtk-ml-1990856793"></a>
### WM_MBUTTONUP

```ml
const WM_MBUTTONUP = 520
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L42)

<a id="constant-constant-platform-gtk-wm-mousemove-const-wm-mousemove-512-src-platform-gtk-ml-180380772"></a>
### WM_MOUSEMOVE

```ml
const WM_MOUSEMOVE = 512
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L43)

<a id="constant-constant-platform-gtk-wm-ncdestroy-const-wm-ncdestroy-130-src-platform-gtk-ml-1605939330"></a>
### WM_NCDESTROY

```ml
const WM_NCDESTROY = 130
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L33)

<a id="constant-constant-platform-gtk-wm-quit-const-wm-quit-18-src-platform-gtk-ml-539726349"></a>
### WM_QUIT

```ml
const WM_QUIT = 18
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L30)

<a id="constant-constant-platform-gtk-wm-rbuttondown-const-wm-rbuttondown-516-src-platform-gtk-ml-1041441192"></a>
### WM_RBUTTONDOWN

```ml
const WM_RBUTTONDOWN = 516
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L40)

<a id="constant-constant-platform-gtk-wm-rbuttonup-const-wm-rbuttonup-517-src-platform-gtk-ml-877129157"></a>
### WM_RBUTTONUP

```ml
const WM_RBUTTONUP = 517
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/platform/gtk.ml#L41)
