// SPDX-License-Identifier: Apache-2.0
//! Interpret watch expressions over captured data. No user calls or debugger evaluation.
package debug.values

import std.string as s
import std.fs as fs
import std.json as json
import mlc.tools as ast
import mlc.minilang_parser as parser

/// @internal
function primitive(value)
  if typeof(value) == "string" and len(value) > 1024 then return error(7901, "Oversized value") end if
  return [typeof(value), value, [], true]
end function

/// @internal
function _scalar(item)
  if not item[3] then return error(7901, "Value incomplete") end if
  kind = item[0]
  raw = item[1]
  if kind == "string" then return raw end if
  if kind == "void" then return void end if
  if kind == "bool" then return raw == true or raw == "true" or raw == "1" end if
  if kind == "int" or kind == "float" or kind == "double" then
    if typeof(raw) == "string" then return toNumber(raw) end if
    return raw
  end if
  return error(7901, "Expected a scalar value")
end function

/// @internal
function _member(items, key)
  for each item in items
    if item[0] == key then return item[1] end if
  end for
  return error(7901, "" + key + " unavailable here")
end function

/// @internal
function _truth(value)
  if typeof(value) == "bool" then return value end if
  if typeof(value) == "string" then return len(value) != 0 end if
  if value is void then return false end if
  return value != 0
end function

/// @internal
function _binary(a, op, b)
  if op == "and" or op == "or" then return _truth(b) end if
  if op == "==" then return a == b end if
  if op == "!=" then return a != b end if
  if op == ">=" then return a >= b end if
  if op == "<=" then return a <= b end if
  if op == "<" then return a < b end if
  if op == ">" then return a > b end if
  if op == "+" then return a + b end if
  if typeof(a) == "string" or typeof(b) == "string" then return error(7901, "Expected numbers") end if
  if op == "-" then return a - b end if
  if op == "*" then return a * b end if
  if b == 0 then return error(7901, "Division by zero") end if
  if op == "/" then return a / b end if
  if op == "div" then return a div b end if
  if op == "%" or op == "mod" then return a % b end if
  return error(7901, "Unsupported operation")
end function

/// @internal
function _eval(expr, locals, depth)
  if depth > 64 then return error(7901, "Expression too deep") end if
  kind = ast.ast_kind(expr)
  if kind == "Bool" or kind == "Str" or kind == "Num" then return primitive(ast.ast_value(expr)) end if
  if kind == "VoidLit" then return primitive(void) end if
  if kind == "Var" then return _member(locals, ast.ast_name(expr)) end if
  if kind == "Member" or kind == "Index" then
    obj = _eval(expr.target, locals, depth+1)
    if kind == "Member" then return _member(obj[2], expr.name) end if
    index = _scalar(_eval(expr.index, locals, depth+1))
    if typeof(index) != "int" or index < 0 then return error(7901, "Expected a nonnegative index") end if
    if obj[0] == "string" and index < len(obj[1]) then return primitive(obj[1][index]) end if
    return _member(obj[2], index)
  end if
  if kind == "Call" and ast.ast_kind(expr.callee) == "Var" and len(expr.args) == 1 then
    name = ast.ast_name(expr.callee)
    obj = _eval(expr.args[0], locals, depth+1)
    if name == "typeof" then return primitive(obj[0]) end if
    if name == "len" then
      if obj[0] == "array" or obj[0] == "bytes" then return primitive(obj[1]) end if
      if obj[0] == "string" then return primitive(len(_scalar(obj))) end if
    end if
  end if
  if kind == "Unary" then
    a = _scalar(_eval(ast.ast_right(expr), locals, depth+1))
    if ast.ast_op(expr) == "-" then return primitive(0-a) end if
    if ast.ast_op(expr) == "not" then return primitive(not _truth(a)) end if
  end if
  if kind == "Bin" then
    op = ast.ast_op(expr)
    a = _scalar(_eval(ast.ast_left(expr), locals, depth+1))
    if op == "and" and not _truth(a) then return primitive(false) end if
    if op == "or" and _truth(a) then return primitive(true) end if
    b = _scalar(_eval(ast.ast_right(expr), locals, depth+1))
    return primitive(_binary(a, op, b))
  end if
  return error(7901, "Unsupported expression")
end function

/// @internal
function evaluate(text, locals)
  if len(text) > 256 then return error(7901, "Expression exceeds 256 characters") end if
  expr = parser.parse_expression(text, "watch", true)
  if typeof(try(expr.message)) == "string" then expr = parser.parse_expression(text, "watch") end if
  return _eval(expr, locals, 0)
end function

/// @internal
function _summary(item)
  kind = item[0]
  if kind == "array" or kind == "bytes" then return kind + "[" + item[1] + "]" end if
  if kind == "void" then return "void" end if
  if kind == "string" then
    label = json.stringify(item[1])
    if not item[3] then label = label + "..." end if
    return label
  end if
  return "" + item[1]
end function

/// @internal
function _append(rows, depth, key, item, watch)
  if depth > 5 or (depth > 0 and len(rows) >= 2048) then return rows end if
  rows = rows + [[depth,key,item[0],_summary(item),watch]]
  for each pair in item[2]
    name = pair[0]
    if typeof(name) == "int" then name = "[" + name + "]" end if
    rows = _append(rows, depth+1, name, pair[1], -1)
  end for
  if not item[3] and item[0] != "string" then rows = rows + [[depth+1,"...","","snapshot limit",-1]] end if
  return rows
end function

/// @internal
function settings(path)
  raw = try(fs.readAllText(path))
  parsed = json.tryParse(raw)
  if typeof(parsed) != "array" or len(parsed) != 2 or typeof(parsed[0]) != "array" or typeof(parsed[1]) != "array" then return [[],[]] end if
  return parsed
end function

/// @internal
function _matches(expr, locals)
  return _truth(_scalar(evaluate(expr, locals)))
end function

/// @internal
function condition(config, key, locals)
  for each pair in config[1]
    if typeof(pair) == "array" and len(pair) == 2 and pair[0] == key and pair[1] != "" then
      result = try(_matches(pair[1], locals))
      if typeof(result) == "error" then return [true, "Condition unavailable (" + result.message + ")"] end if
      return [result, ""]
    end if
  end for
  return [true, ""]
end function

/// @internal
function refresh(path, config, locals, note, previous)
  key = json.stringify(config[0])
  if key == previous then return key end if
  rows = []
  index = 0
  for each expr in config[0]
    if index >= 32 then break end if
    if typeof(expr) != "string" then continue end if
    item = try(evaluate(expr, locals))
    if typeof(item) == "error" then item = ["unavailable", item.message, [], true] end if
    rows = _append(rows, 0, expr, item, index)
    index = index + 1
  end for
  for each pair in locals
    rows = _append(rows, 0, pair[0], pair[1], -1)
  end for
  tmp = path + ".tmp"
  if fs.writeAllText(tmp, json.stringify([rows, note])) != true then return "" end if
  if fs.moveFile(tmp, path, true) != true then return "" end if
  return key
end function

/// @internal
function details(locals, note)
  parts = []
  for each pair in locals
    parts = parts + [pair[0] + "=" + _summary(pair[1])]
  end for
  if note != "" then parts = parts + [note] end if
  return s.replaceAll(s.replaceAll(s.join(parts, " | "), "\t", " "), "\n", " ")
end function
