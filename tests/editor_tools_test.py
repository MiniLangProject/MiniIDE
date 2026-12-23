# Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
"""Regression tests for unsaved buffers and regex replacement previews."""
from pathlib import Path
import sys
import tempfile
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
from editor_search import search


class SearchTests(unittest.TestCase):
    def test_project_preview(self):
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "modern.ml2"
            path.write_bytes(b"// foo2\r\nfoo1")
            docs = [["classic.ml", "foo3"], [str(path), False]]
            ok, count, hits, patches = search(r"foo(\d)", True, True, "all", r"bar\1", 0, docs)
            self.assertTrue(ok)
            self.assertEqual(count, 3)
            self.assertEqual(hits[-1][1:3], [2, 1])
            self.assertEqual(patches[0][2], "bar3")
            self.assertEqual(patches[1][2], "// bar2\nbar1")
            self.assertEqual(path.read_bytes(), b"// foo2\r\nfoo1")

    def test_replace_from_caret(self):
        docs = [["a.ml", "abc ABC"]]
        result = search("abc", False, False, "one", r"\1", 1, docs)
        self.assertEqual(result[3][0][2], r"abc \1")
        self.assertEqual(search("abc", False, True, "find", "", 0, docs)[1], 1)
        self.assertEqual(search("abc", False, True, "one", "X", 6, docs)[3][0][2], "X ABC")


if __name__ == "__main__":
    unittest.main()
