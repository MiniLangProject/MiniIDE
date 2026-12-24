#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
cd "$(dirname "$0")/.."
root=$PWD
out="${MINIIDE_OUT:-$root/build/linux}"
gui=${MINIGUI_ROOT:-"$root/../MiniGui"}
compiler=${MINILANG_ROOT:-"$root/../MiniLangCompilerML"}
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
  compiler=$(realpath "$compiler")
  mlc="$compiler/build/mlc_linux_x64"
  pixels=${MINIPIXELS_ROOT:-"$root/../MiniPixels"}
  compile() {
    local source=$1 target=$2
    shift 2
    local pipeline=--no-object-pipeline
    if [[ $source == src/main.ml ]]; then pipeline=--object-pipeline; fi
    "$mlc" "$source" "$out/$target" -I src -I "$gui" -I "$compiler" --target linux-x64 "$pipeline" "$@"
  }
  compile "$compiler/tools/mlfmt.ml" mlfmt
  compile "$gui/tools/minigui.ml" minigui
  compile tools/minilang_lsp.ml minilang_lsp
  compile tools/miniide_debug.ml miniide_debug
  compile tools/miniide_git.ml miniide_git
  bash tools/build_agent.sh
  audio="$pixels/build/native-audio/linux-x64/libminipixels_audio.so"
  gpu="$pixels/build/native-gpu/linux-x64/libminipixels_gpu.so"
  if [[ -f $audio && -f $pixels/src/minipixels/tools/generator.ml ]]; then
    cp "$audio" "$out/"
    if [[ -f $gpu ]]; then cp "$gpu" "$out/"; fi
    compile tools/miniide_pixels.ml miniide_pixels -I "$pixels/src"
  else
    echo "Optional MiniPixels SDK or audio runtime missing. Skipping MiniPixels adapter." >&2
  fi
  compile src/main.ml miniide
fi
