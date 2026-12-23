#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
cd "$(dirname "$0")/.."
compiler=${MINILANG_ROOT:-"$PWD/../MiniLangCompilerPy"}
gui=${MINIGUI_ROOT:-"$PWD/../MiniGui"}
bin="${MINIIDE_OUT:-$PWD/build/linux}"
if [[ ! -x "$bin/miniide" ]]; then bash tools/build_linux.sh; fi
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
build_test() {
  python3 "$compiler/mlc_win64.py" "tests/${1}_test.ml" "$bin/${1}_test" \
    -I src -I "$gui" -I "$compiler" --target linux-x64
}
export MINIIDE_STATE_DIR="$temp/state"
for name in logging commands symbols git_hash git_deflate modern session editor designer intellisense; do
  build_test "$name"
  mkdir -p "$temp/$name"
  "$bin/${name}_test" "$temp/$name" "$gui/examples/hello-gui/app.mson"
done
build_test gui_project
mkdir -p "$temp/GUI fixture"
"$bin/gui_project_test" "$temp/GUI fixture" - "$compiler/mlc_win64.py"
build_test git_native
repo="$temp/example repo"
git init -q --object-format=sha1 "$repo"
git -C "$repo" config user.name MiniIDE
git -C "$repo" config user.email miniide@example.invalid
mkdir "$repo/src"
echo test > "$repo/src/foo.ml"
native_git() { "$bin/git_native_test" "$repo" "$@"; }
native_git status | grep -Fx '?? src/foo.ml'
native_git stage "$repo/src/foo.ml"
native_git commit
git -C "$repo" fsck
git -C "$repo" show HEAD:src/foo.ml | grep -Fx test
echo modified >> "$repo/src/foo.ml"
native_git status | grep -Fx ' M src/foo.ml'
native_git stale-save "$repo/src/foo.ml"
python3 tests/tools_integration_test.py . "$compiler/mlc_win64.py"
python3 tests/editor_tools_test.py
python3 tests/intellisense_tools_test.py "$compiler"
python3 tests/lsp_test.py "$compiler"
python3 tests/debugger_test.py "$compiler"
python3 tests/refactor_test.py "$compiler"
bash tests/linux_smoke.sh
MINIIDE_MIXED=1 bash tests/linux_smoke.sh
bash tests/editor_linux.sh
bash tests/designer_linux.sh
bash tests/session_linux.sh
bash tests/gui_project_linux.sh "$temp/GUI fixture/FormDemo"
bash tests/debugger_linux.sh
bash tests/refactor_linux.sh
