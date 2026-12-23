#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Simulate a crash, recover an unsaved .ml2 file and reject a stale save.
set -euo pipefail
if [[ ${1:-} != --inside-xvfb ]]; then
  exec xvfb-run -a -s '-screen 0 1440x960x24' bash "$0" --inside-xvfb
fi
cd "$(dirname "$0")/.."
bin="${MINIIDE_OUT:-$PWD/build/linux}"
export GDK_BACKEND=x11 NO_AT_BRIDGE=1 G_DEBUG=fatal-criticals
root=$(mktemp -d)
export MINIIDE_STATE_DIR="$root/state"
src="$root/main.ml2"
printf 'name=Recovery\nentry=main.ml2\noutput=build/example.exe\n' > "$root/Recovery.mlproj"
printf 'compiler=%s/build/mlc_linux_x64\n' "$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")" > "$root/.miniide.cfg"
printf 'int main(dynamic args) { return 0; }\n' > "$src"
cleanup() {
  result=$?
  if [[ -n ${pid:-} ]]; then kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true; fi
  if ((result)); then cat "$root/app.log" "$root/build/miniide.log" "$src" "$root"/state/*/session.json || true; fi
  rm -rf -- "$root"
}
trap cleanup EXIT
start() {
  "$bin/miniide" "$root" >>"$root/app.log" 2>&1 &
  pid=$!
  win=$(timeout 12 xdotool search --sync --onlyvisible --all --pid "$pid" --name MiniIDE | head -1)
  xdotool windowfocus "$win"
  sleep .5
}
await_text() {
  for i in {1..100}; do
    if grep -Fq "$1" "$2" 2>/dev/null; then return; fi
    kill -0 "$pid" || break
    sleep .1
  done
  echo "Missing expected text $1" >&2
  return 1
}
start
xdotool key ctrl+End
xdotool type --delay 50 -- '// restored draft'
sleep .35
for i in {1..60}; do
  if grep -Fq 'restored draft' "$root"/state/*/session.json 2>/dev/null; then break; fi
  sleep .1
done
grep -Fq 'restored draft' "$root"/state/*/session.json
! grep -q 'restored draft' "$src"
kill -KILL "$pid"
wait "$pid" 2>/dev/null || true
pid=
start
xdotool key ctrl+s
await_text '// restored draft' "$src"
printf '\n// external version\n' >> "$src"
cp "$src" "$root/expected"
xdotool key ctrl+End
xdotool type --delay 50 -- ' local change'
xdotool key ctrl+s
sleep .8
cmp "$src" "$root/expected"
kill -0 "$pid"
echo 'GTK draft recovery and save conflict OK'
