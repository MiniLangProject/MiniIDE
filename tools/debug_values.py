# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Read-only expression evaluator and inspection tree for paused MiniLang programs.

Only primitive values and fields captured by the debugger are accessible.
No expression is passed to the shell, GDB, eval, or the user's program.
"""
from __future__ import annotations

import ast
import json
import operator
import re
from dataclasses import dataclass
from pathlib import Path


@dataclass
class Value:
    kind: str
    value: object
    children: dict[str, "Value"]
    complete: bool = True

    def summary(self):
        if self.kind in ("array", "bytes"):
            return f"{self.kind}[{self.value}]"
        if self.kind == "string":
            return json.dumps(self.value, ensure_ascii=False) + ("" if self.complete else "…")
        if self.kind == "struct":
            return str(self.value)
        if self.kind == "void":
            return "void"
        if self.kind == "bool":
            return "true" if self.value else "false"
        return str(self.value).replace("\r", " ").replace("\n", " ")[:1024]

    def scalar(self):
        if not self.complete or self.kind not in ("string", "int", "float", "bool", "void"):
            raise ValueError(f"{self.kind} unavailable or incomplete")
        return self.value


def decode(node):
    kind, raw, children, complete = node
    if kind == "int":
        raw = int(raw)
    elif kind in ("float", "double"):
        kind, raw = "float", float(raw)
    elif kind == "bool":
        raw = str(raw).lower() in ("true", "1")
    elif kind == "void":
        raw = None
    return Value(kind, raw, {str(k): decode(v) for k, v in children}, complete)


def primitive(raw):
    kind = {str: "string", int: "int", float: "float", bool: "bool", type(None): "void"}.get(type(raw))
    if not kind or (kind == "int" and raw.bit_length() > 128) or (kind == "string" and len(raw) > 1024):
        raise ValueError("unsupported or oversized value")
    return Value(kind, raw, {})


OPS = {ast.Add: operator.add, ast.Sub: operator.sub, ast.Mult: operator.mul,
       ast.Div: operator.truediv, ast.Mod: operator.mod, ast.Eq: operator.eq,
       ast.NotEq: operator.ne, ast.Lt: operator.lt, ast.Gt: operator.gt,
       ast.LtE: operator.le, ast.GtE: operator.ge}
TOKEN = re.compile(r'''(?:"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*')|!=|!|&&|\|\||\b(?:true|false|null|void)\b''')
ALIAS = {"!": " not ", "&&": " and ", "||": " or ", "true": "True", "false": "False",
         "null": "None", "void": "None"}


def evaluate(expr, values):
    """Interpret a small, side-effect-free subset of MiniLang watch expressions."""
    if len(expr) > 256:
        raise ValueError("expression exceeds 256 characters")
    text = TOKEN.sub(lambda m: ALIAS.get(m[0], m[0]), expr).strip()
    tree = ast.parse(text, mode="eval")
    if len(list(ast.walk(tree))) > 100:
        raise ValueError("expression too complex")

    def visit(node):
        if isinstance(node, ast.Constant):
            return primitive(node.value)
        if isinstance(node, ast.Name):
            if node.id not in values:
                raise ValueError(f"{node.id} unavailable here")
            return values[node.id]
        if isinstance(node, (ast.Attribute, ast.Subscript)):
            obj = visit(node.value)
            if isinstance(node, ast.Attribute):
                key = node.attr
            else:
                index = visit(node.slice).scalar()
                if type(index) is not int or index < 0:
                    raise ValueError("expected nonnegative index")
                if obj.kind == "string":
                    return primitive(obj.value[index])
                key = str(index)
            if key not in obj.children:
                raise ValueError(f"{key} outside captured fields")
            return obj.children[key]
        if isinstance(node, ast.Call) and isinstance(node.func, ast.Name) and len(node.args) == 1 and not node.keywords:
            if node.func.id in ("len", "typeof"):
                obj = visit(node.args[0])
                if node.func.id == "typeof":
                    return primitive(obj.kind)
                if obj.kind in ("array", "bytes"):
                    return primitive(obj.value)
                if obj.kind == "string":
                    return primitive(len(obj.scalar()))
        if isinstance(node, ast.UnaryOp):
            value = visit(node.operand).scalar()
            if isinstance(node.op, ast.Not):
                return primitive(not value)
            if isinstance(node.op, ast.USub):
                return primitive(-value)
        if isinstance(node, ast.BoolOp):
            for operand in node.values:
                truth = bool(visit(operand).scalar())
                if truth == isinstance(node.op, ast.Or):
                    break
            return primitive(truth)
        if isinstance(node, ast.Compare) and len(node.ops) == 1 and type(node.ops[0]) in OPS:
            return primitive(OPS[type(node.ops[0])](visit(node.left).scalar(), visit(node.comparators[0]).scalar()))
        if isinstance(node, ast.BinOp) and type(node.op) in OPS:
            left, right = visit(node.left).scalar(), visit(node.right).scalar()
            if isinstance(left, str) or isinstance(right, str):
                if not isinstance(node.op, ast.Add):
                    raise ValueError("unsupported string operation")
            return primitive(OPS[type(node.op)](left, right))
        raise ValueError("unsupported expression")

    return visit(tree.body)


def load_settings(path: Path):
    try:
        watches, conditions = json.loads(path.read_text(encoding="utf-8"))
        if isinstance(watches, list) and all(isinstance(item, str) for item in watches):
            return watches[:32], {k: v for k, v in conditions if isinstance(k, str) and isinstance(v, str)}
    except (OSError, ValueError, TypeError):
        pass
    return [], {}


def check_condition(path, key, values):
    expr = load_settings(path)[1].get(key)
    if expr:
        try:
            return bool(evaluate(expr, values).scalar()), ""
        except (ValueError, SyntaxError, IndexError, TypeError, ArithmeticError) as error:
            return True, f"Condition unavailable ({error})"
    return True, ""


class Inspector:
    """The broker retains a single snapshot only while paused."""
    def __init__(self, directory, settings):
        self.target = directory / "inspection.json"
        self.settings = settings or directory / "settings.json"
        self.clear()

    def clear(self):
        self.values = {}
        self.watches = None
        self.note = ""
        self.target.unlink(missing_ok=True)

    def pause(self, values, note=""):
        self.values, self.note = values, note
        self.watches = None
        self.refresh()
        details = [f"{k}={v.summary()}" for k, v in values.items()]
        if note:
            details.append(note)
        return " | ".join(x.replace(" | ", " / ").replace("\t", " ").replace("\n", " ") for x in details)

    def refresh(self):
        watches = load_settings(self.settings)[0]
        if watches == self.watches:
            return
        rows = []

        def append(depth, key, item, watch=-1):
            if len(rows) >= 2048 and depth:
                return
            rows.append([depth, key, item.kind, item.summary(), watch])
            for name, child in item.children.items():
                append(depth + 1, f"[{name}]" if item.kind in ("bytes", "array") else name, child)
            if not item.complete and item.kind in ("array", "bytes", "struct"):
                rows.append([depth + 1, "…", "", "snapshot limit", -1])

        for i, expr in enumerate(watches):
            try:
                item = evaluate(expr, self.values)
            except (ValueError, SyntaxError, IndexError, TypeError, ArithmeticError) as error:
                item = Value("unavailable", str(error), {})
            append(0, expr, item, i)
        for key, item in self.values.items():
            append(0, key, item)
        temp = self.target.with_suffix(".tmp")
        try:
            temp.write_text(json.dumps([rows, self.note], ensure_ascii=False), encoding="utf-8")
            temp.replace(self.target)
        except PermissionError:
            return
        self.watches = watches
