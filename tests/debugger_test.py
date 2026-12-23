# SPDX-License-Identifier: Apache-2.0
"""Debugger regression with real Classic and Modern processes and live watch updates."""
from pathlib import Path
import json
import queue
import shutil
import subprocess
import sys
import tempfile
import threading
import time

from tools_integration_test import wait_line

TOOLS = Path(__file__).resolve().parents[1] / "tools"
sys.path.insert(0, str(TOOLS))
from debug_values import evaluate, primitive
from native_debug_session import native_locals


def test_expressions():
    values = {"x": primitive(3)}
    assert evaluate("x > 1 && !(x == 4)", values).scalar()
    assert not evaluate("false and unknown", values).scalar()
    assert evaluate("x * 3 + 2", values).scalar() == 11
    for expr in ("print(x)", "x.__class__", "x := 1", "x ** 5000000", '"x" * 999999999', "[]"):
        try:
            evaluate(expr, values)
        except (ValueError, SyntaxError):
            continue
        raise AssertionError(expr)

    class Symbols:
        def request(self, command):
            assert command == "-stack-list-variables --simple-values"
            return '2^done,variables=[{name="x",arg="1",type="int",value="41"}]'
    assert evaluate("x + 1", native_locals(Symbols())).scalar() == 42


def run(root, compiler, modern, native=False):
    source = root / ("main.ml2" if modern else "main.ml")
    source.write_text(
        "struct Pair { int left; dynamic items; }\n"
        "int add(int x) {\n  return x + 1;\n}\n"
        "int main(dynamic args) {\n  int z = add(1);\n  z = add(z);\n"
        "  dynamic obj = Pair(z, [10, 20]);\n  print(z);\n  return 0;\n}\n" if modern else
        "struct Pair\n  left, items\nend struct\n"
        "function add(x as int)\n  return x + 1\nend function\n"
        "function main(args)\n  z = add(1)\n  z = add(z)\n"
        "  obj = Pair(z, [10, 20])\n  print z\n  return 0\nend function\n", encoding="utf-8")
    offset = 0 if modern else 2
    directory = root / "build" / "miniide-debug"
    directory.mkdir(parents=True)
    control = directory / "control.txt"
    settings = root / "debug.json"
    false_key, true_key = [f"{source.name}:{line + offset}" for line in (9, 10)]
    (directory / "breakpoints.txt").write_text(f"\n{false_key}\n{true_key}\n", encoding="utf-8")
    watches = ["obj.items[1] + obj.left", "len(obj.items)", "unknown"]
    conditions = [[false_key, "obj.left > 5"], [true_key, "obj.items[1] == 20"]]
    if native:
        # Even with line-only DWARF we can check a condition that does not
        # depend on locals and verify GDB/MI stepping across a function call.
        conditions = [[false_key, "false"]]
    settings.write_text(json.dumps([watches, conditions]), encoding="utf-8")
    runner = "native_debug_session.py" if native else "debug_session.py"
    process = subprocess.Popen(
        [sys.executable, str(TOOLS / runner), str(root), str(source), str(compiler), "--settings", str(settings)],
        text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, bufsize=1)
    stream = queue.Queue()
    threading.Thread(target=lambda: [stream.put(line) for line in process.stdout], daemon=True).start()

    def resume(command, expected):
        if command:
            control.write_text(command, encoding="utf-8")
        line = wait_line(stream, "MINIIDE_DEBUG_BREAK", timeout=55)
        number = int(line.split("\t")[3])
        candidates = expected if isinstance(expected, tuple) else (expected,)
        assert line.split("\t")[2] == source.name and number - offset in candidates, line
        return number - offset

    def snapshot():
        return json.loads((directory / "inspection.json").read_text(encoding="utf-8"))[0]

    try:
        first = resume("", (5, 6) if native else 5)
        if first == 5:
            resume("step", 6)
        resume("over", 7)
        resume("step", (2, 3) if native else 2)
        resume("out", (7, 8) if native else 8)
        resume("continue", 10)
        if native:
            control.write_text("continue", encoding="utf-8")
            assert "MINIIDE_DEBUG_EXIT\t0" in wait_line(stream, "MINIIDE_DEBUG_EXIT")
            assert process.wait(timeout=5) == 0
            return
        rows = snapshot()
        assert rows[0][3] == "23" and rows[1][3] == "2" and rows[2][2] == "unavailable", rows
        assert [2, "[1]", "int", "20", -1] in rows, rows
        settings.write_text(json.dumps([["obj.left * 10"], conditions]), encoding="utf-8")
        for _ in range(50):
            if snapshot()[0][3] == "30":
                break
            time.sleep(.04)
        assert snapshot()[0][3] == "30"
        control.write_text("continue", encoding="utf-8")
        assert "MINIIDE_DEBUG_EXIT\t0" in wait_line(stream, "MINIIDE_DEBUG_EXIT")
        assert process.wait(timeout=5) == 0
        assert not (directory / "inspection.json").exists()
    finally:
        if process.poll() is None:
            control.write_text("stop", encoding="utf-8")
            try:
                process.wait(timeout=2)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait()


if __name__ == "__main__":
    test_expressions()
    compiler = Path(sys.argv[1]).resolve() / "mlc_win64.py"
    for modern in (False, True):
        with tempfile.TemporaryDirectory() as temp:
            run(Path(temp), compiler, modern)
    if shutil.which("gdb"):
        with tempfile.TemporaryDirectory() as temp:
            run(Path(temp), compiler, True, native=True)
    print("Debugger 2.0 stepping, conditions, locals, object inspection and watches OK")
