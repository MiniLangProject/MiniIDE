# `src/ui/workspace.ml`

[Home](README.md) · [Files](Files.md)

MiniGui workspace composition and responsive docking.

Package: [`ui.workspace`](Package-ui-workspace-905716532.md)

Reachable from entry: **yes**

## Imports

- `MiniGuiLib/presentation.ml` as `dock` → `../MiniGui/MiniGuiLib/presentation.ml2` — external dependency
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)
- `ui/preferences.ml` as `prefs` → [src/ui/preferences.ml](File-src-ui-preferences-ml-1719793700.md)
- `ui/terminal.ml` as `terminal` → [src/ui/terminal.ml](File-src-ui-terminal-ml-503677160.md)
- `ui/theme.ml` as `theme` → [src/ui/theme.ml](File-src-ui-theme-ml-499196665.md)
- `ui/toolbar.ml` as `toolbar` → [src/ui/toolbar.ml](File-src-ui-toolbar-ml-132779991.md)

## Declarations

<a id="function-function-ui-workspace-actions-function-actions-chrome-width-src-ui-workspace-ml-1362932189"></a>
### _actions

```ml
function _actions(chrome, width)
```

Fit the command row to the available client width.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `chrome` | `dynamic` | — | Workspace controls and geometry. |
| `width` | `dynamic` | — | Available width in pixels. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L115)

<a id="function-function-ui-workspace-divider-function-divider-x-y-width-src-ui-workspace-ml-1535273392"></a>
### _divider

```ml
function _divider(x, y, width)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `x` | `dynamic` | — |  |
| `y` | `dynamic` | — |  |
| `width` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L327)

<a id="global-global-ui-workspace-drag-drag-src-ui-workspace-ml-804303333"></a>
### _drag

```ml
_drag
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L314)

<a id="function-function-ui-workspace-dragged-function-dragged-st-src-ui-workspace-ml-1397718490"></a>
### _dragged

```ml
function _dragged(st)
```

Finish a drag only after the pointer has moved in the selected direction.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L365)

<a id="global-global-ui-workspace-mapfirst-mapfirst-src-ui-workspace-ml-1128915221"></a>
### _mapFirst

```ml
_mapFirst
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L258)

<a id="global-global-ui-workspace-mapheight-mapheight-src-ui-workspace-ml-429592285"></a>
### _mapHeight

```ml
_mapHeight
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L257)

<a id="global-global-ui-workspace-maprows-maprows-src-ui-workspace-ml-2078535825"></a>
### _mapRows

```ml
_mapRows
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L256)

<a id="global-global-ui-workspace-mapstep-mapstep-src-ui-workspace-ml-430989067"></a>
### _mapStep

```ml
_mapStep
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L260)

<a id="global-global-ui-workspace-maptext-maptext-src-ui-workspace-ml-1663766793"></a>
### _mapText

```ml
_mapText
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L255)

<a id="global-global-ui-workspace-maptheme-maptheme-src-ui-workspace-ml-10134129"></a>
### _mapTheme

```ml
_mapTheme
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L259)

<a id="global-global-ui-workspace-origin-origin-src-ui-workspace-ml-704327145"></a>
### _origin

```ml
_origin
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L315)

<a id="global-global-ui-workspace-paneledge-paneledge-src-ui-workspace-ml-1297180417"></a>
### _panelEdge

```ml
_panelEdge
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L317)

<a id="global-global-ui-workspace-redocked-redocked-src-ui-workspace-ml-1954818177"></a>
### _redocked

```ml
_redocked
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L318)

<a id="global-global-ui-workspace-treeedge-treeedge-src-ui-workspace-ml-1683963893"></a>
### _treeEdge

```ml
_treeEdge
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L316)

<a id="function-function-ui-workspace-applycolors-function-applycolors-st-dark-src-ui-workspace-ml-1277260674"></a>
### applyColors

```ml
function applyColors(st, dark)
```

Apply theme colors to the command row, status and output controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `dark` | `dynamic` | — | Whether the dark theme is active. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L63)

<a id="function-function-ui-workspace-arrange-function-arrange-st-markdown-src-ui-workspace-ml-335205873"></a>
### arrange

```ml
function arrange(st, markdown)
```

Dock the project, editor, status and output regions for the current client area.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `markdown` | `dynamic` | — | Whether the editor displays a rendered Markdown document. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L144)

- [ui.workspace.Chrome](Type-ui-workspace-chrome-1961769276.md) — struct
<a id="function-function-ui-workspace-create-function-create-hwnd-font-commands-git-refactor-debugpopup-src-ui-workspace-ml-1151406708"></a>
### create

```ml
function create(hwnd, font, commands, git, refactor, debugPopup)
```

Build the workspace menu and command row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |
| `font` | `dynamic` | — | Shared font handle or void. |
| `commands` | `dynamic` | — | Pairs of command IDs and captions. |
| `git` | `dynamic` | — | Git popup handle. |
| `refactor` | `dynamic` | — | Refactoring commands. |
| `debugPopup` | `dynamic` | — | Debugger commands. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L50)

<a id="function-function-ui-workspace-dividerpointer-function-dividerpointer-st-msg-src-ui-workspace-ml-377323255"></a>
### dividerPointer

```ml
function dividerPointer(st, msg)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — |  |
| `msg` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L337)

<a id="constant-constant-ui-workspace-gutter-const-gutter-62-src-ui-workspace-ml-1595926940"></a>
### GUTTER

```ml
const GUTTER = 62
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L23)

<a id="function-function-ui-workspace-intree-function-intree-st-x-y-src-ui-workspace-ml-589785915"></a>
### inTree

```ml
function inTree(st, x, y)
```

Test the project tree rectangle after docking.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `x` | `dynamic` | — | Horizontal client coordinate. |
| `y` | `dynamic` | — | Vertical client coordinate. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L250)

<a id="function-function-ui-workspace-mapline-function-mapline-st-y-src-ui-workspace-ml-28226877"></a>
### mapLine

```ml
function mapLine(st, y)
```

Map the clicked minimap row to a one-based document line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `y` | `dynamic` | — | Vertical client coordinate. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L309)

<a id="constant-constant-ui-workspace-menu-first-const-menu-first-19000-src-ui-workspace-ml-258241052"></a>
### MENU_FIRST

```ml
const MENU_FIRST = 19000
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L19)

<a id="constant-constant-ui-workspace-pad-const-pad-8-src-ui-workspace-ml-803313104"></a>
### PAD

```ml
const PAD = 8
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L22)

<a id="function-function-ui-workspace-panelselection-function-panelselection-st-src-ui-workspace-ml-332935170"></a>
### panelSelection

```ml
function panelSelection(st)
```

Highlight the selected output view and clear the previous highlight.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L96)

<a id="function-function-ui-workspace-redocked-function-redocked-src-ui-workspace-ml-1013040535"></a>
### redocked

```ml
function redocked()
```

Indicate a changed editor rectangle even when the window size stayed constant.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L321)

<a id="constant-constant-ui-workspace-tabs-const-tabs-32-src-ui-workspace-ml-496341347"></a>
### TABS

```ml
const TABS = 32
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L21)

<a id="constant-constant-ui-workspace-top-const-top-76-src-ui-workspace-ml-296878781"></a>
### TOP

```ml
const TOP = 76
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L20)

<a id="function-function-ui-workspace-updatemap-function-updatemap-st-first-src-ui-workspace-ml-1207401188"></a>
### updateMap

```ml
function updateMap(st, first)
```

Sample source lines at a fixed stride and mark the first visible line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `first` | `dynamic` | — | First visible source line, starting at zero. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/workspace.ml#L265)
