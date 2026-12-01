// SPDX-License-Identifier: Apache-2.0

//! Portable RFC 1950/1951 decoder reused from MiniPixels' Apache-2.0 PNG reader.

package git.deflate

import std.bytes as by

/// Git Deflate decoding error code.
const GIT_DEFLATE_ERR = 9301
/// Maximum canonical Deflate Huffman code length.
const MAX_BITS = 15
/// Lazily initialized fixed Deflate literal/length table.
fixedLiteralCache = void
/// Lazily initialized fixed Deflate distance table.
fixedDistanceCache = void

/// Mutable least-significant-bit-first Deflate reader.
struct BitReader
  /// Compressed input bytes.
  data
  /// Next unread byte offset.
  position
  /// Buffered low-order bits.
  bits
  /// Number of buffered bits.
  bitCount
  /// Whether an invalid read occurred.
  failed
end struct

/// Canonical Deflate Huffman decoding table.
struct Huffman
  /// Number of symbols for each bit length.
  counts
  /// Symbols ordered by bit length and canonical code.
  symbols
  /// Whether the table is valid.
  valid
end struct

/// Creates a consistent Deflate error value.
/// @param message Human-readable decoding failure.
function gitError(message)
  return error(GIT_DEFLATE_ERR, message)
end function

/// Returns whether an exact byte range is available.
/// @param data Byte buffer to inspect.
/// @param offset Starting byte offset.
/// @param size Required byte count.
function hasRange(data, offset, size)
  return typeof(data) == "bytes" and offset >= 0 and size >= 0 and offset + size <= len(data)
end function

/// Divides non-negative integers while retaining an integer result.
/// @param value Dividend.
/// @param divisor Positive divisor.
function integerDivide(value, divisor)
  return (value - (value % divisor)) / divisor
end function

/// Reads bits from a Deflate stream.
/// @param reader Mutable bit reader.
/// @param count Number of low-order bits to consume.
function readBits(reader, count)
  if count == 0 then return 0 end if
  while reader.bitCount < count
    if reader.position >= len(reader.data) then
      reader.failed = true
      return -1
    end if
    reader.bits = reader.bits | (reader.data[reader.position] << reader.bitCount)
    reader.position = reader.position + 1
    reader.bitCount = reader.bitCount + 8
  end while
  mask = (1 << count) - 1
  value = reader.bits & mask
  reader.bits = reader.bits >> count
  reader.bitCount = reader.bitCount - count
  return value
end function

/// Aligns a Deflate reader to the next byte boundary.
/// @param reader Mutable bit reader.
function alignBits(reader)
  reader.bits = 0
  reader.bitCount = 0
end function

/// Builds a canonical Huffman table from symbol bit lengths.
/// @param lengths Bit length for every symbol.
function buildHuffman(lengths)
  counts = array(MAX_BITS + 1, 0)
  symbolCount = len(lengths)
  for symbolValue = 0 to symbolCount - 1
    length = lengths[symbolValue]
    if length < 0 or length > MAX_BITS then return Huffman(counts, [], false) end if
    counts[length] = counts[length] + 1
  end for
  if counts[0] == symbolCount then return Huffman(counts, [], false) end if
  remaining = 1
  for length = 1 to MAX_BITS
    remaining = (remaining << 1) - counts[length]
    if remaining < 0 then return Huffman(counts, [], false) end if
  end for
  offsets = array(MAX_BITS + 1, 0)
  for length = 1 to MAX_BITS - 1
    offsets[length + 1] = offsets[length] + counts[length]
  end for
  symbols = array(symbolCount - counts[0], 0)
  for symbolValue = 0 to symbolCount - 1
    length = lengths[symbolValue]
    if length > 0 then
      symbols[offsets[length]] = symbolValue
      offsets[length] = offsets[length] + 1
    end if
  end for
  return Huffman(counts, symbols, true)
end function

/// Decodes one symbol from a canonical Deflate table.
/// @param reader Mutable bit reader.
/// @param table Canonical decoding table.
function decodeSymbol(reader, table)
  if table.valid == false then return -1 end if
  code = 0
  first = 0
  symbolIndex = 0
  for length = 1 to MAX_BITS
    bit = readBits(reader, 1)
    if bit < 0 then return -1 end if
    code = code | bit
    count = table.counts[length]
    if code < first + count then
      index = symbolIndex + (code - first)
      if index < 0 or index >= len(table.symbols) then return -1 end if
      return table.symbols[index]
    end if
    symbolIndex = symbolIndex + count
    first = (first + count) << 1
    code = code << 1
  end for
  return -1
end function

/// Creates the fixed Deflate literal/length table.
function fixedLiteralTable()
  global fixedLiteralCache
  if fixedLiteralCache is Huffman then return fixedLiteralCache end if
  lengths = array(288, 0)
  for symbolValue = 0 to 143 lengths[symbolValue] = 8 end for
  for symbolValue = 144 to 255 lengths[symbolValue] = 9 end for
  for symbolValue = 256 to 279 lengths[symbolValue] = 7 end for
  for symbolValue = 280 to 287 lengths[symbolValue] = 8 end for
  fixedLiteralCache = buildHuffman(lengths)
  return fixedLiteralCache
end function

/// Creates the fixed Deflate distance table.
function fixedDistanceTable()
  global fixedDistanceCache
  if fixedDistanceCache is Huffman then return fixedDistanceCache end if
  fixedDistanceCache = buildHuffman(array(32, 5))
  return fixedDistanceCache
end function

/// Reads dynamic Deflate Huffman tables.
/// @param reader Mutable bit reader positioned after the block type.
function dynamicTables(reader)
  literalCount = readBits(reader, 5) + 257
  distanceCount = readBits(reader, 5) + 1
  codeCount = readBits(reader, 4) + 4
  if reader.failed then return gitError("git dynamic deflate header truncated") end if
  order = [16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15]
  codeLengths = array(19, 0)
  for index = 0 to codeCount - 1
    codeLengths[order[index]] = readBits(reader, 3)
  end for
  codeTable = buildHuffman(codeLengths)
  if codeTable.valid == false then return gitError("git dynamic code-length table invalid") end if
  total = literalCount + distanceCount
  lengths = array(total, 0)
  offset = 0
  while offset < total
    symbolValue = decodeSymbol(reader, codeTable)
    if symbolValue < 0 then return gitError("git dynamic code lengths truncated") end if
    if symbolValue <= 15 then
      lengths[offset] = symbolValue
      offset = offset + 1
    else
      repeat = 0
      value = 0
      if symbolValue == 16 then
        if offset <= 0 then return gitError("git repeat code has no previous length") end if
        repeat = readBits(reader, 2) + 3
        value = lengths[offset - 1]
      else
        if symbolValue == 17 then
          repeat = readBits(reader, 3) + 3
          value = 0
        else
          if symbolValue != 18 then return gitError("git dynamic repeat code invalid") end if
          repeat = readBits(reader, 7) + 11
          value = 0
        end if
      end if
      if reader.failed or offset + repeat > total then return gitError("git dynamic repeat exceeds table") end if
      for index = 0 to repeat - 1
        lengths[offset] = value
        offset = offset + 1
      end for
    end if
  end while
  literalLengths = array(literalCount, 0)
  distanceLengths = array(distanceCount, 0)
  copyArray(literalLengths, 0, lengths, 0, literalCount)
  copyArray(distanceLengths, 0, lengths, literalCount, distanceCount)
  literalTable = buildHuffman(literalLengths)
  distanceTable = buildHuffman(distanceLengths)
  if literalTable.valid == false or distanceTable.valid == false then return gitError("git dynamic deflate table invalid") end if
  return [literalTable, distanceTable]
end function

/// Returns the RFC 1951 base length for a length symbol.
/// @param index Zero-based length-code index.
function lengthBase(index)
  values = [3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 15, 17, 19, 23, 27, 31, 35, 43, 51, 59, 67, 83, 99, 115, 131, 163, 195, 227, 258]
  return values[index]
end function

/// Returns the RFC 1951 extra-bit count for a length symbol.
/// @param index Zero-based length-code index.
function lengthExtra(index)
  values = [0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 2, 2, 2, 2, 3, 3, 3, 3, 4, 4, 4, 4, 5, 5, 5, 5, 0]
  return values[index]
end function

/// Returns the RFC 1951 base distance for a distance symbol.
/// @param index Zero-based distance-code index.
function distanceBase(index)
  values = [1, 2, 3, 4, 5, 7, 9, 13, 17, 25, 33, 49, 65, 97, 129, 193, 257, 385, 513, 769, 1025, 1537, 2049, 3073, 4097, 6145, 8193, 12289, 16385, 24577]
  return values[index]
end function

/// Returns the RFC 1951 extra-bit count for a distance symbol.
/// @param index Zero-based distance-code index.
function distanceExtra(index)
  values = [0, 0, 0, 0, 1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11, 11, 12, 12, 13, 13]
  return values[index]
end function

/// Computes an Adler-32 checksum over decoded zlib output.
/// @param data Uncompressed byte sequence.
function adler32(data)
  a = 1
  b = 0
  if len(data) > 0 then
    for index = 0 to len(data) - 1
      a = (a + data[index]) % 65521
      b = (b + a) % 65521
    end for
  end if
  return (b << 16) | a
end function

/// Inflate a raw Deflate stream at an arbitrary byte offset.
/// @param data Complete buffer containing the compressed stream.
/// @param offset Start of the raw Deflate stream.
/// @param expectedSize Maximum uncompressed byte count.
function inflateRaw(data, offset, expectedSize)
  if typeof(data) != "bytes" or offset < 0 or offset >= len(data) then return gitError("git deflate stream is missing") end if
  if typeof(expectedSize) != "int" or expectedSize < 0 or expectedSize > 268435456 then return gitError("git inflated size invalid") end if
  output = bytes(expectedSize, 0)
  outputPosition = 0
  reader = BitReader(data, offset, 0, 0, false)
  finalBlock = false
  while finalBlock == false
    finalBlock = readBits(reader, 1) != 0
    blockType = readBits(reader, 2)
    if reader.failed then return gitError("git deflate block header truncated") end if
    if blockType == 0 then
      alignBits(reader)
      if not hasRange(data, reader.position, 4) then return gitError("git stored block truncated") end if
      size = by.readU16LE(data, reader.position)
      inverse = by.readU16LE(data, reader.position + 2)
      reader.position = reader.position + 4
      if (size ^ inverse) != 0xFFFF then return gitError("git stored block length check failed") end if
      if not hasRange(data, reader.position, size) or outputPosition + size > expectedSize then return gitError("git stored block payload invalid") end if
      copyBytes(output, outputPosition, data, reader.position, size)
      outputPosition = outputPosition + size
      reader.position = reader.position + size
    else
      if blockType == 3 then return gitError("git deflate block type is reserved") end if
      literalTable = void
      distanceTable = void
      if blockType == 1 then
        literalTable = fixedLiteralTable()
        distanceTable = fixedDistanceTable()
      else
        tables = dynamicTables(reader)
        if typeof(tables) == "error" then return tables end if
        literalTable = tables[0]
        distanceTable = tables[1]
      end if
      blockDone = false
      while blockDone == false
        symbolValue = decodeSymbol(reader, literalTable)
        if symbolValue < 0 then return gitError("git deflate literal stream invalid") end if
        if symbolValue < 256 then
          if outputPosition >= expectedSize then return gitError("git inflated output exceeds expected size") end if
          output[outputPosition] = symbolValue
          outputPosition = outputPosition + 1
        else
          if symbolValue == 256 then
            blockDone = true
          else
            if symbolValue < 257 or symbolValue > 285 then return gitError("git deflate length symbol invalid") end if
            lengthIndex = symbolValue - 257
            length = lengthBase(lengthIndex) + readBits(reader, lengthExtra(lengthIndex))
            distanceSymbol = decodeSymbol(reader, distanceTable)
            if distanceSymbol < 0 or distanceSymbol > 29 then return gitError("git deflate distance symbol invalid") end if
            distance = distanceBase(distanceSymbol) + readBits(reader, distanceExtra(distanceSymbol))
            if reader.failed or distance <= 0 or distance > outputPosition or outputPosition + length > expectedSize then return gitError("git deflate back-reference invalid") end if
            for index = 0 to length - 1
              output[outputPosition] = output[outputPosition - distance]
              outputPosition = outputPosition + 1
            end for
          end if
        end if
      end while
    end if
  end while
  return [slice(output, 0, outputPosition), reader.position - offset]
end function

/// Decode a complete zlib stream and check its Adler-32 trailer.
/// @param data Complete zlib stream.
/// @param expectedSize Required uncompressed byte count.
function inflateZlib(data, expectedSize)
  decoded = inflateZlibAt(data, 0, expectedSize)
  if typeof(decoded) == "error" then return decoded end if
  if decoded[1] != len(data) then return gitError("git zlib trailing bytes") end if
  return decoded[0]
end function

/// Decode one zlib stream embedded at an offset in a Git pack.
/// @param data Pack bytes.
/// @param offset Start of the zlib header.
/// @param expectedSize Expected decoded byte count.
function inflateZlibAt(data, offset, expectedSize)
  if not hasRange(data, offset, 6) then return gitError("git zlib stream too small") end if
  cmf = data[offset]
  flags = data[offset + 1]
  if (cmf & 15) != 8 or ((cmf << 8) + flags) % 31 != 0 or (flags & 32) != 0 then return gitError("git zlib header invalid") end if
  decoded = inflateRaw(data, offset + 2, expectedSize)
  if typeof(decoded) == "error" then return decoded end if
  if len(decoded[0]) != expectedSize then return gitError("git inflated size mismatch") end if
  trailer = offset + 2 + decoded[1]
  if not hasRange(data, trailer, 4) then return gitError("git zlib trailer offset invalid") end if
  if by.readU32BE(data, trailer) != adler32(decoded[0]) then return gitError("git zlib checksum mismatch") end if
  return [decoded[0], trailer + 4 - offset]
end function

/// Inflate a loose Git object whose decoded size is not known before reading.
/// @param data Complete zlib stream.
/// @param maximum Hard decoded byte limit.
function inflateZlibAuto(data, maximum)
  if typeof(data) != "bytes" or typeof(maximum) != "int" or maximum < 1 then return gitError("git zlib bounds invalid") end if
  capacity = len(data) * 8
  if capacity < 256 then capacity = 256 end if
  if capacity > maximum then capacity = maximum end if
  while true
    if not hasRange(data, 0, 6) then return gitError("git zlib stream too small") end if
    cmf = data[0]
    flags = data[1]
    if (cmf & 15) != 8 or ((cmf << 8) + flags) % 31 != 0 or (flags & 32) != 0 then return gitError("git zlib header invalid") end if
    decoded = try(inflateRaw(data, 2, capacity))
    if typeof(decoded) == "array" then
      trailer = 2 + decoded[1]
      if trailer + 4 != len(data) then return gitError("git zlib trailer offset invalid") end if
      if by.readU32BE(data, trailer) != adler32(decoded[0]) then return gitError("git zlib checksum mismatch") end if
      return decoded[0]
    end if
    if capacity >= maximum then return decoded end if
    capacity = capacity * 2
    if capacity > maximum then capacity = maximum end if
  end while
end function

/// Encode valid zlib using stored Deflate blocks for Git loose objects.
/// @param raw Uncompressed object bytes.
function encodeStored(raw)
  if typeof(raw) != "bytes" then return gitError("git zlib input must be bytes") end if
  blocks = integerDivide(len(raw) + 65534, 65535)
  if len(raw) == 0 then blocks = 1 end if
  output = bytes(2 + len(raw) + blocks * 5 + 4, 0)
  output[0] = 0x78
  output[1] = 0x01
  source = 0
  destination = 2
  while source < len(raw) or destination == 2
    count = len(raw) - source
    if count > 65535 then count = 65535 end if
    is_last = source + count == len(raw)
    if is_last then output[destination] = 1 end if
    by.writeU16LE(output, destination + 1, count)
    by.writeU16LE(output, destination + 3, 65535 - count)
    destination = destination + 5
    if count > 0 then copyBytes(output, destination, raw, source, count) end if
    destination = destination + count
    source = source + count
  end while
  by.writeU32BE(output, destination, adler32(raw))
  return output
end function
