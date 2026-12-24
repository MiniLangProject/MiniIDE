// SPDX-License-Identifier: Apache-2.0
//! Single-reader mailboxes under the per-user session directory.
package ai.channel

import std.fs as fs
import std.json as json

/// @internal
function put(path, fields)
  temp = path + ".tmp"
  data = json.stringify(fields)
  fs.writeAllText(temp, data)
  fs.moveFile(temp, path, false)
  return true
end function

/// @internal
function take(path)
  if not fs.exists(path) then return end if
  raw = try(fs.readAllText(path))
  if typeof(raw) != "string" then return end if
  removed = try(fs.delete(path))
  if typeof(removed) == "error" then return end if
  return json.parse(raw)
end function
