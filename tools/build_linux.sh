#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
out="${MINIIDE_OUT:-$root/build/linux}"
gui=${MINIGUI_ROOT:-"$root/../MiniGui"}
compiler=${MINILANG_ROOT:-"$root/../MiniLangCompilerPy"}
mkdir -p "$out"
cc -std=c11 -O2 -fPIC -shared -Wall native/linux/services.c \
  $(pkg-config --cflags --libs libsoup-3.0) -o "$out/libminiide.so"
(
  cd "$gui/native/linux"
  packages=(gtk+-3.0 gtksourceview-4 ayatana-appindicator3-0.1 gmodule-2.0)
  cc -std=c11 -O2 -fPIC -shared -Wall -Wextra -Wno-unused-parameter -I. \
    "$root/native/linux/gtk.c" minigui_surface.c minigui_accessibility.c minigui_dock_wayland.c \
    minigui_rtf{,_import,_export,_picture,_history,_lists,_spans}.c \
    $(pkg-config --cflags "${packages[@]}" webkit2gtk-4.1) \
    $(pkg-config --libs "${packages[@]}") -lm -o "$out/libminigui_gtk.so"
)
if [[ ${1:-} != --native-only ]]; then
  python3 "$compiler/mlc_win64.py" "$compiler/tools/mlfmt.ml" "$out/mlfmt" -I "$compiler" --target linux-x64
  python3 "$compiler/mlc_win64.py" "$gui/tools/minigui.ml" "$out/minigui" -I "$gui" -I "$compiler" --target linux-x64
  python3 "$compiler/mlc_win64.py" src/main.ml "$out/miniide" \
    -I src -I "$gui" -I "$compiler" --target linux-x64
fi
