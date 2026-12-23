# SPDX-License-Identifier: Apache-2.0
"""Exercise refactorings against the actual Classic and Modern frontend."""
from pathlib import Path
import json
import subprocess
import sys
import tempfile
import unittest

IDE = Path(__file__).resolve().parents[1]
COMPILER = Path(sys.argv.pop(1)).resolve() if len(sys.argv) > 1 else IDE.parent / "MiniLangCompilerPy"
sys.path.insert(0, str(IDE / "tools"))
import refactor as rf


class RefactorTests(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.root = Path(directory.name).resolve()

    def request(self, mode, text, needle="", name="", file="app.ml2", others=None):
        current = self.root / file
        others = others or {}
        for rel, source in others.items():
            (self.root / rel).write_text(source, encoding="utf-8")
        start = text.index(needle)
        return [str(COMPILER), str(self.root), str(current), mode, name,
                [rf.native_offset(text, start), rf.native_offset(text, start + len(needle))],
                [str(self.root / f) for f in others], [[str(current), text]], ["."]]

    def transform(self, *args, **kwargs):
        reply = rf.propose(self.request(*args, **kwargs))
        self.assertTrue(reply[0])
        self.assertIn("@@", reply[3])
        return {Path(path).name: new for path, old, new, caret in reply[2]}

    def run_source(self, path, source):
        path = self.root / path
        path.write_text(source, encoding="utf-8")
        exe = self.root / ("sample.exe" if sys.platform == "win32" else "sample")
        target = ["--target", "linux-x64"] if sys.platform != "win32" else []
        subprocess.run([sys.executable, COMPILER / "mlc_win64.py", path, exe, *target],
                       capture_output=True, check=True, timeout=40)
        self.assertEqual(subprocess.check_output([exe], timeout=10).strip(), b"42")

    def test_bound_form_handler_and_buffer(self):
        main = "int onAdd(dynamic ui, dynamic event) { return 0; }\n"
        form = '{"codeBehind":"app.ml2","windows":[{"layout":{"children":[{"events":{"click":"onAdd"},"properties":{"text":"onAdd"}}]}}]}'
        request = self.request("rename", main, "onAdd", "onNew", others={
            "app.mson": form, "other.mson": form.replace("app.ml2", "other.ml2")})
        current = form.replace('"click":', '"click" : ')
        request[7].append([str(self.root / "app.mson"), current])
        result = rf.propose(request)
        changes = {Path(p).name: new for p, _, new, _ in result[2]}
        self.assertEqual(set(changes), {"app.ml2", "app.mson"})
        self.assertEqual(changes["app.mson"], current.replace('"click" : "onAdd"', '"click" : "onNew"'))
        self.assertEqual((self.root / "app.mson").read_text(), form)

    def test_import_identity_and_unsaved_overlay(self):
        main = ('import "numbers.ml" as n;\nimport "others.ml" as o;\n'
                'int main(dynamic args) {\n    print(n.answer()); // answer\n'
                '    print("answer");\n    return o.answer();\n}\n')
        numbers = "package numbers\nfunction answer()\n  return 42\nend function\n"
        req = self.request("rename", main, "answer", "result", others={
            "numbers.ml": numbers, "others.ml": numbers.replace("numbers", "others")})
        req[7].append([str(self.root / "numbers.ml"), numbers.replace("42", "41")])
        request = self.root / "preview.json"
        request.write_text(json.dumps(req), encoding="utf-8")
        reply = json.loads(subprocess.check_output([sys.executable, IDE / "tools/refactor.py", request]))
        self.assertTrue(reply[0], reply[1])
        transformed = {Path(p).name: updated for p, original, updated, caret in reply[2]}
        self.assertEqual(transformed, {"app.ml2": main.replace("n.answer", "n.result"),
                                       "numbers.ml": numbers.replace("answer", "result").replace("42", "41")})
        self.assertEqual((self.root / "numbers.ml").read_text(), numbers)

    def test_named_arguments_follow_the_parameter(self):
        module = ("package numbers\nfunction add(n)\n  return n + 1\nend function\n"
                  "function nextValue(n)\n  return add(n = n)\nend function\n")
        caller = ('import "numbers.ml" as util;\nint main(dynamic args) {\n    int n = 41;\n'
                  '    print(util.add(n: n));\n    return 0;\n}\n')
        updated = self.transform("rename", caller, "n:", "count", others={"numbers.ml": module})
        self.assertIn("add(count = n)", updated["numbers.ml"])
        self.assertIn("function add(count)", updated["numbers.ml"])
        self.assertIn("util.add(count: n)", updated["app.ml2"])
        (self.root / "numbers.ml").write_text(updated["numbers.ml"], encoding="utf-8")
        self.run_source("app.ml2", updated["app.ml2"])

    def test_ambiguous_import(self):
        code = "import lib;\nint main(dynamic args) { return lib.answer(); }\n"
        with self.assertRaisesRegex(ValueError, "Ambiguous import"):
            self.transform("rename", code, "answer", "number", others={
                "lib.ml": "package lib\nfunction answer()\n  return 42\nend function\n",
                "lib.ml2": "package lib;\nint answer() { return 42; }\n"})

    def test_local_scope_and_unicode(self):
        code = ('// \U0001f600\nfunction f(n)\n  x = n-1\n  return x\nend function\n'
                'function g(x)\n  return x\nend function\n')
        new = self.transform("rename", code, "x =", "count", "app.ml")["app.ml"]
        self.assertEqual(new, code.replace("x", "count", 2))

    def test_method_rename_and_extract(self):
        source = ("struct Math {\n    int add(int x) {\n        return x + 1;\n    }\n}\n"
                  "int main(dynamic args) {\n    Math m = Math();\n    print(m.add(41));\n    return 0;\n}\n")
        renamed = self.transform("rename", source, "add", "nextValue")["app.ml2"]
        self.assertEqual(renamed, source.replace("add", "nextValue"))
        new = self.transform("function", renamed, "x + 1", "increment")["app.ml2"]
        self.assertIn("return this.increment(x);", new)
        self.run_source("app.ml2", new)

    def test_mixed_statement_output(self):
        source = ("int main(dynamic args) {\n    int n = 20;\n    int x = n + 1;\n"
                  "    int y = x * 2;\n    print(y);\n    return 0;\n}\n")
        new = self.transform("function", source, "int x = n + 1;\n    int y = x * 2;", "amount")["app.ml2"]
        self.assertIn("int y = amount(n);", new)
        self.assertIn("return y;", new)
        self.run_source("app.ml2", new)

    def test_extract_classic_and_modern(self):
        classic = "function main(args)\n  a = 41\n  print a + 1\n  return 0\nend function\n"
        modern = "int main(dynamic args) {\n    int a = 41;\n    print(a + 1);\n    return 0;\n}\n"
        for file, text in [("app.ml", classic), ("app.ml2", modern)]:
            extracted = self.transform("variable", text, "a + 1", "result", file)[file]
            self.assertIn("result = a + 1", extracted)
            helper = self.transform("function", extracted, "a + 1", "nextValue", file)[file]
            self.assertIn("result = nextValue(a)", helper)
            self.run_source(file, helper)

    def test_sort_groups(self):
        for file, semi in [("app.ml", ""), ("app.ml2", ";")]:
            a = f"import alpha as a{semi}\n"
            b = f'import "b.ml" as beta{semi} // keep\n'
            c = f"import a0{semi}\n"
            source = b + a + a + "// separate group\n" + c
            result = self.transform("imports", source, file=file)[file]
            self.assertEqual(result, a + b + "// separate group\n" + c)

    def test_reject_unsafe_edits(self):
        code = ("int main(dynamic args) {\n    int n = 20;\n    int x = n + 1 * 2;\n"
                "    print(x + n);\n    return 0;\n}\n")
        for mode, query, name in [
            ("rename", "n =", "x"), ("rename", "n =", "function"),
            ("variable", "n + 1", "partial"), ("variable", "print", "call"),
            ("function", "int n = 20;\n    int x = n + 1 * 2;", "several"),
            ("function", "return 0;", "returning"),
        ]:
            with self.subTest(mode=mode, query=query), self.assertRaises(ValueError):
                self.transform(mode, code, query, name)


if __name__ == "__main__":
    unittest.main()
