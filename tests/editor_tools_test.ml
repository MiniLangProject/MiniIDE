// SPDX-License-Identifier: Apache-2.0
import "editor/search.ml" as search
import "editor/viewport.ml" as viewport
import std.fs as fs

function main(args)
  page = viewport.index("print \"/*\"\n// /*\n/* start\nreturn\n*/\nend",false,void)
  if page.comments[1] or page.comments[2] or not page.comments[3] or not page.comments[4] or page.comments[5] then return 51 end if
  for i = 0 to 5
    page.painted[i] = true
  end for
  page = viewport.index("print \"/*\"\n// /*\n// start\nreturn\n*/\nend",false,page)
  if not page.painted[1] or page.painted[2] or page.painted[3] or page.painted[4] or not page.painted[5] then return 52 end if
  page = viewport.index("\nreturn",true,page)
  if page.painted[1] or page.comments[1] then return 53 end if
  path = fs.joinPath(args[0],"modern.ml2")
  fs.writeAllText(path,"// foo2\r\nfoo1")
  result = search.preview(["foo(\\d)","bar\\1",true,true,true,"all"],0,[["classic.ml","foo3"],[path,false]])
  if not result[0] then print result[1]; return 1 end if
  if result[1] != 3 or result[2][2][1] != 2 or result[2][2][2] != 1 then return 2 end if
  if result[3][0][2] != "bar3" or result[3][1][2] != "// bar2\nbar1" or fs.readAllText(path) != "// foo2\r\nfoo1" then return 3 end if
  docs = [["a.ml","abc ABC"]]
  result = search.preview(["abc","\\1",false,false,false,"one"],1,docs)
  if result[3][0][2] != "abc \\1" then return 4 end if
  if search.preview(["abc","",false,true,false,"find"],0,docs)[1] != 1 then return 5 end if
  if search.preview(["abc","X",false,true,false,"one"],6,docs)[3][0][2] != "X ABC" then return 6 end if
  if search.preview(["[","X",true,true,false,"one"],0,docs)[0] then return 7 end if
  result = search.preview(["\\b(a[b-c]+|d{2})\\b","(\\1)",true,false,true,"all"],0,[["a.ml","abc ABC dd e"]])
  if result[3][0][2] != "(abc) (ABC) (dd) e" then print result[3][0][2]; return 8 end if
  if search.preview(["^","!",true,true,false,"all"],0,docs)[3][0][2] != "!abc ABC" then return 9 end if
  for each test in [["(?<=a)b(?=c)","a!c A!C"],["(?<!a)c(?!x)","ab! AB!"],["(abc) \\1","!"],["(?=(abc))\\1","! !"],["(?<=a|A)bc","a! A!"],["(?=abc)","!abc !ABC"],["(?!xy)(a)(?:b)c","! !"]]
    r = search.preview([test[0],"!",true,false,false,"all"],0,docs)
    if not r[0] or len(r[3]) != 1 or r[3][0][2] != test[1] then print test[0]; return 10 end if
  end for
  for each bad in ["(?<ab)c","(?<=a","\\1","(x\\1)"]
    if search.preview([bad,"",true,true,false,"find"],0,docs)[0] then print bad; return 11 end if
  end for
  if search.preview(["(?!(a))b\\1","",true,true,false,"find"],0,docs)[1] != 0 then return 12 end if
  if search.preview(["(?<=(a))b","\\1",true,false,false,"all"],0,docs)[3][0][2] != "aac AAC" then return 13 end if
  for each sample in [
    ["(?<=ab|c)d","abd cd d","!","ab! c! d"],
    ["(?<!a+)b","b ab aaab xb","!","! ab aaab x!"],
    ["(?<=x\\d{1,3})y","x2y x123y x1234y","!","x2! x123! x1234y"],
    ["(?<=([a-z]+))\\d","abc3","<\\1>","abc<abc>"],
    ["(?<=([a-z]+?))\\d","abc3","<\\1>","abc<c>"],
    ["(?<=^a*(?=b))b","aaab\nb","!","aaa!\n!"],
    ["(?<=^([ab]+)\\1)c","ababc abc","!","abab! abc"],
    ["(?<=a*)b","b","!","!"],
    ["(abc)(?<=\\1)\\d","abc2","!","!"],
    ["(?<=\\bfoo\\s+)bar","foo  bar xfoo bar","!","foo  ! xfoo bar"]
  ]
    r = search.preview([sample[0],sample[2],true,true,false,"all"],0,[["t.ml",sample[1]]])
    if not r[0] or len(r[3]) != 1 or r[3][0][2] != sample[3] then print sample[0]; return 14 end if
  end for
  print "Native search and variable lookbehind previews OK"
  return 0
end function
