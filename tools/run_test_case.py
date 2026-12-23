# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0

"""Compile and execute one zero-argument MiniLang test function for MiniIDE."""

from __future__ import annotations

import argparse
import ctypes
import re
import subprocess
import sys
from pathlib import Path

from debug_session import attach_kill_on_close


IDENTIFIER = re.compile(r"[A-Za-z_][A-Za-z_0-9]*\Z")


def harness_source(module: str, function: str) -> str:
    if not IDENTIFIER.fullmatch(function):
        raise ValueError("a test case must be a top-level function")
    return (
        f'import "{module}" as miniide_case\n'
        "function main(args)\n"
        f"  result = miniide_case.{function}()\n"
        '  if typeof(result) == "bool" then\n'
        "    if result then return 0 end if\n"
        "    return 1\n"
        "  end if\n"
        '  if typeof(result) == "int" then return result end if\n'
        '  if typeof(result) == "error" then print result; return 1 end if\n'
        "  return 0\n"
        "end function\n"
    )


def run_case(root: Path, source: Path, function: str, compiler: Path, includes: list[Path]) -> int:
    root = root.resolve()
    source = source.resolve()
    compiler = compiler.resolve()
    if not source.is_relative_to(root) or not source.is_file():
        raise ValueError("test file must be inside the project")
    if not compiler.is_file():
        raise ValueError("compiler was not found")
    if not IDENTIFIER.fullmatch(function):
        raise ValueError("a test case must be a top-level function")
    module = source.relative_to(root).as_posix()
    output_dir = root / "build" / "miniide-test-cases"
    output_dir.mkdir(parents=True, exist_ok=True)
    entry = output_dir / "selected_test.ml"
    executable = output_dir / ("selected_test.exe" if sys.platform == "win32" else "selected_test")
    mirror = output_dir / "mirror"
    copied = 0
    for candidate in root.rglob("*"):
        if candidate.suffix.lower() not in {".ml", ".ml2"} or not candidate.is_file():
            continue
        relative = candidate.relative_to(root)
        if any(part.lower() in ("build", "dist", ".git") for part in relative.parts):
            continue
        destination = mirror / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        text = candidate.read_text(encoding="utf-8")
        if candidate == source and source.suffix.lower() == ".ml2":
            from debug_session import python_frontend_root
            from semantic_query import load_frontend, parse_buffer
            workspace = compiler.parent.parent if compiler.suffix == ".py" else compiler.parent.parent.parent
            frontend, parser = load_frontend(python_frontend_root(workspace, compiler))
            _, ast, tokens, _ = parse_buffer(frontend, parser, text, source)
            for decl in ast:
                if isinstance(decl, parser.FunctionDef) and decl.name == "main":
                    name = next(t for t in tokens if t.pos >= decl.pos and t.value == "main")
                    text = text[:name.pos] + "miniide_original_main" + text[name.end:]
                    break
            if not any(t.value == "package" for t in tokens):
                text = "package miniide_selected_case;\n" + text.lstrip("\ufeff")
        elif candidate == source:
            text = re.sub(
                r"(?m)^(\s*(?:(?:public|private|static|inline)\s+)*function\s+)main(?=\s*\()",
                r"\1miniide_original_main",
                text,
            )
            if not re.search(r"(?m)^\s*package\s+[A-Za-z_][A-Za-z_0-9.]*\s*$", text):
                text = "package miniide_selected_case\n" + text
        destination.write_text(text, encoding="utf-8")
        copied += 1
        if copied > 2000:
            raise ValueError("project contains too many source files for a test case")
    entry.write_text(harness_source(module, function), encoding="utf-8")
    compiler_root = compiler.parent.parent if compiler.suffix.lower() != ".py" else compiler.parent
    cmd = ([sys.executable, str(compiler)] if compiler.suffix.lower() == ".py" else [str(compiler)])
    cmd += [str(entry), str(executable), "-I", str(mirror), "-I", str(compiler_root)]
    for include in includes:
        resolved = include.resolve()
        if resolved != root and resolved != mirror:
            cmd += ["-I", str(resolved)]
    cmd += ["--target", "linux-x64"] if sys.platform.startswith("linux") else ["--subsystem", "console"]
    cmd += ["--keep-going", "--max-errors", "80"]
    compiled = subprocess.run(cmd, cwd=root, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    print(compiled.stdout, end="", flush=True)
    if compiled.returncode:
        print(f"MINIIDE_TEST_RESULT\tcompile-error\t{source}\t{function}", flush=True)
        return compiled.returncode
    child = subprocess.Popen([str(executable)], cwd=root, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    job = attach_kill_on_close(child)
    try:
        output, _ = child.communicate()
        print(output, end="", flush=True)
        status = "passed" if child.returncode == 0 else "failed"
        print(f"MINIIDE_TEST_RESULT\t{status}\t{source}\t{function}\t{child.returncode}", flush=True)
        return child.returncode
    finally:
        if job is not None:
            ctypes.WinDLL("kernel32").CloseHandle(ctypes.c_void_p(job))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("source", type=Path)
    parser.add_argument("function")
    parser.add_argument("compiler", type=Path)
    parser.add_argument("--include", type=Path, action="append", default=[])
    args = parser.parse_args()
    try:
        return run_case(args.root, args.source, args.function, args.compiler, args.include)
    except (OSError, ValueError) as exc:
        print(f"MINIIDE_TEST_RESULT\tsetup-error\t{args.source}\t{args.function}\t{exc}", flush=True)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
