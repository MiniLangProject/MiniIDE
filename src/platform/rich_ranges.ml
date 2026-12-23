// SPDX-License-Identifier: Apache-2.0
//! Windows x64 Text Object Model adapter for MiniGui RichTextBox.
//! Formatting an independent range avoids moving the caret for every token.
package platform.rich_ranges
import std.bytes as by

/// @internal
extern function document_ole(hwnd as ptr,msg as u32,wp as int,outbuf as bytes) from "user32.dll" symbol "SendMessageW" returns int
/// @internal
extern function DispCallFunc(instance as ptr,offset as u64,convention as u32,returnType as u32,count as u32,types as bytes,arguments as bytes,result as bytes) from "oleaut32.dll" returns i32

/// @internal
struct Batch
  doc, range, frozen, suspended, types, args, values, result, outbuf,
end struct

// TOM.h, ITextDocument, ITextRange and ITextFont vtable positions.
// All used methods return a 32-bit result and take only pointers or LONGs.
const RELEASE = 2
const FREEZE = 18
const UNFREEZE = 19
const UNDO = 22
const RANGE = 24
const GET_FONT = 18
const SET_RANGE = 28
const SET_COLOR = 25
const TOM_SUSPEND = 0xff676985
const TOM_RESUME = 0xff676986

/// @internal
function _call(batch,obj,slot,n,x=0,y=0,z=0)
  if obj == 0 then return false end if
  // Reuse three VARIANTARG slots. Win64 passes each argument in a full
  // register or stack slot. TOM ignores the high DWORD for LONG values.
  if n >= 1 then by.writeU64LE(batch.values,8,x) end if
  if n >= 2 then by.writeU64LE(batch.values,32,y) end if
  if n == 3 then by.writeU64LE(batch.values,56,z) end if
  if DispCallFunc(obj,slot*8,4,3,n,batch.types,batch.args,batch.result) != 0 then return false end if
  return by.readU32LE(batch.result,8) < 2147483648
end function

/// @internal
function beginPaint(hwnd)
  outbuf = bytes(8,0)
  if document_ole(hwnd,0x043C,0,outbuf) == 0 then return void end if
  ole = by.readU64LE(outbuf,0)
  batch = Batch(0,0,false,false,bytes(6,0),bytes(24,0),bytes(72,0),bytes(24,0),outbuf)
  for i = 0 to 2
    batch.types[2*i] = 20 // VT_I8
    batch.values[24*i] = 20
    by.writeU64LE(batch.args,8*i,nativeBytesPtr(batch.values)+24*i)
  end for
  iid = by.fromHex("c097c48cdfa1ce11809800aa0047be5d")
  found = _call(batch,ole,0,2,nativeBytesPtr(iid),nativeBytesPtr(outbuf))
  _call(batch,ole,RELEASE,0)
  if not found then return void end if
  batch.doc = by.readU64LE(outbuf,0)
  if not _call(batch,batch.doc,RANGE,3,0,0,nativeBytesPtr(outbuf)) then
    _call(batch,batch.doc,RELEASE,0)
    return void
  end if
  batch.range = by.readU64LE(outbuf,0)
  batch.suspended = _call(batch,batch.doc,UNDO,2,TOM_SUSPEND,0)
  batch.frozen = _call(batch,batch.doc,FREEZE,1,nativeBytesPtr(outbuf))
  return batch
end function

/// @internal
function paint(batch,start,stop,color)
  if not _call(batch,batch.range,SET_RANGE,2,start,stop) then return false end if
  if not _call(batch,batch.range,GET_FONT,1,nativeBytesPtr(batch.outbuf)) then return false end if
  font = by.readU64LE(batch.outbuf,0)
  ok = _call(batch,font,SET_COLOR,1,color)
  _call(batch,font,RELEASE,0)
  return ok
end function

/// @internal
function finish(batch)
  if batch is void then return end if
  if batch.frozen then _call(batch,batch.doc,UNFREEZE,1,nativeBytesPtr(batch.outbuf)) end if
  if batch.suspended then _call(batch,batch.doc,UNDO,2,TOM_RESUME,0) end if
  _call(batch,batch.range,RELEASE,0)
  _call(batch,batch.doc,RELEASE,0)
end function
