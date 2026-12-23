// SPDX-License-Identifier: Apache-2.0
//! Native MiniLang language service and IDE command-line bridge.
import std.fs as fs
import std.process as proc
import std.string as s
import std.json as json
import "lang/analysis.ml" as a
import "lang/queries.ml" as queries
import "lang/refactoring.ml" as rf
import "lang/lsp.ml" as lsp

function run(args)
  dirs = []
  hover = ""
  i = 0
  while i+1 < len(args)
    if args[i] == "--hover" then hover = args[i+1] end if
    if args[i] == "--include" or args[i] == "--compiler-root" then dirs = dirs + [a.absolute(proc.currentDirectory(),args[i+1])] end if
    i = i+1
  end while
  sdk = a.sdk()
  if sdk != "" then dirs = dirs + [sdk] end if
  if len(args)==1 and fs.isFile(args[0]) then
    request = json.parse(fs.readAllText(args[0]))
    reply = try(rf.propose(request))
    if typeof(reply) == "error" then reply = [false,reply.message] end if
    print json.stringify(reply)
    return 0
  end if
  if len(args) >= 6 and (args[0]=="--analyze" or args[0]=="--members") then
    dirs = [args[1]]+dirs
    doc = a.parse(args[2],fs.readAllText(args[3]))
    line = toNumber(args[4])
    rows = []
    if args[0]=="--members" then
      rows = queries.members(doc,a.position(doc.text,line,1,false),args[5],dirs)
    else
#if TARGET_OS == "windows"
      utf16 = true
#else
      utf16 = false
#endif
      rows = queries.analyze(doc,a.position(doc.text,line,toNumber(args[5]),utf16),hover,dirs)
    end if
    for each row in rows
      fields = []
      for each value in row
        fields = fields+[s.replaceAll(s.replaceAll(s.replaceAll(""+value,"\t"," "),"\r"," "),"\n"," ")]
      end for
      print s.join(fields,"\t")
    end for
    return 0
  end if
  return lsp.serve(dirs)
end function

function main(args)
  result = try(run(args))
  if typeof(result)=="error" then return 1 end if
  return result
end function
