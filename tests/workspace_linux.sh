#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Exercise workspace tools with real MiniGui controls and a private X server.
set -euo pipefail
if [[ ${1:-} != --inside-xvfb ]]; then
  exec xvfb-run -a -s '-screen 0 1450x960x24' bash "$0" --inside-xvfb
fi
cd "$(dirname "$0")/.."
bin="${MINIIDE_OUT:-$PWD/build/linux}"
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
export GDK_BACKEND=x11 NO_AT_BRIDGE=1 G_DEBUG=fatal-criticals MINIIDE_STATE_DIR="$temp/state"
root="$temp/Mixed Project"
mkdir -p "$root"
printf 'name=Rename\nentry=app.ml2\n' > "$root/Rename.mlproj"
printf 'compiler=%s/build/mlc_linux_x64\n' "$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")" > "$root/.miniide.cfg"
printf 'int main(dynamic args) { return 42; }\n' > "$root/app.ml2"
printf 'package util\n' > "$root/util.ml"
"$bin/git_workbench_test" "$root" fixture
printf 'int main(dynamic args) { return 43; }\n' > "$root/app.ml2"
"$bin/miniide" "$root" > "$temp/log" 2>&1 &
pid=$!
cleanup() {
  result=$?
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  if ((result)); then
    cat "$temp"/state/*/workspace.json "$temp/log" "$root/build/miniide.log" "$root"/*.ml* 2>/dev/null || true
  fi
  rm -rf -- "$temp"
}
trap cleanup EXIT
# GTK destroys the previous picker while mapping the next one. During this
# transition xdotool can see a disappearing window and abort with BadWindow.
window() {
  local matches
  for _ in {1..120}; do
    kill -0 "$pid" 2>/dev/null || break
    if matches=$(xdotool search --onlyvisible --all --pid "$pid" --name "$1" 2>/dev/null) && [[ -n $matches ]]; then
      printf '%s\n' "${matches%%$'\n'*}"
      return 0
    fi
    sleep .1
  done
  echo "Missing MiniIDE window $1" >&2
  return 1
}
win=$(window MiniIDE)
palette() {
  xdotool windowfocus "$win" sleep .35 key ctrl+shift+p
  local picker
  picker=$(window 'Command Palette')
  xdotool windowfocus "$picker" sleep .3
  xdotool type --delay 42 -- "$1"
  xdotool sleep .32 key Return
}
palette 'Visual Diff'
dlg=$(window 'Visual diff')
xdotool windowmove "$dlg" 0 0 windowfocus "$dlg" sleep .3 mousemove 535 359 click 1 sleep .32 mousemove 764 612 click 1 sleep .6
grep -q 'return 43' "$root/app.ml2"
xdotool windowfocus "$win" key ctrl+s sleep .5
grep -q 'return 42' "$root/app.ml2"
echo 'Visual Git diff passed'
xdotool windowmove "$win" 0 0 windowsize "$win" 1280 860 sleep .45 key ctrl+backslash sleep .42 key ctrl+p
dlg=$(window 'Quick Open File')
xdotool windowfocus "$dlg" sleep .3 type --delay 53 util.ml
xdotool sleep .2 key Return sleep .55
xdotool windowfocus "$win" mousemove 550 195 click 1 key ctrl+End type --delay 60 '//left'
xdotool sleep .42 mousemove 1050 200 click 1 key ctrl+End type --delay 60 '//right{}'
xdotool sleep .38 key ctrl+s sleep .5
grep -q '//right{}' "$root/app.ml2"
if grep -q '//left' "$root/util.ml"; then exit 1; fi
xdotool key ctrl+z sleep .38 key ctrl+s sleep .5
if grep -q '//right' "$root/app.ml2"; then exit 1; fi
xdotool key ctrl+y sleep .38 key ctrl+s sleep .5
grep -q '//right{}' "$root/app.ml2"
xdotool key ctrl+shift+s sleep .5
grep -q '//left' "$root/util.ml"
echo 'Editable split passed'
palette 'Toggle Minimap'
sleep .45
grep -q '0,0,1' "$temp"/state/*/workspace.json
palette 'Workspace Layout'
dlg=$(window 'Workspace layout')
xdotool windowmove "$dlg" 0 0 windowfocus "$dlg" sleep .33 mousemove 466 37 click 1 key Down Return sleep .25 mousemove 284 316 click 1 sleep .45
grep -q '1,0,1' "$temp"/state/*/workspace.json
echo 'Workspace layout passed'
palette 'Keyboard Shortcuts'
dlg=$(window 'Keyboard shortcuts')
xdotool windowfocus "$dlg" sleep .25 key Return
dlg=$(window 'Ctrl\+Shift\+B')
xdotool windowfocus "$dlg" sleep .3 key --delay 100 Down Down Return sleep .45
grep -q '1761' "$temp"/state/*/workspace.json
xdotool windowfocus "$win" key ctrl+shift+b sleep .45
grep -q '1,0,0' "$temp"/state/*/workspace.json
echo 'Custom shortcut passed'
palette 'Panel: Terminal'
sleep .45
xdotool type --delay 36 'echo $$ > terminal.pid'
xdotool key Return
for i in {1..50}; do [[ -s "$root/terminal.pid" ]] && break; sleep .1; done
shell_pid=$(cat "$root/terminal.pid")
[[ "$shell_pid" =~ ^[1-9][0-9]*$ ]]
kill -0 "$shell_pid"
xdotool mousemove 1223 818 click 1 sleep .5
if kill -0 "$shell_pid" 2>/dev/null; then echo "Shell remained active after Stop" >&2; exit 1; fi
echo 'Terminal passed'
# Start away from the small center grips to cover the full divider edges.
xdotool windowfocus "$win" mousemove 964 190 mousedown 1 sleep .25 mousemove 243 190 sleep .28 mouseup 1 sleep .42
grep -q '0,0,0,2,0' "$temp"/state/*/workspace.json
xdotool mousemove 850 640 mousedown 1 sleep .25 mousemove 850 296 sleep .28 mouseup 1 sleep .42
grep -q '0,1,0,2,2' "$temp"/state/*/workspace.json
echo 'Panel docking passed'
palette 'Resolve Conflicts'
dlg=$(window 'Unresolved conflicts')
xdotool windowfocus "$dlg" sleep .28 key Return
dlg=$(window '^Resolve conflicts$')
xdotool windowmove "$dlg" 0 0 windowfocus "$dlg" sleep .3 mousemove 906 362 click 1 sleep .25 mousemove 767 613 click 1 sleep .5
grep -q '^<<<<<<<' "$root/conflict.ml"
xdotool windowfocus "$win" key ctrl+s sleep .5
printf '// local\n// incoming\n' | cmp - "$root/conflict.ml"
"$bin/git_workbench_test" "$root" check-conflict
echo 'Conflict review passed'

# The destination is a disposable bare repository inside this test's own directory.
origin="$temp/local origin"
mkdir -p "$origin"/{objects,refs}
printf 'ref: refs/heads/main\n' > "$origin/HEAD"
printf '[core]\nbare = true\n' > "$origin/config"
printf '[remote "origin"]\nurl = %s\n' "$origin" >> "$root/.git/config"
palette 'Git: Push Current Branch'
dlg=$(window 'Git push')
xdotool windowfocus "$dlg" sleep .3 key space
for i in {1..70}; do [[ -s "$origin/refs/heads/main" ]] && break; sleep .1; done
cmp "$root/.git/refs/heads/main" "$origin/refs/heads/main"
sleep .5
palette 'Git: Fetch Current Branch'
dlg=$(window 'Git fetch')
xdotool windowfocus "$dlg" sleep .3 key space
for i in {1..70}; do grep -q 'Fetched origin/main' "$root/build/last_git-fetch.log" 2>/dev/null && break; sleep .1; done
grep 'Fetched origin/main' "$root/build/last_git-fetch.log"
echo 'Confirmed local push and fetch passed'
sleep .5
# Review defaults to Cancel. A second attempt explicitly selects the leased update.
palette 'Git: Force Push with Lease'
dlg=$(window 'Force push with lease')
xdotool windowfocus "$dlg" sleep .3 key Return sleep .4
[[ ! -e "$root/build/last_git-force.log" ]]
palette 'Git: Force Push with Lease'
dlg=$(window 'Force push with lease')
xdotool windowfocus "$dlg" sleep .3 key --delay 90 Down Return
dlg=$(window 'Git force')
xdotool windowfocus "$dlg" sleep .3 key space
for i in {1..70}; do grep -q 'Pushed with lease' "$root/build/last_git-force.log" 2>/dev/null && break; sleep .1; done
grep 'Pushed with lease' "$root/build/last_git-force.log"
cmp "$root/.git/refs/heads/main" "$origin/refs/heads/main"
echo 'Lease cancellation and confirmation passed'
