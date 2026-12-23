// SPDX-License-Identifier: Apache-2.0
import "editor/typing.ml" as typing

function main(args)
  a = "function hello()"
  edit = typing.smart(a, len(a), len(a), 13, false)
  if edit.value != "\n  \nend function" then return 1 end if
  edit = typing.smart("    if (ok) {}", 13, 13, 13, true)
  if edit.value != "\n        \n    " then return 2 end if
  edit = typing.smart("name", 0, 4, 40, false)
  if edit.value != "(name)" or edit.caret != 5 then return 3 end if
  if typeof(typing.smart("// ", 3, 3, 40, false)) == "struct" then return 4 end if
  edit = typing.smart("()", 1, 1, 8, false)
  if edit.start != 0 or edit.stop != 2 then return 5 end if
  text = "  x\n  y"
  edit = typing.comment(text, 0, len(text))
  if edit.value != "  // x\n  // y" then return 6 end if
  if typing.comment(edit.value, 0, len(edit.value)).value != text then return 7 end if
  spans = typing.rectangle(text, 0, 4, 2, 1)
  if typing.parallel_edit(text, spans, "n", false)[0] != "  n\n  n" then return 8 end if
  if typing.smart("print \n", 6, 6, 34, false).value != "\"\"" then return 9 end if
  if typeof(typing.smart("alpha", 1, 1, 40, false)) == "struct" then return 10 end if
  print "Editor typing tests OK"
  return 0
end function
