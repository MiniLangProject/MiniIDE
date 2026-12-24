# `src/ai/provider.ml`

[Home](README.md) · [Files](Files.md)

Asynchronous client for the per-project MiniLLM helper.

Package: [`ai.provider`](Package-ai-provider-736276914.md)

Reachable from entry: **yes**

## Imports

- `ai/channel.ml` as `channel` → [src/ai/channel.ml](File-src-ai-channel-ml-995916935.md)
- `build/build_service.ml` as `jobs` → [src/build/build_service.ml](File-src-build-build-service-ml-412506232.md)
- `project/project.ml` as `projects` → [src/project/project.ml](File-src-project-project-ml-1533851532.md)
- `std/fs.ml` as `fs` → `../MiniLangCompilerML/std/fs.ml` — external dependency
- `std/process.ml` as `proc` → `../MiniLangCompilerML/std/process.ml` — external dependency
- `std/time.ml` as `clock` → `../MiniLangCompilerML/std/time.ml` — external dependency

## Declarations

- [ai.provider.Client](Type-ai-provider-client-2006761123.md) — struct
<a id="function-function-ai-provider-create-function-create-src-ai-provider-ml-938438539"></a>
### create

```ml
function create()
```


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ai/provider.ml#L23)

<a id="function-function-ai-provider-poll-function-poll-client-src-ai-provider-ml-1549072632"></a>
### poll

```ml
function poll(client)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ai/provider.ml#L70)

<a id="function-function-ai-provider-reply-function-reply-client-text-src-ai-provider-ml-719889543"></a>
### reply

```ml
function reply(client, text)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `text` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ai/provider.ml#L88)

<a id="function-function-ai-provider-start-function-start-client-ws-config-prompt-context-src-ai-provider-ml-1029926971"></a>
### start

```ml
function start(client, ws, config, prompt, context)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |
| `ws` | `dynamic` | — |  |
| `config` | `dynamic` | — |  |
| `prompt` | `dynamic` | — |  |
| `context` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ai/provider.ml#L45)

<a id="function-function-ai-provider-stop-function-stop-client-src-ai-provider-ml-966641236"></a>
### stop

```ml
function stop(client)
```

| Parameter | Type | Default | Description |
| --- | --- | --- | --- |
| `client` | `dynamic` | — |  |


[View source](https://github.com/MiniLangProject/MiniIDE/blob/main/src/ai/provider.ml#L28)

- [ai.provider.ToolCall](Type-ai-provider-toolcall-1373709394.md) — struct
