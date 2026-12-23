# `src/ui/terminal.ml`

[Home](README.md) · [Files](Files.md)

Independent, persistent command shell. Only explicit submissions start a shell.

Package: [`ui.terminal`](Package-ui-terminal-1837873507.md)

Reachable from entry: **yes**

## Imports

- `editor/session.ml` as `session` → [src/editor/session.ml](File-src-editor-session-ml-1737070667.md)
- `platform/child.ml` as `child` → [src/platform/child.ml](File-src-platform-child-ml-513694659.md)
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)
- `ui/output.ml` as `transcript` → [src/ui/output.ml](File-src-ui-output-ml-1498279203.md)
- `ui/theme.ml` as `theme` → [src/ui/theme.ml](File-src-ui-theme-ml-499196665.md)

## Declarations

<a id="function-function-ui-terminal-display-function-display-st-text-src-ui-terminal-ml-1986852633"></a>
### _display

```ml
function _display(st, text)
```

Refresh the transcript and reveal its last line.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `text` | `dynamic` | — | Normalized document or transcript text. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L85)

<a id="global-global-ui-terminal-field-field-src-ui-terminal-ml-1000526625"></a>
### _field

```ml
_field
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L21)

<a id="global-global-ui-terminal-job-job-src-ui-terminal-ml-1721173227"></a>
### _job

```ml
_job
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L25)

<a id="global-global-ui-terminal-last-last-src-ui-terminal-ml-1031866179"></a>
### _last

```ml
_last
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L27)

<a id="global-global-ui-terminal-output-output-src-ui-terminal-ml-1398171495"></a>
### _output

```ml
_output
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L22)

<a id="global-global-ui-terminal-send-send-src-ui-terminal-ml-588777587"></a>
### _send

```ml
_send
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L23)

<a id="global-global-ui-terminal-stop-stop-src-ui-terminal-ml-522232803"></a>
### _stop

```ml
_stop
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L24)

<a id="global-global-ui-terminal-tick-tick-src-ui-terminal-ml-1382811971"></a>
### _tick

```ml
_tick
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L28)

<a id="global-global-ui-terminal-transcript-transcript-src-ui-terminal-ml-1950717939"></a>
### _transcript

```ml
_transcript
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L26)

<a id="function-function-ui-terminal-arrange-function-arrange-x-y-w-h-src-ui-terminal-ml-732757629"></a>
### arrange

```ml
function arrange(x, y, w, h)
```

Fit the transcript, command field and buttons into the tool panel.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `x` | `dynamic` | — | Horizontal client coordinate. |
| `y` | `dynamic` | — | Vertical client coordinate. |
| `w` | `dynamic` | — | Available width in pixels. |
| `h` | `dynamic` | — | Available height in pixels. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L64)

<a id="function-function-ui-terminal-colors-function-colors-st-ink-panel-src-ui-terminal-ml-739391596"></a>
### colors

```ml
function colors(st, ink, panel)
```

Refresh the input and transcript when the user changes themes.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `ink` | `dynamic` | — | Theme text color. |
| `panel` | `dynamic` | — | Theme background color. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L185)

<a id="function-function-ui-terminal-create-function-create-hwnd-ui-code-src-ui-terminal-ml-230065869"></a>
### create

```ml
function create(hwnd, ui, code)
```

Create the shell controls without starting a process.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |
| `ui` | `dynamic` | — | Shared interface font. |
| `code` | `dynamic` | — | Fixed-width source font. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L34)

<a id="function-function-ui-terminal-field-function-field-hwnd-src-ui-terminal-ml-602645834"></a>
### field

```ml
function field(hwnd)
```

Identify the command input in the event loop.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L77)

<a id="constant-constant-ui-terminal-panel-const-panel-1763-src-ui-terminal-ml-1644960569"></a>
### PANEL

```ml
const PANEL = 1763
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L18)

<a id="function-function-ui-terminal-reset-function-reset-st-src-ui-terminal-ml-199366644"></a>
### reset

```ml
function reset(st)
```

Clear the shell on Stop or project change.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L108)

<a id="function-function-ui-terminal-running-function-running-src-ui-terminal-ml-383631647"></a>
### running

```ml
function running()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L101)

<a id="constant-constant-ui-terminal-send-const-send-1764-src-ui-terminal-ml-1200408472"></a>
### SEND

```ml
const SEND = 1764
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L19)

<a id="function-function-ui-terminal-show-function-show-active-src-ui-terminal-ml-638514483"></a>
### show

```ml
function show(active)
```

Switch the shell controls together and focus the input on activation.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `active` | `dynamic` | — | Whether the terminal tab is selected. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L48)

<a id="function-function-ui-terminal-shutdown-function-shutdown-src-ui-terminal-ml-1855939069"></a>
### shutdown

```ml
function shutdown()
```

End the managed process group and close both sides of the channel.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L94)

<a id="constant-constant-ui-terminal-stop-const-stop-1765-src-ui-terminal-ml-1417459845"></a>
### STOP

```ml
const STOP = 1765
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L20)

<a id="function-function-ui-terminal-submit-function-submit-st-src-ui-terminal-ml-57743402"></a>
### submit

```ml
function submit(st)
```

Submit a single user-entered line to the persistent native shell.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L145)

<a id="function-function-ui-terminal-tick-function-tick-st-src-ui-terminal-ml-981597758"></a>
### tick

```ml
function tick(st)
```

Drain output even while another tool panel is selected.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/terminal.ml#L119)
