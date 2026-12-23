# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0

"""Compile with MiniLang source symbols and drive a native GDB/MI session."""

from __future__ import annotations

import argparse
import ctypes
import json
import queue
import re
import shlex
import shutil
import subprocess
import sys
import threading
import time
from pathlib import Path

from debug_values import Inspector, check_condition, primitive


FIELD = re.compile(r'([A-Za-z][A-Za-z0-9_-]*)="((?:\\.|[^"\\])*)"')
FRAME = re.compile(r'frame=\{([^}]*)\}')


def fields(record: str) -> dict[str, str]:
    result = {}
    for key, escaped in FIELD.findall(record):
        try:
            result[key] = json.loads('"' + escaped + '"')
        except ValueError:
            result[key] = escaped
    return result


def mi_quote(value: str) -> str:
    return json.dumps(value, ensure_ascii=True)


def job_kill_on_close(child: subprocess.Popen[str]) -> object | None:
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
    ctypes.c_uint32.from_buffer(info, 16).value = 0x2000
    if not kernel.SetInformationJobObject(handle, 9, info, len(info)) or not kernel.AssignProcessToJobObject(handle, child._handle):
        kernel.CloseHandle(ctypes.c_void_p(handle))
        return None
    return handle


class GdbMi:
    def __init__(self, executable: str, project: Path):
        self.project = project
        self.process = subprocess.Popen(
            [executable, "--quiet", "--nx", "--interpreter=mi2"], cwd=project,
            stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
            text=True, encoding="utf-8", errors="replace", bufsize=1,
        )
        self.job = job_kill_on_close(self.process)
        self.lines: queue.Queue[str | None] = queue.Queue()
        self.token = 0
        self.pending: list[str] = []
        threading.Thread(target=self._read, daemon=True).start()

    def _read(self) -> None:
        assert self.process.stdout is not None
        for line in self.process.stdout:
            self.lines.put(line.rstrip("\r\n"))
        self.lines.put(None)

    def send(self, command: str) -> int:
        self.token += 1
        assert self.process.stdin is not None
        self.process.stdin.write(f"{self.token}{command}\n")
        self.process.stdin.flush()
        return self.token

    def next_line(self, timeout: float = 0.1) -> str | None:
        if self.pending:
            return self.pending.pop(0)
        try:
            line = self.lines.get(timeout=timeout)
        except queue.Empty:
            return ""
        if line and line[0] in ('~', '@', '&'):
            try:
                output = json.loads(line[1:])
            except ValueError:
                output = line[1:]
            if line[0] != '&' and output.strip():
                print(output, end="" if output.endswith("\n") else "\n", flush=True)
            return ""
        return line

    def request(self, command: str, timeout: float = 15) -> str:
        token = self.send(command)
        deadline = time.monotonic() + timeout
        deferred = []
        try:
            while time.monotonic() < deadline:
                line = self.next_line(min(0.1, deadline - time.monotonic()))
                if line is None:
                    raise RuntimeError("GDB exited while processing " + command)
                if line.startswith(f"{token}^"):
                    return line
                if line.startswith("*stopped"):
                    deferred.append(line)
            raise TimeoutError("GDB did not respond to " + command)
        finally:
            self.pending = deferred + self.pending

    def close(self) -> None:
        if self.process.poll() is None:
            try:
                self.send("-gdb-exit")
                self.process.wait(timeout=2)
            except (OSError, subprocess.TimeoutExpired):
                self.process.kill()
                self.process.wait(timeout=2)
        if self.job is not None:
            ctypes.WinDLL("kernel32").CloseHandle(ctypes.c_void_p(self.job))


def location(project: Path, frame: dict[str, str]) -> tuple[str, int, str]:
    filename = frame.get("fullname") or frame.get("file") or ""
    try:
        path = Path(filename)
        if path.is_absolute():
            resolved = path.resolve()
            try:
                filename = resolved.relative_to(project).as_posix()
            except ValueError:
                filename = resolved.as_posix()
        else:
            filename = path.as_posix()
    except (OSError, ValueError):
        filename = ""
    try:
        line = int(frame.get("line", "0"))
    except ValueError:
        line = 0
    return filename, line, frame.get("func", "<unknown>")


def stack_at_stop(gdb: GdbMi, project: Path, stopped: str) -> tuple[str, int, str, str]:
    response = gdb.request("-stack-list-frames")
    frames = [fields(match.group(1)) for match in FRAME.finditer(response)] if "^done" in response else []
    if not frames:
        match = FRAME.search(stopped)
        if match:
            frames = [fields(match.group(1))]
    source_frames = [location(project, frame) for frame in frames]
    source_frames = [item for item in source_frames if item[0] and item[1] > 0]
    if not source_frames:
        return "", 0, "", ""
    filename, line, function = source_frames[0]
    stack = " > ".join(f"{name}@{path}:{number}" for path, number, name in reversed(source_frames))
    return filename, line, function, stack


def native_locals(gdb: GdbMi):
    """Report scalar MI values only when the compiler emits local symbols."""
    response = gdb.request("-stack-list-variables --simple-values")
    values = {}
    if "^done" not in response:
        return values
    for raw in re.findall(r"\{([^{}]+)\}", response):
        item = fields(raw)
        name = item.get("name")
        value = item.get("value", "")
        if not name or not value:
            continue
        try:
            if value.startswith("0x"):
                values[name] = primitive(int(value, 16))
            else:
                values[name] = primitive(json.loads(value))
        except (ValueError, TypeError):
            if len(value) <= 1024:
                values[name] = primitive(value)
    return values


def breakpoint_keys(path: Path) -> set[str]:
    if not path.exists():
        return set()
    return {line.strip().replace("\\", "/") for line in path.read_text(encoding="utf-8").splitlines()
            if ":" in line and line.strip()}


def sync_breakpoints(gdb: GdbMi, project: Path, path: Path, installed: dict[str, str]) -> None:
    wanted = breakpoint_keys(path)
    for key in list(installed):
        if key not in wanted:
            gdb.request("-break-delete " + installed.pop(key))
    for key in sorted(wanted - installed.keys()):
        name, _, line = key.rpartition(":")
        source = (project / name).resolve()
        if not source.is_relative_to(project) or not source.is_file() or not line.isdigit():
            print(f"MINIIDE_DEBUG_SKIP\t{key}\tinvalid source breakpoint", flush=True)
            continue
        response = gdb.request("-break-insert " + mi_quote(source.as_posix() + ":" + line))
        if "^done" in response:
            number = fields(response).get("number", "")
            if number:
                installed[key] = number
        else:
            print(f"MINIIDE_DEBUG_SKIP\t{key}\t{fields(response).get('msg', 'GDB rejected breakpoint')}", flush=True)


def compile_debug(project: Path, entry: Path, compiler: Path, includes: list[Path], pdb: bool) -> Path:
    debug_dir = project / "build" / "miniide-debug"
    debug_dir.mkdir(parents=True, exist_ok=True)
    output = debug_dir / ("native.exe" if sys.platform == "win32" else "native")
    command = [sys.executable, str(compiler)] if compiler.suffix.lower() == ".py" else [str(compiler)]
    compiler_root = compiler.parent if compiler.suffix.lower() == ".py" else compiler.parent.parent
    command += [str(entry), str(output), "-I", str(compiler_root)]
    for include in includes:
        if include.is_dir():
            command += ["-I", str(include.resolve())]
    command += ["--target", "linux-x64"] if sys.platform.startswith("linux") else ["--subsystem", "console"]
    command += ["--keep-going", "--max-errors", "80", "--debug-info"]
    if pdb and sys.platform == "win32":
        command.append("--pdb")
    print("MINIIDE_DEBUG_BUILD\tnative DWARF source symbols", flush=True)
    result = subprocess.run(command, cwd=project, text=True, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, encoding="utf-8", errors="replace")
    print(result.stdout, end="", flush=True)
    if result.returncode:
        raise RuntimeError(f"MiniLang debug compilation failed (exit {result.returncode})")
    if not output.is_file():
        raise RuntimeError("MiniLang did not produce the native debug executable")
    return output


def debug_project(project: Path, entry: Path, compiler: Path, includes: list[Path], args: list[str], pdb: bool, gdb_path: str | None, settings=None) -> int:
    project = project.resolve()
    entry = entry.resolve()
    compiler = compiler.resolve()
    if not entry.is_relative_to(project) or not entry.is_file():
        raise ValueError("debug entry must be inside the project")
    if not compiler.is_file():
        raise ValueError("compiler was not found")
    gdb_executable = gdb_path or shutil.which("gdb")
    if not gdb_executable:
        raise RuntimeError("GDB was not found on PATH; use Start Debugging for the probe backend")
    output = compile_debug(project, entry, compiler, includes, pdb)
    control = project / "build" / "miniide-debug" / "control.txt"
    breakpoints = project / "build" / "miniide-debug" / "breakpoints.txt"
    control.write_text("paused", encoding="utf-8")
    inspector = Inspector(control.parent, settings)
    gdb = GdbMi(gdb_executable, project)
    installed: dict[str, str] = {}
    sequence = 0
    running = False
    last_action = "step"
    try:
        for command in ("-gdb-set pagination off", "-gdb-set confirm off",
                        "-file-exec-and-symbols " + mi_quote(str(output)),
                        "-exec-arguments " + " ".join(mi_quote(arg) for arg in args),
                        "-break-insert -t main"):
            response = gdb.request(command)
            if "^error" in response:
                raise RuntimeError("GDB: " + fields(response).get("msg", response))
        sync_breakpoints(gdb, project, breakpoints, installed)
        print("MINIIDE_DEBUG_START\tnative-gdb", flush=True)
        gdb.send("-exec-run")
        running = True
        while True:
            if control.read_text(encoding="utf-8").strip() == "stop":
                print("MINIIDE_DEBUG_EXIT\t1", flush=True)
                return 1
            line = gdb.next_line(0.05)
            if line is None:
                raise RuntimeError("GDB terminated unexpectedly")
            if not line.startswith("*stopped"):
                continue
            running = False
            reason = fields(line).get("reason", "")
            if reason.startswith("exited"):
                code = fields(line).get("exit-code", "0")
                try:
                    result = int(code, 0)
                except ValueError:
                    result = 1
                print(f"MINIIDE_DEBUG_EXIT\t{result}", flush=True)
                return result
            filename, number, function, stack = stack_at_stop(gdb, project, line)
            if filename and number:
                values = native_locals(gdb)
                note = ""
                if reason == "breakpoint-hit" and last_action == "continue":
                    # GDB can move a breakpoint on a brace to the next executable line.
                    ident = fields(line).get("bkptno")
                    key = next((k for k, v in installed.items() if v == ident), f"{filename}:{number}")
                    stop, note = check_condition(inspector.settings, key, values)
                    if not stop:
                        response = gdb.request("-exec-continue")
                        if "^error" in response:
                            raise RuntimeError("GDB: " + fields(response).get("msg", response))
                        continue
                if not values:
                    note = (note + " No native locals. Use Start Debugging for probe values.").strip()
                details = inspector.pause(values, note)
                sequence += 1
                print(f"MINIIDE_DEBUG_BREAK\t{sequence}\t{filename}\t{number}\t{function}\t{stack}\t{details}", flush=True)
            else:
                print("MINIIDE_DEBUG_SKIP\tnative stop without a project source line", flush=True)
                if reason == "signal-received":
                    raise RuntimeError("GDB stopped outside project code after a signal")
                response = gdb.request("-exec-continue")
                if "^error" in response:
                    raise RuntimeError("GDB: " + fields(response).get("msg", response))
                continue
            if reason == "signal-received":
                print("MINIIDE_DEBUG_SIGNAL\t" + fields(line).get("signal-name", "unknown"), flush=True)
            while not running:
                command = control.read_text(encoding="utf-8").strip()
                if command == "stop":
                    print("MINIIDE_DEBUG_EXIT\t1", flush=True)
                    return 1
                inspector.refresh()
                actions = {"step": "-exec-step", "continue": "-exec-continue",
                           "over": "-exec-next", "out": "-exec-finish"}
                if command in actions:
                    last_action = command
                    sync_breakpoints(gdb, project, breakpoints, installed)
                    control.write_text("running", encoding="utf-8")
                    inspector.clear()
                    response = gdb.request(actions[command])
                    if command == "out" and "^error" in response and "outermost" in response:
                        response = gdb.request("-exec-continue")
                    if "^error" in response:
                        raise RuntimeError("GDB: " + fields(response).get("msg", response))
                    running = True
                    break
                time.sleep(0.03)
    finally:
        gdb.close()
        inspector.clear()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("project", type=Path)
    parser.add_argument("entry", type=Path)
    parser.add_argument("compiler", type=Path)
    parser.add_argument("--include", type=Path, action="append", default=[])
    parser.add_argument("--arg", action="append", default=[])
    parser.add_argument("--run-args", default="")
    parser.add_argument("--pdb", action="store_true")
    parser.add_argument("--gdb")
    parser.add_argument("--settings", type=Path)
    options = parser.parse_args()
    try:
        return debug_project(options.project, options.entry, options.compiler, options.include,
                             [*options.arg, *shlex.split(options.run_args)], options.pdb, options.gdb, options.settings)
    except Exception as exc:
        print(f"MINIIDE_DEBUG_ERROR\t{type(exc).__name__}: {exc}", flush=True)
        return 2


if __name__ == "__main__":
    raise SystemExit(main())
