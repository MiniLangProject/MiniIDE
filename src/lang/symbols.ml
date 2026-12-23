// Copyright 2026 Nils Kopal
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

//! Provides lang symbols facilities for this project.

package lang.symbols

// Simple project symbol index and completion provider.

import std.fs as fs
import std.string as s
import lang.syntax as syntax
import "project/project.ml" as project_model

/// Represents the symbol data used by the lang symbols module.
struct Symbol
  /// Stores the name value associated with symbol.
  name,
  /// Stores the kind value associated with symbol.
  kind,
  /// Stores the file value associated with symbol.
  file,
  /// Stores the line value associated with symbol.
  line,
end struct

/// Represents the symbol index data used by the lang symbols module.
struct SymbolIndex
  /// Stores the symbols value associated with symbol index.
  symbols,
end struct

/// A source-level variable declaration or assignment shown in the IDE.
struct VariablePreview
  /// Qualified name or local identifier.
  name,
  /// Field, parameter, or variable category.
  kind,
  /// Zero-based source line.
  line,
  /// Source expression or type text.
  detail,
end struct

/// Return true when a character belongs to an editor word.
/// @param ch ch value consumed by this operation.
function _is_word_char(ch)
  b = bytes(ch)
  if len(b) <= 0 then return false end if
  c = b[0]
  return (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or (c >= 48 and c <= 57) or ch == "_" or ch == "."
end function

/// Read word.
/// @param text Text consumed by the operation.
/// @param start start value consumed by this operation.
function _take_word(text, start)
  if typeof(text) != "string" then return "" end if
  i = start
  while i < len(text) and (text[i] == " " or text[i] == "\t")
    i = i + 1
  end while
  begin = i
  while i < len(text) and _is_word_char(text[i])
    i = i + 1
  end while
  if i <= begin then return "" end if
  return s.substr(text, begin, i - begin)
end function

/// Return a field name after optional access and static modifiers.
/// @param line Trimmed declaration line.
function _field_name(line)
  rest = s.trim(line)
  while s.startsWith(rest, "public ") or s.startsWith(rest, "private ") or s.startsWith(rest, "protected ") or s.startsWith(rest, "static ")
    space = s.indexOf(rest, " ", 0)
    rest = s.trim(s.substr(rest, space + 1, len(rest) - space - 1))
  end while
  name = _take_word(rest, 0)
  if name == "end" or name == "function" or name == "" then return "" end if
  return name
end function

/// Return true when symbol.
/// @param symbols symbols value consumed by this operation.
/// @param name Name of the affected item.
function _has_symbol(symbols, name)
  // Walk collections defensively because project data can be partially populated.
  if typeof(symbols) != "array" then return false end if
  if len(symbols) <= 0 then return false end if
  for i = 0 to len(symbols) - 1
    if typeof(symbols[i]) == "struct" and symbols[i].name == name then return true end if
  end for
  return false
end function

/// Add symbol.
/// @param symbols symbols value consumed by this operation.
/// @param name Name of the affected item.
/// @param kind kind value consumed by this operation.
/// @param file file value consumed by this operation.
/// @param line line value consumed by this operation.
function _add_symbol(symbols, name, kind, file, line)
  if typeof(name) != "string" or name == "" then return symbols end if
  if _has_symbol(symbols, name) then return symbols end if
  return symbols + [Symbol(name, kind, file, line)]
end function

/// Scan declarations even while a Modern buffer is incomplete. Track braced
/// bodies independently of line breaks and ignore braces in literals/comments.
/// @param path Local file path.
/// @param text Document contents.
/// @param items Entries to search or extend.
function _modern_index(path, text, items)
  previews = []
  owner = ""
  owner_depth = -1
  callable = ""
  method_depth = -1
  depth = 0
  parens = 0
  in_block = false
  head = []
  start = 0
  lines = s.split(s.replaceAll(text, "\r\n", "\n"), "\n")
  for line_no = 0 to len(lines) - 1
    parsed = syntax.line_segments_with_state(lines[line_no], in_block, true)
    in_block = parsed[1]
    for each token in parsed[0]
      if token.kind == "comment" or token.kind == "text" then continue end if
      word = token.text
      if word == "(" then parens = parens + 1 end if
      if word == ")" and parens > 0 then parens = parens - 1 end if
      if word != "{" and word != "}" and (word != ";" or parens > 0) then
        if len(head) == 0 then start = line_no end if
        if len(head) < 256 then head = head + [word] end if
        continue
      end if
      if word == "}" then
        if depth == method_depth then callable = ""; method_depth = -1 end if
        if depth == owner_depth then owner = ""; owner_depth = -1 end if
        if depth > 0 then depth = depth - 1 end if
        head = []
        continue
      end if
      if word == "{" then depth = depth + 1 end if
      if len(head) == 0 then continue end if
      n = len(head)
      pos = 0
      while pos < n and s.indexOf(" public private static protected final abstract inline override extern async iterator binary synchronized ", " " + head[pos] + " ", 0) >= 0
        pos = pos + 1
      end while
      if pos >= n then head = []; continue end if
      kind = head[pos]
      if kind == "import" then head = []; continue end if
      if pos + 1 < n and (kind == "class" or kind == "struct" or kind == "interface" or kind == "enum" or kind == "package" or kind == "namespace" or kind == "const") then
        name = head[pos + 1]
        if word == "{" and kind != "namespace" then
          owner = name
          owner_depth = depth
        end if
        if callable == "" then items = _add_symbol(items, name, kind, path, start) end if
        head = []
        continue
      end if
      stop = n
      for j = pos to n - 1
        if head[j] == "=" or head[j] == "(" then stop = j; break end if
      end for
      if stop <= pos then head = []; continue end if
      name = head[stop - 1]
      if stop < n and head[stop] == "(" and stop >= pos + 2 and callable == "" then
        qualified = name
        if owner != "" then
          qualified = owner + "." + name
          items = _add_symbol(items, qualified, "method", path, start)
        end if
        items = _add_symbol(items, name, "function", path, start)
        if word == "{" then callable = qualified; method_depth = depth end if
        for j = stop + 1 to n - 1
          if head[j] == "," or head[j] == ")" then
            if j > stop + 1 then previews = previews + [VariablePreview(qualified + "." + head[j - 1], "parameter", start, s.trim(lines[start]))] end if
            if head[j] == ")" then break end if
          end if
        end for
      else if word == ";" and (stop == n or head[stop] == "=") and (stop > pos + 1 or stop < n) then
        if kind != "return" and kind != "break" and kind != "continue" and kind != "yield" and _is_word_char(name[0]) then
          category = "variable"
          if callable != "" then
            name = callable + "." + name
          else
            if owner != "" then name = owner + "." + name; category = "field" end if
            items = _add_symbol(items, name, category, path, start)
          end if
          previews = previews + [VariablePreview(name, category, start, s.trim(lines[start]))]
        end if
      end if
      head = []
    end for
  end for
  return [items, previews]
end function


/// Scan source.
/// @param path Path of the file or directory used by the operation.
/// @param text Text consumed by the operation.
/// @param symbols symbols value consumed by this operation.
function _scan_source(path, text, symbols)
  // Walk collections defensively because project data can be partially populated.
  if typeof(text) != "string" then return symbols end if
  if project_model.is_modern(path) then return _modern_index(path, text, symbols)[0] end if
  lines = s.split(s.replaceAll(text, "\r\n", "\n"), "\n")
  if typeof(lines) != "array" then return symbols end if
  if len(lines) <= 0 then return symbols end if

  current_struct = ""
  current_type_kind = ""
  in_method = false
  for i = 0 to len(lines) - 1
    raw = lines[i]
    line = s.trim(raw)
    if line == "" or s.startsWith(line, "//") then continue end if

    if s.startsWith(line, "end function") then
      in_method = false
      continue
    end if

    if s.startsWith(line, "end struct") or s.startsWith(line, "end class") or s.startsWith(line, "end interface") then
      current_struct = ""
      current_type_kind = ""
      in_method = false
      continue
    end if

    if s.startsWith(line, "package ") then
      nm_pkg = _take_word(line, len("package "))
      symbols = _add_symbol(symbols, nm_pkg, "package", path, i)
      continue
    end if

    if s.startsWith(line, "namespace ") then
      nm_ns = _take_word(line, len("namespace "))
      symbols = _add_symbol(symbols, nm_ns, "namespace", path, i)
      continue
    end if

    if s.startsWith(line, "struct ") then
      nm_struct = _take_word(line, len("struct "))
      current_struct = nm_struct
      current_type_kind = "struct"
      symbols = _add_symbol(symbols, nm_struct, "struct", path, i)
      continue
    end if

    if s.startsWith(line, "class ") or s.startsWith(line, "interface ") then
      kind = "class"
      offset = len("class ")
      if s.startsWith(line, "interface ") then
        kind = "interface"
        offset = len("interface ")
      end if
      nm_type = _take_word(line, offset)
      current_struct = nm_type
      current_type_kind = kind
      symbols = _add_symbol(symbols, nm_type, kind, path, i)
      continue
    end if

    if s.startsWith(line, "enum ") then
      nm_enum = _take_word(line, len("enum "))
      symbols = _add_symbol(symbols, nm_enum, "enum", path, i)
      continue
    end if

    fn_pos = s.indexOf(line, "function ", 0)
    if fn_pos >= 0 then
      nm_fn = _take_word(line, fn_pos + len("function "))
      if current_struct != "" and s.indexOf(nm_fn, ".", 0) < 0 then
        symbols = _add_symbol(symbols, current_struct + "." + nm_fn, "method", path, i)
      end if
      symbols = _add_symbol(symbols, nm_fn, "function", path, i)
      in_method = current_type_kind != "interface" and s.indexOf(line, "end function", 0) < 0
      continue
    end if

    if current_struct != "" and in_method == false then
      field = _field_name(line)
      if field != "" then
        symbols = _add_symbol(symbols, current_struct + "." + field, "field", path, i)
      end if
      continue
    end if

    if s.startsWith(line, "const ") then
      nm_const = _take_word(line, len("const "))
      symbols = _add_symbol(symbols, nm_const, "const", path, i)
      continue
    end if
    if in_method == false and current_struct == "" and s.indexOf(line, " = ", 0) > 0 then
      variable = _take_word(line, 0)
      if variable != "" then symbols = _add_symbol(symbols, variable, "variable", path, i) end if
    end if
  end for
  return symbols
end function

/// Build index.
/// @param project project value consumed by this operation.
function build_index(project)
  // Walk collections defensively because project data can be partially populated.
  symbols = []
  files = []
  if typeof(project) == "struct" and typeof(project.files) == "array" then files = project.files end if

  if len(files) > 0 then
    for i = 0 to len(files) - 1
      f = files[i]
      if typeof(f) != "struct" or f.is_dir then continue end if
      if project_model.is_source(f.path) == false then continue end if
      text = fs.readAllText(f.path)
      if typeof(text) == "string" then
        symbols = _scan_source(f.path, text, symbols)
      end if
    end for
  end if
  if typeof(project) == "struct" and project.kind == "minipixels" and typeof(project.import_paths) == "array" then
    for pi = 0 to len(project.import_paths) - 1
      base = project_model.resolve_project_path(project, project.import_paths[pi])
      sdk_marker = project_model.path_join(base, "minipixels.ml")
      generated_marker = project_model.path_join(base, "generated\\assets.ml")
      if fs.exists(sdk_marker) == false and fs.exists(generated_marker) == false then continue end if
      imported = project_model.scan_files(base)
      for fi = 0 to len(imported) - 1
        file = imported[fi]
        if file.is_dir or project_model.is_source(file.path) == false then continue end if
        text = fs.readAllText(file.path)
        if typeof(text) == "string" then symbols = _scan_source(file.path, text, symbols) end if
      end for
    end for
  end if
  return SymbolIndex(symbols)
end function

/// Return source-level fields, parameters and assignments for the active file.
/// Values are source expressions, not evaluated runtime values.
/// @param text MiniLang source text.
/// @param modern Use the .ml2 dialect when true.
function variable_previews(text, modern = false)
  if modern then return _modern_index("", text, [])[1] end if
  if typeof(text) != "string" then return [] end if
  lines = s.split(s.replaceAll(text, "\r\n", "\n"), "\n")
  result = []
  type_name = ""
  callable = ""
  for i = 0 to len(lines) - 1
    line = s.trim(lines[i])
    if line == "" or s.startsWith(line, "//") then continue end if
    if s.startsWith(line, "end function") then
      callable = ""
      continue
    end if
    if s.startsWith(line, "end struct") or s.startsWith(line, "end class") or s.startsWith(line, "end interface") then
      type_name = ""
      callable = ""
      continue
    end if
    if s.startsWith(line, "struct ") or s.startsWith(line, "class ") or s.startsWith(line, "interface ") then
      space = s.indexOf(line, " ", 0)
      type_name = _take_word(line, space + 1)
      continue
    end if
    fn_pos = s.indexOf(line, "function ", 0)
    if fn_pos >= 0 then
      callable = _take_word(line, fn_pos + len("function "))
      if type_name != "" then callable = type_name + "." + callable end if
      open_paren = s.indexOf(line, "(", fn_pos)
      close_paren = s.indexOf(line, ")", open_paren + 1)
      if open_paren >= 0 and close_paren > open_paren then
        params = s.split(s.substr(line, open_paren + 1, close_paren - open_paren - 1), ",")
        for pi = 0 to len(params) - 1
          param = s.trim(params[pi])
          param_name = _take_word(param, 0)
          if param_name != "" and param_name != "this" then
            result = result + [VariablePreview(callable + "." + param_name, "parameter", i, param)]
          end if
        end for
      end if
      if s.indexOf(line, "end function", 0) >= 0 then callable = "" end if
      continue
    end if
    if type_name != "" and callable == "" then
      field = _field_name(line)
      if field != "" then
        result = result + [VariablePreview(type_name + "." + field, "field", i, line)]
      end if
      continue
    end if

    declared = _take_word(line, 0)
    if declared != "" and s.startsWith(line, declared + " as ") then
      qualified_decl = declared
      if callable != "" then qualified_decl = callable + "." + declared end if
      result = result + [VariablePreview(qualified_decl, "variable", i, line)]
      continue
    end if
    eq = s.indexOf(line, " = ", 0)
    if eq > 0 then
      name = _take_word(line, 0)
      if name != "" and s.startsWith(line, name + " = ") and s.indexOf(name, ".", 0) < 0 then
        qualified = name
        if callable != "" then qualified = callable + "." + name end if
        detail = s.substr(line, eq + 3, len(line) - eq - 3)
        if len(detail) > 90 then detail = s.substr(detail, 0, 90) + "..." end if
        result = result + [VariablePreview(qualified, "variable", i, detail)]
      end if
    end if
    if len(result) >= 300 then break end if
  end for
  return result
end function

/// Return true when a completion item is already present.
/// @param items Items consumed or updated by the operation.
/// @param name Name of the affected item.
function _completion_has(items, name)
  // Walk collections defensively because project data can be partially populated.
  if typeof(items) != "array" then return false end if
  if len(items) <= 0 then return false end if
  for i = 0 to len(items) - 1
    if items[i] == name then return true end if
  end for
  return false
end function

/// Add a completion item when it is not already present.
/// @param items Items consumed or updated by the operation.
/// @param name Name of the affected item.
/// @param prefix prefix value consumed by this operation.
/// @param limit limit value consumed by this operation.
function _completion_add(items, name, prefix, limit)
  if typeof(name) != "string" or name == "" then return items end if
  if prefix != "" and s.startsWith(s.toLowerAscii(name), s.toLowerAscii(prefix)) == false then return items end if
  if _completion_has(items, name) then return items end if
  if len(items) >= limit then return items end if
  return items + [name]
end function

/// Return completion items matching a word prefix.
/// @param index Zero-based index of the affected item.
/// @param prefix prefix value consumed by this operation.
function completions(index, prefix)
  // Walk collections defensively because project data can be partially populated.
  items = []
  kws = syntax.keywords()
  for i = 0 to len(kws) - 1
    items = _completion_add(items, kws[i], prefix, 12)
  end for

  if typeof(index) == "struct" and typeof(index.symbols) == "array" then
    if len(index.symbols) > 0 then
      for si = 0 to len(index.symbols) - 1
        sym = index.symbols[si]
        if typeof(sym) == "struct" then
          items = _completion_add(items, sym.name, prefix, 12)
        end if
      end for
    end if
  end if
  return items
end function
