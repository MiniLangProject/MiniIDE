# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Single editor snapshot. Output is UTF-8 TSV, lines and columns are 1-based."""

from __future__ import annotations

import argparse
import os
import re
import sys
from pathlib import Path

import semantic_query as sem


def signature(node, modern):
    name = node.name
    if not hasattr(node, "params"):
        return name
    parts = []
    declared = getattr(node, "param_types", ())
    for i, param in enumerate(node.params):
        kind = declared[i] if i < len(declared) else getattr(param, "ty", None)
        param = getattr(param, "name", param)
        if kind and modern:
            param = f"{kind} {param}"
        elif kind:
            param += f" as {kind}"
        parts.append(param)
    result = getattr(node, "return_type", None) or getattr(node, "ret_ty", None)
    label = f"{name}({', '.join(parts)})"
    if result:
        return f"{result} {label}" if modern else f"{label} returns {result}"
    return label


def describe(node, source, modern):
    """Include the adjacent documentation block, ignoring internal metadata."""
    lines = source[:node.pos].rstrip(" \t").splitlines()
    doc = []
    for line in reversed(lines):
        if not line.lstrip().startswith("//"):
            break
        value = line.lstrip().lstrip("/!").strip()
        if value and not value.startswith(("@", "Copyright", "SPDX")):
            doc.append(value)
    label = signature(node, modern)
    if doc:
        label += "  |  " + " ".join(reversed(doc))
    return label[:185]


def call_context(tokens, source, cursor):
    """Read compiler tokens so commas in strings and nested calls don't count."""
    stack = []
    for token in tokens:
        if token.pos >= cursor:
            break
        if token.kind in ("STRING", "STR", "CHAR"):
            continue
        if token.value in ("(", "[", "{"):
            match = re.search(r"([\w.]+)\s*$", source[max(0, token.pos-150):token.pos])
            stack.append([match[1] if match and token.value == "(" else "", 1])
        elif token.value in (")", "]", "}") and stack:
            stack.pop()
        elif token.value == "," and stack:
            stack[-1][1] += 1
    return next(((name, arg) for name, arg in reversed(stack) if name), ("", 0))


def candidate_path(stmt, roots):
    path = Path(stmt.path.replace("\\", "/"))
    for root in roots:
        candidate = root / path
        if candidate.suffix.lower() not in {".ml", ".ml2"}:
            continue
        if candidate.is_file():
            return candidate
        if stmt.module and candidate.with_suffix(".ml2").is_file():
            return candidate.with_suffix(".ml2")
    return None


def suggest_import(project, current, compiler, alias, modern):
    """Only offer an unambiguous module whose filename matches the receiver."""
    if not re.fullmatch(r"[a-zA-Z_]\w*", alias):
        return ""
    options = []
    for index, (directory, dirs, names) in enumerate(os.walk(project)):
        if index > 1000:
            return ""
        dirs[:] = [d for d in dirs if not d.startswith(".") and d not in {"build", "dist", "__pycache__", "node_modules"}]
        for name in names:
            if name in {alias + ".ml", alias + ".ml2"}:
                path = Path(directory) / name
                if path.resolve() != current and path.resolve().is_relative_to(project):
                    options.append('"' + Path(os.path.relpath(path, current.parent)).as_posix() + '"')
    if any((compiler / "std" / (alias + suffix)).is_file() for suffix in (".ml", ".ml2")):
        options.append("std." + alias)
    if len(options) != 1 or any(c in options[0].strip('"') for c in '\r\n\t"\\'):
        return ""
    return f"import {options[0]} as {alias}" + (";" if modern else "")


def token_at(tokens, source, cursor):
    """Avoid suggesting completions inside comments and string literals."""
    for token in reversed(tokens):
        if token.pos >= cursor:
            continue
        return token.kind in {"IDENT", "DOT", "KW", "MKW"} and token.pos + len(token.value) >= cursor
    return False


def analyze(project, compiler, current, source, line, col, hover="", includes=()):
    frontend, parser = sem.load_frontend(compiler)
    modern = current.suffix.lower() == ".ml2"
    source = source.replace("\r\n", "\n").replace("\r", "\n")
    lines = source.split("\n")
    line = min(max(1, line), len(lines))
    col = min(max(1, col), len(lines[line-1]) + 1)
    cursor = sum(len(row) + 1 for row in lines[:line-1]) + col - 1
    rows = []
    try:
        normalized, ast, tokens, errors = sem.parse_buffer(frontend, parser, source, current, collect=True)
    except Exception as exc:
        normalized, ast, tokens, errors = source, [], [], [exc]
    for err in errors:
        pos = max(0, min(len(normalized), getattr(err, "pos", 0) or 0))
        row = sem.line_at(normalized, pos)
        column = pos - normalized.rfind("\n", 0, pos)
        message = str(err).split("\n")[0][:160]
        if modern and message.startswith("Expected SEMI"):
            # Compiler points to the following token. Insert after the last
            # code token, before any trailing whitespace or comment.
            prev = next((t for t in reversed(tokens) if t.pos < pos and t.kind not in {"NL","EOF"}), None)
            if prev is not None and prev.end:
                row = sem.line_at(normalized, prev.end)
                column = prev.end - normalized.rfind("\n", 0, prev.end)
                rows.append(("INSERT", row, column, ";"))
        rows.append(("ERROR", row, column, message))

    # A trailing dot is intentionally incomplete. Parse a neutral member for
    # binding, preserving the original diagnostics and all preceding offsets.
    if cursor and source[cursor-1] == "." and errors:
        try:
            fixed = source[:cursor] + "_member" + source[cursor:]
            normalized, ast, _, _ = sem.parse_buffer(frontend, parser, fixed, current, collect=True)
        except Exception:
            pass
    prefix_match = re.search(r"[a-zA-Z_][\w.]*$", lines[line-1][:col-1])
    prefix = prefix_match[0] if prefix_match and token_at(tokens, source, cursor) else ""
    receiver, _, needle = prefix.rpartition(".")
    call, arg = call_context(tokens, source, cursor)
    definitions = {}
    types = {}
    members = {}
    aliases = {}
    imported_at = 0

    def add_module(nodes, code, path, namespace=""):
        for node in nodes:
            if isinstance(node, parser.StructDef):
                fields = {}
                for i, field in enumerate(node.fields):
                    result = sem.type_name(node.field_types[i]) if i < len(node.field_types) else ""
                    fields[field] = sem.MemberInfo(field, "field", result, path, sem.line_at(code, node.pos))
                for method in node.methods:
                    fields[method.name] = sem.MemberInfo(method.name, "method", sem.type_name(method.return_type),
                                                         path, sem.line_at(code, method.pos))
                    members[node.name, method.name] = (method, code, path)
                types[node.name] = fields
            if isinstance(node, (parser.StructDef, parser.FunctionDef, parser.ConstDecl)) or type(node).__name__ == "ExternFunctionDef":
                definitions[namespace + node.name] = (node, code, path)

    add_module(ast, normalized, current)
    for node in ast:
        if isinstance(node, parser.Import):
            alias = node.alias or Path(node.path).stem
            aliases[alias] = node
        if isinstance(node, parser.Import) or type(node).__name__ == "NamespaceDecl":
            imported_at = sem.line_at(normalized, node.pos)
    names = {receiver, call.partition(".")[0], hover.partition(".")[0]}
    for alias in names.intersection(aliases):
        path = candidate_path(aliases[alias], [current.parent, project, *includes, compiler])
        if not path:
            continue
        try:
            imported = path.read_text(encoding="utf-8-sig")
            code, nodes, _, _ = sem.parse_buffer(frontend, parser, imported, path, collect=True)
            add_module(nodes, code, path, alias + ".")
        except Exception:
            continue
    function, owner = sem.enclosing_function(ast, normalized, line, parser)
    locals_ = set(function.params) if function else set()
    if function:
        locals_.update(stmt.name for stmt in sem.walk(function.body)
                       if isinstance(stmt, parser.Assign) and sem.line_at(normalized, stmt.pos) <= line)
    if owner:
        locals_.add("this")
    for name in names - aliases.keys() - {""}:
        kind = sem.receiver_type(name, function, owner, normalized, line, types, parser)
        for field in types.get(kind, {}):
            if (kind, field) in members:
                definitions[name + "." + field] = members[kind, field]
    # Find missing module qualifiers even when the caret has moved past the
    # closing delimiter. The lexer excludes comments and quoted text here.
    start = cursor - col + 1
    on_line = [t for t in tokens if start <= t.pos < start + len(lines[line-1])]
    missing = {token.value for i, token in enumerate(on_line[:-1])
               if token.kind == "IDENT" and on_line[i+1].kind == "DOT"
               and (not i or on_line[i-1].kind != "DOT")}
    missing -= aliases.keys() | locals_ | definitions.keys()
    if len(missing) == 1 and not any(t.value in {"import", "package"} for t in on_line):
        fix = suggest_import(project, current, compiler, missing.pop(), modern)
        if fix:
            rows.append(("IMPORT", line, imported_at + 1, fix))

    if call in definitions:
        node, code, path = definitions[call]
        if hasattr(node, "params"):
            rows.append(("CALL", f"Argument {arg}  |  " + signature(node, path.suffix.lower() == ".ml2")))
    if hover in definitions:
        node, code, path = definitions[hover]
        rows.append(("HOVER", describe(node, code, path.suffix.lower() == ".ml2")))
    candidates = {}
    if receiver:
        kind = sem.receiver_type(receiver, function, owner, normalized, line, types, parser)
        for member in types.get(kind, {}).values():
            candidates[receiver + "." + member.name] = member.kind
    else:
        candidates.update({name: "local" for name in sorted(locals_)})
        candidates.update({name: "module" for name in aliases})
    for name, (node, _, _) in definitions.items():
        if isinstance(node, parser.StructDef):
            candidates[name] = "type"
        elif hasattr(node, "params"):
            candidates[name] = "function"
        else:
            candidates[name] = "constant"
    if prefix and (receiver or len(needle) >= 2):
        matches = [name for name in candidates if name != prefix and name.lower().startswith(prefix.lower())
                   and name.rpartition(".")[0] == receiver]
        for name in matches[:12]:
            rows.append(("ITEM", prefix, name, candidates[name]))
    return rows


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ("project", "compiler", "current", "snapshot"):
        parser.add_argument(name, type=Path)
    parser.add_argument("line", type=int)
    parser.add_argument("column", type=int)
    parser.add_argument("--hover", default="")
    parser.add_argument("--include", type=Path, action="append", default=[])
    options = parser.parse_args()
    sys.stdout.reconfigure(encoding="utf-8")
    rows = analyze(options.project.resolve(), options.compiler.resolve(), options.current.resolve(),
                   options.snapshot.read_text(encoding="utf-8-sig"), options.line, options.column,
                   options.hover, options.include)
    for row in rows:
        print("\t".join(re.sub(r"[\t\r\n\0]", " ", str(value)) for value in row))


if __name__ == "__main__":
    main()
