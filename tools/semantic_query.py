# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0

"""Query MiniLang compiler ASTs for scoped member completion and navigation."""

from __future__ import annotations

import argparse
import re
import sys
from dataclasses import dataclass
from itertools import chain
from pathlib import Path


@dataclass
class MemberInfo:
    name: str
    kind: str
    result_type: str
    file: Path
    line: int


def load_frontend(compiler_root: Path):
    root = str(compiler_root.resolve())
    if root not in sys.path:
        sys.path.insert(0, root)
    from mlc import frontend, minilang_parser  # type: ignore[import-not-found]
    if hasattr(minilang_parser, "set_compile_target"):
        minilang_parser.set_compile_target("windows" if sys.platform == "win32" else "linux")
    return frontend, minilang_parser


def parse_buffer(frontend, parser, text: str, filename: Path, *, collect=False):
    """Run the compiler's grammar on an editor snapshot with its original path."""
    modern = filename.suffix.lower() == ".ml2"
    normalized = text if modern else frontend.normalize_code_for_tokenizer(text)
    if modern:
        from mlc import modern_lexer, modern_parser
        grammar, tokenize = modern_parser, modern_lexer.tokenize
    else:
        grammar, tokenize = parser, parser.tokenize
    prepared = grammar.preprocess_compile_directives(normalized, str(filename))
    tokens = tokenize(prepared)
    options = dict(collect_errors=True, max_errors=12) if collect else {}
    instance = grammar.Parser(tokens, normalized, str(filename), **options)
    ast = instance.parse_program()
    return normalized, ast, tokens, getattr(instance, "errors", [])


def parse_text(frontend, parser, text: str, filename: Path):
    return parse_buffer(frontend, parser, text, filename)[:2]


def line_at(text: str, position: int | None) -> int:
    return text.count("\n", 0, max(0, position or 0)) + 1


def field_line(text: str, struct_pos: int | None, name: str) -> int:
    lines = text.splitlines()
    start = line_at(text, struct_pos)
    if "{" in lines[start - 1] or (start < len(lines) and lines[start].lstrip().startswith("{")):
        body = text.find("{", struct_pos or 0)
        end = text.find("}", body)
        match = re.search(r"\b" + re.escape(name) + r"\s*(?:;|=)", text[body:end])
        if match:
            return line_at(text, body + match.start())
    pattern = re.compile(r"^\s*(?:(?:public|private|protected|static)\s+)*" + re.escape(name) + r"\b")
    for index in range(start, min(len(lines), start + 300)):
        line = lines[index]
        if line.strip().startswith(("end struct", "end class")):
            break
        if pattern.match(line):
            return index + 1
    return start


def child_statements(stmt):
    for attribute in ("body", "then_body", "else_body", "default_body"):
        value = getattr(stmt, attribute, None)
        if isinstance(value, list):
            yield from value
    for branch in getattr(stmt, "elifs", []):
        if isinstance(branch, tuple) and len(branch) == 2:
            yield from branch[1]
    for case in getattr(stmt, "cases", []):
        yield from getattr(case, "body", [])


def walk(statements):
    for stmt in statements:
        yield stmt
        yield from walk(child_statements(stmt))
        for method in getattr(stmt, "methods", []):
            yield method
            yield from walk(getattr(method, "body", []))


def type_name(value: str | None) -> str:
    if not value:
        return ""
    return value.split("[")[0].split("?")[0].strip()


def build_types(project: Path, current: Path, current_text: str, frontend, parser):
    types: dict[str, dict[str, MemberInfo]] = {}
    ast_by_file = {}
    visited = 0
    sources = (source for source in project.rglob("*.ml*")
               if source.suffix.lower() in {".ml", ".ml2"} and source.is_file())
    for source in chain((current,), sources):
        if source.resolve() in ast_by_file:
            continue
        if source != current and any(part.lower() in ("build", "dist", ".git") for part in source.relative_to(project).parts):
            continue
        visited += 1
        if visited > 2000:
            break
        try:
            text = current_text if source.resolve() == current.resolve() else source.read_text(encoding="utf-8")
            if source == current:
                # Member queries often run just after typing the dot.
                normalized, ast, _, _ = parse_buffer(frontend, parser, text, source, collect=True)
            else:
                normalized, ast = parse_text(frontend, parser, text, source)
        except Exception:
            if source.resolve() == current.resolve():
                raise
            continue
        ast_by_file[source.resolve()] = (normalized, ast)
        for stmt in walk(ast):
            if not isinstance(stmt, parser.StructDef):
                continue
            members: dict[str, MemberInfo] = {}
            for index, name in enumerate(stmt.fields):
                declared = stmt.field_types[index] if index < len(stmt.field_types) else None
                members[name] = MemberInfo(name, "field", type_name(declared), source, field_line(normalized, stmt.pos, name))
            for method in stmt.methods:
                members[method.name] = MemberInfo(
                    method.name, "method", type_name(method.return_type), source, line_at(normalized, method.pos)
                )
            types[stmt.name] = members
    return types, ast_by_file[current.resolve()]


def enclosing_function(ast, normalized: str, cursor_line: int, parser):
    chosen = None
    chosen_owner = ""
    for stmt in ast:
        candidates = [(stmt, "")] if isinstance(stmt, parser.FunctionDef) else []
        if isinstance(stmt, parser.StructDef):
            candidates += [(method, stmt.name) for method in stmt.methods]
        for function, owner in candidates:
            start = line_at(normalized, function.pos)
            if start > cursor_line:
                continue
            end_marker = normalized.find("end function", function.pos or 0)
            if str(getattr(function, "_filename", "")).lower().endswith(".ml2"):
                depth = 0
                end_marker = -1
                for match in re.finditer(r'//[^\n]*|/\*.*?\*/|"(?:\\.|[^"\\])*"|[{}]', normalized[function.pos or 0:], re.S):
                    if match[0] == "{":
                        depth += 1
                    if match[0] == "}":
                        depth -= 1
                        if depth == 0:
                            end_marker = match.start() + (function.pos or 0)
                            break
            end = line_at(normalized, end_marker) if end_marker >= 0 else len(normalized.splitlines())
            if cursor_line <= end and (chosen is None or start >= line_at(normalized, chosen.pos)):
                chosen = function
                chosen_owner = owner
    return chosen, chosen_owner


def expression_type(expr, bindings: dict[str, str], types: dict[str, dict[str, MemberInfo]], parser) -> str:
    if isinstance(expr, parser.Var):
        return bindings.get(expr.name, expr.name if expr.name in types else "")
    if isinstance(expr, parser.Call):
        return expression_type(expr.callee, bindings, types, parser)
    if isinstance(expr, parser.Member):
        base = expression_type(expr.target, bindings, types, parser)
        member = types.get(base, {}).get(expr.name)
        return member.result_type if member else ""
    return ""


def receiver_type(receiver: str, function, owner: str, normalized: str, cursor_line: int, types, parser) -> str:
    bindings: dict[str, str] = {}
    if function is not None:
        for index, name in enumerate(function.params):
            declared = function.param_types[index] if index < len(function.param_types) else None
            if declared:
                bindings[name] = type_name(declared)
        assignments = [stmt for stmt in walk(function.body) if isinstance(stmt, parser.Assign)]
        assignments.sort(key=lambda stmt: stmt.pos or 0)
        for stmt in assignments:
            if line_at(normalized, stmt.pos) > cursor_line:
                break
            inferred = type_name(stmt.declared_type) or expression_type(stmt.expr, bindings, types, parser)
            if inferred:
                bindings[stmt.name] = inferred
    parts = receiver.split(".")
    if not parts or not all(parts):
        return ""
    first = parts[0]
    current = owner if first == "this" else bindings.get(first, first if first in types else "")
    for part in parts[1:]:
        member = types.get(current, {}).get(part)
        current = member.result_type if member else ""
        if not current:
            break
    return current


def query(project: Path, compiler_root: Path, current: Path, current_text: str, cursor_line: int, receiver: str):
    frontend, parser = load_frontend(compiler_root)
    types, (normalized, ast) = build_types(project, current, current_text, frontend, parser)
    function, owner = enclosing_function(ast, normalized, cursor_line, parser)
    resolved = receiver_type(receiver, function, owner, normalized, cursor_line, types, parser)
    print(f"TYPE\t{resolved}")
    for member in types.get(resolved, {}).values():
        print(f"MEMBER\t{member.name}\t{member.kind}\t{member.result_type}\t{member.file}\t{member.line}")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    parser.add_argument("compiler_root", type=Path)
    parser.add_argument("current", type=Path)
    parser.add_argument("source_text", type=Path)
    parser.add_argument("cursor_line", type=int)
    parser.add_argument("receiver")
    args = parser.parse_args()
    try:
        query(args.project.resolve(), args.compiler_root.resolve(), args.current.resolve(),
              args.source_text.read_text(encoding="utf-8"), args.cursor_line, args.receiver)
    except Exception as exc:
        print(f"ERROR\t{type(exc).__name__}: {exc}")
        return 2
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
