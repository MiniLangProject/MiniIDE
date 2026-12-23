# SPDX-License-Identifier: Apache-2.0
"""Exercise the language server through its stdio JSON-RPC transport."""
import io
import json
from pathlib import Path
import subprocess
import sys
import tempfile

repo = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(repo / "tools"))
from minilang_lsp import read_message


def frame(method, params=None, number=None):
    value = {"jsonrpc": "2.0", "method": method, "params": params or {}}
    if number is not None:
        value["id"] = number
    raw = json.dumps(value, ensure_ascii=False).encode("utf-8")
    return f"Content-Length: {len(raw)}\r\n\r\n".encode("ascii") + raw


def exercise(project, compiler):
    modern = (project / "main.ml2").as_uri()
    classic = (project / "helpers.ml").as_uri()
    code = "/// Summe zweier Zahlen.\nint add(int a, int b) { return a+b; }\nint run() { return add(1, 2); }"
    incomplete = 'import std.string as s;\nvoid test() { print("🌳"); s.tr'
    requests = [
        frame("initialize", {"rootUri": project.as_uri()}, 1),
        frame("initialized"),
        frame("textDocument/didOpen", {"textDocument": {"uri": modern, "text": code, "version": 1}}),
        frame("textDocument/hover", {"textDocument": {"uri": modern}, "position": {"line": 2, "character": 21}}, 2),
        frame("textDocument/signatureHelp", {"textDocument": {"uri": modern},
                                             "position": {"line": 2, "character": 26}}, 3),
        frame("textDocument/didChange", {"textDocument": {"uri": modern, "version": 3},
                                         "contentChanges": [{"text": incomplete}]}),
        frame("textDocument/didChange", {"textDocument": {"uri": modern, "version": 2},
                                         "contentChanges": [{"text": "old"}]}),
        frame("textDocument/completion", {"textDocument": {"uri": modern},
                                          "position": {"line": 1, "character": 31}}, 4),
        frame("textDocument/didClose", {"textDocument": {"uri": modern}}),
        frame("textDocument/didOpen", {"textDocument": {"uri": classic, "version": 1,
                 "text": "function test(args)\n  print (;\nend function\n"}}),
        frame("textDocument/didClose", {"textDocument": {"uri": classic}}),
        frame("unknown", number=5),
        frame("shutdown", number=6),
        frame("exit"),
    ]
    command = [sys.executable, str(repo / "tools" / "minilang_lsp.py"), "--compiler-root", str(compiler)]
    result = subprocess.run(command, input=b"".join(requests), capture_output=True, timeout=30)
    assert result.returncode == 0, result.stderr
    stream = io.BytesIO(result.stdout)
    responses = []
    while message := read_message(stream):
        responses.append(message)
    by_id = {m["id"]: m for m in responses if "id" in m}
    assert by_id[1]["result"]["capabilities"]["textDocumentSync"]["change"] == 1
    assert "Summe zweier Zahlen" in by_id[2]["result"]["contents"]["value"], by_id
    assert by_id[3]["result"]["activeParameter"] == 1, by_id
    completion = by_id[4]["result"]["items"][0]
    assert completion["label"] == "trim", completion
    assert completion["textEdit"]["range"] == {"start": {"line": 1, "character": 29},
                                                "end": {"line": 1, "character": 31}}, completion
    assert by_id[5]["error"]["code"] == -32601
    assert by_id[6]["result"] is None
    diagnostics = [m["params"] for m in responses if m.get("method") == "textDocument/publishDiagnostics"]
    assert len(diagnostics) == 5, diagnostics
    assert not diagnostics[0]["diagnostics"] and diagnostics[1]["version"] == 3 and diagnostics[1]["diagnostics"]
    assert not diagnostics[2]["diagnostics"] and diagnostics[3]["uri"] == classic
    assert diagnostics[3]["diagnostics"][0]["range"]["start"] == {"line": 1, "character": 9}, diagnostics[3]
    assert not diagnostics[4]["diagnostics"]


if __name__ == "__main__":
    root = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else repo.parent / "MiniLangCompilerPy"
    with tempfile.TemporaryDirectory(prefix="MiniIDE LSP ") as folder:
        exercise(Path(folder), root)
    print("MiniLang LSP stdio tests OK")
