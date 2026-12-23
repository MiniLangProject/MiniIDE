// SPDX-License-Identifier: Apache-2.0
import "platform/child.ml" as child
import std.time as clock
import std.process as proc
import std.string as s

function main(args)
#if TARGET_OS == "linux"
  exe = "/bin/sh"
  options = []
  setup = "name=miniide\n"
  command = "echo hello-$name; echo marker >&2; exit 17\n"
#else
  exe = proc.environment("COMSPEC")
  options = ["/d","/q"]
  setup = "set name=miniide\r\n"
  command = "echo hello-%name%& echo marker 1>&2& exit 17\r\n"
#endif
  job = try(child.start(proc.currentDirectory(),exe,options))
  if typeof(job) == "error" then print job.message; return 1 end if
  if not child.write(job,setup) or not child.write(job,command) then child.close(job); return 2 end if
  result = ""
  for i = 0 to 200
    chunk = child.read(job)
    result = result + chunk
    if child.status(job) != -1 and chunk == "" then break end if
    clock.sleep(15)
  end for
  code = child.status(job)
  child.close(job)
  if not s.contains(result,"hello-miniide") or not s.contains(result,"marker") or code != 17 then
    print "Failed shell test, status " + code + " text " + result
    return 3
  end if
  job = child.start(proc.currentDirectory(),exe,options)
  child.close(job)
  if child.status(job) == -1 then return 4 end if
  print "Persistent shell and exit status OK"
  return 0
end function
