# `PanelState`

[Home](README.md) · [Source file](File-src-main-ml-186468670.md)

<a id="struct-struct-panelstate-struct-panelstate-src-main-ml-1048475988"></a>
## PanelState

```ml
struct PanelState
```

Controls, saved views, and recovery counters for the bottom panel.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L317)

## Members

<a id="field-field-panelstate-active-active-src-main-ml-681714291"></a>
### active

```ml
active
```

Active bottom tab index.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L323)

<a id="field-field-panelstate-activity-activity-src-main-ml-544397081"></a>
### activity

```ml
activity
```

Read-only structured event log control.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L321)

<a id="field-field-panelstate-console-text-console-text-src-main-ml-42740441"></a>
### console_text

```ml
console_text
```

Last console text, retained while another tab is visible.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L325)

<a id="field-field-panelstate-disabled-phases-disabled-phases-src-main-ml-1828961535"></a>
### disabled_phases

```ml
disabled_phases
```

Failing background phases disabled until restart.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L333)

<a id="field-field-panelstate-error-repeats-error-repeats-src-main-ml-1393092803"></a>
### error_repeats

```ml
error_repeats
```

Count of identical consecutive errors.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L331)

<a id="field-field-panelstate-last-error-last-error-src-main-ml-616248741"></a>
### last_error

```ml
last_error
```

Last repeated error signature.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L329)

<a id="field-field-panelstate-log-path-log-path-src-main-ml-10612787"></a>
### log_path

```ml
log_path
```

Project diagnostic log path.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L335)

<a id="field-field-panelstate-tabs-tabs-src-main-ml-419984615"></a>
### tabs

```ml
tabs
```

Tab button handles.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L319)

<a id="field-field-panelstate-views-views-src-main-ml-978489987"></a>
### views

```ml
views
```

Saved Problems, Git, and Results views.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/main.ml#L327)
