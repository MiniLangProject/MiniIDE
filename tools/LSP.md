# Native MiniLang language server

Build MiniIDE with `tools/build.ps1` or `tools/build_linux.sh`. The console
executable next to MiniIDE links the self-hosted MiniLang parser directly.
It can also run independently as a stdio LSP server.

    build/minilang_lsp.exe --compiler-root ../MiniLangCompilerML --include src --include ../MiniGui
    build/linux/minilang_lsp --compiler-root ../MiniLangCompilerML --include src --include ../MiniGui

In an LSP client use the executable as the command, stdio as the transport,
and associate both .ml and .ml2 files. Additional import roots can be supplied
by repeating `--include`. Relative roots resolve from the working directory.
`MINILANG_ROOT` selects an SDK source tree for imported standard library symbols.
The server can also discover a sibling MiniLangCompilerML source directory.

Both the editor worker and the stdio server use `src/lang/analysis.ml` and
`src/lang/queries.ml`. The stdio server handles initialize, initialized,
shutdown, exit and full-document didOpen, didChange and didClose notifications.

- publishDiagnostics reports parser errors on open and change and clears them
  on close. It does not run code generation or a project build.
- completion offers matching declarations, locals, typed members and
  imported symbols after a dot or a two-character prefix.
- hover shows signatures and adjacent source documentation for resolved
  declarations.
- signatureHelp identifies the active argument using the compiler's token
  stream, including nested calls.

Positions are zero-based UTF-16 code units. Use local file URIs and full
document changes. The current document is analyzed in memory. Imports are
read from disk. One workspace root is used per server. Requests are processed
sequentially with an 8 MiB limit per message. Incremental range updates,
cancellation and LSP code actions are outside this implementation.
MiniIDE provides its own quick fixes.

Run the transport test from the MiniIDE checkout with one of these commands.

    ./tests/lsp_windows.ps1 (Resolve-Path build/minilang_lsp.exe).Path (Resolve-Path ../MiniLangCompilerML).Path
    bash tests/lsp_linux.sh build/linux/minilang_lsp ../MiniLangCompilerML
