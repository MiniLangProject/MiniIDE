# Copyright 2026 Nils Kopal
# SPDX-License-Identifier: Apache-2.0

"""Generate a local MiniPixels asset catalog for MiniIDE.

The MiniPixels project driver remains the authority for validation and packing.
This viewer only reads the manifest and optional generated asset report.
"""

from __future__ import annotations

import argparse
import html
import json
import struct
import zlib
from pathlib import Path


def pack_index(path: Path) -> tuple[str, dict[str, tuple[int, int, int, int]]]:
    """Read and bounds-check the clear MPX1 index without loading payloads."""
    if not path.is_file():
        return "pack missing", {}
    size = path.stat().st_size
    with path.open("rb") as stream:
        header = stream.read(8)
        if header.startswith(b"MPX3"):
            return f"protected MPX3 ({size:,} bytes; encrypted index)", {}
        if len(header) != 8 or header[:4] != b"MPX1":
            return "unsupported or corrupt pack", {}
        count = struct.unpack_from("<I", header, 4)[0]
        if count > 100_000:
            return "invalid MPX1 asset count", {}
        entries = {}
        for _ in range(count):
            name_size_raw = stream.read(2)
            if len(name_size_raw) != 2:
                return "truncated MPX1 index", {}
            name_size = struct.unpack("<H", name_size_raw)[0]
            if not name_size or name_size > 4096:
                return "invalid MPX1 asset name", {}
            record = stream.read(name_size + 10)
            if len(record) != name_size + 10:
                return "truncated MPX1 index", {}
            try:
                name = record[:name_size].decode("utf-8")
            except UnicodeDecodeError:
                return "invalid MPX1 asset name", {}
            if name in entries:
                return "duplicate MPX1 asset name", {}
            kind, codec = record[name_size : name_size + 2]
            if codec not in (0, 1, 2, 3):
                return "unsupported MPX1 codec", {}
            offset, stored = struct.unpack_from("<II", record, name_size + 2)
            if offset + stored > size:
                return "invalid MPX1 payload range", {}
            entries[name] = (offset, stored, kind, codec)
        index_end = stream.tell()
        if any(offset < index_end for offset, _, _, _ in entries.values()):
            return "MPX1 payload overlaps the index", {}
        return f"MPX1 ({len(entries)} entries, {size:,} bytes)", entries


def decode_lz4_block(data: bytes, expected: int) -> bytes:
    result = bytearray()
    position = 0
    while position < len(data):
        token = data[position]
        position += 1
        literal = token >> 4
        if literal == 15:
            while True:
                if position >= len(data):
                    raise ValueError("truncated LZ4 literal length")
                extra = data[position]
                position += 1
                literal += extra
                if extra != 255:
                    break
        if position + literal > len(data) or len(result) + literal > expected:
            raise ValueError("invalid LZ4 literal")
        result.extend(data[position : position + literal])
        position += literal
        if position == len(data):
            break
        if position + 2 > len(data):
            raise ValueError("truncated LZ4 offset")
        distance = int.from_bytes(data[position : position + 2], "little")
        position += 2
        if distance == 0 or distance > len(result):
            raise ValueError("invalid LZ4 offset")
        match = (token & 15) + 4
        if (token & 15) == 15:
            while True:
                if position >= len(data):
                    raise ValueError("truncated LZ4 match length")
                extra = data[position]
                position += 1
                match += extra
                if extra != 255:
                    break
        if len(result) + match > expected:
            raise ValueError("invalid LZ4 match")
        for _ in range(match):
            result.append(result[-distance])
    if len(result) != expected:
        raise ValueError("LZ4 logical size mismatch")
    return bytes(result)


def packed_payload(pack: Path, entry: tuple[int, int, int, int], maximum: int = 64 * 1024 * 1024) -> bytes:
    offset, stored, _, codec = entry
    if stored > maximum:
        raise ValueError("stored asset exceeds preview limit")
    with pack.open("rb") as stream:
        stream.seek(offset)
        payload = stream.read(stored)
    if len(payload) != stored:
        raise ValueError("pack payload is truncated")
    if codec == 0:
        return payload
    magics = {1: b"MPC1", 2: b"MPR1", 3: b"MPL1"}
    if len(payload) < 8 or payload[:4] != magics[codec]:
        raise ValueError("compressed payload header is invalid")
    expected = struct.unpack_from("<I", payload, 4)[0]
    if expected > maximum:
        raise ValueError("logical asset exceeds preview limit")
    body = payload[8:]
    if codec == 1:
        decompressor = zlib.decompressobj()
        decoded = decompressor.decompress(body, expected + 1)
        if len(decoded) > expected or decompressor.unconsumed_tail:
            raise ValueError("Deflate payload exceeds logical size")
        decoded += decompressor.flush(max(1, expected + 1 - len(decoded)))
        if not decompressor.eof or decompressor.unused_data or len(decoded) > expected:
            raise ValueError("invalid Deflate payload")
    elif codec == 2:
        result = bytearray()
        position = 0
        while position < len(body):
            control = body[position]
            position += 1
            count = (control & 127) + (3 if control & 128 else 1)
            if len(result) + count > expected:
                raise ValueError("invalid RLE length")
            if control & 128:
                if position >= len(body):
                    raise ValueError("truncated RLE run")
                result.extend(bytes([body[position]]) * count)
                position += 1
            else:
                if position + count > len(body):
                    raise ValueError("truncated RLE literal")
                result.extend(body[position : position + count])
                position += count
        decoded = bytes(result)
    else:
        decoded = decode_lz4_block(body, expected)
    if len(decoded) != expected:
        raise ValueError("logical asset size mismatch")
    return decoded


def write_packed_preview(payload: bytes, kind: str, suffix: str, output: Path) -> Path | None:
    output.parent.mkdir(parents=True, exist_ok=True)
    if payload[:4] == b"MRI1" and kind in ("image", "procedural"):
        if len(payload) < 12:
            raise ValueError("prepared image is truncated")
        width, height = struct.unpack_from("<II", payload, 4)
        if width < 1 or height < 1 or width * height > 16_777_216 or len(payload) != 12 + width * height * 4:
            raise ValueError("prepared image dimensions are invalid")
        from PIL import Image
        output = output.with_suffix(".png")
        Image.frombytes("RGBA", (width, height), payload[12:]).save(output)
    elif kind == "text" and payload[:4] == b"MPT1":
        count = struct.unpack_from("<I", payload, 4)[0]
        position = 8
        values = {}
        for _ in range(count):
            if position + 6 > len(payload):
                raise ValueError("packed text catalog is truncated")
            key_size, value_size = struct.unpack_from("<HI", payload, position)
            position += 6
            if position + key_size + value_size > len(payload):
                raise ValueError("packed text catalog entry is truncated")
            key = payload[position : position + key_size].decode("utf-8")
            position += key_size
            values[key] = payload[position : position + value_size].decode("utf-8")
            position += value_size
        if position != len(payload):
            raise ValueError("packed text catalog has trailing bytes")
        output = output.with_suffix(".json")
        output.write_text(json.dumps(values, ensure_ascii=False, indent=2), encoding="utf-8")
    elif kind in ("data", "file", "audio", "video"):
        output = output.with_suffix(suffix if suffix else ".bin")
        output.write_bytes(payload)
    else:
        return None
    return output


def procedural_png(asset: dict, output: Path) -> Path:
    """Render the current MiniPixels checker, tiles, player and blank forms."""
    width = max(1, min(2048, int(asset.get("width", 16))))
    height = max(1, min(2048, int(asset.get("height", 16))))

    def color(value: object, default: list[int]) -> tuple[int, int, int, int]:
        parts = list(value) if isinstance(value, list) else default
        parts = (parts + [255, 255, 255, 255])[:4]
        return tuple(max(0, min(255, int(part))) for part in parts)

    primary = color(asset.get("color"), [255, 128, 0, 255])
    secondary = color(asset.get("secondary"), [40, 40, 50, 255])
    kind = asset.get("kind", "checker")
    rows = []
    for y in range(height):
        row = bytearray(b"\0")
        for x in range(width):
            if kind == "player":
                if x in (0, width - 1) or y in (0, height - 1):
                    pixel = (0, 0, 0, 0)
                elif y < height // 3:
                    pixel = (255, 232, 170, 255)
                else:
                    pixel = primary if x < width // 2 else secondary
            elif kind == "tiles":
                pixel = primary if (x // max(1, width // 4) + y // max(1, height // 4)) % 2 == 0 else secondary
            elif kind == "checker":
                pixel = primary if (x // 4 + y // 4) % 2 == 0 else secondary
            elif kind == "blank":
                pixel = (0, 0, 0, 0)
            else:
                pixel = primary
            row.extend(pixel)
        rows.append(row)

    def chunk(tag: bytes, payload: bytes) -> bytes:
        return struct.pack(">I", len(payload)) + tag + payload + struct.pack(">I", zlib.crc32(tag + payload) & 0xFFFFFFFF)

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_bytes(
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 6, 0, 0, 0))
        + chunk(b"IDAT", zlib.compress(b"".join(rows), level=9))
        + chunk(b"IEND", b"")
    )
    return output


def sprite_frames(source: Path, sheet: dict, output_dir: Path, asset_id: str) -> list[tuple[int, Path]]:
    """Export bounded sheet-frame previews using MiniPixels' Pillow dependency."""
    try:
        from PIL import Image
    except ImportError:
        return []
    try:
        frame_width = int(sheet.get("frameWidth", 0))
        frame_height = int(sheet.get("frameHeight", 0))
        spacing = int(sheet.get("spacing", 0))
        margin = int(sheet.get("margin", 0))
        if min(frame_width, frame_height) <= 0 or min(spacing, margin) < 0:
            return []
        safe_id = "".join(c if c.isalnum() or c in "-_" else "_" for c in asset_id)
        output_dir.mkdir(parents=True, exist_ok=True)
        frames = []
        with Image.open(source) as image:
            image = image.convert("RGBA")
            columns = max(0, (image.width - 2 * margin + spacing) // (frame_width + spacing))
            rows = max(0, (image.height - 2 * margin + spacing) // (frame_height + spacing))
            for index in range(min(columns * rows, 128)):
                left = margin + (index % columns) * (frame_width + spacing)
                top = margin + (index // columns) * (frame_height + spacing)
                path = output_dir / f"{safe_id}-frame-{index:03d}.png"
                image.crop((left, top, left + frame_width, top + frame_height)).save(path)
                frames.append((index, path))
        return frames
    except (OSError, ValueError, TypeError):
        return []


def build_catalog(manifest: Path, output_dir: Path) -> tuple[Path, Path]:
    manifest = manifest.resolve()
    output_dir = output_dir.resolve()
    data = json.loads(manifest.read_text(encoding="utf-8"))
    if not isinstance(data, dict) or not isinstance(data.get("assets", []), list):
        raise ValueError("MiniPixels manifest needs an assets array")
    output_dir.mkdir(parents=True, exist_ok=True)
    report_path = manifest.parent / "build" / "asset-report.json"
    pack_path = manifest.parent / "build" / "assets.mpx"
    pack_status, packed_entries = pack_index(pack_path)
    report = {}
    if report_path.is_file():
        try:
            report = json.loads(report_path.read_text(encoding="utf-8"))
        except (ValueError, OSError):
            pass
    entries = {}
    if isinstance(report, dict):
        for section in ("container", "embedded", "runtime"):
            for entry in report.get(section, []):
                if isinstance(entry, dict) and isinstance(entry.get("id"), str):
                    entries[entry["id"]] = entry

    title = str(data.get("name") or manifest.parent.name)
    md = [f"# {title} — MiniPixels Catalog", "", f"Manifest: `{manifest}`", f"Pack: `{pack_path}` — {pack_status}", "", f"Assets: {len(data['assets'])}", "", "| ID | Type | Source | Details |", "| --- | --- | --- | --- |"]
    cards = []
    native_rows = []
    for asset in data["assets"]:
        if not isinstance(asset, dict):
            continue
        aid = str(asset.get("id", "(unnamed)"))
        kind = str(asset.get("type", "image"))
        raw_path = asset.get("path")
        source = (manifest.parent / raw_path).resolve() if isinstance(raw_path, str) and raw_path else None
        detail = []
        sheet = asset.get("sheet")
        if isinstance(sheet, dict):
            detail.append(f"frames {sheet.get('frameWidth', '?')}×{sheet.get('frameHeight', '?')}")
        if asset.get("preload"):
            detail.append(f"preload {asset['preload']}")
        if asset.get("stream"):
            detail.append("stream")
        if asset.get("compression"):
            detail.append(f"compression {asset['compression']}")
        packed = entries.get(aid)
        if packed:
            stored_size = packed.get("storedBytes", packed.get("bytes"))
            if isinstance(stored_size, int):
                detail.append(f"stored {stored_size:,} bytes")
            if packed.get("codec"):
                detail.append(f"codec {packed['codec']}")
            if packed.get("deduplicated"):
                detail.append("shared payload")
        if aid in packed_entries:
            offset, stored, _, codec = packed_entries[aid]
            detail.append(f"MPX1 verified at offset {offset}, {stored:,} stored bytes")
            detail.append(f"pack codec {('none', 'deflate', 'rle', 'lz4')[codec]}")
        elif packed and packed.get("id") == aid and pack_status.startswith("protected MPX3"):
            detail.append("protected pack index encrypted; build report available")
        elif packed and packed.get("id") == aid and not pack_status.startswith("protected MPX3"):
            detail.append("not found in MPX1 index")
        if source and source.is_file():
            detail.append(f"source {source.stat().st_size:,} bytes")
        elif source:
            detail.append("missing source")
        detail_text = ", ".join(detail)
        source_text = str(raw_path or "generated")
        md.append(f"| `{aid}` | {kind} | `{source_text}` | {detail_text} |")
        visual = ""
        if kind == "procedural" and not source:
            try:
                safe_id = "".join(c if c.isalnum() or c in "-_" else "_" for c in aid)
                source = procedural_png(asset, output_dir / "previews" / f"{safe_id}.png")
            except (TypeError, ValueError, OSError):
                source = None
        def native_field(value: object) -> str:
            return str(value).replace("\t", " ").replace("\r", " ").replace("\n", " ")
        native_rows.append("\t".join(native_field(value) for value in (aid, kind, source or "", detail_text)))
        if source and source.is_file() and isinstance(sheet, dict) and kind == "image":
            for frame_index, frame_path in sprite_frames(source, sheet, output_dir / "previews", aid):
                frame_id = f"{aid} / frame {frame_index}"
                frame_detail = f"{sheet.get('frameWidth')}×{sheet.get('frameHeight')} frame {frame_index}; {detail_text}"
                native_rows.append("\t".join(native_field(value) for value in (frame_id, "frame", frame_path, frame_detail)))
        if aid in packed_entries:
            safe_id = "".join(c if c.isalnum() or c in "-_" else "_" for c in aid)
            suffix = source.suffix.lower() if source else ".bin"
            if kind == "audio" and isinstance(packed, dict) and packed.get("transform") == "wav-to-mp3":
                suffix = ".mp3"
            try:
                payload = packed_payload(pack_path, packed_entries[aid])
                packed_preview = write_packed_preview(payload, kind, suffix, output_dir / "previews" / f"{safe_id}-packed")
                if packed_preview is not None:
                    packed_detail = f"Decoded from MPX1 at offset {packed_entries[aid][0]}; {len(payload):,} logical bytes"
                    native_rows.append("\t".join(native_field(value) for value in (aid + " / packed", kind, packed_preview, packed_detail)))
                    if isinstance(sheet, dict) and kind == "image":
                        for frame_index, frame_path in sprite_frames(packed_preview, sheet, output_dir / "previews", aid + "-packed"):
                            native_rows.append("\t".join(native_field(value) for value in (
                                f"{aid} / packed frame {frame_index}", "frame", frame_path, packed_detail
                            )))
            except (OSError, ValueError, UnicodeError, ImportError, struct.error) as exc:
                native_rows.append("\t".join(native_field(value) for value in (
                    aid + " / packed", "error", "", f"Packed preview unavailable: {exc}"
                )))
        if source and source.is_file():
            uri = html.escape(source.as_uri(), quote=True)
            suffix = source.suffix.lower()
            if kind in ("image", "procedural") and suffix in (".png", ".jpg", ".jpeg", ".gif", ".webp"):
                visual = f'<a href="{uri}"><img loading="lazy" src="{uri}" alt="{html.escape(aid, quote=True)}"></a>'
            elif kind == "audio":
                visual = f'<audio controls preload="none" src="{uri}"></audio>'
            elif kind == "video":
                visual = f'<video controls preload="none" src="{uri}"></video>'
            elif kind in ("text", "data", "constants") or suffix in (".txt", ".json", ".csv", ".md"):
                excerpt = source.read_text(encoding="utf-8", errors="replace")[:3000]
                visual = f'<pre>{html.escape(excerpt)}</pre><a href="{uri}">Open source</a>'
            else:
                visual = f'<a href="{uri}">Open source</a>'
        elif kind == "procedural":
            visual = '<span class="placeholder">Generated during packing</span>'
        else:
            visual = '<span class="missing">Source missing</span>'
        cards.append(f'<article>{visual}<h2>{html.escape(aid)}</h2><p>{html.escape(kind)} · {html.escape(source_text)}</p><small>{html.escape(detail_text)}</small></article>')

    md.append("")
    md.append(f"Visual preview: `{output_dir / 'index.html'}`")
    if report:
        md.extend(["", "## Build report", "", f"`{report_path}`"])
        totals = report.get("totals", {}) if isinstance(report, dict) else {}
        if isinstance(totals, dict):
            md.append("")
            md.append(f"Source: {totals.get('sourceBytes', 0):,} bytes · stored: {totals.get('containerBytes', 0):,} bytes")
    markdown_path = output_dir / "Catalog.md"
    html_path = output_dir / "index.html"
    (output_dir / "Catalog.tsv").write_text("\n".join(native_rows) + "\n", encoding="utf-8")
    markdown_path.write_text("\n".join(md) + "\n", encoding="utf-8")
    html_path.write_text(
        "<!doctype html><html lang=\"en\"><meta charset=\"utf-8\"><meta name=\"viewport\" content=\"width=device-width, initial-scale=1\">"
        f"<title>{html.escape(title)} — MiniPixels Catalog</title>"
        "<style>body{font:16px system-ui;background:#171b26;color:#e8eaf0;margin:2rem}h1{font-size:1.6rem}"
        ".grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(230px,1fr));gap:1rem}article{background:#252b3a;border:1px solid #394258;border-radius:12px;padding:1rem;overflow:hidden}"
        "article img,article video{width:100%;height:180px;object-fit:contain;background:#11151f;image-rendering:pixelated}article audio{width:100%;height:180px}"
        "article h2{font-size:1rem;margin:.75rem 0 .25rem}article pre{height:180px;overflow:auto;white-space:pre-wrap;overflow-wrap:anywhere;background:#11151f;padding:.5rem}p,small{color:#b8c2d6;overflow-wrap:anywhere}a{color:#9bc6ff}.placeholder,.missing{display:block;height:180px;align-content:center;text-align:center;color:#aab}</style>"
        f"<h1>{html.escape(title)} — MiniPixels Catalog</h1><p>{len(data['assets'])} assets · {html.escape(str(manifest))}</p><div class=\"grid\">"
        + "".join(cards) + "</div></html>", encoding="utf-8"
    )
    return markdown_path, html_path


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("manifest", type=Path)
    parser.add_argument("output_dir", type=Path)
    args = parser.parse_args()
    md, page = build_catalog(args.manifest, args.output_dir)
    print(md)
    print(page)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
