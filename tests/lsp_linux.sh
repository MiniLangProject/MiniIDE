#!/usr/bin/env bash
# SPDX-License-Identifier: Apache-2.0
set -euo pipefail
export LC_ALL=C
{
  while IFS= read -r line; do
    line=${line%$'\r'}
    printf 'Content-Length: %d\r\n\r\n%s' "${#line}" "$line"
  done < "$(dirname "$0")/lsp_requests.jsonl"
} | timeout 20s "$1" --compiler-root "$2" | {
  n=0
  while IFS= read -r header; do
    size=${header#Content-Length: }
    size=${size%$'\r'}
    IFS= read -r blank
    [[ $blank == $'\r' ]]
    IFS= read -r -N "$size" reply
    n=$((n+1))
    case $n in
      1) [[ $reply == *'"change":1'* ]];;
      2|7|9) [[ $reply == *'"diagnostics":[]'* ]];;
      3) [[ $reply == *'Summe zweier Zahlen.'* ]];;
      4) [[ $reply == *'"activeParameter":1'* ]];;
      5) [[ $reply == *'"version":3'* && $reply == *'"diagnostics":[{'* ]];;
      6) [[ $reply == *'"label":"trim"'* && $reply == *'"character":29'* && $reply == *'"character":31'* ]];;
      8) [[ $reply == *'"start":{"character":9,"line":1}'* ]];;
      10) [[ $reply == *'"code":-32601'* ]];;
      11) [[ $reply == *'"id":6'* && $reply == *'"result":null'* ]];;
    esac
  done
  [[ $n == 11 ]]
}
echo "Native LSP stdio tests OK"
