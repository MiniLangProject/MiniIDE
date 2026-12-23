#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Keep all input on a disposable X display.
set -euo pipefail
if [[ ${1:-} != --inside-xvfb ]]; then
  exec xvfb-run -a -s '-screen 0 1440x960x24' bash "$0" --inside-xvfb "$@"
fi
cd "$(dirname "$0")/.."
bin="${MINIIDE_OUT:-$PWD/build/linux}"
export GDK_BACKEND=x11 NO_AT_BRIDGE=1 G_DEBUG=fatal-criticals
root=$(mktemp -d)
export MINIIDE_STATE_DIR="$root/state"
printf 'name=Inspector\nentry=main.ml2\noutput=build/d.exe\n' > "$root/Test.mlproj"
printf 'compiler=%s/build/mlc_linux_x64\n' "$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")" > "$root/.miniide.cfg"
cat > "$root/main.ml2" <<'ML'
int main(dynamic args) {
    dynamic items = [10, 20];
    print(items[1]);
    return 0;
}
ML
"$bin/miniide" "$root" >"$root/app.log" 2>&1 &
pid=$!
cleanup() {
  result=$?
  if [[ -d "$root/build/miniide-debug" ]]; then printf stop > "$root/build/miniide-debug/control.txt"; fi
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  if ((result)); then tail -n 20 "$root/app.log" "$root/build/miniide.log" "$root/build/last_debug.log" "$root"/state/*/debug.json || true; fi
  rm -rf -- "$root"
}
trap cleanup EXIT
window() { timeout 12 xdotool search --onlyvisible --sync --all --pid "$pid" --name "$1" | head -1; }
key() { xdotool key --clearmodifiers --delay 70 "$@"; sleep .3; }
await_text() {
  for i in {1..360}; do
    if grep -Fq "$1" "$2" 2>/dev/null; then return; fi
    kill -0 "$pid" || break
    sleep .1
  done
  echo "Timed out waiting for $1 in $2" >&2
  return 1
}
win=$(window MiniIDE)
xdotool windowfocus "$win"
key ctrl+Home Down Down
key ctrl+shift+F9
dlg=$(window 'Conditional Breakpoint')
xdotool windowfocus "$dlg" type --delay 50 -- 'items[1] == 20'
key Return
grep -q 'main.ml2:3' "$root"/state/*/debug.json
xdotool windowfocus "$win"
log="$root/build/last_debug.log"
if [[ ${2:-} == --native-locals ]]; then
  key ctrl+shift+p
  dlg=$(window 'Command Palette')
  xdotool windowfocus "$dlg" sleep .3 type --delay 42 -- 'Debug: Start Native with Locals'
  key Return
  await_text $'MINIIDE_DEBUG_START\tnative-snapshots' "$log"
else
  key ctrl+F6
fi
await_text MINIIDE_DEBUG_BREAK "$log"
sleep .7
key ctrl+F5
await_text $'MINIIDE_DEBUG_BREAK\t2\tmain.ml2\t3' "$log"
sleep .7
key shift+F9
dlg=$(window 'Debug Inspector')
xdotool windowfocus "$dlg" type --delay 50 -- 'items[0] + items[1]'
key Return
await_text '"30"' "$root/build/miniide-debug/inspection.json"
key Escape
xdotool windowfocus "$win"
key F11
await_text $'MINIIDE_DEBUG_BREAK\t3\tmain.ml2\t4' "$log"
sleep .7
key ctrl+F5
await_text $'MINIIDE_DEBUG_EXIT\t0' "$log"
kill -0 "$pid"
echo "GTK conditions, live watches and step over OK (${2:-probe})"
