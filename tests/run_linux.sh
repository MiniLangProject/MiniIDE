#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
# --core runs the independent model and native tool tests without a display.
set -euo pipefail
cd "$(dirname "$0")/.."
if [[ $# -gt 1 || ($# -eq 1 && $1 != --core) ]]; then
  echo "Usage: $0 [--core]" >&2
  exit 2
fi
compiler=$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")
gui=$(realpath "${MINIGUI_ROOT:-../MiniGui}")
bin=$(realpath -m "${MINIIDE_OUT:-build/linux}")
export MINILANG_ROOT="$compiler" MINIGUI_ROOT="$gui" MINIIDE_OUT="$bin"
mlc="$compiler/build/mlc_linux_x64"
if [[ ! -x "$mlc" ]]; then echo "Missing native compiler $mlc" >&2; exit 1; fi
if [[ ${1:-} == --core ]]; then
  if [[ ! -f "$bin/libminiide.so" || ! -f "$bin/libminigui_gtk.so" ]]; then bash tools/build_linux.sh --native-only; fi
else
  for tool in miniide miniide_debug miniide_git minilang_lsp minigui mlfmt; do
    if [[ ! -x "$bin/$tool" ]]; then bash tools/build_linux.sh; break; fi
  done
fi
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
build_test() {
  "$mlc" "tests/${1}_test.ml" "$bin/${1}_test" -I src -I "$gui" -I "$compiler" \
    --target linux-x64 --no-object-pipeline
}
export MINIIDE_STATE_DIR="$temp/state"
for name in logging commands symbols git_hash git_deflate modern session assistant editor designer editor_tools terminal git_workbench git_integrate git_remote git_ssh; do
  build_test "$name"
  mkdir -p "$temp/$name"
  if [[ $name == assistant ]]; then ln -s "$temp/session/editor.ml2" "$temp/assistant/linked.ml"; fi
  if [[ $name == designer ]]; then
    "$bin/designer_test" "$temp/designer" "$gui/examples/hello-gui/app.mson"
  else
    "$bin/${name}_test" "$temp/$name"
  fi
done
build_test git_native
repo="$temp/example repo"
mkdir -p "$repo/src"
native_git() { "$bin/git_native_test" "$repo" "$@"; }
native_git init
echo test > "$repo/src/foo.ml"
native_git status | grep -Fx '?? src/foo.ml'
native_git stage "$repo/src/foo.ml"
native_git commit
native_git cat src/foo.ml | grep -Fx test
echo modified >> "$repo/src/foo.ml"
native_git status | grep -Fx ' M src/foo.ml'
native_git stale-save "$repo/src/foo.ml"
if [[ ${1:-} == --core ]]; then echo "Native core tests OK"; exit 0; fi

build_test gui_project
mkdir -p "$temp/GUI fixture"
"$bin/gui_project_test" "$temp/GUI fixture" - "$mlc"
for name in intellisense language_tools; do
  build_test "$name"
  mkdir -p "$temp/$name"
  "$bin/${name}_test" "$temp/$name" "$compiler"
done
# Recompile and run actual transformations in both dialects.
for source in classic.ml modern.ml2 method.ml2 block.ml2; do
  program="$temp/language_tools/${source%.*}"
  "$mlc" "$temp/language_tools/$source" "$program" -I "$compiler" --target linux-x64 --no-object-pipeline
  result=$("$program")
  if [[ $result != 42 ]]; then echo "Refactoring changed $source output: $result" >&2; exit 1; fi
done
bash tests/lsp_linux.sh "$bin/minilang_lsp" "$compiler"
build_test debugger
mkdir -p "$temp/debugger"
debug_options=()
if command -v gdb >/dev/null; then debug_options+=(gdb); fi
"$bin/debugger_test" "$bin/miniide_debug" "$mlc" "$temp/debugger" "${debug_options[@]}"

bash tests/linux_smoke.sh
MINIIDE_MIXED=1 bash tests/linux_smoke.sh
bash tests/editor_linux.sh
bash tests/root_linux.sh
bash tests/designer_linux.sh
bash tests/session_linux.sh
bash tests/gui_project_linux.sh "$temp/GUI fixture/FormDemo"
bash tests/debugger_linux.sh
bash tests/debugger_linux.sh --native-locals
bash tests/refactor_linux.sh
bash tests/workspace_linux.sh
