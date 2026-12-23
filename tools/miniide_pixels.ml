// SPDX-License-Identifier: Apache-2.0
//! Optional MiniPixels SDK adapter, including the MiniGui asset preview catalog.
import std.fs as fs
import std.bytes as by
import std.json as outputJson
import std.path as paths
import std.process as proc
import std.time as clock
import std.string as s
import std.string_builder as sb
import minipixels.tools.generator as gen
import minipixels.tools.manifest as manifest
import minipixels.tools.fsutil as dirs
import minipixels.tools.json as json
import minipixels.assets.png as png
import minipixels.assets.pack as packs
import minipixels.assets.text as translations
import "platform/child.ml" as child
import "protected_assets.ml" as protectedAssets

function escape(value)
  text = s.replaceAll(value,"&","&amp;")
  text = s.replaceAll(s.replaceAll(text,"<","&lt;"),">","&gt;")
  return s.replaceAll(text,"\"","&quot;")
end function

function field(value)
  return s.replaceAll(s.replaceAll(s.replaceAll(value,"\n"," "),"\r"," "),"\t"," ")
end function

function safeName(name)
  if name == "" or name == "." or name == ".." then return false end if
  for i = 0 to len(name)-1
    if s.contains("/\\:*?\"<>|\n\r\t",name[i]) then return false end if
  end for
  return true
end function

function join(root,rel)
  if rel == "" then return "" end if
  path = root
  for each part in s.split(s.replaceAll(rel,"\\","/"),"/")
    if part == "." then continue end if
    if not safeName(part) then return "" end if
    path = fs.joinPath(path,part)
  end for
  return path
end function

function row(rows,id,kind,path,details)
  rows.appendLine(field(id)+"\t"+field(kind)+"\t"+field(path)+"\t"+field(details))
end function

function frames(rows,asset,image,dir,stem,id,details)
  sheet = gen.objectField(asset,"sheet")
  if sheet is void or typeof(image) != "struct" then return end if
  w = gen.numberField(sheet,"frameWidth",0)
  h = gen.numberField(sheet,"frameHeight",0)
  if w < 1 or h < 1 or w > image.width or h > image.height then return end if
  cols = image.width div w
  count = cols * (image.height div h)
  if count > 256 then count = 256 end if
  for i = 0 to count-1
    pixels = bytes(w*h*4,0)
    for y = 0 to h-1
      offset = ((i div cols * h + y)*image.width + (i % cols)*w)*4
      for j = 0 to w*4-1
        pixels[y*w*4+j] = image.pixels[offset+j]
      end for
    end for
    number = "00" + i
    name = stem + "-frame-" + s.substr(number,len(number)-3,3) + ".png"
    path = fs.joinPath(dir,name)
    saved = try(png.saveRgba(path,w,h,pixels))
    if saved == true then row(rows,id+"frame "+i,"frame",path,details) end if
  end for
end function

function packed(rows,asset,pack,slot,dir,id,kind,details)
  stem = id+"-packed"
  if pack.storedSizes[slot] > 67108864 or pack.sizes[slot] > 67108864 then return end if
  if kind == "image" or kind == "procedural" then
    image = try(packs.loadPngAt(pack,slot))
    if typeof(image) != "struct" then return end if
    path = fs.joinPath(dir,stem+".png")
    if png.saveRgba(path,image.width,image.height,image.pixels) then
      row(rows,id+" / packed",kind,path,details)
      frames(rows,asset,image,dir,stem,id+" / packed ",details)
    end if
  else
    data = try(packs.getBytesAt(pack,slot))
    if typeof(data) != "bytes" then return end if
    if kind == "text" and len(data) >= 8 and slice(data,0,4) == bytes("MPT1") then
      // Bound the SDK decoder's initial map allocation before reading an untrusted pack.
      count = by.readU32LE(data,4)
      if count > 100000 or count > (len(data)-8) div 7 then return end if
      decoded = translations.decodeCatalog(data,"")
      path = fs.joinPath(dir,stem+".json")
      if fs.writeAllText(path,outputJson.stringify(decoded.values)) then row(rows,id+" / packed",kind,path,details) end if
      return
    end if
    ext = s.toLowerAscii(paths.extension(gen.stringField(asset,"path","")))
    if not s.contains("|.wav|.mp3|.ogg|.mp4|.txt|.json|.csv|","|"+ext+"|") then ext = ".bin" end if
    path = fs.joinPath(dir,stem+ext)
    if fs.writeAllBytes(path,data) then row(rows,id+" / packed",kind,path,details) end if
  end if
end function

function reportDetail(report,id)
  for each key in ["container","embedded","runtime"]
    for each item in gen.arrayField(report,key)
      if gen.stringField(item,"id","") == id then
        return "stored " + gen.numberField(item,"storedBytes",0) + " bytes, codec " + gen.stringField(item,"codec","none")
      end if
    end for
  end for
  return ""
end function

function catalog(file,dest)
  root = paths.directoryName(file)
  build = fs.joinPath(root,"build")
  dir = fs.joinPath(dest,"previews")
  if not dirs.ensureDir(dir) then return error(7904,"Cannot prepare preview directory.") end if
  doc = json.parse(fs.readAllText(file))
  assets = gen.arrayField(doc,"assets")
  report = void
  reportFile = fs.joinPath(build,"asset-report.json")
  if fs.isFile(reportFile) then report = try(json.parse(fs.readAllText(reportFile))) end if
  packFile = fs.joinPath(build,"assets.mpx")
  pack = void
  if fs.isFile(packFile) then
    opened = try(packs.open(packFile))
    if typeof(opened) == "struct" then pack = opened end if
  end if
  title = gen.stringField(doc,"name","MiniPixels") + " - Asset Catalog"
  md = sb.StringBuilder.new()
  rows = sb.StringBuilder.new()
  html = sb.StringBuilder.new()
  md.appendLine("# " + field(title))
  md.appendLine("")
  md.appendLine("Assets: " + len(assets))
  if typeof(pack) == "struct" then md.appendLine("MPX1 (" + pack.count + " entries)") end if
  md.appendLine("")
  md.appendLine("| ID | Type | Source | Details |")
  md.appendLine("| --- | --- | --- | --- |")
  html.appendLine("<!doctype html><meta charset=utf-8><title>"+escape(title)+"</title><style>body{background:#191d24;color:#eee;font:16px system-ui;margin:32px}main{display:grid;grid-template-columns:repeat(auto-fill,minmax(280px,1fr));gap:18px}article{padding:18px;background:#282f39}img,video,audio{max-width:100%;max-height:250px;image-rendering:pixelated}pre{white-space:pre-wrap;overflow-wrap:anywhere}</style><h1>"+escape(title)+"</h1><main>")
  for each asset in assets
    id = gen.stringField(asset,"id","")
    if not safeName(id) then return error(7905,"Invalid asset ID.") end if
    kind = gen.stringField(asset,"type","image")
    rel = gen.stringField(asset,"path","")
    path = join(root,rel)
    if kind == "procedural" then
      w = gen.assetWidth(asset)
      h = gen.assetHeight(asset)
      if w < 1 or h < 1 or w > 4096 or h > 4096 then return error(7906,"Invalid image dimensions.") end if
      path = fs.joinPath(dir,id+".png")
      png.saveRgba(path,w,h,gen.renderProceduralPixels(asset))
    end if
    details = reportDetail(report,id)
    slot = packs.find(pack,id)
    if slot >= 0 then details = details + " MPX1 offset " + pack.offsets[slot] end if
    row(rows,id,kind,path,details)
    md.appendLine("| " + id + " | " + field(kind) + " | " + field(rel) + " | " + field(details) + " |")
    html.appendLine("<article><h2>"+escape(id)+"</h2><p>"+escape(kind)+" "+escape(details)+"</p>")
    if path != "" and fs.isFile(path) then
      link = s.replaceAll(path,"\\","/")
      if not s.startsWith(link,"/") then link = "/"+link end if
      uri = "file://" + escape(s.replaceAll(link,"#","%23"))
      if kind == "image" or kind == "procedural" then
        html.appendLine("<img src=\""+uri+"\" alt=\""+escape(id)+"\">")
        if gen.hasSheet(asset) then
          image = try(png.load(path))
          frames(rows,asset,image,dir,id,id+" / ",details)
        end if
      else if kind == "audio" or kind == "video" then
        html.appendLine("<"+kind+" controls preload=\"none\" src=\""+uri+"\"></"+kind+">")
      else if kind == "text" or kind == "data" or kind == "constants" then
        if fs.fileSize(path) < 4194304 then
          excerpt = try(fs.readAllText(path))
          if typeof(excerpt) == "string" then html.appendLine("<pre>"+escape(s.substr(excerpt,0,3000))+"</pre>") end if
        end if
      end if
    else
      html.appendLine("<p>Source unavailable</p>")
    end if
    if slot >= 0 then
      result = try(packed(rows,asset,pack,slot,dir,id,kind,details))
      if typeof(result) == "error" then row(rows,id+" / packed","error","",result.message) end if
    end if
    html.appendLine("</article>")
  end for
  if typeof(pack) == "struct" then packs.close(pack) end if
  html.appendLine("</main>")
  fs.writeAllText(fs.joinPath(dest,"Catalog.md"),md.toString())
  fs.writeAllText(fs.joinPath(dest,"Catalog.tsv"),rows.toString())
  fs.writeAllText(fs.joinPath(dest,"index.html"),html.toString())
  print "Generated " + dest
  return 0
end function

function execute(root,exe,args)
  job = child.start(root,exe,args,true)
  while true
    text = child.read(job)
    if text != "" then print text end if
    if child.status(job) >= 0 and text == "" then break end if
    if text == "" then clock.sleep(15) end if
  end while
  code = child.status(job)
  child.close(job)
  return code
end function

function run(args)
  if len(args) < 2 then return 2 end if
  action = args[0]
  file = args[1]
  if action == "catalog" then return catalog(file,args[2]) end if
  m = manifest.load(file)
  manifest.printReport(m)
  if not manifest.isValid(m) then return 1 end if
  doc = json.parse(fs.readAllText(file))
  protection = json.get(doc,"assetProtection")
  if typeof(protection) != "void" then
    if protection.kind != "object" then return error(7907,"assetProtection must be an object.") end if
    enabled = json.get(protection,"enabled")
    if typeof(enabled) != "void" and enabled.kind != "bool" then return error(7907,"assetProtection.enabled must be a boolean.") end if
    signing = json.get(protection,"signingKey")
    if typeof(signing) != "void" and signing.kind != "string" then return error(7907,"assetProtection.signingKey must be a path.") end if
  end if
  if action == "validate" then return 0 end if
  for each asset in gen.arrayField(doc,"assets")
    if gen.stringField(asset,"type","") == "constants" then return error(7908,"Compiled constants require native SDK support.") end if
  end for
  generated = void
  if json.asBool(json.get(protection,"enabled"),false) then
    generated = protectedAssets.generate(doc,m,gen.defaultOutDir(file),protection)
  else
    generated = gen.generate(file,"")
  end if
  gen.printResult(generated)
  if not generated.ok then return 1 end if
  if action == "pack" or action == "generate" then return 0 end if
  if len(args) < 4 or not safeName(m.name) then return 2 end if
  compiler = args[2]
  sdk = args[3]
  build = fs.joinPath(m.root,"build")
  output = fs.joinPath(build,m.name)
#if TARGET_OS == "linux"
  options = ["--target","linux-x64"]
  libraries = ["libminipixels_audio.so","libminipixels_gpu.so"]
#else
  output = output+".exe"
  options = ["--subsystem","windows"]
  libraries = ["minipixels_audio.dll"]
#endif
  for each lib in libraries
    source = fs.joinPath(paths.directoryName(proc.executablePath()),lib)
    if fs.isFile(source) then fs.copyFile(source,fs.joinPath(build,lib),true) end if
  end for
  if len(args) > 4 and args[4] == "debug" then options = options + ["--debug-info"] end if
  includes = ["-I",fs.joinPath(sdk,"src"),"-I",paths.directoryName(paths.directoryName(compiler)),"-I",fs.joinPath(build,"generated")]
  rc = execute(m.root,compiler,[join(m.root,m.main),output]+includes+options)
  if rc == 0 and action == "run" then return execute(m.root,output,[]) end if
  return rc
end function

function main(args)
  rc = try(run(args))
  if typeof(rc) == "error" then print rc.message; return 1 end if
  return rc
end function
