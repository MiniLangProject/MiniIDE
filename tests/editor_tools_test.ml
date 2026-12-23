// SPDX-License-Identifier: Apache-2.0
import "editor/search.ml" as search
import std.fs as fs

function main(args)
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
  for each bad in ["(?<=ab|c)d","(?<!a+)b","\\1","(x\\1)"]
    if search.preview([bad,"",true,true,false,"find"],0,docs)[0] then print bad; return 11 end if
  end for
  if search.preview(["(?!(a))b\\1","",true,true,false,"find"],0,docs)[1] != 0 then return 12 end if
  if search.preview(["(?<=(a))b","\\1",true,false,false,"all"],0,docs)[3][0][2] != "aac AAC" then return 13 end if
  print "Native search and replacement previews OK"
  return 0
end function
