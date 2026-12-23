# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0
"""Read project snapshots and propose reviewed edits. No project files are written."""

from __future__ import annotations

import difflib
import json
import re
import sys
import textwrap
from bisect import bisect_left
from dataclasses import dataclass, fields, is_dataclass
from pathlib import Path

import semantic_query as sem


def require(condition, message):
    if not condition:
        raise ValueError(message)


def descendants(node):
    if isinstance(node, (tuple, list)):
        for child in node:
            yield from descendants(child)
    elif is_dataclass(node):
        yield node
        for field in fields(node):
            yield from descendants(getattr(node, field.name))


def end(token):
    return token.end or token.pos + len(token.value)


def codepoint(text, offset):
    """Native RichEdit uses UTF-16 offsets. GTK uses code points."""
    if sys.platform == "win32" and not text.isascii():
        return len(text.encode("utf-16-le")[:2 * offset].decode("utf-16-le"))
    return offset


def native_offset(text, offset):
    return len(text[:offset].encode("utf-16-le")) // 2 if sys.platform == "win32" else offset


def parse(grammar, path, text):
    # Tokenize the exact LF buffer. Classic's optional spacing normalization
    # would shift every subsequent source offset after, for example, x-1.
    try:
        prepared = grammar.preprocess_compile_directives(text, str(path))
        tokens = grammar.tokenize(prepared)
        parser = grammar.Parser(tokens.copy(), text, str(path), apply_function_contracts=False)
        return parser.parse_program(), [t for t in tokens if t.kind not in {"NL", "EOF"}]
    except Exception as exc:
        line = sem.line_at(text, getattr(exc, "pos", None))
        raise ValueError(f"{path.name} line {line}: {str(exc)[:240]}") from exc


@dataclass
class Scope:
    fn: object
    owner: str
    start: int
    stop: int
    locals: dict
    globals: set


class Document:
    def __init__(self, path, text, compiler):
        self.path, self.text = path, text
        self.modern = path.suffix.lower() == ".ml2"
        self.parser = compiler
        from mlc import modern_parser
        self.grammar = modern_parser if self.modern else compiler
        self.nodes, self.tokens = parse(self.grammar, path, text)
        self.offsets = [t.pos for t in self.tokens]
        self.imports = [n for n in self.nodes if isinstance(n, compiler.Import)]
        self.import_ranges = []
        semis = [t.pos for t in self.tokens if t.kind == "SEMI"]
        for node in self.imports:
            idx = bisect_left(semis, node.pos)
            last = semis[idx] if self.modern and idx < len(semis) else self.line_end(node.pos)
            self.import_ranges.append((node.pos, last))
        self.package = next((n.name for n in self.nodes if isinstance(n, compiler.NamespaceDecl)), "")
        self.scopes = []
        self.labels = {}
        self.reads = {n.pos for n in descendants(self.nodes) if isinstance(n, compiler.Var)}
        # Named arguments belong to the called function, never the caller's locals.
        for call in descendants(self.nodes):
            if not isinstance(call, compiler.Call) or not any(call.arg_names):
                continue
            start = bisect_left(self.offsets, call.pos)
            nesting = 0
            callee = None
            for i in range(start, len(self.tokens) - 1):
                t = self.tokens[i]
                if t.kind == "LPAREN":
                    if not nesting:
                        callee = i-1
                    nesting += 1
                elif t.kind == "RPAREN":
                    nesting -= 1
                    if not nesting:
                        break
                elif nesting == 1 and t.kind == "IDENT" and t.value in call.arg_names:
                    if self.tokens[i+1].value == (":" if self.modern else "="):
                        self.labels[i] = callee
        self.decls = {}
        self.classes = {}
        self.duplicates = set()
        for node in self.nodes:
            if isinstance(node, (compiler.FunctionDef, compiler.ConstDecl, compiler.StructDef, compiler.Assign)):
                if node.name in self.decls:
                    self.duplicates.add(node.name)
                self.decls[node.name] = node
            if isinstance(node, compiler.FunctionDef):
                self._scope(node, "")
            if isinstance(node, compiler.StructDef):
                self.classes[node.name] = node
                for method in node.methods:
                    self._scope(method, node.name)

    def _scope(self, fn, owner):
        start = bisect_left(self.offsets, fn.pos or 0)
        depth = 0
        stop = None
        for i in range(start, len(self.tokens)):
            t = self.tokens[i]
            if self.modern:
                if t.value == "{":
                    depth += 1
                elif t.value == "}":
                    depth -= 1
                    if depth == 0:
                        stop = end(t)
                        break
                elif t.value == ";" and not depth:
                    return  # abstract signature
            elif t.value == "end" and i + 1 < len(self.tokens) and self.tokens[i+1].value == "function":
                stop = end(self.tokens[i+1])
                break
        if stop is None:
            return
        bindings = {name: kind for name, kind in zip(fn.params, fn.param_types)}
        for param in fn.params:
            bindings.setdefault(param, None)
        global_names = set()
        for n in sem.walk(fn.body):
            if isinstance(n, self.parser.GlobalDecl):
                global_names.update(n.names)
            elif isinstance(n, (self.parser.For, self.parser.ForEach)):
                bindings[n.var] = None
            elif isinstance(n, self.parser.Assign):
                kind = n.declared_type
                if isinstance(n.expr, self.parser.Call) and isinstance(n.expr.callee, self.parser.Var):
                    kind = kind or n.expr.callee.name
                if kind or n.name not in bindings:
                    bindings[n.name] = kind
        for name in global_names:
            bindings.pop(name, None)
        self.scopes.append(Scope(fn, owner, fn.pos or 0, stop, bindings, global_names))

    def scope(self, pos):
        return next((s for s in self.scopes if s.start <= pos < s.stop), None)

    def identifier(self, pos):
        i = bisect_left(self.offsets, pos)
        for j in (i, i-1):
            if 0 <= j < len(self.tokens):
                token = self.tokens[j]
                if token.kind == "IDENT" and token.pos <= pos <= end(token):
                    return j
        raise ValueError("Place the caret on a declared symbol or one of its references.")

    def line_start(self, pos):
        return self.text.rfind("\n", 0, pos) + 1

    def line_end(self, pos):
        index = self.text.find("\n", pos)
        return index if index >= 0 else len(self.text)



def organize(doc):
    """Keep comment/blank-line boundaries and never infer that an import is unused."""
    groups = []
    for node in doc.imports:
        start, stop = doc.line_start(node.pos), doc.line_end(node.pos)
        line = doc.text[start:stop]
        require(not doc.text[start:node.pos].strip() and "/*" not in line and "*/" not in line,
                "Use one import per line without block comments before sorting.")
        content = line.split("//", 1)[0].rstrip()
        require(content.count(";") == int(doc.modern) and (not doc.modern or content.endswith(";")),
                "Use one import per line.")
        if not groups or groups[-1][-1][1] + 1 != start:
            groups.append([])
        groups[-1].append((start, stop, node.path.casefold(), node.alias or "", line))
    text = doc.text
    for group in reversed(groups):
        lines = []
        for *_, line in sorted(group, key=lambda row: row[2:4]):
            if line not in lines or "//" in line:
                lines.append(line)
        text = text[:group[0][0]] + "\n".join(lines) + text[group[-1][1]:]
    return text


def project_roots(root, includes):
    return [root, *((root / str(inc).replace("\\", "/")).resolve() for inc in includes)]


def imports(doc, docs, roots):
    aliases = {}
    local = set()
    for node in doc.imports:
        path = Path(node.path.replace("\\", "/"))
        candidates = [path, path.with_suffix(".ml2")] if node.module else [path]
        matches = {(base / item).resolve() for base in [doc.path.parent, *roots]
                   for item in candidates if (base / item).is_file() or (base / item).resolve() in docs}
        require(len(matches) <= 1 or not any(m in docs for m in matches),
                f"Ambiguous import {node.module or node.path} in {doc.path.name}. Use an exact filename.")
        target = next(iter(matches)) if len(matches) == 1 else None
        module = docs.get(target)
        package = module.package if module else ""
        alias = node.alias or (package or node.module or path.stem).split(".")[-1]
        if alias in aliases and aliases[alias] != target:
            raise ValueError(f"Conflicting alias {alias} in {doc.path.name}.")
        aliases[alias] = target
        if module and not package and not node.alias:
            local.add(target)
    return aliases, local


def owner_type(doc, scope, receiver):
    if not scope:
        return receiver
    if receiver == "this":
        return scope.owner
    if receiver in scope.locals:
        return sem.type_name(scope.locals[receiver]).split(".")[-1]
    return receiver


def symbol(doc, index, links, docs):
    """Resolve declaration identity by file, enclosing scope and receiver."""
    tokens = doc.tokens
    token = tokens[index]
    name = token.value
    scope = doc.scope(token.pos)
    aliases, unqualified = links[doc.path]
    before = tokens[index - 1].value if index else ""
    if index in doc.labels:
        callee = doc.labels[index]
        if callee is None or callee < 0 or tokens[callee].kind != "IDENT":
            return None
        ref = symbol(doc, callee, links, docs)
        if ref:
            path, kind, fn = ref
            for target in docs[path].scopes:
                domain = "method:" + target.owner if target.owner else "module"
                if domain == kind and target.fn.name == fn and name in target.fn.params:
                    return path, "local:" + str(target.start), name
        return None
    if any(a <= token.pos <= b for a, b in doc.import_ranges) or before in {"package", "namespace"}:
        return None
    if before in {".", "?."} and index > 1:
        receiver = tokens[index-2].value
        if receiver in aliases and not (scope and receiver in scope.locals):
            path = aliases[receiver]
            if path in docs and name in docs[path].decls:
                return path, "module", name
            return None
        owner = owner_type(doc, scope, receiver)
        matches = []
        for path in {doc.path, *aliases.values()}:
            if path not in docs:
                continue
            cls = docs[path].classes.get(owner)
            if cls and any(m.name == name for m in cls.methods):
                matches.append((path, "method:" + owner, name))
        return matches[0] if len(matches) == 1 else None
    if scope:
        if scope.fn.name == name and index+1 < len(tokens) and tokens[index+1].value == "(":
            return doc.path, "method:" + scope.owner if scope.owner else "module", name
        if name in scope.locals:
            return doc.path, "local:" + str(scope.start), name
        if scope.owner and any(m.name == name for m in doc.classes[scope.owner].methods):
            return doc.path, "method:" + scope.owner, name
    # Exclude type positions, field declarations and namespace segments.
    if token.pos not in doc.reads and before not in {"const", "global", "function"}:
        following = tokens[index+1].value if index+1 < len(tokens) else ""
        if name not in doc.decls or following not in {"=", "+=", "-=", "*=", "/="}:
            return None
    if name in doc.decls:
        return doc.path, "module", name
    paths = [path for path in unqualified if name in docs[path].decls]
    return (paths[0], "module", name) if len(paths) == 1 else None


def rename_handlers(forms, owner, old, name, changes):
    """Update direct MSON bindings only for the module that implements them."""
    count = 0
    event_map = re.compile(r'"events"\s*:\s*\{[^{}]*\}')
    binding = re.compile(r'(:\s*)"' + re.escape(old) + r'"')
    for path, text in forms.items():
        doc = json.loads(text.lstrip("\ufeff"))
        if not isinstance(doc, dict):
            continue
        code = doc.get("codeBehind")
        if not isinstance(code, str) or (path.parent / code.replace("\\", "/")).resolve() != owner:
            continue
        pending = list(doc.get("windows", []))
        matches = 0
        while pending:
            node = pending.pop()
            if not isinstance(node, dict):
                continue
            events = node.get("events", {})
            if isinstance(events, dict):
                for event, handler in events.items():
                    if handler == old:
                        events[event] = name
                        matches += 1
            pending.append(node.get("layout"))
            pending.extend(node.get("children", []))
        if not matches:
            continue
        # Preserve whitespace and resource strings. Validate against the parsed tree.
        updated = event_map.sub(lambda m: binding.sub(lambda b: b[1] + json.dumps(name), m[0]), text)
        require(json.loads(updated.lstrip("\ufeff")) == doc,
                f"Cannot update event bindings safely in {path.name}.")
        changes[path] = updated, updated.index(json.dumps(name))
        count += matches
    return count


def rename(current, pos, name, docs, roots, forms):
    index = current.identifier(pos)
    old = current.tokens[index].value
    require(old != name, "Enter a different name.")
    links = {path: imports(doc, docs, roots) for path, doc in docs.items()}
    target = symbol(current, index, links, docs)
    require(target, "Select a function, method, variable, parameter or constant with a unique project declaration.")
    path, kind, _ = target
    owner = docs[path]
    local = kind.startswith("local:")
    method = kind.startswith("method:")
    require(not (kind == "module" and old in owner.duplicates), "Multiple declarations share this name.")
    require(not (kind == "module" and old in owner.classes), "Type renaming is unavailable.")
    require(not (kind == "module" and old == "main"), "The entry point must remain named main.")
    require(name not in owner.decls and name not in links[path][0], "The target name is already in scope.")
    if kind == "module" and isinstance(owner.decls[old], owner.parser.Assign):
        require(not any(isinstance(n, owner.parser.StructDef) and old in n.fields for n in owner.nodes),
                "A field and module variable share this name. Rename one manually first.")
    if method:
        cls = owner.classes[kind.split(":", 1)[1]]
        require(not cls.base and not cls.interfaces and not any(c.base == cls.name for d in docs.values() for c in d.classes.values()),
                "Inherited methods require updating the complete hierarchy.")
        require(name not in cls.fields and all(m.name != name for m in cls.methods), "That member already exists.")
    parameter = False
    if local:
        binding = owner.scope(int(kind.split(":")[1]))
        parameter = old in binding.fn.params
        require(name not in binding.locals and name not in binding.globals, "That local name is already in use.")
        require(not any(isinstance(n, current.parser.Lambda) for n in descendants(binding.fn.body)),
                "Cannot rename through a lambda capture safely.")
    changes = {}
    count = 0
    for source, doc in docs.items():
        if local and not parameter and source != path:
            continue
        if not local and old not in doc.text:
            continue
        edits = []
        for i, t in enumerate(doc.tokens):
            if t.kind != "IDENT" or t.value != old:
                continue
            key = symbol(doc, i, links, docs)
            if parameter and not key and i in doc.labels:
                raise ValueError(f"Unresolved named argument {old} in {source.name}.")
            if method and not key and i > 0 and doc.tokens[i-1].kind in {"DOT", "SAFEDOT"}:
                raise ValueError(f"Unresolved receiver for {old} in {source.name}. Add a type annotation.")
            if key != target:
                continue
            scope = doc.scope(t.pos)
            if kind == "module" and source != path and t.pos in doc.reads and name in doc.decls:
                raise ValueError(f"{name} already exists in {source.name}.")
            if not local and scope and name in scope.locals:
                raise ValueError(f"{name} already exists in {scope.fn.name} in {source.name}.")
            edits.append(t)
        if edits:
            if source == path and (local or kind == "module"):
                require(not any(t.kind == "IDENT" and t.value == name and
                                (not local or doc.scope(t.pos) is binding)
                                and t.pos in doc.reads for t in doc.tokens),
                        "The new name could hide a reference in the same scope.")
            require(not re.search(r"(?m)^\s*#(?:if|elif)\b", doc.text),
                    f"Conditional source in {source.name} cannot be safely renamed across targets.")
            updated = doc.text
            for t in reversed(edits):
                updated = updated[:t.pos] + name + updated[end(t):]
            changes[source] = updated, edits[0].pos + len(name)
            count += len(edits)
    require(changes and path in changes, "No editable declaration matched this reference.")
    if kind == "module":
        count += rename_handlers(forms, path, old, name, changes)
    return f"Rename {old} to {name}   |   {count} occurrence(s)", changes


def selected_statement(doc, scope, start):
    """Nearest simple statement containing the selection, with lexical indentation."""
    candidates = [s for s in sem.walk(scope.fn.body) if s.pos is not None and
                  doc.line_start(start) <= s.pos <= start and s.pos != scope.fn.pos]
    require(candidates, "Start the selection on the same line as the enclosing statement.")
    stmt = max(candidates, key=lambda s: s.pos)
    require(isinstance(stmt, (doc.parser.Assign, doc.parser.Print, doc.parser.Return, doc.parser.ExprStmt)),
            "Choose a simple assignment, print, return or call.")
    return stmt


def expression(doc, scope, start, stop):
    """Verify a subtree by substituting a sentinel in the parsed program."""
    stmt = selected_statement(doc, scope, start)
    snippet = doc.text[start:stop]
    marker = "__miniide_selected_expression"
    require(marker not in doc.text, "The expression placeholder is already in use.")
    try:
        lexer = doc.grammar.tokenize(snippet)
        parser = doc.grammar.Parser(lexer, snippet, str(doc.path))
        expr = parser.parse_expr()
        require(parser.peek().kind == "EOF", "Select one expression.")
        probe = doc.text[:start] + marker + doc.text[stop:]
        nodes, _ = parse(doc.grammar, doc.path, probe)

        def substitute(obj):
            if isinstance(obj, doc.parser.Var) and obj.name == marker:
                return expr
            if isinstance(obj, (tuple, list)):
                return type(obj)(substitute(item) for item in obj)
            if is_dataclass(obj):
                for f in fields(obj):
                    setattr(obj, f.name, substitute(getattr(obj, f.name)))
            return obj

        require(any(isinstance(n, doc.parser.Var) and n.name == marker for n in descendants(nodes))
                and substitute(nodes) == doc.nodes, "Select a complete expression without changing precedence.")
    except Exception as exc:
        raise ValueError(f"Select a complete expression. {exc}") from exc
    return stmt, expr


def extract_variable(doc, scope, start, stop, name):
    stmt, expr = expression(doc, scope, start, stop)
    before = doc.text[stmt.pos:start]
    # Do not hoist out of short-circuit branches, or before another call.
    require(not re.search(r"\b(?:and|or)\b|&&|\|\||\?\?|\?\.|\)", before),
            "Extraction could change evaluation order. Select the outer expression.")
    require(not any(isinstance(n, doc.parser.Lambda) for n in descendants(stmt)),
            "Select an expression outside a lambda.")
    prefix = doc.text[doc.line_start(stmt.pos):stmt.pos]
    require(not prefix.strip() or (doc.modern and prefix.rstrip().endswith(("{", ";"))),
            "Extract from a statement on its own line.")
    sep = "\n" + prefix if not prefix.strip() else " "
    intro = ("dynamic " if doc.modern else "") + name + " = " + doc.text[start:stop] + (";" if doc.modern else "")
    updated = doc.text[:stmt.pos] + intro + sep + before + name + doc.text[stop:]
    return updated, stmt.pos + intro.index(name) + len(name)


def extract_function(doc, scope, start, stop, name):
    p = doc.parser
    snippet = doc.text[start:stop]
    stmt = selected_statement(doc, scope, start)
    is_statements = stmt.pos == start
    unit = "    " if doc.modern else "  "
    base = doc.text[doc.line_start(scope.start):scope.start]
    if base.strip():
        base = unit if scope.owner else ""
    if scope.owner:
        require(not scope.fn.is_static, "Select an instance method or a top-level function.")
        cls = doc.classes[scope.owner]
        require(name not in cls.fields and all(m.name != name for m in cls.methods), "That member already exists.")
    declaration = ""
    output = ""
    if is_statements:
        records = [s for s in scope.fn.body if s.pos is not None and start <= s.pos < stop]
        require(records and all(isinstance(s, (p.Assign, p.Print, p.ExprStmt)) for s in records),
                "Select complete top-level assignments, calls or print statements, without control flow.")
        wrapper = "dynamic probe() {\n" + snippet + "\n}" if doc.modern else "function probe()\n" + snippet + "\nend function"
        parsed, _ = parse(doc.grammar, doc.path, wrapper)
        require(parsed[0].body == records, "Select complete statements, including any final semicolon.")
        later = {t.value for t in doc.tokens if stop <= t.pos < scope.stop and t.kind == "IDENT"}
        writes = [s for s in records if isinstance(s, p.Assign)]
        require(all(s.name not in scope.globals for s in writes), "The selection assigns a global variable.")
        outputs = {s.name for s in writes if s.name in later}
        require(len(outputs) <= 1, "The selection writes several values used later. Choose a smaller block.")
        if outputs:
            output = outputs.pop()
            assignment = next(s for s in writes if s.name == output)
            prefix = doc.text[assignment.pos:doc.line_end(assignment.pos)]
            if doc.modern:
                m = re.match(r"(.+?\s+)?" + re.escape(output) + r"\s*=", prefix)
                require(m, "Use a simple assignment for the result.")
                declaration = m[1] or ""
            elif assignment.declared_type:
                raise ValueError("Select the right-hand expression of the typed assignment.")
        prefix = doc.text[doc.line_start(start):start]
        require(not prefix.strip(), "Select statements beginning on their own line.")
        body = textwrap.dedent(prefix + snippet)
        if output:
            body += "\nreturn " + output + (";" if doc.modern else "")
        elif doc.modern:
            body += "\nreturn null;"
    else:
        _, expr = expression(doc, scope, start, stop)
        records = [expr]
        body = "return " + snippet + (";" if doc.modern else "")
    params = []
    written = set()
    for record in records:
        for node in descendants(record):
            require(not isinstance(node, p.Lambda), "Cannot move a lambda capture safely.")
            if isinstance(node, p.Var) and node.name in scope.locals and node.name not in params and node.name not in written:
                params.append(node.name)
        if isinstance(record, p.Assign):
            written.add(record.name)
    require(not any(t.value in scope.globals for t in doc.tokens if start <= t.pos < stop),
            "A global declaration would need to move with this code.")
    require("await" not in {t.value for t in doc.tokens if start <= t.pos < stop},
            "Async extraction is not supported.")
    args = ", ".join(params)
    call = ("this." if scope.owner else "") + name + "(" + args + ")"
    if output:
        call = declaration + output + " = " + call
    if is_statements and doc.modern:
        call += ";"
    if doc.modern:
        signature = "dynamic " + name + "(" + ", ".join("dynamic " + arg for arg in params) + ")"
        helper = signature + "\n{\n" + textwrap.indent(body, unit) + "\n}"
    else:
        helper = "function " + name + "(" + args + ")\n" + textwrap.indent(body, unit) + "\nend function"
    after = doc.line_end(scope.stop)
    if doc.text[scope.stop:after].strip() and not doc.text[scope.stop:after].lstrip().startswith("//"):
        after = scope.stop
    updated = doc.text[:start] + call + doc.text[stop:after] + "\n\n" + textwrap.indent(helper, base) + doc.text[after:]
    return updated, start + call.index(name) + len(name)


def extract(doc, mode, start, stop, name):
    while start < stop and doc.text[start].isspace():
        start += 1
    while stop > start and doc.text[stop - 1].isspace():
        stop -= 1
    scope = doc.scope(start)
    require(start < stop and scope and stop < scope.stop, "Select code inside one function or method.")
    require(not any(t.value == name for t in doc.tokens if scope.start <= t.pos < scope.stop)
            and name not in doc.decls and not any((n.alias or Path(n.path).stem) == name for n in doc.imports),
            "That name is already in use. Choose another identifier.")
    require(not any(t.kind in {"IDENT", "STRING", "NUMBER"} and
                    (t.pos < start < end(t) or t.pos < stop < end(t)) for t in doc.tokens),
            "Select whole tokens.")
    if mode == "variable":
        return extract_variable(doc, scope, start, stop, name)
    return extract_function(doc, scope, start, stop, name)


def propose(request):
    compiler, root, active, mode, name, selection, files, buffers, includes = request
    compiler, root, active = (Path(s).resolve() for s in (compiler, root, active))
    _, parser = sem.load_frontend(compiler)
    from mlc.modern_lexer import MODERN_KEYWORDS
    require(mode in {"rename", "function", "variable", "imports"}, "Unknown refactoring.")
    if mode != "imports":
        require(re.fullmatch(r"[a-zA-Z_]\w*", name, re.ASCII) and
                name not in parser.KEYWORDS | MODERN_KEYWORDS | {"this", "self", "super", "int", "string", "bool", "float", "bytes"},
                "Use a non-reserved MiniLang identifier.")
    snapshots = {Path(path).resolve(): text for path, text in buffers}
    require(active.is_relative_to(root) and active in snapshots, "Open a file in the current project.")
    doc = Document(active, snapshots[active], parser)
    start, stop = sorted(codepoint(doc.text, off) for off in selection)
    require(0 <= start <= stop <= len(doc.text), "Invalid selection.")
    docs = {active: doc}
    forms = {}
    if mode == "rename":
        selected = doc.identifier(start)
        old = doc.tokens[selected].value
        scope = doc.scope(start)
        unqualified = selected == 0 or doc.tokens[selected-1].kind not in {"DOT", "SAFEDOT"}
        if (scope and unqualified and old in scope.locals and old not in scope.fn.params
                and selected not in doc.labels):
            files = []
        for path in files:
            source = Path(path).resolve()
            if source in docs or not source.is_relative_to(root) or source.suffix.lower() not in {".ml", ".ml2", ".mson"}:
                continue
            text = snapshots.get(source)
            if text is None:
                text = source.read_text(encoding="utf-8")
            if re.search(r"\b" + re.escape(old) + r"\b", text):
                if source.suffix.lower() == ".mson":
                    forms[source] = text
                else:
                    docs[source] = Document(source, text, parser)
        label, changes = rename(doc, start, name, docs, project_roots(root, includes), forms)
    elif mode == "imports":
        label, changes = "Organize imports", {active: (organize(doc), start)}
    else:
        label = ("Extract variable " if mode == "variable" else "Extract function or method ") + name
        changes = {active: extract(doc, mode, start, stop, name)}
    patches = []
    preview = []
    for path, (updated, offset) in changes.items():
        before = forms[path] if path in forms else docs[path].text
        if before == updated:
            continue
        if path not in forms:
            parse(docs[path].grammar, path, updated)
        filename = path.relative_to(root).as_posix()
        preview.extend(difflib.unified_diff(before.splitlines(), updated.splitlines(), filename, filename, n=2, lineterm=""))
        patches.append([str(path), before, updated, native_offset(updated, offset)])
    require(patches, "No changes needed.")
    require(len(patches) <= 32, "This operation exceeds the 32-tab limit.")
    return [True, label + f"   |   {len(patches)} file(s)", patches, "\n".join(preview)]


def main():
    try:
        response = propose(json.loads(Path(sys.argv[1]).read_text(encoding="utf-8-sig")))
    except Exception as exc:
        response = [False, str(exc)[:700]]
    data = json.dumps(response, ensure_ascii=False).encode("utf-8")
    if len(data) > 4 * 1024 * 1024:
        data = b'[false,"The change set exceeds 4 MiB. Narrow the scope."]'
    sys.stdout.buffer.write(data + b"\n")


if __name__ == "__main__":
    main()
