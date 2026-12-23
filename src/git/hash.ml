// SPDX-License-Identifier: Apache-2.0

//! Git object identity using Windows CNG for the SHA-1 and SHA-256 primitives.

package git.hash

import std.bytes as by
import std.crypto as crypto

#if TARGET_OS == "linux"
/// @internal
extern function ide_git_sha1(input as ptr, length as int, output as ptr) from "$ORIGIN/libminiide.so" returns bool
#else
/// Open a Windows cryptographic hash provider.
/// @internal
extern function BCryptOpenAlgorithmProvider(result as bytes, algorithm as wstr, implementation as ptr, flags as u32) from "bcrypt.dll" returns i32
/// Hash one byte sequence with a CNG provider.
/// @internal
extern function BCryptHash(handle as ptr, secret as ptr, secretLength as u32, input as ptr, inputLength as u32, output as ptr, outputLength as u32) from "bcrypt.dll" returns i32
/// Close a Windows cryptographic hash provider.
/// @internal
extern function BCryptCloseAlgorithmProvider(handle as ptr, flags as u32) from "bcrypt.dll" returns i32
#endif

/// Hash error code.
const HASH_ERR = 9401

/// Return SHA-1 bytes for traditional Git repositories.
/// @param input Bytes to hash.
function sha1(input)
  if typeof(input) != "bytes" then return error(HASH_ERR, "Git SHA-1 input must be bytes") end if
#if TARGET_OS == "linux"
  output = bytes(20, 0)
  if not ide_git_sha1(nativeBytesPtr(input), len(input), nativeBytesPtr(output)) then return error(HASH_ERR, "Git SHA-1 failed") end if
  return output
#else
  handleBytes = bytes(8, 0)
  if BCryptOpenAlgorithmProvider(handleBytes, "SHA1", 0, 0) != 0 then return error(HASH_ERR, "Could not open SHA-1 provider") end if
  handle = 0
  for i = 0 to 7 handle = handle | (handleBytes[i] << (8 * i)) end for
  output = bytes(20, 0)
  status = BCryptHash(handle, 0, 0, nativeBytesPtr(input), len(input), nativeBytesPtr(output), 20)
  BCryptCloseAlgorithmProvider(handle, 0)
  if status != 0 then return error(HASH_ERR, "Git SHA-1 failed") end if
  return output
#endif
end function

/// Return the object digest selected by this repository.
/// @param input Canonical object bytes.
/// @param algorithm SHA-1 or SHA-256.
function digest(input, algorithm)
  if algorithm == "sha1" then return sha1(input) end if
  if algorithm == "sha256" then return crypto.sha256(input) end if
  return error(HASH_ERR, "Unsupported Git object format")
end function

/// Hash a Git object header and payload and return its hex object ID.
/// @param kind Git object type.
/// @param payload Uncompressed object body.
/// @param algorithm SHA-1 or SHA-256.
function objectId(kind, payload, algorithm)
  if typeof(kind) != "string" or typeof(payload) != "bytes" then return error(HASH_ERR, "Invalid Git object") end if
  header = bytes(kind + " " + len(payload) + "\0")
  canonical = bytes(len(header) + len(payload), 0)
  copyBytes(canonical, 0, header, 0, len(header))
  if len(payload) > 0 then copyBytes(canonical, len(header), payload, 0, len(payload)) end if
  result = digest(canonical, algorithm)
  if typeof(result) == "error" then return result end if
  return by.toHex(result)
end function
