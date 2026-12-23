#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Exercise semantic rename across dialects with real MiniGui controls and a private X server.
set -euo pipefail
if [[ ${1:-} != --inside-xvfb ]]; then
  exec xvfb-run -a -s '-screen 0 1450x960x24' bash "$0" --inside-xvfb
fi
cd "$(dirname "$0")/.."
bin="${MINIIDE_OUT:-$PWD/build/linux}"
temp=$(mktemp -d)
export GDK_BACKEND=x11 NO_AT_BRIDGE=1 G_DEBUG=fatal-criticals MINIIDE_STATE_DIR="$temp/state"
root="$temp/Mixed Project"
mkdir -p "$root"
printf 'name=Rename\nentry=app.ml2\n' > "$root/Rename.mlproj"
printf 'compiler=%s/build/mlc_linux_x64\n' "$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")" > "$root/.miniide.cfg"
printf 'package util\nfunction answer()\n  return 42\nend function\n' > "$root/util.ml"
printf 'import "util.ml" as util;\nint main(dynamic args) { return util.answer(); }\n' > "$root/app.ml2"
printf 'package other\nfunction answer()\n  return "answer"\nend function\n' > "$root/other.ml"
printf '%s\n' '{"codeBehind":"util.ml","windows":[{"events":{"load":"answer"},"properties":{"text":"answer"}}]}' > "$root/reference.mson"
"$bin/miniide" "$root" > "$temp/log" 2>&1 &
pid=$!
cleanup() {
  result=$?
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  if ((result)); then
    cat "$temp/log" "$root/build/miniide.log" "$root"/*.ml* 2>/dev/null || true
  fi
  rm -rf -- "$temp"
}
trap cleanup EXIT
window() { timeout 12s xdotool search --onlyvisible --all --sync --pid "$pid" --name "$1" | head -1; }
win=$(window MiniIDE)
preview() {
  xdotool windowfocus "$win" sleep .35 key --delay 85 ctrl+Home Down End ctrl+Left F2
  dlg=$(window 'Rename Symbol')
  xdotool windowmove "$dlg" 0 0 windowfocus "$dlg" sleep .3
  xdotool type --delay 55 -- "$1"
  xdotool key Return
  sleep .55
}
preview discarded
xdotool key Escape
sleep .35
xdotool windowfocus "$win" key ctrl+shift+s
sleep .35
grep -Fq 'util.answer()' "$root/app.ml2"
grep -Fq 'function answer()' "$root/util.ml"
preview finalAnswer
xdotool mousemove 550 500 click 1
for i in {1..100}; do
  if ! xdotool search --onlyvisible --name 'Rename Symbol' >/dev/null; then break; fi
  sleep .1
done
if xdotool search --onlyvisible --name 'Rename Symbol' >/dev/null; then exit 1; fi
grep -Fq 'util.answer()' "$root/app.ml2"
grep -Fq 'function answer()' "$root/util.ml"
xdotool windowfocus "$win" sleep .25 key ctrl+shift+s
for i in {1..80}; do
  if grep -Fq 'function finalAnswer()' "$root/util.ml" && grep -Fq 'util.finalAnswer()' "$root/app.ml2"; then break; fi
  sleep .1
done
grep -Fq 'function finalAnswer()' "$root/util.ml"
grep -Fq 'util.finalAnswer()' "$root/app.ml2"
grep -Fq 'function answer()' "$root/other.ml"
grep -Fq '"load":"finalAnswer"' "$root/reference.mson"
grep -Fq '"text":"answer"' "$root/reference.mson"
kill -0 "$pid"
echo 'GTK refactoring preview, cancellation and staged project rename OK'
