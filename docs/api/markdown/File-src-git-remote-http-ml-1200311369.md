# `src/git/remote_http.ml`

[Home](README.md) · [Files](Files.md)

Binary Smart HTTP requests with platform TLS validation and no redirects.

Package: [`git.remote_http`](Package-git-remote-http-1632816190.md)

Reachable from entry: **yes**

## Imports

- `std/bytes.ml` as `by` → `../MiniLangCompilerML/std/bytes.ml` — external dependency
- `std/encoding/base64.ml` as `b64` → `../MiniLangCompilerML/std/encoding/base64.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/string.ml` as `s` → `../MiniLangCompilerML/std/string.ml` — external dependency

## Declarations

<a id="function-function-git-remote-http-bytes-function-bytes-handle-status-src-git-remote-http-ml-1837600981"></a>
### _bytes

```ml
function _bytes(handle, status)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `status` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L113)

<a id="function-function-git-remote-http-credential-function-credential-url-src-git-remote-http-ml-955711180"></a>
### _credential

```ml
function _credential(url)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `url` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L87)

<a id="function-function-git-remote-http-read-function-read-handle-buffer-src-git-remote-http-ml-687342551"></a>
### _read

```ml
function _read(handle, buffer)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |
| `buffer` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L102)

<a id="function-function-git-remote-http-send-function-send-handles-parts-url-method-suffix-auth-mime-accept-payload-src-git-remote-http-ml-874329951"></a>
### _send

```ml
function _send(handles, parts, url, method, suffix, auth, mime, accept, payload)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handles` | `dynamic` | — |  |
| `parts` | `dynamic` | — |  |
| `url` | `dynamic` | — |  |
| `method` | `dynamic` | — |  |
| `suffix` | `dynamic` | — |  |
| `auth` | `dynamic` | — |  |
| `mime` | `dynamic` | — |  |
| `accept` | `dynamic` | — |  |
| `payload` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L134)

<a id="function-function-git-remote-http-valid-function-valid-handle-src-git-remote-http-ml-444471579"></a>
### _valid

```ml
function _valid(handle)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `handle` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L97)

<a id="function-function-git-remote-http-parse-function-parse-url-src-git-remote-http-ml-1355804214"></a>
### parse

```ml
function parse(url)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `url` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L61)

<a id="function-function-git-remote-http-request-function-request-url-service-payload-void-src-git-remote-http-ml-670477354"></a>
### request

```ml
function request(url, service, payload = void)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `url` | `dynamic` | — |  |
| `service` | `dynamic` | — |  |
| `payload` | `dynamic` | <code>void</code> |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L178)

<a id="extern_function-extern-function-git-remote-http-winhttpclosehandle-extern-function-winhttpclosehandle-h-as-ptr-from-winhttp-dll-returns-bool-src-git-remote-http-ml-1704807921"></a>
### WinHttpCloseHandle

```ml
extern function WinHttpCloseHandle(h as ptr) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `h` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L57)

<a id="extern_function-extern-function-git-remote-http-winhttpconnect-extern-function-winhttpconnect-session-as-ptr-host-as-wstr-port-as-int-reserved-as-u32-from-winhttp-dll-returns-ptr-src-git-remote-http-ml-1150708605"></a>
### WinHttpConnect

```ml
extern function WinHttpConnect(session as ptr, host as wstr, port as int, reserved as u32) from "winhttp.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `session` | `ptr` | — |  |
| `host` | `wstr` | — |  |
| `port` | `int` | — |  |
| `reserved` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L41)

<a id="extern_function-extern-function-git-remote-http-winhttpopen-extern-function-winhttpopen-name-as-wstr-n-as-u32-proxy-as-ptr-bypass-as-ptr-flags-as-u32-from-winhttp-dll-returns-ptr-src-git-remote-http-ml-82308839"></a>
### WinHttpOpen

```ml
extern function WinHttpOpen(name as wstr, n as u32, proxy as ptr, bypass as ptr, flags as u32) from "winhttp.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `name` | `wstr` | — |  |
| `n` | `u32` | — |  |
| `proxy` | `ptr` | — |  |
| `bypass` | `ptr` | — |  |
| `flags` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L39)

<a id="extern_function-extern-function-git-remote-http-winhttpopenrequest-extern-function-winhttpopenrequest-conn-as-ptr-method-as-wstr-path-as-wstr-version-as-ptr-referrer-as-ptr-accept-as-ptr-flags-as-u32-from-winhttp-dll-returns-ptr-src-git-remote-http-ml-2117036967"></a>
### WinHttpOpenRequest

```ml
extern function WinHttpOpenRequest(conn as ptr, method as wstr, path as wstr, version as ptr, referrer as ptr, accept as ptr, flags as u32) from "winhttp.dll" returns ptr
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `conn` | `ptr` | — |  |
| `method` | `wstr` | — |  |
| `path` | `wstr` | — |  |
| `version` | `ptr` | — |  |
| `referrer` | `ptr` | — |  |
| `accept` | `ptr` | — |  |
| `flags` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L43)

<a id="extern_function-extern-function-git-remote-http-winhttpqueryheaders-extern-function-winhttpqueryheaders-req-as-ptr-level-as-u32-name-as-ptr-result-as-bytes-n-as-bytes-index-as-ptr-from-winhttp-dll-returns-bool-src-git-remote-http-ml-1173468095"></a>
### WinHttpQueryHeaders

```ml
extern function WinHttpQueryHeaders(req as ptr, level as u32, name as ptr, result as bytes, n as bytes, index as ptr) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `req` | `ptr` | — |  |
| `level` | `u32` | — |  |
| `name` | `ptr` | — |  |
| `result` | `bytes` | — |  |
| `n` | `bytes` | — |  |
| `index` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L53)

<a id="extern_function-extern-function-git-remote-http-winhttpreaddata-extern-function-winhttpreaddata-req-as-ptr-data-as-bytes-n-as-u32-used-as-bytes-from-winhttp-dll-returns-bool-src-git-remote-http-ml-144524064"></a>
### WinHttpReadData

```ml
extern function WinHttpReadData(req as ptr, data as bytes, n as u32, used as bytes) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `req` | `ptr` | — |  |
| `data` | `bytes` | — |  |
| `n` | `u32` | — |  |
| `used` | `bytes` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L55)

<a id="extern_function-extern-function-git-remote-http-winhttpreceiveresponse-extern-function-winhttpreceiveresponse-req-as-ptr-reserved-as-ptr-from-winhttp-dll-returns-bool-src-git-remote-http-ml-1750254517"></a>
### WinHttpReceiveResponse

```ml
extern function WinHttpReceiveResponse(req as ptr, reserved as ptr) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `req` | `ptr` | — |  |
| `reserved` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L51)

<a id="extern_function-extern-function-git-remote-http-winhttpsendrequest-extern-function-winhttpsendrequest-req-as-ptr-headers-as-wstr-n-as-u32-data-as-bytes-count-as-u32-size-as-u32-ctx-as-ptr-from-winhttp-dll-returns-bool-src-git-remote-http-ml-1513519111"></a>
### WinHttpSendRequest

```ml
extern function WinHttpSendRequest(req as ptr, headers as wstr, n as u32, data as bytes, count as u32, size as u32, ctx as ptr) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `req` | `ptr` | — |  |
| `headers` | `wstr` | — |  |
| `n` | `u32` | — |  |
| `data` | `bytes` | — |  |
| `count` | `u32` | — |  |
| `size` | `u32` | — |  |
| `ctx` | `ptr` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L49)

<a id="extern_function-extern-function-git-remote-http-winhttpsetoption-extern-function-winhttpsetoption-req-as-ptr-option-as-u32-value-as-bytes-n-as-u32-from-winhttp-dll-returns-bool-src-git-remote-http-ml-1523174260"></a>
### WinHttpSetOption

```ml
extern function WinHttpSetOption(req as ptr, option as u32, value as bytes, n as u32) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `req` | `ptr` | — |  |
| `option` | `u32` | — |  |
| `value` | `bytes` | — |  |
| `n` | `u32` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L45)

<a id="extern_function-extern-function-git-remote-http-winhttpsettimeouts-extern-function-winhttpsettimeouts-session-as-ptr-a-as-int-b-as-int-c-as-int-d-as-int-from-winhttp-dll-returns-bool-src-git-remote-http-ml-1119308097"></a>
### WinHttpSetTimeouts

```ml
extern function WinHttpSetTimeouts(session as ptr, a as int, b as int, c as int, d as int) from "winhttp.dll" returns bool
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `session` | `ptr` | — |  |
| `a` | `int` | — |  |
| `b` | `int` | — |  |
| `c` | `int` | — |  |
| `d` | `int` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/git/remote_http.ml#L47)
