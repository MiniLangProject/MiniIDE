# `src/ui/choices.ml`

[Home](README.md) · [Files](Files.md)

Shared modal command handling for MiniGui dialogs.

Package: [`ui.choices`](Package-ui-choices-1602805277.md)

Reachable from entry: **yes**

## Imports

- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="function-function-ui-choices-confirm-function-confirm-hwnd-title-prompt-src-ui-choices-ml-473568530"></a>
### confirm

```ml
function confirm(hwnd, title, prompt)
```

Ask before modifying a branch or staging a conflict resolution.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `hwnd` | `dynamic` | — | Native window or control handle. |
| `title` | `dynamic` | — | Dialog title. |
| `prompt` | `dynamic` | — | Confirmation question. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/choices.ml#L88)

<a id="function-function-ui-choices-pick-function-pick-st-title-rows-action-src-ui-choices-ml-510649025"></a>
### pick

```ml
function pick(st, title, rows, action)
```

Select a row described by a display label and a payload.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `title` | `dynamic` | — | Dialog title. |
| `rows` | `dynamic` | — | Pairs of display text and selection value. |
| `action` | `dynamic` | — | Caption of the confirmation button. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/choices.ml#L97)

<a id="function-function-ui-choices-poll-function-poll-dlg-accept-0-buttons-void-src-ui-choices-ml-1588323635"></a>
### poll

```ml
function poll(dlg, accept = 0, buttons = void)
```

Return a button command, 0 to dismiss, or -1 to refresh the view.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dlg` | `dynamic` | — | Modal window handle. |
| `accept` | `dynamic` | <code>0</code> | Command to return on Enter, or zero to dispatch normally. |
| `buttons` | `dynamic` | <code>void</code> | Optional button handles with consecutive IDs starting at accept. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/choices.ml#L16)

<a id="function-function-ui-choices-savechanges-function-savechanges-st-name-path-position-total-src-ui-choices-ml-1066813551"></a>
### saveChanges

```ml
function saveChanges(st, name, path, position, total)
```

Ask how to close a modified file. Dismissing the window always cancels.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `st` | `dynamic` | — | Current IDE state. |
| `name` | `dynamic` | — | File name displayed in the question. |
| `path` | `dynamic` | — | Full path to distinguish files with identical names. |
| `position` | `dynamic` | — | One-based index of this file. |
| `total` | `dynamic` | — | Number of modified files being closed. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/choices.ml#L59)
