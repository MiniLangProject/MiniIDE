// SPDX-License-Identifier: Apache-2.0
//! Background origin transfers. The editor supplies the branch and destination it displayed.
import "git/repository.ml" as repository
import "git/remote.ml" as remote
import std.encoding.base64 as b64

function transfer(args)
  if len(args) != 3 then return error(9430,"Expected a project, action and reviewed destination.") end if
  repo = repository.open(args[0])
  shown = decode(b64.fromBase64(args[2]))
  if remote.destination(repo,args[1]) != shown then return error(9430,"The branch or destination changed. Review it again.") end if
  return remote.sync(repo,args[1],shown)
end function

function main(args)
  outcome = try(transfer(args))
  if typeof(outcome) == "error" then print outcome.message; return 1 end if
  print outcome
  return 0
end function
