# MiniLang language server

Run the Python stdio server from the MiniIDE checkout. Use the same Python
environment as MiniLangCompilerPy. A sibling compiler checkout is detected
automatically. Set MINILANG_ROOT or pass --compiler-root to use another
trusted compiler checkout.

    python3 tools/minilang_lsp.py --compiler-root ../MiniLangCompilerPy --include src --include ../MiniGui

On Windows use python instead of python3. In an LSP client use the interpreter
as the command, the absolute script path as the first argument and stdio as
the transport. Configure file associations for .ml and .ml2. Extra import
roots can be supplied by repeating --include. Relative include roots are
resolved from the server's working directory.

The server and MiniIDE's built-in worker both use tools/intellisense.py.
The server handles initialize, initialized, shutdown and exit, full-document
textDocument/didOpen, didChange and didClose, and the following features.

- textDocument/publishDiagnostics reports parser errors on open and change
  and clears them on close. It does not run code generation or a project build.
- textDocument/completion offers matching declarations, locals, typed
  members and imported symbols after a dot or a two-character prefix.
- textDocument/hover shows signatures and adjacent source documentation for
  resolved declarations.
- textDocument/signatureHelp identifies the active argument using the
  compiler's token stream, including nested calls.

Positions are zero-based UTF-16 code units. Use local file URIs and full
document changes. The current document is analyzed in memory. Imports are
read from disk. One workspace root is used per server. Requests are processed
sequentially and analysis is synchronous within the server. Incremental
range updates, cancellation of running work and LSP code actions are outside
this implementation. MiniIDE provides its own quick fixes.

Run the transport test from the MiniIDE checkout with

    python3 tests/lsp_test.py ../MiniLangCompilerPy
