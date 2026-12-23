#!/usr/bin/env python3
# Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
"""MiniLang language server. See LSP.md for configuration and supported requests."""

from __future__ import annotations

import argparse
import json
import os
from pathlib import Path
import re
import sys
from urllib.parse import urlsplit
from urllib.request import url2pathname

from intellisense import analyze


def read_message(stream):
    headers = {}
    while True:
        line = stream.readline()
        if not line:
            return None
        if not line.strip():
            break
        name, _, value = line.partition(b":")
        headers[name.strip().lower()] = value.strip()
    size = int(headers[b"content-length"])
    if size < 0:
        raise ValueError("Invalid Content-Length")
    payload = stream.read(size)
    if len(payload) != size:
        raise EOFError("Incomplete JSON-RPC message")
    return json.loads(payload.decode("utf-8"))


def send(**message):
    body = json.dumps({"jsonrpc": "2.0", **message}, ensure_ascii=False).encode("utf-8")
    stream = sys.stdout.buffer
    stream.write(f"Content-Length: {len(body)}\r\n\r\n".encode("ascii") + body)
    stream.flush()


def file_path(uri):
    parsed = urlsplit(uri)
    if parsed.scheme != "file" or parsed.netloc not in {"", "localhost"}:
        raise ValueError("A local file URI is required")
    return Path(url2pathname(parsed.path)).resolve()


def units(text):
    return len(text.encode("utf-16-le")) // 2


def offset(text, character):
    if character < 0:
        raise ValueError("Negative document column")
    return len(text.encode("utf-16-le")[:character * 2].decode("utf-16-le", errors="ignore"))


def point(row, col):
    return {"line": row, "character": col}


def diagnostic(lines, row, col, message):
    line = min(max(0, row - 1), len(lines) - 1)
    text = lines[line]
    index = min(max(0, col - 1), max(0, len(text)-1))
    start = units(text[:index])
    end = units(text[:index+1])
    return {"source": "MiniLang", "severity": 1, "message": message,
            "range": {"start": point(line, start), "end": point(line, end)}}


def symbol_at(line, col):
    left = re.search(r"[\w.]*$", line[:col])
    right = re.match(r"\w*", line[col:])
    return (left[0] + right[0]).rstrip(".")


class Server:
    def __init__(self, compiler, includes):
        self.compiler = compiler
        self.includes = includes
        self.project = None
        self.documents = {}
        self.initialized = False
        self.shutdown = False

    def request(self, method, params):
        if method == "initialize":
            if self.initialized:
                raise ValueError("Server already initialized")
            uri = params.get("rootUri")
            if not uri and params.get("workspaceFolders"):
                uri = params["workspaceFolders"][0]["uri"]
            self.project = file_path(uri) if uri else None
            self.initialized = True
            return {"capabilities": {
                "positionEncoding": "utf-16",
                "textDocumentSync": {"openClose": True, "change": 1},
                "hoverProvider": True,
                "completionProvider": {"triggerCharacters": ["."]},
                "signatureHelpProvider": {"triggerCharacters": ["(", ","]},
            }, "serverInfo": {"name": "MiniLang"}}
        if method == "shutdown":
            self.shutdown = True
            return None
        if method in {"initialized", "$/cancelRequest", "$/setTrace"}:
            return None
        if method not in {"textDocument/" + name for name in
                          ("didOpen", "didChange", "didClose", "hover", "completion", "signatureHelp")}:
            raise NotImplementedError(method)
        doc = params["textDocument"]
        uri = doc["uri"]
        path = file_path(uri)
        if path.suffix.lower() not in {".ml", ".ml2"}:
            raise ValueError("Expected a .ml or .ml2 document")
        if method == "textDocument/didClose":
            self.documents.pop(uri, None)
            send(method="textDocument/publishDiagnostics", params={"uri": uri, "diagnostics": []})
            return None
        if method == "textDocument/didOpen":
            self.documents[uri] = (doc["version"], doc["text"])
        if uri not in self.documents:
            raise ValueError("Document is not open")
        if method == "textDocument/didChange":
            changes = params["contentChanges"]
            if not changes or doc["version"] <= self.documents[uri][0]:
                return None
            if any("range" in change for change in changes):
                raise ValueError("This server requires full document synchronization")
            self.documents[uri] = (doc["version"], changes[-1]["text"])
        version, source = self.documents[uri]
        source = source.replace("\r\n", "\n").replace("\r", "\n")
        lines = source.split("\n")
        position = params.get("position", point(0, 0))
        row = position["line"]
        if not 0 <= row < len(lines):
            raise ValueError("Line is outside document")
        col = offset(lines[row], position["character"])
        hover = symbol_at(lines[row], col) if method == "textDocument/hover" else ""
        project = self.project if self.project and path.is_relative_to(self.project) else path.parent
        rows = analyze(project, self.compiler, path, source, row+1, col+1, hover, self.includes)
        if method in {"textDocument/didOpen", "textDocument/didChange"}:
            problems = [diagnostic(lines, *item[1:]) for item in rows if item[0] == "ERROR"]
            send(method="textDocument/publishDiagnostics",
                 params={"uri": uri, "version": version, "diagnostics": problems})
        if method == "textDocument/completion":
            items = []
            kinds = {"function": 3, "method": 2, "type": 7, "module": 9, "field": 5, "local": 6}
            for item in rows:
                if item[0] != "ITEM":
                    continue
                _, prefix, name, kind = item
                label = name.rsplit(".", 1)[-1]
                end = units(lines[row][:col])
                start = end - units(prefix.rsplit(".", 1)[-1])
                items.append({"label": label, "kind": kinds.get(kind, 1),
                              "textEdit": {"range": {"start": point(row, start), "end": point(row, end)},
                                           "newText": label}})
            return {"isIncomplete": True, "items": items}
        for item in rows:
            if method == "textDocument/hover" and item[0] == "HOVER":
                return {"contents": {"kind": "plaintext", "value": item[1]}}
            if method == "textDocument/signatureHelp" and item[0] == "CALL":
                match = re.match(r"Argument (\d+)\s*\|\s*(.*)", item[1])
                if match:
                    label = match[2]
                    raw = label.partition("(")[2].rpartition(")")[0]
                    params = [{"label": arg.strip()} for arg in raw.split(",") if arg.strip()]
                    active = min(int(match[1])-1, max(0, len(params)-1))
                    return {"signatures": [{"label": label, "parameters": params}],
                            "activeSignature": 0, "activeParameter": active}
        return None

    def run(self):
        while True:
            try:
                request = read_message(sys.stdin.buffer)
            except (KeyError, ValueError, EOFError):
                send(id=None, error={"code": -32700, "message": "Malformed JSON-RPC message"})
                continue
            if request is None:
                return 0 if self.shutdown else 1
            if not isinstance(request, dict) or request.get("jsonrpc") != "2.0" or "method" not in request:
                send(id=None, error={"code": -32600, "message": "Invalid JSON-RPC request"})
                continue
            method = request["method"]
            if method == "exit":
                return 0 if self.shutdown else 1
            error = None
            try:
                if not self.initialized and method != "initialize":
                    error = {"code": -32002, "message": "Server not initialized"}
                elif self.shutdown:
                    error = {"code": -32600, "message": "Server shut down"}
                else:
                    result = self.request(method, request.get("params") or {})
            except NotImplementedError:
                error = {"code": -32601, "message": f"Unknown method {method}"}
            except (KeyError, ValueError, IndexError, TypeError) as exc:
                error = {"code": -32602, "message": str(exc)}
            except Exception as exc:
                error = {"code": -32603, "message": str(exc)}
            if "id" in request:
                if error:
                    send(id=request["id"], error=error)
                else:
                    send(id=request["id"], result=result)
            elif error and error["code"] != -32601:
                print(f"{method}: {error['message']}", file=sys.stderr)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--compiler-root", type=Path,
                        default=os.environ.get("MINILANG_ROOT", Path(__file__).resolve().parents[2] / "MiniLangCompilerPy"))
    parser.add_argument("--include", type=Path, default=[], action="append")
    args = parser.parse_args()
    if not (args.compiler_root / "mlc" / "frontend.py").is_file():
        parser.error("--compiler-root must point to a MiniLangCompilerPy checkout")
    return Server(args.compiler_root.resolve(), [p.resolve() for p in args.include]).run()


if __name__ == "__main__":
    raise SystemExit(main())
