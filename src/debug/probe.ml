// SPDX-License-Identifier: Apache-2.0
//! Embedded debuggee runtime. Inject only statically known public fields.
package debug.probe
import std.string as s
import std.json as json

/// @internal
function _readers(layouts)
  result = ""
  blocked = " if then end function for and or as global return void import class struct else in to while new true false "
  for each layout in layouts
    result = result + "    if label == " + json.stringify(layout[0]) + " or s.endsWith(label, " + json.stringify("." + layout[0]) + ") then\n"
    count = 0
    for each field in layout[1]
      if count >= 32 then result = result + "      complete = false\n"; break end if
      if s.contains(blocked, " " + s.toLowerAscii(field) + " ") then continue end if
      result = result + "      if budget[0] > 0 then\n        child = try(value." + field + ")\n"
      result = result + "        if typeof(child) != \"error\" then parts = parts + [[" + json.stringify(field) + ", capture(child, depth + 1, budget)]] end if\n"
      result = result + "      else\n        complete = false\n      end if\n"
      count = count + 1
    end for
    result = result + "    end if\n"
  end for
  return result
end function

/// @internal
function source(dir, layouts, snapshots = false)
  body = "package miniide_debug_probe
import std.fs as fs
import std.string as s
import std.time as time
import std.json as json
#if TARGET_OS == \"linux\"
extern function ExitProcess(code as int) from \"libc.so.6\" symbol \"_exit\" returns void
#else
extern function ExitProcess(code as u32) from \"kernel32.dll\" symbol \"ExitProcess\" returns void
#endif
_stack = \"\"
_depth = 0
_goal = 0
function enter(file, name)
  global _stack
  global _depth
  _depth = _depth + 1
  if _stack != \"\" then _stack = _stack + \" > \" end if
  _stack = _stack + name + \"@\" + file
end function
function leave()
  global _stack
  global _depth
  _depth = _depth - 1
  pos = s.lastIndexOf(_stack, \" > \")
  if pos < 0 then _stack = \"\" else _stack = s.substr(_stack, 0, pos) end if
end function
"
  if snapshots then
    body = "package miniide_debug_probe
import std.fs as fs
import std.string as s
import std.json as json
#if TARGET_OS == \"linux\"
extern function currentId() from \"libc.so.6\" symbol \"gettid\" returns i32
#else
extern function currentId() from \"kernel32.dll\" symbol \"GetCurrentThreadId\" returns u32
#endif
function enter(file, name)
  return
end function
function leave()
  return
end function
function miniideSnapshotGate()
  // This is the single native stop location, shared by every instrumented line.
  return fs.exists(@control@)
end function
"
  end if
  body = body + "function capture(value, depth, budget)
  budget[0] = budget[0] - 1
  kind = typeof(value)
  if kind == \"string\" then
    if len(value) > 512 then return [kind, s.substr(value, 0, 512), [], false] end if
    return [kind, value, [], true]
  end if
  if kind == \"int\" or kind == \"float\" or kind == \"double\" or kind == \"bool\" then return [kind, \"\" + value, [], true] end if
  if kind == \"void\" then return [kind, \"\", [], true] end if
  parts = []
  if kind == \"array\" or kind == \"bytes\" then
    i = 0
    while depth < 4 and i < len(value) and i < 48 and budget[0] > 0
      parts = parts + [[i, capture(value[i], depth + 1, budget)]]
      i = i + 1
    end while
    return [kind, len(value), parts, i == len(value)]
  end if
  if kind == \"struct\" then
    label = typeName(value)
    if depth >= 4 then return [kind, label, [], false] end if
    complete = true
@readers@
    return [kind, label, parts, complete]
  end if
  return [kind, \"<\" + kind + \">\", [], false]
end function
function hit(file, line, name, values)
"
  if snapshots then
    body = body + "  tid = currentId()
  command = try(fs.readAllText(@control@))
  stepping = command == \"step\" or command == \"step-\" + tid
"
  else
    body = body + "
  global _stack
  global _depth
  global _goal
  command = try(fs.readAllText(@control@))
  if typeof(command) != \"string\" then return end if
  if command == \"stop\" then ExitProcess(1) end if
  stepping = command == \"step\" or (command == \"over\" and _depth <= _goal) or (command == \"out\" and _depth < _goal)
"
  end if
  body = body + "  breaks = try(fs.readAllText(@breakpoints@))
  if typeof(breaks) == \"string\" then breaks = \"\\n\" + s.replaceAll(breaks, \"\\r\\n\", \"\\n\") + \"\\n\" end if
  marker = \"\\n\" + file + \":\" + line + \"\\n\"
  on_breakpoint = typeof(breaks) == \"string\" and s.indexOf(breaks, marker, 0) >= 0
  if not stepping and not on_breakpoint then return end if
  details = []
  budget = [256]
  i = 0
  while i + 1 < len(values)
    details = details + [[values[i], capture(values[i + 1], 0, budget)]]
    i = i + 2
  end while
"
  if snapshots then
    body = body + "  payload = json.stringify([file,line,name,details,on_breakpoint])
  if fs.writeAllText(@event@ + tid, payload) then miniideSnapshotGate() end if
end function
"
    body = s.replaceAll(body, "@event@", json.stringify(dir + "/snapshot-"))
  else
    body = body + "  payload = json.stringify([file, line, name, _stack, details, stepping])
  fs.writeAllText(@event@, payload)
  fs.writeAllText(@control@, \"paused\")
  while true
    next_cmd = try(fs.readAllText(@control@))
    if next_cmd == \"skip\" then
      fs.writeAllText(@control@, command)
      return
    end if
    if next_cmd == \"over\" or next_cmd == \"out\" then _goal = _depth; return end if
    if next_cmd == \"continue\" or next_cmd == \"step\" then return end if
    if next_cmd == \"stop\" then ExitProcess(1) end if
    time.sleep(20)
  end while
end function
"
  end if
  body = s.replaceAll(body, "@readers@", _readers(layouts))
  body = s.replaceAll(body, "@control@", json.stringify(dir + "/probe-control.txt"))
  body = s.replaceAll(body, "@event@", json.stringify(dir + "/event.txt"))
  return s.replaceAll(body, "@breakpoints@", json.stringify(dir + "/breakpoints.txt"))
end function
