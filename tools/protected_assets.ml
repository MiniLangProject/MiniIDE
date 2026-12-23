// SPDX-License-Identifier: Apache-2.0
//! MPX3 v6 writer using MiniPixels payload encoders and MiniLang platform crypto.
package protected_assets

import std.bytes as by
import std.crypto as crypto
import std.crypto.aes_gcm as aes
import std.crypto.ecdsa_p256 as p256
import std.encoding.base64 as b64
import std.fs as fs
import std.path as paths
import std.process as proc
import std.string as s
import std.string_builder as sb
import minipixels.tools.generator as gen
import minipixels.tools.fsutil as dirs
import minipixels.assets.pack as packs

struct Block
  id, kind, codec, size, nonce, body, auth,
end struct

function signingKey(root,options)
  pem = try(proc.environment("MINIPIXELS_ASSET_SIGNING_KEY"))
  if typeof(pem) == "string" and pem != "" then
    pem = s.replaceAll(pem,"\\n","\n")
  else
    path = try(proc.environment("MINIPIXELS_ASSET_SIGNING_KEY_FILE"))
    if typeof(path) != "string" or path == "" then
      path = gen.stringField(options,"signingKey",".minipixels/asset-signing-key.pem")
      if not paths.isAbsolute(path) then path = fs.joinPath(root,path) end if
    end if
    if not fs.isFile(path) or fs.fileSize(path) > 4096 then
      return error(7930,"Set MINIPIXELS_ASSET_SIGNING_KEY_FILE to a MiniPixels P-256 signing key.")
    end if
    pem = fs.readAllText(path)
  end if
  begin = "-----BEGIN PRIVATE KEY-----"
  finish = "-----END PRIVATE KEY-----"
  pem = s.trim(pem)
  if not s.startsWith(pem,begin) or not s.endsWith(pem,finish) then return error(7930,"Expected a PKCS#8 private key.") end if
  der = b64.fromBase64(s.substr(pem,len(begin),len(pem)-len(begin)-len(finish)))
  // MiniPixels security init emits one precise PKCS#8 layout with an uncompressed public point.
  prefix = by.fromHex("308187020100301306072a8648ce3d020106082a8648ce3d030107046d306b0201010420")
  if typeof(der) != "bytes" then return error(7930,"Invalid signing key encoding.") end if
  if len(der) != 138 or slice(der,0,36) != prefix or slice(der,68,6) != by.fromHex("a14403420004") then
    crypto.secureZero(der)
    return error(7930,"Expected a MiniPixels P-256 PKCS#8 key including its public point.")
  end if
  keys = [slice(der,36,32),slice(der,74,64)]
  crypto.secureZero(der)
  return keys
end function

// Authenticated 256 KiB chunks keep the MiniPixels media backend seekable.
function streamBlock(id,kind,data,key,nonce)
  stride = packs.STREAM_CHUNK_SIZE
  count = (len(data)+stride-1) div stride
  body = bytes(24+len(data)+16*count,0)
  auth = bytes(16+32*count,0)
  copyBytes(body,0,bytes("MPS1"),0,4)
  by.writeU32LE(body,4,stride)
  by.writeU64LE(body,8,len(data))
  by.writeU32LE(body,16,count)
  aad = bytes(28,0)
  copyBytes(aad,0,body,0,4)
  copyBytes(aad,4,nonce,0,12)
  by.writeU64LE(aad,16,len(data))
  i = 0
  while i < count
    start = i*stride
    n = len(data)-start
    if n > stride then n = stride end if
    iv = by.copy(nonce)
    by.writeU32LE(iv,4,by.readU32LE(nonce,4) ^ i)
    by.writeU32LE(aad,24,i)
    sealed = aes.encrypt(key,iv,slice(data,start,n),aad,16)
    dest = 24+start+16*i
    copyBytes(body,dest,sealed.tag,0,16)
    copyBytes(body,dest+16,sealed.ciphertext,0,n)
    copyBytes(auth,16+i*32,crypto.sha256(sealed.ciphertext),0,32)
    i = i+1
  end while
  return Block(id,kind,packs.CODEC_STREAM,len(data),nonce,body,auth)
end function

function sealAsset(asset,root,profile,key)
  id = gen.identifierBytes(gen.stringField(asset,"id",""))
  if len(id) == 0 or len(id) > 65535 then return error(7931,"Invalid asset ID.") end if
  kind = gen.assetKind(asset)
  data = gen.assetPayload(asset,root)
  nonce = crypto.secureRandom(12)
  if kind == 2 or kind == 6 then return streamBlock(id,kind,data,key,nonce) end if
  compression = gen.stringField(asset,"compression",profile)
  if kind == 1 and compression != "none" then compression = "fast" end if
  encoded = gen.compactPayload(data,compression)
  sealed = aes.encrypt(key,nonce,encoded.data,bytes(0),16)
  auth = by.concat(sealed.tag,crypto.sha256(sealed.ciphertext))
  return Block(id,kind,encoded.codec,len(data),nonce,sealed.ciphertext,auth)
end function

function assemble(doc,root,key,keys,identity)
  loading = gen.objectField(doc,"assetLoading")
  profile = "auto"
  if loading is void == false then profile = gen.stringField(loading,"compression","auto") end if
  blocks = []
  indexSize = 8
  dataSize = 0
  for each asset in gen.sortedAssets(doc)
    block = sealAsset(asset,root,profile,key)
    indexSize = indexSize+40+len(block.id)+len(block.auth)
    dataSize = dataSize+len(block.body)
    if indexSize > packs.MAX_INDEX_SIZE or dataSize+indexSize > 2147483500 then return error(7931,"Protected pack exceeds the in-memory writer limit.") end if
    blocks = blocks + [block]
  end for
  offset = 144+indexSize
  output = bytes(offset+dataSize,0)
  index = bytes(indexSize,0)
  copyBytes(index,0,bytes("MPI3"),0,4)
  by.writeU32LE(index,4,len(blocks))
  pos = 8
  for each block in blocks
    by.writeU16LE(index,pos,len(block.id))
    copyBytes(index,pos+2,block.id,0,len(block.id))
    pos = pos+2+len(block.id)
    index[pos] = block.kind
    index[pos+1] = block.codec
    by.writeU64LE(index,pos+2,offset)
    by.writeU64LE(index,pos+10,block.size)
    by.writeU64LE(index,pos+18,len(block.body))
    copyBytes(index,pos+26,block.nonce,0,12)
    copyBytes(index,pos+38,block.auth,0,len(block.auth))
    pos = pos+38+len(block.auth)
    if len(block.body) > 0 then copyBytes(output,offset,block.body,0,len(block.body)) end if
    offset = offset+len(block.body)
  end for
  header = bytes(64,0)
  copyBytes(header,0,bytes("MPX3"),0,4)
  header[4] = 6
  header[6] = 1
  header[7] = 1
  header[8] = 64
  by.writeU64LE(header,12,indexSize)
  by.writeU64LE(header,20,indexSize)
  by.writeU64LE(header,28,offset)
  iv = crypto.secureRandom(12)
  copyBytes(header,36,iv,0,12)
  copyBytes(header,48,identity,0,8)
  signed = by.concat(header,aes.seal(key,iv,index,header,16))
  signature = p256.sign(keys[0],keys[1],signed)
  if not p256.verify(keys[1],signed,signature) then return error(7932,"Signing key does not match the public point.") end if
  copyBytes(output,0,signed,0,len(signed))
  copyBytes(output,len(signed),signature,0,64)
  return output
end function

function securityModule(key,publicKey,identity)
  code = sb.StringBuilder.new()
  code.appendLine("package generated.asset_security")
  code.appendLine("import std.bytes as by")
  code.appendLine("function publicKey()")
  code.appendLine("  return by.fromHex(\""+by.toHex(publicKey)+"\")")
  code.appendLine("end function")
  code.appendLine("function keyId()")
  code.appendLine("  return by.fromHex(\""+by.toHex(identity)+"\")")
  code.appendLine("end function")
  code.appendLine("function aesKey()")
  code.appendLine("  key = bytes(32,0)")
  mask = crypto.secureRandom(32)
  code.appendLine("  mask = by.fromHex(\""+by.toHex(mask)+"\")")
  for i = 0 to 31
    code.appendLine("  key["+i+"] = mask["+i+"] ^ "+(key[i] ^ mask[i]))
  end for
  crypto.secureZero(mask)
  code.appendLine("  return key")
  code.appendLine("end function")
  return code.toString()
end function

// Keep the generated loader, its per-build key and its pack together on failed updates.
function publish(files,suffix)
  done = []
  for each file in files
    src = file[0]+suffix
    path = file[0]
    saved = path+suffix+".old"
    exists = fs.isFile(path)
    if exists then
      moved = try(fs.moveFile(path,saved,false))
      if moved != true then break end if
    end if
    done = [[path,saved,exists]]+done
    moved = try(fs.moveFile(src,path,false))
    if moved != true then break end if
    if len(done) == len(files) then
      for each old in done
        if old[2] then ignored = try(fs.delete(old[1])) end if
      end for
      return true
    end if
  end for
  for each item in done
    if item[2] then
      restored = try(fs.moveFile(item[1],item[0],true))
      if restored != true then print "Backup retained: "+item[1] end if
    else if not fs.exists(item[0]+suffix) then
      ignored = try(fs.delete(item[0]))
    end if
  end for
  return error(7933,"Could not update protected assets. Close running applications and retry.")
end function

function stage(files,suffix,key,publicKey,identity)
  for each file in files
    if not fs.writeAllBytes(file[0]+suffix,file[1]) then return error(7933,"Cannot stage protected assets.") end if
  end for
  pack = packs.openProtected(files[0][0]+suffix,by.copy(key),publicKey,identity)
  packs.close(pack)
  return publish(files,suffix)
end function

function build(doc,m,target,key,keys)
  result = gen.result(target)
  path = fs.joinPath(fs.joinPath(m.root,"build"),"assets.mpx")
  code = gen.assetsModule(doc,path,result)
  if not result.ok then return result end if
  if not s.contains(code,"mp.openAssetPack(packPath)") or not s.contains(code,"import minipixels as mp") then
    return error(7933,"Unsupported MiniPixels generator version.")
  end if
  code = s.replaceAll(code,"import minipixels as mp","import minipixels as mp\nimport generated.asset_security as security")
  code = s.replaceAll(code,"mp.openAssetPack(packPath)","mp.openProtectedAssetPack(packPath,security.aesKey(),security.publicKey(),security.keyId())")
  identity = slice(crypto.sha256(keys[1]),0,8)
  content = assemble(doc,m.root,key,keys,identity)
  files = [[path,content],[fs.joinPath(target,"asset_security.ml"),bytes(securityModule(key,keys[1],identity))],[fs.joinPath(target,"assets.ml"),bytes(code)]]
  if m.levelPath != "" then
    levels = gen.levelsModule(m,result)
    if not result.ok then return result end if
    files = files+[[fs.joinPath(target,"levels.ml"),bytes(levels)]]
  end if
  if not dirs.ensureDir(target) then return error(7933,"Cannot create generated directory.") end if
  suffix = ".stage-"+by.toHex(crypto.secureRandom(12))
  published = try(stage(files,suffix,key,keys[1],identity))
  if typeof(published) == "error" then
    for each file in files
      if fs.isFile(file[0]+suffix) then ignored = try(fs.delete(file[0]+suffix)) end if
    end for
    return published
  end if
  print "MPX3 v6 signed and verified."
  return result
end function

function generate(doc,m,target,options)
  key = crypto.secureRandom(32)
  keys = try(signingKey(m.root,options))
  if typeof(keys) == "error" then crypto.secureZero(key); return keys end if
  generated = try(build(doc,m,target,key,keys))
  crypto.secureZero(keys[0])
  crypto.secureZero(key)
  return generated
end function
