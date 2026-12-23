#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Recover after a crash, reject a stale save and close multiple dirty tabs.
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
printf 'package sample\n' > "$root/other.ml"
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

window() {
  # A previous dialog can disappear while xdotool enumerates top-level windows.
  local matches
  for i in {1..100}; do
    kill -0 "$pid" || break
    if matches=$(xdotool search --onlyvisible --all --pid "$pid" --name "$1" 2>/dev/null) && [[ -n $matches ]]; then
      printf '%s\n' "${matches%%$'\n'*}"
      return 0
    fi
    sleep .1
  done
  echo "Missing dialog $1" >&2
  return 1
}
palette() {
  xdotool windowfocus "$win" sleep .25 key ctrl+shift+p
  xdotool windowfocus "$(window 'Command Palette')" sleep .3 type --delay 35 -- "$1"
  xdotool sleep .25 key Return
}
palette 'File: Close Tab'
xdotool windowfocus "$(window 'Unsaved Changes')" sleep .2 key Escape sleep .35
xdotool getwindowname "$win" | grep -Fq '*main.ml2'
xdotool windowfocus "$win" key ctrl+p
xdotool windowfocus "$(window 'Quick Open File')" sleep .3 type --delay 40 other.ml
xdotool sleep .25 key Return sleep .5
xdotool getwindowname "$win" | grep -Fq 'other.ml'
xdotool windowfocus "$win" key ctrl+End type --delay 50 -- '//second draft'
palette 'Window: Close All Tabs'
xdotool windowfocus "$(window '1 of 2')" sleep .25 key Return
xdotool windowfocus "$(window '2 of 2')" sleep .25 key Escape sleep .35
# A stale save of the first file would have opened an error prompt.
xdotool getwindowname "$win" | grep -Fq '*other.ml'
cmp "$src" "$root/expected"
palette 'Window: Close All Tabs'
dialog=$(window '1 of 2')
xdotool windowmove "$dialog" 0 0 windowfocus "$dialog" sleep .3 mousemove 355 146 click 1
xdotool windowfocus "$(window '2 of 2')" sleep .3 key Return
await_text '//second draft' "$root/other.ml"
cmp "$src" "$root/expected"
sleep .5
if grep -Fq 'local change' "$root"/state/*/session.json; then exit 1; fi
echo 'GTK cancel and mixed save/discard passed'
kill -KILL "$pid"
wait "$pid" 2>/dev/null || true
pid=
start
xdotool getwindowname "$win" | grep -Fq ' - main.ml2'
xdotool key ctrl+End type --delay 35 -- '//to discard'
xdotool key ctrl+p
xdotool windowfocus "$(window 'Quick Open File')" sleep .3 type --delay 40 other.ml
xdotool sleep .25 key Return sleep .5
xdotool windowfocus "$win" key ctrl+End type --delay 35 -- '//keep active'
palette 'Window: Close Other Tabs'
dialog=$(window '^Unsaved Changes$')
xdotool windowmove "$dialog" 0 0 windowfocus "$dialog" sleep .3 mousemove 355 146 click 1 sleep .5
xdotool getwindowname "$win" | grep -Fq '*other.ml'
grep -Fq '//keep active' "$root"/state/*/session.json
if grep -Fq 'to discard' "$root"/state/*/session.json; then exit 1; fi
if grep -Fq 'keep active' "$root/other.ml"; then exit 1; fi
cmp "$src" "$root/expected"
echo 'GTK discarded draft stayed closed and active dirty tab survived Close Other Tabs'

# Closing a Markdown preview must return keyboard input to the source editor.
xdotool windowfocus "$win" key ctrl+s
await_text '//keep active' "$root/other.ml"
readme="$root/build/minidoc/markdown/README.md"
mkdir -p "$(dirname "$readme")"
printf '# Preview\n\nMarkdown only\n' > "$readme"
palette 'MiniDoc: View Project Documentation'
sleep .5
xdotool getwindowname "$win" | grep -Fq 'README.md'
palette 'File: Close Tab'
sleep .5
xdotool getwindowname "$win" | grep -Fq ' - other.ml'
xdotool windowfocus "$win" key ctrl+End type --delay 35 -- ' after preview'
xdotool key ctrl+s
await_text '//keep active after preview' "$root/other.ml"
if grep -Fq 'Markdown only' "$root/other.ml"; then exit 1; fi
printf '# Preview\n\nMarkdown only\n' | cmp - "$readme"
echo 'GTK Markdown close, source editing and save passed'
