#!/usr/bin/env python3
# Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
"""Return editor previews only. No user source file is modified."""
from __future__ import annotations

import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile

MAX_HITS = 500
MAX_PATCHES = 64
MAX_OUTPUT = 4 * 1024 * 1024


def search(query, regex, sensitive, mode, replacement, cursor, documents):
    if not query:
        raise ValueError("Enter a search term.")
    flags = re.MULTILINE | (0 if sensitive else re.IGNORECASE)
    expression = re.compile(query if regex else re.escape(query), flags)
    hits, patches = [], []
    total = size = 0
    for filename, text in documents:
        if text is False:
            text = Path(filename).read_text(encoding="utf-8-sig")
        count = previous = 0
        line = 1
        first = selected = None
        for match in expression.finditer(text):
            count += 1
            if count > 100000:
                raise ValueError("Too many matches. Narrow the search pattern.")
            if first is None:
                first = match
            if selected is None and match.start() >= cursor:
                selected = match
            if len(hits) < MAX_HITS:
                start = match.start()
                line += text.count("\n", previous, start)
                previous = start
                beginning = text.rfind("\n", 0, start) + 1
                excerpt = text[beginning:beginning + 180].split("\n", 1)[0].strip()
                hits.append([filename, line, start - beginning + 1, excerpt])
        if not count:
            continue
        total += count
        if mode == "find":
            continue
        if mode == "one":
            match = selected or first
            value = match.expand(replacement) if regex else replacement
            changed = text[:match.start()] + value + text[match.end():]
            caret = match.start() + len(value)
            total = 1
        else:
            def substitute(m):
                nonlocal size
                value = m.expand(replacement) if regex else replacement
                size += len(value)
                if size > MAX_OUTPUT:
                    raise ValueError("Replacement is too large.")
                return value
            changed = expression.sub(substitute, text)
            caret = first.start()
        if changed != text:
            size += len(changed) + len(text)
            if size > MAX_OUTPUT or len(patches) == MAX_PATCHES:
                raise ValueError("Narrow the search to fewer files or matches.")
            patches.append([filename, text, changed, caret])
    return [True, total, hits, patches]


def format_buffer(path, text, compiler, binary):
    """Use the official compiler formatter with a private copy of this buffer."""
    suffix = Path(path).suffix.lower()
    if suffix not in (".ml", ".ml2"):
        raise ValueError("Formatting requires a .ml or .ml2 file.")
    with tempfile.TemporaryDirectory(prefix="miniide-fmt-") as directory:
        root = Path(directory)
        formatter = Path(binary).resolve()
        source = root / ("input" + suffix)
        output = root / ("formatted" + suffix)
        source.write_bytes(text.encode("utf-8"))
        if not formatter.is_file():
            driver = Path(compiler).resolve()
            impl = driver.parent / "tools" / "mlfmt.ml"
            if not (driver.is_file() and impl.is_file()):
                raise ValueError("Install mlfmt beside MiniIDE or configure the MiniLang Python compiler.")
            formatter = root / ("mlfmt.exe" if sys.platform == "win32" else "mlfmt")
            target = "windows-x64" if sys.platform == "win32" else "linux-x64"
            subprocess.run([sys.executable, driver, impl, formatter, "-I", driver.parent,
                            "--target", target], cwd=root, capture_output=True, check=True, timeout=12)
        subprocess.run([formatter, source, output], cwd=root, check=True, capture_output=True, timeout=5)
        return [True, output.read_text(encoding="utf-8")]


def main():
    try:
        job = json.loads(Path(sys.argv[1]).read_text(encoding="utf-8-sig"))
        result = format_buffer(*job[1:]) if job[0] == "format" else search(*job[1:])
    except (ValueError, re.error, IndexError, OSError, subprocess.SubprocessError) as exc:
        result = [False, str(exc)]
    sys.stdout.buffer.write(json.dumps(result, ensure_ascii=False).encode("utf-8"))


if __name__ == "__main__":
    main()
