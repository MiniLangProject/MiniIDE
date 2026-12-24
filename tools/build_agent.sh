#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
cd "$(dirname "$0")/.."
repo=$(realpath "${MINILLM_ROOT:-../MiniLLM}")
compiler_root=$(realpath "${MINILANG_ROOT:-../MiniLangCompilerML}")
compiler="$compiler_root/build/mlc_linux_x64"
output="${MINIIDE_OUT:-$PWD/build/linux}"
imports="$output/agent-imports/std"
mkdir -p "$imports"
cp -R "$compiler_root/std/." "$imports/"
cp "$repo/std/"*.ml "$imports/"
awk '
  BEGIN { printf "package std.llm_generation_source\nfunction source() return \"" }
  { gsub(/\\/, "\\\\\\\\"); gsub(/"/, "\\\""); printf "%s\\n", $0 }
  END { print "\" end function" }
' "$repo/kernels/generation.cl" > "$imports/llm_generation_source.ml"
awk '
  BEGIN { printf "package std.llm_generator_assets\nfunction csv() return \"" }
  { gsub(/\r$/, ""); printf "%s\\n", $0 }
  END { print "\" end function" }
' "$repo/scripts/generators.csv" "$repo/scripts/nemotron-assets.csv" > "$imports/llm_generator_assets.ml"
bash "$repo/scripts/linux/build-model-plugins.sh" "$compiler" "$output/agent-imports" "$output"
options=(-I tools -I src -I "$output/agent-imports" --no-object-pipeline --target linux-x64 --heap-reserve 24g)
backend=${MINIIDE_AGENT_BUILD:-all}
case "$backend" in
  all|cpu|vulkan) ;;
  *) echo "MINIIDE_AGENT_BUILD must be all, cpu or vulkan" >&2; exit 2 ;;
esac
if [[ $backend != cpu ]]; then
  "$compiler" tools/miniide_agent.ml "$output/miniide_agent_vulkan" "${options[@]}" -DMLLM_MINILANG_VULKAN=1
fi
if [[ $backend != vulkan ]]; then
  "$compiler" tools/miniide_agent.ml "$output/miniide_agent" "${options[@]}"
fi
