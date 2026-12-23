// SPDX-License-Identifier: Apache-2.0
//! The DWARF 2 subset emitted by MiniLang's mlc/debug_info.ml on x64.
package debug.dwarf
import std.fs as fs
import std.bytes as by
import std.string as s
import std.ds.list as lists
import "debug/session.ml" as session

/// @internal
struct Image
  base, low, high, info, lines, frames, rows, functions, entry,
end struct

/// @internal
struct Cursor
  data, pos,
end struct

/// @internal
struct Routine
  pc, limit, name, prologue, size,
end struct

/// @internal
struct Row
  pc, file, line, fn,
end struct

/// @internal
function _check(ok)
  if not ok then return error(7907,"Invalid or unsupported MiniLang x64 debug symbols. Rebuild with --debug-info.") end if
end function

/// @internal
function _string(c)
  start = c.pos
  while c.pos < len(c.data) and c.data[c.pos] != 0
    c.pos = c.pos+1
  end while
  _check(c.pos < len(c.data) and c.pos-start <= 65536)
  c.pos = c.pos+1
  return decode(slice(c.data,start,c.pos-1-start))
end function

/// @internal
function _leb(c, signed)
  value = 0
  shift = 0
  while shift < 49
    _check(c.pos < len(c.data))
    b = c.data[c.pos]
    c.pos = c.pos+1
    value = value | ((b & 127) << shift)
    shift = shift + 7
    if b < 128 then
      if signed and (b & 64) != 0 then value = value - (1 << shift) end if
      return value
    end if
  end while
  return error(7907,"DWARF number exceeds the permitted range.")
end function

/// @internal
function _section(image, data, name, pc, pos, size)
  if name == ".text" then
    image.low = pc
    image.high = pc + size
  else if name == ".debug_line" or name == ".debug_frame" or name == ".debug_info" then
    _check(pos >= 0 and size > 0 and pos + size <= len(data))
    block = slice(data,pos,size)
    if name == ".debug_info" then image.info = block end if
    if name == ".debug_line" then image.lines = block end if
    if name == ".debug_frame" then image.frames = block end if
  end if
end function

/// @internal
function _sections(image, data)
  _check(len(data) > 128)
#if TARGET_OS == "linux"
  _check(by.readU32LE(data,0) == 0x464c457f and by.readU16LE(data,16) == 2 and by.readU16LE(data,18) == 62)
  table = by.readU64LE(data,40)
  count = by.readU16LE(data,60)
  _check(count > 0 and table + count * 64 <= len(data))
  names = by.readU64LE(data,table + by.readU16LE(data,62)*64 + 24)
  for i = 0 to count-1
    h = table + i*64
    name = _string(Cursor(data,names+by.readU32LE(data,h)))
    _section(image,data,name,by.readU64LE(data,h+16),by.readU64LE(data,h+24),by.readU64LE(data,h+32))
  end for
#else
  pe = by.readU32LE(data,60)
  _check(pe+88 < len(data) and by.readU32LE(data,pe) == 17744 and by.readU16LE(data,pe+4) == 0x8664)
  image.base = by.readU64LE(data,pe+48)
  names = by.readU32LE(data,pe+12) + by.readU32LE(data,pe+16)*18
  count = by.readU16LE(data,pe+6)
  table = pe+24+by.readU16LE(data,pe+20)
  _check(count > 0 and table + count*40 <= len(data))
  for i = 0 to count-1
    h = table+i*40
    name = _string(Cursor(slice(data,h,8)+bytes(1,0),0))
    if s.startsWith(name,"/") then name = _string(Cursor(data,names+toNumber(s.substr(name,1,len(name))))) end if
    _section(image,data,name,image.base+by.readU32LE(data,h+12),by.readU32LE(data,h+20),by.readU32LE(data,h+8))
  end for
#endif
  _check(image.high > image.low and len(image.lines) >= 26 and len(image.info) >= 36 and len(image.frames) >= 20)
end function

/// Find the last address not greater than the instruction pointer.
/// @internal
function find(rows, pc)
  lo = -1
  hi = len(rows)
  while lo+1 < hi
    mid = (lo+hi) div 2
    if rows[mid].pc <= pc then lo = mid else hi = mid end if
  end while
  if lo < 0 then return void end if
  return rows[lo]
end function

/// @internal
function _routines(image)
  data = image.info
  _check(by.readU16LE(data,4) == 2 and data[10] == 8 and data[11] == 1)
  c = Cursor(data,12)
  _string(c)
  _string(c)
  c.pos = c.pos + 22
  items = lists.List.new()
  while c.pos < len(data) and data[c.pos] != 0
    _check(data[c.pos] == 2)
    c.pos = c.pos + 1
    name = _string(c)
    _check(c.pos + 23 <= len(data))
    pc = by.readU64LE(data,c.pos+6)
    limit = by.readU64LE(data,c.pos+14)
    c.pos = c.pos+23
    _check(pc >= image.low and limit <= image.high and limit > pc)
    items.add(Routine(pc,limit,name,pc,0))
  end while
  image.functions = items.toArray()
  data = image.frames
  pos = 4+by.readU32LE(data,0)
  while pos+30 <= len(data)
    size = by.readU32LE(data,pos)
    _check(size >= 26 and pos+4+size <= len(data) and data[pos+24] == 4 and data[pos+29] == 14)
    pc = by.readU64LE(data,pos+8)
    fn = find(image.functions,pc)
    if typeof(fn) == "struct" and fn.pc == pc then
      fn.prologue = pc+by.readU32LE(data,pos+25)
      fn.size = _leb(Cursor(data,pos+30),false)
    end if
    pos = pos+size+4
  end while
end function

/// @internal
function _rows(image,root)
  data = image.lines
  _check(by.readU16LE(data,4) == 2 and data[14] == 10)
  head = 10 + by.readU32LE(data,6)
  _check(head+11 <= len(data))
  c = Cursor(data,25)
  files = lists.List.new()
  while c.pos < head and data[c.pos] != 0
    file = session.relative(root,session.slash(_string(c)))
    files.add(file)
    c.pos = c.pos + 3
  end while
  _check(data[head] == 0 and data[head+1] == 9 and data[head+2] == 2)
  pc = by.readU64LE(data,head+3)
  line = 1
  fileId = 1
  c.pos = head+11
  rows = lists.List.new()
  while c.pos < len(data)
    op = data[c.pos]
    c.pos = c.pos + 1
    if op == 0 then break end if
    if op == 2 then pc = pc+_leb(c,false); continue end if
    if op == 3 then line = line+_leb(c,true); continue end if
    if op == 4 then fileId = _leb(c,false); continue end if
    _check(op == 1 and line > 0 and fileId > 0 and fileId <= files.len())
    fn = find(image.functions,pc)
    if typeof(fn) != "struct" or pc >= fn.limit or fn.name == "__ml_entry" then continue end if
    row = Row(pc,files.get(fileId-1),line,fn)
    rows.add(row)
    if fn.name == "main" and image.entry is void then image.entry = row end if
  end while
  image.rows = rows.toArray()
  _check(typeof(image.entry) == "struct")
end function

/// @internal
function load(file, root)
  img = Image(0,0,0,bytes(0),bytes(0),bytes(0),[],[],void)
  _sections(img,fs.readAllBytes(file))
  _routines(img)
  _rows(img,root)
  img.lines = void
  img.info = void
  img.frames = void
  return img
end function
