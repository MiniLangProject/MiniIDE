# `src/ai/channel.ml`

[Home](README.md) · [Files](Files.md)

Single-reader mailboxes under the per-user session directory.

Package: [`ai.channel`](Package-ai-channel-1720390890.md)

Reachable from entry: **yes**

## Imports

- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/json.ml` as `json` → `../MiniLangCompilerML/std/json.ml` — external dependency

## Declarations

<a id="function-function-ai-channel-put-function-put-path-fields-src-ai-channel-ml-1524448903"></a>
### put

```ml
function put(path, fields)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |
| `fields` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ai/channel.ml#L9)

<a id="function-function-ai-channel-take-function-take-path-src-ai-channel-ml-26393158"></a>
### take

```ml
function take(path)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `path` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ai/channel.ml#L18)
