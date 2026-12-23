#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Keep all input on the private X server and save only to the fixture.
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
printf 'name=Editor\nentry=main.ml2\noutput=build/editor.exe\n' > "$root/Editor.mlproj"
printf 'compiler=%s/build/mlc_linux_x64\n' "$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")" > "$root/.miniide.cfg"
printf 'int main(dynamic args) ' > "$src"
"$bin/miniide" "$root" >"$root/app.log" 2>&1 &
pid=$!
cleanup() {
  result=$?
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  if ((result)); then cat "$root/app.log" "$root/build/miniide.log" "$src" || true; fi
  rm -rf -- "$root"
}
trap cleanup EXIT
keys() { xdotool key --delay 55 --clearmodifiers "$@"; sleep .12; }
type_text() { xdotool type --delay 55 -- "$1"; sleep .12; }
saved() {
  for i in {1..100}; do
    if grep -Fqx "$1" "$src"; then return; fi
    kill -0 "$pid" || break
    sleep .1
  done
  echo "Missing editor text: $1" >&2
  return 1
}
win=$(timeout 10 xdotool search --sync --onlyvisible --all --pid "$pid" --name MiniIDE | head -1)
xdotool windowfocus "$win"
keys ctrl+End
type_text 'abc'
keys ctrl+z
if xdotool getwindowname "$win" | grep -q '\*main'; then echo 'Undo did not clear dirty state'; exit 1; fi
keys ctrl+y ctrl+s
saved 'int main(dynamic args) abc'
keys ctrl+z ctrl+s
saved 'int main(dynamic args) '
type_text '{'
keys Return
type_text 'print("ok'
keys Right Right semicolon ctrl+s
saved '    print("ok");'
saved '}'
keys ctrl+alt+f
sleep .5
keys ctrl+s
saved '{'
keys ctrl+backslash
keys ctrl+backslash
keys ctrl+a
type_text 'name = 1'
keys Return
type_text 'name = 2'
keys ctrl+Home ctrl+d
type_text widget
keys Escape ctrl+s
saved 'widget = 1'
saved 'widget = 2'
keys ctrl+Home alt+shift+Down
type_text 'new_'
keys Escape ctrl+s
saved 'new_widget = 1'
saved 'new_widget = 2'
keys ctrl+Home ctrl+slash ctrl+s
saved '// new_widget = 1'
keys ctrl+a
type_text 'alpha'
keys Tab
type_text 'beta'
keys Return Tab
type_text 'next'
keys Return
type_text 'same'
keys ctrl+s
saved 'alpha    beta'
saved '    next'
saved '    same'
keys shift+Tab ctrl+s
saved 'same'
keys ctrl+a Tab ctrl+s
saved '    alpha    beta'
saved '        next'
saved '    same'
keys shift+Tab ctrl+s
saved 'alpha    beta'
saved '    next'
saved 'same'
# The unfinished function has no closing brace or semicolon yet.
keys ctrl+a
type_text 'struct Point { int width; int height; }'
keys Return
type_text 'int read(Point x) {'
keys Delete Return
type_text 'x.'
sleep 1
keys Down Tab ctrl+s
grep -Fq 'x.height' "$src"
keys ctrl+z ctrl+s
grep -Eq 'x\.$' "$src"
keys ctrl+shift+z ctrl+s
grep -Fq 'x.height' "$src"
if grep -E 'CRITICAL|WARNING|\[ERROR\]' "$root/app.log" "$root/build/miniide.log"; then exit 1; fi
echo 'MiniIDE GTK editor tests OK'
