# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0

"""Exercise the parser, isolated test runner, pack decoder and debug protocol."""

from __future__ import annotations

import argparse
import io
import queue
import shutil
import struct
import subprocess
import sys
import tempfile
import threading
import time
import zlib
from contextlib import redirect_stdout
from pathlib import Path


def wait_line(lines: queue.Queue[str], marker: str, timeout: float = 15) -> str:
    deadline = time.monotonic() + timeout
    observed = []
    while time.monotonic() < deadline:
        try:
            line = lines.get(timeout=min(0.5, max(0.01, deadline - time.monotonic())))
        except queue.Empty:
            continue
        if marker in line:
            return line
        observed.append(line)
    raise AssertionError(f"Timed out waiting for {marker}; output: {''.join(observed)[-3000:]}")


def test_pack(root: Path, repo: Path):
    sys.path.insert(0, str(repo / "tools"))
    import minipixels_catalog as catalog

    project = root / "pack"
    project.mkdir()
    image = project / "player.png"
    from PIL import Image
    Image.new("RGBA", (1, 1), (12, 34, 56, 255)).save(image)
    logical = b"MRI1" + struct.pack("<II", 1, 1) + bytes((12, 34, 56, 255))
    stored = b"MPC1" + struct.pack("<I", len(logical)) + zlib.compress(logical)
    name = b"player"
    offset = 8 + 2 + len(name) + 10
    index = b"MPX1" + struct.pack("<I", 1) + struct.pack("<H", len(name)) + name
    index += bytes((1, 1)) + struct.pack("<II", offset, len(stored))
    build = project / "build"
    build.mkdir()
    (build / "assets.mpx").write_bytes(index + stored)
    (project / "minipixels.json").write_text(
        '{"name":"Pack Test","assets":[{"id":"player","type":"image","path":"player.png","sheet":{"frameWidth":1,"frameHeight":1}}]}',
        encoding="utf-8",
    )
    status, entries = catalog.pack_index(build / "assets.mpx")
    assert status.startswith("MPX1 (1 entries") and catalog.packed_payload(build / "assets.mpx", entries["player"]) == logical
    for codec, payload in (
        (0, logical),
        (2, b"MPR1" + struct.pack("<I", len(logical)) + bytes((len(logical) - 1,)) + logical),
        (3, b"MPL1" + struct.pack("<I", len(logical)) + bytes((0xF0, len(logical) - 15)) + logical),
    ):
        candidate = build / f"codec-{codec}.bin"
        candidate.write_bytes(payload)
        assert catalog.packed_payload(candidate, (0, len(payload), 1, codec)) == logical
    catalog.build_catalog(project / "minipixels.json", build / "catalog")
    rows = (build / "catalog" / "Catalog.tsv").read_text(encoding="utf-8")
    assert "player / packed\timage\t" in rows and "player / packed frame 0\tframe\t" in rows
    with Image.open(build / "catalog" / "previews" / "player-packed.png") as packed:
        assert packed.convert("RGBA").getpixel((0, 0)) == (12, 34, 56, 255)


def test_semantic(root: Path, repo: Path, compiler: Path):
    import semantic_query

    project = root / "semantic"
    project.mkdir()
    source = project / "main.ml"
    source.write_text("struct Leaf\nend struct\n", encoding="utf-8")
    unsaved = (
        "struct Leaf\n  value as int\nend struct\n"
        "struct Node\n  next as Leaf\nend struct\n"
        "function inspect(node as Node)\n"
        "  child = node.next\n"
        "  print child.value\n"
        "end function\n"
    )
    output = io.StringIO()
    with redirect_stdout(output):
        semantic_query.query(project, compiler.parent, source, unsaved, 9, "node.next")
    assert "TYPE\tLeaf" in output.getvalue()
    assert "MEMBER\tvalue\tfield\tint" in output.getvalue()
    assert f"{source}\t2" in output.getvalue()


def test_case(root: Path, repo: Path, compiler: Path):
    project = root / "test-case"
    (project / "tests").mkdir(parents=True)
    source = project / "tests" / "sample_test.ml"
    source.write_text(
        "function testPass()\n  return true\nend function\n"
        "function testFail()\n  return false\nend function\n"
        "function main(args)\n  return 0\nend function\n",
        encoding="utf-8",
    )
    for name, expected in (("testPass", 0), ("testFail", 1)):
        result = subprocess.run(
            [sys.executable, str(repo / "tools" / "run_test_case.py"), str(project), str(source), name, str(compiler)],
            text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=15,
        )
        assert result.returncode == expected, result.stdout
        assert f"MINIIDE_TEST_RESULT\t{'passed' if expected == 0 else 'failed'}" in result.stdout


def test_modern_case(root: Path, repo: Path, compiler: Path):
    project = root / "mixed project"
    project.mkdir()
    module = project / "sample_test.ml2"
    module.write_text(
        'import "helper.ml" as helper;\n'
        'bool testMixed() { return helper.answer() == 42; }\n'
        'int main(dynamic args) { return 0; }\n', encoding="utf-8")
    (project / "helper.ml").write_text(
        'package helper\nfunction answer()\n  return 42\nend function\n', encoding="utf-8")
    result = subprocess.run(
        [sys.executable, str(repo / "tools" / "run_test_case.py"), str(project), str(module), "testMixed", str(compiler)],
        text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=30)
    assert result.returncode == 0 and "MINIIDE_TEST_RESULT\tpassed" in result.stdout, result.stdout


def test_debug(root: Path, repo: Path, compiler: Path, modern=False):
    project = root / ("debug-modern" if modern else "debug")
    project.mkdir()
    source = project / ("main.ml2" if modern else "main.ml")
    source.write_text(
        "int add(int x) {\n  int y = x + 1;\n  return y;\n}\n"
        "int main(dynamic args) {\n  int z = add(2);\n  print(z);\n  return 0;\n}\n" if modern else
        "function add(x as int)\n  y = x + 1\n  return y\nend function\n"
        "function main(args)\n  z = add(2)\n  print z\n  return 0\nend function\n",
        encoding="utf-8",
    )
    process = subprocess.Popen(
        [sys.executable, str(repo / "tools" / "debug_session.py"), str(project), str(source), str(compiler)],
        text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, bufsize=1,
    )
    lines: queue.Queue[str] = queue.Queue()
    assert process.stdout is not None
    threading.Thread(target=lambda: [lines.put(line) for line in process.stdout], daemon=True).start()
    control = project / "build" / "miniide-debug" / "control.txt"
    breakpoints = project / "build" / "miniide-debug" / "breakpoints.txt"
    try:
        first = wait_line(lines, "MINIIDE_DEBUG_BREAK")
        assert f"\t{source.name}\t5\tmain\t" in first, first
        control.write_text("step", encoding="utf-8")
        second = wait_line(lines, "MINIIDE_DEBUG_BREAK")
        assert f"\t{source.name}\t6\tmain\t" in second, second
        control.write_text("step", encoding="utf-8")
        third = wait_line(lines, "MINIIDE_DEBUG_BREAK")
        assert f"\t{source.name}\t1\tadd\t" in third and "x=2" in third, third
        breakpoints.write_text(f"\n{source.name}:7\n", encoding="utf-8")
        control.write_text("continue", encoding="utf-8")
        fourth = wait_line(lines, "MINIIDE_DEBUG_BREAK")
        assert f"\t{source.name}\t7\tmain\t" in fourth and "z=3" in fourth, fourth
        control.write_text("continue", encoding="utf-8")
        assert "MINIIDE_DEBUG_EXIT\t0" in wait_line(lines, "MINIIDE_DEBUG_EXIT")
        assert process.wait(timeout=5) == 0
    finally:
        if process.poll() is None:
            if control.exists():
                control.write_text("stop", encoding="utf-8")
            try:
                process.wait(timeout=2)
            except subprocess.TimeoutExpired:
                process.terminate()
                process.wait(timeout=2)


def test_native_debug(root: Path, repo: Path, compiler: Path):
    gdb = shutil.which("gdb")
    if not gdb:
        return
    help_result = subprocess.run([sys.executable, str(compiler), "--help"],
                                 text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=10)
    if "--debug-info" not in help_result.stdout:
        return
    project = root / "native-debug"
    project.mkdir()
    source = project / "main.ml"
    source.write_text(
        "function add(x as int)\n  y = x + 1\n  return y\nend function\n"
        "function main(args)\n  z = add(2)\n  print z\n  return 0\nend function\n",
        encoding="utf-8",
    )
    breakpoints = project / "build" / "miniide-debug" / "breakpoints.txt"
    breakpoints.parent.mkdir(parents=True)
    breakpoints.write_text("\nmain.ml:7\n", encoding="utf-8")
    process = subprocess.Popen(
        [sys.executable, str(repo / "tools" / "native_debug_session.py"),
         str(project), str(source), str(compiler), "--gdb", gdb],
        text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, bufsize=1,
    )
    lines: queue.Queue[str] = queue.Queue()
    assert process.stdout is not None
    threading.Thread(target=lambda: [lines.put(line) for line in process.stdout], daemon=True).start()
    control = breakpoints.parent / "control.txt"
    try:
        first = wait_line(lines, "MINIIDE_DEBUG_BREAK", timeout=30)
        # With ELF symbols GDB can stop on the function declaration before
        # the first statement. Verify both steps when it does.
        if sys.platform.startswith("linux") and "\tmain.ml\t5\tmain\t" in first:
            assert "main@main.ml:5" in first, first
            control.write_text("step", encoding="utf-8")
            first = wait_line(lines, "MINIIDE_DEBUG_BREAK")
        assert "\tmain.ml\t6\tmain\t" in first, first
        assert "main@main.ml:6" in first, first
        control.write_text("step", encoding="utf-8")
        second = wait_line(lines, "MINIIDE_DEBUG_BREAK")
        assert "\tmain.ml\t1\tadd\t" in second, second
        assert "main@main.ml:6 > add@main.ml:1" in second, second
        control.write_text("continue", encoding="utf-8")
        third = wait_line(lines, "MINIIDE_DEBUG_BREAK")
        assert "\tmain.ml\t7\tmain\t" in third, third
        control.write_text("continue", encoding="utf-8")
        assert "MINIIDE_DEBUG_EXIT\t0" in wait_line(lines, "MINIIDE_DEBUG_EXIT")
        assert process.wait(timeout=5) == 0
        assert (breakpoints.parent / ("native.exe" if sys.platform == "win32" else "native")).is_file()
    finally:
        if process.poll() is None:
            if control.exists():
                control.write_text("stop", encoding="utf-8")
            try:
                process.wait(timeout=3)
            except subprocess.TimeoutExpired:
                process.terminate()
                process.wait(timeout=3)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("repo", type=Path)
    parser.add_argument("python_compiler", type=Path)
    args = parser.parse_args()
    repo = args.repo.resolve()
    compiler = args.python_compiler.resolve()
    with tempfile.TemporaryDirectory(prefix="miniide-tools-") as temp:
        root = Path(temp)
        test_pack(root, repo)
        test_semantic(root, repo, compiler)
        test_case(root, repo, compiler)
        test_modern_case(root, repo, compiler)
        test_debug(root, repo, compiler)
        test_debug(root, repo, compiler, modern=True)
        test_native_debug(root, repo, compiler)
    print("Python integration tools tests OK")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
