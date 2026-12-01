# `src/ui/asset_preview.ml`

[Home](README.md) · [Files](Files.md)

Native MiniPixels asset gallery and media preview for MiniIDE.

Package: [`ui.asset_preview`](Package-ui-asset-preview-1162946846.md)

Reachable from entry: **yes**

## Imports

- `platform/win32.ml` as `win` → [src/platform/win32.ml](File-src-platform-win32-ml-830830664.md)
- `std/fs.ml` as `fs` → `../release_1_3_17_ml/std/fs.ml` — external dependency
- `std/string.ml` as `s` → `../release_1_3_17_ml/std/string.ml` — external dependency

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


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L122)

<a id="function-function-ui-asset-preview-image-bitmap-function-image-bitmap-path-src-ui-asset-preview-ml-874811890"></a>
### _image_bitmap

```ml
function _image_bitmap(path)
```

Decode an image and create a thumbnail of at most 610 by 390 pixels.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Image path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L156)

<a id="function-function-ui-asset-preview-is-image-function-is-image-path-src-ui-asset-preview-ml-1231257684"></a>
### _is_image

```ml
function _is_image(path)
```

Return whether a path is an image supported by GDI+.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Asset path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L107)

<a id="function-function-ui-asset-preview-is-media-function-is-media-path-src-ui-asset-preview-ml-784661330"></a>
### _is_media

```ml
function _is_media(path)
```

Return whether an asset can be played through Windows media controls.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Asset path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L114)

<a id="function-function-ui-asset-preview-show-entry-function-show-entry-dlg-entries-index-image-control-text-control-info-control-old-bitmap-old-media-image-token-src-ui-asset-preview-ml-1973297392"></a>
### _show_entry

```ml
function _show_entry(dlg, entries, index, image_control, text_control, info_control, old_bitmap, old_media, image_token)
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
| `old_bitmap` | `dynamic` | — | Previous HBITMAP. |
| `old_media` | `dynamic` | — | Previous media control. |
| `image_token` | `dynamic` | — | GDI+ startup token. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L204)

<a id="function-function-ui-asset-preview-start-images-function-start-images-src-ui-asset-preview-ml-966062315"></a>
### _start_images

```ml
function _start_images()
```

Start GDI+ and return its token, or zero when unavailable.


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L146)

- [ui.asset_preview.AssetEntry](Type-ui-asset-preview-assetentry-732349876.md) — struct
<a id="extern_function-extern-function-ui-asset-preview-gdipcreatehbitmapfrombitmap-extern-function-gdipcreatehbitmapfrombitmap-bitmap-as-ptr-handle-as-bytes-background-as-u32-from-gdiplus-dll-symbol-gdipcreatehbitmapfrombitmap-returns-int-src-ui-asset-preview-ml-1391534694"></a>
### GdipCreateHBITMAPFromBitmap

```ml
extern function GdipCreateHBITMAPFromBitmap(bitmap as ptr, handle as bytes, background as u32) from "gdiplus.dll" symbol "GdipCreateHBITMAPFromBitmap" returns int
```

Turn a GDI+ bitmap into an image for a native STATIC control.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `bitmap` | `ptr` | — | GDI+ bitmap pointer. |
| `handle` | `bytes` | — | Receives the native bitmap handle. |
| `background` | `u32` | — | Background color for alpha blending. |


**Returns:** GDI+ status code.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L49)

<a id="extern_function-extern-function-ui-asset-preview-gdipdisposeimage-extern-function-gdipdisposeimage-image-as-ptr-from-gdiplus-dll-symbol-gdipdisposeimage-returns-int-src-ui-asset-preview-ml-1317791929"></a>
### GdipDisposeImage

```ml
extern function GdipDisposeImage(image as ptr) from "gdiplus.dll" symbol "GdipDisposeImage" returns int
```

Release a decoded GDI+ image.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `ptr` | — | GDI+ image pointer. |


**Returns:** GDI+ status code.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L53)

<a id="extern_function-extern-function-ui-asset-preview-gdipgetimageheight-extern-function-gdipgetimageheight-image-as-ptr-height-as-bytes-from-gdiplus-dll-symbol-gdipgetimageheight-returns-int-src-ui-asset-preview-ml-673766355"></a>
### GdipGetImageHeight

```ml
extern function GdipGetImageHeight(image as ptr, height as bytes) from "gdiplus.dll" symbol "GdipGetImageHeight" returns int
```

Read the height of a GDI+ image.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `ptr` | — | GDI+ image pointer. |
| `height` | `bytes` | — | Receives the height. |


**Returns:** GDI+ status code.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L34)

<a id="extern_function-extern-function-ui-asset-preview-gdipgetimagethumbnail-extern-function-gdipgetimagethumbnail-image-as-ptr-width-as-u32-height-as-u32-thumb-as-bytes-callback-as-ptr-callbackdata-as-ptr-from-gdiplus-dll-symbol-gdipgetimagethumbnail-returns-int-src-ui-asset-preview-ml-2030622620"></a>
### GdipGetImageThumbnail

```ml
extern function GdipGetImageThumbnail(image as ptr, width as u32, height as u32, thumb as bytes, callback as ptr, callbackData as ptr) from "gdiplus.dll" symbol "GdipGetImageThumbnail" returns int
```

Make a bounded display copy of an image.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `ptr` | — | GDI+ source image. |
| `width` | `u32` | — | Thumbnail width. |
| `height` | `u32` | — | Thumbnail height. |
| `thumb` | `bytes` | — | Receives a GDI+ thumbnail pointer. |
| `callback` | `ptr` | — | Optional abort callback. |
| `callbackData` | `ptr` | — | Callback context. |


**Returns:** GDI+ status code.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L43)

<a id="extern_function-extern-function-ui-asset-preview-gdipgetimagewidth-extern-function-gdipgetimagewidth-image-as-ptr-width-as-bytes-from-gdiplus-dll-symbol-gdipgetimagewidth-returns-int-src-ui-asset-preview-ml-1434937157"></a>
### GdipGetImageWidth

```ml
extern function GdipGetImageWidth(image as ptr, width as bytes) from "gdiplus.dll" symbol "GdipGetImageWidth" returns int
```

Read the width of a GDI+ image.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `image` | `ptr` | — | GDI+ image pointer. |
| `width` | `bytes` | — | Receives the width. |


**Returns:** GDI+ status code.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L29)

<a id="extern_function-extern-function-ui-asset-preview-gdiploadimagefromfile-extern-function-gdiploadimagefromfile-path-as-wstr-image-as-bytes-from-gdiplus-dll-symbol-gdiploadimagefromfile-returns-int-src-ui-asset-preview-ml-2097483338"></a>
### GdipLoadImageFromFile

```ml
extern function GdipLoadImageFromFile(path as wstr, image as bytes) from "gdiplus.dll" symbol "GdipLoadImageFromFile" returns int
```

Load a PNG, JPEG, GIF, or other GDI+ image.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `wstr` | — | Image path. |
| `image` | `bytes` | — | Receives a GDI+ image pointer. |


**Returns:** GDI+ status code.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L24)

<a id="extern_function-extern-function-ui-asset-preview-gdiplusshutdown-extern-function-gdiplusshutdown-token-as-ptr-from-gdiplus-dll-symbol-gdiplusshutdown-returns-void-src-ui-asset-preview-ml-1469184304"></a>
### GdiplusShutdown

```ml
extern function GdiplusShutdown(token as ptr) from "gdiplus.dll" symbol "GdiplusShutdown" returns void
```

Stop the Windows image decoder.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `token` | `ptr` | — | GDI+ lifetime token. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L19)

<a id="extern_function-extern-function-ui-asset-preview-gdiplusstartup-extern-function-gdiplusstartup-token-as-bytes-startup-as-bytes-output-as-ptr-from-gdiplus-dll-symbol-gdiplusstartup-returns-int-src-ui-asset-preview-ml-1626470884"></a>
### GdiplusStartup

```ml
extern function GdiplusStartup(token as bytes, startup as bytes, output as ptr) from "gdiplus.dll" symbol "GdiplusStartup" returns int
```

Start the Windows image decoder.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `token` | `bytes` | — | Receives the GDI+ lifetime token. |
| `startup` | `bytes` | — | GDI+ startup parameters. |
| `output` | `ptr` | — | Reserved output pointer. |


**Returns:** GDI+ status code.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L16)

<a id="constant-constant-ui-asset-preview-id-asset-close-const-id-asset-close-3003-src-ui-asset-preview-ml-1739062670"></a>
### ID_ASSET_CLOSE

```ml
const ID_ASSET_CLOSE = 3003
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L74)

<a id="constant-constant-ui-asset-preview-id-asset-list-const-id-asset-list-3001-src-ui-asset-preview-ml-785570612"></a>
### ID_ASSET_LIST

```ml
const ID_ASSET_LIST = 3001
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L72)

<a id="constant-constant-ui-asset-preview-id-asset-open-const-id-asset-open-3002-src-ui-asset-preview-ml-1795124445"></a>
### ID_ASSET_OPEN

```ml
const ID_ASSET_OPEN = 3002
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L73)

<a id="constant-constant-ui-asset-preview-id-asset-play-const-id-asset-play-3004-src-ui-asset-preview-ml-515190243"></a>
### ID_ASSET_PLAY

```ml
const ID_ASSET_PLAY = 3004
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L75)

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

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L60)

<a id="function-function-ui-asset-preview-read-catalog-function-read-catalog-path-src-ui-asset-preview-ml-1445953706"></a>
### read_catalog

```ml
function read_catalog(path)
```

Return an empty list for an unavailable catalog.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — | Generated Catalog.tsv path. |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L91)

<a id="extern_function-extern-function-ui-asset-preview-shellexecutew-extern-function-shellexecutew-parent-as-ptr-operation-as-wstr-file-as-wstr-parameters-as-ptr-directory-as-ptr-show-as-int-from-shell32-dll-symbol-shellexecutew-returns-ptr-src-ui-asset-preview-ml-731645248"></a>
### ShellExecuteW

```ml
extern function ShellExecuteW(parent as ptr, operation as wstr, file as wstr, parameters as ptr, directory as ptr, show as int) from "shell32.dll" symbol "ShellExecuteW" returns ptr
```

Optional fallback for media formats unavailable through Windows MCI.

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `parent` | `ptr` | — | Parent window. |
| `operation` | `wstr` | — | Shell action. |
| `file` | `wstr` | — | Asset path. |
| `parameters` | `ptr` | — | Optional command parameters. |
| `directory` | `ptr` | — | Optional working directory. |
| `show` | `int` | — | Window display style. |


**Returns:** Shell result handle.

[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L69)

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


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L364)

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


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L262)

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


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L371)

<a id="constant-constant-ui-asset-preview-ss-bitmap-const-ss-bitmap-14-src-ui-asset-preview-ml-1032105997"></a>
### SS_BITMAP

```ml
const SS_BITMAP = 14
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ui/asset_preview.ml#L71)
