# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0

"""Build an instrumented MiniLang project and control source-level debug probes."""

from __future__ import annotations

import argparse
import ctypes
import json
import re
import shlex
import subprocess
import sys
import time
from pathlib import Path

from semantic_query import line_at, load_frontend, parse_text, walk


SKIP_DIRS = {"build", "dist", ".git", "docs"}


def python_frontend_root(workspace: Path, compiler: Path) -> Path:
    if compiler.suffix.lower() == ".py":
        return compiler.parent
    releases = sorted(workspace.glob("release_*_py"), reverse=True)
    for candidate in [*releases, workspace / "MiniLangCompilerPy"]:
        if (candidate / "mlc" / "minilang_parser.py").is_file():
            return candidate
    raise ValueError("MiniLang Python frontend was not found for debug instrumentation")


def function_nodes(ast, parser):
    for statement in ast:
        if isinstance(statement, parser.FunctionDef):
            yield statement, ""
        if isinstance(statement, parser.StructDef):
            for method in statement.methods:
                yield method, statement.name


def scalar_names(function, statement, normalized: str) -> list[str]:
    names = [name for name in function.params if name != "this"]
    for candidate in function.body:
        if candidate.pos is None or statement.pos is None or candidate.pos >= statement.pos:
            break
        if candidate.__class__.__name__ == "Assign":
            names.append(candidate.name)
    return list(dict.fromkeys(names))[-8:]


def quote(value: str) -> str:
    return json.dumps(value, ensure_ascii=False)


def instrument_modern(text: str, relative: str, frontend, parser) -> tuple[str, int]:
    """Insert probes at Modern statement offsets. Never split a for header or string."""
    from semantic_query import parse_buffer
    from mlc.modern_lexer import MODERN_KEYWORDS

    normalized, ast, tokens, _ = parse_buffer(frontend, parser, text, Path(relative))
    edits: dict[int, str] = {}
    locations = {token.pos: i for i, token in enumerate(tokens)}
    total = 0

    def snapshot(names):
        fields = []
        for name in names:
            if name != "this" and re.fullmatch(r"[A-Za-z_]\w*", name):
                fields.extend((quote(name), ("@" if name in MODERN_KEYWORDS else "") + name))
        return "[" + ", ".join(fields) + "]"

    for fn, owner in function_nodes(ast, parser):
        if not fn.body or fn.pos is None:
            continue
        opening = next((i for i, t in enumerate(tokens)
                        if t.pos >= fn.pos and t.value in ("{", ";")), None)
        if opening is None or tokens[opening].value != "{":
            continue
        name = (owner + "." if owner else "") + fn.name
        args = f"{quote(relative)}, {quote(name)}"
        first = line_at(normalized, fn.pos)
        edits[tokens[opening].end] = (
            f" miniide_debug_probe.enter({args}); defer miniide_debug_probe.leave(); "
            f"miniide_debug_probe.hit({quote(relative)}, {first}, {quote(name)}, {snapshot(fn.params[:8])}); "
        )
        total += 1
        seen = {first}
        for statement in walk(fn.body):
            pos = statement.pos
            index = locations.get(pos)
            if index is None or index <= opening or tokens[index - 1].value not in ("{", "}", ";"):
                continue
            # The compiler lowers for-loop headers into several synthetic statements.
            if tokens[index - 1].value == ";" and normalized[normalized.rfind("\n", 0, pos) + 1:pos].strip():
                continue
            number = line_at(normalized, pos)
            if number in seen or tokens[index].value in ("else", "}", "case", "default"):
                continue
            names = scalar_names(fn, statement, normalized)
            edits[pos] = f"miniide_debug_probe.hit({quote(relative)}, {number}, {quote(name)}, {snapshot(names)}); "
            total += 1
            seen.add(number)
    if not edits:
        return text, 0
    insertion = 1 if normalized.startswith("\ufeff") else 0
    if tokens and tokens[0].value == "package":
        insertion = next(t.end for t in tokens if t.value == ";")
    edits[insertion] = '\nimport "miniide_debug_probe.ml" as miniide_debug_probe;\n'
    for pos in sorted(edits, reverse=True):
        normalized = normalized[:pos] + edits[pos] + normalized[pos:]
    return normalized, total


def instrument_source(text: str, relative: str, frontend, parser) -> tuple[str, int]:
    if Path(relative).suffix.lower() == ".ml2":
        return instrument_modern(text, relative, frontend, parser)
    normalized, ast = parse_text(frontend, parser, text, Path(relative))
    lines = text.splitlines(keepends=True)
    before: dict[int, list[str]] = {}
    after: dict[int, list[str]] = {}
    instrumented = 0
    for function, owner in function_nodes(ast, parser):
        start = line_at(normalized, function.pos)
        if start < 1 or start > len(lines):
            continue
        closing = normalized.find("end function", function.pos or 0)
        end = line_at(normalized, closing) if closing >= 0 else len(lines)
        if end <= start or end > len(lines):
            continue
        function_name = (owner + "." if owner else "") + function.name
        indentation = re.match(r"\s*", lines[start - 1]).group(0) + "  "
        if ")" in lines[start - 1]:
            after.setdefault(start, []).append(
                f"{indentation}miniide_debug_probe.enter({quote(relative)}, {quote(function_name)})\n"
            )
            variables = [name for name in function.params if name != "this"][:8]
            flattened = ", ".join(part for name in variables for part in (quote(name), name))
            after[start].append(
                f"{indentation}miniide_debug_probe.hit({quote(relative)}, {start}, {quote(function_name)}, [{flattened}])\n"
            )
            instrumented += 1
        seen_lines: set[int] = set()
        for statement in walk(function.body):
            if isinstance(statement, (parser.FunctionDef, parser.StructDef)):
                continue
            number = line_at(normalized, statement.pos)
            if number <= start or number >= end or number in seen_lines or number > len(lines):
                continue
            original = lines[number - 1]
            if not original.strip() or original.lstrip().startswith(("//", "/*", "*")):
                continue
            column = re.match(r"\s*", original).group(0)
            # A statement starting after another token on the same line cannot
            # receive a separate line probe without changing control flow.
            original_offset = normalized.rfind("\n", 0, statement.pos or 0) + 1
            if (statement.pos or 0) - original_offset > len(column) + 1:
                continue
            names = scalar_names(function, statement, normalized)
            flattened = ", ".join(part for name in names for part in (quote(name), name))
            before.setdefault(number, []).append(
                f"{column}miniide_debug_probe.hit({quote(relative)}, {number}, {quote(function_name)}, [{flattened}])\n"
            )
            if isinstance(statement, parser.Return) and original.lstrip().startswith("return"):
                before[number].append(f"{column}miniide_debug_probe.leave()\n")
            instrumented += 1
            seen_lines.add(number)
        closing_indent = re.match(r"\s*", lines[end - 1]).group(0) + "  "
        before.setdefault(end, []).append(f"{closing_indent}miniide_debug_probe.leave()\n")
    if not instrumented:
        return text, 0
    output = []
    for number, line in enumerate(lines, 1):
        output.extend(before.get(number, []))
        output.append(line if line.endswith("\n") else line + "\n")
        output.extend(after.get(number, []))
    modified = "".join(output)
    import_line = 'import "miniide_debug_probe.ml" as miniide_debug_probe\n'
    package = re.search(r"(?m)^\s*package\s+[A-Za-z_][A-Za-z_0-9.]*\s*$", modified)
    if package:
        newline = modified.find("\n", package.end())
        modified = modified[: newline + 1] + import_line + modified[newline + 1 :]
    else:
        modified = import_line + modified
    return modified, instrumented


def probe_module(control: Path, event: Path, breakpoints: Path) -> str:
    return f'''package miniide_debug_probe
import std.fs as fs
import std.string as s
import std.time as time
#if TARGET_OS == "linux"
extern function ExitProcess(code as int) from "libc.so.6" symbol "_exit" returns void
#else
extern function ExitProcess(code as u32) from "kernel32.dll" symbol "ExitProcess" returns void
#endif
_stack = ""
function enter(file, name)
  global _stack
  if _stack != "" then _stack = _stack + " > " end if
  _stack = _stack + name + "@" + file
end function
function leave()
  global _stack
  pos = s.lastIndexOf(_stack, " > ")
  if pos < 0 then _stack = "" else _stack = s.substr(_stack, 0, pos) end if
end function
function describe(value)
  kind = typeof(value)
  if kind == "string" then
    shown = s.replaceAll(value, "\\t", " ")
    shown = s.replaceAll(shown, "\\r", "\\\\r")
    shown = s.replaceAll(shown, "\\n", "\\\\n")
    return s.replaceAll(shown, " | ", " / ")
  end if
  if kind == "int" or kind == "double" or kind == "bool" then return "" + value end if
  return "<" + kind + ">"
end function
function hit(file, line, name, values)
  command = try(fs.readAllText({quote(control.as_posix())}))
  if typeof(command) != "string" then return end if
  if command == "stop" then ExitProcess(1) end if
  breaks = try(fs.readAllText({quote(breakpoints.as_posix())}))
  if typeof(breaks) == "string" then breaks = s.replaceAll(breaks, "\\r\\n", "\\n") end if
  marker = "\\n" + file + ":" + line + "\\n"
  on_breakpoint = typeof(breaks) == "string" and s.indexOf(breaks, marker, 0) >= 0
  if command != "step" and on_breakpoint == false then return end if
  details = ""
  if typeof(values) == "array" and len(values) >= 2 then
    i = 0
    while i + 1 < len(values)
      if details != "" then details = details + " | " end if
      details = details + values[i] + "=" + describe(values[i + 1])
      i = i + 2
    end while
  end if
  fs.writeAllText({quote(control.as_posix())}, "paused")
  fs.writeAllText({quote(event.as_posix())}, file + "\\t" + line + "\\t" + name + "\\t" + _stack + "\\t" + details)
  while true
    command = try(fs.readAllText({quote(control.as_posix())}))
    if command == "continue" or command == "step" then return end if
    if command == "stop" then ExitProcess(1) end if
    time.sleep(20)
  end while
end function
'''


def attach_kill_on_close(child: subprocess.Popen) -> object | None:
    if sys.platform != "win32":
        return None
    kernel = ctypes.WinDLL("kernel32", use_last_error=True)
    kernel.CreateJobObjectW.restype = ctypes.c_void_p
    kernel.CreateJobObjectW.argtypes = [ctypes.c_void_p, ctypes.c_wchar_p]
    kernel.SetInformationJobObject.restype = ctypes.c_int
    kernel.SetInformationJobObject.argtypes = [ctypes.c_void_p, ctypes.c_int, ctypes.c_void_p, ctypes.c_uint32]
    kernel.AssignProcessToJobObject.restype = ctypes.c_int
    kernel.AssignProcessToJobObject.argtypes = [ctypes.c_void_p, ctypes.c_void_p]
    handle = kernel.CreateJobObjectW(None, None)
    if not handle:
        return None
    info = ctypes.create_string_buffer(144)
    ctypes.c_uint32.from_buffer(info, 16).value = 0x2000  # JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE
    if not kernel.SetInformationJobObject(handle, 9, info, len(info)) or not kernel.AssignProcessToJobObject(handle, child._handle):
        kernel.CloseHandle(ctypes.c_void_p(handle))
        return None
    return handle


def debug_project(project: Path, entry: Path, compiler: Path, includes: list[Path], args: list[str]) -> int:
    project = project.resolve()
    entry = entry.resolve()
    compiler = compiler.resolve()
    if not entry.is_relative_to(project) or not entry.is_file():
        raise ValueError("debug entry must be inside the project")
    if not compiler.is_file():
        raise ValueError("compiler was not found")
    debug_dir = project / "build" / "miniide-debug"
    mirror = debug_dir / "mirror"
    mirror.mkdir(parents=True, exist_ok=True)
    control = debug_dir / "control.txt"
    event = debug_dir / "event.txt"
    breakpoints = debug_dir / "breakpoints.txt"
    control.write_text("step", encoding="utf-8")
    event.write_text("", encoding="utf-8")
    if not breakpoints.exists():
        breakpoints.write_text("\n", encoding="utf-8")
    workspace = compiler.parent.parent.parent if compiler.suffix.lower() != ".py" else compiler.parent.parent
    frontend_root = python_frontend_root(workspace, compiler)
    frontend, parser = load_frontend(frontend_root)
    count = 0
    probes = 0
    for source in project.rglob("*"):
        if source.suffix.lower() not in {".ml", ".ml2"} or not source.is_file():
            continue
        relative = source.relative_to(project)
        if any(part.lower() in SKIP_DIRS for part in relative.parts):
            continue
        destination = mirror / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        text = source.read_text(encoding="utf-8")
        try:
            text, added = instrument_source(text, relative.as_posix(), frontend, parser)
            probes += added
        except Exception as exc:
            print(f"MINIIDE_DEBUG_SKIP\t{relative.as_posix()}\t{exc}", flush=True)
        destination.write_text(text, encoding="utf-8")
        count += 1
        if count > 2000:
            raise ValueError("project contains too many source files for debug instrumentation")
    (mirror / "miniide_debug_probe.ml").write_text(probe_module(control, event, breakpoints), encoding="utf-8")
    output = debug_dir / ("debug.exe" if sys.platform == "win32" else "debug")
    cmd = ([sys.executable, str(compiler)] if compiler.suffix.lower() == ".py" else [str(compiler)])
    cmd += [str(mirror / entry.relative_to(project)), str(output), "-I", str(mirror)]
    compiler_root = compiler.parent.parent if compiler.suffix.lower() != ".py" else compiler.parent
    cmd += ["-I", str(compiler_root)]
    for include in includes:
        resolved = include.resolve()
        if resolved.is_relative_to(project):
            resolved = mirror / resolved.relative_to(project)
        if resolved != mirror:
            cmd += ["-I", str(resolved)]
    cmd += ["--target", "linux-x64"] if sys.platform.startswith("linux") else ["--subsystem", "console"]
    cmd += ["--keep-going", "--max-errors", "80"]
    print(f"MINIIDE_DEBUG_BUILD\t{count} files\t{probes} probes", flush=True)
    built = subprocess.run(cmd, cwd=project, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    print(built.stdout, end="", flush=True)
    if built.returncode:
        return built.returncode
    child = subprocess.Popen([str(output), *args], cwd=project, stdout=sys.stdout, stderr=subprocess.STDOUT)
    job = attach_kill_on_close(child)
    print(f"MINIIDE_DEBUG_START\t{child.pid}", flush=True)
    event_sequence = 0
    try:
        while child.poll() is None:
            data = event.read_text(encoding="utf-8")
            if data.count("\t") >= 4:
                event.write_text("", encoding="utf-8")
                event_sequence += 1
                print(f"MINIIDE_DEBUG_BREAK\t{event_sequence}\t{data}", flush=True)
            if control.read_text(encoding="utf-8") == "stop":
                child.terminate()
                break
            time.sleep(0.03)
        code = child.wait()
        print(f"MINIIDE_DEBUG_EXIT\t{code}", flush=True)
        return code
    finally:
        if child.poll() is None:
            child.terminate()
            child.wait(timeout=2)
        if job is not None:
            ctypes.WinDLL("kernel32").CloseHandle(ctypes.c_void_p(job))


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    parser.add_argument("entry", type=Path)
    parser.add_argument("compiler", type=Path)
    parser.add_argument("--include", type=Path, action="append", default=[])
    parser.add_argument("--arg", action="append", default=[])
    parser.add_argument("--run-args", default="")
    options = parser.parse_args()
    try:
        return debug_project(options.project, options.entry, options.compiler, options.include,
                             [*options.arg, *shlex.split(options.run_args)])
    except Exception as exc:
        print(f"MINIIDE_DEBUG_ERROR\t{type(exc).__name__}: {exc}", flush=True)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
