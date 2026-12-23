# `src/ui/asset_preview.ml`

[Home](README.md) · [Files](Files.md)

Native MiniPixels asset gallery and media preview for MiniIDE.

Package: [`ui.asset_preview`](Package-ui-asset-preview-1162946846.md)

Reachable from entry: **yes**

## Imports

- `MiniGuiLib/minigui.ml` as `gui` → `../MiniGui/MiniGuiLib/minigui.ml` — external dependency
- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency
- `ui/desktop.ml` as `desktop` → [src/ui/desktop.ml](File-src-ui-desktop-ml-905974026.md)

## Declarations

<a id="function-function-ui-asset-preview-frame-indices-function-frame-indices-entries-index-src-ui-asset-preview-ml-420064123"></a>
### _frame_indices

```ml
function _frame_indices(entries, index)
```

Find the ordered source or packed sprite frames belonging to one catalog row.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `entries` | `dynamic` | — | Native catalog entries. |
| `index` | `dynamic` | — | Selected row index. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L77)

<a id="function-function-ui-asset-preview-is-image-function-is-image-path-src-ui-asset-preview-ml-1231257684"></a>
### _is_image

```ml
function _is_image(path)
```

Return whether a path is an image supported by GDI+.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Asset path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L62)

<a id="function-function-ui-asset-preview-is-media-function-is-media-path-src-ui-asset-preview-ml-784661330"></a>
### _is_media

```ml
function _is_media(path)
```

Return whether an asset can be played through Windows media controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Asset path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L69)

<a id="function-function-ui-asset-preview-show-entry-function-show-entry-dlg-entries-index-image-control-text-control-info-control-old-media-src-ui-asset-preview-ml-833107528"></a>
### _show_entry

```ml
function _show_entry(dlg, entries, index, image_control, text_control, info_control, old_media)
```

Replace the visible asset and release the previous preview resources.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `dlg` | `dynamic` | — | Gallery window. |
| `entries` | `dynamic` | — | Catalog entries. |
| `index` | `dynamic` | — | Selected entry index. |
| `image_control` | `dynamic` | — | Native bitmap control. |
| `text_control` | `dynamic` | — | Native text control. |
| `info_control` | `dynamic` | — | Native details control. |
| `old_media` | `dynamic` | — | Previous media control. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L108)

- [ui.asset_preview.AssetEntry](Type-ui-asset-preview-assetentry-732349876.md) — struct
<a id="constant-constant-ui-asset-preview-id-asset-close-const-id-asset-close-3003-src-ui-asset-preview-ml-1739062670"></a>
### ID_ASSET_CLOSE

```ml
const ID_ASSET_CLOSE = 3003
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L29)

<a id="constant-constant-ui-asset-preview-id-asset-list-const-id-asset-list-3001-src-ui-asset-preview-ml-785570612"></a>
### ID_ASSET_LIST

```ml
const ID_ASSET_LIST = 3001
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L27)

<a id="constant-constant-ui-asset-preview-id-asset-open-const-id-asset-open-3002-src-ui-asset-preview-ml-1795124445"></a>
### ID_ASSET_OPEN

```ml
const ID_ASSET_OPEN = 3002
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L28)

<a id="constant-constant-ui-asset-preview-id-asset-play-const-id-asset-play-3004-src-ui-asset-preview-ml-515190243"></a>
### ID_ASSET_PLAY

```ml
const ID_ASSET_PLAY = 3004
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L30)

<a id="extern_function-extern-function-ui-asset-preview-mciwndcreatew-extern-function-mciwndcreatew-parent-as-ptr-instance-as-ptr-style-as-u32-path-as-wstr-from-msvfw32-dll-symbol-mciwndcreatew-returns-ptr-src-ui-asset-preview-ml-153108325"></a>
### MCIWndCreateW

```ml
extern function MCIWndCreateW(parent as ptr, instance as ptr, style as u32, path as wstr) from "msvfw32.dll" symbol "MCIWndCreateW" returns ptr
```

Create a child media player with native playback controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `ptr` | — | Parent gallery window. |
| `instance` | `ptr` | — | Module instance or null. |
| `style` | `u32` | — | Window and media style flags. |
| `path` | `wstr` | — | Media source path. |


**Returns:** Native media window handle.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L25)

<a id="function-function-ui-asset-preview-read-catalog-function-read-catalog-path-src-ui-asset-preview-ml-1445953706"></a>
### read_catalog

```ml
function read_catalog(path)
```

Return an empty list for an unavailable catalog.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Generated Catalog.tsv path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L46)

<a id="function-function-ui-asset-preview-show-catalog-function-show-catalog-path-font-src-ui-asset-preview-ml-1708529409"></a>
### show_catalog

```ml
function show_catalog(path, font)
```

Open the native MiniPixels asset gallery from a generated catalog.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Generated Catalog.tsv path. |
| `font` | `dynamic` | — | UI font from the main MiniIDE window. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L256)

<a id="function-function-ui-asset-preview-show-entries-function-show-entries-entries-font-src-ui-asset-preview-ml-1912410528"></a>
### show_entries

```ml
function show_entries(entries, font)
```

Open the native gallery for generated catalog entries.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `entries` | `dynamic` | — | Catalog entries to show. |
| `font` | `dynamic` | — | UI font from the main MiniIDE window. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L163)

<a id="function-function-ui-asset-preview-show-file-function-show-file-path-font-src-ui-asset-preview-ml-2082241957"></a>
### show_file

```ml
function show_file(path, font)
```

Preview one asset selected in the project tree.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Source asset path. |
| `font` | `dynamic` | — | UI font from the main MiniIDE window. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L263)
