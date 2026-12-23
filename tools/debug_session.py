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

from semantic_query import line_at, load_frontend, parse_text, walk, child_statements
from debug_values import Inspector, check_condition, decode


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


def local_names(function, statement) -> list[str]:
    def scope(body, names):
        for candidate in body:
            if candidate is statement:
                return names
            if any(child_statements(candidate)):
                local = names.copy()
                if candidate.__class__.__name__ in ("For", "ForEach"):
                    local.append(candidate.var)
                # Process each branch independently so sibling locals never leak.
                branches = [getattr(candidate, attr, []) for attr in ("body", "then_body", "else_body", "default_body")]
                branches += [item[1] for item in getattr(candidate, "elifs", [])]
                branches += [getattr(item, "body", []) for item in getattr(candidate, "cases", [])]
                for branch in branches:
                    found = scope(branch or [], local.copy())
                    if found is not None:
                        return found
            if candidate.__class__.__name__ == "Assign" and candidate.pos is not None:
                names.append(candidate.name)
        return None

    names = scope(function.body, list(function.params)) or function.params
    return list(dict.fromkeys(names))[-32:]


def register_fields(layouts, ast, parser):
    if layouts is None:
        return
    for node in ast:
        if isinstance(node, parser.StructDef):
            names = layouts.setdefault(node.name, set())
            for index, field in enumerate(node.fields):
                if index >= len(node.field_visibility) or node.field_visibility[index] not in ("private", "protected"):
                    names.add(field)


def quote(value: str) -> str:
    return json.dumps(value, ensure_ascii=False)


def instrument_modern(text: str, relative: str, frontend, parser, layouts=None) -> tuple[str, int]:
    """Insert probes at Modern statement offsets. Never split a for header or string."""
    from semantic_query import parse_buffer
    from mlc.modern_lexer import MODERN_KEYWORDS

    normalized, ast, tokens, _ = parse_buffer(frontend, parser, text, Path(relative))
    register_fields(layouts, ast, parser)
    edits: dict[int, str] = {}
    locations = {token.pos: i for i, token in enumerate(tokens)}
    total = 0

    def snapshot(names):
        fields = []
        for name in names:
            if re.fullmatch(r"[A-Za-z_]\w*", name):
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
            f"miniide_debug_probe.hit({quote(relative)}, {first}, {quote(name)}, {snapshot(fn.params[:32])}); "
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
            names = local_names(fn, statement)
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


def instrument_source(text: str, relative: str, frontend, parser, layouts=None) -> tuple[str, int]:
    if Path(relative).suffix.lower() == ".ml2":
        return instrument_modern(text, relative, frontend, parser, layouts)
    normalized, ast = parse_text(frontend, parser, text, Path(relative))
    register_fields(layouts, ast, parser)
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
        if ")" not in lines[start - 1]:
            continue
        after.setdefault(start, []).append(
            f"{indentation}miniide_debug_probe.enter({quote(relative)}, {quote(function_name)})\n"
        )
        after[start].append(f"{indentation}defer miniide_debug_probe.leave()\n")
        variables = function.params[:32]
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
            names = local_names(function, statement)
            flattened = ", ".join(part for name in names for part in (quote(name), name))
            before.setdefault(number, []).append(
                f"{column}miniide_debug_probe.hit({quote(relative)}, {number}, {quote(function_name)}, [{flattened}])\n"
            )
            instrumented += 1
            seen_lines.add(number)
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


def struct_readers(layouts):
    # Only public data fields, never getter methods or calls supplied by the user.
    classic = set("if then end function for and or as global return void import class struct else in to while new true false".split())
    readers = []
    for name, fields in layouts.items():
        readers.append(f'    if label == {quote(name)} or s.endsWith(label, {quote("." + name)}) then')
        for field in sorted(fields)[:32]:
            if field.lower() in classic or not re.fullmatch(r"[a-zA-Z_]\w*", field):
                continue
            readers.extend([
                '      if _budget > 0 then',
                f'        child = try(value.{field})',
                f'        if typeof(child) != "error" then parts = parts + [[{quote(field)}, capture(child, depth + 1)]] end if',
                '      else',
                '        complete = false',
                '      end if',
            ])
        if len(fields) > 32:
            readers.append("      complete = false")
        readers.append("    end if")
    return "\n".join(readers)


def probe_module(control: Path, event: Path, breakpoints: Path, layouts=None) -> str:
    return f'''package miniide_debug_probe
import std.fs as fs
import std.string as s
import std.time as time
import std.json as json
#if TARGET_OS == "linux"
extern function ExitProcess(code as int) from "libc.so.6" symbol "_exit" returns void
#else
extern function ExitProcess(code as u32) from "kernel32.dll" symbol "ExitProcess" returns void
#endif
_stack = ""
_depth = 0
_goal = 0
_budget = 0
function enter(file, name)
  global _stack
  global _depth
  _depth = _depth + 1
  if _stack != "" then _stack = _stack + " > " end if
  _stack = _stack + name + "@" + file
end function
function leave()
  global _stack
  global _depth
  _depth = _depth - 1
  pos = s.lastIndexOf(_stack, " > ")
  if pos < 0 then _stack = "" else _stack = s.substr(_stack, 0, pos) end if
end function
function capture(value, depth)
  global _budget
  _budget = _budget - 1
  kind = typeof(value)
  if kind == "string" then
    if len(value) > 512 then return [kind, s.substr(value, 0, 512), [], false] end if
    return [kind, value, [], true]
  end if
  if kind == "int" or kind == "float" or kind == "double" or kind == "bool" then return [kind, "" + value, [], true] end if
  if kind == "void" then return [kind, "", [], true] end if
  parts = []
  if kind == "array" or kind == "bytes" then
    i = 0
    while depth < 4 and i < len(value) and i < 48 and _budget > 0
      parts = parts + [[i, capture(value[i], depth + 1)]]
      i = i + 1
    end while
    return [kind, len(value), parts, i == len(value)]
  end if
  if kind == "struct" then
    label = typeName(value)
    if depth >= 4 then return [kind, label, [], false] end if
    complete = true
{struct_readers(layouts or {})}
    return [kind, label, parts, complete]
  end if
  return [kind, "<" + kind + ">", [], false]
end function
function hit(file, line, name, values)
  global _stack
  global _depth
  global _goal
  global _budget
  command = try(fs.readAllText({quote(control.as_posix())}))
  if typeof(command) != "string" then return end if
  if command == "stop" then ExitProcess(1) end if
  breaks = try(fs.readAllText({quote(breakpoints.as_posix())}))
  if typeof(breaks) == "string" then breaks = s.replaceAll(breaks, "\\r\\n", "\\n") end if
  marker = "\\n" + file + ":" + line + "\\n"
  on_breakpoint = typeof(breaks) == "string" and s.indexOf(breaks, marker, 0) >= 0
  stepping = command == "step" or (command == "over" and _depth <= _goal) or (command == "out" and _depth < _goal)
  if not stepping and not on_breakpoint then return end if
  details = []
  _budget = 256
  i = 0
  while i + 1 < len(values)
    details = details + [[values[i], capture(values[i + 1], 0)]]
    i = i + 2
  end while
  payload = json.stringify([file, line, name, _stack, details, stepping])
  fs.writeAllText({quote(event.as_posix())}, payload)
  fs.writeAllText({quote(control.as_posix())}, "paused")
  while true
    next_cmd = try(fs.readAllText({quote(control.as_posix())}))
    if next_cmd == "skip" then
      fs.writeAllText({quote(control.as_posix())}, command)
      return
    end if
    if next_cmd == "over" or next_cmd == "out" then _goal = _depth; return end if
    if next_cmd == "continue" or next_cmd == "step" then return end if
    if next_cmd == "stop" then ExitProcess(1) end if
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


def signal_probe(path: Path, command: str) -> None:
    # MiniLang's Windows reader can briefly hold an exclusive file handle.
    for _ in range(20):
        try:
            path.write_text(command, encoding="utf-8")
            return
        except PermissionError:
            time.sleep(.005)
    raise RuntimeError("Debugger probe command file stayed locked")


def debug_project(project: Path, entry: Path, compiler: Path, includes: list[Path], args: list[str], settings=None) -> int:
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
    probe_control = debug_dir / "probe-control.txt"
    probe_control.write_text("step", encoding="utf-8")
    control.write_text("running", encoding="utf-8")
    event.write_text("", encoding="utf-8")
    if not breakpoints.exists():
        breakpoints.write_text("\n", encoding="utf-8")
    workspace = compiler.parent.parent.parent if compiler.suffix.lower() != ".py" else compiler.parent.parent
    frontend_root = python_frontend_root(workspace, compiler)
    frontend, parser = load_frontend(frontend_root)
    count = 0
    probes = 0
    layouts = {}
    inspector = Inspector(debug_dir, settings)
    if entry.name.lower().endswith(".gui.ml"):
        # MiniGui wrappers live below build/ and use relative imports back to
        # the user's source tree. Preserve that layout without probing GTK or
        # window callbacks. The first stop will be inside the user's handler.
        generated = mirror / entry.relative_to(project)
        generated.parent.mkdir(parents=True, exist_ok=True)
        def rebase_import(match):
            target = Path(match.group(2).replace("\\", "/"))
            resolved = (entry.parent / target).resolve()
            if resolved.is_relative_to(project) and resolved.suffix.lower() in (".ml", ".ml2"):
                # Resolving "../../../form.ml2" against the mirror include
                # root would also find the original, uninstrumented source.
                shadow = mirror / resolved.relative_to(project)
                return match.group(1) + quote(shadow.as_posix())
            return match.group(0)
        code = entry.read_text(encoding="utf-8")
        generated.write_text(re.sub(r'(?m)^(\s*import\s+)"([^"]+)"', rebase_import, code), encoding="utf-8")
    for source in project.rglob("*"):
        if source.suffix.lower() not in {".ml", ".ml2"} or not source.is_file():
            continue
        relative = source.relative_to(project)
        if source.name.lower().endswith(".gui.ml") or any(part.lower() in SKIP_DIRS for part in relative.parts):
            continue
        destination = mirror / relative
        destination.parent.mkdir(parents=True, exist_ok=True)
        text = source.read_text(encoding="utf-8")
        try:
            text, added = instrument_source(text, relative.as_posix(), frontend, parser, layouts)
            probes += added
        except Exception as exc:
            print(f"MINIIDE_DEBUG_SKIP\t{relative.as_posix()}\t{exc}", flush=True)
        destination.write_text(text, encoding="utf-8")
        count += 1
        if count > 2000:
            raise ValueError("project contains too many source files for debug instrumentation")
    (mirror / "miniide_debug_probe.ml").write_text(probe_module(probe_control, event, breakpoints, layouts), encoding="utf-8")
    output = debug_dir / ("debug.exe" if sys.platform == "win32" else "debug")
    cmd = ([sys.executable, str(compiler)] if compiler.suffix.lower() == ".py" else [str(compiler)])
    cmd += [str(mirror / entry.relative_to(project)), str(output), "-I", str(mirror)]
    compiler_root = compiler.parent.parent if compiler.suffix.lower() != ".py" else compiler.parent
    cmd += ["-I", str(compiler_root)]
    for include in includes:
        resolved = include.resolve()
        if resolved.is_relative_to(project):
            resolved = mirror / resolved.relative_to(project)
        if resolved != mirror and resolved.is_dir():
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
            try:
                command = control.read_text(encoding="utf-8")
                paused = probe_control.read_text(encoding="utf-8") == "paused"
            except PermissionError:
                time.sleep(.005)
                continue
            if command == "stop":
                child.terminate()
                break
            if paused:
                data = event.read_text(encoding="utf-8")
                if data:
                    event.write_text("", encoding="utf-8")
                    file, number, name, stack, items, stepping = json.loads(data)
                    values = {key: decode(node) for key, node in items}
                    stop, note = check_condition(inspector.settings, f"{file}:{number}", values)
                    if not stop and not stepping:
                        signal_probe(probe_control, "skip")
                        continue
                    details = inspector.pause(values, note)
                    control.write_text("paused", encoding="utf-8")
                    event_sequence += 1
                    print(f"MINIIDE_DEBUG_BREAK\t{event_sequence}\t{file}\t{number}\t{name}\t{stack}\t{details}", flush=True)
                elif command in ("step", "out", "over", "continue"):
                    inspector.clear()
                    control.write_text("running", encoding="utf-8")
                    signal_probe(probe_control, command)
                else:
                    inspector.refresh()
            time.sleep(0.03)
        code = child.wait()
        print(f"MINIIDE_DEBUG_EXIT\t{code}", flush=True)
        return code
    finally:
        inspector.clear()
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
    parser.add_argument("--settings", type=Path)
    parser.add_argument("--run-args", default="")
    options = parser.parse_args()
    try:
        return debug_project(options.project, options.entry, options.compiler, options.include,
                             [*options.arg, *shlex.split(options.run_args)], options.settings)
    except Exception as exc:
        print(f"MINIIDE_DEBUG_ERROR\t{type(exc).__name__}: {exc}", flush=True)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
