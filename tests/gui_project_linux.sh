#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Run only against an isolated copy of the wizard output from gui_project_test.
set -euo pipefail
if [[ ${1:-} != --inside-xvfb ]]; then
  exec xvfb-run -a -s '-screen 0 1440x960x24' bash "$0" --inside-xvfb "$1"
fi
cd "$(dirname "$0")/.."
bin="${MINIIDE_OUT:-$PWD/build/linux}"
export GDK_BACKEND=x11 NO_AT_BRIDGE=1 G_DEBUG=fatal-criticals
root=$(mktemp -d)
export MINIIDE_STATE_DIR="$root/state"
cp "$2/FormDemo.mlproj" "$2/form.mson" "$2/form.ml2" "$root/"
printf 'compiler=%s/build/mlc_linux_x64\n' "$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")" > "$root/.miniide.cfg"
sed -i '/gui.Control.setText/a\    print("Hello from the handler");' "$root/form.ml2"
log="$root/build/miniide.log"
"$bin/miniide" "$root" > "$root/app.log" 2>&1 &
pid=$!
cleanup() {
  result=$?
  if [[ -n ${child:-} ]]; then kill "$child" 2>/dev/null || true; fi
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  if ((result)); then tail -n 25 "$root/app.log" "$log" "$root/build"/*.log "$root/build/linux"/*.log || true; fi
  rm -rf -- "$root"
}
trap cleanup EXIT
await_text() {
  for i in {1..600}; do
    if grep -Fq "$1" "$2" 2>/dev/null; then return; fi
    if grep -Fq "[ERROR]" "$log" 2>/dev/null; then break; fi
    kill -0 "$pid" || break
    sleep .1
  done
  echo "Timed out waiting for $1 in $2" >&2
  return 1
}
await_text 'IDE ready' "$log"
win=$(timeout 10 xdotool search --onlyvisible --sync --all --pid "$pid" --name 'MiniIDE.*form.ml2' | head -1)
xdotool windowfocus "$win" key F5
await_text 'generate-compile exit=0' "$log"
await_text '[build] compile exit=0' "$log"
test -x "$root/build/linux/FormDemo"
test -s "$root/build/linux/libminigui_gtk.so"
xdotool key F6
app=$(timeout 12 xdotool search --onlyvisible --sync --name '^FormDemo$' | head -1)
child=$(xdotool getwindowpid "$app")
xdotool windowfocus "$app" sleep .4 mousemove --window "$app" 70 40 click 1
await_text 'Hello from the handler' "$root/build/linux/last_run.log"
if grep -Fq 'generate-compile-run' "$log"; then echo 'Unnecessary recompile after F5'; exit 1; fi
echo 'MiniGui project GTK build, launch and .ml2 click handler OK'
