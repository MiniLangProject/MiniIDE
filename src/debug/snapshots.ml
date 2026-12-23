// SPDX-License-Identifier: Apache-2.0
//! Native source debugging with per-thread local snapshots from a mirrored build.
package debug.snapshots
import std.fs as fs
import std.string as s
import std.json as json
import "debug/session.ml" as session
import "debug/dwarf.ml" as dw
import "debug/trace.ml" as trace
import "debug/native.ml" as native

/// @internal
function _stack(image,target,row,item)
  // Hide the generated helper frames. The mirror has extra source lines,
  // so only report the original line for the current frame.
  frames = []
  for each frame in s.split(native._stack(image,target,row)," > ")
    if s.contains(frame,"miniide_debug_probe.ml") then continue end if
    colon = s.lastIndexOf(frame,":")
    if colon > 0 then frame = s.substr(frame,0,colon) end if
    frames = frames+[frame]
  end for
  current = item[2]+"@"+item[0]+":"+item[1]
  if len(frames) == 0 then return current end if
  frames[len(frames)-1] = current
  return s.join(frames," > ")
end function

/// @internal
function _gate(image)
  for each row in image.rows
    if s.endsWith(row.file,"miniide_debug_probe.ml") and s.endsWith(row.fn.name,"miniideSnapshotGate") then return row end if
  end for
  return error(7909,"Missing native snapshot symbol. Rebuild with debug information.")
end function

/// @internal
function run(state,output,args)
  image = dw.load(output,state.dir+"/mirror")
  gate = _gate(image)
  target = trace.start(state,output,args,image)
  defer trace.close(target)
  print "MINIIDE_DEBUG_START\tnative-snapshots"
  action = "step"
  focus = 0
  goal = 0
  while true
    event = trace.wait(target,state)
    if event == "stop" then return 1 end if
    if event == "exit" then
      while session.drain(target.job)
      end while
      return target.job.code
    end if
    if event == "start" or event == "worker" then
      if event == "start" then focus = target.tid end if
      trace.resume(target,[gate.pc],false)
      continue
    end if
    if target.pc != gate.pc then trace.resume(target,void,false); continue end if
    file = state.dir+"/snapshot-"+target.tid
    data = json.tryParse(session.read(file))
    fs.delete(file)
    if typeof(data) != "array" or len(data) != 5 then return error(7909,"Missing or invalid local snapshot.") end if
    step = focus == target.tid and (action == "step" or (action == "over" and target.sp >= goal) or (action == "out" and target.sp > goal))
    if step or data[4] then
      stack = _stack(image,target,gate,data)
      result = session.pause(state,void,data[0]+":"+data[1],data[0],data[1],data[2],stack,data[3],step,"Thread "+target.tid+". Native local snapshot.")
      if result == "stop" then return 1 end if
      if result != "skip" then
        action = result
        goal = target.sp
        focus = target.tid
        command = "continue"
        if action != "continue" then command = "step-"+focus end if
        session.write(state.dir+"/probe-control.txt",command)
      end if
    end if
    trace.resume(target,void,false)
  end while
end function
