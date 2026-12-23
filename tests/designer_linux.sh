#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# Open a new MiniGui form in the real IDE. All input stays on a private X server.
set -euo pipefail
if [[ ${1:-} != --inside-xvfb ]]; then
  exec xvfb-run -a -s '-screen 0 1450x960x24' bash "$0" --inside-xvfb
fi
cd "$(dirname "$0")/.."
bin=${MINIIDE_OUT:-"$PWD/build/linux"}
exe=${MINIIDE_DESIGNER_EXE:-"$bin/miniide"}
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
export GDK_BACKEND=x11 NO_AT_BRIDGE=1 G_DEBUG=fatal-criticals MINIIDE_STATE_DIR="$temp/state"
# Verify the saved document with the same JSON implementation as the designer.
compiler=$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")
cat > "$temp/check_form.ml" <<'ML'
import std.json as json
import std.fs as fs
import std.string as s

function main(args)
  doc = json.tryParse(fs.readAllText(fs.joinPath(args[0],"form.mson")))
  code = fs.readAllText(fs.joinPath(args[0],"form.ml2"))
  if doc.get("codeBehind") != "form.ml2" or not s.contains(code,"int onButtonClick(dynamic ui, dynamic event)") then return 1 end if
  top = doc.get("windows")[0].get("layout").get("children")
  if len(top) != 2 then return 2 end if
  button = top[0]
  panel = top[1]
  if panel.get("type") != "Panel" or panel.get("properties").get("x") != 0 then return 3 end if
  grid = panel.get("children")
  if len(grid) != 1 or grid[0].get("type") != "Grid" then return 4 end if
  nested = grid[0].get("children")
  if len(nested) != 2 or nested[1].get("type") != "Label" then return 5 end if
  if nested[0].get("events").get("click") != "on_button2_click" or not s.contains(code,"int on_button2_click(") then return 6 end if
  if button.get("type") != "Button" or button.get("events").get("click") != "onButtonClick" then return 7 end if
  p = button.get("properties")
  if p.get("x") != 156 or p.get("y") != 136 or p.get("text") != "Launch" then return 8 end if
  return 0
end function
ML
"$compiler/build/mlc_linux_x64" "$temp/check_form.ml" "$temp/check_form" -I "$compiler" --target linux-x64 --no-object-pipeline
root="$temp/Example Project"
mkdir -p "$root/src" "$MINIIDE_STATE_DIR"
printf 'name=Forms\ntype=console\nentry=src/main.ml2\n' > "$root/Forms.mlproj"
printf 'int main(dynamic args) { return 0; }\n' > "$root/src/main.ml2"
"$exe" "$root" > "$temp/log" 2>&1 &
pid=$!
cleanup() {
  result=$?
  kill "$pid" 2>/dev/null || true
  wait "$pid" 2>/dev/null || true
  if ((result)); then
    cat "$temp/log" "$root/build/miniide.log" "$root/form.mson" 2>/dev/null || true
  fi
  rm -rf -- "$temp"
}
trap cleanup EXIT
window() {
  timeout 12s xdotool search --onlyvisible --all --sync --pid "$pid" --name "$1" | head -1
}
click() { xdotool mousemove "$1" "$2" click 1 sleep .16; }
drag() { xdotool mousemove "$1" "$2" mousedown 1 sleep .15 mousemove "$3" "$4" sleep .15 mouseup 1 sleep .18; }
win=$(window MiniIDE)
xdotool windowfocus "$win" sleep .4 key ctrl+shift+m
dlg=$(window 'MiniGui Designer')
xdotool windowmove "$dlg" 0 0 windowfocus "$dlg" sleep .3
# Drag a palette item onto the canvas and move the native child again.
drag 76 121 282 182
drag 305 198 365 258
click 916 203
xdotool key ctrl+a
xdotool type 'Launch'
click 924 422
click 571 29
click 655 29
click 770 30
click 770 30
# Wrap a new Grid on Canvas, edit nested children, generate a handler, and align the panel.
click 50 486
drag 75 320 470 278
click 296 556
click 126 486
click 78 120
click 913 554
click 77 163
click 215 555
click 215 555
click 804 552
click 764 27
sleep .5
click 760 28
xdotool key ctrl+s
for i in {1..100}; do test -f "$root/form.mson" && break; sleep .1; done
"$temp/check_form" "$root"
click 1040 31
for i in {1..50}; do
  if ! xdotool search --onlyvisible --name 'MiniGui Designer' >/dev/null; then break; fi
  sleep .1
done
if xdotool search --onlyvisible --name 'MiniGui Designer' >/dev/null; then exit 1; fi
kill -0 "$pid"
echo "MiniGui Designer GTK drag, undo, nested layout, events, alignment, preview and save OK"
