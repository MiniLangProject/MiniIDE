# SPDX-License-Identifier: Apache-2.0
"""Exercise both compiler grammars on snapshots, including incomplete edits."""
from contextlib import redirect_stdout
import io
from pathlib import Path
import sys
import tempfile
import unittest

repo = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(repo / "tools"))

from intellisense import analyze
from semantic_query import query

compiler = repo.parent / "MiniLangCompilerPy"


class IntelliSenseTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory(prefix="MiniIDE source ")
        self.addCleanup(directory.cleanup)
        self.project = Path(directory.name).resolve()

    def complete(self, text, suffix=".ml2", hover=""):
        before, _, after = text.partition("|")
        return analyze(self.project, compiler, self.project / ("main" + suffix), before + after,
                       before.count("\n") + 1, len(before.split("\n")[-1]) + 1, hover)

    def test_imported_documentation_and_nested_call(self):
        (self.project / "maths.ml").write_text(
            "/// Combine two values.\nfunction combine(a as int, b as int)\n return a + b\nend function\n",
            encoding="utf-8")
        rows = self.complete(
            'import "maths.ml" as calc;\nint main() { return calc.combine(calc.combine(1,2), |3); }',
            hover="calc.combine")
        self.assertIn(("CALL", "Argument 2  |  combine(a as int, b as int)"), rows)
        self.assertTrue(any(r[0] == "HOVER" and "Combine two values." in r[1] for r in rows))

    def test_modern_struct_members_and_navigation(self):
        source = "struct Leaf {\n int count;\n}\nstruct Node { Leaf item; }\nint read(Node n) {\n return n.item.|;\n}"
        self.assertIn(("ITEM", "n.item.", "n.item.count", "field"), self.complete(source))
        file = self.project / "new.ml2"
        result = io.StringIO()
        with redirect_stdout(result):
            query(self.project, compiler, file, source.replace("|", "count"), 6, "n.item")
        self.assertIn(f"MEMBER\tcount\tfield\tint\t{file}\t2", result.getvalue())

    def test_classic_incomplete_expression(self):
        rows = self.complete("import std.string as s\nfunction test()\n print s.tr|\nend function", ".ml")
        self.assertIn(("ITEM", "s.tr", "s.trim", "function"), rows)
        bad = self.complete("function test()\n print (|;\nend function", ".ml")
        self.assertTrue(any(row[:3] == ("ERROR", 2, 9) for row in bad))

    def test_import_unambiguous_only(self):
        (self.project / "util.ml2").write_text("int foo() { return 1; }", encoding="utf-8")
        text = "package demo;\nint test() {\n return util.foo();|\n}"
        self.assertIn(("IMPORT", 3, 2, 'import "util.ml2" as util;'), self.complete(text))
        (self.project / "util.ml").write_text("", encoding="utf-8")
        self.assertFalse(any(row[0] == "IMPORT" for row in self.complete(text)))

    def test_semicolon_before_comment_and_no_completion_in_string(self):
        rows = self.complete("int test() {\n int x = 1| // comment\n return x;\n}")
        self.assertIn(("INSERT", 2, 11, ";"), rows)
        for text in ['print("s.tr|");', '// s.tr|']:
            rows = self.complete('import std.string as s;\nvoid test() {\n' + text + '\n}')
            self.assertFalse(any(row[0] in ("ITEM", "IMPORT") for row in rows))


if __name__ == "__main__":
    if len(sys.argv) > 1:
        compiler = Path(sys.argv.pop(1)).resolve()
    unittest.main()
