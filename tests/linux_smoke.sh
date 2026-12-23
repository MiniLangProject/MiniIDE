#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Run with xvfb-run so all input is confined to the test X server.
set -euo pipefail
if [[ ${1:-} != --inside-xvfb ]]; then
  exec xvfb-run -a -s '-screen 0 1440x960x24' bash "$0" --inside-xvfb
fi
cd "$(dirname "$0")/.."
bin="$PWD/build/linux"
export GDK_BACKEND=x11 NO_AT_BRIDGE=1 G_DEBUG=fatal-criticals
temp=$(mktemp -d)
root="$temp/Test Project"
log="$root/build/miniide.log"
mkdir -p "$root/src" "$root/tests" "$root/build"
cat > "$root/Smoke.mlproj" <<'EOF'
name=Smoke
type=console
entry=src\main.ml
output=build\smoke.exe
testEntry=tests\main_test.ml
workingDir=.
importPath=src
EOF
printf 'compiler=%s/mlc_win64.py\n' "$(realpath "${MINILANG_ROOT:-../MiniLangCompilerPy}")" > "$root/.miniide.cfg"
printf 'function main(args)\n  print "MiniIDE Linux OK"\n  return 0\nend function\n' > "$root/src/main.ml"
cp "$root/src/main.ml" "$root/tests/main_test.ml"
echo windows > "$root/build/smoke.exe"
"$bin/miniide" "$root" > "$temp/app.log" 2>&1 &
pid=$!
cleanup() {
  result=$?
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  if ((result)); then
    cat "$temp/app.log" "$log" "$root"/build/linux/*.log 2>/dev/null || true
  fi
  rm -rf -- "$temp"
}
trap cleanup EXIT
wait_for() {
  for i in {1..300}; do
    if "$@" >/dev/null 2>&1; then return; fi
    kill -0 "$pid" || break
    sleep .1
  done
  echo "Timed out waiting for $*" >&2
  return 1
}
wait_for grep -F 'IDE ready' "$log"
win=$(xdotool search --onlyvisible --all --pid "$pid" --name MiniIDE | head -1)
xdotool windowfocus "$win"
xdotool key ctrl+End
xdotool type --delay 35 '// saved from GTK'
xdotool key ctrl+s
wait_for grep -F '// saved from GTK' "$root/src/main.ml"
xdotool key F5
wait_for grep -F 'compile exit=0' "$log"
test -x "$root/build/linux/smoke"
xdotool key F6
wait_for grep -F '[build] run exit=0' "$log"
grep -F 'MiniIDE Linux OK' "$root/build/linux/last_run.log"
xdotool key F7
wait_for grep -F 'test-run exit=0' "$log"
grep -F 'MiniIDE Linux OK' "$root/build/linux/last_test_run.log"
grep -qx windows "$root/build/smoke.exe"
xdotool key ctrl+f
wait_for xdotool search --onlyvisible --name 'Find'
dlg=$(xdotool search --onlyvisible --name 'Find' | head -1)
xdotool windowfocus "$dlg" key Escape
wait_for bash -c '! xdotool search --onlyvisible --name Find'
kill -0 "$pid"
if grep -E 'CRITICAL|WARNING|\[ERROR\]' "$temp/app.log" "$log"; then exit 1; fi
echo 'MiniIDE GTK smoke test OK'
