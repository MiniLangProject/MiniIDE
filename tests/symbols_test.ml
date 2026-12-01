// Copyright 2026 Nils Kopal
// SPDX-License-Identifier: Apache-2.0

import "lang/syntax.ml" as syntax
import "lang/symbols.ml" as symbols

function _has_symbol(items, name, kind)
  for i = 0 to len(items) - 1
    if items[i].name == name and items[i].kind == kind then return true end if
  end for
  return false
end function

function main(args)
  source = "class Actor\n" +
    "  name as string\n" +
    "  public static score as int\n" +
    "  function label() returns string\n" +
    "    return this.name\n" +
    "  end function\n" +
    "end class\n" +
    "interface Named\n" +
    "  function label() returns string\n" +
    "end interface\n" +
    "counter = 1\n" +
    "function f(value as int)\n" +
    "  local = 2\n" +
    "  typed as int\n" +
    "  return local\n" +
    "end function\n"
  items = symbols._scan_source("fixture.ml", source, [])
  if _has_symbol(items, "Actor", "class") == false then return 1 end if
  if _has_symbol(items, "Actor.name", "field") == false then return 2 end if
  if _has_symbol(items, "Actor.score", "field") == false then return 14 end if
  if _has_symbol(items, "Actor.label", "method") == false then return 3 end if
  if _has_symbol(items, "Named", "interface") == false then return 4 end if
  if _has_symbol(items, "counter", "variable") == false then return 5 end if
  previews = symbols.variable_previews(source)
  if _has_symbol(previews, "Actor.name", "field") == false then return 7 end if
  if _has_symbol(previews, "f.value", "parameter") == false then return 8 end if
  if _has_symbol(previews, "f.local", "variable") == false then return 9 end if
  if _has_symbol(previews, "Actor.score", "field") == false then return 15 end if
  if _has_symbol(previews, "f.typed", "variable") == false then return 16 end if
  kws = syntax.keywords()
  found_async = false
  for i = 0 to len(kws) - 1
    if kws[i] == "async" then found_async = true end if
  end for
  if found_async == false then return 6 end if
  first = syntax.line_segments_with_state("x /* hidden", false)
  if first[1] == false then return 10 end if
  second = syntax.line_segments_with_state("still hidden */ return x", first[1])
  if second[1] then return 11 end if
  if second[0][0].kind != "comment" then return 12 end if
  found_return = false
  for i = 0 to len(second[0]) - 1
    if second[0][i].text == "return" and second[0][i].kind == "keyword" then found_return = true end if
  end for
  if found_return == false then return 13 end if
  print "Symbol and syntax tests OK"
  return 0
end function
