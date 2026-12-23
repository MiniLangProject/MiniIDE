#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
cd "$(dirname "$0")/.."
compiler=${MINILANG_ROOT:-"$PWD/../MiniLangCompilerPy"}
gui=${MINIGUI_ROOT:-"$PWD/../MiniGui"}
bin="$PWD/build/linux"
if [[ ! -x "$bin/miniide" ]]; then bash tools/build_linux.sh; fi
temp=$(mktemp -d)
trap 'rm -rf -- "$temp"' EXIT
build_test() {
  python3 "$compiler/mlc_win64.py" "tests/${1}_test.ml" "$bin/${1}_test" \
    -I src -I "$gui" -I "$compiler" --target linux-x64
}
for name in logging commands symbols git_hash git_deflate; do
  build_test "$name"
  "$bin/${name}_test" "$temp"
done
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
bash tests/linux_smoke.sh
