#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Rename a disposable project through the focused tree while an editor is dirty.
set -euo pipefail
if [[ ${1:-} != --inside-xvfb ]]; then
  exec xvfb-run -a -s '-screen 0 1440x960x24' bash "$0" --inside-xvfb
fi
cd "$(dirname "$0")/.."
bin="${MINIIDE_OUT:-$PWD/build/linux}"
tmp=$(mktemp -d)
export GDK_BACKEND=x11 NO_AT_BRIDGE=1 G_DEBUG=fatal-criticals MINIIDE_STATE_DIR="$tmp/state"
old="$tmp/Before"
dest="$tmp/After Rename"
mkdir -p "$old/src"
printf '# keep\r\nname=Before\r\nentry=src/main.ml\r\noutput=build/Before.exe\r\ncustom=remain\r\n' > "$old/Before.mlproj"
printf 'function main(args)\n  print 123\nend function\n' > "$old/src/main.ml"
"$bin/miniide" "$old" >"$tmp/app.log" 2>&1 &
pid=$!
cleanup() {
  result=$?
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  if ((result)); then cat "$tmp/app.log" "$tmp"/*/build/miniide.log "$tmp"/*/*.mlproj "$tmp"/*/src/main.ml "$tmp"/state/*/session.json "$tmp"/state/*/tree.json || true; fi
  rm -rf -- "$tmp"
}
trap cleanup EXIT
window() { timeout 10 xdotool search --sync --onlyvisible --all --pid "$pid" --name "$1" | head -1; }
win=$(window MiniIDE)
xdotool windowmove "$win" 0 0 windowfocus "$win" sleep .45 key ctrl+End type --delay 35 -- '// draft'
xdotool sleep .25 mousemove 79 92 click 1 key Home KP_Add sleep .3 key F2
dlg=$(window 'Rename Project Root')
xdotool windowfocus "$dlg" sleep .25 key ctrl+a type --delay 45 'After Rename'
xdotool sleep .2 key Return sleep .7
[[ ! -e $old && -f "$dest/After Rename.mlproj" ]]
grep -q 'name=After Rename' "$dest/After Rename.mlproj"
grep -q 'output=build/After Rename.exe' "$dest/After Rename.mlproj"
grep -q 'custom=remain' "$dest/After Rename.mlproj"
if grep -q 'draft' "$dest/src/main.ml"; then exit 1; fi
xdotool getwindowname "$win" | grep -Fq 'After Rename - *main.ml'
grep -Fq 'After Rename/src/main.ml' "$tmp"/state/*/session.json
grep -Fq 'After Rename' "$tmp"/state/*/tree.json
xdotool windowfocus "$win" key ctrl+s sleep .5
grep -q '// draft' "$dest/src/main.ml"
if grep -E 'CRITICAL|WARNING|\[ERROR\]' "$tmp/app.log" "$dest/build/miniide.log"; then exit 1; fi
# A second rename can move just the folder without changing the configured name.
xdotool windowfocus "$win" mousemove 79 92 click 1 key Home sleep .2 key F2
dlg=$(window 'Rename Project Root')
xdotool windowmove "$dlg" 0 0 windowfocus "$dlg" sleep .25 key ctrl+a type --delay 35 'FolderOnly'
xdotool sleep .2 mousemove 488 74 click 1 sleep .25 key End Return sleep .25 mousemove 310 160 click 1 sleep .7
[[ ! -e $dest && -f "$tmp/FolderOnly/After Rename.mlproj" ]]
grep -q 'name=After Rename' "$tmp/FolderOnly/After Rename.mlproj"
grep -q '// draft' "$tmp/FolderOnly/src/main.ml"
echo 'GTK project root rename, folder-only mode, tree and dirty editor OK'
