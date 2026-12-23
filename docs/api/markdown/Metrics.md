# Metrics

[Home](README.md)

Static metrics are calculated from target-specific preprocessed MiniLang files inside the configured source roots. External imported modules, generated documentation, and excluded paths are not measured.

## Project summary

| Metric | Value |
| --- | ---: |
| Blank lines | 3235 |
| Clone groups | 213 |
| Cognitive complexity | 13193 (maximum per function: 269) |
| Comment lines | 5829 |
| Cyclomatic complexity | 10382 (average: 6.88, maximum: 151) |
| Documentation coverage | 95.46% (4517 of 4732 documentation items) |
| Duplicated lines | 1433 (5.52%) |
| Files | 85 |
| Functions | 1508 |
| Maintainability index | 5.32 / 100 |
| Physical lines | 35019 |
| Source lines | 25960 |
| Statements | 22474 |

## Documentation coverage

Coverage is split by documentation contract so strong API summaries cannot hide undocumented parameters or data members.

| Category | Documented | Total | Coverage |
| --- | ---: | ---: | ---: |
| API declarations | 1287 | 1287 | 100% |
| Constants | 445 | 589 | 75.55% |
| Enum variants | 0 | 0 | 100% |
| Fields | 385 | 405 | 95.06% |
| Globals | 5 | 56 | 8.93% |
| Overall | 4517 | 4732 | 95.46% |
| Parameters | 2395 | 2395 | 100% |

## Halstead metrics

| Distinct operators | Distinct operands | Total operators | Total operands | Vocabulary | Length | Volume | Difficulty | Effort | Estimated defects |
| ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 54 | 8764 | 136183 | 100702 | 8818 | 236885 | 3104670.66 | 310.24 | 963196794.31 | 1034.89 |

## Files

| File | SLOC | Functions | Cyclomatic total / avg / max | Cognitive total / max | Duplication | Halstead volume | MI |
| --- | ---: | ---: | --- | --- | --- | ---: | ---: |
| [`src/ai/assistant.ml`](File-src-ai-assistant-ml-1857925730.md) | 139 | 12 | 71 / 5.92 / 10 | 66 / 11 | 0 (0%) | 8938.51 | 16.04 |
| [`src/ai/provider.ml`](File-src-ai-provider-ml-178084207.md) | 522 | 30 | 208 / 6.93 / 17 | 246 / 28 | 52 (9.96%) | 38471.23 | 0 |
| [`src/build/build_service.ml`](File-src-build-build-service-ml-412506232.md) | 874 | 58 | 267 / 4.6 / 18 | 276 / 29 | 128 (14.65%) | 61727.99 | 0 |
| [`src/build/gui_project.ml`](File-src-build-gui-project-ml-1764321063.md) | 66 | 6 | 25 / 4.17 / 14 | 22 / 15 | 0 (0%) | 4552.61 | 31.33 |
| [`src/debug/dwarf.ml`](File-src-debug-dwarf-ml-79269401.md) | 164 | 9 | 45 / 5 / 13 | 51 / 18 | 0 (0%) | 12340.81 | 16.99 |
| [`src/debug/gdb.ml`](File-src-debug-gdb-ml-1961696592.md) | 219 | 10 | 90 / 9 / 22 | 140 / 45 | 0 (0%) | 15228.77 | 7.55 |
| [`src/debug/instrument.ml`](File-src-debug-instrument-ml-1009905042.md) | 201 | 9 | 90 / 10 / 37 | 135 / 62 | 0 (0%) | 15249.17 | 8.36 |
| [`src/debug/native.ml`](File-src-debug-native-ml-1120378396.md) | 149 | 8 | 60 / 7.5 / 20 | 78 / 34 | 8 (5.37%) | 9564.18 | 16.65 |
| [`src/debug/probe.ml`](File-src-debug-probe-ml-381761435.md) | 44 | 2 | 9 / 4.5 / 5 | 12 / 9 | 0 (0%) | 1966.78 | 39.88 |
| [`src/debug/session.ml`](File-src-debug-session-ml-1698829509.md) | 113 | 11 | 46 / 4.18 / 11 | 46 / 18 | 0 (0%) | 7545.08 | 21.88 |
| [`src/debug/snapshots.ml`](File-src-debug-snapshots-ml-1357334614.md) | 71 | 3 | 25 / 8.33 / 16 | 42 / 32 | 8 (11.27%) | 4486.97 | 30.68 |
| [`src/debug/trace.ml`](File-src-debug-trace-ml-1882382678.md) | 149 | 10 | 47 / 4.7 / 20 | 51 / 25 | 0 (0%) | 10711.47 | 18.06 |
| [`src/debug/values.ml`](File-src-debug-values-ml-458686383.md) | 167 | 14 | 110 / 7.86 / 30 | 119 / 42 | 0 (0%) | 13546.74 | 7.79 |
| [`src/designer/catalog.ml`](File-src-designer-catalog-ml-1832282030.md) | 103 | 13 | 67 / 5.15 / 15 | 59 / 17 | 0 (0%) | 8724.67 | 19.49 |
| [`src/designer/form.ml`](File-src-designer-form-ml-1909357429.md) | 527 | 35 | 297 / 8.49 / 33 | 339 / 53 | 0 (0%) | 45799.43 | 0 |
| [`src/diagnostics/logging.ml`](File-src-diagnostics-logging-ml-1029477099.md) | 66 | 6 | 32 / 5.33 / 8 | 27 / 7 | 0 (0%) | 5504.59 | 29.81 |
| [`src/editor/actions.ml`](File-src-editor-actions-ml-1606765986.md) | 388 | 18 | 138 / 7.67 / 22 | 174 / 44 | 0 (0%) | 25885.07 | 0 |
| [`src/editor/buffer.ml`](File-src-editor-buffer-ml-1966067569.md) | 279 | 26 | 101 / 3.88 / 15 | 80 / 14 | 12 (4.3%) | 15207.66 | 3.78 |
| [`src/editor/pattern.ml`](File-src-editor-pattern-ml-301134793.md) | 369 | 17 | 168 / 9.88 / 40 | 324 / 129 | 14 (3.79%) | 24890.04 | 0 |
| [`src/editor/search.ml`](File-src-editor-search-ml-1518446243.md) | 94 | 1 | 36 / 36 / 36 | 87 / 87 | 0 (0%) | 5431.31 | 25.96 |
| [`src/editor/session.ml`](File-src-editor-session-ml-1737070667.md) | 150 | 11 | 77 / 7 / 22 | 82 / 28 | 0 (0%) | 11551.87 | 13.73 |
| [`src/editor/tools.ml`](File-src-editor-tools-ml-1710468810.md) | 95 | 3 | 36 / 12 / 16 | 46 / 19 | 0 (0%) | 6588.91 | 25.28 |
| [`src/editor/typing.ml`](File-src-editor-typing-ml-1677597522.md) | 195 | 13 | 110 / 8.46 / 23 | 136 / 30 | 0 (0%) | 13122.21 | 6.42 |
| [`src/editor/viewport.ml`](File-src-editor-viewport-ml-2063221121.md) | 22 | 1 | 10 / 10 / 10 | 11 / 11 | 0 (0%) | 1190.51 | 47.84 |
| [`src/git/atomic.ml`](File-src-git-atomic-ml-1631177797.md) | 46 | 4 | 22 / 5.5 / 7 | 20 / 8 | 0 (0%) | 3369.57 | 36.07 |
| [`src/git/branches.ml`](File-src-git-branches-ml-411523570.md) | 148 | 8 | 70 / 8.75 / 22 | 90 / 27 | 0 (0%) | 11266.03 | 14.87 |
| [`src/git/changes.ml`](File-src-git-changes-ml-1167977147.md) | 114 | 7 | 66 / 9.43 / 17 | 83 / 28 | 0 (0%) | 7059.4 | 19.3 |
| [`src/git/checkout.ml`](File-src-git-checkout-ml-1473956678.md) | 84 | 3 | 36 / 12 / 22 | 49 / 35 | 6 (7.14%) | 7036.67 | 26.24 |
| [`src/git/commit.ml`](File-src-git-commit-ml-443927633.md) | 264 | 12 | 106 / 8.83 / 26 | 154 / 63 | 0 (0%) | 19340.73 | 2.9 |
| [`src/git/deflate.ml`](File-src-git-deflate-ml-1200560269.md) | 325 | 20 | 123 / 6.15 / 31 | 193 / 81 | 0 (0%) | 22013.38 | 0 |
| [`src/git/diff.ml`](File-src-git-diff-ml-550465383.md) | 108 | 3 | 40 / 13.33 / 27 | 56 / 41 | 0 (0%) | 6407.94 | 23.61 |
| [`src/git/hash.ml`](File-src-git-hash-ml-1954384778.md) | 34 | 3 | 13 / 4.33 / 5 | 10 / 4 | 0 (0%) | 2681.14 | 40.84 |
| [`src/git/history.ml`](File-src-git-history-ml-1860158668.md) | 43 | 1 | 17 / 17 / 17 | 31 / 31 | 0 (0%) | 1935.9 | 39.07 |
| [`src/git/index.ml`](File-src-git-index-ml-1937934128.md) | 245 | 9 | 114 / 12.67 / 35 | 156 / 58 | 0 (0%) | 18270.75 | 2.71 |
| [`src/git/integrate.ml`](File-src-git-integrate-ml-1573956501.md) | 274 | 15 | 111 / 7.4 / 16 | 136 / 24 | 6 (2.19%) | 22971.54 | 1.36 |
| [`src/git/objects.ml`](File-src-git-objects-ml-412526168.md) | 271 | 14 | 139 / 9.93 / 28 | 175 / 45 | 0 (0%) | 21619.51 | 0 |
| [`src/git/remote.ml`](File-src-git-remote-ml-1276268632.md) | 147 | 9 | 79 / 8.78 / 25 | 86 / 27 | 0 (0%) | 12016.24 | 13.53 |
| [`src/git/remote_graph.ml`](File-src-git-remote-graph-ml-424814521.md) | 95 | 6 | 45 / 7.5 / 15 | 62 / 26 | 0 (0%) | 6910.71 | 23.92 |
| [`src/git/remote_http.ml`](File-src-git-remote-http-ml-1200311369.md) | 114 | 7 | 51 / 7.29 / 18 | 52 / 20 | 0 (0%) | 10970.91 | 19.98 |
| [`src/git/remote_pack.ml`](File-src-git-remote-pack-ml-1573750810.md) | 144 | 7 | 44 / 6.29 / 15 | 49 / 21 | 0 (0%) | 9661.76 | 19.1 |
| [`src/git/remote_ssh.ml`](File-src-git-remote-ssh-ml-2021327367.md) | 98 | 7 | 45 / 6.43 / 22 | 48 / 28 | 0 (0%) | 7831.62 | 23.25 |
| [`src/git/remote_ssh_pipe.ml`](File-src-git-remote-ssh-pipe-ml-1895203288.md) | 144 | 7 | 43 / 6.14 / 19 | 68 / 43 | 8 (5.56%) | 10012.29 | 19.12 |
| [`src/git/remote_wire.ml`](File-src-git-remote-wire-ml-1628816254.md) | 115 | 10 | 57 / 5.7 / 14 | 59 / 22 | 0 (0%) | 9125.57 | 19.65 |
| [`src/git/repository.ml`](File-src-git-repository-ml-1206298382.md) | 155 | 8 | 72 / 9 / 16 | 101 / 30 | 0 (0%) | 11617.92 | 14.07 |
| [`src/git/status.ml`](File-src-git-status-ml-2032609028.md) | 252 | 10 | 111 / 11.1 / 28 | 184 / 67 | 0 (0%) | 17110.38 | 3.04 |
| [`src/git/timeline.ml`](File-src-git-timeline-ml-983692023.md) | 105 | 5 | 36 / 7.2 / 11 | 61 / 22 | 0 (0%) | 6300.26 | 24.46 |
| [`src/git/transaction.ml`](File-src-git-transaction-ml-86729804.md) | 114 | 8 | 63 / 7.88 / 21 | 81 / 21 | 0 (0%) | 7325.27 | 19.6 |
| [`src/git/workbench.ml`](File-src-git-workbench-ml-375011347.md) | 142 | 6 | 60 / 10 / 16 | 78 / 26 | 6 (4.23%) | 10009.83 | 16.97 |
| [`src/help/language.ml`](File-src-help-language-ml-591952903.md) | 71 | 5 | 32 / 6.4 / 11 | 37 / 17 | 0 (0%) | 4272.23 | 29.89 |
| [`src/lang/analysis.ml`](File-src-lang-analysis-ml-314234520.md) | 327 | 26 | 159 / 6.12 / 31 | 224 / 71 | 0 (0%) | 24333.81 | 0 |
| [`src/lang/index.ml`](File-src-lang-index-ml-680000828.md) | 178 | 13 | 74 / 5.69 / 12 | 94 / 27 | 20 (11.24%) | 11182.65 | 12.61 |
| [`src/lang/intellisense.ml`](File-src-lang-intellisense-ml-395040095.md) | 173 | 11 | 70 / 6.36 / 19 | 80 / 26 | 0 (0%) | 10807.15 | 13.52 |
| [`src/lang/lsp.ml`](File-src-lang-lsp-ml-146582641.md) | 211 | 13 | 91 / 7 / 26 | 123 / 37 | 0 (0%) | 18201.46 | 7.23 |
| [`src/lang/queries.ml`](File-src-lang-queries-ml-673165856.md) | 290 | 11 | 153 / 13.91 / 29 | 264 / 57 | 0 (0%) | 22257.66 | 0 |
| [`src/lang/refactoring.ml`](File-src-lang-refactoring-ml-1478574654.md) | 417 | 15 | 167 / 11.13 / 32 | 271 / 58 | 0 (0%) | 36844.01 | 0 |
| [`src/lang/service.ml`](File-src-lang-service-ml-621944297.md) | 1156 | 56 | 619 / 11.05 / 32 | 857 / 64 | 94 (8.13%) | 92808.15 | 0 |
| [`src/lang/symbols.ml`](File-src-lang-symbols-ml-2023047483.md) | 375 | 12 | 192 / 16 / 62 | 350 / 151 | 11 (2.93%) | 25236.17 | 0 |
| [`src/lang/syntax.ml`](File-src-lang-syntax-ml-2103667443.md) | 180 | 10 | 69 / 6.9 / 55 | 124 / 118 | 0 (0%) | 9731.6 | 13.6 |
| [`src/main.ml`](File-src-main-ml-186468670.md) | 7808 | 396 | 2969 / 7.5 / 151 | 3700 / 269 | 820 (10.5%) | 832718.46 | 0 |
| [`src/platform/child.ml`](File-src-platform-child-ml-513694659.md) | 134 | 7 | 33 / 4.71 / 12 | 33 / 14 | 8 (5.97%) | 10290.12 | 21.07 |
| [`src/platform/gtk.ml`](File-src-platform-gtk-ml-1446483025.md) | 248 | 30 | 36 / 1.2 / 4 | 8 / 5 | 0 (0%) | 19615.85 | 12.87 |
| [`src/platform/rich_ranges.ml`](File-src-platform-rich-ranges-ml-1752967518.md) | 64 | 4 | 18 / 4.5 / 6 | 14 / 5 | 0 (0%) | 5250.42 | 32.13 |
| [`src/platform/win32.ml`](File-src-platform-win32-ml-830830664.md) | 1084 | 119 | 282 / 2.37 / 14 | 166 / 13 | 102 (9.41%) | 80654.64 | 0 |
| [`src/project/config.ml`](File-src-project-config-ml-1589199733.md) | 44 | 6 | 26 / 4.33 / 11 | 23 / 13 | 0 (0%) | 2635.62 | 36.7 |
| [`src/project/project.ml`](File-src-project-project-ml-1533851532.md) | 333 | 29 | 169 / 5.83 / 34 | 222 / 67 | 18 (5.41%) | 21698.14 | 0 |
| [`src/project/rename.ml`](File-src-project-rename-ml-1096511433.md) | 124 | 6 | 60 / 10 / 23 | 75 / 32 | 0 (0%) | 9133.64 | 18.53 |
| [`src/project/sdk.ml`](File-src-project-sdk-ml-1751756627.md) | 21 | 2 | 8 / 4 / 5 | 7 / 5 | 0 (0%) | 948.14 | 49.24 |
| [`src/project/templates.ml`](File-src-project-templates-ml-1433524490.md) | 105 | 9 | 33 / 3.67 / 12 | 27 / 14 | 0 (0%) | 6355.32 | 24.84 |
| [`src/ui/asset_preview.ml`](File-src-ui-asset-preview-ml-1162640623.md) | 198 | 8 | 67 / 8.38 / 32 | 107 / 69 | 14 (7.07%) | 13757.97 | 11.91 |
| [`src/ui/choices.ml`](File-src-ui-choices-ml-1578822454.md) | 88 | 4 | 39 / 9.75 / 23 | 67 / 50 | 0 (0%) | 6438.57 | 25.67 |
| [`src/ui/commands.ml`](File-src-ui-commands-ml-847810634.md) | 135 | 10 | 58 / 5.8 / 14 | 59 / 14 | 11 (8.15%) | 12432.38 | 17.06 |
| [`src/ui/debug_inspector.ml`](File-src-ui-debug-inspector-ml-562643997.md) | 254 | 13 | 107 / 8.23 / 31 | 177 / 81 | 14 (5.51%) | 17536 | 3.43 |
| [`src/ui/designer.ml`](File-src-ui-designer-ml-1278133811.md) | 866 | 36 | 299 / 8.31 / 58 | 373 / 66 | 0 (0%) | 89667.31 | 0 |
| [`src/ui/desktop.ml`](File-src-ui-desktop-ml-905974026.md) | 239 | 21 | 77 / 3.67 / 26 | 84 / 29 | 0 (0%) | 16651.43 | 8.2 |
| [`src/ui/editor_search.ml`](File-src-ui-editor-search-ml-1353261952.md) | 68 | 2 | 29 / 14.5 / 27 | 49 / 48 | 0 (0%) | 5327.64 | 30.03 |
| [`src/ui/git_workbench.ml`](File-src-ui-git-workbench-ml-1646403012.md) | 208 | 7 | 74 / 10.57 / 31 | 120 / 62 | 0 (0%) | 18120.49 | 9.66 |
| [`src/ui/intelli.ml`](File-src-ui-intelli-ml-424543567.md) | 100 | 6 | 43 / 7.17 / 23 | 47 / 28 | 0 (0%) | 5908 | 24.18 |
| [`src/ui/markdown.ml`](File-src-ui-markdown-ml-707379131.md) | 779 | 56 | 301 / 5.38 / 24 | 326 / 48 | 67 (8.6%) | 54663.95 | 0 |
| [`src/ui/output.ml`](File-src-ui-output-ml-1498279203.md) | 70 | 3 | 27 / 9 / 13 | 37 / 16 | 0 (0%) | 4443.73 | 30.58 |
| [`src/ui/preferences.ml`](File-src-ui-preferences-ml-1719793700.md) | 218 | 11 | 83 / 7.55 / 19 | 109 / 24 | 0 (0%) | 12989.44 | 9.02 |
| [`src/ui/refactor.ml`](File-src-ui-refactor-ml-625155442.md) | 111 | 2 | 45 / 22.5 / 35 | 69 / 56 | 6 (5.41%) | 7773.08 | 22.09 |
| [`src/ui/terminal.ml`](File-src-ui-terminal-ml-503677160.md) | 138 | 11 | 36 / 3.27 / 12 | 29 / 12 | 0 (0%) | 6606.51 | 21.73 |
| [`src/ui/theme.ml`](File-src-ui-theme-ml-499196665.md) | 49 | 9 | 27 / 3 / 12 | 23 / 16 | 0 (0%) | 3282.66 | 34.88 |
| [`src/ui/toolbar.ml`](File-src-ui-toolbar-ml-132779991.md) | 79 | 4 | 13 / 3.25 / 6 | 12 / 8 | 0 (0%) | 5747.93 | 30.53 |
| [`src/ui/workspace.ml`](File-src-ui-workspace-ml-497727125.md) | 270 | 10 | 69 / 6.9 / 18 | 75 / 21 | 0 (0%) | 20859.97 | 7.44 |

## Functions

| Function | Location | LOC | Statements | Cyclomatic | Cognitive | Max nesting | Halstead volume | MI |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| [`_about`](File-src-main-ml-186468670.md#function-function-about-function-about-st-src-main-ml-595391558) | `src/main.ml:7580` | 4 | 2 | 1 | 0 | 0 | 46.51 | 75.06 |
| [`_accept_autocomplete`](File-src-main-ml-186468670.md#function-function-accept-autocomplete-function-accept-autocomplete-st-src-main-ml-247667462) | `src/main.ml:5940` | 19 | 21 | 7 | 6 | 1 | 954.5 | 50.3 |
| [`_activate_tab`](File-src-main-ml-186468670.md#function-function-activate-tab-function-activate-tab-st-idx-src-main-ml-437663059) | `src/main.ml:2867` | 33 | 38 | 10 | 11 | 2 | 1759.17 | 42.81 |
| [`_active_dirty`](File-src-main-ml-186468670.md#function-function-active-dirty-function-active-dirty-st-src-main-ml-1132970574) | `src/main.ml:867` | 8 | 8 | 6 | 6 | 2 | 385.44 | 61.39 |
| [`_active_folds`](File-src-main-ml-186468670.md#function-function-active-folds-function-active-folds-st-src-main-ml-540173886) | `src/main.ml:1959` | 3 | 1 | 1 | 0 | 0 | 31.7 | 78.95 |
| [`_active_is_markdown`](File-src-main-ml-186468670.md#function-function-active-is-markdown-function-active-is-markdown-st-src-main-ml-1676987966) | `src/main.ml:2186` | 4 | 3 | 3 | 2 | 1 | 180.09 | 70.67 |
| [`_active_live_diagnostics_text`](File-src-main-ml-186468670.md#function-function-active-live-diagnostics-text-function-active-live-diagnostics-text-st-src-main-ml-890238588) | `src/main.ml:8658` | 49 | 41 | 25 | 74 | 8 | 2548.62 | 35.92 |
| [`_all_line_numbers_text`](File-src-main-ml-186468670.md#function-function-all-line-numbers-text-function-all-line-numbers-text-count-src-main-ml-1228934064) | `src/main.ml:8563` | 11 | 10 | 5 | 5 | 2 | 309.07 | 59.18 |
| [`_alt_down`](File-src-main-ml-186468670.md#function-function-alt-down-function-alt-down-src-main-ml-509192441) | `src/main.ml:7738` | 3 | 1 | 1 | 0 | 0 | 49.83 | 77.57 |
| [`_api_key_mode_combo_index`](File-src-main-ml-186468670.md#function-function-api-key-mode-combo-index-function-api-key-mode-combo-index-mode-src-main-ml-1018505324) | `src/main.ml:5086` | 5 | 4 | 2 | 1 | 1 | 106.27 | 70.29 |
| [`_api_key_mode_from_combo`](File-src-main-ml-186468670.md#function-function-api-key-mode-from-combo-function-api-key-mode-from-combo-key-mode-combo-src-main-ml-1189444117) | `src/main.ml:5094` | 5 | 4 | 2 | 1 | 1 | 108.42 | 70.23 |
| [`_apply_compile_settings`](File-src-main-ml-186468670.md#function-function-apply-compile-settings-function-apply-compile-settings-st-dlg-values-keep-going-subsystem-src-main-ml-172881274) | `src/main.ml:5326` | 50 | 47 | 11 | 10 | 1 | 2760.39 | 37.37 |
| [`_apply_syntax_highlight`](File-src-main-ml-186468670.md#function-function-apply-syntax-highlight-function-apply-syntax-highlight-st-src-main-ml-1922084294) | `src/main.ml:2215` | 49 | 53 | 19 | 24 | 3 | 2988.89 | 36.24 |
| [`_apply_theme`](File-src-main-ml-186468670.md#function-function-apply-theme-function-apply-theme-st-src-main-ml-8455698) | `src/main.ml:2503` | 26 | 25 | 4 | 3 | 1 | 1728.63 | 45.93 |
| [`_assistant_append`](File-src-main-ml-186468670.md#function-function-assistant-append-function-assistant-append-st-role-text-src-main-ml-260957019) | `src/main.ml:1261` | 8 | 10 | 6 | 5 | 1 | 422.59 | 61.11 |
| [`_assistant_diagnostics_text`](File-src-main-ml-186468670.md#function-function-assistant-diagnostics-text-function-assistant-diagnostics-text-st-src-main-ml-2071938194) | `src/main.ml:1401` | 28 | 26 | 9 | 14 | 3 | 1393.31 | 45.21 |
| [`_assistant_execute_tool_call`](File-src-main-ml-186468670.md#function-function-assistant-execute-tool-call-function-assistant-execute-tool-call-st-call-src-main-ml-1969974418) | `src/main.ml:1506` | 48 | 38 | 17 | 19 | 2 | 2998.26 | 36.69 |
| [`_assistant_execute_tool_calls`](File-src-main-ml-186468670.md#function-function-assistant-execute-tool-calls-function-assistant-execute-tool-calls-st-calls-src-main-ml-439741637) | `src/main.ml:1558` | 20 | 18 | 6 | 7 | 2 | 764.32 | 50.62 |
| [`_assistant_json_arg`](File-src-main-ml-186468670.md#function-function-assistant-json-arg-function-assistant-json-arg-args-name-src-main-ml-963833491) | `src/main.ml:1279` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`_assistant_path_inside_project`](File-src-main-ml-186468670.md#function-function-assistant-path-inside-project-function-assistant-path-inside-project-st-path-src-main-ml-628246135) | `src/main.ml:1286` | 13 | 13 | 9 | 9 | 2 | 665.24 | 54.72 |
| [`_assistant_references_text`](File-src-main-ml-186468670.md#function-function-assistant-references-text-function-assistant-references-text-st-word-src-main-ml-2065973894) | `src/main.ml:1452` | 19 | 18 | 8 | 8 | 2 | 1119.39 | 49.68 |
| [`_assistant_replace_in_project_file`](File-src-main-ml-186468670.md#function-function-assistant-replace-in-project-file-function-assistant-replace-in-project-file-st-rel-path-old-text-new-text-src-main-ml-325833132) | `src/main.ml:1373` | 18 | 24 | 10 | 9 | 1 | 1689.37 | 48.67 |
| [`_assistant_resolve_project_tool_path`](File-src-main-ml-186468670.md#function-function-assistant-resolve-project-tool-path-function-assistant-resolve-project-tool-path-st-rel-path-src-main-ml-1278915215) | `src/main.ml:1308` | 8 | 9 | 5 | 4 | 1 | 512.93 | 60.65 |
| [`_assistant_selection_text`](File-src-main-ml-186468670.md#function-function-assistant-selection-text-function-assistant-selection-text-st-src-main-ml-848158542) | `src/main.ml:1474` | 28 | 32 | 11 | 10 | 1 | 1710.56 | 44.31 |
| [`_assistant_send`](File-src-main-ml-186468670.md#function-function-assistant-send-function-assistant-send-st-src-main-ml-775016238) | `src/main.ml:1596` | 62 | 49 | 19 | 25 | 3 | 3046.05 | 33.95 |
| [`_assistant_show_context`](File-src-main-ml-186468670.md#function-function-assistant-show-context-function-assistant-show-context-st-src-main-ml-2096636560) | `src/main.ml:1661` | 4 | 2 | 1 | 0 | 0 | 92.51 | 72.96 |
| [`_assistant_symbols_text`](File-src-main-ml-186468670.md#function-function-assistant-symbols-text-function-assistant-symbols-text-st-query-src-main-ml-434226332) | `src/main.ml:1434` | 14 | 14 | 7 | 7 | 2 | 915.76 | 53.32 |
| [`_assistant_sync_written_file`](File-src-main-ml-186468670.md#function-function-assistant-sync-written-file-function-assistant-sync-written-file-st-path-text-src-main-ml-1955420686) | `src/main.ml:1329` | 20 | 19 | 6 | 9 | 2 | 889.89 | 50.16 |
| [`_assistant_tool_context`](File-src-main-ml-186468670.md#function-function-assistant-tool-context-function-assistant-tool-context-st-src-main-ml-1205491374) | `src/main.ml:1272` | 3 | 1 | 1 | 0 | 0 | 211.77 | 73.17 |
| [`_assistant_write_project_file`](File-src-main-ml-186468670.md#function-function-assistant-write-project-file-function-assistant-write-project-file-st-rel-path-content-src-main-ml-1077274930) | `src/main.ml:1354` | 13 | 16 | 6 | 5 | 1 | 960.61 | 54.01 |
| [`_assistant_write_tools_enabled`](File-src-main-ml-186468670.md#function-function-assistant-write-tools-enabled-function-assistant-write-tools-enabled-st-src-main-ml-1874810510) | `src/main.ml:1319` | 5 | 4 | 2 | 1 | 1 | 165 | 68.96 |
| [`_autocomplete`](File-src-main-ml-186468670.md#function-function-autocomplete-function-autocomplete-st-src-main-ml-1355203952) | `src/main.ml:6013` | 40 | 36 | 14 | 23 | 4 | 2626.52 | 39.23 |
| [`_basename`](File-src-main-ml-186468670.md#function-function-basename-function-basename-path-src-main-ml-1671612980) | `src/main.ml:820` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`_build_project`](File-src-main-ml-186468670.md#function-function-build-project-function-build-project-st-src-main-ml-817561290) | `src/main.ml:3810` | 10 | 9 | 4 | 3 | 1 | 413.64 | 59.33 |
| [`_caret_status_text`](File-src-main-ml-186468670.md#function-function-caret-status-text-function-caret-status-text-st-src-main-ml-1924560030) | `src/main.ml:8632` | 12 | 13 | 5 | 4 | 1 | 582.52 | 56.42 |
| [`_check_editor_dirty`](File-src-main-ml-186468670.md#function-function-check-editor-dirty-function-check-editor-dirty-st-src-main-ml-2093041946) | `src/main.ml:3080` | 24 | 21 | 11 | 14 | 3 | 1021.48 | 47.34 |
| [`_clean_project`](File-src-main-ml-186468670.md#function-function-clean-project-function-clean-project-st-src-main-ml-1882043930) | `src/main.ml:4234` | 7 | 4 | 2 | 1 | 1 | 184.48 | 65.43 |
| [`_close_all_tabs`](File-src-main-ml-186468670.md#function-function-close-all-tabs-function-close-all-tabs-st-src-main-ml-236750150) | `src/main.ml:7962` | 36 | 36 | 3 | 2 | 1 | 1382.21 | 43.66 |
| [`_close_current_tab`](File-src-main-ml-186468670.md#function-function-close-current-tab-function-close-current-tab-st-src-main-ml-1932962966) | `src/main.ml:7900` | 3 | 1 | 1 | 0 | 0 | 55.35 | 77.25 |
| [`_close_other_tabs`](File-src-main-ml-186468670.md#function-function-close-other-tabs-function-close-other-tabs-st-src-main-ml-2031262628) | `src/main.ml:7906` | 52 | 58 | 22 | 22 | 2 | 3099.47 | 35.16 |
| [`_close_tab`](File-src-main-ml-186468670.md#function-function-close-tab-function-close-tab-st-idx-src-main-ml-1621358731) | `src/main.ml:7814` | 78 | 94 | 25 | 31 | 2 | 4973.38 | 29.48 |
| [`_command_palette_ids`](File-src-main-ml-186468670.md#function-function-command-palette-ids-function-command-palette-ids-src-main-ml-1880811487) | `src/main.ml:6057` | 19 | 1 | 1 | 0 | 0 | 2347.44 | 48.37 |
| [`_compile_source`](File-src-main-ml-186468670.md#function-function-compile-source-function-compile-source-st-mode-src-main-ml-836485343) | `src/main.ml:3659` | 28 | 23 | 4 | 3 | 1 | 1110.69 | 46.57 |
| [`_compiler_log`](File-src-main-ml-186468670.md#function-function-compiler-log-function-compiler-log-st-value-activate-src-main-ml-1142815112) | `src/main.ml:1089` | 9 | 9 | 3 | 2 | 1 | 291.43 | 61.52 |
| [`_compiling`](File-src-main-ml-186468670.md#function-function-compiling-function-compiling-mode-src-main-ml-1331167490) | `src/main.ml:1083` | 3 | 1 | 1 | 0 | 0 | 121.11 | 74.87 |
| [`_completion_display_text`](File-src-main-ml-186468670.md#function-function-completion-display-text-function-completion-display-text-st-item-src-main-ml-515642563) | `src/main.ml:5903` | 9 | 7 | 6 | 6 | 2 | 408.63 | 60.09 |
| [`_completion_insert_text`](File-src-main-ml-186468670.md#function-function-completion-insert-text-function-completion-insert-text-item-prefix-src-main-ml-1807631268) | `src/main.ml:5916` | 10 | 10 | 9 | 8 | 1 | 568.38 | 57.69 |
| [`_completion_item_label`](File-src-main-ml-186468670.md#function-function-completion-item-label-function-completion-item-label-item-src-main-ml-2080472914) | `src/main.ml:5890` | 9 | 9 | 6 | 7 | 2 | 301.6 | 61.02 |
| [`_confirm_close`](File-src-main-ml-186468670.md#function-function-confirm-close-function-confirm-close-st-only-1-keep-1-src-main-ml-636365651) | `src/main.ml:3360` | 35 | 33 | 14 | 19 | 2 | 1726.72 | 41.77 |
| [`_copy_path_recursive`](File-src-main-ml-186468670.md#function-function-copy-path-recursive-function-copy-path-recursive-src-dest-src-main-ml-207467447) | `src/main.ml:8134` | 23 | 21 | 10 | 19 | 4 | 987.67 | 47.98 |
| [`_copy_tree_item`](File-src-main-ml-186468670.md#function-function-copy-tree-item-function-copy-tree-item-st-src-main-ml-1550352320) | `src/main.ml:8453` | 7 | 7 | 4 | 3 | 1 | 317.29 | 63.51 |
| [`_create_markdown_view`](File-src-main-ml-186468670.md#function-function-create-markdown-view-function-create-markdown-view-st-src-main-ml-1132134868) | `src/main.ml:986` | 9 | 8 | 2 | 1 | 1 | 340.06 | 61.19 |
| [`_create_menus`](File-src-main-ml-186468670.md#function-function-create-menus-function-create-menus-src-main-ml-1273555695) | `src/main.ml:2557` | 175 | 173 | 1 | 0 | 0 | 19454.77 | 20.9 |
| [`_create_state`](File-src-main-ml-186468670.md#function-function-create-state-function-create-state-root-src-main-ml-1123921625) | `src/main.ml:7587` | 103 | 99 | 14 | 13 | 1 | 12354.78 | 25.56 |
| [`_ctrl_down`](File-src-main-ml-186468670.md#function-function-ctrl-down-function-ctrl-down-src-main-ml-976891319) | `src/main.ml:7728` | 3 | 1 | 1 | 0 | 0 | 49.83 | 77.57 |
| [`_current_nav_location`](File-src-main-ml-186468670.md#function-function-current-nav-location-function-current-nav-location-st-src-main-ml-600292210) | `src/main.ml:1679` | 13 | 16 | 9 | 8 | 1 | 792.23 | 54.19 |
| [`_debug_breakpoint_key`](File-src-main-ml-186468670.md#function-function-debug-breakpoint-key-function-debug-breakpoint-key-st-file-line-no-src-main-ml-277471536) | `src/main.ml:3885` | 3 | 1 | 1 | 0 | 0 | 129.27 | 74.67 |
| [`_debug_condition`](File-src-main-ml-186468670.md#function-function-debug-condition-function-debug-condition-st-src-main-ml-414647558) | `src/main.ml:3866` | 14 | 18 | 7 | 6 | 1 | 1248.58 | 52.38 |
| [`_debug_dir`](File-src-main-ml-186468670.md#function-function-debug-dir-function-debug-dir-st-src-main-ml-256246982) | `src/main.ml:3839` | 3 | 1 | 1 | 0 | 0 | 76.15 | 76.28 |
| [`_debug_inspect`](File-src-main-ml-186468670.md#function-function-debug-inspect-function-debug-inspect-st-src-main-ml-32082962) | `src/main.ml:3852` | 11 | 11 | 8 | 9 | 2 | 875.89 | 55.6 |
| [`_debug_line_numbers_text`](File-src-main-ml-186468670.md#function-function-debug-line-numbers-text-function-debug-line-numbers-text-st-first-count-src-main-ml-632644601) | `src/main.ml:8579` | 21 | 22 | 12 | 19 | 4 | 1156.49 | 48.09 |
| [`_debug_poll_break`](File-src-main-ml-186468670.md#function-function-debug-poll-break-function-debug-poll-break-st-log-text-src-main-ml-23145374) | `src/main.ml:4392` | 24 | 28 | 12 | 12 | 2 | 1476 | 46.09 |
| [`_debug_resume`](File-src-main-ml-186468670.md#function-function-debug-resume-function-debug-resume-st-command-src-main-ml-338838361) | `src/main.ml:4012` | 9 | 9 | 5 | 4 | 1 | 517.97 | 59.51 |
| [`_debug_runner`](File-src-main-ml-186468670.md#function-function-debug-runner-function-debug-runner-src-main-ml-1127295133) | `src/main.ml:3939` | 5 | 3 | 1 | 0 | 0 | 133.44 | 69.74 |
| [`_debug_settings`](File-src-main-ml-186468670.md#function-function-debug-settings-function-debug-settings-st-src-main-ml-848055558) | `src/main.ml:3845` | 4 | 2 | 1 | 0 | 0 | 79.95 | 73.41 |
| [`_debug_show_breakpoints`](File-src-main-ml-186468670.md#function-function-debug-show-breakpoints-function-debug-show-breakpoints-st-src-main-ml-680379680) | `src/main.ml:4082` | 23 | 24 | 6 | 8 | 2 | 1294.61 | 47.7 |
| [`_debug_show_stack`](File-src-main-ml-186468670.md#function-function-debug-show-stack-function-debug-show-stack-st-src-main-ml-1611878760) | `src/main.ml:4024` | 35 | 33 | 12 | 20 | 4 | 1844.5 | 41.84 |
| [`_debug_show_variables`](File-src-main-ml-186468670.md#function-function-debug-show-variables-function-debug-show-variables-st-src-main-ml-1902089318) | `src/main.ml:4063` | 16 | 15 | 4 | 3 | 1 | 716.27 | 53.2 |
| [`_debug_source_path`](File-src-main-ml-186468670.md#function-function-debug-source-path-function-debug-source-path-st-path-src-main-ml-1544807559) | `src/main.ml:3892` | 6 | 7 | 7 | 6 | 1 | 407 | 63.81 |
| [`_debug_start`](File-src-main-ml-186468670.md#function-function-debug-start-function-debug-start-st-native-false-generated-false-snapshots-false-src-main-ml-42025605) | `src/main.ml:3952` | 50 | 56 | 22 | 29 | 3 | 3648.05 | 35.04 |
| [`_debug_toggle_breakpoint`](File-src-main-ml-186468670.md#function-function-debug-toggle-breakpoint-function-debug-toggle-breakpoint-st-src-main-ml-599367134) | `src/main.ml:3916` | 21 | 21 | 9 | 11 | 3 | 1318.05 | 48.1 |
| [`_default_root`](File-src-main-ml-186468670.md#function-function-default-root-function-default-root-args-src-main-ml-312573278) | `src/main.ml:9855` | 8 | 7 | 7 | 6 | 1 | 383.78 | 61.26 |
| [`_delete_path_recursive`](File-src-main-ml-186468670.md#function-function-delete-path-recursive-function-delete-path-recursive-path-src-main-ml-2062469630) | `src/main.ml:8161` | 17 | 16 | 9 | 16 | 4 | 730.42 | 51.9 |
| [`_delete_tree_item`](File-src-main-ml-186468670.md#function-function-delete-tree-item-function-delete-tree-item-st-src-main-ml-778002360) | `src/main.ml:8438` | 12 | 14 | 6 | 5 | 1 | 678.28 | 55.83 |
| [`_design_form`](File-src-main-ml-186468670.md#function-function-design-form-function-design-form-st-path-src-main-ml-1520914519) | `src/main.ml:2920` | 20 | 17 | 6 | 7 | 2 | 1144.05 | 49.4 |
| [`_destroy_all_markdown_views`](File-src-main-ml-186468670.md#function-function-destroy-all-markdown-views-function-destroy-all-markdown-views-st-src-main-ml-559407690) | `src/main.ml:1006` | 7 | 5 | 3 | 2 | 1 | 152.93 | 65.87 |
| [`_destroy_markdown_view`](File-src-main-ml-186468670.md#function-function-destroy-markdown-view-function-destroy-markdown-view-view-src-main-ml-706470744) | `src/main.ml:1000` | 3 | 2 | 2 | 1 | 1 | 75.28 | 76.18 |
| [`_diagnostic_near_log_line`](File-src-main-ml-186468670.md#function-function-diagnostic-near-log-line-function-diagnostic-near-log-line-lines-line-idx-src-main-ml-321296060) | `src/main.ml:1895` | 15 | 18 | 10 | 10 | 2 | 743.4 | 52.9 |
| [`_dirty_tab_names`](File-src-main-ml-186468670.md#function-function-dirty-tab-names-function-dirty-tab-names-st-src-main-ml-1958523406) | `src/main.ml:3324` | 13 | 13 | 9 | 13 | 3 | 630.73 | 54.89 |
| [`_display_to_source_line`](File-src-main-ml-186468670.md#function-function-display-to-source-line-function-display-to-source-line-text-folds-display-line-src-main-ml-578233489) | `src/main.ml:2058` | 20 | 19 | 7 | 8 | 2 | 620.67 | 51.12 |
| [`_edit_copy`](File-src-main-ml-186468670.md#function-function-edit-copy-function-edit-copy-st-src-main-ml-933702714) | `src/main.ml:7450` | 5 | 3 | 1 | 0 | 0 | 89.62 | 70.95 |
| [`_edit_cut`](File-src-main-ml-186468670.md#function-function-edit-cut-function-edit-cut-st-src-main-ml-1319391898) | `src/main.ml:7441` | 6 | 4 | 1 | 0 | 0 | 118.03 | 68.38 |
| [`_edit_paste`](File-src-main-ml-186468670.md#function-function-edit-paste-function-edit-paste-st-src-main-ml-1669736348) | `src/main.ml:7458` | 6 | 4 | 1 | 0 | 0 | 118.03 | 68.38 |
| [`_edit_redo`](File-src-main-ml-186468670.md#function-function-edit-redo-function-edit-redo-st-src-main-ml-79510078) | `src/main.ml:7530` | 18 | 21 | 8 | 7 | 1 | 1162.24 | 50.08 |
| [`_edit_select_all`](File-src-main-ml-186468670.md#function-function-edit-select-all-function-edit-select-all-st-src-main-ml-2037089086) | `src/main.ml:7467` | 5 | 3 | 1 | 0 | 0 | 89.62 | 70.95 |
| [`_edit_undo`](File-src-main-ml-186468670.md#function-function-edit-undo-function-edit-undo-st-src-main-ml-2128150322) | `src/main.ml:7509` | 18 | 21 | 8 | 7 | 1 | 1162.24 | 50.08 |
| [`_editor_command`](File-src-main-ml-186468670.md#function-function-editor-command-function-editor-command-st-id-src-main-ml-724408305) | `src/main.ml:5771` | 22 | 23 | 10 | 9 | 1 | 1364.4 | 47.42 |
| [`_editor_display_text`](File-src-main-ml-186468670.md#function-function-editor-display-text-function-editor-display-text-text-src-main-ml-1839864682) | `src/main.ml:1952` | 4 | 2 | 1 | 0 | 0 | 93.77 | 72.92 |
| [`_editor_replace`](File-src-main-ml-186468670.md#function-function-editor-replace-function-editor-replace-st-value-caret-src-main-ml-1383489208) | `src/main.ml:5682` | 10 | 9 | 2 | 1 | 1 | 456.65 | 59.29 |
| [`_editor_search`](File-src-main-ml-186468670.md#function-function-editor-search-function-editor-search-st-id-src-main-ml-1763221053) | `src/main.ml:5709` | 31 | 33 | 12 | 13 | 2 | 2448.02 | 42.12 |
| [`_effective_compiler`](File-src-main-ml-186468670.md#function-function-effective-compiler-function-effective-compiler-st-src-main-ml-1703856018) | `src/main.ml:2496` | 4 | 3 | 3 | 2 | 1 | 164.23 | 70.95 |
| [`_ensure_markdown_view_slots`](File-src-main-ml-186468670.md#function-function-ensure-markdown-view-slots-function-ensure-markdown-view-slots-st-src-main-ml-1258654872) | `src/main.ml:1016` | 17 | 16 | 8 | 7 | 1 | 730.72 | 52.03 |
| [`_entry_file`](File-src-main-ml-186468670.md#function-function-entry-file-function-entry-file-p-src-main-ml-1659885693) | `src/main.ml:2758` | 9 | 8 | 5 | 5 | 2 | 331.71 | 60.86 |
| [`_find_fold_end`](File-src-main-ml-186468670.md#function-function-find-fold-end-function-find-fold-end-lines-start-line-src-main-ml-1195746453) | `src/main.ml:2012` | 18 | 18 | 9 | 12 | 3 | 656.55 | 51.68 |
| [`_find_next`](File-src-main-ml-186468670.md#function-function-find-next-function-find-next-st-src-main-ml-1072890150) | `src/main.ml:7366` | 4 | 3 | 3 | 2 | 1 | 168.56 | 70.87 |
| [`_find_next_in_editor`](File-src-main-ml-186468670.md#function-function-find-next-in-editor-function-find-next-in-editor-st-query-src-main-ml-1321585178) | `src/main.ml:7263` | 25 | 29 | 11 | 10 | 1 | 1376.34 | 46.05 |
| [`_find_references`](File-src-main-ml-186468670.md#function-function-find-references-function-find-references-st-src-main-ml-1292080110) | `src/main.ml:6998` | 27 | 29 | 9 | 9 | 2 | 1726.96 | 44.9 |
| [`_find_symbol`](File-src-main-ml-186468670.md#function-function-find-symbol-function-find-symbol-index-name-src-main-ml-1841440104) | `src/main.ml:7386` | 18 | 20 | 10 | 13 | 2 | 865.91 | 50.7 |
| [`_find_workspace_tool`](File-src-main-ml-186468670.md#function-function-find-workspace-tool-function-find-workspace-tool-st-relative-path-src-main-ml-634076952) | `src/main.ml:3438` | 27 | 23 | 11 | 17 | 3 | 1135.8 | 45.9 |
| [`_first_project_file`](File-src-main-ml-186468670.md#function-function-first-project-file-function-first-project-file-p-src-main-ml-377292685) | `src/main.ml:2743` | 11 | 9 | 8 | 8 | 2 | 496.31 | 57.33 |
| [`_fold_end_at`](File-src-main-ml-186468670.md#function-function-fold-end-at-function-fold-end-at-folds-source-line-src-main-ml-126617131) | `src/main.ml:1979` | 5 | 4 | 2 | 1 | 1 | 151.62 | 69.21 |
| [`_fold_end_kind`](File-src-main-ml-186468670.md#function-function-fold-end-kind-function-fold-end-kind-line-src-main-ml-1508690901) | `src/main.ml:1999` | 9 | 12 | 6 | 5 | 1 | 332.84 | 60.72 |
| [`_fold_index_at`](File-src-main-ml-186468670.md#function-function-fold-index-at-function-fold-index-at-folds-source-line-src-main-ml-732935307) | `src/main.ml:1966` | 8 | 7 | 6 | 6 | 2 | 345 | 61.72 |
| [`_fold_start_kind`](File-src-main-ml-186468670.md#function-function-fold-start-kind-function-fold-start-kind-line-src-main-ml-267904513) | `src/main.ml:1987` | 9 | 12 | 7 | 6 | 1 | 544.79 | 59.08 |
| [`_follow_markdown_link`](File-src-main-ml-186468670.md#function-function-follow-markdown-link-function-follow-markdown-link-st-x-y-src-main-ml-687350089) | `src/main.ml:3005` | 31 | 34 | 16 | 16 | 2 | 1982.56 | 42.23 |
| [`_format_build_log`](File-src-main-ml-186468670.md#function-function-format-build-log-function-format-build-log-st-log-text-running-exit-code-src-main-ml-1097486985) | `src/main.ml:4313` | 74 | 62 | 31 | 34 | 2 | 3539.87 | 30.21 |
| [`_format_current`](File-src-main-ml-186468670.md#function-function-format-current-function-format-current-st-src-main-ml-1359701830) | `src/main.ml:5695` | 10 | 11 | 6 | 5 | 1 | 744.7 | 57.27 |
| [`_generate_minidoc`](File-src-main-ml-186468670.md#function-function-generate-minidoc-function-generate-minidoc-st-src-main-ml-842647414) | `src/main.ml:3546` | 46 | 41 | 14 | 23 | 3 | 2974.74 | 37.52 |
| [`_generate_pixels_catalog`](File-src-main-ml-186468670.md#function-function-generate-pixels-catalog-function-generate-pixels-catalog-st-preview-src-main-ml-1824888726) | `src/main.ml:3529` | 14 | 16 | 5 | 4 | 1 | 853.44 | 53.8 |
| [`_git_commit_dialog`](File-src-main-ml-186468670.md#function-function-git-commit-dialog-function-git-commit-dialog-st-src-main-ml-961948934) | `src/main.ml:9185` | 50 | 62 | 22 | 47 | 4 | 3485.62 | 35.18 |
| [`_git_selected_file`](File-src-main-ml-186468670.md#function-function-git-selected-file-function-git-selected-file-st-src-main-ml-302998110) | `src/main.ml:8985` | 8 | 7 | 6 | 6 | 2 | 380 | 61.43 |
| [`_git_show_diff`](File-src-main-ml-186468670.md#function-function-git-show-diff-function-git-show-diff-st-staged-src-main-ml-172459936) | `src/main.ml:9103` | 19 | 24 | 9 | 9 | 2 | 1220.04 | 49.28 |
| [`_git_show_history`](File-src-main-ml-186468670.md#function-function-git-show-history-function-git-show-history-st-src-main-ml-1097244222) | `src/main.ml:9157` | 25 | 22 | 5 | 5 | 2 | 1236.03 | 47.18 |
| [`_git_show_status`](File-src-main-ml-186468670.md#function-function-git-show-status-function-git-show-status-st-src-main-ml-691273686) | `src/main.ml:8996` | 31 | 32 | 9 | 15 | 3 | 1793.18 | 43.48 |
| [`_git_stage_selected`](File-src-main-ml-186468670.md#function-function-git-stage-selected-function-git-stage-selected-st-src-main-ml-877826566) | `src/main.ml:9125` | 15 | 20 | 7 | 6 | 1 | 1049.4 | 52.25 |
| [`_git_unstage_selected`](File-src-main-ml-186468670.md#function-function-git-unstage-selected-function-git-unstage-selected-st-src-main-ml-1955988232) | `src/main.ml:9143` | 11 | 13 | 5 | 4 | 1 | 661.24 | 56.86 |
| [`_git_workbench`](File-src-main-ml-186468670.md#function-function-git-workbench-function-git-workbench-st-id-src-main-ml-587881509) | `src/main.ml:9031` | 66 | 76 | 32 | 49 | 3 | 4717.36 | 30.28 |
| [`_goto_bookmark`](File-src-main-ml-186468670.md#function-function-goto-bookmark-function-goto-bookmark-st-step-src-main-ml-531822804) | `src/main.ml:1821` | 27 | 28 | 14 | 20 | 3 | 1520.5 | 44.61 |
| [`_goto_definition`](File-src-main-ml-186468670.md#function-function-goto-definition-function-goto-definition-st-src-main-ml-1142371270) | `src/main.ml:7408` | 30 | 27 | 9 | 14 | 4 | 2300.46 | 43.03 |
| [`_goto_line_col`](File-src-main-ml-186468670.md#function-function-goto-line-col-function-goto-line-col-st-line-no-col-no-src-main-ml-896558158) | `src/main.ml:7124` | 5 | 3 | 1 | 0 | 0 | 175.14 | 68.91 |
| [`_goto_line_number`](File-src-main-ml-186468670.md#function-function-goto-line-number-function-goto-line-number-st-line-no-src-main-ml-889140700) | `src/main.ml:7133` | 3 | 1 | 1 | 0 | 0 | 62.27 | 76.89 |
| [`_guard_no_dirty`](File-src-main-ml-186468670.md#function-function-guard-no-dirty-function-guard-no-dirty-st-action-name-src-main-ml-1943146140) | `src/main.ml:3348` | 7 | 6 | 2 | 1 | 1 | 263.22 | 64.35 |
| [`_handle_command`](File-src-main-ml-186468670.md#function-function-handle-command-function-handle-command-st-msg-src-main-ml-1588832023) | `src/main.ml:9412` | 21 | 19 | 15 | 14 | 1 | 1110.92 | 47.81 |
| [`_handle_context_menu`](File-src-main-ml-186468670.md#function-function-handle-context-menu-function-handle-context-menu-st-src-main-ml-281597994) | `src/main.ml:8968` | 4 | 2 | 1 | 0 | 0 | 135.93 | 71.79 |
| [`_handle_context_menu_at`](File-src-main-ml-186468670.md#function-function-handle-context-menu-at-function-handle-context-menu-at-st-mx-my-src-main-ml-1767988033) | `src/main.ml:8962` | 3 | 1 | 1 | 0 | 0 | 78.87 | 76.18 |
| [`_handle_context_menu_at_force`](File-src-main-ml-186468670.md#function-function-handle-context-menu-at-force-function-handle-context-menu-at-force-st-mx-my-force-src-main-ml-1819419538) | `src/main.ml:8938` | 18 | 19 | 15 | 16 | 2 | 1197.22 | 49.05 |
| [`_handle_hotkeys`](File-src-main-ml-186468670.md#function-function-handle-hotkeys-function-handle-hotkeys-st-src-main-ml-24960216) | `src/main.ml:9556` | 54 | 92 | 89 | 90 | 2 | 5787.43 | 23.89 |
| [`_handle_set_cursor`](File-src-main-ml-186468670.md#function-function-handle-set-cursor-function-handle-set-cursor-st-msg-src-main-ml-1525399997) | `src/main.ml:9469` | 30 | 20 | 10 | 11 | 2 | 972.06 | 45.51 |
| [`_handle_syscommand`](File-src-main-ml-186468670.md#function-function-handle-syscommand-function-handle-syscommand-st-msg-src-main-ml-635825021) | `src/main.ml:9527` | 24 | 18 | 5 | 4 | 1 | 640.64 | 49.57 |
| [`_handle_tab_selection`](File-src-main-ml-186468670.md#function-function-handle-tab-selection-function-handle-tab-selection-st-src-main-ml-1548112314) | `src/main.ml:7770` | 8 | 9 | 5 | 4 | 1 | 390 | 61.48 |
| [`_handle_window_button`](File-src-main-ml-186468670.md#function-function-handle-window-button-function-handle-window-button-st-hit-src-main-ml-1023682507) | `src/main.ml:9503` | 20 | 13 | 5 | 5 | 2 | 514.95 | 51.96 |
| [`_has_dirty_tabs`](File-src-main-ml-186468670.md#function-function-has-dirty-tabs-function-has-dirty-tabs-st-src-main-ml-1928797524) | `src/main.ml:3341` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`_has_disabled_phase`](File-src-main-ml-186468670.md#function-function-has-disabled-phase-function-has-disabled-phase-phases-name-src-main-ml-800134386) | `src/main.ml:1190` | 7 | 6 | 5 | 5 | 2 | 264.4 | 63.93 |
| [`_has_open_path_under`](File-src-main-ml-186468670.md#function-function-has-open-path-under-function-has-open-path-under-st-path-src-main-ml-1207731887) | `src/main.ml:8094` | 7 | 6 | 5 | 5 | 2 | 232.19 | 64.33 |
| [`_hide_autocomplete`](File-src-main-ml-186468670.md#function-function-hide-autocomplete-function-hide-autocomplete-st-src-main-ml-350476678) | `src/main.ml:5837` | 7 | 5 | 1 | 0 | 0 | 153.73 | 66.12 |
| [`_hide_markdown_views_except`](File-src-main-ml-186468670.md#function-function-hide-markdown-views-except-function-hide-markdown-views-except-st-keep-idx-src-main-ml-25152705) | `src/main.ml:1037` | 9 | 9 | 6 | 6 | 2 | 413.64 | 60.06 |
| [`_initial_find_text`](File-src-main-ml-186468670.md#function-function-initial-find-text-function-initial-find-text-st-src-main-ml-1869683366) | `src/main.ml:7249` | 10 | 11 | 6 | 5 | 1 | 552.2 | 58.18 |
| [`_initial_symbol_search_text`](File-src-main-ml-186468670.md#function-function-initial-symbol-search-text-function-initial-symbol-search-text-st-src-main-ml-142189424) | `src/main.ml:6506` | 8 | 8 | 4 | 3 | 1 | 351.75 | 61.93 |
| [`_inline_action`](File-src-main-ml-186468670.md#function-function-inline-action-function-inline-action-st-fix-mode-src-main-ml-402249915) | `src/main.ml:5799` | 35 | 38 | 10 | 10 | 2 | 2583.36 | 41.08 |
| [`_invalidate_highlight`](File-src-main-ml-186468670.md#function-function-invalidate-highlight-function-invalidate-highlight-st-src-main-ml-2127992256) | `src/main.ml:934` | 8 | 6 | 1 | 0 | 0 | 127.44 | 65.42 |
| [`_invalidate_markdown_view`](File-src-main-ml-186468670.md#function-function-invalidate-markdown-view-function-invalidate-markdown-view-st-idx-src-main-ml-1398792731) | `src/main.ml:1050` | 7 | 8 | 4 | 3 | 1 | 294.32 | 63.74 |
| [`_is_abs`](File-src-main-ml-186468670.md#function-function-is-abs-function-is-abs-path-src-main-ml-1295470934) | `src/main.ml:803` | 6 | 7 | 6 | 5 | 1 | 309.13 | 64.78 |
| [`_is_generated_editor_path`](File-src-main-ml-186468670.md#function-function-is-generated-editor-path-function-is-generated-editor-path-path-src-main-ml-1104378632) | `src/main.ml:860` | 4 | 3 | 2 | 1 | 1 | 78.87 | 73.32 |
| [`_is_markdown_path`](File-src-main-ml-186468670.md#function-function-is-markdown-path-function-is-markdown-path-path-src-main-ml-386481376) | `src/main.ml:846` | 5 | 4 | 2 | 1 | 1 | 203.56 | 68.32 |
| [`_is_readonly_tab_path`](File-src-main-ml-186468670.md#function-function-is-readonly-tab-path-function-is-readonly-tab-path-path-src-main-ml-610721950) | `src/main.ml:854` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`_is_test_file_path`](File-src-main-ml-186468670.md#function-function-is-test-file-path-function-is-test-file-path-path-src-main-ml-287009850) | `src/main.ml:4120` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`_is_virtual_doc_path`](File-src-main-ml-186468670.md#function-function-is-virtual-doc-path-function-is-virtual-doc-path-path-src-main-ml-1200992914) | `src/main.ml:840` | 3 | 1 | 1 | 0 | 0 | 92 | 75.71 |
| [`_is_word_char`](File-src-main-ml-186468670.md#function-function-is-word-char-function-is-word-char-ch-src-main-ml-1018606672) | `src/main.ml:5631` | 8 | 9 | 6 | 5 | 1 | 465.29 | 60.81 |
| [`_join_imports`](File-src-main-ml-186468670.md#function-function-join-imports-function-join-imports-imports-src-main-ml-530298815) | `src/main.ml:2545` | 9 | 8 | 5 | 5 | 2 | 314.04 | 61.03 |
| [`_jump_to_line_col`](File-src-main-ml-186468670.md#function-function-jump-to-line-col-function-jump-to-line-col-st-line-no-col-no-src-main-ml-1027528648) | `src/main.ml:7101` | 18 | 24 | 11 | 10 | 1 | 1008.36 | 50.11 |
| [`_key_pressed`](File-src-main-ml-186468670.md#function-function-key-pressed-function-key-pressed-st-vk-src-main-ml-744012791) | `src/main.ml:7715` | 7 | 8 | 3 | 2 | 1 | 302.86 | 63.79 |
| [`_language_help_path`](File-src-main-ml-186468670.md#function-function-language-help-path-function-language-help-path-st-src-main-ml-1596887068) | `src/main.ml:5525` | 5 | 4 | 2 | 1 | 1 | 180.09 | 68.69 |
| [`_language_snapshot`](File-src-main-ml-186468670.md#function-function-language-snapshot-function-language-snapshot-st-src-main-ml-503559694) | `src/main.ml:1394` | 4 | 2 | 1 | 0 | 0 | 120 | 72.17 |
| [`_layout`](File-src-main-ml-186468670.md#function-function-layout-function-layout-st-src-main-ml-191920880) | `src/main.ml:7701` | 10 | 7 | 3 | 2 | 1 | 389.4 | 59.64 |
| [`_line_label`](File-src-main-ml-186468670.md#function-function-line-label-function-line-label-line-no-marker-src-main-ml-1249255787) | `src/main.ml:8535` | 7 | 4 | 2 | 1 | 1 | 133.44 | 66.41 |
| [`_live_diagnostics_key`](File-src-main-ml-186468670.md#function-function-live-diagnostics-key-function-live-diagnostics-key-st-src-main-ml-1122687862) | `src/main.ml:8647` | 8 | 9 | 5 | 4 | 1 | 456.65 | 61.01 |
| [`_load_assistant_allow_insecure_tls`](File-src-main-ml-186468670.md#function-function-load-assistant-allow-insecure-tls-function-load-assistant-allow-insecure-tls-p-src-main-ml-858354285) | `src/main.ml:2406` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`_load_assistant_api_key`](File-src-main-ml-186468670.md#function-function-load-assistant-api-key-function-load-assistant-api-key-p-src-main-ml-1526661587) | `src/main.ml:2388` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`_load_assistant_api_key_env`](File-src-main-ml-186468670.md#function-function-load-assistant-api-key-env-function-load-assistant-api-key-env-p-src-main-ml-1049790111) | `src/main.ml:2382` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`_load_assistant_api_key_mode`](File-src-main-ml-186468670.md#function-function-load-assistant-api-key-mode-function-load-assistant-api-key-mode-p-src-main-ml-1414728929) | `src/main.ml:2376` | 3 | 1 | 1 | 0 | 0 | 89.86 | 75.78 |
| [`_load_assistant_base_url`](File-src-main-ml-186468670.md#function-function-load-assistant-base-url-function-load-assistant-base-url-p-src-main-ml-508941741) | `src/main.ml:2370` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`_load_assistant_model`](File-src-main-ml-186468670.md#function-function-load-assistant-model-function-load-assistant-model-p-src-main-ml-9244233) | `src/main.ml:2394` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`_load_assistant_provider`](File-src-main-ml-186468670.md#function-function-load-assistant-provider-function-load-assistant-provider-p-src-main-ml-966527369) | `src/main.ml:2364` | 3 | 1 | 1 | 0 | 0 | 89.86 | 75.78 |
| [`_load_assistant_tool_mode`](File-src-main-ml-186468670.md#function-function-load-assistant-tool-mode-function-load-assistant-tool-mode-p-src-main-ml-415087275) | `src/main.ml:2400` | 3 | 1 | 1 | 0 | 0 | 89.86 | 75.78 |
| [`_load_build_config`](File-src-main-ml-186468670.md#function-function-load-build-config-function-load-build-config-st-src-main-ml-1579889566) | `src/main.ml:2412` | 34 | 19 | 6 | 5 | 1 | 2001.81 | 42.67 |
| [`_load_build_extra_args`](File-src-main-ml-186468670.md#function-function-load-build-extra-args-function-load-build-extra-args-p-src-main-ml-1647935005) | `src/main.ml:2358` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`_load_build_keep_going`](File-src-main-ml-186468670.md#function-function-load-build-keep-going-function-load-build-keep-going-p-src-main-ml-1384310777) | `src/main.ml:2336` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`_load_build_max_errors`](File-src-main-ml-186468670.md#function-function-load-build-max-errors-function-load-build-max-errors-p-src-main-ml-1558007649) | `src/main.ml:2342` | 5 | 4 | 2 | 1 | 1 | 131.69 | 69.64 |
| [`_load_build_profile`](File-src-main-ml-186468670.md#function-function-load-build-profile-function-load-build-profile-p-src-main-ml-868623209) | `src/main.ml:2296` | 5 | 4 | 2 | 1 | 1 | 153.73 | 69.17 |
| [`_load_build_subsystem`](File-src-main-ml-186468670.md#function-function-load-build-subsystem-function-load-build-subsystem-p-src-main-ml-1499050301) | `src/main.ml:2350` | 5 | 4 | 3 | 2 | 1 | 176.42 | 68.62 |
| [`_load_compiler_path`](File-src-main-ml-186468670.md#function-function-load-compiler-path-function-load-compiler-path-p-src-main-ml-844049375) | `src/main.ml:2324` | 5 | 4 | 2 | 1 | 1 | 151.27 | 69.22 |
| [`_load_theme_mode`](File-src-main-ml-186468670.md#function-function-load-theme-mode-function-load-theme-mode-p-src-main-ml-2139519421) | `src/main.ml:2304` | 5 | 4 | 2 | 1 | 1 | 153.73 | 69.17 |
| [`_log_clear`](File-src-main-ml-186468670.md#function-function-log-clear-function-log-clear-st-src-main-ml-1544598422) | `src/main.ml:7571` | 6 | 5 | 2 | 1 | 1 | 171.3 | 67.12 |
| [`_log_copy`](File-src-main-ml-186468670.md#function-function-log-copy-function-log-copy-st-src-main-ml-235302320) | `src/main.ml:7551` | 7 | 6 | 2 | 1 | 1 | 193.26 | 65.29 |
| [`_log_diagnostic_at`](File-src-main-ml-186468670.md#function-function-log-diagnostic-at-function-log-diagnostic-at-st-x-y-src-main-ml-39743723) | `src/main.ml:1926` | 6 | 5 | 3 | 2 | 1 | 288.44 | 65.4 |
| [`_log_lines`](File-src-main-ml-186468670.md#function-function-log-lines-function-log-lines-text-src-main-ml-714716210) | `src/main.ml:1885` | 6 | 5 | 2 | 1 | 1 | 236.35 | 66.14 |
| [`_log_select_all`](File-src-main-ml-186468670.md#function-function-log-select-all-function-log-select-all-st-src-main-ml-1438328266) | `src/main.ml:7561` | 7 | 6 | 2 | 1 | 1 | 193.26 | 65.29 |
| [`_mark_active_dirty_pending`](File-src-main-ml-186468670.md#function-function-mark-active-dirty-pending-function-mark-active-dirty-pending-st-src-main-ml-40573402) | `src/main.ml:1060` | 18 | 15 | 6 | 5 | 1 | 646.29 | 52.13 |
| [`_markdown_view_is_live`](File-src-main-ml-186468670.md#function-function-markdown-view-is-live-function-markdown-view-is-live-view-src-main-ml-1243441284) | `src/main.ml:978` | 4 | 3 | 3 | 2 | 1 | 112.59 | 72.1 |
| [`_mask_secret`](File-src-main-ml-186468670.md#function-function-mask-secret-function-mask-secret-text-src-main-ml-221373266) | `src/main.ml:4928` | 5 | 5 | 4 | 3 | 1 | 249.12 | 67.43 |
| [`_minidoc_is_stale`](File-src-main-ml-186468670.md#function-function-minidoc-is-stale-function-minidoc-is-stale-st-path-src-main-ml-1614238197) | `src/main.ml:3600` | 21 | 22 | 15 | 22 | 4 | 1283.24 | 47.38 |
| [`_module_source`](File-src-main-ml-186468670.md#function-function-module-source-function-module-source-path-src-main-ml-680738110) | `src/main.ml:8118` | 5 | 4 | 2 | 1 | 1 | 166.91 | 68.92 |
| [`_mouse_over_log_diagnostic`](File-src-main-ml-186468670.md#function-function-mouse-over-log-diagnostic-function-mouse-over-log-diagnostic-st-x-y-src-main-ml-33962299) | `src/main.ml:1937` | 3 | 1 | 1 | 0 | 0 | 95.18 | 75.6 |
| [`_move_command_palette_selection`](File-src-main-ml-186468670.md#function-function-move-command-palette-selection-function-move-command-palette-selection-command-list-visible-ids-delta-src-main-ml-1530093710) | `src/main.ml:6121` | 8 | 11 | 6 | 5 | 1 | 440.92 | 60.98 |
| [`_navigate_back`](File-src-main-ml-186468670.md#function-function-navigate-back-function-navigate-back-st-src-main-ml-884770530) | `src/main.ml:1749` | 9 | 9 | 4 | 3 | 1 | 668.65 | 58.86 |
| [`_navigate_forward`](File-src-main-ml-186468670.md#function-function-navigate-forward-function-navigate-forward-st-src-main-ml-1880854766) | `src/main.ml:1761` | 9 | 9 | 4 | 3 | 1 | 668.65 | 58.86 |
| [`_new_project_create_from_dialog`](File-src-main-ml-186468670.md#function-function-new-project-create-from-dialog-function-new-project-create-from-dialog-dlg-name-edit-parent-edit-kind-combo-default-parent-src-main-ml-151921598) | `src/main.ml:4692` | 21 | 18 | 6 | 5 | 1 | 1005.38 | 49.33 |
| [`_new_standard_project`](File-src-main-ml-186468670.md#function-function-new-standard-project-function-new-standard-project-st-src-main-ml-2134624164) | `src/main.ml:4725` | 87 | 77 | 32 | 71 | 5 | 4974.53 | 27.5 |
| [`_new_tree_file`](File-src-main-ml-186468670.md#function-function-new-tree-file-function-new-tree-file-st-ext-ml-src-main-ml-792874741) | `src/main.ml:8183` | 9 | 8 | 2 | 1 | 1 | 423.73 | 60.52 |
| [`_new_tree_folder`](File-src-main-ml-186468670.md#function-function-new-tree-folder-function-new-tree-folder-st-src-main-ml-1977349258) | `src/main.ml:8208` | 8 | 7 | 2 | 1 | 1 | 298.06 | 62.71 |
| [`_new_tree_test_file`](File-src-main-ml-186468670.md#function-function-new-tree-test-file-function-new-tree-test-file-st-ext-ml-src-main-ml-2099472185) | `src/main.ml:8196` | 9 | 8 | 2 | 1 | 1 | 423.73 | 60.52 |
| [`_norm_path_key`](File-src-main-ml-186468670.md#function-function-norm-path-key-function-norm-path-key-path-src-main-ml-1469665026) | `src/main.ml:8069` | 5 | 4 | 2 | 1 | 1 | 169.46 | 68.88 |
| [`_normalize_editor_text`](File-src-main-ml-186468670.md#function-function-normalize-editor-text-function-normalize-editor-text-text-src-main-ml-1899146826) | `src/main.ml:1943` | 6 | 5 | 2 | 1 | 1 | 197.65 | 66.68 |
| [`_normalize_project_kind`](File-src-main-ml-186468670.md#function-function-normalize-project-kind-function-normalize-project-kind-value-src-main-ml-591124080) | `src/main.ml:4670` | 6 | 6 | 3 | 2 | 1 | 185.84 | 66.73 |
| [`_on_off`](File-src-main-ml-186468670.md#function-function-on-off-function-on-off-value-src-main-ml-946182698) | `src/main.ml:5044` | 4 | 3 | 2 | 1 | 1 | 55.35 | 74.39 |
| [`_open_assistant_settings_window`](File-src-main-ml-186468670.md#function-function-open-assistant-settings-window-function-open-assistant-settings-window-st-src-main-ml-303035896) | `src/main.ml:5159` | 99 | 89 | 31 | 75 | 4 | 8068.29 | 24.94 |
| [`_open_command_palette`](File-src-main-ml-186468670.md#function-function-open-command-palette-function-open-command-palette-st-src-main-ml-729060748) | `src/main.ml:6143` | 104 | 87 | 40 | 103 | 5 | 5779.41 | 24.28 |
| [`_open_compile_settings_window`](File-src-main-ml-186468670.md#function-function-open-compile-settings-window-function-open-compile-settings-window-st-src-main-ml-1999713518) | `src/main.ml:5383` | 124 | 108 | 41 | 104 | 5 | 9215.73 | 21.06 |
| [`_open_designer`](File-src-main-ml-186468670.md#function-function-open-designer-function-open-designer-st-src-main-ml-1404666314) | `src/main.ml:2903` | 13 | 14 | 6 | 6 | 2 | 595 | 55.47 |
| [`_open_file`](File-src-main-ml-186468670.md#function-function-open-file-function-open-file-st-path-restore-text-false-src-main-ml-1961348491) | `src/main.ml:2945` | 52 | 48 | 30 | 42 | 5 | 3898.17 | 33.39 |
| [`_open_file_structure_window`](File-src-main-ml-186468670.md#function-function-open-file-structure-window-function-open-file-structure-window-st-src-main-ml-1715576376) | `src/main.ml:6595` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`_open_find_window`](File-src-main-ml-186468670.md#function-function-open-find-window-function-open-find-window-st-src-main-ml-1508121906) | `src/main.ml:7291` | 67 | 58 | 28 | 57 | 4 | 3282.83 | 31.78 |
| [`_open_goto_line_window`](File-src-main-ml-186468670.md#function-function-open-goto-line-window-function-open-goto-line-window-st-src-main-ml-1249447094) | `src/main.ml:7152` | 77 | 67 | 32 | 69 | 5 | 4026.72 | 29.3 |
| [`_open_goto_symbol_window`](File-src-main-ml-186468670.md#function-function-open-goto-symbol-window-function-open-goto-symbol-window-st-src-main-ml-1726160226) | `src/main.ml:6517` | 70 | 60 | 26 | 55 | 4 | 3329.11 | 31.59 |
| [`_open_language_help`](File-src-main-ml-186468670.md#function-function-open-language-help-function-open-language-help-st-src-main-ml-824251998) | `src/main.ml:5533` | 7 | 7 | 3 | 2 | 1 | 366.61 | 63.21 |
| [`_open_language_help_search`](File-src-main-ml-186468670.md#function-function-open-language-help-search-function-open-language-help-search-st-src-main-ml-1552731006) | `src/main.ml:5557` | 66 | 56 | 26 | 55 | 4 | 3062.01 | 32.4 |
| [`_open_log_diagnostic_at`](File-src-main-ml-186468670.md#function-function-open-log-diagnostic-at-function-open-log-diagnostic-at-st-x-y-src-main-ml-2002806539) | `src/main.ml:1916` | 5 | 4 | 2 | 1 | 1 | 226.18 | 68 |
| [`_open_nav_location`](File-src-main-ml-186468670.md#function-function-open-nav-location-function-open-nav-location-st-loc-src-main-ml-1124933600) | `src/main.ml:1741` | 5 | 4 | 2 | 1 | 1 | 193.26 | 68.48 |
| [`_open_problem_location`](File-src-main-ml-186468670.md#function-function-open-problem-location-function-open-problem-location-st-file-line-no-col-no-src-main-ml-223425820) | `src/main.ml:1856` | 11 | 14 | 7 | 6 | 1 | 504.02 | 57.42 |
| [`_open_project_dialog`](File-src-main-ml-186468670.md#function-function-open-project-dialog-function-open-project-dialog-st-src-main-ml-508812574) | `src/main.ml:4662` | 5 | 4 | 3 | 2 | 1 | 180.94 | 68.54 |
| [`_open_project_file`](File-src-main-ml-186468670.md#function-function-open-project-file-function-open-project-file-st-path-src-main-ml-1162812783) | `src/main.ml:4579` | 80 | 80 | 10 | 10 | 2 | 4528.25 | 31.54 |
| [`_open_quick_open_window`](File-src-main-ml-186468670.md#function-function-open-quick-open-window-function-open-quick-open-window-st-src-main-ml-202808096) | `src/main.ml:6324` | 68 | 58 | 26 | 55 | 4 | 3275.42 | 31.91 |
| [`_open_result_selection`](File-src-main-ml-186468670.md#function-function-open-result-selection-function-open-result-selection-st-src-main-ml-725046766) | `src/main.ml:1870` | 12 | 15 | 11 | 10 | 1 | 819.24 | 54.58 |
| [`_open_selected_tree_file`](File-src-main-ml-186468670.md#function-function-open-selected-tree-file-function-open-selected-tree-file-st-src-main-ml-333962654) | `src/main.ml:7781` | 9 | 7 | 4 | 3 | 1 | 332.84 | 60.99 |
| [`_open_tree_file_at`](File-src-main-ml-186468670.md#function-function-open-tree-file-at-function-open-tree-file-at-st-mx-my-src-main-ml-429161815) | `src/main.ml:7758` | 9 | 10 | 4 | 3 | 1 | 485 | 59.84 |
| [`_open_tree_file_index`](File-src-main-ml-186468670.md#function-function-open-tree-file-index-function-open-tree-file-index-st-idx-src-main-ml-1187143927) | `src/main.ml:7745` | 8 | 9 | 5 | 4 | 1 | 347.83 | 61.83 |
| [`_open_virtual_tab`](File-src-main-ml-186468670.md#function-function-open-virtual-tab-function-open-virtual-tab-st-path-text-src-main-ml-2044004648) | `src/main.ml:3041` | 34 | 32 | 6 | 5 | 1 | 1815.75 | 42.97 |
| [`_panel_activate`](File-src-main-ml-186468670.md#function-function-panel-activate-function-panel-activate-st-tab-src-main-ml-1791944665) | `src/main.ml:1113` | 48 | 40 | 12 | 15 | 3 | 2699.59 | 37.69 |
| [`_paste_tree_item`](File-src-main-ml-186468670.md#function-function-paste-tree-item-function-paste-tree-item-st-src-main-ml-661176362) | `src/main.ml:8463` | 17 | 16 | 9 | 8 | 1 | 900.81 | 51.26 |
| [`_path_index`](File-src-main-ml-186468670.md#function-function-path-index-function-path-index-paths-path-src-main-ml-175101182) | `src/main.ml:827` | 9 | 10 | 6 | 6 | 2 | 361.37 | 60.47 |
| [`_perform_command`](File-src-main-ml-186468670.md#function-function-perform-command-function-perform-command-st-id-src-main-ml-1331466893) | `src/main.ml:9239` | 168 | 304 | 151 | 151 | 2 | 16499.33 | 1.62 |
| [`_perform_palette_command`](File-src-main-ml-186468670.md#function-function-perform-palette-command-function-perform-palette-command-st-id-src-main-ml-907337497) | `src/main.ml:6080` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`_phase_disabled`](File-src-main-ml-186468670.md#function-function-phase-disabled-function-phase-disabled-st-phase-src-main-ml-1786171641) | `src/main.ml:1230` | 3 | 1 | 1 | 0 | 0 | 74.01 | 76.37 |
| [`_pixels_sdk`](File-src-main-ml-186468670.md#function-function-pixels-sdk-function-pixels-sdk-src-main-ml-1434160513) | `src/main.ml:3493` | 11 | 10 | 5 | 5 | 2 | 489.69 | 57.78 |
| [`_pixels_tool`](File-src-main-ml-186468670.md#function-function-pixels-tool-function-pixels-tool-src-main-ml-1021076463) | `src/main.ml:3484` | 5 | 3 | 1 | 0 | 0 | 133.44 | 69.74 |
| [`_poll_build`](File-src-main-ml-186468670.md#function-function-poll-build-function-poll-build-st-src-main-ml-2014312196) | `src/main.ml:4419` | 99 | 93 | 46 | 86 | 5 | 6402.1 | 23.63 |
| [`_pop_nav_stack`](File-src-main-ml-186468670.md#function-function-pop-nav-stack-function-pop-nav-stack-stack-src-main-ml-134556125) | `src/main.ml:1719` | 8 | 6 | 4 | 3 | 1 | 263.22 | 62.81 |
| [`_pop_snapshot`](File-src-main-ml-186468670.md#function-function-pop-snapshot-function-pop-snapshot-stack-src-main-ml-206123363) | `src/main.ml:920` | 8 | 6 | 4 | 3 | 1 | 266.27 | 62.78 |
| [`_populate_api_key_mode_combo`](File-src-main-ml-186468670.md#function-function-populate-api-key-mode-combo-function-populate-api-key-mode-combo-key-mode-combo-mode-src-main-ml-1222477224) | `src/main.ml:5103` | 5 | 3 | 1 | 0 | 0 | 140.65 | 69.58 |
| [`_populate_project_tree`](File-src-main-ml-186468670.md#function-function-populate-project-tree-function-populate-project-tree-st-src-main-ml-1662014862) | `src/main.ml:3129` | 41 | 38 | 13 | 19 | 3 | 2324.98 | 39.5 |
| [`_populate_provider_combo`](File-src-main-ml-186468670.md#function-function-populate-provider-combo-function-populate-provider-combo-provider-combo-provider-src-main-ml-348447080) | `src/main.ml:5078` | 5 | 3 | 1 | 0 | 0 | 140.65 | 69.58 |
| [`_popup_command`](File-src-main-ml-186468670.md#function-function-popup-command-function-popup-command-st-menu-mx-my-src-main-ml-812835082) | `src/main.ml:8792` | 9 | 8 | 2 | 1 | 1 | 334.36 | 61.24 |
| [`_popup_existing_command`](File-src-main-ml-186468670.md#function-function-popup-existing-command-function-popup-existing-command-st-menu-mx-my-src-main-ml-1971134428) | `src/main.ml:8807` | 8 | 7 | 2 | 1 | 1 | 302.61 | 62.66 |
| [`_profile_compile_args`](File-src-main-ml-186468670.md#function-function-profile-compile-args-function-profile-compile-args-st-src-main-ml-2116709654) | `src/main.ml:3632` | 9 | 12 | 8 | 7 | 1 | 770.53 | 57.89 |
| [`_profile_config_value`](File-src-main-ml-186468670.md#function-function-profile-config-value-function-profile-config-value-p-profile-key-default-value-src-main-ml-1756069804) | `src/main.ml:2315` | 6 | 6 | 4 | 3 | 1 | 263.22 | 65.54 |
| [`_project_index_summary`](File-src-main-ml-186468670.md#function-function-project-index-summary-function-project-index-summary-st-src-main-ml-274498982) | `src/main.ml:4716` | 6 | 6 | 3 | 2 | 1 | 267.93 | 65.62 |
| [`_project_relative_path`](File-src-main-ml-186468670.md#function-function-project-relative-path-function-project-relative-path-st-path-src-main-ml-1906652167) | `src/main.ml:5274` | 15 | 12 | 7 | 7 | 2 | 776.69 | 53.17 |
| [`_provider_combo_index`](File-src-main-ml-186468670.md#function-function-provider-combo-index-function-provider-combo-index-provider-src-main-ml-432410792) | `src/main.ml:5061` | 5 | 4 | 2 | 1 | 1 | 106.27 | 70.29 |
| [`_provider_from_combo`](File-src-main-ml-186468670.md#function-function-provider-from-combo-function-provider-from-combo-provider-combo-src-main-ml-1839556667) | `src/main.ml:5069` | 5 | 4 | 2 | 1 | 1 | 108.42 | 70.23 |
| [`_pump_messages`](File-src-main-ml-186468670.md#function-function-pump-messages-function-pump-messages-st-src-main-ml-859811970) | `src/main.ml:9613` | 225 | 160 | 137 | 269 | 5 | 17348.81 | 0.58 |
| [`_push_nav_stack`](File-src-main-ml-186468670.md#function-function-push-nav-stack-function-push-nav-stack-stack-loc-src-main-ml-760002081) | `src/main.ml:1704` | 12 | 13 | 7 | 6 | 1 | 575 | 56.19 |
| [`_push_snapshot`](File-src-main-ml-186468670.md#function-function-push-snapshot-function-push-snapshot-stack-text-src-main-ml-1119687064) | `src/main.ml:903` | 13 | 14 | 7 | 6 | 1 | 590.15 | 55.36 |
| [`_quick_open_query`](File-src-main-ml-186468670.md#function-function-quick-open-query-function-quick-open-query-st-query-src-main-ml-621466438) | `src/main.ml:6257` | 28 | 31 | 12 | 13 | 2 | 1662.21 | 44.27 |
| [`_read_assistant_dialog_config`](File-src-main-ml-186468670.md#function-function-read-assistant-dialog-config-function-read-assistant-dialog-config-provider-combo-base-url-edit-key-mode-combo-key-env-edit-api-key-edit-model-edit-tool-mode-edit-enabled-allow-insecure-tls-include-tabs-include-project-include-help-src-main-ml-138291923) | `src/main.ml:5141` | 15 | 1 | 1 | 0 | 0 | 553.81 | 55 |
| [`_read_compile_settings_values`](File-src-main-ml-186468670.md#function-function-read-compile-settings-values-function-read-compile-settings-values-st-controls-entry-value-output-value-compiler-value-src-main-ml-1364637042) | `src/main.ml:5296` | 23 | 23 | 10 | 9 | 1 | 1396.24 | 46.93 |
| [`_read_editor`](File-src-main-ml-186468670.md#function-function-read-editor-function-read-editor-st-src-main-ml-840975866) | `src/main.ml:2104` | 3 | 1 | 1 | 0 | 0 | 68.11 | 76.62 |
| [`_read_goto_line`](File-src-main-ml-186468670.md#function-function-read-goto-line-function-read-goto-line-dlg-edit-src-main-ml-1884011250) | `src/main.ml:7140` | 9 | 6 | 3 | 2 | 1 | 292.3 | 61.51 |
| [`_read_rename_name`](File-src-main-ml-186468670.md#function-function-read-rename-name-function-read-rename-name-dlg-edit-src-main-ml-760783678) | `src/main.ml:8220` | 12 | 8 | 4 | 3 | 1 | 431.81 | 57.47 |
| [`_rebuild_project`](File-src-main-ml-186468670.md#function-function-rebuild-project-function-rebuild-project-st-src-main-ml-296939974) | `src/main.ml:4244` | 15 | 15 | 5 | 4 | 1 | 744.7 | 53.56 |
| [`_record_edit_activity`](File-src-main-ml-186468670.md#function-function-record-edit-activity-function-record-edit-activity-st-src-main-ml-1305677580) | `src/main.ml:945` | 7 | 5 | 1 | 0 | 0 | 124 | 66.77 |
| [`_record_event`](File-src-main-ml-186468670.md#function-function-record-event-function-record-event-st-level-component-message-src-main-ml-1229376512) | `src/main.ml:1176` | 10 | 9 | 5 | 5 | 2 | 635 | 57.89 |
| [`_record_navigation`](File-src-main-ml-186468670.md#function-function-record-navigation-function-record-navigation-st-src-main-ml-881007626) | `src/main.ml:1730` | 7 | 6 | 2 | 1 | 1 | 200.67 | 65.17 |
| [`_record_undo_snapshot`](File-src-main-ml-186468670.md#function-function-record-undo-snapshot-function-record-undo-snapshot-st-idx-src-main-ml-394977715) | `src/main.ml:956` | 19 | 13 | 9 | 8 | 1 | 692.77 | 51 |
| [`_recover_error`](File-src-main-ml-186468670.md#function-function-recover-error-function-recover-error-st-phase-err-src-main-ml-1143188940) | `src/main.ml:1202` | 24 | 19 | 10 | 10 | 2 | 1335.49 | 46.66 |
| [`_refactor`](File-src-main-ml-186468670.md#function-function-refactor-function-refactor-st-mode-src-main-ml-1767492837) | `src/main.ml:6986` | 9 | 10 | 6 | 5 | 1 | 674.04 | 58.57 |
| [`_refresh_active_markdown_view`](File-src-main-ml-186468670.md#function-function-refresh-active-markdown-view-function-refresh-active-markdown-view-st-preserve-view-src-main-ml-908576804) | `src/main.ml:2194` | 18 | 13 | 6 | 9 | 3 | 558.67 | 52.57 |
| [`_refresh_assistant_settings_buttons`](File-src-main-ml-186468670.md#function-function-refresh-assistant-settings-buttons-function-refresh-assistant-settings-buttons-enabled-btn-tls-btn-tabs-btn-project-btn-help-btn-enabled-allow-insecure-tls-include-tabs-include-project-include-help-src-main-ml-218617612) | `src/main.ml:5120` | 7 | 5 | 1 | 0 | 0 | 423.04 | 63.04 |
| [`_refresh_command_palette_list`](File-src-main-ml-186468670.md#function-function-refresh-command-palette-list-function-refresh-command-palette-list-command-list-ids-labels-search-texts-query-src-main-ml-603283361) | `src/main.ml:6090` | 18 | 15 | 7 | 9 | 3 | 745.07 | 51.56 |
| [`_refresh_settings_buttons`](File-src-main-ml-186468670.md#function-function-refresh-settings-buttons-function-refresh-settings-buttons-keep-btn-subsystem-btn-keep-going-subsystem-src-main-ml-1793651784) | `src/main.ml:5054` | 4 | 2 | 1 | 0 | 0 | 147.15 | 71.55 |
| [`_refresh_tabs`](File-src-main-ml-186468670.md#function-function-refresh-tabs-function-refresh-tabs-st-src-main-ml-2099618008) | `src/main.ml:2787` | 11 | 8 | 5 | 5 | 2 | 626.83 | 57.02 |
| [`_reload_config`](File-src-main-ml-186468670.md#function-function-reload-config-function-reload-config-st-src-main-ml-2111335322) | `src/main.ml:4888` | 5 | 3 | 1 | 0 | 0 | 145.95 | 69.46 |
| [`_reload_project`](File-src-main-ml-186468670.md#function-function-reload-project-function-reload-project-st-src-main-ml-1259745494) | `src/main.ml:4521` | 54 | 56 | 5 | 4 | 1 | 2422.7 | 37.84 |
| [`_reload_tree_only`](File-src-main-ml-186468670.md#function-function-reload-tree-only-function-reload-tree-only-st-src-main-ml-1911749854) | `src/main.ml:8026` | 9 | 8 | 2 | 1 | 1 | 254.19 | 62.07 |
| [`_relocate_project`](File-src-main-ml-186468670.md#function-function-relocate-project-function-relocate-project-st-name-linked-src-main-ml-2065548456) | `src/main.ml:8234` | 72 | 72 | 22 | 34 | 4 | 5621.64 | 30.27 |
| [`_remember_caret`](File-src-main-ml-186468670.md#function-function-remember-caret-function-remember-caret-st-src-main-ml-704951458) | `src/main.ml:3181` | 6 | 6 | 6 | 5 | 1 | 401.91 | 63.98 |
| [`_remove_fold_at`](File-src-main-ml-186468670.md#function-function-remove-fold-at-function-remove-fold-at-folds-source-line-src-main-ml-207729265) | `src/main.ml:8490` | 11 | 11 | 6 | 6 | 2 | 417.17 | 58.13 |
| [`_rename_root`](File-src-main-ml-186468670.md#function-function-rename-root-function-rename-root-st-src-main-ml-1009232966) | `src/main.ml:8310` | 45 | 45 | 14 | 19 | 3 | 2967.01 | 37.74 |
| [`_rename_tree_item`](File-src-main-ml-186468670.md#function-function-rename-tree-item-function-rename-tree-item-st-src-main-ml-1181556206) | `src/main.ml:8358` | 73 | 67 | 27 | 60 | 5 | 3729.72 | 30.71 |
| [`_replace_active_text`](File-src-main-ml-186468670.md#function-function-replace-active-text-function-replace-active-text-st-text-fromhistory-false-src-main-ml-1016870793) | `src/main.ml:7477` | 29 | 29 | 6 | 6 | 2 | 1271.6 | 45.56 |
| [`_replace_pin`](File-src-main-ml-186468670.md#function-function-replace-pin-function-replace-pin-st-idx-text-src-main-ml-1591424778) | `src/main.ml:2815` | 8 | 7 | 2 | 1 | 1 | 289.51 | 62.79 |
| [`_request_exit`](File-src-main-ml-186468670.md#function-function-request-exit-function-request-exit-st-src-main-ml-75301100) | `src/main.ml:8975` | 7 | 6 | 2 | 1 | 1 | 164.23 | 65.78 |
| [`_rerun_failed_test_case`](File-src-main-ml-186468670.md#function-function-rerun-failed-test-case-function-rerun-failed-test-case-st-src-main-ml-522775700) | `src/main.ml:4223` | 8 | 8 | 3 | 2 | 1 | 310.23 | 62.45 |
| [`_reset_compiler`](File-src-main-ml-186468670.md#function-function-reset-compiler-function-reset-compiler-st-src-main-ml-22958510) | `src/main.ml:4880` | 5 | 3 | 1 | 0 | 0 | 144.43 | 69.5 |
| [`_resolve`](File-src-main-ml-186468670.md#function-function-resolve-function-resolve-root-path-src-main-ml-416104222) | `src/main.ml:813` | 4 | 3 | 2 | 1 | 1 | 109.39 | 72.32 |
| [`_resolve_result_file`](File-src-main-ml-186468670.md#function-function-resolve-result-file-function-resolve-result-file-st-file-src-main-ml-1690335952) | `src/main.ml:1669` | 7 | 5 | 5 | 4 | 1 | 264.7 | 63.93 |
| [`_restore_session`](File-src-main-ml-186468670.md#function-function-restore-session-function-restore-session-st-src-main-ml-961930502) | `src/main.ml:3190` | 29 | 29 | 10 | 11 | 2 | 1650.12 | 44.23 |
| [`_restore_version`](File-src-main-ml-186468670.md#function-function-restore-version-function-restore-version-st-from-history-src-main-ml-1278882091) | `src/main.ml:3254` | 28 | 26 | 9 | 9 | 2 | 1385.14 | 45.22 |
| [`_reveal_active_file`](File-src-main-ml-186468670.md#function-function-reveal-active-file-function-reveal-active-file-st-src-main-ml-299051750) | `src/main.ml:7793` | 17 | 17 | 9 | 11 | 2 | 999.42 | 50.94 |
| [`_run`](File-src-main-ml-186468670.md#function-function-run-function-run-root-src-main-ml-2131536183) | `src/main.ml:9866` | 45 | 47 | 17 | 36 | 3 | 2405.67 | 37.97 |
| [`_run_current_test_file`](File-src-main-ml-186468670.md#function-function-run-current-test-file-function-run-current-test-file-st-src-main-ml-37558098) | `src/main.ml:4126` | 11 | 11 | 6 | 5 | 1 | 568.69 | 57.19 |
| [`_run_next_queued_test`](File-src-main-ml-186468670.md#function-function-run-next-queued-test-function-run-next-queued-test-st-src-main-ml-724925508) | `src/main.ml:4200` | 20 | 17 | 4 | 4 | 2 | 742.77 | 50.98 |
| [`_run_pixels_command`](File-src-main-ml-186468670.md#function-function-run-pixels-command-function-run-pixels-command-st-action-src-main-ml-200642512) | `src/main.ml:3508` | 17 | 18 | 8 | 8 | 2 | 1133.71 | 50.7 |
| [`_run_project`](File-src-main-ml-186468670.md#function-function-run-project-function-run-project-st-src-main-ml-831703146) | `src/main.ml:3823` | 13 | 11 | 5 | 4 | 1 | 511.82 | 56.06 |
| [`_run_related_test_file`](File-src-main-ml-186468670.md#function-function-run-related-test-file-function-run-related-test-file-st-src-main-ml-2035078646) | `src/main.ml:4140` | 13 | 13 | 7 | 6 | 1 | 733.98 | 54.69 |
| [`_run_selected_test_case`](File-src-main-ml-186468670.md#function-function-run-selected-test-case-function-run-selected-test-case-st-src-main-ml-538912838) | `src/main.ml:4184` | 13 | 16 | 7 | 6 | 1 | 922.2 | 54 |
| [`_run_test_case`](File-src-main-ml-186468670.md#function-function-run-test-case-function-run-test-case-st-file-name-line-no-src-main-ml-296711935) | `src/main.ml:4159` | 22 | 22 | 11 | 11 | 2 | 1667.96 | 46.68 |
| [`_run_tests`](File-src-main-ml-186468670.md#function-function-run-tests-function-run-tests-st-src-main-ml-1674662298) | `src/main.ml:4108` | 9 | 7 | 3 | 2 | 1 | 294.8 | 61.49 |
| [`_safe_identifier`](File-src-main-ml-186468670.md#function-function-safe-identifier-function-safe-identifier-name-src-main-ml-356882274) | `src/main.ml:8105` | 10 | 10 | 4 | 3 | 1 | 451.71 | 59.06 |
| [`_same_nav_location`](File-src-main-ml-186468670.md#function-function-same-nav-location-function-same-nav-location-a-b-src-main-ml-1555975602) | `src/main.ml:1696` | 4 | 3 | 3 | 2 | 1 | 231.89 | 69.9 |
| [`_same_or_child_path`](File-src-main-ml-186468670.md#function-function-same-or-child-path-function-same-or-child-path-parent-child-src-main-ml-906080627) | `src/main.ml:8082` | 8 | 9 | 5 | 4 | 1 | 333.73 | 61.96 |
| [`_save_all`](File-src-main-ml-186468670.md#function-function-save-all-function-save-all-st-src-main-ml-586890774) | `src/main.ml:3426` | 8 | 8 | 3 | 2 | 1 | 336.51 | 62.2 |
| [`_save_all_open`](File-src-main-ml-186468670.md#function-function-save-all-open-function-save-all-open-st-only-1-src-main-ml-542146373) | `src/main.ml:3399` | 23 | 27 | 13 | 20 | 2 | 1521.53 | 46.26 |
| [`_save_compiler_path`](File-src-main-ml-186468670.md#function-function-save-compiler-path-function-save-compiler-path-st-src-main-ml-2706318) | `src/main.ml:2490` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`_save_config`](File-src-main-ml-186468670.md#function-function-save-config-function-save-config-st-src-main-ml-5561254) | `src/main.ml:2449` | 38 | 36 | 3 | 2 | 1 | 2326.89 | 41.56 |
| [`_save_current`](File-src-main-ml-186468670.md#function-function-save-current-function-save-current-st-src-main-ml-1688176070) | `src/main.ml:3285` | 36 | 30 | 15 | 15 | 2 | 1752.51 | 41.32 |
| [`_saved_text_at`](File-src-main-ml-186468670.md#function-function-saved-text-at-function-saved-text-at-st-idx-src-main-ml-28914891) | `src/main.ml:879` | 5 | 5 | 4 | 3 | 1 | 220.08 | 67.81 |
| [`_search_current_word`](File-src-main-ml-186468670.md#function-function-search-current-word-function-search-current-word-st-src-main-ml-450950174) | `src/main.ml:6942` | 38 | 42 | 19 | 38 | 5 | 2569.71 | 39.11 |
| [`_search_language_help`](File-src-main-ml-186468670.md#function-function-search-language-help-function-search-language-help-st-query-src-main-ml-404659562) | `src/main.ml:5544` | 10 | 11 | 4 | 3 | 1 | 562.62 | 58.39 |
| [`_select_build_profile`](File-src-main-ml-186468670.md#function-function-select-build-profile-function-select-build-profile-st-profile-src-main-ml-1223256805) | `src/main.ml:4292` | 15 | 13 | 4 | 3 | 1 | 400 | 55.59 |
| [`_select_compiler`](File-src-main-ml-186468670.md#function-function-select-compiler-function-select-compiler-st-src-main-ml-2115275034) | `src/main.ml:4858` | 8 | 8 | 4 | 3 | 1 | 356.7 | 61.89 |
| [`_select_completion_prefix`](File-src-main-ml-186468670.md#function-function-select-completion-prefix-function-select-completion-prefix-editor-prefix-src-main-ml-1467221710) | `src/main.ml:5930` | 7 | 8 | 6 | 5 | 1 | 421.11 | 62.38 |
| [`_select_theme`](File-src-main-ml-186468670.md#function-function-select-theme-function-select-theme-st-mode-src-main-ml-1323079537) | `src/main.ml:2534` | 8 | 8 | 3 | 2 | 1 | 283.28 | 62.73 |
| [`_select_tree_item_at`](File-src-main-ml-186468670.md#function-function-select-tree-item-at-function-select-tree-item-at-st-mx-my-src-main-ml-1889650983) | `src/main.ml:8850` | 10 | 11 | 4 | 3 | 1 | 485 | 58.84 |
| [`_select_workspace_compiler`](File-src-main-ml-186468670.md#function-function-select-workspace-compiler-function-select-workspace-compiler-st-kind-src-main-ml-87640796) | `src/main.ml:4870` | 7 | 6 | 2 | 1 | 1 | 335.2 | 63.61 |
| [`_selected_command_palette_id`](File-src-main-ml-186468670.md#function-function-selected-command-palette-id-function-selected-command-palette-id-visible-ids-selected-src-main-ml-1119301027) | `src/main.ml:6112` | 4 | 3 | 4 | 3 | 1 | 162.52 | 70.85 |
| [`_selected_editor_text`](File-src-main-ml-186468670.md#function-function-selected-editor-text-function-selected-editor-text-st-src-main-ml-1220796106) | `src/main.ml:7238` | 8 | 9 | 6 | 5 | 1 | 549.45 | 60.31 |
| [`_selected_project_kind`](File-src-main-ml-186468670.md#function-function-selected-project-kind-function-selected-project-kind-kind-combo-src-main-ml-190537982) | `src/main.ml:4679` | 6 | 6 | 4 | 3 | 1 | 173.92 | 66.8 |
| [`_selected_tree_index`](File-src-main-ml-186468670.md#function-function-selected-tree-index-function-selected-tree-index-st-src-main-ml-1655432118) | `src/main.ml:8002` | 8 | 9 | 5 | 4 | 1 | 324.33 | 62.05 |
| [`_semantic_members`](File-src-main-ml-186468670.md#function-function-semantic-members-function-semantic-members-st-source-cursor-receiver-src-main-ml-717676878) | `src/main.ml:5965` | 45 | 48 | 21 | 25 | 3 | 3975.5 | 35.91 |
| [`_session_tick`](File-src-main-ml-186468670.md#function-function-session-tick-function-session-tick-st-force-discard-src-main-ml-938213677) | `src/main.ml:3224` | 26 | 26 | 17 | 19 | 2 | 1616.52 | 44.38 |
| [`_set_command_palette_selection`](File-src-main-ml-186468670.md#function-function-set-command-palette-selection-function-set-command-palette-selection-command-list-visible-ids-selected-src-main-ml-1583443797) | `src/main.ml:6134` | 6 | 7 | 5 | 4 | 1 | 309.07 | 64.92 |
| [`_set_dirty_from_saved`](File-src-main-ml-186468670.md#function-function-set-dirty-from-saved-function-set-dirty-from-saved-st-idx-src-main-ml-536614333) | `src/main.ml:888` | 11 | 8 | 6 | 6 | 2 | 442.2 | 57.95 |
| [`_set_log`](File-src-main-ml-186468670.md#function-function-set-log-function-set-log-st-text-src-main-ml-57992207) | `src/main.ml:1166` | 4 | 2 | 1 | 0 | 0 | 89.86 | 73.05 |
| [`_set_title`](File-src-main-ml-186468670.md#function-function-set-title-function-set-title-st-src-main-ml-1241015966) | `src/main.ml:2282` | 11 | 9 | 5 | 4 | 1 | 402.37 | 58.37 |
| [`_settings_button`](File-src-main-ml-186468670.md#function-function-settings-button-function-settings-button-parent-font-text-x-y-w-h-control-id-src-main-ml-1280737976) | `src/main.ml:5038` | 3 | 1 | 1 | 0 | 0 | 186.91 | 73.55 |
| [`_settings_combo_id`](File-src-main-ml-186468670.md#function-function-settings-combo-id-function-settings-combo-id-parent-font-x-y-w-h-control-id-src-main-ml-1109912017) | `src/main.ml:5025` | 3 | 1 | 1 | 0 | 0 | 178.41 | 73.69 |
| [`_settings_edit`](File-src-main-ml-186468670.md#function-function-settings-edit-function-settings-edit-parent-font-text-x-y-w-h-src-main-ml-924790037) | `src/main.ml:4987` | 3 | 1 | 1 | 0 | 0 | 178.41 | 73.69 |
| [`_settings_edit_id`](File-src-main-ml-186468670.md#function-function-settings-edit-id-function-settings-edit-id-parent-font-text-x-y-w-h-control-id-src-main-ml-1720279534) | `src/main.ml:5000` | 3 | 1 | 1 | 0 | 0 | 186.91 | 73.55 |
| [`_settings_label`](File-src-main-ml-186468670.md#function-function-settings-label-function-settings-label-parent-font-text-x-y-w-h-src-main-ml-1054364343) | `src/main.ml:4975` | 3 | 1 | 1 | 0 | 0 | 178.41 | 73.69 |
| [`_settings_password_id`](File-src-main-ml-186468670.md#function-function-settings-password-id-function-settings-password-id-parent-font-text-x-y-w-h-control-id-src-main-ml-1393772476) | `src/main.ml:5013` | 3 | 1 | 1 | 0 | 0 | 186.91 | 73.55 |
| [`_shift_down`](File-src-main-ml-186468670.md#function-function-shift-down-function-shift-down-src-main-ml-388012879) | `src/main.ml:7733` | 3 | 1 | 1 | 0 | 0 | 49.83 | 77.57 |
| [`_short_symbol_name`](File-src-main-ml-186468670.md#function-function-short-symbol-name-function-short-symbol-name-name-src-main-ml-627778598) | `src/main.ml:7373` | 9 | 8 | 4 | 4 | 2 | 343.48 | 60.89 |
| [`_show_assistant_panel`](File-src-main-ml-186468670.md#function-function-show-assistant-panel-function-show-assistant-panel-st-src-main-ml-1906043522) | `src/main.ml:1581` | 12 | 9 | 3 | 2 | 1 | 564.97 | 56.79 |
| [`_show_autocomplete_popup`](File-src-main-ml-186468670.md#function-function-show-autocomplete-popup-function-show-autocomplete-popup-st-items-prefix-automatic-false-src-main-ml-2050120179) | `src/main.ml:5853` | 30 | 33 | 11 | 12 | 2 | 2130.71 | 42.99 |
| [`_show_bookmarks`](File-src-main-ml-186468670.md#function-function-show-bookmarks-function-show-bookmarks-st-src-main-ml-1569385422) | `src/main.ml:1798` | 17 | 17 | 6 | 6 | 2 | 944.6 | 51.52 |
| [`_show_call_hierarchy`](File-src-main-ml-186468670.md#function-function-show-call-hierarchy-function-show-call-hierarchy-st-src-main-ml-445555762) | `src/main.ml:7032` | 29 | 33 | 11 | 13 | 2 | 1979.9 | 43.54 |
| [`_show_code_inspections`](File-src-main-ml-186468670.md#function-function-show-code-inspections-function-show-code-inspections-st-src-main-ml-1259593906) | `src/main.ml:6910` | 26 | 29 | 9 | 12 | 2 | 1547.36 | 45.59 |
| [`_show_config`](File-src-main-ml-186468670.md#function-function-show-config-function-show-config-st-src-main-ml-1958844490) | `src/main.ml:4936` | 30 | 28 | 1 | 0 | 0 | 2105 | 44.37 |
| [`_show_editor_context`](File-src-main-ml-186468670.md#function-function-show-editor-context-function-show-editor-context-st-mx-my-src-main-ml-191270407) | `src/main.ml:8892` | 25 | 23 | 1 | 0 | 0 | 1867.38 | 46.47 |
| [`_show_import_graph`](File-src-main-ml-186468670.md#function-function-show-import-graph-function-show-import-graph-st-src-main-ml-1050117070) | `src/main.ml:6743` | 33 | 32 | 8 | 10 | 2 | 1582.11 | 43.4 |
| [`_show_log_context`](File-src-main-ml-186468670.md#function-function-show-log-context-function-show-log-context-st-mx-my-src-main-ml-979710041) | `src/main.ml:8922` | 10 | 7 | 2 | 1 | 1 | 480 | 59.14 |
| [`_show_outline`](File-src-main-ml-186468670.md#function-function-show-outline-function-show-outline-st-src-main-ml-1561230168) | `src/main.ml:6400` | 39 | 45 | 22 | 29 | 2 | 2679.13 | 38.33 |
| [`_show_problems`](File-src-main-ml-186468670.md#function-function-show-problems-function-show-problems-st-src-main-ml-2033388970) | `src/main.ml:6843` | 59 | 63 | 26 | 54 | 3 | 3886.33 | 32.74 |
| [`_show_project_index`](File-src-main-ml-186468670.md#function-function-show-project-index-function-show-project-index-st-src-main-ml-420009088) | `src/main.ml:6782` | 52 | 49 | 15 | 23 | 3 | 3177.51 | 36.03 |
| [`_show_project_symbols`](File-src-main-ml-186468670.md#function-function-show-project-symbols-function-show-project-symbols-st-src-main-ml-1586098206) | `src/main.ml:6500` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`_show_project_symbols_query`](File-src-main-ml-186468670.md#function-function-show-project-symbols-query-function-show-project-symbols-query-st-query-src-main-ml-670133024) | `src/main.ml:6469` | 25 | 26 | 9 | 10 | 2 | 1399.65 | 46.27 |
| [`_show_recent_files`](File-src-main-ml-186468670.md#function-function-show-recent-files-function-show-recent-files-st-src-main-ml-499337446) | `src/main.ml:6291` | 28 | 30 | 11 | 17 | 3 | 1346.64 | 45.04 |
| [`_show_related_tests`](File-src-main-ml-186468670.md#function-function-show-related-tests-function-show-related-tests-st-src-main-ml-1926171626) | `src/main.ml:6712` | 25 | 28 | 11 | 13 | 2 | 1752.97 | 45.31 |
| [`_show_result_panel`](File-src-main-ml-186468670.md#function-function-show-result-panel-function-show-result-panel-st-mode-title-rows-files-lines-cols-src-main-ml-1473942255) | `src/main.ml:1242` | 13 | 19 | 9 | 8 | 1 | 840.38 | 54.01 |
| [`_show_symbol_info`](File-src-main-ml-186468670.md#function-function-show-symbol-info-function-show-symbol-info-st-src-main-ml-1222166910) | `src/main.ml:7068` | 24 | 25 | 8 | 8 | 2 | 1635.83 | 46.31 |
| [`_show_tab_context`](File-src-main-ml-186468670.md#function-function-show-tab-context-function-show-tab-context-st-mx-my-src-main-ml-1023893991) | `src/main.ml:8829` | 16 | 14 | 5 | 4 | 1 | 879.05 | 52.45 |
| [`_show_test_explorer`](File-src-main-ml-186468670.md#function-function-show-test-explorer-function-show-test-explorer-st-src-main-ml-1793345884) | `src/main.ml:6680` | 26 | 29 | 9 | 12 | 2 | 1535.28 | 45.61 |
| [`_show_todos`](File-src-main-ml-186468670.md#function-function-show-todos-function-show-todos-st-src-main-ml-579652630) | `src/main.ml:6650` | 24 | 26 | 8 | 10 | 2 | 1351.6 | 46.89 |
| [`_show_top_menu`](File-src-main-ml-186468670.md#function-function-show-top-menu-function-show-top-menu-st-idx-src-main-ml-301257907) | `src/main.ml:8819` | 5 | 3 | 1 | 0 | 0 | 412.18 | 66.31 |
| [`_show_tree_context`](File-src-main-ml-186468670.md#function-function-show-tree-context-function-show-tree-context-st-mx-my-src-main-ml-439959619) | `src/main.ml:8865` | 22 | 21 | 2 | 1 | 1 | 1495.62 | 48.22 |
| [`_show_variables`](File-src-main-ml-186468670.md#function-function-show-variables-function-show-variables-st-src-main-ml-500162114) | `src/main.ml:6444` | 21 | 18 | 6 | 5 | 1 | 1310.69 | 48.52 |
| [`_show_welcome`](File-src-main-ml-186468670.md#function-function-show-welcome-function-show-welcome-st-src-main-ml-97178664) | `src/main.ml:4825` | 30 | 27 | 2 | 1 | 1 | 883.18 | 46.88 |
| [`_show_workspace_health`](File-src-main-ml-186468670.md#function-function-show-workspace-health-function-show-workspace-health-st-src-main-ml-1374051326) | `src/main.ml:6601` | 41 | 35 | 8 | 11 | 3 | 1913.83 | 40.76 |
| [`_simple_line_numbers_text`](File-src-main-ml-186468670.md#function-function-simple-line-numbers-text-function-simple-line-numbers-text-first-visible-count-src-main-ml-1154241615) | `src/main.ml:8546` | 14 | 14 | 7 | 7 | 2 | 455 | 55.45 |
| [`_source_line_to_display_line`](File-src-main-ml-186468670.md#function-function-source-line-to-display-line-function-source-line-to-display-line-text-folds-source-line-src-main-ml-964933066) | `src/main.ml:2083` | 18 | 15 | 5 | 8 | 3 | 469.13 | 53.24 |
| [`_stage_edits`](File-src-main-ml-186468670.md#function-function-stage-edits-function-stage-edits-st-patches-summary-keep-active-src-main-ml-98781416) | `src/main.ml:5746` | 20 | 21 | 12 | 15 | 2 | 1325.07 | 48.14 |
| [`_start_compile_job`](File-src-main-ml-186468670.md#function-function-start-compile-job-function-start-compile-job-st-mode-src-main-ml-588347787) | `src/main.ml:3647` | 8 | 6 | 3 | 3 | 2 | 387.64 | 61.77 |
| [`_start_current_test_compile_job`](File-src-main-ml-186468670.md#function-function-start-current-test-compile-job-function-start-current-test-compile-job-st-test-file-src-main-ml-1621032623) | `src/main.ml:3769` | 3 | 1 | 1 | 0 | 0 | 71.7 | 76.47 |
| [`_start_integration_job`](File-src-main-ml-186468670.md#function-function-start-integration-job-function-start-integration-job-st-mode-tool-args-src-main-ml-1399535302) | `src/main.ml:3471` | 11 | 10 | 2 | 1 | 1 | 628.96 | 57.42 |
| [`_start_related_test_compile_job`](File-src-main-ml-186468670.md#function-function-start-related-test-compile-job-function-start-related-test-compile-job-st-test-file-src-main-ml-1627473399) | `src/main.ml:3776` | 3 | 1 | 1 | 0 | 0 | 71.7 | 76.47 |
| [`_start_run_job`](File-src-main-ml-186468670.md#function-function-start-run-job-function-start-run-job-st-src-main-ml-1996813534) | `src/main.ml:3713` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`_start_run_job_with_prefix`](File-src-main-ml-186468670.md#function-function-start-run-job-with-prefix-function-start-run-job-with-prefix-st-prefix-src-main-ml-1410858130) | `src/main.ml:3691` | 18 | 16 | 3 | 2 | 1 | 676.53 | 52.4 |
| [`_start_test_compile_job`](File-src-main-ml-186468670.md#function-function-start-test-compile-job-function-start-test-compile-job-st-src-main-ml-521785102) | `src/main.ml:3719` | 18 | 15 | 2 | 1 | 1 | 775.24 | 52.12 |
| [`_start_test_file_compile_job`](File-src-main-ml-186468670.md#function-function-start-test-file-compile-job-function-start-test-file-compile-job-st-test-file-mode-label-src-main-ml-826145728) | `src/main.ml:3744` | 20 | 19 | 6 | 5 | 1 | 1144.05 | 49.4 |
| [`_start_test_run_job`](File-src-main-ml-186468670.md#function-function-start-test-run-job-function-start-test-run-job-st-src-main-ml-1079048694) | `src/main.ml:3804` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`_start_test_run_job_with_prefix`](File-src-main-ml-186468670.md#function-function-start-test-run-job-with-prefix-function-start-test-run-job-with-prefix-st-prefix-src-main-ml-790358222) | `src/main.ml:3783` | 17 | 15 | 3 | 2 | 1 | 660.68 | 53.01 |
| [`_stop_build_job`](File-src-main-ml-186468670.md#function-function-stop-build-job-function-stop-build-job-st-src-main-ml-2060677274) | `src/main.ml:4262` | 25 | 25 | 8 | 11 | 3 | 1353.94 | 46.5 |
| [`_strip_cr`](File-src-main-ml-186468670.md#function-function-strip-cr-function-strip-cr-line-src-main-ml-1460663231) | `src/main.ml:2176` | 7 | 5 | 4 | 3 | 1 | 280.54 | 63.89 |
| [`_sync_active_tab`](File-src-main-ml-186468670.md#function-function-sync-active-tab-function-sync-active-tab-st-src-main-ml-1351469566) | `src/main.ml:2826` | 36 | 33 | 13 | 15 | 2 | 1639.33 | 41.79 |
| [`_sync_line_numbers`](File-src-main-ml-186468670.md#function-function-sync-line-numbers-function-sync-line-numbers-st-first-src-main-ml-581795408) | `src/main.ml:8604` | 25 | 22 | 11 | 11 | 2 | 1363.25 | 46.08 |
| [`_sync_pin`](File-src-main-ml-186468670.md#function-function-sync-pin-function-sync-pin-st-src-main-ml-513231710) | `src/main.ml:2802` | 8 | 7 | 2 | 1 | 1 | 291.43 | 62.77 |
| [`_tab_at`](File-src-main-ml-186468670.md#function-function-tab-at-function-tab-at-st-mx-my-src-main-ml-841649383) | `src/main.ml:8778` | 8 | 10 | 9 | 8 | 1 | 687.48 | 59.22 |
| [`_tab_label`](File-src-main-ml-186468670.md#function-function-tab-label-function-tab-label-st-idx-src-main-ml-736461399) | `src/main.ml:2771` | 13 | 12 | 9 | 9 | 2 | 599.71 | 55.04 |
| [`_test_file_source`](File-src-main-ml-186468670.md#function-function-test-file-source-function-test-file-source-path-src-main-ml-581848130) | `src/main.ml:8126` | 4 | 3 | 2 | 1 | 1 | 145.95 | 71.44 |
| [`_toggle_bookmark`](File-src-main-ml-186468670.md#function-function-toggle-bookmark-function-toggle-bookmark-st-src-main-ml-2118430486) | `src/main.ml:1773` | 22 | 18 | 8 | 8 | 2 | 939.01 | 48.83 |
| [`_toggle_fold_at_caret`](File-src-main-ml-186468670.md#function-function-toggle-fold-at-caret-function-toggle-fold-at-caret-st-src-main-ml-132541872) | `src/main.ml:8512` | 7 | 6 | 3 | 2 | 1 | 401.29 | 62.93 |
| [`_toggle_fold_from_y`](File-src-main-ml-186468670.md#function-function-toggle-fold-from-y-function-toggle-fold-from-y-st-my-src-main-ml-1984466220) | `src/main.ml:8523` | 8 | 8 | 4 | 3 | 1 | 498.55 | 60.87 |
| [`_toggle_fold_line`](File-src-main-ml-186468670.md#function-function-toggle-fold-line-function-toggle-fold-line-st-source-line-src-main-ml-1125220762) | `src/main.ml:8506` | 3 | 1 | 1 | 0 | 0 | 34.87 | 78.66 |
| [`_toggle_keep_going`](File-src-main-ml-186468670.md#function-function-toggle-keep-going-function-toggle-keep-going-st-src-main-ml-444939158) | `src/main.ml:4896` | 5 | 3 | 1 | 0 | 0 | 134.89 | 69.7 |
| [`_toggle_max_errors`](File-src-main-ml-186468670.md#function-function-toggle-max-errors-function-toggle-max-errors-st-src-main-ml-1496391742) | `src/main.ml:4916` | 9 | 5 | 2 | 1 | 1 | 193.26 | 62.91 |
| [`_toggle_subsystem`](File-src-main-ml-186468670.md#function-function-toggle-subsystem-function-toggle-subsystem-st-src-main-ml-1796767288) | `src/main.ml:4904` | 9 | 5 | 2 | 1 | 1 | 193.26 | 62.91 |
| [`_tree_handle_index`](File-src-main-ml-186468670.md#function-function-tree-handle-index-function-tree-handle-index-st-handle-src-main-ml-1076516332) | `src/main.ml:3108` | 8 | 8 | 5 | 5 | 2 | 341.32 | 61.89 |
| [`_tree_icon`](File-src-main-ml-186468670.md#function-function-tree-icon-function-tree-icon-path-is-dir-src-main-ml-989646790) | `src/main.ml:3121` | 5 | 5 | 3 | 2 | 1 | 157.17 | 68.97 |
| [`_tree_target_dir`](File-src-main-ml-186468670.md#function-function-tree-target-dir-function-tree-target-dir-st-src-main-ml-367805610) | `src/main.ml:8013` | 10 | 12 | 7 | 6 | 1 | 504.44 | 58.32 |
| [`_unfold_all`](File-src-main-ml-186468670.md#function-function-unfold-all-function-unfold-all-st-src-main-ml-578469848) | `src/main.ml:8483` | 3 | 1 | 1 | 0 | 0 | 25.27 | 79.64 |
| [`_unique_file_path`](File-src-main-ml-186468670.md#function-function-unique-file-path-function-unique-file-path-dir-stem-ext-src-main-ml-283577682) | `src/main.ml:8040` | 11 | 10 | 4 | 4 | 2 | 495.42 | 57.87 |
| [`_unique_named_path`](File-src-main-ml-186468670.md#function-function-unique-named-path-function-unique-named-path-dir-name-src-main-ml-1357012997) | `src/main.ml:8055` | 11 | 10 | 4 | 4 | 2 | 475.6 | 58 |
| [`_update_console`](File-src-main-ml-186468670.md#function-function-update-console-function-update-console-st-value-src-main-ml-109694541) | `src/main.ml:1102` | 7 | 7 | 3 | 2 | 1 | 309.07 | 63.73 |
| [`_update_cursor_for_mouse`](File-src-main-ml-186468670.md#function-function-update-cursor-for-mouse-function-update-cursor-for-mouse-st-msg-src-main-ml-81221917) | `src/main.ml:9437` | 27 | 15 | 13 | 14 | 2 | 1306.36 | 45.21 |
| [`_update_editor_aux`](File-src-main-ml-186468670.md#function-function-update-editor-aux-function-update-editor-aux-st-src-main-ml-637552906) | `src/main.ml:8732` | 41 | 38 | 21 | 22 | 2 | 2498.99 | 38.2 |
| [`_update_live_diagnostics`](File-src-main-ml-186468670.md#function-function-update-live-diagnostics-function-update-live-diagnostics-st-now-src-main-ml-766187670) | `src/main.ml:8715` | 14 | 13 | 5 | 4 | 1 | 408.92 | 56.04 |
| [`_view_minidoc`](File-src-main-ml-186468670.md#function-function-view-minidoc-function-view-minidoc-st-src-main-ml-767372302) | `src/main.ml:3624` | 5 | 4 | 2 | 1 | 1 | 203.56 | 68.32 |
| [`_visible_rows`](File-src-main-ml-186468670.md#function-function-visible-rows-function-visible-rows-st-src-main-ml-1793422228) | `src/main.ml:2275` | 4 | 3 | 2 | 1 | 1 | 171.9 | 70.95 |
| [`_visible_text_from_source`](File-src-main-ml-186468670.md#function-function-visible-text-from-source-function-visible-text-from-source-text-folds-src-main-ml-1353164778) | `src/main.ml:2034` | 19 | 16 | 6 | 7 | 2 | 618.39 | 51.75 |
| [`_word_at_pos`](File-src-main-ml-186468670.md#function-function-word-at-pos-function-word-at-pos-text-pos-src-main-ml-772395396) | `src/main.ml:5660` | 17 | 18 | 10 | 9 | 1 | 708.49 | 51.86 |
| [`_word_prefix_before`](File-src-main-ml-186468670.md#function-function-word-prefix-before-function-word-prefix-before-text-pos-src-main-ml-386316244) | `src/main.ml:5643` | 13 | 15 | 8 | 7 | 1 | 579.61 | 55.28 |
| [`_write_active_editor`](File-src-main-ml-186468670.md#function-function-write-active-editor-function-write-active-editor-st-text-src-main-ml-237693171) | `src/main.ml:2164` | 9 | 8 | 2 | 1 | 1 | 406.24 | 60.65 |
| [`_write_debug_breakpoints`](File-src-main-ml-186468670.md#function-function-write-debug-breakpoints-function-write-debug-breakpoints-st-src-main-ml-2090758982) | `src/main.ml:3901` | 12 | 9 | 4 | 4 | 2 | 596.89 | 56.48 |
| [`_write_editor`](File-src-main-ml-186468670.md#function-function-write-editor-function-write-editor-st-text-src-main-ml-233319079) | `src/main.ml:2111` | 10 | 8 | 1 | 0 | 0 | 436.52 | 59.57 |
| [`_write_markdown_active_editor`](File-src-main-ml-186468670.md#function-function-write-markdown-active-editor-function-write-markdown-active-editor-st-text-preserve-view-src-main-ml-1189793531) | `src/main.ml:2126` | 30 | 26 | 7 | 7 | 2 | 1304.66 | 45.02 |
| [`ai.assistant.active_file_text`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-active-file-text-function-active-file-text-root-current-file-active-tab-open-texts-src-ai-assistant-ml-613298016) | `src/ai/assistant.ml:125` | 12 | 11 | 7 | 6 | 1 | 573.26 | 56.2 |
| [`ai.assistant.build_log_text`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-build-log-text-function-build-log-text-log-text-src-ai-assistant-ml-1963398539) | `src/ai/assistant.ml:185` | 5 | 4 | 3 | 2 | 1 | 178.81 | 68.58 |
| [`ai.assistant.excerpt`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-excerpt-function-excerpt-text-limit-src-ai-assistant-ml-1565308137) | `src/ai/assistant.ml:80` | 6 | 7 | 5 | 4 | 1 | 336.51 | 64.66 |
| [`ai.assistant.help_text`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-help-text-function-help-text-project-root-compiler-path-src-ai-assistant-ml-1284702302) | `src/ai/assistant.ml:177` | 5 | 4 | 2 | 1 | 1 | 348.06 | 66.69 |
| [`ai.assistant.normalize_api_key_mode`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-normalize-api-key-mode-function-normalize-api-key-mode-value-src-ai-assistant-ml-1127170026) | `src/ai/assistant.ml:63` | 5 | 4 | 5 | 4 | 1 | 188.87 | 68.14 |
| [`ai.assistant.normalize_provider`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-normalize-provider-function-normalize-provider-value-src-ai-assistant-ml-1404899358) | `src/ai/assistant.ml:55` | 5 | 4 | 3 | 2 | 1 | 148.68 | 69.14 |
| [`ai.assistant.normalize_tool_mode`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-normalize-tool-mode-function-normalize-tool-mode-value-src-ai-assistant-ml-2031531210) | `src/ai/assistant.ml:71` | 5 | 4 | 7 | 6 | 1 | 230.7 | 67.27 |
| [`ai.assistant.open_tab_contents_text`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-open-tab-contents-text-function-open-tab-contents-text-root-open-files-open-texts-limit-each-src-ai-assistant-ml-236167525) | `src/ai/assistant.ml:143` | 10 | 9 | 6 | 6 | 2 | 539.11 | 58.25 |
| [`ai.assistant.open_tabs_text`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-open-tabs-text-function-open-tabs-text-root-open-files-open-dirty-active-tab-src-ai-assistant-ml-536387148) | `src/ai/assistant.ml:107` | 12 | 12 | 8 | 9 | 2 | 633.29 | 55.77 |
| [`ai.assistant.project_files_text`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-project-files-text-function-project-files-text-root-project-files-limit-src-ai-assistant-ml-1639852307) | `src/ai/assistant.ml:158` | 15 | 17 | 10 | 11 | 2 | 729.11 | 52.95 |
| [`ai.assistant.relative_path`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-relative-path-function-relative-path-root-path-src-ai-assistant-ml-1614722766) | `src/ai/assistant.ml:90` | 11 | 11 | 8 | 8 | 2 | 745.21 | 56.1 |
| [`ai.assistant.tool_context`](File-src-ai-assistant-ml-1857925730.md#function-function-ai-assistant-tool-context-function-tool-context-project-value-compiler-path-config-current-file-open-files-open-dirty-active-tab-open-texts-latest-build-log-src-ai-assistant-ml-176518748) | `src/ai/assistant.ml:201` | 30 | 27 | 7 | 7 | 2 | 1512.25 | 44.57 |
| [`ai.provider._api_key_result`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-api-key-result-function-api-key-result-config-src-ai-provider-ml-1357558655) | `src/ai/provider.ml:422` | 12 | 11 | 4 | 4 | 2 | 599.09 | 56.47 |
| [`ai.provider._chat_url`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-chat-url-function-chat-url-config-src-ai-provider-ml-767594015) | `src/ai/provider.ml:345` | 7 | 7 | 3 | 2 | 1 | 314.93 | 63.67 |
| [`ai.provider._close_http`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-close-http-function-close-http-handle-src-ai-provider-ml-1338463361) | `src/ai/provider.ml:452` | 4 | 4 | 4 | 3 | 1 | 137.61 | 71.35 |
| [`ai.provider._config_bool`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-config-bool-function-config-bool-config-field-fallback-src-ai-provider-ml-9749655) | `src/ai/provider.ml:326` | 6 | 4 | 4 | 4 | 2 | 185.84 | 66.6 |
| [`ai.provider._config_value`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-config-value-function-config-value-config-field-fallback-src-ai-provider-ml-1879287485) | `src/ai/provider.ml:311` | 10 | 12 | 17 | 21 | 2 | 750.75 | 55.77 |
| [`ai.provider._env_value`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-env-value-function-env-value-name-src-ai-provider-ml-2114290784) | `src/ai/provider.ml:402` | 10 | 12 | 7 | 6 | 1 | 417.79 | 58.89 |
| [`ai.provider._find_json_close`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-find-json-close-function-find-json-close-text-open-pos-open-ch-close-ch-src-ai-provider-ml-1787631581) | `src/ai/provider.ml:644` | 30 | 21 | 13 | 28 | 4 | 766.38 | 45.83 |
| [`ai.provider._http_post_json`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-http-post-json-function-http-post-json-url-api-key-body-allow-insecure-tls-src-ai-provider-ml-1455452804) | `src/ai/provider.ml:502` | 65 | 62 | 17 | 17 | 2 | 3760.01 | 33.13 |
| [`ai.provider._http_status`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-http-status-function-http-status-request-src-ai-provider-ml-1292696670) | `src/ai/provider.ml:459` | 8 | 7 | 2 | 1 | 1 | 296.13 | 62.73 |
| [`ai.provider._json_field_array`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-json-field-array-function-json-field-array-text-field-src-ai-provider-ml-1752461218) | `src/ai/provider.ml:716` | 17 | 16 | 9 | 12 | 3 | 906.16 | 51.24 |
| [`ai.provider._json_field_object`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-json-field-object-function-json-field-object-text-field-src-ai-provider-ml-2110787194) | `src/ai/provider.ml:695` | 17 | 16 | 9 | 12 | 3 | 906.16 | 51.24 |
| [`ai.provider._json_unescape_char`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-json-unescape-char-function-json-unescape-char-escaped-src-ai-provider-ml-2135545564) | `src/ai/provider.ml:580` | 11 | 17 | 9 | 8 | 1 | 361.21 | 58.16 |
| [`ai.provider._last_index_of`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-last-index-of-function-last-index-of-text-ch-before-src-ai-provider-ml-67430620) | `src/ai/provider.ml:208` | 10 | 10 | 5 | 5 | 2 | 333.73 | 59.84 |
| [`ai.provider._parse_json_string_at`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-parse-json-string-at-function-parse-json-string-at-text-quote-pos-src-ai-provider-ml-619859293) | `src/ai/provider.ml:595` | 31 | 29 | 12 | 21 | 3 | 1185.21 | 44.33 |
| [`ai.provider._parse_url`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-parse-url-function-parse-url-url-src-ai-provider-ml-919201054) | `src/ai/provider.ml:355` | 42 | 39 | 13 | 13 | 2 | 2457.13 | 39.1 |
| [`ai.provider._read_response_body`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-read-response-body-function-read-response-body-request-src-ai-provider-ml-816382882) | `src/ai/provider.ml:470` | 25 | 28 | 10 | 22 | 3 | 1323.93 | 46.3 |
| [`ai.provider._request_body`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-request-body-function-request-body-model-config-prompt-context-transcript-tool-results-include-tools-src-ai-provider-ml-656593570) | `src/ai/provider.ml:286` | 20 | 23 | 9 | 8 | 1 | 1055 | 49.24 |
| [`ai.provider._rstrip_slashes`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-rstrip-slashes-function-rstrip-slashes-text-src-ai-provider-ml-1115769106) | `src/ai/provider.ml:335` | 7 | 5 | 5 | 4 | 1 | 361.66 | 62.98 |
| [`ai.provider._short_text`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-short-text-function-short-text-text-limit-src-ai-provider-ml-1484199947) | `src/ai/provider.ml:780` | 6 | 7 | 5 | 4 | 1 | 336.51 | 64.66 |
| [`ai.provider._skip_json_ws`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-skip-json-ws-function-skip-json-ws-text-pos-src-ai-provider-ml-428885972) | `src/ai/provider.ml:631` | 7 | 4 | 6 | 5 | 1 | 269.34 | 63.74 |
| [`ai.provider._system_prompt`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-system-prompt-function-system-prompt-config-src-ai-provider-ml-1332759105) | `src/ai/provider.ml:242` | 13 | 9 | 2 | 1 | 1 | 224.01 | 58.97 |
| [`ai.provider._tool_schema_json`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-tool-schema-json-function-tool-schema-json-config-src-ai-provider-ml-634524397) | `src/ai/provider.ml:258` | 19 | 16 | 2 | 1 | 1 | 404.17 | 53.59 |
| [`ai.provider._u32le4`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-u32le4-function-u32le4-buf-src-ai-provider-ml-398858038) | `src/ai/provider.ml:199` | 4 | 3 | 3 | 2 | 1 | 247.25 | 69.71 |
| [`ai.provider._write_tools_enabled`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-write-tools-enabled-function-write-tools-enabled-config-src-ai-provider-ml-1929684389) | `src/ai/provider.ml:233` | 6 | 6 | 3 | 2 | 1 | 267.93 | 65.62 |
| [`ai.provider._write_u32`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-write-u32-function-write-u32-buf-off-value-src-ai-provider-ml-880223884) | `src/ai/provider.ml:189` | 7 | 5 | 1 | 0 | 0 | 302.61 | 64.06 |
| [`ai.provider.chat_completion`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-chat-completion-function-chat-completion-project-root-config-prompt-context-transcript-tool-results-include-tools-src-ai-provider-ml-1888544053) | `src/ai/provider.ml:795` | 18 | 18 | 6 | 6 | 2 | 1334.96 | 49.93 |
| [`ai.provider.json_escape`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-json-escape-function-json-escape-text-src-ai-provider-ml-843118188) | `src/ai/provider.ml:221` | 9 | 8 | 2 | 1 | 1 | 389.4 | 60.78 |
| [`ai.provider.json_field_string`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-json-field-string-function-json-field-string-text-field-src-ai-provider-ml-1893797196) | `src/ai/provider.ml:678` | 13 | 13 | 8 | 9 | 2 | 718.81 | 54.62 |
| [`ai.provider.parse_chat_content`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-parse-chat-content-function-parse-chat-content-response-src-ai-provider-ml-1621574084) | `src/ai/provider.ml:760` | 16 | 15 | 12 | 14 | 2 | 873.56 | 51.52 |
| [`ai.provider.parse_tool_calls`](File-src-ai-provider-ml-178084207.md#function-function-ai-provider-parse-tool-calls-function-parse-tool-calls-response-src-ai-provider-ml-2110867488) | `src/ai/provider.ml:736` | 21 | 20 | 6 | 10 | 3 | 836.59 | 49.89 |
| [`build.build_service._bool_value`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-bool-value-function-bool-value-value-default-value-src-build-build-service-ml-1374753037) | `src/build/build_service.ml:652` | 4 | 3 | 2 | 1 | 1 | 87.57 | 73 |
| [`build.build_service._clean_file`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-clean-file-function-clean-file-path-src-build-build-service-ml-1400636434) | `src/build/build_service.ml:946` | 6 | 7 | 5 | 4 | 1 | 341.32 | 64.62 |
| [`build.build_service._compile_paths`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-compile-paths-function-compile-paths-project-compiler-override-keep-going-max-errors-subsystem-extra-args-src-build-build-service-ml-158806787) | `src/build/build_service.ml:680` | 40 | 36 | 10 | 11 | 2 | 1856.19 | 40.82 |
| [`build.build_service._compilerJob`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-compilerjob-function-compilerjob-pi-log-path-cmd-compiler-src-build-build-service-ml-1634468173) | `src/build/build_service.ml:192` | 13 | 11 | 5 | 5 | 2 | 608.76 | 55.53 |
| [`build.build_service._diag_kind`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-diag-kind-function-diag-kind-prev-src-build-build-service-ml-238173490) | `src/build/build_service.ml:484` | 7 | 7 | 3 | 2 | 1 | 252.17 | 64.34 |
| [`build.build_service._diag_message`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-diag-message-function-diag-message-prev-src-build-build-service-ml-1120133210) | `src/build/build_service.ml:494` | 9 | 10 | 4 | 3 | 1 | 520.19 | 59.63 |
| [`build.build_service._dirname`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-dirname-function-dirname-path-src-build-build-service-ml-50686476) | `src/build/build_service.ml:332` | 13 | 11 | 6 | 8 | 3 | 388.42 | 56.76 |
| [`build.build_service._ensure_dir`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-ensure-dir-function-ensure-dir-path-src-build-build-service-ml-2625770) | `src/build/build_service.ml:365` | 6 | 6 | 5 | 4 | 1 | 235.23 | 65.75 |
| [`build.build_service._failed_job`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-failed-job-function-failed-job-log-path-command-line-compiler-message-src-build-build-service-ml-1072633993) | `src/build/build_service.ml:734` | 5 | 3 | 1 | 0 | 0 | 202.05 | 68.48 |
| [`build.build_service._file_write_time`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-file-write-time-function-file-write-time-path-src-build-build-service-ml-1791838588) | `src/build/build_service.ml:270` | 10 | 11 | 5 | 4 | 1 | 498.55 | 58.62 |
| [`build.build_service._int_value`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-int-value-function-int-value-value-default-value-src-build-build-service-ml-504480007) | `src/build/build_service.ml:660` | 4 | 3 | 2 | 1 | 1 | 87.57 | 73 |
| [`build.build_service._is_abs`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-is-abs-function-is-abs-path-src-build-build-service-ml-676905372) | `src/build/build_service.ml:348` | 6 | 7 | 6 | 5 | 1 | 309.13 | 64.78 |
| [`build.build_service._is_digit_char`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-is-digit-char-function-is-digit-char-ch-src-build-build-service-ml-272872608) | `src/build/build_service.ml:435` | 7 | 7 | 4 | 3 | 1 | 267.19 | 64.03 |
| [`build.build_service._is_source_file`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-is-source-file-function-is-source-file-path-src-build-build-service-ml-1491828820) | `src/build/build_service.ml:287` | 7 | 8 | 5 | 4 | 1 | 300.83 | 63.54 |
| [`build.build_service._last_index_of`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-last-index-of-function-last-index-of-text-ch-before-src-build-build-service-ml-1590854208) | `src/build/build_service.ml:422` | 10 | 10 | 5 | 5 | 2 | 333.73 | 59.84 |
| [`build.build_service._leading_int`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-leading-int-function-leading-int-text-src-build-build-service-ml-1289697316) | `src/build/build_service.ml:445` | 13 | 13 | 6 | 5 | 1 | 431.02 | 56.45 |
| [`build.build_service._line_col_from_pos`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-line-col-from-pos-function-line-col-from-pos-file-pos-src-build-build-service-ml-893950429) | `src/build/build_service.ml:462` | 19 | 16 | 8 | 9 | 2 | 639.53 | 51.38 |
| [`build.build_service._parse_diag_at`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-parse-diag-at-function-parse-diag-at-prev-at-line-src-build-build-service-ml-1720112306) | `src/build/build_service.ml:535` | 11 | 9 | 3 | 2 | 1 | 426.9 | 58.46 |
| [`build.build_service._parse_diag_loc`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-parse-diag-loc-function-parse-diag-loc-prev-loc-src-build-build-service-ml-194633162) | `src/build/build_service.ml:507` | 24 | 26 | 7 | 6 | 1 | 1579.02 | 46.56 |
| [`build.build_service._path_join`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-path-join-function-path-join-a-b-src-build-build-service-ml-919232804) | `src/build/build_service.ml:315` | 7 | 8 | 7 | 6 | 1 | 347.11 | 62.84 |
| [`build.build_service._q`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-q-function-q-x-src-build-build-service-ml-354717469) | `src/build/build_service.ml:297` | 4 | 3 | 2 | 1 | 1 | 97.67 | 72.67 |
| [`build.build_service._read_log`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-read-log-function-read-log-log-path-src-build-build-service-ml-416700031) | `src/build/build_service.ml:378` | 31 | 24 | 10 | 24 | 6 | 1190.51 | 44.59 |
| [`build.build_service._read_ptr`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-read-ptr-function-read-ptr-buf-off-src-build-build-service-ml-893274777) | `src/build/build_service.ml:255` | 5 | 3 | 1 | 0 | 0 | 134.89 | 69.7 |
| [`build.build_service._read_u32`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-read-u32-function-read-u32-buf-off-src-build-build-service-ml-972939937) | `src/build/build_service.ml:248` | 3 | 1 | 1 | 0 | 0 | 203.13 | 73.3 |
| [`build.build_service._release_compiler_version`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-release-compiler-version-function-release-compiler-version-name-kind-src-build-build-service-ml-862236780) | `src/build/build_service.ml:576` | 14 | 17 | 13 | 12 | 1 | 1072.41 | 52.03 |
| [`build.build_service._resolve`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-resolve-function-resolve-root-path-src-build-build-service-ml-1418854660) | `src/build/build_service.ml:358` | 4 | 3 | 2 | 1 | 1 | 96.21 | 72.71 |
| [`build.build_service._run_paths`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-run-paths-function-run-paths-project-src-build-build-service-ml-340937112) | `src/build/build_service.ml:843` | 21 | 20 | 5 | 4 | 1 | 768.86 | 50.28 |
| [`build.build_service._string_value`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-string-value-function-string-value-value-default-value-src-build-build-service-ml-1556973119) | `src/build/build_service.ml:668` | 4 | 3 | 3 | 2 | 1 | 110.36 | 72.16 |
| [`build.build_service._test_compile_paths`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-test-compile-paths-function-test-compile-paths-project-compiler-override-keep-going-max-errors-subsystem-extra-args-src-build-build-service-ml-1038379031) | `src/build/build_service.ml:940` | 3 | 1 | 1 | 0 | 0 | 132.83 | 74.59 |
| [`build.build_service._test_compile_paths_for_entry`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-test-compile-paths-for-entry-function-test-compile-paths-for-entry-project-test-entry-override-compiler-override-keep-going-max-errors-subsystem-extra-args-src-build-build-service-ml-1262968221) | `src/build/build_service.ml:883` | 41 | 38 | 12 | 13 | 2 | 1943.39 | 40.18 |
| [`build.build_service._test_output_path`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-test-output-path-function-test-output-path-root-name-src-build-build-service-ml-405232754) | `src/build/build_service.ml:868` | 6 | 5 | 3 | 2 | 1 | 282.39 | 65.46 |
| [`build.build_service._test_run_paths`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-test-run-paths-function-test-run-paths-project-src-build-build-service-ml-1306208216) | `src/build/build_service.ml:1107` | 14 | 11 | 2 | 1 | 1 | 371.56 | 56.73 |
| [`build.build_service._u32_value`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-u32-value-function-u32-value-value-src-build-build-service-ml-910212740) | `src/build/build_service.ml:263` | 4 | 3 | 2 | 1 | 1 | 74.01 | 73.51 |
| [`build.build_service._write_ptr`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-write-ptr-function-write-ptr-buf-off-value-src-build-build-service-ml-1513106722) | `src/build/build_service.ml:233` | 11 | 7 | 2 | 1 | 1 | 261.34 | 60.09 |
| [`build.build_service._write_u16`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-write-u16-function-write-u16-buf-off-value-src-build-build-service-ml-1341606014) | `src/build/build_service.ml:211` | 5 | 3 | 1 | 0 | 0 | 164.23 | 69.11 |
| [`build.build_service._write_u32`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-write-u32-function-write-u32-buf-off-value-src-build-build-service-ml-2001345514) | `src/build/build_service.ml:221` | 7 | 5 | 1 | 0 | 0 | 302.61 | 64.06 |
| [`build.build_service.clean_project`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-clean-project-function-clean-project-project-src-build-build-service-ml-1914234266) | `src/build/build_service.ml:955` | 32 | 22 | 4 | 3 | 1 | 1022.09 | 45.56 |
| [`build.build_service.close_job`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-close-job-function-close-job-job-src-build-build-service-ml-2136467078) | `src/build/build_service.ml:1308` | 15 | 12 | 5 | 4 | 1 | 393.55 | 55.5 |
| [`build.build_service.compile`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-compile-function-compile-project-src-build-build-service-ml-1276843978) | `src/build/build_service.ml:1393` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`build.build_service.compile_with_compiler`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-compile-with-compiler-function-compile-with-compiler-project-compiler-override-src-build-build-service-ml-1699224174) | `src/build/build_service.ml:1387` | 3 | 1 | 1 | 0 | 0 | 91.38 | 75.73 |
| [`build.build_service.compile_with_options`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-compile-with-options-function-compile-with-options-project-compiler-override-keep-going-max-errors-subsystem-extra-args-src-build-build-service-ml-1479879787) | `src/build/build_service.ml:1366` | 13 | 9 | 3 | 2 | 1 | 564.22 | 56.03 |
| [`build.build_service.compiler_command`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-compiler-command-function-compiler-command-compiler-src-build-build-service-ml-2053443906) | `src/build/build_service.ml:308` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`build.build_service.default_compiler`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-default-compiler-function-default-compiler-project-src-build-build-service-ml-721767604) | `src/build/build_service.ml:645` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`build.build_service.job_exit_code`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-job-exit-code-function-job-exit-code-job-src-build-build-service-ml-1279818342) | `src/build/build_service.ml:1287` | 8 | 9 | 4 | 3 | 1 | 330.34 | 62.12 |
| [`build.build_service.job_is_running`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-job-is-running-function-job-is-running-job-src-build-build-service-ml-1719500302) | `src/build/build_service.ml:1302` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`build.build_service.job_log`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-job-log-function-job-log-job-src-build-build-service-ml-2002018334) | `src/build/build_service.ml:1277` | 7 | 8 | 5 | 4 | 1 | 272.03 | 63.85 |
| [`build.build_service.job_started`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-job-started-function-job-started-job-src-build-build-service-ml-1919171252) | `src/build/build_service.ml:1271` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`build.build_service.needs_recompile`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-needs-recompile-function-needs-recompile-project-src-build-build-service-ml-24069232) | `src/build/build_service.ml:1176` | 31 | 27 | 14 | 27 | 5 | 1174.19 | 44.09 |
| [`build.build_service.parse_diagnostics`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-parse-diagnostics-function-parse-diagnostics-log-text-src-build-build-service-ml-1712252103) | `src/build/build_service.ml:549` | 22 | 19 | 10 | 15 | 3 | 999.42 | 48.37 |
| [`build.build_service.start_compile_with_compiler`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-start-compile-with-compiler-function-start-compile-with-compiler-project-compiler-override-src-build-build-service-ml-1413863896) | `src/build/build_service.ml:837` | 3 | 1 | 1 | 0 | 0 | 91.38 | 75.73 |
| [`build.build_service.start_compile_with_options`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-start-compile-with-options-function-start-compile-with-options-project-compiler-override-keep-going-max-errors-subsystem-extra-args-src-build-build-service-ml-67240151) | `src/build/build_service.ml:790` | 32 | 27 | 4 | 3 | 1 | 1755.67 | 43.91 |
| [`build.build_service.start_run_output`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-start-run-output-function-start-run-output-project-src-build-build-service-ml-1401074864) | `src/build/build_service.ml:1214` | 41 | 33 | 6 | 5 | 1 | 2135.64 | 40.7 |
| [`build.build_service.start_test_compile_with_options`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-start-test-compile-with-options-function-start-test-compile-with-options-project-compiler-override-keep-going-max-errors-subsystem-extra-args-src-build-build-service-ml-697145633) | `src/build/build_service.ml:999` | 36 | 30 | 5 | 4 | 1 | 1972.44 | 42.31 |
| [`build.build_service.start_test_file_compile_with_options`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-start-test-file-compile-with-options-function-start-test-file-compile-with-options-project-test-file-compiler-override-keep-going-max-errors-subsystem-extra-args-src-build-build-service-ml-728997008) | `src/build/build_service.ml:1056` | 36 | 30 | 5 | 4 | 1 | 2003.39 | 42.26 |
| [`build.build_service.start_test_output`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-start-test-output-function-start-test-output-project-src-build-build-service-ml-513635990) | `src/build/build_service.ml:1124` | 37 | 31 | 5 | 4 | 1 | 1961.05 | 42.06 |
| [`build.build_service.start_tool`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-start-tool-function-start-tool-root-executable-args-log-path-src-build-build-service-ml-1539861670) | `src/build/build_service.ml:755` | 23 | 24 | 4 | 3 | 1 | 1672.73 | 47.19 |
| [`build.build_service.stop_job`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-stop-job-function-stop-job-job-src-build-build-service-ml-711900922) | `src/build/build_service.ml:1332` | 22 | 19 | 8 | 16 | 4 | 760.32 | 49.47 |
| [`build.build_service.workspace_compiler`](File-src-build-build-service-ml-412506232.md#function-function-build-build-service-workspace-compiler-function-workspace-compiler-project-kind-src-build-build-service-ml-647254186) | `src/build/build_service.ml:594` | 42 | 42 | 18 | 29 | 4 | 1868.85 | 39.26 |
| [`build.gui_project.code_file`](File-src-build-gui-project-ml-1764321063.md#function-function-build-gui-project-code-file-function-code-file-p-src-build-gui-project-ml-414029693) | `src/build/gui_project.ml:21` | 10 | 11 | 5 | 4 | 1 | 566.78 | 58.23 |
| [`build.gui_project.compile_project`](File-src-build-gui-project-ml-1764321063.md#function-function-build-gui-project-compile-project-function-compile-project-p-compiler-src-build-gui-project-ml-2119883058) | `src/build/gui_project.ml:85` | 13 | 9 | 3 | 3 | 2 | 510.53 | 56.34 |
| [`build.gui_project.enabled`](File-src-build-gui-project-ml-1764321063.md#function-function-build-gui-project-enabled-function-enabled-p-src-build-gui-project-ml-1906231095) | `src/build/gui_project.ml:15` | 3 | 1 | 1 | 0 | 0 | 102.19 | 75.39 |
| [`build.gui_project.generated`](File-src-build-gui-project-ml-1764321063.md#function-function-build-gui-project-generated-function-generated-p-src-build-gui-project-ml-238588271) | `src/build/gui_project.ml:43` | 3 | 1 | 1 | 0 | 0 | 98.99 | 75.48 |
| [`build.gui_project.generator`](File-src-build-gui-project-ml-1764321063.md#function-function-build-gui-project-generator-function-generator-src-build-gui-project-ml-1754324223) | `src/build/gui_project.ml:33` | 3 | 1 | 1 | 0 | 0 | 91.38 | 75.73 |
| [`build.gui_project.prepare`](File-src-build-gui-project-ml-1764321063.md#function-function-build-gui-project-prepare-function-prepare-p-debug-dir-src-build-gui-project-ml-505093995) | `src/build/gui_project.ml:50` | 26 | 28 | 14 | 15 | 2 | 2092.59 | 44 |
| [`debug.dwarf._check`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-check-function-check-ok-src-debug-dwarf-ml-1872316087) | `src/debug/dwarf.ml:31` | 3 | 2 | 2 | 1 | 1 | 76.15 | 76.15 |
| [`debug.dwarf._leb`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-leb-function-leb-c-signed-src-debug-dwarf-ml-1996570268) | `src/debug/dwarf.ml:47` | 16 | 13 | 5 | 7 | 3 | 583.97 | 53.69 |
| [`debug.dwarf._routines`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-routines-function-routines-image-src-debug-dwarf-ml-1342834176) | `src/debug/dwarf.ml:124` | 34 | 29 | 6 | 6 | 2 | 2253.1 | 42.31 |
| [`debug.dwarf._rows`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-rows-function-rows-image-root-src-debug-dwarf-ml-863894840) | `src/debug/dwarf.ml:160` | 35 | 40 | 13 | 18 | 2 | 2538.12 | 40.73 |
| [`debug.dwarf._section`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-section-function-section-image-data-name-pc-pos-size-src-debug-dwarf-ml-1014001507) | `src/debug/dwarf.ml:65` | 12 | 11 | 8 | 10 | 2 | 603.51 | 55.91 |
| [`debug.dwarf._sections`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-sections-function-sections-image-data-src-debug-dwarf-ml-1550413010) | `src/debug/dwarf.ml:79` | 17 | 15 | 3 | 3 | 2 | 1912.57 | 49.78 |
| [`debug.dwarf._string`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-string-function-string-c-src-debug-dwarf-ml-1161705844) | `src/debug/dwarf.ml:36` | 9 | 6 | 3 | 2 | 1 | 461.51 | 60.13 |
| [`debug.dwarf.find`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-find-function-find-rows-pc-src-debug-dwarf-ml-1540969201) | `src/debug/dwarf.ml:112` | 10 | 10 | 4 | 4 | 2 | 338.58 | 59.94 |
| [`debug.dwarf.load`](File-src-debug-dwarf-ml-79269401.md#function-function-debug-dwarf-load-function-load-file-root-src-debug-dwarf-ml-1398480471) | `src/debug/dwarf.ml:197` | 10 | 8 | 1 | 0 | 0 | 376.04 | 60.02 |
| [`debug.gdb._exitCode`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-exitcode-function-exitcode-code-src-debug-gdb-ml-1711514270) | `src/debug/gdb.ml:156` | 12 | 12 | 6 | 6 | 2 | 442.8 | 57.12 |
| [`debug.gdb._field`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-field-function-field-text-key-src-debug-gdb-ml-1943111599) | `src/debug/gdb.ml:57` | 21 | 21 | 9 | 18 | 4 | 994.24 | 48.96 |
| [`debug.gdb._frames`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-frames-function-frames-state-text-src-debug-gdb-ml-1645224517) | `src/debug/gdb.ml:102` | 19 | 21 | 9 | 12 | 2 | 1144.05 | 49.48 |
| [`debug.gdb._line`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-line-function-line-mi-src-debug-gdb-ml-627671179) | `src/debug/gdb.ml:18` | 23 | 22 | 12 | 16 | 3 | 1429.06 | 46.59 |
| [`debug.gdb._request`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-request-function-request-mi-command-src-debug-gdb-ml-2022022278) | `src/debug/gdb.ml:43` | 12 | 12 | 5 | 6 | 2 | 632.19 | 56.17 |
| [`debug.gdb._require`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-require-function-require-mi-command-src-debug-gdb-ml-1404191934) | `src/debug/gdb.ml:80` | 5 | 4 | 2 | 1 | 1 | 206.32 | 68.28 |
| [`debug.gdb._shutdown`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-shutdown-function-shutdown-job-src-debug-gdb-ml-1799762440) | `src/debug/gdb.ml:170` | 10 | 7 | 4 | 6 | 3 | 288.44 | 60.42 |
| [`debug.gdb._sync`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-sync-function-sync-mi-state-src-debug-gdb-ml-754789690) | `src/debug/gdb.ml:123` | 31 | 27 | 13 | 20 | 3 | 1842.44 | 42.85 |
| [`debug.gdb.locals`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-locals-function-locals-text-src-debug-gdb-ml-875918316) | `src/debug/gdb.ml:87` | 13 | 13 | 8 | 10 | 2 | 626.07 | 55.04 |
| [`debug.gdb.run`](File-src-debug-gdb-ml-1961696592.md#function-function-debug-gdb-run-function-run-state-exe-output-args-src-debug-gdb-ml-1865235970) | `src/debug/gdb.ml:182` | 62 | 66 | 22 | 45 | 4 | 3764.57 | 32.9 |
| [`debug.instrument._add`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-add-function-add-names-name-src-debug-instrument-ml-1854194462) | `src/debug/instrument.ml:50` | 7 | 6 | 5 | 5 | 2 | 215.49 | 64.55 |
| [`debug.instrument._body`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-body-function-body-file-body-names-fn-first-src-debug-instrument-ml-479232807) | `src/debug/instrument.ml:78` | 40 | 30 | 21 | 39 | 4 | 2583.82 | 38.34 |
| [`debug.instrument._hit`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-hit-function-hit-file-fn-line-names-src-debug-instrument-ml-644424659) | `src/debug/instrument.ml:59` | 17 | 17 | 6 | 6 | 2 | 926.43 | 51.58 |
| [`debug.instrument._line`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-line-function-line-file-pos-src-debug-instrument-ml-1795867065) | `src/debug/instrument.ml:16` | 9 | 8 | 3 | 3 | 2 | 284.6 | 61.6 |
| [`debug.instrument._method`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-method-function-method-file-node-owner-src-debug-instrument-ml-1377696916) | `src/debug/instrument.ml:120` | 23 | 24 | 9 | 11 | 2 | 1905.86 | 46.12 |
| [`debug.instrument._replace`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-replace-function-replace-file-pos-count-label-src-debug-instrument-ml-1694522950) | `src/debug/instrument.ml:145` | 4 | 2 | 1 | 0 | 0 | 289.51 | 69.5 |
| [`debug.instrument._scan`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-scan-function-scan-file-pos-wanted-src-debug-instrument-ml-2092119178) | `src/debug/instrument.ml:38` | 10 | 9 | 5 | 6 | 2 | 341.84 | 59.77 |
| [`debug.instrument._token`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-token-function-token-file-pos-src-debug-instrument-ml-2077571615) | `src/debug/instrument.ml:27` | 9 | 8 | 3 | 3 | 2 | 261.52 | 61.85 |
| [`debug.instrument.prepare`](File-src-debug-instrument-ml-1009905042.md#function-function-debug-instrument-prepare-function-prepare-source-relative-selected-layouts-src-debug-instrument-ml-1591813496) | `src/debug/instrument.ml:151` | 73 | 82 | 37 | 62 | 4 | 5255.49 | 28.33 |
| [`debug.native._breakpoints`](File-src-debug-native-ml-1120378396.md#function-function-debug-native-breakpoints-function-breakpoints-state-image-prior-src-debug-native-ml-1303012473) | `src/debug/native.ml:44` | 25 | 26 | 13 | 17 | 2 | 1862.84 | 44.86 |
| [`debug.native._cfa`](File-src-debug-native-ml-1120378396.md#function-function-debug-native-cfa-function-cfa-t-row-src-debug-native-ml-1103309177) | `src/debug/native.ml:81` | 4 | 3 | 2 | 1 | 1 | 164.23 | 71.09 |
| [`debug.native._external`](File-src-debug-native-ml-1120378396.md#function-function-debug-native-external-function-external-t-image-plan-src-debug-native-ml-1724705231) | `src/debug/native.ml:89` | 12 | 14 | 8 | 7 | 1 | 794.31 | 55.08 |
| [`debug.native._has`](File-src-debug-native-ml-1120378396.md#function-function-debug-native-has-function-has-sites-pc-src-debug-native-ml-2128730036) | `src/debug/native.ml:73` | 6 | 4 | 3 | 3 | 2 | 112.59 | 68.26 |
| [`debug.native._key`](File-src-debug-native-ml-1120378396.md#function-function-debug-native-key-function-key-row-src-debug-native-ml-1342041575) | `src/debug/native.ml:32` | 3 | 1 | 1 | 0 | 0 | 60.94 | 76.96 |
| [`debug.native._resume`](File-src-debug-native-ml-1120378396.md#function-function-debug-native-resume-function-resume-t-plan-stepping-src-debug-native-ml-989237456) | `src/debug/native.ml:103` | 9 | 6 | 3 | 2 | 1 | 315.78 | 61.28 |
| [`debug.native._stack`](File-src-debug-native-ml-1120378396.md#function-function-debug-native-stack-function-stack-image-t-row-src-debug-native-ml-1301177376) | `src/debug/native.ml:12` | 18 | 20 | 10 | 14 | 2 | 950.83 | 50.42 |
| [`debug.native.run`](File-src-debug-native-ml-1120378396.md#function-function-debug-native-run-function-run-state-output-args-src-debug-native-ml-111146706) | `src/debug/native.ml:114` | 63 | 55 | 20 | 34 | 3 | 3235.9 | 33.48 |
| [`debug.probe._readers`](File-src-debug-probe-ml-381761435.md#function-function-debug-probe-readers-function-readers-layouts-src-debug-probe-ml-1037226190) | `src/debug/probe.ml:8` | 18 | 17 | 5 | 9 | 3 | 786.06 | 51.67 |
| [`debug.probe.source`](File-src-debug-probe-ml-381761435.md#function-function-debug-probe-source-function-source-dir-layouts-snapshots-false-src-debug-probe-ml-1647978434) | `src/debug/probe.ml:28` | 0 | 16 | 4 | 3 | 1 | 0 | 100. |
| [`debug.session.clear`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-clear-function-clear-state-src-debug-session-ml-325532106) | `src/debug/session.ml:96` | 3 | 1 | 1 | 0 | 0 | 49.83 | 77.57 |
| [`debug.session.create`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-create-function-create-root-dir-settings-src-debug-session-ml-1972057667) | `src/debug/session.ml:84` | 10 | 10 | 3 | 2 | 1 | 496.31 | 58.91 |
| [`debug.session.drain`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-drain-function-drain-job-src-debug-session-ml-2136468690) | `src/debug/session.ml:126` | 7 | 7 | 3 | 2 | 1 | 274.02 | 64.09 |
| [`debug.session.ensure`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-ensure-function-ensure-name-src-debug-session-ml-339976542) | `src/debug/session.ml:51` | 9 | 12 | 7 | 6 | 1 | 455.79 | 59.63 |
| [`debug.session.execute`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-execute-function-execute-state-exe-args-monitor-src-debug-session-ml-734187027) | `src/debug/session.ml:135` | 24 | 22 | 11 | 18 | 4 | 1367.08 | 46.46 |
| [`debug.session.link`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-link-function-link-name-src-debug-session-ml-1016187506) | `src/debug/session.ml:41` | 4 | 2 | 1 | 0 | 0 | 100 | 72.73 |
| [`debug.session.pause`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-pause-function-pause-state-job-key-file-line-fn-stack-locals-stepping-note-src-debug-session-ml-1848504998) | `src/debug/session.ml:101` | 22 | 21 | 11 | 12 | 2 | 1544.58 | 46.91 |
| [`debug.session.read`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-read-function-read-name-src-debug-session-ml-1148064454) | `src/debug/session.ml:77` | 5 | 4 | 2 | 1 | 1 | 135.93 | 69.55 |
| [`debug.session.relative`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-relative-function-relative-root-name-src-debug-session-ml-707656690) | `src/debug/session.ml:35` | 4 | 3 | 2 | 1 | 1 | 186.91 | 70.69 |
| [`debug.session.slash`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-slash-function-slash-name-src-debug-session-ml-1158577268) | `src/debug/session.ml:30` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`debug.session.write`](File-src-debug-session-ml-1698829509.md#function-function-debug-session-write-function-write-name-text-src-debug-session-ml-2127278927) | `src/debug/session.ml:66` | 9 | 8 | 4 | 4 | 2 | 353.11 | 60.81 |
| [`debug.snapshots._gate`](File-src-debug-snapshots-ml-1357334614.md#function-function-debug-snapshots-gate-function-gate-image-src-debug-snapshots-ml-1762035144) | `src/debug/snapshots.ml:30` | 6 | 4 | 4 | 4 | 2 | 247.25 | 65.73 |
| [`debug.snapshots._stack`](File-src-debug-snapshots-ml-1357334614.md#function-function-debug-snapshots-stack-function-stack-image-target-row-item-src-debug-snapshots-ml-799785896) | `src/debug/snapshots.ml:13` | 13 | 13 | 5 | 6 | 2 | 769.78 | 54.82 |
| [`debug.snapshots.run`](File-src-debug-snapshots-ml-1357334614.md#function-function-debug-snapshots-run-function-run-state-output-args-src-debug-snapshots-ml-228097322) | `src/debug/snapshots.ml:38` | 44 | 43 | 16 | 32 | 4 | 2666.36 | 38.01 |
| [`debug.trace._add`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-add-function-add-t-tid-handle-src-debug-trace-ml-205492956) | `src/debug/trace.ml:31` | 4 | 2 | 1 | 0 | 0 | 151.24 | 71.47 |
| [`debug.trace._context`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-context-function-context-t-write-src-debug-trace-ml-359553640) | `src/debug/trace.ml:181` | 12 | 10 | 4 | 5 | 2 | 548.01 | 56.74 |
| [`debug.trace._require`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-require-function-require-ok-src-debug-trace-ml-1854731233) | `src/debug/trace.ml:37` | 3 | 2 | 2 | 1 | 1 | 76.15 | 76.15 |
| [`debug.trace._select`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-select-function-select-t-tid-src-debug-trace-ml-1143309748) | `src/debug/trace.ml:23` | 6 | 4 | 1 | 0 | 0 | 195.4 | 66.85 |
| [`debug.trace._wait`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-wait-function-wait-t-src-debug-trace-ml-633335825) | `src/debug/trace.ml:201` | 52 | 49 | 20 | 25 | 2 | 2916.27 | 35.62 |
| [`debug.trace.close`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-close-function-close-t-src-debug-trace-ml-1436261513) | `src/debug/trace.ml:288` | 7 | 5 | 3 | 3 | 2 | 263.11 | 64.22 |
| [`debug.trace.resume`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-resume-function-resume-t-sites-stepping-src-debug-trace-ml-918043585) | `src/debug/trace.ml:256` | 20 | 18 | 5 | 5 | 2 | 1111.77 | 49.62 |
| [`debug.trace.returnPC`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-returnpc-function-returnpc-t-address-src-debug-trace-ml-1564241763) | `src/debug/trace.ml:279` | 7 | 7 | 3 | 2 | 1 | 333.67 | 63.49 |
| [`debug.trace.start`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-start-function-start-state-output-args-image-src-debug-trace-ml-645232205) | `src/debug/trace.ml:195` | 4 | 2 | 1 | 0 | 0 | 383.78 | 68.64 |
| [`debug.trace.wait`](File-src-debug-trace-ml-1882382678.md#function-function-debug-trace-wait-function-wait-t-state-src-debug-trace-ml-1662708742) | `src/debug/trace.ml:298` | 11 | 9 | 7 | 10 | 3 | 456.57 | 57.72 |
| [`debug.values._append`](File-src-debug-values-ml-458686383.md#function-function-debug-values-append-function-append-rows-depth-key-item-watch-src-debug-values-ml-1930400612) | `src/debug/values.ml:130` | 11 | 11 | 8 | 8 | 2 | 838.74 | 55.74 |
| [`debug.values._binary`](File-src-debug-values-ml-458686383.md#function-function-debug-values-binary-function-binary-a-op-b-src-debug-values-ml-1963146491) | `src/debug/values.ml:49` | 18 | 31 | 19 | 18 | 1 | 1167.86 | 48.58 |
| [`debug.values._eval`](File-src-debug-values-ml-458686383.md#function-function-debug-values-eval-function-eval-expr-locals-depth-src-debug-values-ml-806447463) | `src/debug/values.ml:69` | 38 | 45 | 30 | 42 | 3 | 3233.32 | 36.93 |
| [`debug.values._matches`](File-src-debug-values-ml-458686383.md#function-function-debug-values-matches-function-matches-expr-locals-src-debug-values-ml-817441404) | `src/debug/values.ml:151` | 3 | 1 | 1 | 0 | 0 | 78.87 | 76.18 |
| [`debug.values._member`](File-src-debug-values-ml-458686383.md#function-function-debug-values-member-function-member-items-key-src-debug-values-ml-1784056518) | `src/debug/values.ml:33` | 6 | 4 | 3 | 3 | 2 | 195.04 | 66.59 |
| [`debug.values._scalar`](File-src-debug-values-ml-458686383.md#function-function-debug-values-scalar-function-scalar-item-src-debug-values-ml-191936210) | `src/debug/values.ml:18` | 13 | 15 | 9 | 9 | 2 | 578.25 | 55.15 |
| [`debug.values._summary`](File-src-debug-values-ml-458686383.md#function-function-debug-values-summary-function-summary-item-src-debug-values-ml-1962759412) | `src/debug/values.ml:117` | 11 | 11 | 6 | 6 | 2 | 425 | 58.07 |
| [`debug.values._truth`](File-src-debug-values-ml-458686383.md#function-function-debug-values-truth-function-truth-value-src-debug-values-ml-515263634) | `src/debug/values.ml:41` | 6 | 7 | 4 | 3 | 1 | 208.15 | 66.25 |
| [`debug.values.condition`](File-src-debug-values-ml-458686383.md#function-function-debug-values-condition-function-condition-config-key-locals-src-debug-values-ml-632512272) | `src/debug/values.ml:156` | 10 | 7 | 7 | 9 | 3 | 528.54 | 58.18 |
| [`debug.values.details`](File-src-debug-values-ml-458686383.md#function-function-debug-values-details-function-details-locals-note-src-debug-values-ml-1963225153) | `src/debug/values.ml:191` | 8 | 6 | 3 | 2 | 1 | 412.08 | 61.59 |
| [`debug.values.evaluate`](File-src-debug-values-ml-458686383.md#function-function-debug-values-evaluate-function-evaluate-text-locals-src-debug-values-ml-1724447968) | `src/debug/values.ml:109` | 6 | 6 | 3 | 2 | 1 | 356.7 | 64.75 |
| [`debug.values.primitive`](File-src-debug-values-ml-458686383.md#function-function-debug-values-primitive-function-primitive-value-src-debug-values-ml-892200592) | `src/debug/values.ml:12` | 4 | 3 | 3 | 2 | 1 | 203.56 | 70.3 |
| [`debug.values.refresh`](File-src-debug-values-ml-458686383.md#function-function-debug-values-refresh-function-refresh-path-config-locals-note-previous-src-debug-values-ml-5190791) | `src/debug/values.ml:168` | 21 | 23 | 9 | 11 | 2 | 1168.24 | 48.47 |
| [`debug.values.settings`](File-src-debug-values-ml-458686383.md#function-function-debug-values-settings-function-settings-path-src-debug-values-ml-1352067596) | `src/debug/values.ml:143` | 6 | 5 | 5 | 4 | 1 | 354.63 | 64.5 |
| [`designer.catalog.checks`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-checks-function-checks-kind-src-designer-catalog-ml-1586444005) | `src/designer/catalog.ml:46` | 3 | 1 | 1 | 0 | 0 | 76.15 | 76.28 |
| [`designer.catalog.choices`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-choices-function-choices-kind-src-designer-catalog-ml-702197385) | `src/designer/catalog.ml:51` | 3 | 1 | 1 | 0 | 0 | 127.44 | 74.72 |
| [`designer.catalog.container`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-container-function-container-kind-src-designer-catalog-ml-1208562391) | `src/designer/catalog.ml:41` | 3 | 1 | 1 | 0 | 0 | 110.36 | 75.15 |
| [`designer.catalog.contains`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-contains-function-contains-items-value-src-designer-catalog-ml-328379760) | `src/designer/catalog.ml:6` | 6 | 4 | 3 | 3 | 2 | 112.59 | 68.26 |
| [`designer.catalog.defaults`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-defaults-function-defaults-node-n-src-designer-catalog-ml-1757109215) | `src/designer/catalog.ml:109` | 23 | 27 | 15 | 17 | 2 | 1854.19 | 45.39 |
| [`designer.catalog.events`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-events-function-events-kind-src-designer-catalog-ml-839700449) | `src/designer/catalog.ml:61` | 15 | 24 | 14 | 13 | 1 | 1843.14 | 49.6 |
| [`designer.catalog.height`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-height-function-height-kind-src-designer-catalog-ml-786002445) | `src/designer/catalog.ml:94` | 13 | 21 | 14 | 13 | 1 | 1105.8 | 52.51 |
| [`designer.catalog.key`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-key-function-key-kind-src-designer-catalog-ml-817440531) | `src/designer/catalog.ml:78` | 14 | 19 | 13 | 13 | 2 | 534.71 | 54.15 |
| [`designer.catalog.layout`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-layout-function-layout-kind-src-designer-catalog-ml-633294361) | `src/designer/catalog.ml:36` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`designer.catalog.layouts`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-layouts-function-layouts-src-designer-catalog-ml-1656306173) | `src/designer/catalog.ml:31` | 3 | 1 | 1 | 0 | 0 | 78.14 | 76.2 |
| [`designer.catalog.number`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-number-function-number-kind-src-designer-catalog-ml-148455045) | `src/designer/catalog.ml:56` | 3 | 1 | 1 | 0 | 0 | 96 | 75.58 |
| [`designer.catalog.pages`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-pages-function-pages-src-designer-catalog-ml-595485695) | `src/designer/catalog.ml:14` | 3 | 1 | 1 | 0 | 0 | 78.14 | 76.2 |
| [`designer.catalog.types`](File-src-designer-catalog-ml-1832282030.md#function-function-designer-catalog-types-function-types-src-designer-catalog-ml-1833372609) | `src/designer/catalog.ml:19` | 10 | 1 | 1 | 0 | 0 | 678.78 | 58.22 |
| [`designer.form._check`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-check-function-check-node-depth-ids-src-designer-form-ml-1468422010) | `src/designer/form.ml:174` | 35 | 42 | 33 | 39 | 3 | 2871.95 | 37.66 |
| [`designer.form._fits`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-fits-function-fits-f-rect-src-designer-form-ml-2045687125) | `src/designer/form.ml:169` | 3 | 1 | 1 | 0 | 0 | 289.86 | 72.22 |
| [`designer.form._handlers`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-handlers-function-handlers-node-names-src-designer-form-ml-1519573999) | `src/designer/form.ml:475` | 13 | 9 | 6 | 8 | 3 | 496.31 | 56.02 |
| [`designer.form._has`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-has-function-has-node-id-src-designer-form-ml-387165078) | `src/designer/form.ml:52` | 7 | 6 | 4 | 4 | 2 | 241.48 | 64.34 |
| [`designer.form._id`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-id-function-id-value-src-designer-form-ml-463418534) | `src/designer/form.ml:30` | 13 | 15 | 15 | 16 | 2 | 847.87 | 53.18 |
| [`designer.form._number`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-number-function-number-value-fallback-src-designer-form-ml-1844571492) | `src/designer/form.ml:61` | 4 | 3 | 2 | 1 | 1 | 87.57 | 73 |
| [`designer.form._positive`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-positive-function-positive-value-src-designer-form-ml-1648040466) | `src/designer/form.ml:95` | 4 | 3 | 2 | 1 | 1 | 62.27 | 74.03 |
| [`designer.form._publish`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-publish-function-publish-path-text-replace-src-designer-form-ml-525273943) | `src/designer/form.ml:596` | 10 | 13 | 4 | 3 | 1 | 599.71 | 58.2 |
| [`designer.form._resolve`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-resolve-function-resolve-f-value-src-designer-form-ml-382251136) | `src/designer/form.ml:67` | 11 | 9 | 6 | 8 | 3 | 417.95 | 58.12 |
| [`designer.form._snap`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-snap-function-snap-v-limit-src-designer-form-ml-1940472108) | `src/designer/form.ml:323` | 6 | 6 | 4 | 3 | 1 | 202.05 | 66.34 |
| [`designer.form._unique`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-unique-function-unique-f-id-exclude-src-designer-form-ml-842672948) | `src/designer/form.ml:45` | 5 | 5 | 4 | 3 | 1 | 312.48 | 66.75 |
| [`designer.form.add`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-add-function-add-f-kind-x-y-src-designer-form-ml-184406134) | `src/designer/form.ml:381` | 50 | 57 | 25 | 26 | 2 | 3541.18 | 34.72 |
| [`designer.form.align`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-align-function-align-f-index-mode-src-designer-form-ml-468532692) | `src/designer/form.ml:247` | 17 | 17 | 12 | 11 | 1 | 1049.82 | 50.39 |
| [`designer.form.bind`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-bind-function-bind-node-event-value-src-designer-form-ml-493203474) | `src/designer/form.ml:458` | 15 | 17 | 10 | 10 | 2 | 873.56 | 52.4 |
| [`designer.form.blank`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-blank-function-blank-root-src-designer-form-ml-1969827719) | `src/designer/form.ml:318` | 3 | 1 | 1 | 0 | 0 | 55.35 | 77.25 |
| [`designer.form.box`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-box-function-box-f-index-src-designer-form-ml-1030203531) | `src/designer/form.ml:103` | 64 | 68 | 28 | 53 | 3 | 3914.14 | 31.68 |
| [`designer.form.enter`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-enter-function-enter-f-index-src-designer-form-ml-548431025) | `src/designer/form.ml:213` | 13 | 13 | 5 | 4 | 1 | 780.7 | 54.77 |
| [`designer.form.extra`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-extra-function-extra-f-index-src-designer-form-ml-687347105) | `src/designer/form.ml:512` | 15 | 18 | 8 | 8 | 2 | 1055.37 | 52.1 |
| [`designer.form.handler`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-handler-function-handler-node-event-src-designer-form-ml-2001212111) | `src/designer/form.ml:451` | 5 | 4 | 2 | 1 | 1 | 166.91 | 68.92 |
| [`designer.form.move`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-move-function-move-f-i-x-y-src-designer-form-ml-1698732417) | `src/designer/form.ml:331` | 7 | 6 | 3 | 2 | 1 | 515.74 | 62.17 |
| [`designer.form.parse`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-parse-function-parse-root-path-source-src-designer-form-ml-145912651) | `src/designer/form.ml:295` | 20 | 26 | 16 | 15 | 1 | 2212.43 | 46.05 |
| [`designer.form.remove`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-remove-function-remove-f-index-src-designer-form-ml-1003253785) | `src/designer/form.ml:434` | 9 | 8 | 5 | 5 | 2 | 391.38 | 60.36 |
| [`designer.form.resize`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-resize-function-resize-f-width-height-src-designer-form-ml-458351230) | `src/designer/form.ml:269` | 21 | 21 | 12 | 12 | 2 | 960.94 | 48.66 |
| [`designer.form.save`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-save-function-save-f-stem-src-designer-form-ml-1643477368) | `src/designer/form.ml:610` | 25 | 26 | 9 | 12 | 2 | 1399.93 | 46.27 |
| [`designer.form.set_extra`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-set-extra-function-set-extra-node-value-src-designer-form-ml-581266360) | `src/designer/form.ml:529` | 31 | 32 | 27 | 37 | 3 | 2055.51 | 40.64 |
| [`designer.form.set_title`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-set-title-function-set-title-f-value-src-designer-form-ml-1953013234) | `src/designer/form.ml:85` | 3 | 2 | 2 | 1 | 1 | 141.78 | 74.26 |
| [`designer.form.size_control`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-size-control-function-size-control-f-i-w-h-src-designer-form-ml-1336061889) | `src/designer/form.ml:340` | 9 | 8 | 4 | 3 | 1 | 496.31 | 59.77 |
| [`designer.form.stubs`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-stubs-function-stubs-f-source-modern-src-designer-form-ml-1997541997) | `src/designer/form.ml:493` | 17 | 15 | 6 | 7 | 2 | 649.67 | 52.66 |
| [`designer.form.target`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-target-function-target-f-index-src-designer-form-ml-1513130617) | `src/designer/form.ml:445` | 4 | 3 | 2 | 1 | 1 | 112.59 | 72.23 |
| [`designer.form.text`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-text-function-text-f-i-src-designer-form-ml-1772855610) | `src/designer/form.ml:90` | 3 | 1 | 1 | 0 | 0 | 126.71 | 74.73 |
| [`designer.form.title`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-title-function-title-f-src-designer-form-ml-335938145) | `src/designer/form.ml:80` | 3 | 1 | 1 | 0 | 0 | 98.99 | 75.48 |
| [`designer.form.types`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-types-function-types-src-designer-form-ml-1052145549) | `src/designer/form.ml:25` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`designer.form.up`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-up-function-up-f-src-designer-form-ml-1263493165) | `src/designer/form.ml:228` | 17 | 15 | 3 | 2 | 1 | 698.07 | 52.84 |
| [`designer.form.update`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-update-function-update-f-index-id-caption-rect-value-src-designer-form-ml-133161337) | `src/designer/form.ml:568` | 26 | 28 | 22 | 25 | 2 | 1894.09 | 43.23 |
| [`designer.form.vacant`](File-src-designer-form-ml-1909357429.md#function-function-designer-form-vacant-function-vacant-f-kind-src-designer-form-ml-1930744407) | `src/designer/form.ml:353` | 22 | 21 | 11 | 18 | 4 | 965.88 | 48.34 |
| [`diagnostics.logging.append`](File-src-diagnostics-logging-ml-1029477099.md#function-function-diagnostics-logging-append-function-append-logpath-level-component-message-src-diagnostics-logging-ml-408517082) | `src/diagnostics/logging.ml:81` | 17 | 16 | 6 | 5 | 1 | 1323.93 | 50.49 |
| [`diagnostics.logging.configure`](File-src-diagnostics-logging-ml-1029477099.md#function-function-diagnostics-logging-configure-function-configure-root-src-diagnostics-logging-ml-1200871081) | `src/diagnostics/logging.ml:39` | 10 | 10 | 6 | 6 | 2 | 451.89 | 58.79 |
| [`diagnostics.logging.errorText`](File-src-diagnostics-logging-ml-1029477099.md#function-function-diagnostics-logging-errortext-function-errortext-err-src-diagnostics-logging-ml-486949404) | `src/diagnostics/logging.ml:106` | 8 | 10 | 8 | 7 | 1 | 605.26 | 59.74 |
| [`diagnostics.logging.oneLine`](File-src-diagnostics-logging-ml-1029477099.md#function-function-diagnostics-logging-oneline-function-oneline-value-src-diagnostics-logging-ml-1571982460) | `src/diagnostics/logging.ml:60` | 6 | 6 | 3 | 2 | 1 | 320.63 | 65.07 |
| [`diagnostics.logging.recent`](File-src-diagnostics-logging-ml-1029477099.md#function-function-diagnostics-logging-recent-function-recent-logpath-src-diagnostics-logging-ml-805556212) | `src/diagnostics/logging.ml:117` | 7 | 8 | 6 | 5 | 1 | 433.82 | 62.29 |
| [`diagnostics.logging.timestamp`](File-src-diagnostics-logging-ml-1029477099.md#function-function-diagnostics-logging-timestamp-function-timestamp-src-diagnostics-logging-ml-664808237) | `src/diagnostics/logging.ml:68` | 7 | 7 | 3 | 2 | 1 | 254.19 | 64.32 |
| [`editor.actions._activate`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-activate-function-activate-st-spans-src-editor-actions-ml-788402605) | `src/editor/actions.ml:140` | 10 | 8 | 1 | 0 | 0 | 313.82 | 60.57 |
| [`editor.actions.accepts`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-accepts-function-accepts-msg-src-editor-actions-ml-29617064) | `src/editor/actions.ml:212` | 6 | 6 | 5 | 4 | 1 | 458.43 | 63.72 |
| [`editor.actions.apply`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-apply-function-apply-editor-edit-src-editor-actions-ml-1511771632) | `src/editor/actions.ml:367` | 9 | 6 | 3 | 2 | 1 | 362.22 | 60.86 |
| [`editor.actions.arrange`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-arrange-function-arrange-st-changed-src-editor-actions-ml-1164284290) | `src/editor/actions.ml:414` | 47 | 46 | 11 | 13 | 2 | 2647.65 | 38.08 |
| [`editor.actions.cancel`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-cancel-function-cancel-st-src-editor-actions-ml-1288758138) | `src/editor/actions.ml:95` | 10 | 7 | 2 | 1 | 1 | 138.3 | 62.93 |
| [`editor.actions.decorate`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-decorate-function-decorate-st-src-editor-actions-ml-520956558) | `src/editor/actions.ml:118` | 18 | 17 | 5 | 7 | 3 | 899.84 | 51.26 |
| [`editor.actions.enterLine`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-enterline-function-enterline-editor-path-src-editor-actions-ml-336015993) | `src/editor/actions.ml:276` | 31 | 28 | 12 | 14 | 2 | 1999.43 | 42.74 |
| [`editor.actions.extend`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-extend-function-extend-st-text-id-word-src-editor-actions-ml-1580649328) | `src/editor/actions.ml:159` | 50 | 46 | 22 | 36 | 4 | 2292 | 36.45 |
| [`editor.actions.indent`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-indent-function-indent-editor-modern-reverse-src-editor-actions-ml-254216329) | `src/editor/actions.ml:224` | 49 | 42 | 21 | 44 | 5 | 2392.37 | 36.65 |
| [`editor.actions.menu`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-menu-function-menu-edit-menu-src-editor-actions-ml-1155240211) | `src/editor/actions.ml:55` | 10 | 8 | 1 | 0 | 0 | 572.08 | 58.74 |
| [`editor.actions.multiple`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-multiple-function-multiple-src-editor-actions-ml-1915393967) | `src/editor/actions.ml:88` | 4 | 2 | 1 | 0 | 0 | 51.89 | 74.72 |
| [`editor.actions.pinChange`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-pinchange-function-pinchange-st-src-editor-actions-ml-985398420) | `src/editor/actions.ml:478` | 12 | 13 | 5 | 4 | 1 | 535.29 | 56.68 |
| [`editor.actions.pinned`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-pinned-function-pinned-st-focused-src-editor-actions-ml-2064728329) | `src/editor/actions.ml:465` | 10 | 10 | 10 | 10 | 2 | 562.54 | 57.58 |
| [`editor.actions.relocatePin`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-relocatepin-function-relocatepin-paths-replacements-src-editor-actions-ml-2033917946) | `src/editor/actions.ml:403` | 7 | 7 | 4 | 4 | 2 | 246.12 | 64.28 |
| [`editor.actions.shortcut`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-shortcut-function-shortcut-msg-src-editor-actions-ml-1932708754) | `src/editor/actions.ml:68` | 18 | 23 | 18 | 18 | 2 | 855.41 | 49.67 |
| [`editor.actions.split`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-split-function-split-st-src-editor-actions-ml-1465101594) | `src/editor/actions.ml:379` | 21 | 17 | 2 | 1 | 1 | 523.19 | 51.85 |
| [`editor.actions.status`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-status-function-status-src-editor-actions-ml-195522779) | `src/editor/actions.ml:110` | 5 | 4 | 2 | 1 | 1 | 104 | 70.36 |
| [`editor.actions.type_key`](File-src-editor-actions-ml-1606765986.md#function-function-editor-actions-type-key-function-type-key-st-text-key-src-editor-actions-ml-979544596) | `src/editor/actions.ml:315` | 42 | 40 | 13 | 15 | 2 | 2704.76 | 38.81 |
| [`editor.buffer._insert_line`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-insert-line-function-insert-line-buf-idx-text-src-editor-buffer-ml-681342136) | `src/editor/buffer.ml:160` | 20 | 20 | 7 | 6 | 1 | 751.61 | 50.54 |
| [`editor.buffer._lines_from_text`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-lines-from-text-function-lines-from-text-text-src-editor-buffer-ml-613297664) | `src/editor/buffer.ml:54` | 7 | 7 | 4 | 3 | 1 | 276.9 | 63.93 |
| [`editor.buffer._normalize_text`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-normalize-text-function-normalize-text-text-src-editor-buffer-ml-629051104) | `src/editor/buffer.ml:47` | 4 | 3 | 2 | 1 | 1 | 168.56 | 71.01 |
| [`editor.buffer._remove_line`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-remove-line-function-remove-line-buf-idx-src-editor-buffer-ml-1041240251) | `src/editor/buffer.ml:184` | 17 | 15 | 6 | 6 | 2 | 554.88 | 53.14 |
| [`editor.buffer._set_line`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-set-line-function-set-line-buf-idx-text-src-editor-buffer-ml-623625672) | `src/editor/buffer.ml:148` | 7 | 7 | 5 | 4 | 1 | 312.48 | 63.42 |
| [`editor.buffer._text_from_lines`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-text-from-lines-function-text-from-lines-lines-src-editor-buffer-ml-1720281488) | `src/editor/buffer.ml:64` | 4 | 3 | 2 | 1 | 1 | 116.76 | 72.12 |
| [`editor.buffer.backspace`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-backspace-function-backspace-buf-src-editor-buffer-ml-1275070160) | `src/editor/buffer.ml:234` | 23 | 20 | 4 | 3 | 1 | 976.11 | 48.82 |
| [`editor.buffer.clamp_cursor`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-clamp-cursor-function-clamp-cursor-buf-src-editor-buffer-ml-696848186) | `src/editor/buffer.ml:124` | 19 | 28 | 15 | 14 | 1 | 1261.8 | 48.37 |
| [`editor.buffer.current_line`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-current-line-function-current-line-buf-src-editor-buffer-ml-1331792558) | `src/editor/buffer.ml:114` | 7 | 8 | 4 | 3 | 1 | 292.56 | 63.76 |
| [`editor.buffer.delete_forward`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-delete-forward-function-delete-forward-buf-src-editor-buffer-ml-1623774046) | `src/editor/buffer.ml:261` | 17 | 14 | 4 | 3 | 1 | 800.17 | 52.29 |
| [`editor.buffer.ensure_cursor_visible`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-ensure-cursor-visible-function-ensure-cursor-visible-buf-visible-lines-src-editor-buffer-ml-2606582) | `src/editor/buffer.ml:357` | 12 | 11 | 7 | 6 | 1 | 456.47 | 56.9 |
| [`editor.buffer.insert_text`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-insert-text-function-insert-text-buf-text-src-editor-buffer-ml-685360723) | `src/editor/buffer.ml:205` | 11 | 10 | 3 | 2 | 1 | 574.48 | 57.56 |
| [`editor.buffer.line_count`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-line-count-function-line-count-buf-src-editor-buffer-ml-1115540874) | `src/editor/buffer.ml:107` | 4 | 3 | 3 | 2 | 1 | 145.95 | 71.31 |
| [`editor.buffer.load_file`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-load-file-function-load-file-path-src-editor-buffer-ml-1910050490) | `src/editor/buffer.ml:79` | 13 | 8 | 5 | 4 | 1 | 366.86 | 57.07 |
| [`editor.buffer.move_down`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-move-down-function-move-down-buf-src-editor-buffer-ml-438300106) | `src/editor/buffer.ml:320` | 5 | 4 | 2 | 1 | 1 | 179.31 | 68.7 |
| [`editor.buffer.move_end`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-move-end-function-move-end-buf-src-editor-buffer-ml-1984802330) | `src/editor/buffer.ml:335` | 5 | 3 | 1 | 0 | 0 | 120 | 70.06 |
| [`editor.buffer.move_home`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-move-home-function-move-home-buf-src-editor-buffer-ml-308872764) | `src/editor/buffer.ml:328` | 4 | 2 | 1 | 0 | 0 | 60.94 | 74.23 |
| [`editor.buffer.move_left`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-move-left-function-move-left-buf-src-editor-buffer-ml-855193164) | `src/editor/buffer.ml:281` | 12 | 7 | 3 | 3 | 2 | 316.65 | 58.55 |
| [`editor.buffer.move_right`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-move-right-function-move-right-buf-src-editor-buffer-ml-1641846218) | `src/editor/buffer.ml:296` | 13 | 8 | 3 | 3 | 2 | 366.8 | 57.34 |
| [`editor.buffer.move_up`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-move-up-function-move-up-buf-src-editor-buffer-ml-1566193836) | `src/editor/buffer.ml:312` | 5 | 4 | 2 | 1 | 1 | 147.15 | 69.31 |
| [`editor.buffer.new_buffer`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-new-buffer-function-new-buffer-path-text-src-editor-buffer-ml-966634295) | `src/editor/buffer.ml:72` | 4 | 2 | 1 | 0 | 0 | 148 | 71.54 |
| [`editor.buffer.newline`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-newline-function-newline-buf-src-editor-buffer-ml-1278469390) | `src/editor/buffer.ml:219` | 12 | 11 | 2 | 1 | 1 | 550 | 57 |
| [`editor.buffer.save`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-save-function-save-buf-src-editor-buffer-ml-561051910) | `src/editor/buffer.ml:95` | 9 | 7 | 3 | 2 | 1 | 278.63 | 61.66 |
| [`editor.buffer.scroll`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-scroll-function-scroll-buf-delta-src-editor-buffer-ml-434266126) | `src/editor/buffer.ml:344` | 9 | 11 | 5 | 4 | 1 | 362.22 | 60.59 |
| [`editor.buffer.set_cursor`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-set-cursor-function-set-cursor-buf-line-col-src-editor-buffer-ml-657061884) | `src/editor/buffer.ml:374` | 6 | 5 | 2 | 1 | 1 | 164.23 | 67.24 |
| [`editor.buffer.word_prefix`](File-src-editor-buffer-ml-1966067569.md#function-function-editor-buffer-word-prefix-function-word-prefix-buf-src-editor-buffer-ml-363684940) | `src/editor/buffer.ml:383` | 17 | 17 | 5 | 6 | 2 | 797.29 | 52.17 |
| [`editor.pattern._accept`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-accept-function-accept-node-ch-src-editor-pattern-ml-888544792) | `src/editor/pattern.ml:249` | 19 | 24 | 12 | 14 | 3 | 1150.5 | 49.06 |
| [`editor.pattern._atom`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-atom-function-atom-p-depth-src-editor-pattern-ml-353785152) | `src/editor/pattern.ml:53` | 60 | 57 | 30 | 52 | 4 | 3559.15 | 32.31 |
| [`editor.pattern._compile`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-compile-function-compile-p-branches-rest-backward-false-src-editor-pattern-ml-951137150) | `src/editor/pattern.ml:196` | 34 | 35 | 14 | 29 | 4 | 1670.58 | 42.14 |
| [`editor.pattern._emit`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-emit-function-emit-p-node-rest-backward-src-editor-pattern-ml-287984578) | `src/editor/pattern.ml:175` | 17 | 20 | 6 | 5 | 1 | 1263.31 | 50.64 |
| [`editor.pattern._escape`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-escape-function-escape-ch-src-editor-pattern-ml-245744754) | `src/editor/pattern.ml:32` | 6 | 7 | 4 | 3 | 1 | 144 | 67.37 |
| [`editor.pattern._localRefs`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-localrefs-function-localrefs-branches-inherited-src-editor-pattern-ml-947893701) | `src/editor/pattern.ml:161` | 12 | 9 | 8 | 15 | 4 | 423.73 | 56.99 |
| [`editor.pattern._number`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-number-function-number-p-src-editor-pattern-ml-1771469171) | `src/editor/pattern.ml:115` | 10 | 10 | 5 | 5 | 2 | 428.12 | 59.09 |
| [`editor.pattern._parse`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-parse-function-parse-p-depth-src-editor-pattern-ml-195597288) | `src/editor/pattern.ml:127` | 32 | 35 | 19 | 34 | 4 | 1672.47 | 42.04 |
| [`editor.pattern._peek`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-peek-function-peek-p-src-editor-pattern-ml-768921427) | `src/editor/pattern.ml:18` | 4 | 3 | 2 | 1 | 1 | 130.8 | 71.78 |
| [`editor.pattern._run`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-run-function-run-p-text-start-entry-inherited-anchored-backward-false-finish-1-src-editor-pattern-ml-643668903) | `src/editor/pattern.ml:300` | 92 | 84 | 40 | 129 | 6 | 4545.96 | 26.17 |
| [`editor.pattern._slot`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-slot-function-slot-p-chain-index-src-editor-pattern-ml-400463412) | `src/editor/pattern.ml:270` | 9 | 9 | 4 | 5 | 2 | 350 | 60.83 |
| [`editor.pattern._take`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-take-function-take-p-src-editor-pattern-ml-1009246243) | `src/editor/pattern.ml:24` | 6 | 6 | 2 | 1 | 1 | 171.3 | 67.12 |
| [`editor.pattern._unit`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-unit-function-unit-p-src-editor-pattern-ml-1355207617) | `src/editor/pattern.ml:40` | 11 | 11 | 5 | 6 | 2 | 436.71 | 58.12 |
| [`editor.pattern._word`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-word-function-word-ch-src-editor-pattern-ml-2042497124) | `src/editor/pattern.ml:244` | 3 | 1 | 1 | 0 | 0 | 108.42 | 75.21 |
| [`editor.pattern.expand`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-expand-function-expand-text-slots-replacement-src-editor-pattern-ml-609037663) | `src/editor/pattern.ml:397` | 23 | 20 | 7 | 17 | 4 | 878.97 | 48.74 |
| [`editor.pattern.find`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-find-function-find-p-text-start-src-editor-pattern-ml-1100444800) | `src/editor/pattern.ml:284` | 14 | 13 | 4 | 4 | 2 | 635.9 | 54.83 |
| [`editor.pattern.prepare`](File-src-editor-pattern-ml-301134793.md#function-function-editor-pattern-prepare-function-prepare-query-sensitive-src-editor-pattern-ml-103440441) | `src/editor/pattern.ml:234` | 8 | 10 | 5 | 4 | 1 | 614.01 | 60.1 |
| [`editor.search.preview`](File-src-editor-search-ml-1518446243.md#function-function-editor-search-preview-function-preview-opts-cursor-docs-src-editor-search-ml-212682356) | `src/editor/search.ml:13` | 89 | 100 | 36 | 87 | 5 | 5166.78 | 26.63 |
| [`editor.session._allowed`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-allowed-function-allowed-ws-path-src-editor-session-ml-1346603596) | `src/editor/session.ml:147` | 10 | 11 | 8 | 7 | 1 | 734.43 | 57.04 |
| [`editor.session._history_path`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-history-path-function-history-path-ws-path-src-editor-session-ml-549532802) | `src/editor/session.ml:113` | 3 | 1 | 1 | 0 | 0 | 100 | 75.45 |
| [`editor.session._key`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-key-function-key-path-src-editor-session-ml-59066986) | `src/editor/session.ml:33` | 3 | 1 | 1 | 0 | 0 | 81.41 | 76.08 |
| [`editor.session._make_dir`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-make-dir-function-make-dir-path-src-editor-session-ml-1562545204) | `src/editor/session.ml:79` | 4 | 2 | 1 | 0 | 0 | 100 | 72.73 |
| [`editor.session._publish`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-publish-function-publish-path-text-original-void-src-editor-session-ml-1903894505) | `src/editor/session.ml:44` | 22 | 25 | 10 | 12 | 2 | 1434.55 | 47.27 |
| [`editor.session.checkpoint`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-checkpoint-function-checkpoint-ws-st-discard-src-editor-session-ml-1785019592) | `src/editor/session.ml:193` | 30 | 29 | 12 | 14 | 2 | 1491.43 | 43.94 |
| [`editor.session.create`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-create-function-create-root-src-editor-session-ml-1019926191) | `src/editor/session.ml:90` | 16 | 16 | 11 | 12 | 2 | 894.08 | 51.59 |
| [`editor.session.load`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-load-function-load-ws-src-editor-session-ml-1414100509) | `src/editor/session.ml:162` | 26 | 32 | 22 | 28 | 2 | 2008.37 | 43.05 |
| [`editor.session.normalized`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-normalized-function-normalized-text-src-editor-session-ml-1597596530) | `src/editor/session.ml:39` | 3 | 1 | 1 | 0 | 0 | 102.8 | 75.37 |
| [`editor.session.previous`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-previous-function-previous-ws-path-src-editor-session-ml-1308517108) | `src/editor/session.ml:120` | 4 | 3 | 2 | 1 | 1 | 162.52 | 71.12 |
| [`editor.session.save`](File-src-editor-session-ml-1737070667.md#function-function-editor-session-save-function-save-ws-path-text-expected-src-editor-session-ml-169815733) | `src/editor/session.ml:130` | 15 | 18 | 8 | 8 | 2 | 960.61 | 52.38 |
| [`editor.tools._invoke`](File-src-editor-tools-ml-1710468810.md#function-function-editor-tools-invoke-function-invoke-project-script-request-timeout-src-editor-tools-ml-1569024273) | `src/editor/tools.ml:25` | 29 | 32 | 12 | 12 | 2 | 1757.28 | 43.76 |
| [`editor.tools.format_buffer`](File-src-editor-tools-ml-1710468810.md#function-function-editor-tools-format-buffer-function-format-buffer-st-src-editor-tools-ml-1736606302) | `src/editor/tools.ml:57` | 36 | 35 | 16 | 19 | 3 | 2599.58 | 39.99 |
| [`editor.tools.search`](File-src-editor-tools-ml-1710468810.md#function-function-editor-tools-search-function-search-st-opts-src-editor-tools-ml-2081644244) | `src/editor/tools.ml:100` | 19 | 17 | 8 | 15 | 4 | 1009.09 | 50 |
| [`editor.typing._classic_end`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-classic-end-function-classic-end-line-src-editor-typing-ml-2108417175) | `src/editor/typing.ml:79` | 13 | 14 | 10 | 11 | 2 | 1051.13 | 53.2 |
| [`editor.typing._lex`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-lex-function-lex-line-src-editor-typing-ml-1998329719) | `src/editor/typing.ml:54` | 22 | 21 | 16 | 30 | 3 | 913.14 | 47.83 |
| [`editor.typing._pair`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-pair-function-pair-ch-src-editor-typing-ml-1295925452) | `src/editor/typing.ml:141` | 7 | 9 | 6 | 5 | 1 | 211.77 | 64.47 |
| [`editor.typing._prefix`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-prefix-function-prefix-line-src-editor-typing-ml-1460718669) | `src/editor/typing.ml:44` | 7 | 4 | 4 | 3 | 1 | 239.72 | 64.36 |
| [`editor.typing._word_char`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-word-char-function-word-char-ch-src-editor-typing-ml-1492406314) | `src/editor/typing.ml:151` | 3 | 1 | 1 | 0 | 0 | 57.36 | 77.14 |
| [`editor.typing.comment`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-comment-function-comment-text-a-b-src-editor-typing-ml-428792767) | `src/editor/typing.ml:189` | 25 | 23 | 11 | 15 | 3 | 1535.37 | 45.72 |
| [`editor.typing.line_end`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-line-end-function-line-end-text-pos-src-editor-typing-ml-465448576) | `src/editor/typing.ml:36` | 5 | 4 | 2 | 1 | 1 | 151.27 | 69.22 |
| [`editor.typing.line_start`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-line-start-function-line-start-text-pos-src-editor-typing-ml-718662984) | `src/editor/typing.ml:26` | 6 | 3 | 3 | 2 | 1 | 133.98 | 67.73 |
| [`editor.typing.newline`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-newline-function-newline-text-a-b-modern-src-editor-typing-ml-1603655570) | `src/editor/typing.ml:98` | 39 | 32 | 18 | 28 | 4 | 2028.31 | 39.71 |
| [`editor.typing.parallel_edit`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-parallel-edit-function-parallel-edit-text-ranges-input-backspace-src-editor-typing-ml-1614421063) | `src/editor/typing.ml:243` | 15 | 14 | 9 | 10 | 2 | 803.46 | 52.79 |
| [`editor.typing.rectangle`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-rectangle-function-rectangle-text-origin-current-col-width-src-editor-typing-ml-1296698941) | `src/editor/typing.ml:221` | 16 | 17 | 5 | 6 | 2 | 495.6 | 54.19 |
| [`editor.typing.smart`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-smart-function-smart-text-a-b-key-modern-src-editor-typing-ml-418275917) | `src/editor/typing.ml:161` | 23 | 27 | 23 | 24 | 2 | 1780.66 | 44.44 |
| [`editor.typing.source`](File-src-editor-typing-ml-1677597522.md#function-function-editor-typing-source-function-source-path-src-editor-typing-ml-2111554046) | `src/editor/typing.ml:17` | 5 | 4 | 2 | 1 | 1 | 203.56 | 68.32 |
| [`editor.viewport.index`](File-src-editor-viewport-ml-2063221121.md#function-function-editor-viewport-index-function-index-text-modern-prior-src-editor-viewport-ml-743841707) | `src/editor/viewport.ml:17` | 16 | 13 | 10 | 11 | 2 | 1005.38 | 51.37 |
| [`git.atomic.ensureDirectory`](File-src-git-atomic-ml-1631177797.md#function-function-git-atomic-ensuredirectory-function-ensuredirectory-path-src-git-atomic-ml-942725618) | `src/git/atomic.ml:105` | 6 | 7 | 4 | 3 | 1 | 212.4 | 66.19 |
| [`git.atomic.finish`](File-src-git-atomic-ml-1631177797.md#function-function-git-atomic-finish-function-finish-handle-data-src-git-atomic-ml-382337375) | `src/git/atomic.ml:58` | 18 | 19 | 7 | 8 | 2 | 1008.11 | 50.65 |
| [`git.atomic.publish`](File-src-git-atomic-ml-1631177797.md#function-function-git-atomic-publish-function-publish-source-destination-replaceexisting-src-git-atomic-ml-1430609367) | `src/git/atomic.ml:90` | 7 | 8 | 7 | 6 | 1 | 369.21 | 62.65 |
| [`git.atomic.reserve`](File-src-git-atomic-ml-1631177797.md#function-function-git-atomic-reserve-function-reserve-path-src-git-atomic-ml-1998354864) | `src/git/atomic.ml:44` | 6 | 6 | 4 | 3 | 1 | 318.95 | 64.96 |
| [`git.branches._busy`](File-src-git-branches-ml-411523570.md#function-function-git-branches-busy-function-busy-repo-name-src-git-branches-ml-473521760) | `src/git/branches.ml:89` | 14 | 14 | 9 | 15 | 3 | 889.89 | 53.14 |
| [`git.branches._bytes`](File-src-git-branches-ml-411523570.md#function-function-git-branches-bytes-function-bytes-path-src-git-branches-ml-973319944) | `src/git/branches.ml:43` | 4 | 3 | 2 | 1 | 1 | 114.45 | 72.18 |
| [`git.branches._loose`](File-src-git-branches-ml-411523570.md#function-function-git-branches-loose-function-loose-directory-prefix-found-depth-src-git-branches-ml-466390709) | `src/git/branches.ml:27` | 14 | 12 | 8 | 10 | 2 | 753.97 | 53.78 |
| [`git.branches._refs`](File-src-git-branches-ml-411523570.md#function-function-git-branches-refs-function-refs-repo-packed-prefix-refs-heads-src-git-branches-ml-1424865105) | `src/git/branches.ml:49` | 20 | 17 | 9 | 16 | 4 | 1175.47 | 48.91 |
| [`git.branches._valid`](File-src-git-branches-ml-411523570.md#function-function-git-branches-valid-function-valid-name-src-git-branches-ml-1103254724) | `src/git/branches.ml:15` | 10 | 9 | 12 | 13 | 2 | 699.84 | 56.65 |
| [`git.branches._without`](File-src-git-branches-ml-411523570.md#function-function-git-branches-without-function-without-packed-name-src-git-branches-ml-1865563364) | `src/git/branches.ml:105` | 11 | 11 | 5 | 5 | 2 | 479.27 | 57.84 |
| [`git.branches.list`](File-src-git-branches-ml-411523570.md#function-function-git-branches-list-function-list-repo-src-git-branches-ml-620683105) | `src/git/branches.ml:72` | 15 | 10 | 3 | 3 | 2 | 641.69 | 54.28 |
| [`git.branches.update`](File-src-git-branches-ml-411523570.md#function-function-git-branches-update-function-update-repo-action-name-proposed-src-git-branches-ml-879327016) | `src/git/branches.ml:122` | 51 | 47 | 22 | 27 | 2 | 3935.75 | 34.62 |
| [`git.changes._anchor`](File-src-git-changes-ml-1167977147.md#function-function-git-changes-anchor-function-anchor-a-b-x-y-n-m-src-git-changes-ml-1073573000) | `src/git/changes.ml:27` | 18 | 18 | 16 | 23 | 3 | 1106.96 | 49.15 |
| [`git.changes._lines`](File-src-git-changes-ml-1167977147.md#function-function-git-changes-lines-function-lines-text-src-git-changes-ml-149004010) | `src/git/changes.ml:9` | 10 | 10 | 5 | 4 | 1 | 475.6 | 58.77 |
| [`git.changes._marker`](File-src-git-changes-ml-1167977147.md#function-function-git-changes-marker-function-marker-line-src-git-changes-ml-1509842273) | `src/git/changes.ml:76` | 9 | 11 | 12 | 11 | 1 | 584.2 | 58.2 |
| [`git.changes._part`](File-src-git-changes-ml-1167977147.md#function-function-git-changes-part-function-part-lines-first-last-src-git-changes-ml-761182962) | `src/git/changes.ml:21` | 4 | 3 | 2 | 1 | 1 | 172.88 | 70.93 |
| [`git.changes.chunks`](File-src-git-changes-ml-1167977147.md#function-function-git-changes-chunks-function-chunks-before-after-src-git-changes-ml-410461218) | `src/git/changes.ml:52` | 22 | 25 | 11 | 13 | 2 | 1282.97 | 47.47 |
| [`git.changes.conflicts`](File-src-git-changes-ml-1167977147.md#function-function-git-changes-conflicts-function-conflicts-text-src-git-changes-ml-2012340116) | `src/git/changes.ml:97` | 42 | 37 | 17 | 28 | 3 | 1753.82 | 39.59 |
| [`git.changes.hasMarkers`](File-src-git-changes-ml-1167977147.md#function-function-git-changes-hasmarkers-function-hasmarkers-text-src-git-changes-ml-747124530) | `src/git/changes.ml:88` | 6 | 4 | 3 | 3 | 2 | 158.32 | 67.22 |
| [`git.checkout._materialize`](File-src-git-checkout-ml-1473956678.md#function-function-git-checkout-materialize-function-materialize-repo-oid-crlf-src-git-checkout-ml-1323691982) | `src/git/checkout.ml:19` | 12 | 13 | 9 | 9 | 2 | 784.5 | 54.98 |
| [`git.checkout._readClean`](File-src-git-checkout-ml-1473956678.md#function-function-git-checkout-readclean-function-readclean-repo-entry-full-checkmode-src-git-checkout-ml-206537937) | `src/git/checkout.ml:33` | 11 | 8 | 5 | 5 | 2 | 593.02 | 57.19 |
| [`git.checkout.plan`](File-src-git-checkout-ml-1473956678.md#function-function-git-checkout-plan-function-plan-repo-state-target-src-git-checkout-ml-709915307) | `src/git/checkout.ml:52` | 48 | 46 | 22 | 35 | 4 | 4443.73 | 34.82 |
| [`git.commit._finishMerge`](File-src-git-commit-ml-443927633.md#function-function-git-commit-finishmerge-function-finishmerge-repo-state-head-mergedata-commitid-src-git-commit-ml-1502537202) | `src/git/commit.ml:243` | 22 | 24 | 8 | 8 | 2 | 1991.38 | 46.54 |
| [`git.commit._identity`](File-src-git-commit-ml-443927633.md#function-function-git-commit-identity-function-identity-repo-src-git-commit-ml-1132056639) | `src/git/commit.ml:268` | 9 | 9 | 4 | 3 | 1 | 550.02 | 59.46 |
| [`git.commit.commitError`](File-src-git-commit-ml-443927633.md#function-function-git-commit-commiterror-function-commiterror-message-src-git-commit-ml-1190340918) | `src/git/commit.ml:44` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`git.commit.create`](File-src-git-commit-ml-443927633.md#function-function-git-commit-create-function-create-repo-message-src-git-commit-ml-752807540) | `src/git/commit.ml:281` | 50 | 56 | 26 | 37 | 3 | 3428.23 | 34.69 |
| [`git.commit.modeNumber`](File-src-git-commit-ml-443927633.md#function-function-git-commit-modenumber-function-modenumber-text-src-git-commit-ml-1291244056) | `src/git/commit.ml:50` | 10 | 9 | 7 | 7 | 2 | 405.21 | 58.99 |
| [`git.commit.modeText`](File-src-git-commit-ml-443927633.md#function-function-git-commit-modetext-function-modetext-mode-src-git-commit-ml-231040104) | `src/git/commit.ml:63` | 10 | 8 | 4 | 3 | 1 | 249.12 | 60.87 |
| [`git.commit.nodeLess`](File-src-git-commit-ml-443927633.md#function-function-git-commit-nodeless-function-nodeless-left-right-src-git-commit-ml-299550606) | `src/git/commit.ml:122` | 7 | 7 | 3 | 2 | 1 | 228.4 | 64.65 |
| [`git.commit.stageDeletion`](File-src-git-commit-ml-443927633.md#function-function-git-commit-stagedeletion-function-stagedeletion-repo-path-src-git-commit-ml-2077409864) | `src/git/commit.ml:77` | 11 | 11 | 5 | 5 | 2 | 546.99 | 57.44 |
| [`git.commit.unstage`](File-src-git-commit-ml-443927633.md#function-function-git-commit-unstage-function-unstage-repo-path-src-git-commit-ml-1048010650) | `src/git/commit.ml:92` | 26 | 24 | 12 | 16 | 3 | 1294.51 | 45.73 |
| [`git.commit.updateRef`](File-src-git-commit-ml-443927633.md#function-function-git-commit-updateref-function-updateref-repo-refname-oldid-newid-src-git-commit-ml-1688006246) | `src/git/commit.ml:217` | 20 | 19 | 5 | 4 | 1 | 1043.73 | 49.81 |
| [`git.commit.validIdentity`](File-src-git-commit-ml-443927633.md#function-function-git-commit-valididentity-function-valididentity-value-src-git-commit-ml-1010577742) | `src/git/commit.ml:205` | 6 | 7 | 7 | 6 | 1 | 442.28 | 63.56 |
| [`git.commit.writeTree`](File-src-git-commit-ml-443927633.md#function-function-git-commit-writetree-function-writetree-repo-entries-prefix-depth-0-src-git-commit-ml-213366048) | `src/git/commit.ml:135` | 67 | 65 | 24 | 63 | 6 | 3733.55 | 31.93 |
| [`git.deflate.adler32`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-adler32-function-adler32-data-src-git-deflate-ml-1303054051) | `src/git/deflate.ml:255` | 11 | 7 | 3 | 3 | 2 | 312.48 | 59.41 |
| [`git.deflate.alignBits`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-alignbits-function-alignbits-reader-src-git-deflate-ml-1721880688) | `src/git/deflate.ml:86` | 4 | 2 | 1 | 0 | 0 | 58.81 | 74.34 |
| [`git.deflate.buildHuffman`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-buildhuffman-function-buildhuffman-lengths-src-git-deflate-ml-1236030736) | `src/git/deflate.ml:93` | 28 | 24 | 10 | 12 | 2 | 1208.59 | 45.5 |
| [`git.deflate.decodeSymbol`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-decodesymbol-function-decodesymbol-reader-table-src-git-deflate-ml-2134335120) | `src/git/deflate.ml:125` | 21 | 20 | 7 | 10 | 3 | 723.27 | 50.19 |
| [`git.deflate.distanceBase`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-distancebase-function-distancebase-index-src-git-deflate-ml-831028873) | `src/git/deflate.ml:241` | 4 | 2 | 1 | 0 | 0 | 404.42 | 68.48 |
| [`git.deflate.distanceExtra`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-distanceextra-function-distanceextra-index-src-git-deflate-ml-399563031) | `src/git/deflate.ml:248` | 4 | 2 | 1 | 0 | 0 | 352.53 | 68.9 |
| [`git.deflate.dynamicTables`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-dynamictables-function-dynamictables-reader-src-git-deflate-ml-1658938854) | `src/git/deflate.ml:170` | 54 | 50 | 16 | 33 | 5 | 2591.99 | 36.16 |
| [`git.deflate.encodeStored`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-encodestored-function-encodestored-raw-src-git-deflate-ml-52322115) | `src/git/deflate.ml:393` | 24 | 26 | 8 | 10 | 2 | 1202.55 | 47.25 |
| [`git.deflate.fixedDistanceTable`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-fixeddistancetable-function-fixeddistancetable-src-git-deflate-ml-68309849) | `src/git/deflate.ml:161` | 6 | 5 | 2 | 1 | 1 | 125.1 | 68.07 |
| [`git.deflate.fixedLiteralTable`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-fixedliteraltable-function-fixedliteraltable-src-git-deflate-ml-1162134955) | `src/git/deflate.ml:148` | 11 | 14 | 6 | 5 | 1 | 452.78 | 57.88 |
| [`git.deflate.gitError`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-giterror-function-giterror-message-src-git-deflate-ml-1348992442) | `src/git/deflate.ml:44` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`git.deflate.hasRange`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-hasrange-function-hasrange-data-offset-size-src-git-deflate-ml-922573879) | `src/git/deflate.ml:52` | 3 | 1 | 1 | 0 | 0 | 148.68 | 74.25 |
| [`git.deflate.inflateRaw`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-inflateraw-function-inflateraw-data-offset-expectedsize-src-git-deflate-ml-689848735) | `src/git/deflate.ml:271` | 65 | 65 | 31 | 81 | 6 | 3606.37 | 31.38 |
| [`git.deflate.inflateZlib`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-inflatezlib-function-inflatezlib-data-expectedsize-src-git-deflate-ml-777552760) | `src/git/deflate.ml:340` | 6 | 6 | 3 | 2 | 1 | 250.77 | 65.82 |
| [`git.deflate.inflateZlibAt`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-inflatezlibat-function-inflatezlibat-data-offset-expectedsize-src-git-deflate-ml-1469479865) | `src/git/deflate.ml:351` | 13 | 17 | 9 | 8 | 1 | 1077.38 | 53.26 |
| [`git.deflate.inflateZlibAuto`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-inflatezlibauto-function-inflatezlibauto-data-maximum-src-git-deflate-ml-1176633781) | `src/git/deflate.ml:368` | 22 | 27 | 16 | 24 | 3 | 1405.58 | 46.52 |
| [`git.deflate.integerDivide`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-integerdivide-function-integerdivide-value-divisor-src-git-deflate-ml-673421706) | `src/git/deflate.ml:59` | 3 | 1 | 1 | 0 | 0 | 75.28 | 76.32 |
| [`git.deflate.lengthBase`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-lengthbase-function-lengthbase-index-src-git-deflate-ml-1059369361) | `src/git/deflate.ml:227` | 4 | 2 | 1 | 0 | 0 | 391.1 | 68.58 |
| [`git.deflate.lengthExtra`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-lengthextra-function-lengthextra-index-src-git-deflate-ml-1014162313) | `src/git/deflate.ml:234` | 4 | 2 | 1 | 0 | 0 | 304.4 | 69.34 |
| [`git.deflate.readBits`](File-src-git-deflate-ml-1200560269.md#function-function-git-deflate-readbits-function-readbits-reader-count-src-git-deflate-ml-588645935) | `src/git/deflate.ml:66` | 17 | 14 | 4 | 4 | 2 | 645.97 | 52.94 |
| [`git.diff.render`](File-src-git-diff-ml-550465383.md#function-function-git-diff-render-function-render-before-after-oldname-newname-src-git-diff-ml-2002327513) | `src/git/diff.ml:21` | 61 | 55 | 27 | 41 | 4 | 3348.89 | 32.74 |
| [`git.diff.staged`](File-src-git-diff-ml-550465383.md#function-function-git-diff-staged-function-staged-repo-path-src-git-diff-ml-1880810296) | `src/git/diff.ml:113` | 21 | 21 | 7 | 8 | 2 | 947.3 | 49.37 |
| [`git.diff.working`](File-src-git-diff-ml-550465383.md#function-function-git-diff-working-function-working-repo-path-src-git-diff-ml-2088694290) | `src/git/diff.ml:86` | 19 | 18 | 6 | 7 | 2 | 1004.02 | 50.28 |
| [`git.hash.digest`](File-src-git-hash-ml-1954384778.md#function-function-git-hash-digest-function-digest-input-algorithm-src-git-hash-ml-2026389354) | `src/git/hash.ml:52` | 5 | 5 | 3 | 2 | 1 | 184.48 | 68.48 |
| [`git.hash.objectId`](File-src-git-hash-ml-1954384778.md#function-function-git-hash-objectid-function-objectid-kind-payload-algorithm-src-git-hash-ml-339696570) | `src/git/hash.ml:62` | 10 | 11 | 5 | 4 | 1 | 713.72 | 57.53 |
| [`git.hash.sha1`](File-src-git-hash-ml-1954384778.md#function-function-git-hash-sha1-function-sha1-input-src-git-hash-ml-874228671) | `src/git/hash.ml:30` | 12 | 14 | 5 | 4 | 1 | 749.53 | 55.66 |
| [`git.history.recent`](File-src-git-history-ml-1860158668.md#function-function-git-history-recent-function-recent-repo-limit-src-git-history-ml-889359822) | `src/git/history.ml:26` | 33 | 38 | 17 | 31 | 4 | 1716.66 | 41.94 |
| [`git.index.find`](File-src-git-index-ml-1937934128.md#function-function-git-index-find-function-find-state-path-src-git-index-ml-847215723) | `src/git/index.ml:124` | 9 | 9 | 6 | 6 | 2 | 385 | 60.27 |
| [`git.index.indexError`](File-src-git-index-ml-1937934128.md#function-function-git-index-indexerror-function-indexerror-message-src-git-index-ml-239384506) | `src/git/index.ml:44` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`git.index.load`](File-src-git-index-ml-1937934128.md#function-function-git-index-load-function-load-repo-src-git-index-ml-1870999571) | `src/git/index.ml:65` | 55 | 70 | 35 | 58 | 4 | 4315.86 | 31.88 |
| [`git.index.normalizedBlob`](File-src-git-index-ml-1937934128.md#function-function-git-index-normalizedblob-function-normalizedblob-repo-path-data-src-git-index-ml-101121680) | `src/git/index.ml:243` | 22 | 24 | 15 | 17 | 2 | 1206.35 | 47.12 |
| [`git.index.pathLess`](File-src-git-index-ml-1937934128.md#function-function-git-index-pathless-function-pathless-left-right-src-git-index-ml-441582688) | `src/git/index.ml:51` | 11 | 11 | 5 | 6 | 2 | 451.79 | 58.02 |
| [`git.index.relativePath`](File-src-git-index-ml-1937934128.md#function-function-git-index-relativepath-function-relativepath-repo-file-src-git-index-ml-1440299469) | `src/git/index.ml:223` | 10 | 11 | 7 | 6 | 1 | 666.46 | 57.47 |
| [`git.index.save`](File-src-git-index-ml-1937934128.md#function-function-git-index-save-function-save-repo-entries-previous-src-git-index-ml-767691228) | `src/git/index.ml:181` | 38 | 36 | 10 | 11 | 2 | 1882.45 | 41.26 |
| [`git.index.serialize`](File-src-git-index-ml-1937934128.md#function-function-git-index-serialize-function-serialize-repo-entries-src-git-index-ml-1163469101) | `src/git/index.ml:137` | 39 | 43 | 13 | 22 | 3 | 2564.44 | 39.67 |
| [`git.index.stage`](File-src-git-index-ml-1937934128.md#function-function-git-index-stage-function-stage-repo-file-src-git-index-ml-2035965473) | `src/git/index.ml:269` | 37 | 44 | 22 | 30 | 3 | 2444.05 | 39.11 |
| [`git.integrate._base`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-base-function-base-repo-left-right-src-git-integrate-ml-294085080) | `src/git/integrate.ml:52` | 38 | 36 | 14 | 23 | 3 | 1875.32 | 40.74 |
| [`git.integrate._combine`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-combine-function-combine-base-left-right-path-src-git-integrate-ml-29568876) | `src/git/integrate.ml:121` | 31 | 27 | 15 | 24 | 4 | 1758.47 | 42.73 |
| [`git.integrate._conflict`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-conflict-function-conflict-path-src-git-integrate-ml-683094516) | `src/git/integrate.ml:95` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`git.integrate._files`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-files-function-files-repo-tree-paths-src-git-integrate-ml-1993174401) | `src/git/integrate.ml:182` | 13 | 12 | 7 | 11 | 3 | 789.87 | 54.47 |
| [`git.integrate._head`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-head-function-head-repo-src-git-integrate-ml-1931105499) | `src/git/integrate.ml:22` | 7 | 4 | 4 | 3 | 1 | 282.39 | 63.87 |
| [`git.integrate._hunks`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-hunks-function-hunks-base-text-src-git-integrate-ml-701509235) | `src/git/integrate.ml:110` | 9 | 6 | 2 | 1 | 1 | 353.3 | 61.07 |
| [`git.integrate._rebase`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-rebase-function-rebase-repo-base-tip-target-src-git-integrate-ml-836243012) | `src/git/integrate.ml:240` | 29 | 26 | 7 | 9 | 2 | 1334.61 | 45.27 |
| [`git.integrate._replay`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-replay-function-replay-repo-original-tree-parent-identity-src-git-integrate-ml-1433123688) | `src/git/integrate.ml:222` | 16 | 19 | 10 | 12 | 2 | 1379.12 | 50.4 |
| [`git.integrate._result`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-result-function-result-repo-action-tip-ref-target-src-git-integrate-ml-2011425240) | `src/git/integrate.ml:272` | 11 | 12 | 4 | 3 | 1 | 1077.76 | 55.51 |
| [`git.integrate._same`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-same-function-same-a-b-src-git-integrate-ml-697103452) | `src/git/integrate.ml:158` | 4 | 3 | 2 | 1 | 1 | 185.84 | 70.71 |
| [`git.integrate._select`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-select-function-select-repo-path-base-left-right-src-git-integrate-ml-139091860) | `src/git/integrate.ml:164` | 15 | 15 | 11 | 10 | 1 | 904.74 | 52.16 |
| [`git.integrate._text`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-text-function-text-repo-entry-src-git-integrate-ml-752824437) | `src/git/integrate.ml:100` | 8 | 9 | 7 | 6 | 1 | 629.45 | 59.76 |
| [`git.integrate._tree`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-tree-function-tree-repo-basetree-lefttree-righttree-src-git-integrate-ml-210289857) | `src/git/integrate.ml:197` | 22 | 19 | 6 | 9 | 3 | 1394.03 | 47.89 |
| [`git.integrate.run`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-run-function-run-repo-action-ref-target-currentref-currentoid-src-git-integrate-ml-78512368) | `src/git/integrate.ml:291` | 34 | 32 | 16 | 15 | 1 | 2930.38 | 40.16 |
| [`git.integrate.targets`](File-src-git-integrate-ml-1573956501.md#function-function-git-integrate-targets-function-targets-repo-src-git-integrate-ml-1695251993) | `src/git/integrate.ml:32` | 18 | 16 | 5 | 9 | 3 | 846.58 | 51.45 |
| [`git.objects.applyDelta`](File-src-git-objects-ml-412526168.md#function-function-git-objects-applydelta-function-applydelta-base-delta-src-git-objects-ml-458390860) | `src/git/objects.ml:161` | 42 | 41 | 20 | 45 | 5 | 2335.41 | 38.32 |
| [`git.objects.compareOid`](File-src-git-objects-ml-412526168.md#function-function-git-objects-compareoid-function-compareoid-index-offset-target-src-git-objects-ml-1354660215) | `src/git/objects.ml:106` | 7 | 6 | 4 | 5 | 2 | 283.28 | 63.86 |
| [`git.objects.deltaVarint`](File-src-git-objects-ml-412526168.md#function-function-git-objects-deltavarint-function-deltavarint-data-cursor-src-git-objects-ml-1498574197) | `src/git/objects.ml:145` | 12 | 10 | 4 | 4 | 2 | 432.43 | 57.46 |
| [`git.objects.equalRange`](File-src-git-objects-ml-412526168.md#function-function-git-objects-equalrange-function-equalrange-source-offset-target-src-git-objects-ml-1251391508) | `src/git/objects.ml:38` | 7 | 6 | 7 | 7 | 2 | 386.43 | 62.51 |
| [`git.objects.loosePath`](File-src-git-objects-ml-412526168.md#function-function-git-objects-loosepath-function-loosepath-repo-oid-src-git-objects-ml-877772115) | `src/git/objects.ml:60` | 6 | 5 | 3 | 2 | 1 | 406.24 | 64.36 |
| [`git.objects.objectError`](File-src-git-objects-ml-412526168.md#function-function-git-objects-objecterror-function-objecterror-message-src-git-objects-ml-1388045376) | `src/git/objects.ml:30` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`git.objects.packOffset`](File-src-git-objects-ml-412526168.md#function-function-git-objects-packoffset-function-packoffset-index-target-src-git-objects-ml-876287052) | `src/git/objects.ml:117` | 24 | 29 | 14 | 14 | 2 | 1817.09 | 45.19 |
| [`git.objects.parseCanonical`](File-src-git-objects-ml-412526168.md#function-function-git-objects-parsecanonical-function-parsecanonical-canonical-src-git-objects-ml-1871147151) | `src/git/objects.ml:69` | 17 | 22 | 15 | 15 | 2 | 1245.45 | 49.47 |
| [`git.objects.read`](File-src-git-objects-ml-412526168.md#function-function-git-objects-read-function-read-repo-oid-depth-0-src-git-objects-ml-1971844509) | `src/git/objects.ml:298` | 8 | 10 | 7 | 6 | 1 | 540.54 | 60.22 |
| [`git.objects.readLoose`](File-src-git-objects-ml-412526168.md#function-function-git-objects-readloose-function-readloose-repo-oid-src-git-objects-ml-1043901825) | `src/git/objects.ml:90` | 11 | 13 | 5 | 4 | 1 | 567.83 | 57.33 |
| [`git.objects.readPacked`](File-src-git-objects-ml-412526168.md#function-function-git-objects-readpacked-function-readpacked-repo-oid-src-git-objects-ml-731661865) | `src/git/objects.ml:270` | 23 | 28 | 13 | 18 | 2 | 1883.93 | 45.61 |
| [`git.objects.readPackEntry`](File-src-git-objects-ml-412526168.md#function-function-git-objects-readpackentry-function-readpackentry-repo-pack-offset-depth-src-git-objects-ml-726666368) | `src/git/objects.ml:209` | 57 | 68 | 28 | 37 | 3 | 3262.01 | 33.33 |
| [`git.objects.readU64`](File-src-git-objects-ml-412526168.md#function-function-git-objects-readu64-function-readu64-data-offset-src-git-objects-ml-245578306) | `src/git/objects.ml:49` | 7 | 8 | 6 | 5 | 1 | 363.2 | 62.83 |
| [`git.objects.write`](File-src-git-objects-ml-412526168.md#function-function-git-objects-write-function-write-repo-kind-data-src-git-objects-ml-1642037515) | `src/git/objects.ml:311` | 33 | 36 | 12 | 13 | 2 | 2113.55 | 41.98 |
| [`git.remote._address`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-address-function-address-repo-action-src-git-remote-ml-348043191) | `src/git/remote.ml:18` | 31 | 31 | 25 | 27 | 2 | 2521.51 | 40.29 |
| [`git.remote._display`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-display-function-display-head-url-action-prior-src-git-remote-ml-1923830848) | `src/git/remote.ml:61` | 10 | 10 | 5 | 6 | 2 | 503.66 | 58.59 |
| [`git.remote._head`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-head-function-head-repo-src-git-remote-ml-1192846711) | `src/git/remote.ml:53` | 6 | 6 | 4 | 3 | 1 | 355 | 64.63 |
| [`git.remote._local`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-local-function-local-path-action-src-git-remote-ml-2050587470) | `src/git/remote.ml:83` | 26 | 22 | 17 | 22 | 3 | 2093.04 | 43.6 |
| [`git.remote._publish`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-publish-function-publish-repo-name-old-tip-src-git-remote-ml-729076414) | `src/git/remote.ml:120` | 5 | 3 | 1 | 0 | 0 | 162.63 | 69.14 |
| [`git.remote._ref`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-ref-function-ref-repo-name-src-git-remote-ml-2124580620) | `src/git/remote.ml:111` | 7 | 6 | 2 | 1 | 1 | 256.76 | 64.42 |
| [`git.remote._transfer`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-transfer-function-transfer-repo-url-head-action-prior-src-git-remote-ml-169364856) | `src/git/remote.ml:127` | 18 | 21 | 8 | 8 | 2 | 1272 | 49.8 |
| [`git.remote.destination`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-destination-function-destination-repo-action-src-git-remote-ml-2053358639) | `src/git/remote.ml:75` | 6 | 5 | 2 | 1 | 1 | 253.82 | 65.92 |
| [`git.remote.sync`](File-src-git-remote-ml-1276268632.md#function-function-git-remote-sync-function-sync-repo-action-confirmed-src-git-remote-ml-94370617) | `src/git/remote.ml:150` | 26 | 26 | 15 | 18 | 3 | 1423.6 | 45.04 |
| [`git.remote_graph._commit`](File-src-git-remote-graph-ml-424814521.md#function-function-git-remote-graph-commit-function-commit-data-pending-src-git-remote-graph-ml-551338392) | `src/git/remote_graph.ml:52` | 10 | 11 | 7 | 8 | 2 | 848.91 | 56.74 |
| [`git.remote_graph._tree`](File-src-git-remote-graph-ml-424814521.md#function-function-git-remote-graph-tree-function-tree-data-size-pending-src-git-remote-graph-ml-2071387027) | `src/git/remote_graph.ml:28` | 22 | 20 | 13 | 19 | 2 | 1524 | 46.68 |
| [`git.remote_graph.checkId`](File-src-git-remote-graph-ml-424814521.md#function-function-git-remote-graph-checkid-function-checkid-repo-oid-src-git-remote-graph-ml-1956881183) | `src/git/remote_graph.ml:20` | 6 | 3 | 4 | 3 | 1 | 259.6 | 65.58 |
| [`git.remote_graph.collect`](File-src-git-remote-graph-ml-424814521.md#function-function-git-remote-graph-collect-function-collect-repo-tip-boundary-incoming-void-src-git-remote-graph-ml-371144347) | `src/git/remote_graph.ml:64` | 33 | 35 | 15 | 26 | 3 | 1880.49 | 41.93 |
| [`git.remote_graph.install`](File-src-git-remote-graph-ml-424814521.md#function-function-git-remote-graph-install-function-install-repo-selected-src-git-remote-graph-ml-1436242540) | `src/git/remote_graph.ml:100` | 12 | 7 | 4 | 5 | 2 | 635.21 | 56.29 |
| [`git.remote_graph.width`](File-src-git-remote-graph-ml-424814521.md#function-function-git-remote-graph-width-function-width-repo-src-git-remote-graph-ml-1074812493) | `src/git/remote_graph.ml:14` | 4 | 3 | 2 | 1 | 1 | 78.14 | 73.34 |
| [`git.remote_http._bytes`](File-src-git-remote-http-ml-1200311369.md#function-function-git-remote-http-bytes-function-bytes-handle-status-src-git-remote-http-ml-1837600981) | `src/git/remote_http.ml:113` | 19 | 19 | 8 | 11 | 2 | 905.91 | 50.32 |
| [`git.remote_http._credential`](File-src-git-remote-http-ml-1200311369.md#function-function-git-remote-http-credential-function-credential-url-src-git-remote-http-ml-955711180) | `src/git/remote_http.ml:87` | 8 | 8 | 7 | 6 | 1 | 495 | 60.49 |
| [`git.remote_http._read`](File-src-git-remote-http-ml-1200311369.md#function-function-git-remote-http-read-function-read-handle-buffer-src-git-remote-http-ml-687342551) | `src/git/remote_http.ml:102` | 5 | 4 | 2 | 1 | 1 | 215.49 | 68.15 |
| [`git.remote_http._send`](File-src-git-remote-http-ml-1200311369.md#function-function-git-remote-http-send-function-send-handles-parts-url-method-suffix-auth-mime-accept-payload-src-git-remote-http-ml-874329951) | `src/git/remote_http.ml:134` | 19 | 26 | 11 | 10 | 1 | 2222.15 | 47.19 |
| [`git.remote_http._valid`](File-src-git-remote-http-ml-1200311369.md#function-function-git-remote-http-valid-function-valid-handle-src-git-remote-http-ml-444471579) | `src/git/remote_http.ml:97` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`git.remote_http.parse`](File-src-git-remote-http-ml-1200311369.md#function-function-git-remote-http-parse-function-parse-url-src-git-remote-http-ml-1355804214) | `src/git/remote_http.ml:61` | 24 | 26 | 18 | 20 | 2 | 1874.94 | 44.55 |
| [`git.remote_http.request`](File-src-git-remote-http-ml-1200311369.md#function-function-git-remote-http-request-function-request-url-service-payload-void-src-git-remote-http-ml-670477354) | `src/git/remote_http.ml:178` | 21 | 16 | 4 | 4 | 2 | 760.98 | 50.44 |
| [`git.remote_pack._add`](File-src-git-remote-pack-ml-1573750810.md#function-function-git-remote-pack-add-function-add-r-offset-obj-src-git-remote-pack-ml-943219837) | `src/git/remote_pack.ml:69` | 5 | 3 | 1 | 0 | 0 | 211.77 | 68.33 |
| [`git.remote_pack._delta`](File-src-git-remote-pack-ml-1573750810.md#function-function-git-remote-pack-delta-function-delta-r-entry-src-git-remote-pack-ml-507526885) | `src/git/remote_pack.ml:76` | 17 | 15 | 5 | 4 | 1 | 893.59 | 51.82 |
| [`git.remote_pack._entry`](File-src-git-remote-pack-ml-1573750810.md#function-function-git-remote-pack-entry-function-entry-r-deferred-src-git-remote-pack-ml-715618904) | `src/git/remote_pack.ml:95` | 41 | 40 | 15 | 21 | 3 | 2434.94 | 39.09 |
| [`git.remote_pack._header`](File-src-git-remote-pack-ml-1573750810.md#function-function-git-remote-pack-header-function-header-kind-size-src-git-remote-pack-ml-1719894908) | `src/git/remote_pack.ml:14` | 17 | 16 | 4 | 3 | 1 | 569.45 | 53.33 |
| [`git.remote_pack._next`](File-src-git-remote-pack-ml-1573750810.md#function-function-git-remote-pack-next-function-next-r-src-git-remote-pack-ml-627138607) | `src/git/remote_pack.ml:62` | 5 | 4 | 2 | 1 | 1 | 220.08 | 68.08 |
| [`git.remote_pack.encode`](File-src-git-remote-pack-ml-1573750810.md#function-function-git-remote-pack-encode-function-encode-repo-selected-src-git-remote-pack-ml-1230990418) | `src/git/remote_pack.ml:33` | 22 | 18 | 3 | 2 | 1 | 1077.76 | 49.08 |
| [`git.remote_pack.unpack`](File-src-git-remote-pack-ml-1573750810.md#function-function-git-remote-pack-unpack-function-unpack-repo-raw-src-git-remote-pack-ml-75579075) | `src/git/remote_pack.ml:138` | 26 | 28 | 14 | 18 | 3 | 1948.47 | 44.22 |
| [`git.remote_ssh._done`](File-src-git-remote-ssh-ml-2021327367.md#function-function-git-remote-ssh-done-function-done-job-tip-src-git-remote-ssh-ml-764996915) | `src/git/remote_ssh.ml:86` | 5 | 3 | 1 | 0 | 0 | 120 | 70.06 |
| [`git.remote_ssh._valid`](File-src-git-remote-ssh-ml-2021327367.md#function-function-git-remote-ssh-valid-function-valid-part-extra-src-git-remote-ssh-ml-793196078) | `src/git/remote_ssh.ml:20` | 8 | 7 | 7 | 7 | 2 | 367.06 | 61.4 |
| [`git.remote_ssh.arguments`](File-src-git-remote-ssh-ml-2021327367.md#function-function-git-remote-ssh-arguments-function-arguments-url-action-src-git-remote-ssh-ml-1359775816) | `src/git/remote_ssh.ml:72` | 11 | 7 | 4 | 3 | 1 | 701.15 | 56.82 |
| [`git.remote_ssh.exchange`](File-src-git-remote-ssh-ml-2021327367.md#function-function-git-remote-ssh-exchange-function-exchange-job-repo-head-action-prior-src-git-remote-ssh-ml-965210414) | `src/git/remote_ssh.ml:93` | 15 | 15 | 5 | 6 | 2 | 1089.25 | 52.41 |
| [`git.remote_ssh.matches`](File-src-git-remote-ssh-ml-2021327367.md#function-function-git-remote-ssh-matches-function-matches-url-src-git-remote-ssh-ml-1004335500) | `src/git/remote_ssh.ml:11` | 7 | 7 | 4 | 3 | 1 | 415 | 62.7 |
| [`git.remote_ssh.parse`](File-src-git-remote-ssh-ml-2021327367.md#function-function-git-remote-ssh-parse-function-parse-url-src-git-remote-ssh-ml-1351954408) | `src/git/remote_ssh.ml:30` | 39 | 43 | 22 | 28 | 3 | 2809.57 | 38.19 |
| [`git.remote_ssh.transfer`](File-src-git-remote-ssh-ml-2021327367.md#function-function-git-remote-ssh-transfer-function-transfer-repo-url-head-action-prior-src-git-remote-ssh-ml-1646454444) | `src/git/remote_ssh.ml:110` | 8 | 7 | 2 | 1 | 1 | 442.61 | 61.5 |
| [`git.remote_ssh_pipe._read`](File-src-git-remote-ssh-pipe-ml-1895203288.md#function-function-git-remote-ssh-pipe-read-function-read-job-buf-src-git-remote-ssh-pipe-ml-1969632289) | `src/git/remote_ssh_pipe.ml:154` | 9 | 11 | 5 | 4 | 1 | 524 | 59.47 |
| [`git.remote_ssh_pipe._write`](File-src-git-remote-ssh-pipe-ml-1895203288.md#function-function-git-remote-ssh-pipe-write-function-write-job-data-src-git-remote-ssh-pipe-ml-1797839442) | `src/git/remote_ssh_pipe.ml:118` | 5 | 4 | 2 | 1 | 1 | 249.12 | 67.7 |
| [`git.remote_ssh_pipe.close`](File-src-git-remote-ssh-pipe-ml-1895203288.md#function-function-git-remote-ssh-pipe-close-function-close-job-src-git-remote-ssh-pipe-ml-561059766) | `src/git/remote_ssh_pipe.ml:217` | 3 | 1 | 1 | 0 | 0 | 39 | 78.32 |
| [`git.remote_ssh_pipe.receive`](File-src-git-remote-ssh-pipe-ml-1895203288.md#function-function-git-remote-ssh-pipe-receive-function-receive-job-advertisement-src-git-remote-ssh-pipe-ml-575061329) | `src/git/remote_ssh_pipe.ml:169` | 45 | 42 | 19 | 43 | 5 | 2114.6 | 38.1 |
| [`git.remote_ssh_pipe.send`](File-src-git-remote-ssh-pipe-ml-1895203288.md#function-function-git-remote-ssh-pipe-send-function-send-job-payload-src-git-remote-ssh-pipe-ml-1385465360) | `src/git/remote_ssh_pipe.ml:129` | 19 | 17 | 6 | 11 | 3 | 765.1 | 51.11 |
| [`git.remote_ssh_pipe.start`](File-src-git-remote-ssh-pipe-ml-1895203288.md#function-function-git-remote-ssh-pipe-start-function-start-exe-args-src-git-remote-ssh-pipe-ml-1648665080) | `src/git/remote_ssh_pipe.ml:64` | 50 | 48 | 7 | 7 | 2 | 3468.65 | 37.21 |
| [`git.remote_ssh_pipe.systemDir`](File-src-git-remote-ssh-pipe-ml-1895203288.md#function-function-git-remote-ssh-pipe-systemdir-function-systemdir-src-git-remote-ssh-pipe-ml-661641743) | `src/git/remote_ssh_pipe.ml:56` | 6 | 5 | 3 | 2 | 1 | 208.97 | 66.38 |
| [`git.remote_wire._format`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-format-function-format-repo-caps-src-git-remote-wire-ml-14301694) | `src/git/remote_wire.ml:67` | 4 | 3 | 2 | 1 | 1 | 148.68 | 71.39 |
| [`git.remote_wire._line`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-line-function-line-data-pos-src-git-remote-wire-ml-1943874097) | `src/git/remote_wire.ml:20` | 14 | 19 | 11 | 10 | 1 | 1231.55 | 51.88 |
| [`git.remote_wire.accepted`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-accepted-function-accepted-data-name-src-git-remote-wire-ml-100526820) | `src/git/remote_wire.ml:115` | 7 | 4 | 5 | 4 | 1 | 312.48 | 63.42 |
| [`git.remote_wire.advertised`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-advertised-function-advertised-repo-service-name-data-src-git-remote-wire-ml-422719337) | `src/git/remote_wire.ml:36` | 29 | 30 | 14 | 22 | 3 | 1452.78 | 44.07 |
| [`git.remote_wire.checkPush`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-checkpush-function-checkpush-repo-head-tip-action-prior-src-git-remote-wire-ml-1994263152) | `src/git/remote_wire.ml:94` | 9 | 9 | 7 | 7 | 2 | 442.61 | 59.72 |
| [`git.remote_wire.fetched`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-fetched-function-fetched-repo-data-tip-prior-src-git-remote-wire-ml-707324090) | `src/git/remote_wire.ml:83` | 9 | 8 | 4 | 3 | 1 | 560.8 | 59.4 |
| [`git.remote_wire.pkt`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-pkt-function-pkt-line-src-git-remote-wire-ml-246256359) | `src/git/remote_wire.ml:13` | 5 | 3 | 1 | 0 | 0 | 181.52 | 68.8 |
| [`git.remote_wire.transfer`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-transfer-function-transfer-repo-url-head-action-prior-src-git-remote-wire-ml-732212456) | `src/git/remote_wire.ml:124` | 15 | 16 | 6 | 7 | 2 | 969.72 | 52.63 |
| [`git.remote_wire.update`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-update-function-update-repo-head-tip-caps-action-push-prior-src-git-remote-wire-ml-498631111) | `src/git/remote_wire.ml:105` | 8 | 8 | 3 | 2 | 1 | 822.5 | 59.48 |
| [`git.remote_wire.want`](File-src-git-remote-wire-ml-1628816254.md#function-function-git-remote-wire-want-function-want-repo-tip-caps-prior-src-git-remote-wire-ml-1846573235) | `src/git/remote_wire.ml:73` | 8 | 9 | 4 | 3 | 1 | 498.57 | 60.87 |
| [`git.repository.absolute`](File-src-git-repository-ml-1206298382.md#function-function-git-repository-absolute-function-absolute-path-src-git-repository-ml-588579700) | `src/git/repository.ml:37` | 7 | 7 | 5 | 4 | 1 | 290.05 | 63.65 |
| [`git.repository.configFileValue`](File-src-git-repository-ml-1206298382.md#function-function-git-repository-configfilevalue-function-configfilevalue-path-requestedsection-requestedkey-src-git-repository-ml-1348717078) | `src/git/repository.ml:86` | 20 | 16 | 8 | 11 | 3 | 1213.74 | 48.95 |
| [`git.repository.configValue`](File-src-git-repository-ml-1206298382.md#function-function-git-repository-configvalue-function-configvalue-repo-section-key-src-git-repository-ml-1329447109) | `src/git/repository.ml:111` | 19 | 20 | 9 | 10 | 2 | 1053.74 | 49.73 |
| [`git.repository.head`](File-src-git-repository-ml-1206298382.md#function-function-git-repository-head-function-head-repo-src-git-repository-ml-1713472517) | `src/git/repository.ml:211` | 12 | 11 | 4 | 4 | 2 | 733.36 | 55.86 |
| [`git.repository.objectAlgorithm`](File-src-git-repository-ml-1206298382.md#function-function-git-repository-objectalgorithm-function-objectalgorithm-commondir-src-git-repository-ml-1346751963) | `src/git/repository.ml:62` | 19 | 15 | 8 | 15 | 4 | 1041.63 | 49.9 |
| [`git.repository.open`](File-src-git-repository-ml-1206298382.md#function-function-git-repository-open-function-open-start-src-git-repository-ml-1736989631) | `src/git/repository.ml:141` | 33 | 35 | 16 | 30 | 4 | 2179.52 | 41.35 |
| [`git.repository.resolve`](File-src-git-repository-ml-1206298382.md#function-function-git-repository-resolve-function-resolve-base-target-src-git-repository-ml-634158933) | `src/git/repository.ml:52` | 7 | 9 | 7 | 6 | 1 | 469.13 | 61.92 |
| [`git.repository.resolveRef`](File-src-git-repository-ml-1206298382.md#function-function-git-repository-resolveref-function-resolveref-repo-name-src-git-repository-ml-1561145596) | `src/git/repository.ml:178` | 26 | 27 | 15 | 21 | 3 | 1667.66 | 44.56 |
| [`git.status.changes`](File-src-git-status-ml-2032609028.md#function-function-git-status-changes-function-changes-repo-src-git-status-ml-426594743) | `src/git/status.ml:249` | 72 | 65 | 28 | 67 | 5 | 4057.41 | 30.45 |
| [`git.status.commitTreeId`](File-src-git-status-ml-2032609028.md#function-function-git-status-committreeid-function-committreeid-commit-src-git-status-ml-896511946) | `src/git/status.ml:60` | 8 | 9 | 6 | 5 | 1 | 589.33 | 60.09 |
| [`git.status.findTree`](File-src-git-status-ml-2032609028.md#function-function-git-status-findtree-function-findtree-entries-path-src-git-status-ml-182831018) | `src/git/status.ml:127` | 7 | 6 | 5 | 5 | 2 | 291.48 | 63.64 |
| [`git.status.glob`](File-src-git-status-ml-2032609028.md#function-function-git-status-glob-function-glob-pattern-pi-path-si-src-git-status-ml-889152557) | `src/git/status.ml:140` | 26 | 28 | 17 | 25 | 3 | 1287.31 | 45.07 |
| [`git.status.headEntries`](File-src-git-status-ml-2032609028.md#function-function-git-status-headentries-function-headentries-repo-src-git-status-ml-899282665) | `src/git/status.ml:113` | 10 | 12 | 5 | 4 | 1 | 437.22 | 59.02 |
| [`git.status.ignored`](File-src-git-status-ml-2032609028.md#function-function-git-status-ignored-function-ignored-rules-path-directory-src-git-status-ml-1754205280) | `src/git/status.ml:193` | 21 | 21 | 10 | 18 | 4 | 1117.48 | 48.47 |
| [`git.status.readRules`](File-src-git-status-ml-2032609028.md#function-function-git-status-readrules-function-readrules-source-base-src-git-status-ml-642098475) | `src/git/status.ml:170` | 18 | 23 | 10 | 14 | 2 | 1335.49 | 49.39 |
| [`git.status.statusError`](File-src-git-status-ml-2032609028.md#function-function-git-status-statuserror-function-statuserror-message-src-git-status-ml-761407242) | `src/git/status.ml:54` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`git.status.treeEntries`](File-src-git-status-ml-2032609028.md#function-function-git-status-treeentries-function-treeentries-repo-oid-prefix-depth-0-src-git-status-ml-1797344400) | `src/git/status.ml:74` | 36 | 42 | 18 | 27 | 3 | 2160.25 | 40.28 |
| [`git.status.workFiles`](File-src-git-status-ml-2032609028.md#function-function-git-status-workfiles-function-workfiles-repo-directory-prefix-inherited-depth-0-src-git-status-ml-22266538) | `src/git/status.ml:221` | 25 | 28 | 11 | 19 | 3 | 1353.19 | 46.1 |
| [`git.timeline.merged`](File-src-git-timeline-ml-983692023.md#function-function-git-timeline-merged-function-merged-repo-start-wanted-src-git-timeline-ml-1748920028) | `src/git/timeline.ml:86` | 18 | 15 | 6 | 10 | 3 | 624.16 | 52.24 |
| [`git.timeline.pair`](File-src-git-timeline-ml-983692023.md#function-function-git-timeline-pair-function-pair-repo-oid-src-git-timeline-ml-51308309) | `src/git/timeline.ml:108` | 6 | 5 | 2 | 1 | 1 | 325.07 | 65.17 |
| [`git.timeline.paths`](File-src-git-timeline-ml-983692023.md#function-function-git-timeline-paths-function-paths-repo-oid-src-git-timeline-ml-1157872313) | `src/git/timeline.ml:118` | 14 | 11 | 6 | 6 | 2 | 638.63 | 54.55 |
| [`git.timeline.recent`](File-src-git-timeline-ml-983692023.md#function-function-git-timeline-recent-function-recent-repo-oid-src-git-timeline-ml-1069402021) | `src/git/timeline.ml:53` | 28 | 25 | 11 | 22 | 4 | 1375.96 | 44.98 |
| [`git.timeline.revision`](File-src-git-timeline-ml-983692023.md#function-function-git-timeline-revision-function-revision-repo-oid-src-git-timeline-ml-1528212701) | `src/git/timeline.ml:19` | 30 | 30 | 11 | 22 | 4 | 1901.96 | 43.34 |
| [`git.transaction._apply`](File-src-git-transaction-ml-86729804.md#function-function-git-transaction-apply-function-apply-updates-src-git-transaction-ml-983599227) | `src/git/transaction.ml:122` | 24 | 22 | 9 | 15 | 3 | 1055 | 47.51 |
| [`git.transaction._matches`](File-src-git-transaction-ml-86729804.md#function-function-git-transaction-matches-function-matches-path-expected-src-git-transaction-ml-1139696128) | `src/git/transaction.ml:113` | 7 | 7 | 4 | 3 | 1 | 330 | 63.39 |
| [`git.transaction.apply`](File-src-git-transaction-ml-86729804.md#function-function-git-transaction-apply-function-apply-updates-src-git-transaction-ml-1889581171) | `src/git/transaction.ml:152` | 21 | 19 | 10 | 19 | 4 | 1004.02 | 48.79 |
| [`git.transaction.change`](File-src-git-transaction-ml-86729804.md#function-function-git-transaction-change-function-change-path-before-after-metadata-true-executable-false-src-git-transaction-ml-987533103) | `src/git/transaction.ml:97` | 5 | 4 | 2 | 1 | 1 | 257.84 | 67.6 |
| [`git.transaction.checked`](File-src-git-transaction-ml-86729804.md#function-function-git-transaction-checked-function-checked-root-name-create-false-src-git-transaction-ml-460886070) | `src/git/transaction.ml:65` | 20 | 18 | 11 | 18 | 3 | 980.48 | 49.19 |
| [`git.transaction.guard`](File-src-git-transaction-ml-86729804.md#function-function-git-transaction-guard-function-guard-path-before-src-git-transaction-ml-1415150609) | `src/git/transaction.ml:106` | 5 | 3 | 1 | 0 | 0 | 101.58 | 70.57 |
| [`git.transaction.kind`](File-src-git-transaction-ml-86729804.md#function-function-git-transaction-kind-function-kind-path-src-git-transaction-ml-1254629088) | `src/git/transaction.ml:22` | 7 | 8 | 5 | 4 | 1 | 258.52 | 64 |
| [`git.transaction.valid`](File-src-git-transaction-ml-86729804.md#function-function-git-transaction-valid-function-valid-name-src-git-transaction-ml-1040200700) | `src/git/transaction.ml:42` | 16 | 20 | 21 | 21 | 2 | 1196.32 | 49.36 |
| [`git.workbench._blob`](File-src-git-workbench-ml-375011347.md#function-function-git-workbench-blob-function-blob-repo-entry-src-git-workbench-ml-659260557) | `src/git/workbench.ml:32` | 6 | 6 | 3 | 2 | 1 | 254.79 | 65.77 |
| [`git.workbench._compare`](File-src-git-workbench-ml-375011347.md#function-function-git-workbench-compare-function-compare-repo-state-path-full-mode-revision-overlay-src-git-workbench-ml-548502754) | `src/git/workbench.ml:77` | 45 | 36 | 14 | 26 | 4 | 2363.92 | 38.43 |
| [`git.workbench._conflicts`](File-src-git-workbench-ml-375011347.md#function-function-git-workbench-conflicts-function-conflicts-state-src-git-workbench-ml-593614088) | `src/git/workbench.ml:40` | 7 | 5 | 5 | 5 | 2 | 309.13 | 63.46 |
| [`git.workbench._resolve`](File-src-git-workbench-ml-375011347.md#function-function-git-workbench-resolve-function-resolve-repo-state-path-full-expected-src-git-workbench-ml-1665990794) | `src/git/workbench.ml:49` | 26 | 24 | 14 | 20 | 3 | 1411.14 | 45.2 |
| [`git.workbench._text`](File-src-git-workbench-ml-375011347.md#function-function-git-workbench-text-function-text-data-src-git-workbench-ml-474366529) | `src/git/workbench.ml:20` | 10 | 11 | 8 | 8 | 2 | 727.65 | 57.07 |
| [`git.workbench.request`](File-src-git-workbench-ml-375011347.md#function-function-git-workbench-request-function-request-root-args-src-git-workbench-ml-1572449802) | `src/git/workbench.ml:126` | 34 | 38 | 16 | 17 | 2 | 2524.16 | 40.62 |
| [`help.language._markdown_heading_title`](File-src-help-language-ml-591952903.md#function-function-help-language-markdown-heading-title-function-markdown-heading-title-line-src-help-language-ml-569301953) | `src/help/language.ml:57` | 11 | 11 | 6 | 5 | 1 | 516.99 | 57.48 |
| [`help.language._snippet`](File-src-help-language-ml-591952903.md#function-function-help-language-snippet-function-snippet-line-src-help-language-ml-281659561) | `src/help/language.ml:71` | 5 | 4 | 2 | 1 | 1 | 182.84 | 68.64 |
| [`help.language.read_reference`](File-src-help-language-ml-591952903.md#function-function-help-language-read-reference-function-read-reference-root-compiler-path-src-help-language-ml-528458914) | `src/help/language.ml:47` | 7 | 7 | 3 | 2 | 1 | 313.82 | 63.68 |
| [`help.language.reference_path`](File-src-help-language-ml-591952903.md#function-function-help-language-reference-path-function-reference-path-root-compiler-path-src-help-language-ml-1612605702) | `src/help/language.ml:28` | 15 | 19 | 11 | 12 | 2 | 988.37 | 51.89 |
| [`help.language.search_document`](File-src-help-language-ml-591952903.md#function-function-help-language-search-document-function-search-document-content-query-src-help-language-ml-20033608) | `src/help/language.ml:80` | 29 | 25 | 10 | 17 | 4 | 1320.98 | 44.9 |
| [`lang.analysis._local`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-local-function-local-locals-name-kind-typename-start-src-lang-analysis-ml-1892533557) | `src/lang/analysis.ml:198` | 9 | 6 | 4 | 6 | 3 | 365.36 | 60.7 |
| [`lang.analysis._locals`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-locals-function-locals-nodes-locals-src-lang-analysis-ml-1426946240) | `src/lang/analysis.ml:209` | 19 | 14 | 12 | 17 | 3 | 1140.06 | 49.09 |
| [`lang.analysis._routine`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-routine-function-routine-doc-node-owner-src-lang-analysis-ml-179177332) | `src/lang/analysis.ml:230` | 35 | 33 | 14 | 30 | 4 | 1799.16 | 41.64 |
| [`lang.analysis._tokens`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-tokens-function-tokens-code-ismodern-src-lang-analysis-ml-1234106933) | `src/lang/analysis.ml:173` | 17 | 21 | 8 | 10 | 2 | 1202.75 | 50.52 |
| [`lang.analysis._typename`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-typename-function-typename-name-src-lang-analysis-ml-717721090) | `src/lang/analysis.ml:192` | 4 | 3 | 2 | 1 | 1 | 182.84 | 70.76 |
| [`lang.analysis.absolute`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-absolute-function-absolute-base-path-src-lang-analysis-ml-1660973567) | `src/lang/analysis.ml:53` | 20 | 16 | 9 | 12 | 3 | 867.2 | 49.84 |
| [`lang.analysis.dirname`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-dirname-function-dirname-path-src-lang-analysis-ml-720878262) | `src/lang/analysis.ml:44` | 7 | 7 | 3 | 2 | 1 | 222.97 | 64.72 |
| [`lang.analysis.find`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-find-function-find-items-name-owner-src-lang-analysis-ml-964057112) | `src/lang/analysis.ml:345` | 6 | 4 | 4 | 4 | 2 | 173.92 | 66.8 |
| [`lang.analysis.identifier`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-identifier-function-identifier-name-src-lang-analysis-ml-388214434) | `src/lang/analysis.ml:151` | 9 | 10 | 9 | 9 | 2 | 538.57 | 58.85 |
| [`lang.analysis.importPaths`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-importpaths-function-importpaths-doc-imp-roots-src-lang-analysis-ml-619693968) | `src/lang/analysis.ml:367` | 10 | 10 | 6 | 8 | 2 | 498.57 | 58.49 |
| [`lang.analysis.indexAt`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-indexat-function-indexat-doc-pos-src-lang-analysis-ml-1467654383) | `src/lang/analysis.ml:140` | 9 | 8 | 3 | 3 | 2 | 288.44 | 61.56 |
| [`lang.analysis.lineEnd`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-lineend-function-lineend-text-pos-src-lang-analysis-ml-935274810) | `src/lang/analysis.ml:127` | 5 | 4 | 2 | 1 | 1 | 151.27 | 69.22 |
| [`lang.analysis.lineOf`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-lineof-function-lineof-text-pos-src-lang-analysis-ml-681820048) | `src/lang/analysis.ml:117` | 3 | 1 | 1 | 0 | 0 | 110.36 | 75.15 |
| [`lang.analysis.lineStart`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-linestart-function-linestart-text-pos-src-lang-analysis-ml-797115648) | `src/lang/analysis.ml:122` | 3 | 1 | 1 | 0 | 0 | 110.36 | 75.15 |
| [`lang.analysis.normal`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-normal-function-normal-text-src-lang-analysis-ml-2071637362) | `src/lang/analysis.ml:28` | 3 | 1 | 1 | 0 | 0 | 102.8 | 75.37 |
| [`lang.analysis.offset`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-offset-function-offset-text-pos-count-utf16-oneline-false-src-lang-analysis-ml-570233739) | `src/lang/analysis.ml:89` | 14 | 12 | 10 | 12 | 2 | 552.2 | 54.45 |
| [`lang.analysis.parse`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-parse-function-parse-path-text-src-lang-analysis-ml-986308355) | `src/lang/analysis.ml:267` | 67 | 64 | 31 | 71 | 5 | 5579.24 | 29.76 |
| [`lang.analysis.part`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-part-function-part-text-start-stop-src-lang-analysis-ml-1309911806) | `src/lang/analysis.ml:33` | 4 | 3 | 2 | 1 | 1 | 137.61 | 71.62 |
| [`lang.analysis.position`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-position-function-position-text-line-col-utf16-src-lang-analysis-ml-72887172) | `src/lang/analysis.ml:77` | 10 | 8 | 3 | 3 | 2 | 344.92 | 60.01 |
| [`lang.analysis.qualified`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-qualified-function-qualified-doc-i-src-lang-analysis-ml-724082684) | `src/lang/analysis.ml:162` | 9 | 7 | 4 | 3 | 1 | 334.36 | 60.97 |
| [`lang.analysis.resolve`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-resolve-function-resolve-doc-scopeinfo-name-src-lang-analysis-ml-1961887536) | `src/lang/analysis.ml:353` | 12 | 13 | 7 | 7 | 2 | 665.96 | 55.75 |
| [`lang.analysis.scope`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-scope-function-scope-doc-pos-src-lang-analysis-ml-2116186477) | `src/lang/analysis.ml:337` | 6 | 4 | 6 | 6 | 2 | 245.18 | 65.49 |
| [`lang.analysis.sdk`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-sdk-function-sdk-src-lang-analysis-ml-743868461) | `src/lang/analysis.ml:379` | 13 | 11 | 6 | 8 | 3 | 489.62 | 56.06 |
| [`lang.analysis.slash`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-slash-function-slash-path-src-lang-analysis-ml-1244040932) | `src/lang/analysis.ml:39` | 3 | 1 | 1 | 0 | 0 | 66.61 | 76.69 |
| [`lang.analysis.units`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-units-function-units-text-utf16-src-lang-analysis-ml-2079836974) | `src/lang/analysis.ml:105` | 10 | 10 | 7 | 8 | 2 | 412.08 | 58.93 |
| [`lang.analysis.word`](File-src-lang-analysis-ml-314234520.md#function-function-lang-analysis-word-function-word-doc-i-src-lang-analysis-ml-1285951016) | `src/lang/analysis.ml:134` | 4 | 3 | 3 | 2 | 1 | 160.54 | 71.02 |
| [`lang.index._add_source_file`](File-src-lang-index-ml-680000828.md#function-function-lang-index-add-source-file-function-add-source-file-files-root-path-text-src-lang-index-ml-724448160) | `src/lang/index.ml:110` | 3 | 1 | 1 | 0 | 0 | 138.97 | 74.45 |
| [`lang.index._bare_target`](File-src-lang-index-ml-680000828.md#function-function-lang-index-bare-target-function-bare-target-line-src-lang-index-ml-1445434037) | `src/lang/index.ml:136` | 10 | 12 | 5 | 4 | 1 | 565 | 58.24 |
| [`lang.index._import_alias`](File-src-lang-index-ml-680000828.md#function-function-lang-index-import-alias-function-import-alias-line-src-lang-index-ml-185330319) | `src/lang/index.ml:149` | 6 | 6 | 3 | 2 | 1 | 337.6 | 64.92 |
| [`lang.index._is_abs`](File-src-lang-index-ml-680000828.md#function-function-lang-index-is-abs-function-is-abs-path-src-lang-index-ml-1313277050) | `src/lang/index.ml:71` | 6 | 7 | 6 | 5 | 1 | 309.13 | 64.78 |
| [`lang.index._line_count`](File-src-lang-index-ml-680000828.md#function-function-lang-index-line-count-function-line-count-text-src-lang-index-ml-1898115136) | `src/lang/index.ml:99` | 5 | 4 | 3 | 2 | 1 | 220.92 | 67.93 |
| [`lang.index._module_to_path`](File-src-lang-index-ml-680000828.md#function-function-lang-index-module-to-path-function-module-to-path-target-src-lang-index-ml-1712063478) | `src/lang/index.ml:158` | 4 | 3 | 3 | 2 | 1 | 162.85 | 70.98 |
| [`lang.index._quoted_target`](File-src-lang-index-ml-680000828.md#function-function-lang-index-quoted-target-function-quoted-target-line-src-lang-index-ml-1100050989) | `src/lang/index.ml:125` | 8 | 9 | 4 | 3 | 1 | 384.59 | 61.66 |
| [`lang.index._relative`](File-src-lang-index-ml-680000828.md#function-function-lang-index-relative-function-relative-root-path-src-lang-index-ml-1091799556) | `src/lang/index.ml:81` | 10 | 9 | 6 | 5 | 1 | 550 | 58.19 |
| [`lang.index._resolve_sources`](File-src-lang-index-ml-680000828.md#function-function-lang-index-resolve-sources-function-resolve-sources-root-current-file-import-paths-candidates-src-lang-index-ml-1446610951) | `src/lang/index.ml:172` | 22 | 21 | 12 | 23 | 3 | 999.42 | 48.1 |
| [`lang.index._scan_imports`](File-src-lang-index-ml-680000828.md#function-function-lang-index-scan-imports-function-scan-imports-root-current-file-import-paths-text-src-lang-index-ml-1891734858) | `src/lang/index.ml:204` | 26 | 28 | 9 | 13 | 2 | 1559.45 | 45.57 |
| [`lang.index._strip_line_comment`](File-src-lang-index-ml-680000828.md#function-function-lang-index-strip-line-comment-function-strip-line-comment-line-src-lang-index-ml-1330377413) | `src/lang/index.ml:116` | 6 | 6 | 3 | 2 | 1 | 230.7 | 66.08 |
| [`lang.index.build_project_index`](File-src-lang-index-ml-680000828.md#function-function-lang-index-build-project-index-function-build-project-index-p-src-lang-index-ml-1893272859) | `src/lang/index.ml:235` | 31 | 31 | 12 | 27 | 5 | 1623.61 | 43.37 |
| [`lang.index.summary`](File-src-lang-index-ml-680000828.md#function-function-lang-index-summary-function-summary-idx-src-lang-index-ml-469724616) | `src/lang/index.ml:272` | 14 | 18 | 7 | 6 | 1 | 760.58 | 53.88 |
| [`lang.intellisense._discard`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-discard-function-discard-worker-src-lang-intellisense-ml-1060943197) | `src/lang/intellisense.ml:86` | 4 | 4 | 3 | 2 | 1 | 178.95 | 70.69 |
| [`lang.intellisense._poll`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-poll-function-poll-now-src-lang-intellisense-ml-889384279) | `src/lang/intellisense.ml:130` | 18 | 19 | 6 | 6 | 2 | 642.91 | 52.15 |
| [`lang.intellisense._start`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-start-function-start-project-req-now-src-lang-intellisense-ml-1438294486) | `src/lang/intellisense.ml:102` | 26 | 25 | 7 | 6 | 1 | 1628.86 | 45.7 |
| [`lang.intellisense.apply_fix`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-apply-fix-function-apply-fix-text-fix-src-lang-intellisense-ml-2034842969) | `src/lang/intellisense.ml:199` | 15 | 14 | 7 | 7 | 2 | 839.67 | 52.93 |
| [`lang.intellisense.decode`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-decode-function-decode-output-src-lang-intellisense-ml-1234063874) | `src/lang/intellisense.ml:46` | 28 | 27 | 15 | 26 | 3 | 1703.52 | 43.79 |
| [`lang.intellisense.dispose`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-dispose-function-dispose-src-lang-intellisense-ml-2140916133) | `src/lang/intellisense.ml:92` | 8 | 5 | 2 | 1 | 1 | 140.18 | 65 |
| [`lang.intellisense.executable`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-executable-function-executable-src-lang-intellisense-ml-885749331) | `src/lang/intellisense.ml:76` | 4 | 2 | 1 | 0 | 0 | 108 | 72.49 |
| [`lang.intellisense.fix_at`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-fix-at-function-fix-at-analysis-line-src-lang-intellisense-ml-1896102347) | `src/lang/intellisense.ml:190` | 7 | 6 | 4 | 4 | 2 | 204.33 | 64.85 |
| [`lang.intellisense.result`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-result-function-result-file-text-src-lang-intellisense-ml-1091830378) | `src/lang/intellisense.ml:150` | 6 | 6 | 4 | 3 | 1 | 186.91 | 66.58 |
| [`lang.intellisense.supports`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-supports-function-supports-path-src-lang-intellisense-ml-1358671016) | `src/lang/intellisense.ml:39` | 5 | 4 | 2 | 1 | 1 | 203.56 | 68.32 |
| [`lang.intellisense.tick`](File-src-lang-intellisense-ml-395040095.md#function-function-lang-intellisense-tick-function-tick-st-now-line-col-hover-src-lang-intellisense-ml-1624011036) | `src/lang/intellisense.ml:158` | 30 | 25 | 19 | 24 | 4 | 1498.3 | 42.99 |
| [`lang.lsp._failure`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-failure-function-failure-id-code-text-src-lang-lsp-ml-331200374) | `src/lang/lsp.ml:172` | 3 | 1 | 1 | 0 | 0 | 165.67 | 73.92 |
| [`lang.lsp._lookup`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-lookup-function-lookup-doc-position-method-roots-src-lang-lsp-ml-441655918) | `src/lang/lsp.ml:119` | 41 | 39 | 19 | 32 | 4 | 3888.24 | 37.13 |
| [`lang.lsp._path`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-path-function-path-uri-src-lang-lsp-ml-1724077865) | `src/lang/lsp.ml:81` | 15 | 11 | 6 | 6 | 2 | 578.62 | 54.2 |
| [`lang.lsp._point`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-point-function-point-line-col-src-lang-lsp-ml-807952611) | `src/lang/lsp.ml:71` | 3 | 1 | 1 | 0 | 0 | 83.76 | 75.99 |
| [`lang.lsp._publish`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-publish-function-publish-uri-doc-version-src-lang-lsp-ml-836551979) | `src/lang/lsp.ml:102` | 15 | 13 | 5 | 7 | 3 | 1092 | 52.4 |
| [`lang.lsp._range`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-range-function-range-line-start-stop-src-lang-lsp-ml-1530810609) | `src/lang/lsp.ml:76` | 3 | 1 | 1 | 0 | 0 | 136 | 74.52 |
| [`lang.lsp._read`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-read-function-read-src-lang-lsp-ml-1406220969) | `src/lang/lsp.ml:28` | 8 | 8 | 3 | 2 | 1 | 382.74 | 61.81 |
| [`lang.lsp._reply`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-reply-function-reply-id-result-src-lang-lsp-ml-196122475) | `src/lang/lsp.ml:177` | 3 | 1 | 1 | 0 | 0 | 104 | 75.33 |
| [`lang.lsp._write`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-write-function-write-text-src-lang-lsp-ml-2055155186) | `src/lang/lsp.ml:42` | 12 | 12 | 5 | 7 | 2 | 583.46 | 56.42 |
| [`lang.lsp.create`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-create-function-create-roots-src-lang-lsp-ml-1375569804) | `src/lang/lsp.ml:167` | 3 | 1 | 1 | 0 | 0 | 98.99 | 75.48 |
| [`lang.lsp.dispatch`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-dispatch-function-dispatch-server-request-src-lang-lsp-ml-1938130787) | `src/lang/lsp.ml:182` | 43 | 47 | 26 | 31 | 3 | 3299.96 | 36.23 |
| [`lang.lsp.object`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-object-function-object-fields-src-lang-lsp-ml-1088314708) | `src/lang/lsp.ml:60` | 9 | 6 | 2 | 1 | 1 | 246.12 | 62.17 |
| [`lang.lsp.serve`](File-src-lang-lsp-ml-146582641.md#function-function-lang-lsp-serve-function-serve-roots-src-lang-lsp-ml-929810002) | `src/lang/lsp.ml:227` | 39 | 40 | 20 | 37 | 3 | 2301.23 | 39.06 |
| [`lang.queries._call`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-call-function-call-doc-cursor-src-lang-queries-ml-1951279047) | `src/lang/queries.ml:58` | 21 | 19 | 14 | 24 | 4 | 846.21 | 48.78 |
| [`lang.queries._definition`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-definition-function-definition-doc-scopeinfo-name-roots-src-lang-queries-ml-1484401111) | `src/lang/queries.ml:116` | 8 | 6 | 3 | 3 | 2 | 537.67 | 60.78 |
| [`lang.queries._describe`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-describe-function-describe-doc-item-src-lang-queries-ml-500469174) | `src/lang/queries.ml:38` | 18 | 17 | 11 | 13 | 2 | 1156.99 | 49.69 |
| [`lang.queries._imported`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-imported-function-imported-doc-alias-roots-src-lang-queries-ml-1711417538) | `src/lang/queries.ml:102` | 12 | 8 | 6 | 11 | 4 | 542.84 | 56.5 |
| [`lang.queries._prefix`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-prefix-function-prefix-doc-cursor-src-lang-queries-ml-1460847783) | `src/lang/queries.ml:255` | 13 | 13 | 10 | 10 | 2 | 738.76 | 54.27 |
| [`lang.queries._receiverHint`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-receiverhint-function-receiverhint-doc-cursor-receiver-fn-src-lang-queries-ml-1321947856) | `src/lang/queries.ml:128` | 28 | 28 | 22 | 43 | 5 | 1968 | 42.41 |
| [`lang.queries._signature`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-signature-function-signature-doc-item-src-lang-queries-ml-1295335922) | `src/lang/queries.ml:11` | 25 | 23 | 13 | 19 | 4 | 1487.93 | 45.54 |
| [`lang.queries._suggest`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-suggest-function-suggest-doc-cursor-fn-roots-src-lang-queries-ml-1116266860) | `src/lang/queries.ml:203` | 50 | 54 | 29 | 57 | 5 | 3209.59 | 34.49 |
| [`lang.queries.analyze`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-analyze-function-analyze-doc-cursor-hover-roots-src-lang-queries-ml-1733333992) | `src/lang/queries.ml:270` | 48 | 39 | 20 | 34 | 3 | 3245.26 | 36.05 |
| [`lang.queries.diagnostics`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-diagnostics-function-diagnostics-doc-src-lang-queries-ml-662619423) | `src/lang/queries.ml:81` | 19 | 15 | 6 | 9 | 3 | 809.82 | 50.93 |
| [`lang.queries.members`](File-src-lang-queries-ml-673165856.md#function-function-lang-queries-members-function-members-doc-cursor-receiver-roots-src-lang-queries-ml-203298855) | `src/lang/queries.ml:158` | 43 | 40 | 19 | 41 | 5 | 2353.64 | 38.2 |
| [`lang.refactoring._binding`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-binding-function-binding-path-text-owner-old-name-src-lang-refactoring-ml-1157214286) | `src/lang/refactoring.ml:184` | 42 | 40 | 19 | 33 | 4 | 2290.7 | 38.51 |
| [`lang.refactoring._compare`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-compare-function-compare-x-y-src-lang-refactoring-ml-217932494) | `src/lang/refactoring.ml:318` | 10 | 8 | 4 | 4 | 2 | 370.88 | 59.66 |
| [`lang.refactoring._contents`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-contents-function-contents-path-buffers-src-lang-refactoring-ml-26007157) | `src/lang/refactoring.ml:64` | 7 | 5 | 3 | 3 | 2 | 353.11 | 63.32 |
| [`lang.refactoring._extract`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-extract-function-extract-doc-start-stop-name-mode-src-lang-refactoring-ml-897847521) | `src/lang/refactoring.ml:421` | 20 | 15 | 8 | 8 | 2 | 1443.73 | 48.42 |
| [`lang.refactoring._has`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-has-function-has-items-name-src-lang-refactoring-ml-1027570984) | `src/lang/refactoring.ml:24` | 6 | 4 | 3 | 3 | 2 | 112.59 | 68.26 |
| [`lang.refactoring._imports`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-imports-function-imports-doc-src-lang-refactoring-ml-1722239631) | `src/lang/refactoring.ml:87` | 29 | 24 | 11 | 20 | 4 | 1399.65 | 44.59 |
| [`lang.refactoring._joinStatement`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-joinstatement-function-joinstatement-doc-start-stop-name-fn-stmt-variable-src-lang-refactoring-ml-1010593622) | `src/lang/refactoring.ml:330` | 89 | 80 | 31 | 58 | 7 | 8654.52 | 25.74 |
| [`lang.refactoring._module`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-module-function-module-docs-doc-alias-roots-src-lang-refactoring-ml-1198056925) | `src/lang/refactoring.ml:118` | 13 | 10 | 6 | 12 | 4 | 477.56 | 56.13 |
| [`lang.refactoring._order`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-order-function-order-line-src-lang-refactoring-ml-1777465877) | `src/lang/refactoring.ml:81` | 4 | 2 | 1 | 0 | 0 | 195.4 | 70.69 |
| [`lang.refactoring._patch`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-patch-function-patch-doc-updated-caret-src-lang-refactoring-ml-751904989) | `src/lang/refactoring.ml:73` | 6 | 5 | 2 | 1 | 1 | 326.9 | 65.15 |
| [`lang.refactoring._preview`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-preview-function-preview-patches-mode-src-lang-refactoring-ml-536201546) | `src/lang/refactoring.ml:32` | 30 | 21 | 12 | 19 | 3 | 1826.67 | 43.33 |
| [`lang.refactoring._rename`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-rename-function-rename-doc-pos-name-request-src-lang-refactoring-ml-2021154103) | `src/lang/refactoring.ml:229` | 86 | 75 | 30 | 49 | 4 | 5875.41 | 27.37 |
| [`lang.refactoring._require`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-require-function-require-ok-message-src-lang-refactoring-ml-19504398) | `src/lang/refactoring.ml:19` | 3 | 2 | 2 | 1 | 1 | 83.76 | 75.86 |
| [`lang.refactoring._target`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-target-function-target-docs-doc-i-roots-src-lang-refactoring-ml-2145972844) | `src/lang/refactoring.ml:133` | 49 | 50 | 32 | 58 | 5 | 3218.13 | 34.27 |
| [`lang.refactoring.propose`](File-src-lang-refactoring-ml-1478574654.md#function-function-lang-refactoring-propose-function-propose-request-src-lang-refactoring-ml-530488574) | `src/lang/refactoring.ml:443` | 15 | 15 | 3 | 2 | 1 | 1288.79 | 52.16 |
| [`lang.service._add_completion`](File-src-lang-service-ml-621944297.md#function-function-lang-service-add-completion-function-add-completion-items-label-insert-text-kind-file-line-prefix-limit-src-lang-service-ml-24309713) | `src/lang/service.ml:476` | 6 | 7 | 4 | 3 | 1 | 361.37 | 64.58 |
| [`lang.service._add_duplicate_declaration_inspections`](File-src-lang-service-ml-621944297.md#function-function-lang-service-add-duplicate-declaration-inspections-function-add-duplicate-declaration-inspections-snapshot-items-idx-limit-src-lang-service-ml-1560060041) | `src/lang/service.ml:1510` | 24 | 25 | 12 | 22 | 4 | 1254.41 | 46.58 |
| [`lang.service._add_test_item`](File-src-lang-service-ml-621944297.md#function-function-lang-service-add-test-item-function-add-test-item-items-name-kind-file-line-status-src-lang-service-ml-1733148742) | `src/lang/service.ml:1014` | 7 | 9 | 7 | 6 | 1 | 475.6 | 61.88 |
| [`lang.service._compact_query_text`](File-src-lang-service-ml-621944297.md#function-function-lang-service-compact-query-text-function-compact-query-text-value-src-lang-service-ml-637474462) | `src/lang/service.ml:426` | 9 | 8 | 4 | 4 | 2 | 310.91 | 61.19 |
| [`lang.service._declaration_col`](File-src-lang-service-ml-621944297.md#function-function-lang-service-declaration-col-function-declaration-col-raw-name-src-lang-service-ml-899524804) | `src/lang/service.ml:305` | 6 | 6 | 5 | 4 | 1 | 267.93 | 65.35 |
| [`lang.service._declarations_for_file`](File-src-lang-service-ml-621944297.md#function-function-lang-service-declarations-for-file-function-declarations-for-file-snapshot-file-src-lang-service-ml-294379681) | `src/lang/service.ml:1432` | 52 | 48 | 19 | 35 | 4 | 2609.88 | 36.09 |
| [`lang.service._file_stem`](File-src-lang-service-ml-621944297.md#function-function-lang-service-file-stem-function-file-stem-path-src-lang-service-ml-1136808830) | `src/lang/service.ml:971` | 20 | 17 | 8 | 9 | 2 | 724.1 | 50.52 |
| [`lang.service._find_word`](File-src-lang-service-ml-621944297.md#function-function-lang-service-find-word-function-find-word-line-word-start-src-lang-service-ml-1095589145) | `src/lang/service.ml:316` | 15 | 17 | 13 | 15 | 2 | 814.24 | 52.22 |
| [`lang.service._has_completion`](File-src-lang-service-ml-621944297.md#function-function-lang-service-has-completion-function-has-completion-items-label-src-lang-service-ml-516389585) | `src/lang/service.ml:405` | 9 | 9 | 6 | 6 | 2 | 360 | 60.48 |
| [`lang.service._has_declaration_name`](File-src-lang-service-ml-621944297.md#function-function-lang-service-has-declaration-name-function-has-declaration-name-items-name-src-lang-service-ml-1881915494) | `src/lang/service.ml:1495` | 9 | 9 | 8 | 8 | 2 | 425.73 | 59.7 |
| [`lang.service._has_test_item`](File-src-lang-service-ml-621944297.md#function-function-lang-service-has-test-item-function-has-test-item-items-name-file-line-src-lang-service-ml-1709362210) | `src/lang/service.ml:997` | 9 | 9 | 8 | 8 | 2 | 447.7 | 59.55 |
| [`lang.service._has_text`](File-src-lang-service-ml-621944297.md#function-function-lang-service-has-text-function-has-text-items-value-src-lang-service-ml-1972179086) | `src/lang/service.ml:785` | 9 | 10 | 7 | 7 | 2 | 376.52 | 60.21 |
| [`lang.service._import_alias_used`](File-src-lang-service-ml-621944297.md#function-function-lang-service-import-alias-used-function-import-alias-used-snapshot-file-alias-import-line-src-lang-service-ml-1228047089) | `src/lang/service.ml:1412` | 15 | 19 | 12 | 15 | 2 | 925.59 | 51.96 |
| [`lang.service._is_abs_path`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-abs-path-function-is-abs-path-path-src-lang-service-ml-518013358) | `src/lang/service.ml:952` | 6 | 7 | 6 | 5 | 1 | 309.13 | 64.78 |
| [`lang.service._is_identifier_char`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-identifier-char-function-is-identifier-char-ch-src-lang-service-ml-1357713454) | `src/lang/service.ml:255` | 7 | 7 | 3 | 2 | 1 | 227.55 | 64.66 |
| [`lang.service._is_identifier_start`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-identifier-start-function-is-identifier-start-ch-src-lang-service-ml-602087278) | `src/lang/service.ml:244` | 8 | 9 | 5 | 4 | 1 | 383.37 | 61.54 |
| [`lang.service._is_known_type`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-known-type-function-is-known-type-idx-name-src-lang-service-ml-1633181739) | `src/lang/service.ml:517` | 9 | 9 | 9 | 9 | 2 | 520.95 | 58.95 |
| [`lang.service._is_query_subsequence`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-query-subsequence-function-is-query-subsequence-haystack-needle-src-lang-service-ml-504485640) | `src/lang/service.ml:439` | 12 | 11 | 7 | 9 | 3 | 425 | 57.11 |
| [`lang.service._is_simple_identifier`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-simple-identifier-function-is-simple-identifier-name-src-lang-service-ml-1014522174) | `src/lang/service.ml:265` | 9 | 10 | 7 | 7 | 2 | 400 | 60.02 |
| [`lang.service._is_test_path`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-test-path-function-is-test-path-path-src-lang-service-ml-656582606) | `src/lang/service.ml:1024` | 6 | 6 | 3 | 2 | 1 | 516.99 | 63.62 |
| [`lang.service._is_test_symbol`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-test-symbol-function-is-test-symbol-name-src-lang-service-ml-26249496) | `src/lang/service.ml:1033` | 5 | 4 | 2 | 1 | 1 | 230.32 | 67.94 |
| [`lang.service._is_word_char`](File-src-lang-service-ml-621944297.md#function-function-lang-service-is-word-char-function-is-word-char-ch-src-lang-service-ml-246911452) | `src/lang/service.ml:233` | 8 | 9 | 6 | 5 | 1 | 465.29 | 60.81 |
| [`lang.service._join_path`](File-src-lang-service-ml-621944297.md#function-function-lang-service-join-path-function-join-path-root-path-src-lang-service-ml-939156386) | `src/lang/service.ml:962` | 6 | 7 | 6 | 5 | 1 | 263.54 | 65.27 |
| [`lang.service._line_uses_import_alias`](File-src-lang-service-ml-621944297.md#function-function-lang-service-line-uses-import-alias-function-line-uses-import-alias-line-alias-src-lang-service-ml-1408189035) | `src/lang/service.ml:1389` | 17 | 17 | 12 | 16 | 3 | 754.92 | 51.39 |
| [`lang.service._matches_prefix`](File-src-lang-service-ml-621944297.md#function-function-lang-service-matches-prefix-function-matches-prefix-label-prefix-src-lang-service-ml-1614186871) | `src/lang/service.ml:418` | 5 | 5 | 5 | 4 | 1 | 271.41 | 67.04 |
| [`lang.service._query_score`](File-src-lang-service-ml-621944297.md#function-function-lang-service-query-score-function-query-score-label-query-src-lang-service-ml-238113337) | `src/lang/service.ml:455` | 11 | 15 | 8 | 7 | 1 | 600 | 56.75 |
| [`lang.service._receiver_type`](File-src-lang-service-ml-621944297.md#function-function-lang-service-receiver-type-function-receiver-type-idx-source-cursor-receiver-src-lang-service-ml-1219934668) | `src/lang/service.ml:532` | 42 | 43 | 22 | 39 | 4 | 2769.42 | 37.53 |
| [`lang.service._rename_declaration_count`](File-src-lang-service-ml-621944297.md#function-function-lang-service-rename-declaration-count-function-rename-declaration-count-snapshot-word-src-lang-service-ml-1757065963) | `src/lang/service.ml:1187` | 14 | 17 | 14 | 15 | 2 | 862.22 | 52.56 |
| [`lang.service._rename_references`](File-src-lang-service-ml-621944297.md#function-function-lang-service-rename-references-function-rename-references-snapshot-word-limit-src-lang-service-ml-1600009994) | `src/lang/service.ml:1206` | 30 | 27 | 12 | 27 | 6 | 1536 | 43.85 |
| [`lang.service._replace_segments`](File-src-lang-service-ml-621944297.md#function-function-lang-service-replace-segments-function-replace-segments-line-word-new-name-in-block-src-lang-service-ml-2126631790) | `src/lang/service.ml:1275` | 19 | 14 | 6 | 8 | 3 | 683.71 | 51.45 |
| [`lang.service._replace_word_in_line`](File-src-lang-service-ml-621944297.md#function-function-lang-service-replace-word-in-line-function-replace-word-in-line-line-word-new-name-src-lang-service-ml-1522200639) | `src/lang/service.ml:1265` | 4 | 2 | 1 | 0 | 0 | 145.95 | 71.58 |
| [`lang.service._replace_word_in_text`](File-src-lang-service-ml-621944297.md#function-function-lang-service-replace-word-in-text-function-replace-word-in-text-text-word-new-name-src-lang-service-ml-1301223170) | `src/lang/service.ml:1299` | 17 | 17 | 5 | 5 | 2 | 775.24 | 52.25 |
| [`lang.service._source_text`](File-src-lang-service-ml-621944297.md#function-function-lang-service-source-text-function-source-text-snapshot-path-src-lang-service-ml-194782002) | `src/lang/service.ml:391` | 10 | 6 | 7 | 12 | 4 | 454 | 58.64 |
| [`lang.service._strip_line_comment`](File-src-lang-service-ml-621944297.md#function-function-lang-service-strip-line-comment-function-strip-line-comment-line-src-lang-service-ml-1269545373) | `src/lang/service.ml:277` | 6 | 6 | 3 | 2 | 1 | 230.7 | 66.08 |
| [`lang.service._take_word`](File-src-lang-service-ml-621944297.md#function-function-lang-service-take-word-function-take-word-text-start-src-lang-service-ml-1622021372) | `src/lang/service.ml:287` | 14 | 13 | 10 | 9 | 1 | 619.26 | 54.1 |
| [`lang.service.analyze_project`](File-src-lang-service-ml-621944297.md#function-function-lang-service-analyze-project-function-analyze-project-project-src-lang-service-ml-414889232) | `src/lang/service.ml:334` | 3 | 1 | 1 | 0 | 0 | 95.18 | 75.6 |
| [`lang.service.analyze_project_with_open_files`](File-src-lang-service-ml-621944297.md#function-function-lang-service-analyze-project-with-open-files-function-analyze-project-with-open-files-project-open-files-open-texts-src-lang-service-ml-2043420941) | `src/lang/service.ml:342` | 45 | 43 | 21 | 47 | 4 | 2663.01 | 37.13 |
| [`lang.service.apply_rename`](File-src-lang-service-ml-621944297.md#function-function-lang-service-apply-rename-function-apply-rename-snapshot-word-new-name-limit-src-lang-service-ml-1667513802) | `src/lang/service.ml:1322` | 38 | 51 | 24 | 27 | 2 | 3336.39 | 37.64 |
| [`lang.service.call_hierarchy_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-call-hierarchy-items-function-call-hierarchy-items-snapshot-word-limit-src-lang-service-ml-1305248162) | `src/lang/service.ml:1369` | 16 | 18 | 11 | 13 | 2 | 1000.18 | 51.25 |
| [`lang.service.code_inspection_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-code-inspection-items-function-code-inspection-items-snapshot-limit-src-lang-service-ml-1960242908) | `src/lang/service.ml:1540` | 37 | 46 | 27 | 44 | 3 | 2535.84 | 38.32 |
| [`lang.service.completion_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-completion-items-function-completion-items-snapshot-prefix-limit-modern-false-src-lang-service-ml-1234540395) | `src/lang/service.ml:488` | 22 | 20 | 12 | 15 | 3 | 1318.23 | 47.26 |
| [`lang.service.completion_items_for_source`](File-src-lang-service-ml-621944297.md#function-function-lang-service-completion-items-for-source-function-completion-items-for-source-snapshot-prefix-source-cursor-limit-modern-false-src-lang-service-ml-467973246) | `src/lang/service.ml:582` | 29 | 36 | 16 | 20 | 2 | 2171.66 | 42.58 |
| [`lang.service.completion_labels`](File-src-lang-service-ml-621944297.md#function-function-lang-service-completion-labels-function-completion-labels-snapshot-prefix-limit-src-lang-service-ml-1358015706) | `src/lang/service.ml:641` | 10 | 9 | 5 | 5 | 2 | 434.27 | 59.04 |
| [`lang.service.diagnostics`](File-src-lang-service-ml-621944297.md#function-function-lang-service-diagnostics-function-diagnostics-snapshot-src-lang-service-ml-1563243999) | `src/lang/service.ml:797` | 57 | 50 | 32 | 55 | 4 | 3803.91 | 32.32 |
| [`lang.service.file_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-file-items-function-file-items-snapshot-query-limit-src-lang-service-ml-1707250374) | `src/lang/service.ml:718` | 34 | 42 | 19 | 27 | 2 | 1947.49 | 41 |
| [`lang.service.import_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-import-items-function-import-items-snapshot-query-limit-src-lang-service-ml-1960700654) | `src/lang/service.ml:760` | 18 | 22 | 12 | 14 | 2 | 1335.62 | 49.12 |
| [`lang.service.references`](File-src-lang-service-ml-621944297.md#function-function-lang-service-references-function-references-snapshot-word-limit-src-lang-service-ml-1646887154) | `src/lang/service.ml:1153` | 27 | 30 | 15 | 23 | 4 | 1595.37 | 44.33 |
| [`lang.service.related_test_file`](File-src-lang-service-ml-621944297.md#function-function-lang-service-related-test-file-function-related-test-file-snapshot-current-file-src-lang-service-ml-1176049633) | `src/lang/service.ml:1133` | 15 | 16 | 12 | 15 | 2 | 798.29 | 52.41 |
| [`lang.service.related_test_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-related-test-items-function-related-test-items-snapshot-current-file-limit-src-lang-service-ml-1790392626) | `src/lang/service.ml:1077` | 47 | 53 | 31 | 64 | 5 | 2980.26 | 35.03 |
| [`lang.service.rename_preview_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-rename-preview-items-function-rename-preview-items-snapshot-word-new-name-limit-src-lang-service-ml-23981446) | `src/lang/service.ml:1242` | 18 | 23 | 15 | 16 | 2 | 1197.14 | 49.05 |
| [`lang.service.resolved_symbol_name`](File-src-lang-service-ml-621944297.md#function-function-lang-service-resolved-symbol-name-function-resolved-symbol-name-snapshot-word-source-cursor-src-lang-service-ml-1721404234) | `src/lang/service.ml:617` | 19 | 21 | 11 | 12 | 2 | 1055.37 | 49.46 |
| [`lang.service.symbol_info`](File-src-lang-service-ml-621944297.md#function-function-lang-service-symbol-info-function-symbol-info-snapshot-name-src-lang-service-ml-316283600) | `src/lang/service.ml:694` | 18 | 21 | 10 | 12 | 2 | 966.62 | 50.37 |
| [`lang.service.symbol_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-symbol-items-function-symbol-items-snapshot-prefix-limit-src-lang-service-ml-1439355102) | `src/lang/service.ml:656` | 31 | 39 | 19 | 27 | 2 | 1999.04 | 41.8 |
| [`lang.service.test_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-test-items-function-test-items-snapshot-limit-src-lang-service-ml-712335434) | `src/lang/service.ml:1042` | 27 | 29 | 14 | 18 | 2 | 1428.57 | 44.8 |
| [`lang.service.todo_items`](File-src-lang-service-ml-621944297.md#function-function-lang-service-todo-items-function-todo-items-snapshot-limit-src-lang-service-ml-237141062) | `src/lang/service.ml:920` | 26 | 32 | 16 | 27 | 3 | 1638 | 44.48 |
| [`lang.service.workspace_health_lines`](File-src-lang-service-ml-621944297.md#function-function-lang-service-workspace-health-lines-function-workspace-health-lines-snapshot-src-lang-service-ml-1077255643) | `src/lang/service.ml:861` | 55 | 53 | 24 | 41 | 3 | 2700.98 | 34.78 |
| [`lang.symbols._add_symbol`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-add-symbol-function-add-symbol-symbols-name-kind-file-line-src-lang-symbols-ml-1108696389) | `src/lang/symbols.ml:114` | 5 | 5 | 4 | 3 | 1 | 269.34 | 67.2 |
| [`lang.symbols._completion_add`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-completion-add-function-completion-add-items-name-prefix-limit-src-lang-symbols-ml-1973820499) | `src/lang/symbols.ml:453` | 7 | 9 | 7 | 6 | 1 | 440.92 | 62.11 |
| [`lang.symbols._completion_has`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-completion-has-function-completion-has-items-name-src-lang-symbols-ml-102265454) | `src/lang/symbols.ml:438` | 8 | 8 | 5 | 5 | 2 | 288.44 | 62.4 |
| [`lang.symbols._field_name`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-field-name-function-field-name-line-src-lang-symbols-ml-866005391) | `src/lang/symbols.ml:84` | 10 | 8 | 8 | 7 | 1 | 614.72 | 57.58 |
| [`lang.symbols._has_symbol`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-has-symbol-function-has-symbol-symbols-name-src-lang-symbols-ml-1263651325) | `src/lang/symbols.ml:98` | 8 | 8 | 6 | 6 | 2 | 356.7 | 61.62 |
| [`lang.symbols._is_word_char`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-is-word-char-function-is-word-char-ch-src-lang-symbols-ml-430925392) | `src/lang/symbols.ml:58` | 6 | 5 | 2 | 1 | 1 | 341.84 | 65.01 |
| [`lang.symbols._modern_index`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-modern-index-function-modern-index-path-text-items-src-lang-symbols-ml-595310121) | `src/lang/symbols.ml:125` | 89 | 98 | 62 | 151 | 6 | 5467.33 | 22.96 |
| [`lang.symbols._scan_source`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-scan-source-function-scan-source-path-text-symbols-src-lang-symbols-ml-1586744268) | `src/lang/symbols.ml:220` | 87 | 76 | 30 | 49 | 3 | 4438.26 | 28.12 |
| [`lang.symbols._take_word`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-take-word-function-take-word-text-start-src-lang-symbols-ml-1057623360) | `src/lang/symbols.ml:68` | 13 | 11 | 8 | 7 | 1 | 522.16 | 55.59 |
| [`lang.symbols.build_index`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-build-index-function-build-index-project-src-lang-symbols-ml-1420651198) | `src/lang/symbols.ml:322` | 32 | 30 | 19 | 36 | 4 | 1831.14 | 41.77 |
| [`lang.symbols.completions`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-completions-function-completions-index-prefix-src-lang-symbols-ml-1287723581) | `src/lang/symbols.ml:464` | 18 | 11 | 7 | 12 | 4 | 671.73 | 51.88 |
| [`lang.symbols.variable_previews`](File-src-lang-symbols-ml-2023047483.md#function-function-lang-symbols-variable-previews-function-variable-previews-text-modern-false-src-lang-symbols-ml-1170551339) | `src/lang/symbols.ml:361` | 72 | 66 | 34 | 67 | 5 | 4335.46 | 29.44 |
| [`lang.syntax._char_code`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-char-code-function-char-code-ch-src-lang-syntax-ml-860763200) | `src/lang/syntax.ml:62` | 5 | 4 | 2 | 1 | 1 | 131.69 | 69.64 |
| [`lang.syntax._is_alpha`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-is-alpha-function-is-alpha-ch-src-lang-syntax-ml-1939120672) | `src/lang/syntax.ml:70` | 4 | 2 | 1 | 0 | 0 | 137.61 | 71.76 |
| [`lang.syntax._is_digit`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-is-digit-function-is-digit-ch-src-lang-syntax-ml-1876598942) | `src/lang/syntax.ml:77` | 4 | 2 | 1 | 0 | 0 | 82.04 | 73.33 |
| [`lang.syntax._is_ident_part`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-is-ident-part-function-is-ident-part-ch-src-lang-syntax-ml-191627788) | `src/lang/syntax.ml:90` | 3 | 1 | 1 | 0 | 0 | 56.47 | 77.19 |
| [`lang.syntax._is_ident_start`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-is-ident-start-function-is-ident-start-ch-src-lang-syntax-ml-1761014926) | `src/lang/syntax.ml:84` | 3 | 1 | 1 | 0 | 0 | 55.35 | 77.25 |
| [`lang.syntax._is_keyword`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-is-keyword-function-is-keyword-word-src-lang-syntax-ml-1611168093) | `src/lang/syntax.ml:96` | 6 | 4 | 3 | 3 | 2 | 153.8 | 67.31 |
| [`lang.syntax._push_seg`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-push-seg-function-push-seg-segments-text-kind-src-lang-syntax-ml-1563477006) | `src/lang/syntax.ml:108` | 4 | 3 | 2 | 1 | 1 | 129.27 | 71.81 |
| [`lang.syntax.keywords`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-keywords-function-keywords-modern-false-src-lang-syntax-ml-548507944) | `src/lang/syntax.ml:55` | 4 | 3 | 2 | 1 | 1 | 66.61 | 73.83 |
| [`lang.syntax.line_segments`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-line-segments-function-line-segments-line-modern-false-src-lang-syntax-ml-1757083348) | `src/lang/syntax.ml:252` | 3 | 1 | 1 | 0 | 0 | 89.86 | 75.78 |
| [`lang.syntax.line_segments_with_state`](File-src-lang-syntax-ml-2103667443.md#function-function-lang-syntax-line-segments-with-state-function-line-segments-with-state-line-in-block-modern-false-src-lang-syntax-ml-140131055) | `src/lang/syntax.ml:117` | 121 | 97 | 55 | 118 | 6 | 4948.18 | 21.3 |
| [`main`](File-src-main-ml-186468670.md#function-function-main-function-main-args-src-main-ml-776500952) | `src/main.ml:9921` | 20 | 20 | 5 | 6 | 2 | 1079.08 | 49.71 |
| [`platform.child._quote`](File-src-platform-child-ml-513694659.md#function-function-platform-child-quote-function-quote-arg-src-platform-child-ml-938914267) | `src/platform/child.ml:121` | 16 | 13 | 5 | 7 | 3 | 417.79 | 54.71 |
| [`platform.child._start`](File-src-platform-child-ml-513694659.md#function-function-platform-child-start-function-start-dir-exe-args-sharedgroup-debugchild-false-src-platform-child-ml-1404433126) | `src/platform/child.ml:139` | 47 | 45 | 6 | 6 | 2 | 2946.86 | 38.43 |
| [`platform.child.close`](File-src-platform-child-ml-513694659.md#function-function-platform-child-close-function-close-job-src-platform-child-ml-1509066138) | `src/platform/child.ml:267` | 9 | 9 | 3 | 2 | 1 | 263.54 | 61.83 |
| [`platform.child.read`](File-src-platform-child-ml-513694659.md#function-function-platform-child-read-function-read-job-src-platform-child-ml-295541014) | `src/platform/child.ml:232` | 26 | 30 | 12 | 14 | 2 | 1508.93 | 45.26 |
| [`platform.child.start`](File-src-platform-child-ml-513694659.md#function-function-platform-child-start-function-start-cwd-executable-args-sharedgroup-false-src-platform-child-ml-197790808) | `src/platform/child.ml:194` | 3 | 1 | 1 | 0 | 0 | 98.99 | 75.48 |
| [`platform.child.status`](File-src-platform-child-ml-513694659.md#function-function-platform-child-status-function-status-job-src-platform-child-ml-1720025638) | `src/platform/child.ml:200` | 7 | 9 | 4 | 3 | 1 | 375.64 | 63 |
| [`platform.child.write`](File-src-platform-child-ml-513694659.md#function-function-platform-child-write-function-write-job-text-src-platform-child-ml-2013436289) | `src/platform/child.ml:219` | 6 | 5 | 2 | 1 | 1 | 336.89 | 65.06 |
| [`platform.gtk.attach`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-attach-function-attach-app-src-platform-gtk-ml-1683836602) | `src/platform/gtk.ml:240` | 4 | 2 | 1 | 0 | 0 | 38.04 | 75.67 |
| [`platform.gtk.client_size`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-client-size-function-client-size-hwnd-src-platform-gtk-ml-936125604) | `src/platform/gtk.ml:276` | 3 | 1 | 1 | 0 | 0 | 85.11 | 75.94 |
| [`platform.gtk.combo_add`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-combo-add-function-combo-add-hwnd-value-src-platform-gtk-ml-1563794771) | `src/platform/gtk.ml:421` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.gtk.combo_getsel`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-combo-getsel-function-combo-getsel-hwnd-src-platform-gtk-ml-606198178) | `src/platform/gtk.ml:427` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.gtk.combo_setsel`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-combo-setsel-function-combo-setsel-hwnd-value-src-platform-gtk-ml-1732453731) | `src/platform/gtk.ml:434` | 3 | 1 | 1 | 0 | 0 | 74.01 | 76.37 |
| [`platform.gtk.destroy_menu`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-destroy-menu-function-destroy-menu-hwnd-src-platform-gtk-ml-1859834194) | `src/platform/gtk.ml:367` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`platform.gtk.dispatch_event`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-dispatch-event-function-dispatch-event-msg-src-platform-gtk-ml-160275892) | `src/platform/gtk.ml:258` | 3 | 1 | 1 | 0 | 0 | 27 | 79.44 |
| [`platform.gtk.edit_get_scroll_pos`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-edit-get-scroll-pos-function-edit-get-scroll-pos-hwnd-src-platform-gtk-ml-41914202) | `src/platform/gtk.ml:303` | 3 | 1 | 1 | 0 | 0 | 85.11 | 75.94 |
| [`platform.gtk.edit_getsel`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-edit-getsel-function-edit-getsel-hwnd-src-platform-gtk-ml-1150580712) | `src/platform/gtk.ml:297` | 3 | 1 | 1 | 0 | 0 | 85.11 | 75.94 |
| [`platform.gtk.event_modifier`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-event-modifier-function-event-modifier-vk-src-platform-gtk-ml-971195666) | `src/platform/gtk.ml:18` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`platform.gtk.get_control_text`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-get-control-text-function-get-control-text-hwnd-src-platform-gtk-ml-1959226838) | `src/platform/gtk.ml:361` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.gtk.is_alive`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-is-alive-function-is-alive-hwnd-src-platform-gtk-ml-1622797210) | `src/platform/gtk.ml:355` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.gtk.listbox_add`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-listbox-add-function-listbox-add-hwnd-value-src-platform-gtk-ml-1515649013) | `src/platform/gtk.ml:401` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.gtk.listbox_getsel`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-listbox-getsel-function-listbox-getsel-hwnd-src-platform-gtk-ml-1036918298) | `src/platform/gtk.ml:407` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.gtk.listbox_reset`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-listbox-reset-function-listbox-reset-hwnd-src-platform-gtk-ml-2019570068) | `src/platform/gtk.ml:379` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.gtk.listbox_setsel`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-listbox-setsel-function-listbox-setsel-hwnd-value-src-platform-gtk-ml-1631933091) | `src/platform/gtk.ml:414` | 3 | 1 | 1 | 0 | 0 | 74.01 | 76.37 |
| [`platform.gtk.make_font`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-make-font-function-make-font-height-face-bold-src-platform-gtk-ml-1562809804) | `src/platform/gtk.ml:319` | 5 | 5 | 3 | 2 | 1 | 135.93 | 69.41 |
| [`platform.gtk.message_box`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-message-box-function-message-box-hwnd-message-title-flags-src-platform-gtk-ml-1301495880) | `src/platform/gtk.ml:330` | 4 | 3 | 2 | 1 | 1 | 247.59 | 69.84 |
| [`platform.gtk.mouse_client`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-mouse-client-function-mouse-client-hwnd-src-platform-gtk-ml-468112638) | `src/platform/gtk.ml:291` | 3 | 1 | 1 | 0 | 0 | 85.11 | 75.94 |
| [`platform.gtk.msg_command_id`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-msg-command-id-function-msg-command-id-msg-src-platform-gtk-ml-501691712) | `src/platform/gtk.ml:264` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.gtk.msg_command_notify`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-msg-command-notify-function-msg-command-notify-msg-src-platform-gtk-ml-342519004) | `src/platform/gtk.ml:270` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.gtk.next_event`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-next-event-function-next-event-msg-src-platform-gtk-ml-1055136280) | `src/platform/gtk.ml:247` | 8 | 7 | 4 | 5 | 2 | 232.99 | 63.19 |
| [`platform.gtk.open_compiler_dialog`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-open-compiler-dialog-function-open-compiler-dialog-hwnd-src-platform-gtk-ml-574284262) | `src/platform/gtk.ml:349` | 3 | 1 | 1 | 0 | 0 | 93.77 | 75.65 |
| [`platform.gtk.open_minilang_file_dialog`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-open-minilang-file-dialog-function-open-minilang-file-dialog-hwnd-src-platform-gtk-ml-95991914) | `src/platform/gtk.ml:343` | 3 | 1 | 1 | 0 | 0 | 93.77 | 75.65 |
| [`platform.gtk.open_project_dialog`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-open-project-dialog-function-open-project-dialog-hwnd-src-platform-gtk-ml-636961636) | `src/platform/gtk.ml:337` | 3 | 1 | 1 | 0 | 0 | 93.77 | 75.65 |
| [`platform.gtk.rgb`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-rgb-function-rgb-r-g-b-src-platform-gtk-ml-774784820) | `src/platform/gtk.ml:311` | 3 | 1 | 1 | 0 | 0 | 95.18 | 75.6 |
| [`platform.gtk.set_cursor_arrow`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-set-cursor-arrow-function-set-cursor-arrow-src-platform-gtk-ml-1712932107) | `src/platform/gtk.ml:389` | 3 | 1 | 1 | 0 | 0 | 33 | 78.82 |
| [`platform.gtk.set_cursor_hand`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-set-cursor-hand-function-set-cursor-hand-src-platform-gtk-ml-362614333) | `src/platform/gtk.ml:384` | 3 | 1 | 1 | 0 | 0 | 33 | 78.82 |
| [`platform.gtk.set_cursor_ibeam`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-set-cursor-ibeam-function-set-cursor-ibeam-src-platform-gtk-ml-1600873699) | `src/platform/gtk.ml:394` | 3 | 1 | 1 | 0 | 0 | 33 | 78.82 |
| [`platform.gtk.tree_clear`](File-src-platform-gtk-ml-1446483025.md#function-function-platform-gtk-tree-clear-function-tree-clear-hwnd-src-platform-gtk-ml-1104127290) | `src/platform/gtk.ml:373` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.rich_ranges._call`](File-src-platform-rich-ranges-ml-1752967518.md#function-function-platform-rich-ranges-call-function-call-batch-obj-slot-n-x-0-y-0-z-0-src-platform-rich-ranges-ml-815026690) | `src/platform/rich_ranges.ml:31` | 8 | 11 | 6 | 5 | 1 | 739.34 | 59.41 |
| [`platform.rich_ranges.beginPaint`](File-src-platform-rich-ranges-ml-1752967518.md#function-function-platform-rich-ranges-beginpaint-function-beginpaint-hwnd-src-platform-rich-ranges-ml-1729374150) | `src/platform/rich_ranges.ml:43` | 24 | 22 | 5 | 4 | 1 | 1718.91 | 46.57 |
| [`platform.rich_ranges.finish`](File-src-platform-rich-ranges-ml-1752967518.md#function-function-platform-rich-ranges-finish-function-finish-batch-src-platform-rich-ranges-ml-1628472701) | `src/platform/rich_ranges.ml:79` | 7 | 8 | 4 | 3 | 1 | 418.43 | 62.67 |
| [`platform.rich_ranges.paint`](File-src-platform-rich-ranges-ml-1752967518.md#function-function-platform-rich-ranges-paint-function-paint-batch-start-stop-color-src-platform-rich-ranges-ml-1022106880) | `src/platform/rich_ranges.ml:69` | 8 | 8 | 3 | 2 | 1 | 500 | 61 |
| [`platform.win32._image_list_add_shell_icon`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-image-list-add-shell-icon-function-image-list-add-shell-icon-image-list-path-attrs-src-platform-win32-ml-1959251868) | `src/platform/win32.ml:1163` | 8 | 8 | 3 | 2 | 1 | 236.35 | 63.28 |
| [`platform.win32._read_ptr`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-read-ptr-function-read-ptr-buf-off-src-platform-win32-ml-150567033) | `src/platform/win32.ml:987` | 5 | 3 | 1 | 0 | 0 | 134.89 | 69.7 |
| [`platform.win32._read_s32`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-read-s32-function-read-s32-buf-off-src-platform-win32-ml-327066713) | `src/platform/win32.ml:976` | 7 | 4 | 2 | 1 | 1 | 125.1 | 66.61 |
| [`platform.win32._read_u32`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-read-u32-function-read-u32-buf-off-src-platform-win32-ml-1964925241) | `src/platform/win32.ml:969` | 3 | 1 | 1 | 0 | 0 | 203.13 | 73.3 |
| [`platform.win32._shell_small_icon`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-shell-small-icon-function-shell-small-icon-path-attrs-src-platform-win32-ml-684095116) | `src/platform/win32.ml:1149` | 9 | 10 | 5 | 4 | 1 | 418.68 | 60.15 |
| [`platform.win32._signed16`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-signed16-function-signed16-value-src-platform-win32-ml-1106522918) | `src/platform/win32.ml:1330` | 5 | 4 | 2 | 1 | 1 | 102.19 | 70.41 |
| [`platform.win32._wide_alloc`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-wide-alloc-function-wide-alloc-text-src-platform-win32-ml-448296022) | `src/platform/win32.ml:1259` | 16 | 15 | 6 | 5 | 1 | 584.74 | 53.55 |
| [`platform.win32._wide_free`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-wide-free-function-wide-free-mem-src-platform-win32-ml-48566866) | `src/platform/win32.ml:1278` | 4 | 3 | 2 | 1 | 1 | 68.11 | 73.76 |
| [`platform.win32._write_ptr`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-write-ptr-function-write-ptr-buf-off-value-src-platform-win32-ml-1072237496) | `src/platform/win32.ml:954` | 11 | 7 | 2 | 1 | 1 | 261.34 | 60.09 |
| [`platform.win32._write_u32`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-write-u32-function-write-u32-buf-off-value-src-platform-win32-ml-1596345512) | `src/platform/win32.ml:942` | 7 | 5 | 1 | 0 | 0 | 302.61 | 64.06 |
| [`platform.win32.append_output`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-append-output-function-append-output-hwnd-text-src-platform-win32-ml-2038915867) | `src/platform/win32.ml:1884` | 7 | 5 | 1 | 0 | 0 | 225.14 | 64.96 |
| [`platform.win32.begin_syntax`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-begin-syntax-function-begin-syntax-hwnd-src-platform-win32-ml-834702842) | `src/platform/win32.ml:2021` | 4 | 2 | 1 | 0 | 0 | 60.94 | 74.23 |
| [`platform.win32.char_from_code`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-char-from-code-function-char-from-code-code-src-platform-win32-ml-2058619892) | `src/platform/win32.ml:1408` | 12 | 13 | 4 | 3 | 1 | 440 | 57.41 |
| [`platform.win32.client_size`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-client-size-function-client-size-hwnd-src-platform-win32-ml-162915476) | `src/platform/win32.ml:1021` | 6 | 5 | 2 | 1 | 1 | 317.29 | 65.24 |
| [`platform.win32.client_to_screen_point`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-client-to-screen-point-function-client-to-screen-point-hwnd-x-y-src-platform-win32-ml-1777664211) | `src/platform/win32.ml:1081` | 7 | 5 | 1 | 0 | 0 | 236.35 | 64.81 |
| [`platform.win32.combo_add`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-combo-add-function-combo-add-hwnd-text-src-platform-win32-ml-456056311) | `src/platform/win32.ml:1530` | 5 | 5 | 3 | 2 | 1 | 194.51 | 68.32 |
| [`platform.win32.combo_getsel`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-combo-getsel-function-combo-getsel-hwnd-src-platform-win32-ml-932450546) | `src/platform/win32.ml:1538` | 4 | 3 | 2 | 1 | 1 | 114.45 | 72.18 |
| [`platform.win32.combo_setsel`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-combo-setsel-function-combo-setsel-hwnd-idx-src-platform-win32-ml-1925691099) | `src/platform/win32.ml:1546` | 4 | 3 | 2 | 1 | 1 | 108 | 72.36 |
| [`platform.win32.create_directory`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-create-directory-function-create-directory-path-src-platform-win32-ml-542963606) | `src/platform/win32.ml:1134` | 4 | 3 | 3 | 2 | 1 | 127.44 | 71.72 |
| [`platform.win32.create_tree_image_list`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-create-tree-image-list-function-create-tree-image-list-src-platform-win32-ml-2101539927) | `src/platform/win32.ml:1173` | 9 | 8 | 2 | 1 | 1 | 305.53 | 61.51 |
| [`platform.win32.destroy_menu`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-destroy-menu-function-destroy-menu-menu-src-platform-win32-ml-505547406) | `src/platform/win32.ml:1127` | 4 | 3 | 2 | 1 | 1 | 68.11 | 73.76 |
| [`platform.win32.dispatch_event`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-dispatch-event-function-dispatch-event-msg-src-platform-win32-ml-27414602) | `src/platform/win32.ml:2125` | 4 | 2 | 1 | 0 | 0 | 45 | 75.16 |
| [`platform.win32.draw_line`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-draw-line-function-draw-line-hdc-x1-y1-x2-y2-color-src-platform-win32-ml-1058222373) | `src/platform/win32.ml:1237` | 9 | 9 | 3 | 2 | 1 | 389.4 | 60.64 |
| [`platform.win32.draw_text`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-draw-text-function-draw-text-hdc-x-y-text-color-src-platform-win32-ml-1608351591) | `src/platform/win32.ml:1223` | 6 | 5 | 2 | 1 | 1 | 236.35 | 66.14 |
| [`platform.win32.edit_allow_large_text`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-allow-large-text-function-edit-allow-large-text-hwnd-src-platform-win32-ml-1839759754) | `src/platform/win32.ml:1666` | 4 | 3 | 2 | 1 | 1 | 100 | 72.59 |
| [`platform.win32.edit_char_from_pos`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-char-from-pos-function-edit-char-from-pos-hwnd-x-y-src-platform-win32-ml-1955606943) | `src/platform/win32.ml:1760` | 9 | 9 | 4 | 3 | 1 | 376.52 | 60.61 |
| [`platform.win32.edit_copy`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-copy-function-edit-copy-hwnd-src-platform-win32-ml-318834330) | `src/platform/win32.ml:1855` | 4 | 3 | 2 | 1 | 1 | 97.67 | 72.67 |
| [`platform.win32.edit_cut`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-cut-function-edit-cut-hwnd-src-platform-win32-ml-1951445946) | `src/platform/win32.ml:1848` | 4 | 3 | 2 | 1 | 1 | 97.67 | 72.67 |
| [`platform.win32.edit_first_visible_line`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-first-visible-line-function-edit-first-visible-line-hwnd-src-platform-win32-ml-1916278788) | `src/platform/win32.ml:1803` | 4 | 3 | 2 | 1 | 1 | 105.49 | 72.43 |
| [`platform.win32.edit_get_scroll_pos`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-get-scroll-pos-function-edit-get-scroll-pos-hwnd-src-platform-win32-ml-1391521138) | `src/platform/win32.ml:1810` | 6 | 5 | 2 | 1 | 1 | 226.18 | 66.27 |
| [`platform.win32.edit_get_text`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-get-text-function-edit-get-text-hwnd-src-platform-win32-ml-108378408) | `src/platform/win32.ml:1842` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`platform.win32.edit_getsel`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-getsel-function-edit-getsel-hwnd-src-platform-win32-ml-1937759344) | `src/platform/win32.ml:1725` | 7 | 6 | 2 | 1 | 1 | 280.46 | 64.16 |
| [`platform.win32.edit_is_modified`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-is-modified-function-edit-is-modified-hwnd-src-platform-win32-ml-174700766) | `src/platform/win32.ml:1698` | 4 | 3 | 2 | 1 | 1 | 118.54 | 72.08 |
| [`platform.win32.edit_line_count`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-line-count-function-edit-line-count-hwnd-src-platform-win32-ml-548168052) | `src/platform/win32.ml:1735` | 4 | 3 | 2 | 1 | 1 | 105.49 | 72.43 |
| [`platform.win32.edit_line_from_char`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-line-from-char-function-edit-line-from-char-hwnd-char-pos-src-platform-win32-ml-35287419) | `src/platform/win32.ml:1773` | 4 | 3 | 2 | 1 | 1 | 116 | 72.14 |
| [`platform.win32.edit_line_from_pos`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-line-from-pos-function-edit-line-from-pos-hwnd-x-y-src-platform-win32-ml-366196959) | `src/platform/win32.ml:1833` | 6 | 6 | 3 | 2 | 1 | 198.81 | 66.53 |
| [`platform.win32.edit_line_index`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-line-index-function-edit-line-index-hwnd-line-no-src-platform-win32-ml-428076402) | `src/platform/win32.ml:1743` | 4 | 3 | 2 | 1 | 1 | 125.1 | 71.91 |
| [`platform.win32.edit_line_length`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-line-length-function-edit-line-length-hwnd-char-pos-src-platform-win32-ml-140603269) | `src/platform/win32.ml:1751` | 4 | 3 | 2 | 1 | 1 | 116 | 72.14 |
| [`platform.win32.edit_line_offset`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-line-offset-function-edit-line-offset-hwnd-line-src-platform-win32-ml-1513788508) | `src/platform/win32.ml:1782` | 7 | 6 | 3 | 2 | 1 | 258.52 | 64.27 |
| [`platform.win32.edit_paste`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-paste-function-edit-paste-hwnd-src-platform-win32-ml-1840832638) | `src/platform/win32.ml:1862` | 4 | 3 | 2 | 1 | 1 | 97.67 | 72.67 |
| [`platform.win32.edit_replace_sel`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-replace-sel-function-edit-replace-sel-hwnd-text-src-platform-win32-ml-1652117123) | `src/platform/win32.ml:1877` | 5 | 5 | 3 | 2 | 1 | 175.69 | 68.63 |
| [`platform.win32.edit_row`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-row-function-edit-row-hwnd-line-src-platform-win32-ml-454086280) | `src/platform/win32.ml:1791` | 9 | 9 | 3 | 2 | 1 | 515.74 | 59.79 |
| [`platform.win32.edit_scroll_caret`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-scroll-caret-function-edit-scroll-caret-hwnd-src-platform-win32-ml-831444874) | `src/platform/win32.ml:1682` | 4 | 3 | 2 | 1 | 1 | 97.67 | 72.67 |
| [`platform.win32.edit_scroll_lines`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-scroll-lines-function-edit-scroll-lines-hwnd-dx-dy-src-platform-win32-ml-1955448195) | `src/platform/win32.ml:1691` | 4 | 3 | 2 | 1 | 1 | 116 | 72.14 |
| [`platform.win32.edit_select_all`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-select-all-function-edit-select-all-hwnd-src-platform-win32-ml-125607116) | `src/platform/win32.ml:1869` | 4 | 3 | 2 | 1 | 1 | 100 | 72.59 |
| [`platform.win32.edit_set_background`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-set-background-function-edit-set-background-hwnd-color-src-platform-win32-ml-154013123) | `src/platform/win32.ml:1895` | 5 | 4 | 2 | 1 | 1 | 145.95 | 69.33 |
| [`platform.win32.edit_set_modified`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-set-modified-function-edit-set-modified-hwnd-modified-src-platform-win32-ml-1102730909) | `src/platform/win32.ml:1706` | 6 | 6 | 3 | 2 | 1 | 161.42 | 67.16 |
| [`platform.win32.edit_set_readonly`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-set-readonly-function-edit-set-readonly-hwnd-readonly-src-platform-win32-ml-802633920) | `src/platform/win32.ml:1716` | 6 | 6 | 3 | 2 | 1 | 161.42 | 67.16 |
| [`platform.win32.edit_set_redraw`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-set-redraw-function-edit-set-redraw-hwnd-enabled-src-platform-win32-ml-156210639) | `src/platform/win32.ml:2006` | 10 | 9 | 4 | 3 | 1 | 245.27 | 60.92 |
| [`platform.win32.edit_set_scroll_pos`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-set-scroll-pos-function-edit-set-scroll-pos-hwnd-x-y-src-platform-win32-ml-309930355) | `src/platform/win32.ml:1821` | 7 | 6 | 2 | 1 | 1 | 239.75 | 64.63 |
| [`platform.win32.edit_setsel`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-edit-setsel-function-edit-setsel-hwnd-start-pos-end-pos-src-platform-win32-ml-1339103201) | `src/platform/win32.ml:1675` | 4 | 3 | 2 | 1 | 1 | 116 | 72.14 |
| [`platform.win32.editor_length`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-editor-length-function-editor-length-hwnd-src-platform-win32-ml-1086689510) | `src/platform/win32.ml:563` | 4 | 2 | 1 | 0 | 0 | 116 | 72.28 |
| [`platform.win32.end_syntax`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-end-syntax-function-end-syntax-hwnd-sel-scroll-src-platform-win32-ml-1676995089) | `src/platform/win32.ml:2028` | 11 | 11 | 5 | 4 | 1 | 610.5 | 57.11 |
| [`platform.win32.event_modifier`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-event-modifier-function-event-modifier-vk-src-platform-win32-ml-926852762) | `src/platform/win32.ml:558` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.win32.fill_rect`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-fill-rect-function-fill-rect-hdc-x-y-w-h-color-src-platform-win32-ml-1733390547) | `src/platform/win32.ml:1208` | 8 | 8 | 4 | 3 | 1 | 318.58 | 62.23 |
| [`platform.win32.get_control_text`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-get-control-text-function-get-control-text-hwnd-src-platform-win32-ml-231990846) | `src/platform/win32.ml:1485` | 10 | 11 | 5 | 4 | 1 | 457.87 | 58.88 |
| [`platform.win32.get_plain_window_text`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-get-plain-window-text-function-get-plain-window-text-hwnd-src-platform-win32-ml-1678352718) | `src/platform/win32.ml:1471` | 11 | 13 | 7 | 6 | 1 | 504.44 | 57.42 |
| [`platform.win32.get_window_text`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-get-window-text-function-get-window-text-hwnd-src-platform-win32-ml-882893052) | `src/platform/win32.ml:1451` | 17 | 17 | 6 | 5 | 1 | 797.66 | 52.03 |
| [`platform.win32.has_focus`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-has-focus-function-has-focus-hwnd-src-platform-win32-ml-1892957124) | `src/platform/win32.ml:1034` | 3 | 1 | 1 | 0 | 0 | 41.21 | 78.15 |
| [`platform.win32.is_foreground`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-is-foreground-function-is-foreground-hwnd-src-platform-win32-ml-1986834946) | `src/platform/win32.ml:1297` | 6 | 6 | 3 | 2 | 1 | 157.17 | 67.24 |
| [`platform.win32.key_down`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-key-down-function-key-down-vk-src-platform-win32-ml-926756118) | `src/platform/win32.ml:1285` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.win32.key_pressed_event`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-key-pressed-event-function-key-pressed-event-vk-src-platform-win32-ml-171100996) | `src/platform/win32.ml:1291` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.win32.listbox_add`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-listbox-add-function-listbox-add-hwnd-text-src-platform-win32-ml-1553086161) | `src/platform/win32.ml:1506` | 5 | 5 | 3 | 2 | 1 | 194.51 | 68.32 |
| [`platform.win32.listbox_getsel`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-listbox-getsel-function-listbox-getsel-hwnd-src-platform-win32-ml-1717680058) | `src/platform/win32.ml:1514` | 4 | 3 | 2 | 1 | 1 | 114.45 | 72.18 |
| [`platform.win32.listbox_reset`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-listbox-reset-function-listbox-reset-hwnd-src-platform-win32-ml-297161264) | `src/platform/win32.ml:1498` | 4 | 3 | 2 | 1 | 1 | 97.67 | 72.67 |
| [`platform.win32.listbox_setsel`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-listbox-setsel-function-listbox-setsel-hwnd-idx-src-platform-win32-ml-620241147) | `src/platform/win32.ml:1522` | 4 | 3 | 2 | 1 | 1 | 108 | 72.36 |
| [`platform.win32.make_font`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-make-font-function-make-font-height-face-bold-src-platform-win32-ml-2008148912) | `src/platform/win32.ml:1251` | 5 | 4 | 2 | 1 | 1 | 221.01 | 68.07 |
| [`platform.win32.mouse_client`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-mouse-client-function-mouse-client-hwnd-src-platform-win32-ml-589213542) | `src/platform/win32.ml:1046` | 7 | 6 | 2 | 1 | 1 | 253.82 | 64.46 |
| [`platform.win32.msg_command_id`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-command-id-function-msg-command-id-msg-src-platform-win32-ml-1502719886) | `src/platform/win32.ml:1350` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.win32.msg_command_notify`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-command-notify-function-msg-command-notify-msg-src-platform-win32-ml-1746834546) | `src/platform/win32.ml:1356` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`platform.win32.msg_hwnd`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-hwnd-function-msg-hwnd-msg-src-platform-win32-ml-1323144918) | `src/platform/win32.ml:1312` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.win32.msg_lparam_ptr`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-lparam-ptr-function-msg-lparam-ptr-msg-src-platform-win32-ml-1282924822) | `src/platform/win32.ml:1324` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.win32.msg_lparam_x`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-lparam-x-function-msg-lparam-x-msg-src-platform-win32-ml-1267824390) | `src/platform/win32.ml:1338` | 3 | 1 | 1 | 0 | 0 | 58.81 | 77.07 |
| [`platform.win32.msg_lparam_y`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-lparam-y-function-msg-lparam-y-msg-src-platform-win32-ml-797750002) | `src/platform/win32.ml:1344` | 3 | 1 | 1 | 0 | 0 | 70.31 | 76.52 |
| [`platform.win32.msg_message`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-message-function-msg-message-msg-src-platform-win32-ml-184023056) | `src/platform/win32.ml:1306` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.win32.msg_mouse_x`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-mouse-x-function-msg-mouse-x-msg-src-platform-win32-ml-1236123950) | `src/platform/win32.ml:1392` | 5 | 4 | 2 | 1 | 1 | 133.98 | 69.59 |
| [`platform.win32.msg_mouse_y`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-mouse-y-function-msg-mouse-y-msg-src-platform-win32-ml-615057676) | `src/platform/win32.ml:1400` | 5 | 4 | 2 | 1 | 1 | 156.08 | 69.13 |
| [`platform.win32.msg_wparam_u32`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-msg-wparam-u32-function-msg-wparam-u32-msg-src-platform-win32-ml-462057074) | `src/platform/win32.ml:1318` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.win32.next_event`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-next-event-function-next-event-msg-src-platform-win32-ml-1974615830) | `src/platform/win32.ml:2119` | 3 | 1 | 1 | 0 | 0 | 71.7 | 76.47 |
| [`platform.win32.notify_code`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-notify-code-function-notify-code-msg-src-platform-win32-ml-1686958036) | `src/platform/win32.ml:1368` | 3 | 1 | 1 | 0 | 0 | 47.55 | 77.71 |
| [`platform.win32.notify_code_from_ptr`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-notify-code-from-ptr-function-notify-code-from-ptr-ptr-src-platform-win32-ml-1344404447) | `src/platform/win32.ml:1383` | 6 | 5 | 2 | 1 | 1 | 165.67 | 67.22 |
| [`platform.win32.notify_id`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-notify-id-function-notify-id-msg-src-platform-win32-ml-1478409736) | `src/platform/win32.ml:1362` | 3 | 1 | 1 | 0 | 0 | 47.55 | 77.71 |
| [`platform.win32.notify_id_from_ptr`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-notify-id-from-ptr-function-notify-id-from-ptr-ptr-src-platform-win32-ml-1621203931) | `src/platform/win32.ml:1374` | 6 | 5 | 2 | 1 | 1 | 165.67 | 67.22 |
| [`platform.win32.open_compiler_dialog`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-open-compiler-dialog-function-open-compiler-dialog-hwnd-src-platform-win32-ml-44161958) | `src/platform/win32.ml:1937` | 31 | 28 | 4 | 4 | 2 | 1085.98 | 45.67 |
| [`platform.win32.open_external`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-open-external-function-open-external-hwnd-path-src-platform-win32-ml-1581287663) | `src/platform/win32.ml:2113` | 3 | 1 | 1 | 0 | 0 | 82.45 | 76.04 |
| [`platform.win32.open_minilang_file_dialog`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-open-minilang-file-dialog-function-open-minilang-file-dialog-hwnd-src-platform-win32-ml-2006030382) | `src/platform/win32.ml:1971` | 31 | 28 | 4 | 4 | 2 | 1085.98 | 45.67 |
| [`platform.win32.open_project_dialog`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-open-project-dialog-function-open-project-dialog-hwnd-src-platform-win32-ml-889256192) | `src/platform/win32.ml:1903` | 31 | 28 | 4 | 4 | 2 | 1085.98 | 45.67 |
| [`platform.win32.point_x`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-point-x-function-point-x-point-src-platform-win32-ml-1967706085) | `src/platform/win32.ml:1009` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.win32.point_y`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-point-y-function-point-y-point-src-platform-win32-ml-2018009127) | `src/platform/win32.ml:1015` | 3 | 1 | 1 | 0 | 0 | 46.51 | 77.78 |
| [`platform.win32.pressed`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-pressed-function-pressed-hwnd-src-platform-win32-ml-1256150230) | `src/platform/win32.ml:1040` | 3 | 1 | 1 | 0 | 0 | 58.81 | 77.07 |
| [`platform.win32.rect_bytes`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-rect-bytes-function-rect-bytes-x-y-w-h-src-platform-win32-ml-2134718259) | `src/platform/win32.ml:998` | 8 | 6 | 1 | 0 | 0 | 259.15 | 63.27 |
| [`platform.win32.remove_directory`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-remove-directory-function-remove-directory-path-src-platform-win32-ml-1489325138) | `src/platform/win32.ml:1141` | 4 | 3 | 3 | 2 | 1 | 114.45 | 72.05 |
| [`platform.win32.rgb`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-rgb-function-rgb-r-g-b-src-platform-win32-ml-5857646) | `src/platform/win32.ml:934` | 3 | 1 | 1 | 0 | 0 | 148 | 74.26 |
| [`platform.win32.rich_set_all_color`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-rich-set-all-color-function-rich-set-all-color-hwnd-color-src-platform-win32-ml-837409979) | `src/platform/win32.ml:2096` | 10 | 9 | 2 | 1 | 1 | 360.55 | 60.01 |
| [`platform.win32.rich_set_color`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-rich-set-color-function-rich-set-color-hwnd-start-pos-end-pos-color-src-platform-win32-ml-7143864) | `src/platform/win32.ml:2045` | 14 | 16 | 6 | 5 | 1 | 655.99 | 54.47 |
| [`platform.win32.rich_set_format`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-rich-set-format-function-rich-set-format-hwnd-start-pos-end-pos-color-height-twips-bold-italic-underline-src-platform-win32-ml-861463636) | `src/platform/win32.ml:2069` | 23 | 34 | 14 | 13 | 1 | 1223.11 | 46.79 |
| [`platform.win32.send_to_bottom`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-send-to-bottom-function-send-to-bottom-hwnd-src-platform-win32-ml-777624774) | `src/platform/win32.ml:1444` | 4 | 3 | 2 | 1 | 1 | 148.68 | 71.39 |
| [`platform.win32.set_control_dark_theme`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-set-control-dark-theme-function-set-control-dark-theme-hwnd-enabled-src-platform-win32-ml-568899265) | `src/platform/win32.ml:1116` | 8 | 5 | 3 | 2 | 1 | 162.63 | 64.41 |
| [`platform.win32.set_control_font`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-set-control-font-function-set-control-font-hwnd-font-src-platform-win32-ml-1832018029) | `src/platform/win32.ml:1424` | 4 | 3 | 3 | 2 | 1 | 126.71 | 71.74 |
| [`platform.win32.set_cursor_arrow`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-set-cursor-arrow-function-set-cursor-arrow-src-platform-win32-ml-655402739) | `src/platform/win32.ml:1063` | 3 | 1 | 1 | 0 | 0 | 28.07 | 79.32 |
| [`platform.win32.set_cursor_hand`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-set-cursor-hand-function-set-cursor-hand-src-platform-win32-ml-2075336421) | `src/platform/win32.ml:1073` | 3 | 1 | 1 | 0 | 0 | 28.07 | 79.32 |
| [`platform.win32.set_cursor_ibeam`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-set-cursor-ibeam-function-set-cursor-ibeam-src-platform-win32-ml-1439892899) | `src/platform/win32.ml:1068` | 3 | 1 | 1 | 0 | 0 | 28.07 | 79.32 |
| [`platform.win32.set_system_cursor`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-set-system-cursor-function-set-system-cursor-cursor-id-src-platform-win32-ml-1430469069) | `src/platform/win32.ml:1056` | 5 | 4 | 2 | 1 | 1 | 108 | 70.25 |
| [`platform.win32.set_window_dark_mode`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-set-window-dark-mode-function-set-window-dark-mode-hwnd-enabled-src-platform-win32-ml-2060613329) | `src/platform/win32.ml:1103` | 9 | 9 | 3 | 2 | 1 | 293.44 | 61.5 |
| [`platform.win32.set_window_text`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-set-window-text-function-set-window-text-hwnd-text-src-platform-win32-ml-1860559813) | `src/platform/win32.ml:1432` | 9 | 10 | 4 | 3 | 1 | 310.23 | 61.2 |
| [`platform.win32.tab_clear`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tab-clear-function-tab-clear-hwnd-src-platform-win32-ml-851235188) | `src/platform/win32.ml:1647` | 4 | 3 | 2 | 1 | 1 | 97.67 | 72.67 |
| [`platform.win32.tab_hit_test`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tab-hit-test-function-tab-hit-test-hwnd-x-y-src-platform-win32-ml-1348986291) | `src/platform/win32.ml:1656` | 7 | 6 | 2 | 1 | 1 | 260.06 | 64.39 |
| [`platform.win32.toolbar_icon`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-toolbar-icon-function-toolbar-icon-kind-src-platform-win32-ml-1407927249) | `src/platform/win32.ml:1193` | 7 | 9 | 5 | 4 | 1 | 330.12 | 63.26 |
| [`platform.win32.track_popup`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-track-popup-function-track-popup-hwnd-menu-x-y-src-platform-win32-ml-1141663398) | `src/platform/win32.ml:1094` | 5 | 3 | 1 | 0 | 0 | 263.22 | 67.67 |
| [`platform.win32.tree_clear`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-clear-function-tree-clear-hwnd-src-platform-win32-ml-528550538) | `src/platform/win32.ml:1553` | 4 | 3 | 2 | 1 | 1 | 100 | 72.59 |
| [`platform.win32.tree_expand`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-expand-function-tree-expand-hwnd-item-src-platform-win32-ml-2062196877) | `src/platform/win32.ml:1593` | 4 | 3 | 2 | 1 | 1 | 108 | 72.36 |
| [`platform.win32.tree_expanded`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-expanded-function-tree-expanded-hwnd-item-src-platform-win32-ml-954469395) | `src/platform/win32.ml:1599` | 3 | 1 | 1 | 0 | 0 | 101.58 | 75.41 |
| [`platform.win32.tree_get_selection`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-get-selection-function-tree-get-selection-hwnd-src-platform-win32-ml-137690418) | `src/platform/win32.ml:1605` | 4 | 3 | 2 | 1 | 1 | 108 | 72.36 |
| [`platform.win32.tree_hit_test`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-hit-test-function-tree-hit-test-hwnd-x-y-src-platform-win32-ml-922995501) | `src/platform/win32.ml:1635` | 9 | 9 | 3 | 2 | 1 | 342.35 | 61.03 |
| [`platform.win32.tree_insert`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-insert-function-tree-insert-hwnd-parent-text-param-has-children-image-src-platform-win32-ml-1886168583) | `src/platform/win32.ml:1565` | 24 | 25 | 6 | 5 | 1 | 1021.54 | 48.01 |
| [`platform.win32.tree_select`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-select-function-tree-select-hwnd-item-src-platform-win32-ml-126835613) | `src/platform/win32.ml:1613` | 4 | 3 | 3 | 2 | 1 | 131.69 | 71.62 |
| [`platform.win32.tree_set_colors`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-set-colors-function-tree-set-colors-hwnd-bg-text-line-src-platform-win32-ml-994081168) | `src/platform/win32.ml:1623` | 7 | 6 | 2 | 1 | 1 | 263.11 | 64.35 |
| [`platform.win32.tree_set_image_list`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-tree-set-image-list-function-tree-set-image-list-hwnd-image-list-src-platform-win32-ml-1554057304) | `src/platform/win32.ml:1186` | 4 | 3 | 3 | 2 | 1 | 126.71 | 71.74 |
| [`platform.win32.wait_input`](File-src-platform-win32-ml-830830664.md#function-function-platform-win32-wait-input-function-wait-input-src-platform-win32-ml-109353539) | `src/platform/win32.ml:747` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`project.config.bool_from_text`](File-src-project-config-ml-1589199733.md#function-function-project-config-bool-from-text-function-bool-from-text-value-default-value-src-project-config-ml-986984341) | `src/project/config.ml:59` | 6 | 6 | 9 | 8 | 1 | 290.05 | 64.57 |
| [`project.config.int_from_text`](File-src-project-config-ml-1589199733.md#function-function-project-config-int-from-text-function-int-from-text-value-default-value-src-project-config-ml-1474678081) | `src/project/config.ml:69` | 5 | 4 | 2 | 1 | 1 | 118.54 | 69.96 |
| [`project.config.load_bool`](File-src-project-config-ml-1589199733.md#function-function-project-config-load-bool-function-load-bool-p-key-default-value-src-project-config-ml-1819221717) | `src/project/config.ml:79` | 3 | 1 | 1 | 0 | 0 | 92.51 | 75.69 |
| [`project.config.load_int`](File-src-project-config-ml-1589199733.md#function-function-project-config-load-int-function-load-int-p-key-default-value-src-project-config-ml-1448064731) | `src/project/config.ml:87` | 3 | 1 | 1 | 0 | 0 | 92.51 | 75.69 |
| [`project.config.load_value`](File-src-project-config-ml-1589199733.md#function-function-project-config-load-value-function-load-value-p-wanted-key-default-value-src-project-config-ml-1023256339) | `src/project/config.ml:37` | 18 | 21 | 11 | 13 | 2 | 1247.75 | 49.46 |
| [`project.config.path`](File-src-project-config-ml-1589199733.md#function-function-project-config-path-function-path-p-src-project-config-ml-1588360249) | `src/project/config.ml:27` | 5 | 4 | 2 | 1 | 1 | 146.95 | 69.31 |
| [`project.project._append_file`](File-src-project-project-ml-1533851532.md#function-function-project-project-append-file-function-append-file-files-path-name-is-dir-depth-src-project-project-ml-1166451527) | `src/project/project.ml:191` | 4 | 3 | 2 | 1 | 1 | 196.21 | 70.54 |
| [`project.project._contains_string`](File-src-project-project-ml-1533851532.md#function-function-project-project-contains-string-function-contains-string-items-value-src-project-project-ml-632201594) | `src/project/project.ml:159` | 8 | 8 | 5 | 5 | 2 | 288.44 | 62.4 |
| [`project.project._dedupe_strings`](File-src-project-project-ml-1533851532.md#function-function-project-project-dedupe-strings-function-dedupe-strings-items-src-project-project-ml-1356015363) | `src/project/project.ml:171` | 12 | 10 | 7 | 7 | 2 | 438.86 | 57.02 |
| [`project.project._json_string_property`](File-src-project-project-ml-1533851532.md#function-function-project-project-json-string-property-function-json-string-property-text-key-src-project-project-ml-476469837) | `src/project/project.ml:259` | 12 | 14 | 5 | 4 | 1 | 618.27 | 56.24 |
| [`project.project._minipixels_import_root`](File-src-project-project-ml-1533851532.md#function-function-project-project-minipixels-import-root-function-minipixels-import-root-root-src-project-project-ml-1147665107) | `src/project/project.ml:274` | 11 | 10 | 4 | 5 | 2 | 412.18 | 58.43 |
| [`project.project._parse_project_file`](File-src-project-project-ml-1533851532.md#function-function-project-project-parse-project-file-function-parse-project-file-path-root-src-project-project-ml-817428450) | `src/project/project.ml:289` | 56 | 61 | 25 | 67 | 4 | 3162.2 | 34 |
| [`project.project._scan_dir`](File-src-project-project-ml-1533851532.md#function-function-project-project-scan-dir-function-scan-dir-path-depth-out-files-inside-assets-src-project-project-ml-883303545) | `src/project/project.ml:201` | 42 | 31 | 34 | 47 | 4 | 2400.18 | 36.35 |
| [`project.project._sort_strings`](File-src-project-project-ml-1533851532.md#function-function-project-project-sort-strings-function-sort-strings-items-src-project-project-ml-1845885793) | `src/project/project.ml:151` | 4 | 3 | 2 | 1 | 1 | 83.76 | 73.13 |
| [`project.project.abspath`](File-src-project-project-ml-1533851532.md#function-function-project-project-abspath-function-abspath-path-src-project-project-ml-1058620826) | `src/project/project.ml:127` | 9 | 10 | 7 | 6 | 1 | 403.21 | 60 |
| [`project.project.basename`](File-src-project-project-ml-1533851532.md#function-function-project-project-basename-function-basename-path-src-project-project-ml-1751291324) | `src/project/project.ml:111` | 13 | 11 | 6 | 8 | 3 | 459.04 | 56.26 |
| [`project.project.dirname`](File-src-project-project-ml-1533851532.md#function-function-project-project-dirname-function-dirname-path-src-project-project-ml-406938324) | `src/project/project.ml:95` | 13 | 11 | 6 | 8 | 3 | 388.42 | 56.76 |
| [`project.project.has_ext`](File-src-project-project-ml-1533851532.md#function-function-project-project-has-ext-function-has-ext-path-ext-src-project-project-ml-823262119) | `src/project/project.ml:145` | 3 | 1 | 1 | 0 | 0 | 103.61 | 75.35 |
| [`project.project.is_modern`](File-src-project-project-ml-1533851532.md#function-function-project-project-is-modern-function-is-modern-path-src-project-project-ml-1794731064) | `src/project/project.ml:516` | 3 | 1 | 1 | 0 | 0 | 114.45 | 75.04 |
| [`project.project.is_source`](File-src-project-project-ml-1533851532.md#function-function-project-project-is-source-function-is-source-path-src-project-project-ml-890852244) | `src/project/project.ml:522` | 5 | 4 | 2 | 1 | 1 | 203.56 | 68.32 |
| [`project.project.load_project`](File-src-project-project-ml-1533851532.md#function-function-project-project-load-project-function-load-project-root-src-project-project-ml-1333664099) | `src/project/project.ml:424` | 24 | 19 | 12 | 22 | 5 | 983.19 | 47.32 |
| [`project.project.load_project_file`](File-src-project-project-ml-1533851532.md#function-function-project-project-load-project-file-function-load-project-file-path-src-project-project-ml-205173262) | `src/project/project.ml:455` | 7 | 7 | 4 | 3 | 1 | 282.03 | 63.87 |
| [`project.project.path_join`](File-src-project-project-ml-1533851532.md#function-function-project-project-path-join-function-path-join-a-b-src-project-project-ml-1853722372) | `src/project/project.ml:78` | 7 | 8 | 7 | 6 | 1 | 347.11 | 62.84 |
| [`project.project.project_entry_path`](File-src-project-project-ml-1533851532.md#function-function-project-project-project-entry-path-function-project-entry-path-project-src-project-project-ml-629165400) | `src/project/project.ml:465` | 4 | 3 | 2 | 1 | 1 | 125.1 | 71.91 |
| [`project.project.project_file_path`](File-src-project-project-ml-1533851532.md#function-function-project-project-project-file-path-function-project-file-path-project-src-project-project-ml-1024066472) | `src/project/project.ml:360` | 16 | 17 | 11 | 13 | 3 | 905.86 | 51.55 |
| [`project.project.project_output_path`](File-src-project-project-ml-1533851532.md#function-function-project-project-project-output-path-function-project-output-path-project-src-project-project-ml-2014693874) | `src/project/project.ml:472` | 4 | 3 | 2 | 1 | 1 | 140.18 | 71.57 |
| [`project.project.project_test_entry_path`](File-src-project-project-ml-1533851532.md#function-function-project-project-project-test-entry-path-function-project-test-entry-path-project-src-project-project-ml-1817019038) | `src/project/project.ml:479` | 4 | 3 | 2 | 1 | 1 | 125.1 | 71.91 |
| [`project.project.project_working_dir_path`](File-src-project-project-ml-1533851532.md#function-function-project-project-project-working-dir-path-function-project-working-dir-path-project-src-project-project-ml-1166864532) | `src/project/project.ml:486` | 4 | 3 | 2 | 1 | 1 | 114.45 | 72.18 |
| [`project.project.resolve_project_path`](File-src-project-project-ml-1533851532.md#function-function-project-project-resolve-project-path-function-resolve-project-path-project-path-src-project-project-ml-88524739) | `src/project/project.ml:494` | 6 | 7 | 6 | 5 | 1 | 360 | 64.32 |
| [`project.project.save_project`](File-src-project-project-ml-1533851532.md#function-function-project-project-save-project-function-save-project-project-src-project-project-ml-1457065832) | `src/project/project.ml:380` | 21 | 20 | 6 | 6 | 2 | 1022.09 | 49.28 |
| [`project.project.scan_files`](File-src-project-project-ml-1533851532.md#function-function-project-project-scan-files-function-scan-files-root-src-project-project-ml-868802743) | `src/project/project.ml:251` | 3 | 1 | 1 | 0 | 0 | 70.31 | 76.52 |
| [`project.project.source_extension`](File-src-project-project-ml-1533851532.md#function-function-project-project-source-extension-function-source-extension-path-src-project-project-ml-1311638284) | `src/project/project.ml:530` | 4 | 3 | 2 | 1 | 1 | 68.11 | 73.76 |
| [`project.project.target_output`](File-src-project-project-ml-1533851532.md#function-function-project-project-target-output-function-target-output-output-src-project-project-ml-722879388) | `src/project/project.ml:503` | 3 | 1 | 1 | 0 | 0 | 25.27 | 79.64 |
| [`project.project.with_compile_settings`](File-src-project-project-ml-1533851532.md#function-function-project-project-with-compile-settings-function-with-compile-settings-project-entry-output-src-project-project-ml-2113977589) | `src/project/project.ml:407` | 4 | 3 | 2 | 1 | 1 | 310.23 | 69.15 |
| [`project.project.with_run_settings`](File-src-project-project-ml-1533851532.md#function-function-project-project-with-run-settings-function-with-run-settings-project-test-entry-run-args-working-dir-src-project-project-ml-247491095) | `src/project/project.ml:417` | 4 | 3 | 2 | 1 | 1 | 310.23 | 69.15 |
| [`project.rename._move`](File-src-project-rename-ml-1096511433.md#function-function-project-rename-move-function-move-old-dest-src-project-rename-ml-1260295286) | `src/project/rename.ml:84` | 5 | 4 | 2 | 1 | 1 | 180.94 | 68.68 |
| [`project.rename._rewrite`](File-src-project-rename-ml-1096511433.md#function-function-project-rename-rewrite-function-rewrite-raw-project-dest-name-linked-src-project-rename-ml-1074454194) | `src/project/rename.ml:49` | 33 | 28 | 18 | 26 | 3 | 1962.04 | 41.4 |
| [`project.rename.paths`](File-src-project-rename-ml-1096511433.md#function-function-project-rename-paths-function-paths-items-old-dest-src-project-rename-ml-398634638) | `src/project/rename.ml:27` | 7 | 4 | 2 | 1 | 1 | 164.23 | 65.78 |
| [`project.rename.rebase`](File-src-project-rename-ml-1096511433.md#function-function-project-rename-rebase-function-rebase-path-old-dest-src-project-rename-ml-1045302089) | `src/project/rename.ml:13` | 8 | 10 | 7 | 6 | 1 | 712.24 | 59.38 |
| [`project.rename.run`](File-src-project-rename-ml-1096511433.md#function-function-project-rename-run-function-run-project-name-linked-src-project-rename-ml-1899864410) | `src/project/rename.ml:92` | 53 | 52 | 23 | 32 | 3 | 3173.95 | 34.77 |
| [`project.rename.valid`](File-src-project-rename-ml-1096511433.md#function-function-project-rename-valid-function-valid-name-src-project-rename-ml-1005579708) | `src/project/rename.ml:36` | 11 | 10 | 8 | 9 | 2 | 967.91 | 55.3 |
| [`project.sdk.minigui`](File-src-project-sdk-ml-1751756627.md#function-function-project-sdk-minigui-function-minigui-src-project-sdk-ml-178739133) | `src/project/sdk.ml:10` | 11 | 10 | 5 | 5 | 2 | 485.97 | 57.8 |
| [`project.sdk.source_paths`](File-src-project-sdk-ml-1751756627.md#function-function-project-sdk-source-paths-function-source-paths-p-src-project-sdk-ml-289561973) | `src/project/sdk.ml:24` | 6 | 6 | 3 | 2 | 1 | 232.19 | 66.06 |
| [`project.templates._config_file`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-config-file-function-config-file-src-project-templates-ml-706910315) | `src/project/templates.ml:110` | 3 | 1 | 1 | 0 | 0 | 22.46 | 80 |
| [`project.templates._main_source`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-main-source-function-main-source-name-kind-src-project-templates-ml-820661422) | `src/project/templates.ml:80` | 6 | 3 | 2 | 1 | 1 | 135.93 | 67.82 |
| [`project.templates._mkdir`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-mkdir-function-mkdir-path-src-project-templates-ml-1182415932) | `src/project/templates.ml:54` | 6 | 6 | 4 | 3 | 1 | 217.13 | 66.13 |
| [`project.templates._project_file`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-project-file-function-project-file-name-kind-src-project-templates-ml-2106513632) | `src/project/templates.ml:96` | 12 | 1 | 1 | 0 | 0 | 182.84 | 60.49 |
| [`project.templates._readme`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-readme-function-readme-name-src-project-templates-ml-1892749422) | `src/project/templates.ml:116` | 3 | 1 | 1 | 0 | 0 | 43.19 | 78.01 |
| [`project.templates._safe_name`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-safe-name-function-safe-name-name-src-project-templates-ml-1281750568) | `src/project/templates.ml:67` | 9 | 9 | 4 | 3 | 1 | 390.14 | 60.5 |
| [`project.templates._test_source`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-test-source-function-test-source-name-src-project-templates-ml-1629336904) | `src/project/templates.ml:89` | 3 | 1 | 1 | 0 | 0 | 43.19 | 78.01 |
| [`project.templates.create_standard_project`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-create-standard-project-function-create-standard-project-parent-name-kind-modern-false-src-project-templates-ml-675363609) | `src/project/templates.ml:125` | 51 | 51 | 12 | 14 | 2 | 3499.18 | 36.32 |
| [`project.templates.path_join`](File-src-project-templates-ml-1433524490.md#function-function-project-templates-path-join-function-path-join-a-b-src-project-templates-ml-1621208040) | `src/project/templates.ml:37` | 7 | 8 | 7 | 6 | 1 | 347.11 | 62.84 |
| [`ui.asset_preview._frame_indices`](File-src-ui-asset-preview-ml-1162640623.md#function-function-ui-asset-preview-frame-indices-function-frame-indices-entries-index-src-ui-asset-preview-ml-420064123) | `src/ui/asset_preview.ml:77` | 22 | 19 | 11 | 11 | 2 | 1207.79 | 47.66 |
| [`ui.asset_preview._is_image`](File-src-ui-asset-preview-ml-1162640623.md#function-function-ui-asset-preview-is-image-function-is-image-path-src-ui-asset-preview-ml-1231257684) | `src/ui/asset_preview.ml:62` | 4 | 2 | 1 | 0 | 0 | 303.07 | 69.36 |
| [`ui.asset_preview._is_media`](File-src-ui-asset-preview-ml-1162640623.md#function-function-ui-asset-preview-is-media-function-is-media-path-src-ui-asset-preview-ml-784661330) | `src/ui/asset_preview.ml:69` | 4 | 2 | 1 | 0 | 0 | 347.84 | 68.94 |
| [`ui.asset_preview._show_entry`](File-src-ui-asset-preview-ml-1162640623.md#function-function-ui-asset-preview-show-entry-function-show-entry-dlg-entries-index-image-control-text-control-info-control-old-media-src-ui-asset-preview-ml-833107528) | `src/ui/asset_preview.ml:108` | 44 | 36 | 14 | 20 | 3 | 2326.61 | 38.69 |
| [`ui.asset_preview.read_catalog`](File-src-ui-asset-preview-ml-1162640623.md#function-function-ui-asset-preview-read-catalog-function-read-catalog-path-src-ui-asset-preview-ml-1445953706) | `src/ui/asset_preview.ml:46` | 13 | 13 | 5 | 6 | 2 | 729.11 | 54.98 |
| [`ui.asset_preview.show_catalog`](File-src-ui-asset-preview-ml-1162640623.md#function-function-ui-asset-preview-show-catalog-function-show-catalog-path-font-src-ui-asset-preview-ml-1708529409) | `src/ui/asset_preview.ml:256` | 3 | 1 | 1 | 0 | 0 | 65.73 | 76.73 |
| [`ui.asset_preview.show_entries`](File-src-ui-asset-preview-ml-1162640623.md#function-function-ui-asset-preview-show-entries-function-show-entries-entries-font-src-ui-asset-preview-ml-1912410528) | `src/ui/asset_preview.ml:163` | 87 | 72 | 32 | 69 | 6 | 5208 | 27.36 |
| [`ui.asset_preview.show_file`](File-src-ui-asset-preview-ml-1162640623.md#function-function-ui-asset-preview-show-file-function-show-file-path-font-src-ui-asset-preview-ml-2082241957) | `src/ui/asset_preview.ml:263` | 4 | 3 | 2 | 1 | 1 | 182.84 | 70.76 |
| [`ui.choices.confirm`](File-src-ui-choices-ml-1578822454.md#function-function-ui-choices-confirm-function-confirm-hwnd-title-prompt-src-ui-choices-ml-473568530) | `src/ui/choices.ml:88` | 3 | 1 | 1 | 0 | 0 | 161.42 | 74 |
| [`ui.choices.pick`](File-src-ui-choices-ml-1578822454.md#function-function-ui-choices-pick-function-pick-st-title-rows-action-src-ui-choices-ml-510649025) | `src/ui/choices.ml:97` | 24 | 23 | 9 | 12 | 3 | 1359.09 | 46.74 |
| [`ui.choices.poll`](File-src-ui-choices-ml-1578822454.md#function-function-ui-choices-poll-function-poll-dlg-accept-0-buttons-void-src-ui-choices-ml-1588323635) | `src/ui/choices.ml:16` | 34 | 34 | 23 | 50 | 5 | 1856.68 | 40.61 |
| [`ui.choices.saveChanges`](File-src-ui-choices-ml-1578822454.md#function-function-ui-choices-savechanges-function-savechanges-st-name-path-position-total-src-ui-choices-ml-1066813551) | `src/ui/choices.ml:59` | 24 | 25 | 6 | 5 | 1 | 1855.14 | 46.2 |
| [`ui.commands._acronym`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-acronym-function-acronym-text-src-ui-commands-ml-234553554) | `src/ui/commands.ml:35` | 15 | 12 | 5 | 7 | 3 | 400.08 | 55.45 |
| [`ui.commands._compact`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-compact-function-compact-text-src-ui-commands-ml-118218442) | `src/ui/commands.ml:53` | 9 | 8 | 4 | 4 | 2 | 299.32 | 61.31 |
| [`ui.commands._is_subsequence`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-is-subsequence-function-is-subsequence-haystack-needle-src-ui-commands-ml-1968023642) | `src/ui/commands.ml:66` | 12 | 11 | 7 | 9 | 3 | 425 | 57.11 |
| [`ui.commands._is_word_char`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-is-word-char-function-is-word-char-ch-src-ui-commands-ml-413860972) | `src/ui/commands.ml:25` | 7 | 7 | 4 | 3 | 1 | 388.42 | 62.9 |
| [`ui.commands.labels`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-labels-function-labels-src-ui-commands-ml-1507719021) | `src/ui/commands.ml:80` | 19 | 1 | 1 | 0 | 0 | 2190.11 | 48.58 |
| [`ui.commands.match_score`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-match-score-function-match-score-labels-search-texts-idx-query-src-ui-commands-ml-593927956) | `src/ui/commands.ml:126` | 14 | 20 | 13 | 12 | 1 | 1080.97 | 52.01 |
| [`ui.commands.matches`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-matches-function-matches-labels-search-texts-idx-query-src-ui-commands-ml-1135746806) | `src/ui/commands.ml:146` | 3 | 1 | 1 | 0 | 0 | 98.99 | 75.48 |
| [`ui.commands.pick`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-pick-function-pick-ids-labels-search-texts-query-selected-src-ui-commands-ml-186237094) | `src/ui/commands.ml:176` | 20 | 22 | 14 | 14 | 2 | 988.16 | 48.77 |
| [`ui.commands.ranked_indices`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-ranked-indices-function-ranked-indices-labels-search-texts-query-src-ui-commands-ml-108402627) | `src/ui/commands.ml:154` | 15 | 14 | 8 | 10 | 2 | 670 | 53.48 |
| [`ui.commands.search_texts`](File-src-ui-commands-ml-847810634.md#function-function-ui-commands-search-texts-function-search-texts-src-ui-commands-ml-811353021) | `src/ui/commands.ml:101` | 19 | 1 | 1 | 0 | 0 | 2190.11 | 48.58 |
| [`ui.debug_inspector._branch`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-branch-function-branch-rows-i-src-ui-debug-inspector-ml-700869589) | `src/ui/debug_inspector.ml:148` | 3 | 1 | 1 | 0 | 0 | 150.12 | 74.22 |
| [`ui.debug_inspector._contains`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-contains-function-contains-items-target-src-ui-debug-inspector-ml-1236221584) | `src/ui/debug_inspector.ml:153` | 6 | 4 | 3 | 3 | 2 | 112.59 | 68.26 |
| [`ui.debug_inspector._event`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-event-function-event-dlg-msg-primary-cancel-src-ui-debug-inspector-ml-1741972053) | `src/ui/debug_inspector.ml:70` | 16 | 16 | 11 | 13 | 2 | 755.7 | 52.1 |
| [`ui.debug_inspector._fill`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-fill-function-fill-view-rows-expanded-selected-src-ui-debug-inspector-ml-1412114315) | `src/ui/debug_inspector.ml:170` | 32 | 26 | 10 | 16 | 3 | 1174.29 | 44.33 |
| [`ui.debug_inspector._load`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-load-function-load-path-src-ui-debug-inspector-ml-935173812) | `src/ui/debug_inspector.ml:24` | 13 | 13 | 13 | 14 | 2 | 892.5 | 53.29 |
| [`ui.debug_inspector._snapshot`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-snapshot-function-snapshot-raw-watches-src-ui-debug-inspector-ml-1613940914) | `src/ui/debug_inspector.ml:129` | 17 | 14 | 16 | 23 | 4 | 1077.9 | 49.77 |
| [`ui.debug_inspector._without`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-without-function-without-items-index-src-ui-debug-inspector-ml-812094311) | `src/ui/debug_inspector.ml:161` | 7 | 5 | 3 | 3 | 2 | 206.32 | 64.96 |
| [`ui.debug_inspector.condition`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-condition-function-condition-st-key-initial-src-ui-debug-inspector-ml-1115708359) | `src/ui/debug_inspector.ml:91` | 36 | 32 | 8 | 15 | 4 | 1945.77 | 41.94 |
| [`ui.debug_inspector.conditions`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-conditions-function-conditions-path-src-ui-debug-inspector-ml-2003193462) | `src/ui/debug_inspector.ml:40` | 3 | 1 | 1 | 0 | 0 | 51.89 | 77.45 |
| [`ui.debug_inspector.inspect`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-inspect-function-inspect-st-directory-path-initial-src-ui-debug-inspector-ml-92731386) | `src/ui/debug_inspector.ml:208` | 94 | 95 | 31 | 81 | 7 | 6223.89 | 26.22 |
| [`ui.debug_inspector.lookup`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-lookup-function-lookup-items-key-src-ui-debug-inspector-ml-2018532054) | `src/ui/debug_inspector.ml:47` | 6 | 4 | 3 | 3 | 2 | 144.95 | 67.49 |
| [`ui.debug_inspector.set_condition`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-set-condition-function-set-condition-path-key-expr-src-ui-debug-inspector-ml-2003314624) | `src/ui/debug_inspector.ml:58` | 10 | 9 | 4 | 4 | 2 | 506.65 | 58.71 |
| [`ui.debug_inspector.settings_path`](File-src-ui-debug-inspector-ml-562643997.md#function-function-ui-debug-inspector-settings-path-function-settings-path-ws-directory-src-ui-debug-inspector-ml-35407686) | `src/ui/debug_inspector.ml:18` | 4 | 3 | 3 | 2 | 1 | 203.56 | 70.3 |
| [`ui.designer._actions`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-actions-function-actions-d-id-src-ui-designer-ml-1219183866) | `src/ui/designer.ml:659` | 62 | 68 | 29 | 44 | 3 | 3397.07 | 32.28 |
| [`ui.designer._add`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-add-function-add-d-tool-x-y-src-ui-designer-ml-1401182130) | `src/ui/designer.ml:646` | 11 | 12 | 4 | 3 | 1 | 602.32 | 57.28 |
| [`ui.designer._apply`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-apply-function-apply-d-src-ui-designer-ml-202115487) | `src/ui/designer.ml:603` | 41 | 42 | 16 | 22 | 3 | 2618.36 | 38.73 |
| [`ui.designer._button`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-button-function-button-d-id-label-x-y-w-src-ui-designer-ml-1784076406) | `src/ui/designer.ml:171` | 3 | 1 | 1 | 0 | 0 | 144 | 74.34 |
| [`ui.designer._choose`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-choose-function-choose-d-id-x-y-w-items-src-ui-designer-ml-522411946) | `src/ui/designer.ml:137` | 8 | 5 | 2 | 1 | 1 | 298.06 | 62.71 |
| [`ui.designer._chrome`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-chrome-function-chrome-d-src-ui-designer-ml-1606734689) | `src/ui/designer.ml:226` | 65 | 55 | 5 | 4 | 1 | 5842.9 | 33.41 |
| [`ui.designer._close`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-close-function-close-d-src-ui-designer-ml-350797099) | `src/ui/designer.ml:926` | 6 | 5 | 3 | 2 | 1 | 320 | 65.08 |
| [`ui.designer._command`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-command-function-command-d-id-src-ui-designer-ml-511518674) | `src/ui/designer.ml:886` | 38 | 44 | 18 | 21 | 2 | 1999.45 | 40 |
| [`ui.designer._descendants`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-descendants-function-descendants-d-index-left-top-src-ui-designer-ml-1051024539) | `src/ui/designer.ml:431` | 16 | 13 | 5 | 5 | 2 | 823.78 | 52.64 |
| [`ui.designer._enable`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-enable-function-enable-hwnd-flag-src-ui-designer-ml-112203446) | `src/ui/designer.ml:118` | 3 | 1 | 1 | 0 | 0 | 91.38 | 75.73 |
| [`ui.designer._event`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-event-function-event-d-ordinal-src-ui-designer-ml-275788010) | `src/ui/designer.ml:147` | 17 | 14 | 2 | 1 | 1 | 846.21 | 52.39 |
| [`ui.designer._extras`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-extras-function-extras-d-src-ui-designer-ml-409361255) | `src/ui/designer.ml:176` | 21 | 19 | 1 | 0 | 0 | 2182.85 | 47.64 |
| [`ui.designer._field`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-field-function-field-d-label-x-y-w-src-ui-designer-ml-960705341) | `src/ui/designer.ml:110` | 6 | 5 | 2 | 1 | 1 | 405 | 64.5 |
| [`ui.designer._guides`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-guides-function-guides-d-index-src-ui-designer-ml-1609190587) | `src/ui/designer.ml:199` | 25 | 21 | 9 | 18 | 4 | 1399.57 | 46.27 |
| [`ui.designer._inside`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-inside-function-inside-f-x-y-src-ui-designer-ml-1094807892) | `src/ui/designer.ml:814` | 3 | 1 | 1 | 0 | 0 | 126.71 | 74.73 |
| [`ui.designer._item`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-item-function-item-d-kind-id-label-x-y-w-h-src-ui-designer-ml-987162072) | `src/ui/designer.ml:100` | 3 | 1 | 1 | 0 | 0 | 207.45 | 73.23 |
| [`ui.designer._label`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-label-function-label-d-label-x-y-w-src-ui-designer-ml-714823789) | `src/ui/designer.ml:105` | 3 | 1 | 1 | 0 | 0 | 136 | 74.52 |
| [`ui.designer._layout_changed`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-layout-changed-function-layout-changed-d-src-ui-designer-ml-694574639) | `src/ui/designer.ml:723` | 32 | 29 | 12 | 17 | 3 | 1702.9 | 42.93 |
| [`ui.designer._loop`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-loop-function-loop-d-src-ui-designer-ml-348328385) | `src/ui/designer.ml:934` | 33 | 37 | 18 | 42 | 4 | 1554.05 | 42.11 |
| [`ui.designer._mount`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-mount-function-mount-d-i-offset-x-0-offset-y-0-src-ui-designer-ml-1892545759) | `src/ui/designer.ml:293` | 132 | 101 | 58 | 66 | 3 | 16319.01 | 16.44 |
| [`ui.designer._note`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-note-function-note-d-text-src-ui-designer-ml-1394241266) | `src/ui/designer.ml:95` | 3 | 1 | 1 | 0 | 0 | 79.95 | 76.13 |
| [`ui.designer._offer_stubs`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-offer-stubs-function-offer-stubs-d-src-ui-designer-ml-1787076395) | `src/ui/designer.ml:757` | 37 | 39 | 15 | 17 | 2 | 2684.89 | 39.76 |
| [`ui.designer._palette`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-palette-function-palette-d-page-src-ui-designer-ml-1898718600) | `src/ui/designer.ml:123` | 12 | 10 | 3 | 3 | 2 | 634.87 | 56.43 |
| [`ui.designer._pending`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-pending-function-pending-d-src-ui-designer-ml-788561963) | `src/ui/designer.ml:591` | 10 | 12 | 8 | 8 | 2 | 761.04 | 56.93 |
| [`ui.designer._pointer`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-pointer-function-pointer-d-src-ui-designer-ml-2117508383) | `src/ui/designer.ml:819` | 65 | 58 | 30 | 45 | 4 | 4533.2 | 30.82 |
| [`ui.designer._pressed`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-pressed-function-pressed-src-ui-designer-ml-823619423) | `src/ui/designer.ml:36` | 3 | 1 | 1 | 0 | 0 | 43.19 | 78.01 |
| [`ui.designer._remember`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-remember-function-remember-d-state-src-ui-designer-ml-584930) | `src/ui/designer.ml:541` | 12 | 9 | 4 | 4 | 2 | 393.5 | 57.75 |
| [`ui.designer._render`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-render-function-render-d-src-ui-designer-ml-157809773) | `src/ui/designer.ml:489` | 45 | 41 | 11 | 14 | 3 | 3376.1 | 37.75 |
| [`ui.designer._restore`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-restore-function-restore-d-undo-src-ui-designer-ml-1999899533) | `src/ui/designer.ml:555` | 34 | 30 | 6 | 5 | 1 | 1556.37 | 43.43 |
| [`ui.designer._save`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-save-function-save-d-src-ui-designer-ml-213000419) | `src/ui/designer.ml:796` | 16 | 20 | 7 | 8 | 2 | 906.27 | 52.09 |
| [`ui.designer._scale`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-scale-function-scale-d-x-src-ui-designer-ml-1320435719) | `src/ui/designer.ml:166` | 3 | 1 | 1 | 0 | 0 | 82.04 | 76.06 |
| [`ui.designer._select`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-select-function-select-d-index-src-ui-designer-ml-1436488085) | `src/ui/designer.ml:457` | 30 | 31 | 13 | 16 | 2 | 1943.39 | 43 |
| [`ui.designer._snapshot`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-snapshot-function-snapshot-d-src-ui-designer-ml-514453449) | `src/ui/designer.ml:536` | 3 | 1 | 1 | 0 | 0 | 64.53 | 76.79 |
| [`ui.designer._values`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-values-function-values-d-index-src-ui-designer-ml-2086982513) | `src/ui/designer.ml:449` | 6 | 5 | 2 | 1 | 1 | 545 | 63.6 |
| [`ui.designer.pending_handlers`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-pending-handlers-function-pending-handlers-src-ui-designer-ml-367221063) | `src/ui/designer.ml:73` | 6 | 4 | 1 | 0 | 0 | 60.94 | 70.39 |
| [`ui.designer.show`](File-src-ui-designer-ml-1278133811.md#function-function-ui-designer-show-function-show-root-path-font-dark-false-open-files-void-open-texts-void-src-ui-designer-ml-2074649294) | `src/ui/designer.ml:975` | 21 | 21 | 6 | 5 | 1 | 1684.33 | 47.76 |
| [`ui.desktop._action`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-action-function-action-notification-event-src-ui-desktop-ml-1681533748) | `src/ui/desktop.ml:60` | 4 | 2 | 1 | 0 | 0 | 184.48 | 70.87 |
| [`ui.desktop._close`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-close-function-close-context-event-src-ui-desktop-ml-1766478164) | `src/ui/desktop.ml:68` | 4 | 2 | 1 | 0 | 0 | 135.93 | 71.79 |
| [`ui.desktop._menu`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-menu-function-menu-first-event-src-ui-desktop-ml-1851289701) | `src/ui/desktop.ml:76` | 10 | 6 | 3 | 3 | 2 | 348.06 | 59.99 |
| [`ui.desktop._window`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-window-function-window-hwnd-src-ui-desktop-ml-741791076) | `src/ui/desktop.ml:106` | 7 | 5 | 3 | 3 | 2 | 133.98 | 66.27 |
| [`ui.desktop.about`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-about-function-about-src-ui-desktop-ml-1338640097) | `src/ui/desktop.ml:261` | 4 | 2 | 1 | 0 | 0 | 76.15 | 73.56 |
| [`ui.desktop.application`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-application-function-application-src-ui-desktop-ml-1447720091) | `src/ui/desktop.ml:404` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`ui.desktop.bounds`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-bounds-function-bounds-hwnd-x-y-w-h-src-ui-desktop-ml-737415094) | `src/ui/desktop.ml:244` | 5 | 5 | 3 | 2 | 1 | 237.19 | 67.72 |
| [`ui.desktop.colors`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-colors-function-colors-hwnd-fg-bg-src-ui-desktop-ml-587933502) | `src/ui/desktop.ml:254` | 5 | 3 | 1 | 0 | 0 | 151.24 | 69.36 |
| [`ui.desktop.control`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-control-function-control-hwnd-src-ui-desktop-ml-1031874312) | `src/ui/desktop.ml:212` | 4 | 2 | 1 | 0 | 0 | 76.15 | 73.56 |
| [`ui.desktop.dialog`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-dialog-function-dialog-title-width-height-src-ui-desktop-ml-572703096) | `src/ui/desktop.ml:149` | 11 | 10 | 2 | 1 | 1 | 716.27 | 57.02 |
| [`ui.desktop.dispose`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-dispose-function-dispose-src-ui-desktop-ml-180280469) | `src/ui/desktop.ml:204` | 5 | 4 | 2 | 1 | 1 | 114.45 | 70.07 |
| [`ui.desktop.finishDialog`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-finishdialog-function-finishdialog-hwnd-src-ui-desktop-ml-917235050) | `src/ui/desktop.ml:172` | 22 | 21 | 8 | 10 | 2 | 826.57 | 49.21 |
| [`ui.desktop.menuAnchor`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-menuanchor-function-menuanchor-hwnd-index-src-ui-desktop-ml-350420918) | `src/ui/desktop.ml:289` | 19 | 15 | 4 | 4 | 2 | 882.42 | 50.94 |
| [`ui.desktop.menuBar`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-menubar-function-menubar-hwnd-font-names-first-src-ui-desktop-ml-377226323) | `src/ui/desktop.ml:278` | 9 | 7 | 1 | 0 | 0 | 425.73 | 60.64 |
| [`ui.desktop.release`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-release-function-release-hwnd-src-ui-desktop-ml-1600503512) | `src/ui/desktop.ml:226` | 4 | 2 | 1 | 0 | 0 | 83.76 | 73.27 |
| [`ui.desktop.show`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-show-function-show-hwnd-src-ui-desktop-ml-1395200094) | `src/ui/desktop.ml:116` | 24 | 15 | 9 | 26 | 5 | 997.58 | 47.68 |
| [`ui.desktop.start`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-start-function-start-src-ui-desktop-ml-416477423) | `src/ui/desktop.ml:88` | 8 | 7 | 2 | 1 | 1 | 358.15 | 62.15 |
| [`ui.desktop.theme`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-theme-function-theme-dark-src-ui-desktop-ml-382479021) | `src/ui/desktop.ml:34` | 17 | 17 | 5 | 4 | 1 | 548.01 | 53.31 |
| [`ui.desktop.title`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-title-function-title-value-src-ui-desktop-ml-717195622) | `src/ui/desktop.ml:268` | 4 | 2 | 1 | 0 | 0 | 79.95 | 73.41 |
| [`ui.desktop.visible`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-visible-function-visible-hwnd-value-src-ui-desktop-ml-2881345) | `src/ui/desktop.ml:234` | 3 | 1 | 1 | 0 | 0 | 81.41 | 76.08 |
| [`ui.desktop.widget`](File-src-ui-desktop-ml-905974026.md#function-function-ui-desktop-widget-function-widget-hwnd-kind-id-text-font-x-0-y-0-w-10-h-10-src-ui-desktop-ml-1451952363) | `src/ui/desktop.ml:326` | 57 | 44 | 26 | 29 | 2 | 4814.28 | 32.42 |
| [`ui.editor_search._choice`](File-src-ui-editor-search-ml-1353261952.md#function-function-ui-editor-search-choice-function-choice-dlg-font-x-y-w-items-selected-src-ui-editor-search-ml-982098998) | `src/ui/editor_search.ml:19` | 8 | 5 | 2 | 1 | 1 | 333.67 | 62.36 |
| [`ui.editor_search.show`](File-src-ui-editor-search-ml-1353261952.md#function-function-ui-editor-search-show-function-show-st-initial-project-search-only-src-ui-editor-search-ml-243498362) | `src/ui/editor_search.ml:33` | 57 | 53 | 27 | 48 | 4 | 4613.7 | 32.41 |
| [`ui.git_workbench._write`](File-src-ui-git-workbench-ml-1646403012.md#function-function-ui-git-workbench-write-function-write-handle-value-src-ui-git-workbench-ml-1896690732) | `src/ui/git_workbench.ml:99` | 5 | 3 | 1 | 0 | 0 | 175.14 | 68.91 |
| [`ui.git_workbench.branches`](File-src-ui-git-workbench-ml-1646403012.md#function-function-ui-git-workbench-branches-function-branches-st-src-ui-git-workbench-ml-2034712182) | `src/ui/git_workbench.ml:49` | 48 | 48 | 18 | 29 | 4 | 3671.31 | 35.94 |
| [`ui.git_workbench.choose`](File-src-ui-git-workbench-ml-1646403012.md#function-function-ui-git-workbench-choose-function-choose-st-request-title-action-src-ui-git-workbench-ml-507746643) | `src/ui/git_workbench.ml:203` | 8 | 9 | 4 | 3 | 1 | 462.96 | 61.1 |
| [`ui.git_workbench.compare`](File-src-ui-git-workbench-ml-1646403012.md#function-function-ui-git-workbench-compare-function-compare-st-mode-file-src-ui-git-workbench-ml-1693218255) | `src/ui/git_workbench.ml:216` | 23 | 24 | 10 | 13 | 2 | 1300.85 | 47.14 |
| [`ui.git_workbench.integrate`](File-src-ui-git-workbench-ml-1646403012.md#function-function-ui-git-workbench-integrate-function-integrate-st-action-src-ui-git-workbench-ml-91902762) | `src/ui/git_workbench.ml:26` | 20 | 19 | 8 | 12 | 3 | 1025.3 | 49.46 |
| [`ui.git_workbench.query`](File-src-ui-git-workbench-ml-1646403012.md#function-function-ui-git-workbench-query-function-query-st-args-src-ui-git-workbench-ml-1356401421) | `src/ui/git_workbench.ml:19` | 5 | 4 | 2 | 1 | 1 | 216.22 | 68.13 |
| [`ui.git_workbench.review`](File-src-ui-git-workbench-ml-1646403012.md#function-function-ui-git-workbench-review-function-review-st-diff-conflict-src-ui-git-workbench-ml-453176841) | `src/ui/git_workbench.ml:109` | 92 | 98 | 31 | 62 | 4 | 7796.16 | 25.74 |
| [`ui.intelli.accept`](File-src-ui-intelli-ml-424543567.md#function-function-ui-intelli-accept-function-accept-st-src-ui-intelli-ml-973601174) | `src/ui/intelli.ml:39` | 10 | 10 | 5 | 4 | 1 | 694.56 | 57.62 |
| [`ui.intelli.dismiss`](File-src-ui-intelli-ml-424543567.md#function-function-ui-intelli-dismiss-function-dismiss-src-ui-intelli-ml-944605339) | `src/ui/intelli.ml:27` | 4 | 2 | 1 | 0 | 0 | 34.87 | 75.93 |
| [`ui.intelli.mark`](File-src-ui-intelli-ml-424543567.md#function-function-ui-intelli-mark-function-mark-st-text-first-last-rows-src-ui-intelli-ml-882466750) | `src/ui/intelli.ml:51` | 18 | 18 | 12 | 15 | 2 | 1164.76 | 49.53 |
| [`ui.intelli.mouse`](File-src-ui-intelli-ml-424543567.md#function-function-ui-intelli-mouse-function-mouse-word-src-ui-intelli-ml-776864149) | `src/ui/intelli.ml:19` | 6 | 4 | 1 | 0 | 0 | 77.71 | 69.65 |
| [`ui.intelli.showing`](File-src-ui-intelli-ml-424543567.md#function-function-ui-intelli-showing-function-showing-src-ui-intelli-ml-1785030169) | `src/ui/intelli.ml:33` | 4 | 2 | 1 | 0 | 0 | 51.89 | 74.72 |
| [`ui.intelli.update`](File-src-ui-intelli-ml-424543567.md#function-function-ui-intelli-update-function-update-st-now-modified-src-ui-intelli-ml-601194721) | `src/ui/intelli.ml:71` | 50 | 51 | 23 | 28 | 3 | 2883.77 | 35.62 |
| [`ui.markdown._active_cached_markdown_doc`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-active-cached-markdown-doc-function-active-cached-markdown-doc-st-src-ui-markdown-ml-925876310) | `src/ui/markdown.ml:761` | 8 | 9 | 5 | 4 | 1 | 313.82 | 62.15 |
| [`ui.markdown._active_is_markdown`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-active-is-markdown-function-active-is-markdown-st-src-ui-markdown-ml-172627552) | `src/ui/markdown.ml:113` | 4 | 3 | 3 | 2 | 1 | 180.09 | 70.67 |
| [`ui.markdown._apply_rendered_markdown_line_styles`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-apply-rendered-markdown-line-styles-function-apply-rendered-markdown-line-styles-st-doc-src-ui-markdown-ml-672075576) | `src/ui/markdown.ml:856` | 16 | 18 | 8 | 10 | 2 | 846.58 | 52.16 |
| [`ui.markdown._apply_rendered_markdown_styles`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-apply-rendered-markdown-styles-function-apply-rendered-markdown-styles-st-doc-src-ui-markdown-ml-9643728) | `src/ui/markdown.ml:877` | 19 | 23 | 13 | 17 | 2 | 1070.41 | 49.14 |
| [`ui.markdown._clear_markdown_cache`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-clear-markdown-cache-function-clear-markdown-cache-st-idx-src-ui-markdown-ml-1909610587) | `src/ui/markdown.ml:731` | 7 | 8 | 4 | 3 | 1 | 307.6 | 63.61 |
| [`ui.markdown._editor_display_text`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-editor-display-text-function-editor-display-text-text-src-ui-markdown-ml-1137133080) | `src/ui/markdown.ml:98` | 4 | 2 | 1 | 0 | 0 | 93.77 | 72.92 |
| [`ui.markdown._empty_markdown_doc`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-empty-markdown-doc-function-empty-markdown-doc-src-ui-markdown-ml-1906094205) | `src/ui/markdown.ml:83` | 3 | 1 | 1 | 0 | 0 | 79.57 | 76.15 |
| [`ui.markdown._ensure_markdown_cache_slots`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-ensure-markdown-cache-slots-function-ensure-markdown-cache-slots-st-src-ui-markdown-ml-1387210300) | `src/ui/markdown.ml:714` | 13 | 12 | 6 | 5 | 1 | 548.04 | 55.72 |
| [`ui.markdown._is_markdown_path`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-is-markdown-path-function-is-markdown-path-path-src-ui-markdown-ml-1985825494) | `src/ui/markdown.ml:105` | 5 | 4 | 2 | 1 | 1 | 203.56 | 68.32 |
| [`ui.markdown._jump_to_markdown_anchor`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-jump-to-markdown-anchor-function-jump-to-markdown-anchor-st-link-target-src-ui-markdown-ml-434629166) | `src/ui/markdown.ml:985` | 33 | 38 | 13 | 22 | 3 | 1891.02 | 42.18 |
| [`ui.markdown._markdown_anchor_from_target`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-markdown-anchor-from-target-function-markdown-anchor-from-target-link-target-src-ui-markdown-ml-163559091) | `src/ui/markdown.ml:972` | 9 | 10 | 4 | 3 | 1 | 435.97 | 60.16 |
| [`ui.markdown._markdown_doc_for_active_tab`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-markdown-doc-for-active-tab-function-markdown-doc-for-active-tab-st-markdown-src-ui-markdown-ml-1834144957) | `src/ui/markdown.ml:742` | 16 | 12 | 6 | 5 | 1 | 620.64 | 53.37 |
| [`ui.markdown._markdown_fence_language`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-markdown-fence-language-function-markdown-fence-language-line-src-ui-markdown-ml-651682749) | `src/ui/markdown.ml:147` | 8 | 6 | 4 | 3 | 1 | 329.71 | 62.13 |
| [`ui.markdown._markdown_fence_line`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-markdown-fence-line-function-markdown-fence-line-line-src-ui-markdown-ml-1978912849) | `src/ui/markdown.ml:140` | 4 | 2 | 1 | 0 | 0 | 134.89 | 71.82 |
| [`ui.markdown._markdown_link_at_doc`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-markdown-link-at-doc-function-markdown-link-at-doc-doc-char-pos-src-ui-markdown-ml-1486104876) | `src/ui/markdown.ml:945` | 11 | 13 | 9 | 10 | 2 | 552.2 | 56.87 |
| [`ui.markdown._markdown_link_at_editor`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-markdown-link-at-editor-function-markdown-link-at-editor-st-x-y-src-ui-markdown-ml-642002967) | `src/ui/markdown.ml:962` | 7 | 7 | 3 | 2 | 1 | 298.06 | 63.84 |
| [`ui.markdown._markdown_span_color`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-markdown-span-color-function-markdown-span-color-st-kind-src-ui-markdown-ml-1662927002) | `src/ui/markdown.ml:823` | 17 | 21 | 13 | 14 | 2 | 1123.13 | 50.05 |
| [`ui.markdown._markdown_span_size`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-markdown-span-size-function-markdown-span-size-kind-src-ui-markdown-ml-611531831) | `src/ui/markdown.ml:843` | 9 | 13 | 7 | 6 | 1 | 284.98 | 61.05 |
| [`ui.markdown._md_add_anchor`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-add-anchor-function-md-add-anchor-anchors-name-start-pos-src-ui-markdown-ml-2043625009) | `src/ui/markdown.ml:194` | 6 | 7 | 5 | 4 | 1 | 286.73 | 65.15 |
| [`ui.markdown._md_add_code_spans`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-add-code-spans-function-md-add-code-spans-spans-base-pos-raw-lang-src-ui-markdown-ml-1588205142) | `src/ui/markdown.ml:574` | 19 | 20 | 11 | 12 | 2 | 987 | 49.66 |
| [`ui.markdown._md_add_line_style`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-add-line-style-function-md-add-line-style-styles-start-pos-end-pos-kind-src-ui-markdown-ml-1742630500) | `src/ui/markdown.ml:172` | 5 | 5 | 4 | 3 | 1 | 246.12 | 67.47 |
| [`ui.markdown._md_add_link`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-add-link-function-md-add-link-links-start-pos-end-pos-link-target-src-ui-markdown-ml-316026041) | `src/ui/markdown.ml:183` | 6 | 7 | 5 | 4 | 1 | 305.53 | 64.95 |
| [`ui.markdown._md_add_span`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-add-span-function-md-add-span-spans-start-pos-end-pos-kind-src-ui-markdown-ml-1015259915) | `src/ui/markdown.ml:161` | 5 | 5 | 3 | 2 | 1 | 218.51 | 67.97 |
| [`ui.markdown._md_anchor_slug`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-anchor-slug-function-md-anchor-slug-text-src-ui-markdown-ml-1900884120) | `src/ui/markdown.ml:203` | 25 | 22 | 14 | 20 | 3 | 1012.86 | 46.58 |
| [`ui.markdown._md_append_block_inline`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-append-block-inline-function-md-append-block-inline-text-spans-links-prefix-src-kind-src-ui-markdown-ml-1657224790) | `src/ui/markdown.ml:565` | 3 | 1 | 1 | 0 | 0 | 151.24 | 74.2 |
| [`ui.markdown._md_append_inline`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-append-inline-function-md-append-inline-text-spans-links-prefix-src-kind-src-ui-markdown-ml-189781734) | `src/ui/markdown.ml:542` | 15 | 12 | 6 | 5 | 1 | 754.92 | 53.39 |
| [`ui.markdown._md_append_plain`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-append-plain-function-md-append-plain-text-line-src-ui-markdown-ml-1389532214) | `src/ui/markdown.ml:320` | 7 | 5 | 1 | 0 | 0 | 158.46 | 66.03 |
| [`ui.markdown._md_blank`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-blank-function-md-blank-text-src-ui-markdown-ml-638761854) | `src/ui/markdown.ml:303` | 6 | 7 | 4 | 3 | 1 | 208.5 | 66.25 |
| [`ui.markdown._md_display_pos`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-display-pos-function-md-display-pos-doc-text-doc-pos-src-ui-markdown-ml-37748168) | `src/ui/markdown.ml:773` | 16 | 14 | 6 | 6 | 2 | 426.06 | 54.51 |
| [`ui.markdown._md_doc_pos_from_display`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-doc-pos-from-display-function-md-doc-pos-from-display-doc-text-display-pos-src-ui-markdown-ml-364857244) | `src/ui/markdown.ml:793` | 26 | 23 | 8 | 11 | 3 | 633.31 | 48.44 |
| [`ui.markdown._md_find_strong_close`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-find-strong-close-function-md-find-strong-close-src-open-pos-src-ui-markdown-ml-2005534770) | `src/ui/markdown.ml:408` | 9 | 8 | 5 | 5 | 2 | 475 | 59.77 |
| [`ui.markdown._md_heading_level`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-heading-level-function-md-heading-level-line-src-ui-markdown-ml-2024944817) | `src/ui/markdown.ml:340` | 12 | 13 | 8 | 7 | 1 | 485.97 | 56.57 |
| [`ui.markdown._md_heading_text`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-heading-text-function-md-heading-text-line-src-ui-markdown-ml-27723801) | `src/ui/markdown.ml:355` | 6 | 5 | 2 | 1 | 1 | 230.7 | 66.21 |
| [`ui.markdown._md_hex_string`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-hex-string-function-md-hex-string-hex-text-src-ui-markdown-ml-1515469754) | `src/ui/markdown.ml:256` | 7 | 7 | 3 | 2 | 1 | 206.44 | 64.95 |
| [`ui.markdown._md_inline`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-inline-function-md-inline-src-base-pos-spans-links-src-ui-markdown-ml-834404503) | `src/ui/markdown.ml:427` | 100 | 87 | 24 | 48 | 4 | 5216.96 | 27.11 |
| [`ui.markdown._md_is_digit`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-is-digit-function-md-is-digit-ch-src-ui-markdown-ml-1742634188) | `src/ui/markdown.ml:330` | 7 | 7 | 4 | 3 | 1 | 267.19 | 64.03 |
| [`ui.markdown._md_line_start`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-line-start-function-md-line-start-text-src-ui-markdown-ml-16103364) | `src/ui/markdown.ml:312` | 4 | 3 | 3 | 2 | 1 | 178.81 | 70.69 |
| [`ui.markdown._md_next_line_no`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-next-line-no-function-md-next-line-no-text-src-ui-markdown-ml-1459420916) | `src/ui/markdown.ml:232` | 9 | 9 | 6 | 6 | 2 | 378.33 | 60.33 |
| [`ui.markdown._md_normalize_display_chars`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-normalize-display-chars-function-md-normalize-display-chars-text-src-ui-markdown-ml-905366778) | `src/ui/markdown.ml:266` | 28 | 24 | 5 | 5 | 2 | 1688.32 | 45.16 |
| [`ui.markdown._md_ordered_prefix`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-ordered-prefix-function-md-ordered-prefix-line-src-ui-markdown-ml-1248416057) | `src/ui/markdown.ml:364` | 10 | 9 | 7 | 6 | 1 | 471.89 | 58.52 |
| [`ui.markdown._md_table_row`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-table-row-function-md-table-row-line-src-ui-markdown-ml-710353285) | `src/ui/markdown.ml:392` | 11 | 10 | 6 | 7 | 2 | 444.61 | 57.93 |
| [`ui.markdown._md_table_separator`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-md-table-separator-function-md-table-separator-line-src-ui-markdown-ml-1582644947) | `src/ui/markdown.ml:377` | 11 | 11 | 8 | 9 | 2 | 458.43 | 57.57 |
| [`ui.markdown._normalize_editor_text`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-normalize-editor-text-function-normalize-editor-text-text-src-ui-markdown-ml-1158513032) | `src/ui/markdown.ml:89` | 6 | 5 | 2 | 1 | 1 | 197.65 | 66.68 |
| [`ui.markdown._open_markdown_link_at`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-open-markdown-link-at-function-open-markdown-link-at-st-x-y-src-ui-markdown-ml-1489022635) | `src/ui/markdown.ml:1024` | 13 | 14 | 5 | 4 | 1 | 644.21 | 55.36 |
| [`ui.markdown._render_markdown_document`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-render-markdown-document-function-render-markdown-document-markdown-src-ui-markdown-ml-1833221288) | `src/ui/markdown.ml:597` | 103 | 90 | 19 | 31 | 3 | 5574.77 | 27.31 |
| [`ui.markdown._set_log`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-set-log-function-set-log-st-text-src-ui-markdown-ml-1299668227) | `src/ui/markdown.ml:121` | 6 | 5 | 2 | 1 | 1 | 200.67 | 66.63 |
| [`ui.markdown._strip_cr`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-strip-cr-function-strip-cr-line-src-ui-markdown-ml-699439131) | `src/ui/markdown.ml:130` | 7 | 5 | 4 | 3 | 1 | 280.54 | 63.89 |
| [`ui.markdown._strip_utf8_bom`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-strip-utf8-bom-function-strip-utf8-bom-text-src-ui-markdown-ml-1619882776) | `src/ui/markdown.ml:245` | 8 | 6 | 6 | 5 | 1 | 376.47 | 61.46 |
| [`ui.markdown._write_markdown_editor`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-write-markdown-editor-function-write-markdown-editor-st-markdown-preserve-view-src-ui-markdown-ml-497295665) | `src/ui/markdown.ml:902` | 38 | 31 | 4 | 3 | 1 | 1846.94 | 42.13 |
| [`ui.markdown.clear_cache`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-clear-cache-function-clear-cache-st-idx-src-ui-markdown-ml-843552369) | `src/ui/markdown.ml:1052` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`ui.markdown.empty_doc`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-empty-doc-function-empty-doc-src-ui-markdown-ml-313004551) | `src/ui/markdown.ml:1045` | 3 | 1 | 1 | 0 | 0 | 28.07 | 79.32 |
| [`ui.markdown.jump_to_anchor`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-jump-to-anchor-function-jump-to-anchor-st-target-src-ui-markdown-ml-166446753) | `src/ui/markdown.ml:1083` | 3 | 1 | 1 | 0 | 0 | 53.15 | 77.38 |
| [`ui.markdown.link_at_editor`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-link-at-editor-function-link-at-editor-st-x-y-src-ui-markdown-ml-1515549927) | `src/ui/markdown.ml:1068` | 3 | 1 | 1 | 0 | 0 | 69.19 | 76.57 |
| [`ui.markdown.open_link_at`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-open-link-at-function-open-link-at-st-x-y-src-ui-markdown-ml-201077115) | `src/ui/markdown.ml:1076` | 3 | 1 | 1 | 0 | 0 | 69.19 | 76.57 |
| [`ui.markdown.render`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-render-function-render-markdown-src-ui-markdown-ml-1572734374) | `src/ui/markdown.ml:1040` | 3 | 1 | 1 | 0 | 0 | 36 | 78.56 |
| [`ui.markdown.write_editor`](File-src-ui-markdown-ml-707379131.md#function-function-ui-markdown-write-editor-function-write-editor-st-markdown-preserve-view-src-ui-markdown-ml-620052725) | `src/ui/markdown.ml:1060` | 3 | 1 | 1 | 0 | 0 | 69.19 | 76.57 |
| [`ui.output._paint`](File-src-ui-output-ml-1498279203.md#function-function-ui-output-paint-function-paint-st-control-first-finish-src-ui-output-ml-1063166318) | `src/ui/output.ml:30` | 29 | 23 | 8 | 16 | 4 | 1271.6 | 45.29 |
| [`ui.output.render`](File-src-ui-output-ml-1498279203.md#function-function-ui-output-render-function-render-st-control-text-previous-preserve-false-src-ui-output-ml-954888104) | `src/ui/output.ml:61` | 23 | 19 | 6 | 7 | 2 | 1299.7 | 47.69 |
| [`ui.output.severity`](File-src-ui-output-ml-1498279203.md#function-function-ui-output-severity-function-severity-row-src-ui-output-ml-1353963855) | `src/ui/output.ml:14` | 14 | 16 | 13 | 14 | 2 | 979.47 | 52.31 |
| [`ui.preferences._store`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-store-function-store-st-src-ui-preferences-ml-1242157886) | `src/ui/preferences.ml:122` | 10 | 8 | 3 | 3 | 2 | 325.6 | 60.19 |
| [`ui.preferences.configure`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-configure-function-configure-st-src-ui-preferences-ml-129243070) | `src/ui/preferences.ml:143` | 39 | 33 | 12 | 22 | 4 | 2490.17 | 39.9 |
| [`ui.preferences.drop`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-drop-function-drop-st-tree-x-y-src-ui-preferences-ml-523857291) | `src/ui/preferences.ml:236` | 28 | 27 | 12 | 17 | 2 | 1064.59 | 45.62 |
| [`ui.preferences.layout`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-layout-function-layout-src-ui-preferences-ml-68990011) | `src/ui/preferences.ml:115` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`ui.preferences.load`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-load-function-load-dir-src-ui-preferences-ml-679276564) | `src/ui/preferences.ml:84` | 29 | 27 | 19 | 24 | 3 | 1556.37 | 43.19 |
| [`ui.preferences.lookup`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-lookup-function-lookup-key-src-ui-preferences-ml-1532953444) | `src/ui/preferences.ml:185` | 12 | 8 | 5 | 10 | 4 | 304.31 | 58.4 |
| [`ui.preferences.relocate`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-relocate-function-relocate-st-dir-src-ui-preferences-ml-1154102835) | `src/ui/preferences.ml:43` | 13 | 12 | 2 | 1 | 1 | 278.63 | 58.31 |
| [`ui.preferences.restoreTree`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-restoretree-function-restoretree-st-src-ui-preferences-ml-298955202) | `src/ui/preferences.ml:59` | 22 | 24 | 10 | 11 | 2 | 1146 | 47.95 |
| [`ui.preferences.saveTree`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-savetree-function-savetree-st-src-ui-preferences-ml-286068790) | `src/ui/preferences.ml:27` | 14 | 13 | 8 | 8 | 2 | 621.48 | 54.36 |
| [`ui.preferences.shortcuts`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-shortcuts-function-shortcuts-st-ids-labels-src-ui-preferences-ml-9238207) | `src/ui/preferences.ml:202` | 28 | 27 | 10 | 13 | 3 | 1374.7 | 45.11 |
| [`ui.preferences.toggleMap`](File-src-ui-preferences-ml-1719793700.md#function-function-ui-preferences-togglemap-function-togglemap-st-src-ui-preferences-ml-2136729522) | `src/ui/preferences.ml:135` | 5 | 3 | 1 | 0 | 0 | 93.77 | 70.81 |
| [`ui.refactor.propose`](File-src-ui-refactor-ml-625155442.md#function-function-ui-refactor-propose-function-propose-st-mode-name-sel-src-ui-refactor-ml-1136075614) | `src/ui/refactor.ml:29` | 17 | 15 | 10 | 13 | 3 | 1275.11 | 50.07 |
| [`ui.refactor.show`](File-src-ui-refactor-ml-625155442.md#function-function-ui-refactor-show-function-show-st-mode-src-ui-refactor-ml-716757541) | `src/ui/refactor.ml:50` | 83 | 80 | 35 | 56 | 4 | 5421.51 | 27.28 |
| [`ui.terminal._display`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-display-function-display-st-text-src-ui-terminal-ml-1986852633) | `src/ui/terminal.ml:85` | 7 | 6 | 2 | 1 | 1 | 164.23 | 65.78 |
| [`ui.terminal.arrange`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-arrange-function-arrange-x-y-w-h-src-ui-terminal-ml-732757629) | `src/ui/terminal.ml:64` | 10 | 8 | 1 | 0 | 0 | 474.74 | 59.31 |
| [`ui.terminal.colors`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-colors-function-colors-st-ink-panel-src-ui-terminal-ml-739391596) | `src/ui/terminal.ml:185` | 7 | 6 | 2 | 1 | 1 | 233.83 | 64.71 |
| [`ui.terminal.create`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-create-function-create-hwnd-ui-code-src-ui-terminal-ml-230065869) | `src/ui/terminal.ml:34` | 11 | 9 | 1 | 0 | 0 | 426.9 | 58.73 |
| [`ui.terminal.field`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-field-function-field-hwnd-src-ui-terminal-ml-602645834) | `src/ui/terminal.ml:77` | 4 | 2 | 1 | 0 | 0 | 43.19 | 75.28 |
| [`ui.terminal.reset`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-reset-function-reset-st-src-ui-terminal-ml-199366644) | `src/ui/terminal.ml:108` | 8 | 6 | 1 | 0 | 0 | 173.92 | 64.48 |
| [`ui.terminal.running`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-running-function-running-src-ui-terminal-ml-383631647) | `src/ui/terminal.ml:101` | 4 | 2 | 1 | 0 | 0 | 102.19 | 72.66 |
| [`ui.terminal.show`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-show-function-show-active-src-ui-terminal-ml-638514483) | `src/ui/terminal.ml:48` | 10 | 8 | 3 | 2 | 1 | 227.55 | 61.28 |
| [`ui.terminal.shutdown`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-shutdown-function-shutdown-src-ui-terminal-ml-1855939069) | `src/ui/terminal.ml:94` | 5 | 4 | 2 | 1 | 1 | 110.36 | 70.18 |
| [`ui.terminal.submit`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-submit-function-submit-st-src-ui-terminal-ml-57743402) | `src/ui/terminal.ml:145` | 29 | 28 | 12 | 12 | 2 | 1519.83 | 44.21 |
| [`ui.terminal.tick`](File-src-ui-terminal-ml-503677160.md#function-function-ui-terminal-tick-function-tick-st-src-ui-terminal-ml-981597758) | `src/ui/terminal.ml:119` | 23 | 22 | 10 | 12 | 3 | 853.46 | 48.43 |
| [`ui.theme.border_color`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-border-color-function-border-color-st-src-ui-theme-ml-592528502) | `src/ui/theme.ml:63` | 4 | 3 | 2 | 1 | 1 | 159.91 | 71.17 |
| [`ui.theme.chrome_bg`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-chrome-bg-function-chrome-bg-st-src-ui-theme-ml-864302606) | `src/ui/theme.ml:56` | 4 | 3 | 2 | 1 | 1 | 159.91 | 71.17 |
| [`ui.theme.editor_bg`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-editor-bg-function-editor-bg-st-src-ui-theme-ml-317831456) | `src/ui/theme.ml:35` | 4 | 3 | 2 | 1 | 1 | 154.29 | 71.27 |
| [`ui.theme.editor_fg`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-editor-fg-function-editor-fg-st-src-ui-theme-ml-710347208) | `src/ui/theme.ml:70` | 4 | 3 | 2 | 1 | 1 | 159.91 | 71.17 |
| [`ui.theme.gutter_bg`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-gutter-bg-function-gutter-bg-st-src-ui-theme-ml-1218004248) | `src/ui/theme.ml:42` | 4 | 3 | 2 | 1 | 1 | 159.91 | 71.17 |
| [`ui.theme.is_dark`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-is-dark-function-is-dark-st-src-ui-theme-ml-413933728) | `src/ui/theme.ml:29` | 3 | 1 | 1 | 0 | 0 | 83.76 | 75.99 |
| [`ui.theme.muted_fg`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-muted-fg-function-muted-fg-st-src-ui-theme-ml-1028002086) | `src/ui/theme.ml:77` | 4 | 3 | 2 | 1 | 1 | 159.91 | 71.17 |
| [`ui.theme.panel_bg`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-panel-bg-function-panel-bg-st-src-ui-theme-ml-909918194) | `src/ui/theme.ml:49` | 4 | 3 | 2 | 1 | 1 | 159.91 | 71.17 |
| [`ui.theme.syntax_color`](File-src-ui-theme-ml-499196665.md#function-function-ui-theme-syntax-color-function-syntax-color-st-kind-src-ui-theme-ml-1973974280) | `src/ui/theme.ml:85` | 16 | 23 | 12 | 16 | 2 | 1195.93 | 50.57 |
| [`ui.toolbar._image`](File-src-ui-toolbar-ml-132779991.md#function-function-ui-toolbar-image-function-image-button-font-icons-label-code-color-src-ui-toolbar-ml-461199110) | `src/ui/toolbar.ml:32` | 26 | 23 | 2 | 1 | 1 | 1511.1 | 46.6 |
| [`ui.toolbar.create`](File-src-ui-toolbar-ml-132779991.md#function-function-ui-toolbar-create-function-create-hwnd-font-commands-src-ui-toolbar-ml-530779287) | `src/ui/toolbar.ml:76` | 19 | 19 | 6 | 8 | 2 | 1536.38 | 48.99 |
| [`ui.toolbar.dispose`](File-src-ui-toolbar-ml-132779991.md#function-function-ui-toolbar-dispose-function-dispose-src-ui-toolbar-ml-1307398421) | `src/ui/toolbar.ml:62` | 7 | 4 | 2 | 1 | 1 | 102.19 | 67.23 |
| [`ui.toolbar.update`](File-src-ui-toolbar-ml-132779991.md#function-function-ui-toolbar-update-function-update-st-src-ui-toolbar-ml-1738057318) | `src/ui/toolbar.ml:111` | 14 | 12 | 3 | 2 | 1 | 646.26 | 54.92 |
| [`ui.workspace._actions`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-actions-function-actions-chrome-width-src-ui-workspace-ml-1362932189) | `src/ui/workspace.ml:115` | 23 | 19 | 8 | 12 | 3 | 1306.65 | 47.4 |
| [`ui.workspace._dragged`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-dragged-function-dragged-st-src-ui-workspace-ml-1397718490) | `src/ui/workspace.ml:318` | 27 | 29 | 16 | 21 | 4 | 1289.07 | 44.85 |
| [`ui.workspace.applyColors`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-applycolors-function-applycolors-st-dark-src-ui-workspace-ml-1277260674) | `src/ui/workspace.ml:63` | 21 | 16 | 4 | 3 | 1 | 771.49 | 50.4 |
| [`ui.workspace.arrange`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-arrange-function-arrange-st-markdown-src-ui-workspace-ml-335205873) | `src/ui/workspace.ml:144` | 90 | 86 | 18 | 17 | 1 | 8240.89 | 27.53 |
| [`ui.workspace.create`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-create-function-create-hwnd-font-commands-git-refactor-debugpopup-src-ui-workspace-ml-1151406708) | `src/ui/workspace.ml:50` | 9 | 7 | 1 | 0 | 0 | 912.07 | 58.32 |
| [`ui.workspace.inTree`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-intree-function-intree-st-x-y-src-ui-workspace-ml-589785915) | `src/ui/workspace.ml:243` | 4 | 2 | 1 | 0 | 0 | 220.08 | 70.33 |
| [`ui.workspace.mapLine`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-mapline-function-mapline-st-y-src-ui-workspace-ml-28226877) | `src/ui/workspace.ml:302` | 4 | 2 | 1 | 0 | 0 | 129.66 | 71.94 |
| [`ui.workspace.panelSelection`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-panelselection-function-panelselection-st-src-ui-workspace-ml-332935170) | `src/ui/workspace.ml:96` | 15 | 9 | 4 | 4 | 2 | 474.06 | 55.07 |
| [`ui.workspace.redocked`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-redocked-function-redocked-src-ui-workspace-ml-1013040535) | `src/ui/workspace.ml:311` | 4 | 2 | 1 | 0 | 0 | 30 | 76.39 |
| [`ui.workspace.updateMap`](File-src-ui-workspace-ml-497727125.md#function-function-ui-workspace-updatemap-function-updatemap-st-first-src-ui-workspace-ml-1207401188) | `src/ui/workspace.ml:258` | 40 | 46 | 15 | 18 | 2 | 2275.33 | 39.53 |

## Code duplication

A clone group is an exact sequence of 6 normalized, contiguous code lines found more than once. Comments and formatting whitespace are ignored. Duplicated-line totals count overlapping windows only once.

Found 213 clone group(s). At most 200 groups are shown.

<details>
<summary>Clone 1 — 3 occurrences</summary>

    function _write_u32 ( buf , off , value )
    v = value & 0xFFFFFFFF
    buf [ off ] = v & 255
    buf [ off + 1 ] = ( v >> 8 ) & 255
    buf [ off + 2 ] = ( v >> 16 ) & 255
    buf [ off + 3 ] = ( v >> 24 ) & 255

- [`src/ai/provider.ml:189`](File-src-ai-provider-ml-178084207.md)
- [`src/build/build_service.ml:221`](File-src-build-build-service-ml-412506232.md)
- [`src/platform/win32.ml:942`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 2 — 3 occurrences</summary>

    v = value & 0xFFFFFFFF
    buf [ off ] = v & 255
    buf [ off + 1 ] = ( v >> 8 ) & 255
    buf [ off + 2 ] = ( v >> 16 ) & 255
    buf [ off + 3 ] = ( v >> 24 ) & 255
    end function

- [`src/ai/provider.ml:190`](File-src-ai-provider-ml-178084207.md)
- [`src/build/build_service.ml:222`](File-src-build-build-service-ml-412506232.md)
- [`src/platform/win32.ml:943`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 3 — 2 occurrences</summary>

    function _last_index_of ( text , ch , before )
    if typeof ( text ) != "string" then return - 1 end if
    i = before
    if i >= len ( text ) then i = len ( text ) - 1 end if
    while i >= 0
    if text [ i ] == ch then return i end if

- [`src/ai/provider.ml:208`](File-src-ai-provider-ml-178084207.md)
- [`src/build/build_service.ml:422`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 4 — 2 occurrences</summary>

    if typeof ( text ) != "string" then return - 1 end if
    i = before
    if i >= len ( text ) then i = len ( text ) - 1 end if
    while i >= 0
    if text [ i ] == ch then return i end if
    i = i - 1

- [`src/ai/provider.ml:209`](File-src-ai-provider-ml-178084207.md)
- [`src/build/build_service.ml:423`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 5 — 2 occurrences</summary>

    i = before
    if i >= len ( text ) then i = len ( text ) - 1 end if
    while i >= 0
    if text [ i ] == ch then return i end if
    i = i - 1
    end while

- [`src/ai/provider.ml:210`](File-src-ai-provider-ml-178084207.md)
- [`src/build/build_service.ml:424`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 6 — 2 occurrences</summary>

    if i >= len ( text ) then i = len ( text ) - 1 end if
    while i >= 0
    if text [ i ] == ch then return i end if
    i = i - 1
    end while
    return - 1

- [`src/ai/provider.ml:211`](File-src-ai-provider-ml-178084207.md)
- [`src/build/build_service.ml:425`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 7 — 2 occurrences</summary>

    while i >= 0
    if text [ i ] == ch then return i end if
    i = i - 1
    end while
    return - 1
    end function

- [`src/ai/provider.ml:212`](File-src-ai-provider-ml-178084207.md)
- [`src/build/build_service.ml:426`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 8 — 3 occurrences</summary>

    if typeof ( text ) != "string" or typeof ( field ) != "string" or field == "" then return "" end if
    marker = "\"" + field + "\""
    pos = s . indexOf ( text , marker , 0 )
    while pos >= 0
    colon = s . indexOf ( text , ":" , pos + len ( marker ) )
    if colon < 0 then return "" end if

- [`src/ai/provider.ml:679`](File-src-ai-provider-ml-178084207.md)
- [`src/ai/provider.ml:696`](File-src-ai-provider-ml-178084207.md)
- [`src/ai/provider.ml:717`](File-src-ai-provider-ml-178084207.md)

</details>

<details>
<summary>Clone 9 — 3 occurrences</summary>

    marker = "\"" + field + "\""
    pos = s . indexOf ( text , marker , 0 )
    while pos >= 0
    colon = s . indexOf ( text , ":" , pos + len ( marker ) )
    if colon < 0 then return "" end if
    i = _skip_json_ws ( text , colon + 1 )

- [`src/ai/provider.ml:680`](File-src-ai-provider-ml-178084207.md)
- [`src/ai/provider.ml:697`](File-src-ai-provider-ml-178084207.md)
- [`src/ai/provider.ml:718`](File-src-ai-provider-ml-178084207.md)

</details>

<details>
<summary>Clone 10 — 2 occurrences</summary>

    if close > i then return s . substr ( text , i , close - i + 1 ) end if
    return ""
    end if
    pos = s . indexOf ( text , marker , pos + len ( marker ) )
    end while
    return ""

- [`src/ai/provider.ml:705`](File-src-ai-provider-ml-178084207.md)
- [`src/ai/provider.ml:726`](File-src-ai-provider-ml-178084207.md)

</details>

<details>
<summary>Clone 11 — 2 occurrences</summary>

    return ""
    end if
    pos = s . indexOf ( text , marker , pos + len ( marker ) )
    end while
    return ""
    end function

- [`src/ai/provider.ml:706`](File-src-ai-provider-ml-178084207.md)
- [`src/ai/provider.ml:727`](File-src-ai-provider-ml-178084207.md)

</details>

<details>
<summary>Clone 12 — 5 occurrences</summary>

    si = bytes ( 104 , 0 )
    _write_u32 ( si , 0 , 104 )
    _write_u32 ( si , 60 , STARTF_USESHOWWINDOW | STARTF_USESTDHANDLES )
    _write_u16 ( si , 64 , SW_HIDE )
    _write_ptr ( si , 88 , log_handle )
    _write_ptr ( si , 96 , log_handle )

- [`src/build/build_service.ml:1030`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:1087`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:1154`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:769`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:816`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 13 — 2 occurrences</summary>

    pi = bytes ( 24 , 0 )
    ok = CreateProcessW ( void , cmd , void , void , true , CREATE_NO_WINDOW | 4 , void , root , si , pi )
    CloseHandle ( log_handle )
    if ok == false then
    return _failed_job ( log_path , cmd , compiler , "Test build start failed: CreateProcessW failed.\r\nCommand: " + cmd )
    end if

- [`src/build/build_service.ml:1037`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:1094`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 14 — 2 occurrences</summary>

    function _write_ptr ( buf , off , value )
    low = value & 0xFFFFFFFF
    high = 0
    if value < 0 then
    high = 0xFFFFFFFF
    else

- [`src/build/build_service.ml:233`](File-src-build-build-service-ml-412506232.md)
- [`src/platform/win32.ml:954`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 15 — 2 occurrences</summary>

    low = value & 0xFFFFFFFF
    high = 0
    if value < 0 then
    high = 0xFFFFFFFF
    else
    high = ( value >> 32 ) & 0xFFFFFFFF

- [`src/build/build_service.ml:234`](File-src-build-build-service-ml-412506232.md)
- [`src/platform/win32.ml:955`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 16 — 2 occurrences</summary>

    high = 0
    if value < 0 then
    high = 0xFFFFFFFF
    else
    high = ( value >> 32 ) & 0xFFFFFFFF
    end if

- [`src/build/build_service.ml:235`](File-src-build-build-service-ml-412506232.md)
- [`src/platform/win32.ml:956`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 17 — 2 occurrences</summary>

    if value < 0 then
    high = 0xFFFFFFFF
    else
    high = ( value >> 32 ) & 0xFFFFFFFF
    end if
    _write_u32 ( buf , off , low )

- [`src/build/build_service.ml:236`](File-src-build-build-service-ml-412506232.md)
- [`src/platform/win32.ml:957`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 18 — 2 occurrences</summary>

    high = 0xFFFFFFFF
    else
    high = ( value >> 32 ) & 0xFFFFFFFF
    end if
    _write_u32 ( buf , off , low )
    _write_u32 ( buf , off + 4 , high )

- [`src/build/build_service.ml:237`](File-src-build-build-service-ml-412506232.md)
- [`src/platform/win32.ml:958`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 19 — 2 occurrences</summary>

    else
    high = ( value >> 32 ) & 0xFFFFFFFF
    end if
    _write_u32 ( buf , off , low )
    _write_u32 ( buf , off + 4 , high )
    end function

- [`src/build/build_service.ml:238`](File-src-build-build-service-ml-412506232.md)
- [`src/platform/win32.ml:959`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 20 — 2 occurrences</summary>

    if typeof ( path ) != "string" then return "." end if
    i = len ( path ) - 1
    while i >= 0
    ch = path [ i ]
    if ch == "\\" or ch == "/" then
    if i <= 0 then return "." end if

- [`src/build/build_service.ml:333`](File-src-build-build-service-ml-412506232.md)
- [`src/project/project.ml:96`](File-src-project-project-ml-1533851532.md)

</details>

<details>
<summary>Clone 21 — 2 occurrences</summary>

    i = len ( path ) - 1
    while i >= 0
    ch = path [ i ]
    if ch == "\\" or ch == "/" then
    if i <= 0 then return "." end if
    return s . substr ( path , 0 , i )

- [`src/build/build_service.ml:334`](File-src-build-build-service-ml-412506232.md)
- [`src/project/project.ml:97`](File-src-project-project-ml-1533851532.md)

</details>

<details>
<summary>Clone 22 — 2 occurrences</summary>

    while i >= 0
    ch = path [ i ]
    if ch == "\\" or ch == "/" then
    if i <= 0 then return "." end if
    return s . substr ( path , 0 , i )
    end if

- [`src/build/build_service.ml:335`](File-src-build-build-service-ml-412506232.md)
- [`src/project/project.ml:98`](File-src-project-project-ml-1533851532.md)

</details>

<details>
<summary>Clone 23 — 2 occurrences</summary>

    ch = path [ i ]
    if ch == "\\" or ch == "/" then
    if i <= 0 then return "." end if
    return s . substr ( path , 0 , i )
    end if
    i = i - 1

- [`src/build/build_service.ml:336`](File-src-build-build-service-ml-412506232.md)
- [`src/project/project.ml:99`](File-src-project-project-ml-1533851532.md)

</details>

<details>
<summary>Clone 24 — 2 occurrences</summary>

    if ch == "\\" or ch == "/" then
    if i <= 0 then return "." end if
    return s . substr ( path , 0 , i )
    end if
    i = i - 1
    end while

- [`src/build/build_service.ml:337`](File-src-build-build-service-ml-412506232.md)
- [`src/project/project.ml:100`](File-src-project-project-ml-1533851532.md)

</details>

<details>
<summary>Clone 25 — 2 occurrences</summary>

    if i <= 0 then return "." end if
    return s . substr ( path , 0 , i )
    end if
    i = i - 1
    end while
    return "."

- [`src/build/build_service.ml:338`](File-src-build-build-service-ml-412506232.md)
- [`src/project/project.ml:101`](File-src-project-project-ml-1533851532.md)

</details>

<details>
<summary>Clone 26 — 2 occurrences</summary>

    return s . substr ( path , 0 , i )
    end if
    i = i - 1
    end while
    return "."
    end function

- [`src/build/build_service.ml:339`](File-src-build-build-service-ml-412506232.md)
- [`src/project/project.ml:102`](File-src-project-project-ml-1533851532.md)

</details>

<details>
<summary>Clone 27 — 3 occurrences</summary>

    function _is_abs ( path )
    if typeof ( path ) != "string" then return false end if
    if len ( path ) > 2 and path [ 1 ] == ":" then return true end if
    if s . startsWith ( path , "\\" ) or s . startsWith ( path , "/" ) then return true end if
    return false
    end function

- [`src/build/build_service.ml:348`](File-src-build-build-service-ml-412506232.md)
- [`src/lang/index.ml:71`](File-src-lang-index-ml-680000828.md)
- [`src/main.ml:803`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 28 — 2 occurrences</summary>

    compiler = default_compiler ( project )
    if typeof ( compiler_override ) == "string" and compiler_override != "" then
    compiler = _resolve ( root , compiler_override )
    end if
    keep_going = _bool_value ( keep_going , true )
    max_errors = _int_value ( max_errors , 20 )

- [`src/build/build_service.ml:699`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:903`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 29 — 2 occurrences</summary>

    if typeof ( compiler_override ) == "string" and compiler_override != "" then
    compiler = _resolve ( root , compiler_override )
    end if
    keep_going = _bool_value ( keep_going , true )
    max_errors = _int_value ( max_errors , 20 )
    if max_errors < 1 then max_errors = 1 end if

- [`src/build/build_service.ml:700`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:904`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 30 — 2 occurrences</summary>

    if len ( imports ) > 0 then
    for i = 0 to len ( imports ) - 1
    inc = imports [ i ]
    inc_path = _resolve ( root , inc )
    cmd = cmd + " -I " + _q ( inc_path )
    end for

- [`src/build/build_service.ml:718`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:922`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 31 — 2 occurrences</summary>

    for i = 0 to len ( imports ) - 1
    inc = imports [ i ]
    inc_path = _resolve ( root , inc )
    cmd = cmd + " -I " + _q ( inc_path )
    end for
    end if

- [`src/build/build_service.ml:719`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:923`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 32 — 2 occurrences</summary>

    inc = imports [ i ]
    inc_path = _resolve ( root , inc )
    cmd = cmd + " -I " + _q ( inc_path )
    end for
    end if
    if extra_args != "" then cmd = cmd + " " + extra_args end if

- [`src/build/build_service.ml:720`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:924`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 33 — 2 occurrences</summary>

    inc_path = _resolve ( root , inc )
    cmd = cmd + " -I " + _q ( inc_path )
    end for
    end if
    if extra_args != "" then cmd = cmd + " " + extra_args end if
    return [ root , compiler , input_path , output_path , log_path , cmd ]

- [`src/build/build_service.ml:721`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:925`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 34 — 2 occurrences</summary>

    cmd = cmd + " -I " + _q ( inc_path )
    end for
    end if
    if extra_args != "" then cmd = cmd + " " + extra_args end if
    return [ root , compiler , input_path , output_path , log_path , cmd ]
    end function

- [`src/build/build_service.ml:722`](File-src-build-build-service-ml-412506232.md)
- [`src/build/build_service.ml:926`](File-src-build-build-service-ml-412506232.md)

</details>

<details>
<summary>Clone 35 — 2 occurrences</summary>

    while true
    event = trace . wait ( target , state )
    if event == "stop" then return 1 end if
    if event == "exit" then
    while session . drain ( target . job )
    end while

- [`src/debug/native.ml:124`](File-src-debug-native-ml-1120378396.md)
- [`src/debug/snapshots.ml:47`](File-src-debug-snapshots-ml-1357334614.md)

</details>

<details>
<summary>Clone 36 — 2 occurrences</summary>

    event = trace . wait ( target , state )
    if event == "stop" then return 1 end if
    if event == "exit" then
    while session . drain ( target . job )
    end while
    return target . job . code

- [`src/debug/native.ml:125`](File-src-debug-native-ml-1120378396.md)
- [`src/debug/snapshots.ml:48`](File-src-debug-snapshots-ml-1357334614.md)

</details>

<details>
<summary>Clone 37 — 2 occurrences</summary>

    if event == "stop" then return 1 end if
    if event == "exit" then
    while session . drain ( target . job )
    end while
    return target . job . code
    end if

- [`src/debug/native.ml:126`](File-src-debug-native-ml-1120378396.md)
- [`src/debug/snapshots.ml:49`](File-src-debug-snapshots-ml-1357334614.md)

</details>

<details>
<summary>Clone 38 — 2 occurrences</summary>

    i = i + 1
    end while
    buf . lines = result_lines
    buf . dirty = true
    return buf
    end function

- [`src/editor/buffer.ml:174`](File-src-editor-buffer-ml-1966067569.md)
- [`src/editor/buffer.ml:195`](File-src-editor-buffer-ml-1966067569.md)

</details>

<details>
<summary>Clone 39 — 2 occurrences</summary>

    if stack is void then break end if
    pc = stack [ 0 ]
    at = stack [ 1 ]
    captures = stack [ 2 ]
    stack = stack [ 3 ]
    continue

- [`src/editor/pattern.ml:315`](File-src-editor-pattern-ml-301134793.md)
- [`src/editor/pattern.ml:377`](File-src-editor-pattern-ml-301134793.md)

</details>

<details>
<summary>Clone 40 — 2 occurrences</summary>

    pc = stack [ 0 ]
    at = stack [ 1 ]
    captures = stack [ 2 ]
    stack = stack [ 3 ]
    continue
    end if

- [`src/editor/pattern.ml:316`](File-src-editor-pattern-ml-301134793.md)
- [`src/editor/pattern.ml:378`](File-src-editor-pattern-ml-301134793.md)

</details>

<details>
<summary>Clone 41 — 3 occurrences</summary>

    import "index.ml" as idx
    import "objects.ml" as objects
    import "repository.ml" as repository
    import "status.ml" as status
    import "timeline.ml" as timeline
    import "transaction.ml" as tx

- [`src/git/checkout.ml:11`](File-src-git-checkout-ml-1473956678.md)
- [`src/git/integrate.ml:14`](File-src-git-integrate-ml-1573956501.md)
- [`src/git/workbench.ml:12`](File-src-git-workbench-ml-375011347.md)

</details>

<details>
<summary>Clone 42 — 2 occurrences</summary>

    end for
    sa = bytes ( 24 , 0 )
    by . writeU32LE ( sa , 0 , 24 )
    by . writeU32LE ( sa , 16 , 1 )
    a = bytes ( 8 , 0 )
    b = bytes ( 8 , 0 )

- [`src/git/remote_ssh_pipe.ml:69`](File-src-git-remote-ssh-pipe-ml-1895203288.md)
- [`src/platform/child.ml:143`](File-src-platform-child-ml-513694659.md)

</details>

<details>
<summary>Clone 43 — 2 occurrences</summary>

    sa = bytes ( 24 , 0 )
    by . writeU32LE ( sa , 0 , 24 )
    by . writeU32LE ( sa , 16 , 1 )
    a = bytes ( 8 , 0 )
    b = bytes ( 8 , 0 )
    c = bytes ( 8 , 0 )

- [`src/git/remote_ssh_pipe.ml:70`](File-src-git-remote-ssh-pipe-ml-1895203288.md)
- [`src/platform/child.ml:144`](File-src-platform-child-ml-513694659.md)

</details>

<details>
<summary>Clone 44 — 2 occurrences</summary>

    by . writeU32LE ( sa , 0 , 24 )
    by . writeU32LE ( sa , 16 , 1 )
    a = bytes ( 8 , 0 )
    b = bytes ( 8 , 0 )
    c = bytes ( 8 , 0 )
    d = bytes ( 8 , 0 )

- [`src/git/remote_ssh_pipe.ml:71`](File-src-git-remote-ssh-pipe-ml-1895203288.md)
- [`src/platform/child.ml:145`](File-src-platform-child-ml-513694659.md)

</details>

<details>
<summary>Clone 45 — 2 occurrences</summary>

    function _strip_line_comment ( line )
    if typeof ( line ) != "string" then return "" end if
    pos = s . indexOf ( line , "//" , 0 )
    if pos < 0 then return line end if
    return s . substr ( line , 0 , pos )
    end function

- [`src/lang/index.ml:116`](File-src-lang-index-ml-680000828.md)
- [`src/lang/service.ml:277`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 46 — 2 occurrences</summary>

    file_count = 0
    symbol_count = 0
    import_count = 0
    unresolved_count = 0
    if typeof ( idx . files ) == "array" then file_count = len ( idx . files ) end if
    if typeof ( idx . symbols ) == "array" then symbol_count = len ( idx . symbols ) end if

- [`src/lang/index.ml:274`](File-src-lang-index-ml-680000828.md)
- [`src/lang/service.ml:864`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 47 — 2 occurrences</summary>

    symbol_count = 0
    import_count = 0
    unresolved_count = 0
    if typeof ( idx . files ) == "array" then file_count = len ( idx . files ) end if
    if typeof ( idx . symbols ) == "array" then symbol_count = len ( idx . symbols ) end if
    if typeof ( idx . imports ) == "array" then import_count = len ( idx . imports ) end if

- [`src/lang/index.ml:275`](File-src-lang-index-ml-680000828.md)
- [`src/lang/service.ml:865`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 48 — 2 occurrences</summary>

    import_count = 0
    unresolved_count = 0
    if typeof ( idx . files ) == "array" then file_count = len ( idx . files ) end if
    if typeof ( idx . symbols ) == "array" then symbol_count = len ( idx . symbols ) end if
    if typeof ( idx . imports ) == "array" then import_count = len ( idx . imports ) end if
    if typeof ( idx . unresolved_imports ) == "array" then unresolved_count = len ( idx . unresolved_imports ) end if

- [`src/lang/index.ml:276`](File-src-lang-index-ml-680000828.md)
- [`src/lang/service.ml:866`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 49 — 2 occurrences</summary>

    for fi = 0 to len ( idx . files ) - 1
    file_info = idx . files [ fi ]
    if typeof ( file_info ) != "struct" then continue end if
    text = _source_text ( snapshot , file_info . path )
    if typeof ( text ) != "string" then continue end if
    lines = s . split ( s . replaceAll ( text , "\r\n" , "\n" ) , "\n" )

- [`src/lang/service.ml:1162`](File-src-lang-service-ml-621944297.md)
- [`src/lang/service.ml:928`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 50 — 2 occurrences</summary>

    file_info = idx . files [ fi ]
    if typeof ( file_info ) != "struct" then continue end if
    text = _source_text ( snapshot , file_info . path )
    if typeof ( text ) != "string" then continue end if
    lines = s . split ( s . replaceAll ( text , "\r\n" , "\n" ) , "\n" )
    if typeof ( lines ) != "array" then continue end if

- [`src/lang/service.ml:1163`](File-src-lang-service-ml-621944297.md)
- [`src/lang/service.ml:929`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 51 — 2 occurrences</summary>

    if typeof ( file_info ) != "struct" then continue end if
    text = _source_text ( snapshot , file_info . path )
    if typeof ( text ) != "string" then continue end if
    lines = s . split ( s . replaceAll ( text , "\r\n" , "\n" ) , "\n" )
    if typeof ( lines ) != "array" then continue end if
    for li = 0 to len ( lines ) - 1

- [`src/lang/service.ml:1164`](File-src-lang-service-ml-621944297.md)
- [`src/lang/service.ml:930`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 52 — 2 occurrences</summary>

    text = _source_text ( snapshot , file_info . path )
    if typeof ( text ) != "string" then continue end if
    lines = s . split ( s . replaceAll ( text , "\r\n" , "\n" ) , "\n" )
    if typeof ( lines ) != "array" then continue end if
    for li = 0 to len ( lines ) - 1
    raw = lines [ li ]

- [`src/lang/service.ml:1165`](File-src-lang-service-ml-621944297.md)
- [`src/lang/service.ml:931`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 53 — 2 occurrences</summary>

    function _is_word_char ( ch )
    if typeof ( ch ) != "string" or ch == "" then return false end if
    if ch == "_" or ch == "." then return true end if
    b = bytes ( ch )
    if len ( b ) <= 0 then return false end if
    c = b [ 0 ]

- [`src/lang/service.ml:233`](File-src-lang-service-ml-621944297.md)
- [`src/main.ml:5631`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 54 — 2 occurrences</summary>

    if typeof ( ch ) != "string" or ch == "" then return false end if
    if ch == "_" or ch == "." then return true end if
    b = bytes ( ch )
    if len ( b ) <= 0 then return false end if
    c = b [ 0 ]
    return ( c >= 65 and c <= 90 ) or ( c >= 97 and c <= 122 ) or ( c >= 48 and c <= 57 )

- [`src/lang/service.ml:234`](File-src-lang-service-ml-621944297.md)
- [`src/main.ml:5632`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 55 — 2 occurrences</summary>

    if ch == "_" or ch == "." then return true end if
    b = bytes ( ch )
    if len ( b ) <= 0 then return false end if
    c = b [ 0 ]
    return ( c >= 65 and c <= 90 ) or ( c >= 97 and c <= 122 ) or ( c >= 48 and c <= 57 )
    end function

- [`src/lang/service.ml:235`](File-src-lang-service-ml-621944297.md)
- [`src/main.ml:5633`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 56 — 2 occurrences</summary>

    i = start
    while i < len ( text ) and ( text [ i ] == " " or text [ i ] == "\t" )
    i = i + 1
    end while
    begin = i
    while i < len ( text ) and _is_word_char ( text [ i ] )

- [`src/lang/service.ml:290`](File-src-lang-service-ml-621944297.md)
- [`src/lang/symbols.ml:70`](File-src-lang-symbols-ml-2023047483.md)

</details>

<details>
<summary>Clone 57 — 2 occurrences</summary>

    while i < len ( text ) and ( text [ i ] == " " or text [ i ] == "\t" )
    i = i + 1
    end while
    begin = i
    while i < len ( text ) and _is_word_char ( text [ i ] )
    i = i + 1

- [`src/lang/service.ml:291`](File-src-lang-service-ml-621944297.md)
- [`src/lang/symbols.ml:71`](File-src-lang-symbols-ml-2023047483.md)

</details>

<details>
<summary>Clone 58 — 2 occurrences</summary>

    i = i + 1
    end while
    begin = i
    while i < len ( text ) and _is_word_char ( text [ i ] )
    i = i + 1
    end while

- [`src/lang/service.ml:292`](File-src-lang-service-ml-621944297.md)
- [`src/lang/symbols.ml:72`](File-src-lang-symbols-ml-2023047483.md)

</details>

<details>
<summary>Clone 59 — 2 occurrences</summary>

    end while
    begin = i
    while i < len ( text ) and _is_word_char ( text [ i ] )
    i = i + 1
    end while
    if i <= begin then return "" end if

- [`src/lang/service.ml:293`](File-src-lang-service-ml-621944297.md)
- [`src/lang/symbols.ml:73`](File-src-lang-symbols-ml-2023047483.md)

</details>

<details>
<summary>Clone 60 — 2 occurrences</summary>

    begin = i
    while i < len ( text ) and _is_word_char ( text [ i ] )
    i = i + 1
    end while
    if i <= begin then return "" end if
    return s . substr ( text , begin , i - begin )

- [`src/lang/service.ml:294`](File-src-lang-service-ml-621944297.md)
- [`src/lang/symbols.ml:74`](File-src-lang-symbols-ml-2023047483.md)

</details>

<details>
<summary>Clone 61 — 2 occurrences</summary>

    while i < len ( text ) and _is_word_char ( text [ i ] )
    i = i + 1
    end while
    if i <= begin then return "" end if
    return s . substr ( text , begin , i - begin )
    end function

- [`src/lang/service.ml:295`](File-src-lang-service-ml-621944297.md)
- [`src/lang/symbols.ml:75`](File-src-lang-symbols-ml-2023047483.md)

</details>

<details>
<summary>Clone 62 — 2 occurrences</summary>

    if typeof ( haystack ) != "string" or typeof ( needle ) != "string" then return false end if
    if needle == "" then return true end if
    pos = 0
    for i = 0 to len ( haystack ) - 1
    if haystack [ i ] == needle [ pos ] then
    pos = pos + 1

- [`src/lang/service.ml:440`](File-src-lang-service-ml-621944297.md)
- [`src/ui/commands.ml:67`](File-src-ui-commands-ml-847810634.md)

</details>

<details>
<summary>Clone 63 — 2 occurrences</summary>

    if needle == "" then return true end if
    pos = 0
    for i = 0 to len ( haystack ) - 1
    if haystack [ i ] == needle [ pos ] then
    pos = pos + 1
    if pos >= len ( needle ) then return true end if

- [`src/lang/service.ml:441`](File-src-lang-service-ml-621944297.md)
- [`src/ui/commands.ml:68`](File-src-ui-commands-ml-847810634.md)

</details>

<details>
<summary>Clone 64 — 2 occurrences</summary>

    pos = 0
    for i = 0 to len ( haystack ) - 1
    if haystack [ i ] == needle [ pos ] then
    pos = pos + 1
    if pos >= len ( needle ) then return true end if
    end if

- [`src/lang/service.ml:442`](File-src-lang-service-ml-621944297.md)
- [`src/ui/commands.ml:69`](File-src-ui-commands-ml-847810634.md)

</details>

<details>
<summary>Clone 65 — 2 occurrences</summary>

    for i = 0 to len ( haystack ) - 1
    if haystack [ i ] == needle [ pos ] then
    pos = pos + 1
    if pos >= len ( needle ) then return true end if
    end if
    end for

- [`src/lang/service.ml:443`](File-src-lang-service-ml-621944297.md)
- [`src/ui/commands.ml:70`](File-src-ui-commands-ml-847810634.md)

</details>

<details>
<summary>Clone 66 — 2 occurrences</summary>

    if haystack [ i ] == needle [ pos ] then
    pos = pos + 1
    if pos >= len ( needle ) then return true end if
    end if
    end for
    return false

- [`src/lang/service.ml:444`](File-src-lang-service-ml-621944297.md)
- [`src/ui/commands.ml:71`](File-src-ui-commands-ml-847810634.md)

</details>

<details>
<summary>Clone 67 — 2 occurrences</summary>

    pos = pos + 1
    if pos >= len ( needle ) then return true end if
    end if
    end for
    return false
    end function

- [`src/lang/service.ml:445`](File-src-lang-service-ml-621944297.md)
- [`src/ui/commands.ml:72`](File-src-ui-commands-ml-847810634.md)

</details>

<details>
<summary>Clone 68 — 2 occurrences</summary>

    items = items + [ SymbolItem ( sym . name , sym . kind , sym . file , sym . line ) ]
    if len ( items ) >= limit then return items end if
    end for
    for si = 0 to len ( idx . symbols ) - 1
    sym = idx . symbols [ si ]
    if typeof ( sym ) != "struct" then continue end if

- [`src/lang/service.ml:670`](File-src-lang-service-ml-621944297.md)
- [`src/lang/service.ml:677`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 69 — 2 occurrences</summary>

    items = items + [ FileItem ( file_info . path , rel , file_info . line_count ) ]
    if len ( items ) >= limit then return items end if
    end for
    for fi = 0 to len ( idx . files ) - 1
    file_info = idx . files [ fi ]
    if typeof ( file_info ) != "struct" then continue end if

- [`src/lang/service.ml:733`](File-src-lang-service-ml-621944297.md)
- [`src/lang/service.ml:741`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 70 — 2 occurrences</summary>

    if len ( items ) >= limit then return items end if
    end for
    for fi = 0 to len ( idx . files ) - 1
    file_info = idx . files [ fi ]
    if typeof ( file_info ) != "struct" then continue end if
    rel = file_info . relative_path

- [`src/lang/service.ml:734`](File-src-lang-service-ml-621944297.md)
- [`src/lang/service.ml:742`](File-src-lang-service-ml-621944297.md)

</details>

<details>
<summary>Clone 71 — 2 occurrences</summary>

    if len ( items ) <= 0 then return false end if
    for i = 0 to len ( items ) - 1
    if items [ i ] == value then return true end if
    end for
    return false
    end function

- [`src/lang/service.ml:788`](File-src-lang-service-ml-621944297.md)
- [`src/project/project.ml:162`](File-src-project-project-ml-1533851532.md)

</details>

<details>
<summary>Clone 72 — 2 occurrences</summary>

    function _normalize_editor_text ( text )
    if typeof ( text ) != "string" then return "" end if
    text = s . replaceAll ( text , "\r\n" , "\n" )
    text = s . replaceAll ( text , "\r" , "\n" )
    return text
    end function

- [`src/main.ml:1943`](File-src-main-ml-186468670.md)
- [`src/ui/markdown.ml:89`](File-src-ui-markdown-ml-707379131.md)

</details>

<details>
<summary>Clone 73 — 2 occurrences</summary>

    i = end_line + 1
    else
    i = i + 1
    end if
    visible = visible + 1
    end while

- [`src/main.ml:2069`](File-src-main-ml-186468670.md)
- [`src/main.ml:2093`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 74 — 2 occurrences</summary>

    st . open_files = st . open_files + [ path ]
    st . open_texts = st . open_texts + [ text ]
    st . open_saved_texts = st . open_saved_texts + [ text ]
    st . open_dirty = st . open_dirty + [ false ]
    st . open_undo = st . open_undo + [ [ ] ]
    st . open_redo = st . open_redo + [ [ ] ]

- [`src/main.ml:2986`](File-src-main-ml-186468670.md)
- [`src/main.ml:3063`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 75 — 2 occurrences</summary>

    st . open_texts = st . open_texts + [ text ]
    st . open_saved_texts = st . open_saved_texts + [ text ]
    st . open_dirty = st . open_dirty + [ false ]
    st . open_undo = st . open_undo + [ [ ] ]
    st . open_redo = st . open_redo + [ [ ] ]
    st . open_folds = st . open_folds + [ [ ] ]

- [`src/main.ml:2987`](File-src-main-ml-186468670.md)
- [`src/main.ml:3064`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 76 — 2 occurrences</summary>

    st . open_saved_texts = st . open_saved_texts + [ text ]
    st . open_dirty = st . open_dirty + [ false ]
    st . open_undo = st . open_undo + [ [ ] ]
    st . open_redo = st . open_redo + [ [ ] ]
    st . open_folds = st . open_folds + [ [ ] ]
    st . open_markdown_sources = st . open_markdown_sources + [ "" ]

- [`src/main.ml:2988`](File-src-main-ml-186468670.md)
- [`src/main.ml:3065`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 77 — 2 occurrences</summary>

    st . open_dirty = st . open_dirty + [ false ]
    st . open_undo = st . open_undo + [ [ ] ]
    st . open_redo = st . open_redo + [ [ ] ]
    st . open_folds = st . open_folds + [ [ ] ]
    st . open_markdown_sources = st . open_markdown_sources + [ "" ]
    st . open_markdown_docs = st . open_markdown_docs + [ markdown . empty_doc ( ) ]

- [`src/main.ml:2989`](File-src-main-ml-186468670.md)
- [`src/main.ml:3066`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 78 — 2 occurrences</summary>

    st . open_undo = st . open_undo + [ [ ] ]
    st . open_redo = st . open_redo + [ [ ] ]
    st . open_folds = st . open_folds + [ [ ] ]
    st . open_markdown_sources = st . open_markdown_sources + [ "" ]
    st . open_markdown_docs = st . open_markdown_docs + [ markdown . empty_doc ( ) ]
    st . open_markdown_views = st . open_markdown_views + [ 0 ]

- [`src/main.ml:2990`](File-src-main-ml-186468670.md)
- [`src/main.ml:3067`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 79 — 2 occurrences</summary>

    st . open_redo = st . open_redo + [ [ ] ]
    st . open_folds = st . open_folds + [ [ ] ]
    st . open_markdown_sources = st . open_markdown_sources + [ "" ]
    st . open_markdown_docs = st . open_markdown_docs + [ markdown . empty_doc ( ) ]
    st . open_markdown_views = st . open_markdown_views + [ 0 ]
    st . open_markdown_view_sources = st . open_markdown_view_sources + [ "" ]

- [`src/main.ml:2991`](File-src-main-ml-186468670.md)
- [`src/main.ml:3068`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 80 — 2 occurrences</summary>

    st . open_folds = st . open_folds + [ [ ] ]
    st . open_markdown_sources = st . open_markdown_sources + [ "" ]
    st . open_markdown_docs = st . open_markdown_docs + [ markdown . empty_doc ( ) ]
    st . open_markdown_views = st . open_markdown_views + [ 0 ]
    st . open_markdown_view_sources = st . open_markdown_view_sources + [ "" ]
    st . open_markdown_view_themes = st . open_markdown_view_themes + [ "" ]

- [`src/main.ml:2992`](File-src-main-ml-186468670.md)
- [`src/main.ml:3069`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 81 — 2 occurrences</summary>

    st . open_markdown_sources = st . open_markdown_sources + [ "" ]
    st . open_markdown_docs = st . open_markdown_docs + [ markdown . empty_doc ( ) ]
    st . open_markdown_views = st . open_markdown_views + [ 0 ]
    st . open_markdown_view_sources = st . open_markdown_view_sources + [ "" ]
    st . open_markdown_view_themes = st . open_markdown_view_themes + [ "" ]
    return _activate_tab ( st , len ( st . open_files ) - 1 )

- [`src/main.ml:2993`](File-src-main-ml-186468670.md)
- [`src/main.ml:3070`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 82 — 2 occurrences</summary>

    st . open_markdown_docs = st . open_markdown_docs + [ markdown . empty_doc ( ) ]
    st . open_markdown_views = st . open_markdown_views + [ 0 ]
    st . open_markdown_view_sources = st . open_markdown_view_sources + [ "" ]
    st . open_markdown_view_themes = st . open_markdown_view_themes + [ "" ]
    return _activate_tab ( st , len ( st . open_files ) - 1 )
    end function

- [`src/main.ml:2994`](File-src-main-ml-186468670.md)
- [`src/main.ml:3071`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 83 — 2 occurrences</summary>

    for i = 0 to 5
    candidate = project_model . path_join ( base , relative_path )
    if fs . exists ( candidate ) then return project_model . abspath ( candidate ) end if
    base = project_model . path_join ( base , ".." )
    end for
    end if

- [`src/main.ml:3448`](File-src-main-ml-186468670.md)
- [`src/main.ml:3457`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 84 — 2 occurrences</summary>

    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log
    return _compiler_log ( st , log , true )
    end if
    log = _format_build_log ( st , "" , true , build_service . STILL_ACTIVE )

- [`src/main.ml:3674`](File-src-main-ml-186468670.md)
- [`src/main.ml:3729`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 85 — 2 occurrences</summary>

    st . build_running = build_service . job_started ( job )
    st . build_last_poll_ms = 0
    if typeof ( prefix ) != "string" then prefix = "" end if
    st . build_log_prefix = prefix
    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )

- [`src/main.ml:3696`](File-src-main-ml-186468670.md)
- [`src/main.ml:3788`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 86 — 2 occurrences</summary>

    st . build_last_poll_ms = 0
    if typeof ( prefix ) != "string" then prefix = "" end if
    st . build_log_prefix = prefix
    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log

- [`src/main.ml:3697`](File-src-main-ml-186468670.md)
- [`src/main.ml:3789`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 87 — 2 occurrences</summary>

    if typeof ( prefix ) != "string" then prefix = "" end if
    st . build_log_prefix = prefix
    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log
    return _set_log ( st , log )

- [`src/main.ml:3698`](File-src-main-ml-186468670.md)
- [`src/main.ml:3790`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 88 — 2 occurrences</summary>

    st . build_log_prefix = prefix
    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log
    return _set_log ( st , log )
    end if

- [`src/main.ml:3699`](File-src-main-ml-186468670.md)
- [`src/main.ml:3791`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 89 — 2 occurrences</summary>

    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log
    return _set_log ( st , log )
    end if
    log = _format_build_log ( st , "" , true , build_service . STILL_ACTIVE )

- [`src/main.ml:3700`](File-src-main-ml-186468670.md)
- [`src/main.ml:3792`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 90 — 2 occurrences</summary>

    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log
    return _set_log ( st , log )
    end if
    log = _format_build_log ( st , "" , true , build_service . STILL_ACTIVE )
    st . build_last_log = log

- [`src/main.ml:3701`](File-src-main-ml-186468670.md)
- [`src/main.ml:3793`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 91 — 2 occurrences</summary>

    st . build_running = build_service . job_started ( job )
    st . build_last_poll_ms = 0
    st . build_log_prefix = ""
    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log

- [`src/main.ml:3726`](File-src-main-ml-186468670.md)
- [`src/main.ml:3753`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 92 — 2 occurrences</summary>

    st . build_last_poll_ms = 0
    st . build_log_prefix = ""
    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log
    return _compiler_log ( st , log , true )

- [`src/main.ml:3727`](File-src-main-ml-186468670.md)
- [`src/main.ml:3754`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 93 — 2 occurrences</summary>

    st . build_log_prefix = ""
    if st . build_running == false then
    log = _format_build_log ( st , job . log_text , false , job . exit_code )
    st . build_last_log = log
    return _compiler_log ( st , log , true )
    end if

- [`src/main.ml:3728`](File-src-main-ml-186468670.md)
- [`src/main.ml:3755`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 94 — 3 occurrences</summary>

    if st . build_running then
    return _set_log ( st , st . build_last_log + "\r\n\r\nA background process is already running." )
    end if
    save_result = _save_all_open ( st )
    st = save_result [ 0 ]
    if save_result [ 1 ] == false then return _set_log ( st , save_result [ 2 ] ) end if

- [`src/main.ml:3812`](File-src-main-ml-186468670.md)
- [`src/main.ml:3825`](File-src-main-ml-186468670.md)
- [`src/main.ml:4109`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 95 — 2 occurrences</summary>

    if typeof ( st . project . import_paths ) == "array" and len ( st . project . import_paths ) > 0 then
    for i = 0 to len ( st . project . import_paths ) - 1
    include_path = project_model . resolve_project_path ( st . project , st . project . import_paths [ i ] )
    args = args + " --include " + build_service . _q ( include_path )
    end for
    end if

- [`src/main.ml:3979`](File-src-main-ml-186468670.md)
- [`src/main.ml:4169`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 96 — 2 occurrences</summary>

    guard = _confirm_close ( st )
    st = guard [ 0 ]
    if not guard [ 1 ] then return st end if
    st = _session_tick ( st , true , true )
    st = _destroy_all_markdown_views ( st )
    st . editor = st . code_editor

- [`src/main.ml:4527`](File-src-main-ml-186468670.md)
- [`src/main.ml:4589`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 97 — 2 occurrences</summary>

    st = guard [ 0 ]
    if not guard [ 1 ] then return st end if
    st = _session_tick ( st , true , true )
    st = _destroy_all_markdown_views ( st )
    st . editor = st . code_editor
    desktop . visible ( st . code_editor , true )

- [`src/main.ml:4528`](File-src-main-ml-186468670.md)
- [`src/main.ml:4590`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 98 — 2 occurrences</summary>

    if not guard [ 1 ] then return st end if
    st = _session_tick ( st , true , true )
    st = _destroy_all_markdown_views ( st )
    st . editor = st . code_editor
    desktop . visible ( st . code_editor , true )
    st . project = loaded_project

- [`src/main.ml:4529`](File-src-main-ml-186468670.md)
- [`src/main.ml:4591`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 99 — 2 occurrences</summary>

    st . test_result_rows = [ ]
    st . test_result_files = [ ]
    st . test_result_lines = [ ]
    st . test_result_cols = [ ]
    st . test_failed_files = [ ]
    st . test_failed_names = [ ]

- [`src/main.ml:4536`](File-src-main-ml-186468670.md)
- [`src/main.ml:4603`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 100 — 2 occurrences</summary>

    st . test_result_files = [ ]
    st . test_result_lines = [ ]
    st . test_result_cols = [ ]
    st . test_failed_files = [ ]
    st . test_failed_names = [ ]
    st . test_failed_lines = [ ]

- [`src/main.ml:4537`](File-src-main-ml-186468670.md)
- [`src/main.ml:4604`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 101 — 2 occurrences</summary>

    st . test_result_lines = [ ]
    st . test_result_cols = [ ]
    st . test_failed_files = [ ]
    st . test_failed_names = [ ]
    st . test_failed_lines = [ ]
    st . test_rerun_files = [ ]

- [`src/main.ml:4538`](File-src-main-ml-186468670.md)
- [`src/main.ml:4605`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 102 — 2 occurrences</summary>

    st . test_result_cols = [ ]
    st . test_failed_files = [ ]
    st . test_failed_names = [ ]
    st . test_failed_lines = [ ]
    st . test_rerun_files = [ ]
    st . test_rerun_names = [ ]

- [`src/main.ml:4539`](File-src-main-ml-186468670.md)
- [`src/main.ml:4606`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 103 — 2 occurrences</summary>

    st . test_failed_files = [ ]
    st . test_failed_names = [ ]
    st . test_failed_lines = [ ]
    st . test_rerun_files = [ ]
    st . test_rerun_names = [ ]
    st . test_rerun_lines = [ ]

- [`src/main.ml:4540`](File-src-main-ml-186468670.md)
- [`src/main.ml:4607`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 104 — 3 occurrences</summary>

    st . open_files = [ ]
    st . open_texts = [ ]
    st . open_saved_texts = [ ]
    st . open_dirty = [ ]
    st . open_undo = [ ]
    st . open_redo = [ ]

- [`src/main.ml:4546`](File-src-main-ml-186468670.md)
- [`src/main.ml:4622`](File-src-main-ml-186468670.md)
- [`src/main.ml:7971`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 105 — 3 occurrences</summary>

    st . open_texts = [ ]
    st . open_saved_texts = [ ]
    st . open_dirty = [ ]
    st . open_undo = [ ]
    st . open_redo = [ ]
    st . open_folds = [ ]

- [`src/main.ml:4547`](File-src-main-ml-186468670.md)
- [`src/main.ml:4623`](File-src-main-ml-186468670.md)
- [`src/main.ml:7972`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 106 — 3 occurrences</summary>

    st . open_saved_texts = [ ]
    st . open_dirty = [ ]
    st . open_undo = [ ]
    st . open_redo = [ ]
    st . open_folds = [ ]
    st . open_markdown_sources = [ ]

- [`src/main.ml:4548`](File-src-main-ml-186468670.md)
- [`src/main.ml:4624`](File-src-main-ml-186468670.md)
- [`src/main.ml:7973`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 107 — 3 occurrences</summary>

    st . open_dirty = [ ]
    st . open_undo = [ ]
    st . open_redo = [ ]
    st . open_folds = [ ]
    st . open_markdown_sources = [ ]
    st . open_markdown_docs = [ ]

- [`src/main.ml:4549`](File-src-main-ml-186468670.md)
- [`src/main.ml:4625`](File-src-main-ml-186468670.md)
- [`src/main.ml:7974`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 108 — 3 occurrences</summary>

    st . open_undo = [ ]
    st . open_redo = [ ]
    st . open_folds = [ ]
    st . open_markdown_sources = [ ]
    st . open_markdown_docs = [ ]
    st . open_markdown_views = [ ]

- [`src/main.ml:4550`](File-src-main-ml-186468670.md)
- [`src/main.ml:4626`](File-src-main-ml-186468670.md)
- [`src/main.ml:7975`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 109 — 3 occurrences</summary>

    st . open_redo = [ ]
    st . open_folds = [ ]
    st . open_markdown_sources = [ ]
    st . open_markdown_docs = [ ]
    st . open_markdown_views = [ ]
    st . open_markdown_view_sources = [ ]

- [`src/main.ml:4551`](File-src-main-ml-186468670.md)
- [`src/main.ml:4627`](File-src-main-ml-186468670.md)
- [`src/main.ml:7976`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 110 — 3 occurrences</summary>

    st . open_folds = [ ]
    st . open_markdown_sources = [ ]
    st . open_markdown_docs = [ ]
    st . open_markdown_views = [ ]
    st . open_markdown_view_sources = [ ]
    st . open_markdown_view_themes = [ ]

- [`src/main.ml:4552`](File-src-main-ml-186468670.md)
- [`src/main.ml:4628`](File-src-main-ml-186468670.md)
- [`src/main.ml:7977`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 111 — 3 occurrences</summary>

    st . open_markdown_sources = [ ]
    st . open_markdown_docs = [ ]
    st . open_markdown_views = [ ]
    st . open_markdown_view_sources = [ ]
    st . open_markdown_view_themes = [ ]
    st . active_tab = - 1

- [`src/main.ml:4553`](File-src-main-ml-186468670.md)
- [`src/main.ml:4629`](File-src-main-ml-186468670.md)
- [`src/main.ml:7978`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 112 — 3 occurrences</summary>

    st . open_markdown_docs = [ ]
    st . open_markdown_views = [ ]
    st . open_markdown_view_sources = [ ]
    st . open_markdown_view_themes = [ ]
    st . active_tab = - 1
    st . current_file = ""

- [`src/main.ml:4554`](File-src-main-ml-186468670.md)
- [`src/main.ml:4630`](File-src-main-ml-186468670.md)
- [`src/main.ml:7979`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 113 — 2 occurrences</summary>

    st . nav_back = [ ]
    st . nav_forward = [ ]
    st . bookmarks = [ ]
    st . last_editor_text = ""
    st = _invalidate_highlight ( st )
    st . last_line_numbers_text = ""

- [`src/main.ml:4560`](File-src-main-ml-186468670.md)
- [`src/main.ml:4637`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 114 — 2 occurrences</summary>

    st . nav_forward = [ ]
    st . bookmarks = [ ]
    st . last_editor_text = ""
    st = _invalidate_highlight ( st )
    st . last_line_numbers_text = ""
    st . last_status_text = ""

- [`src/main.ml:4561`](File-src-main-ml-186468670.md)
- [`src/main.ml:4638`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 115 — 2 occurrences</summary>

    st . bookmarks = [ ]
    st . last_editor_text = ""
    st = _invalidate_highlight ( st )
    st . last_line_numbers_text = ""
    st . last_status_text = ""
    st . last_first_visible_line = - 1

- [`src/main.ml:4562`](File-src-main-ml-186468670.md)
- [`src/main.ml:4639`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 116 — 3 occurrences</summary>

    st . last_editor_text = ""
    st = _invalidate_highlight ( st )
    st . last_line_numbers_text = ""
    st . last_status_text = ""
    st . last_first_visible_line = - 1
    st = _write_editor ( st , "" )

- [`src/main.ml:4640`](File-src-main-ml-186468670.md)
- [`src/main.ml:7874`](File-src-main-ml-186468670.md)
- [`src/main.ml:7986`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 117 — 3 occurrences</summary>

    done = false
    desktop . show ( dlg )
    while done == false and win . is_alive ( dlg )
    msg = bytes ( 48 , 0 )
    while win . next_event ( msg )
    code = win . msg_message ( msg )

- [`src/main.ml:4753`](File-src-main-ml-186468670.md)
- [`src/main.ml:5206`](File-src-main-ml-186468670.md)
- [`src/main.ml:5431`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 118 — 3 occurrences</summary>

    desktop . show ( dlg )
    while done == false and win . is_alive ( dlg )
    msg = bytes ( 48 , 0 )
    while win . next_event ( msg )
    code = win . msg_message ( msg )
    hwnd = win . msg_hwnd ( msg )

- [`src/main.ml:4754`](File-src-main-ml-186468670.md)
- [`src/main.ml:5207`](File-src-main-ml-186468670.md)
- [`src/main.ml:5432`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 119 — 12 occurrences</summary>

    while done == false and win . is_alive ( dlg )
    msg = bytes ( 48 , 0 )
    while win . next_event ( msg )
    code = win . msg_message ( msg )
    hwnd = win . msg_hwnd ( msg )
    handled = false

- [`src/main.ml:4755`](File-src-main-ml-186468670.md)
- [`src/main.ml:5208`](File-src-main-ml-186468670.md)
- [`src/main.ml:5433`](File-src-main-ml-186468670.md)
- [`src/main.ml:5572`](File-src-main-ml-186468670.md)
- [`src/main.ml:6162`](File-src-main-ml-186468670.md)
- [`src/main.ml:6339`](File-src-main-ml-186468670.md)
- [`src/main.ml:6534`](File-src-main-ml-186468670.md)
- [`src/main.ml:7173`](File-src-main-ml-186468670.md)
- [`src/main.ml:7307`](File-src-main-ml-186468670.md)
- [`src/main.ml:8378`](File-src-main-ml-186468670.md)
- [`src/main.ml:9199`](File-src-main-ml-186468670.md)
- [`src/ui/asset_preview.ml:185`](File-src-ui-asset-preview-ml-1162640623.md)

</details>

<details>
<summary>Clone 120 — 11 occurrences</summary>

    if code == win . WM_QUIT then
    st . running = false
    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == dlg then
    done = true

- [`src/main.ml:4762`](File-src-main-ml-186468670.md)
- [`src/main.ml:5215`](File-src-main-ml-186468670.md)
- [`src/main.ml:5440`](File-src-main-ml-186468670.md)
- [`src/main.ml:5579`](File-src-main-ml-186468670.md)
- [`src/main.ml:6169`](File-src-main-ml-186468670.md)
- [`src/main.ml:6346`](File-src-main-ml-186468670.md)
- [`src/main.ml:6541`](File-src-main-ml-186468670.md)
- [`src/main.ml:7180`](File-src-main-ml-186468670.md)
- [`src/main.ml:7314`](File-src-main-ml-186468670.md)
- [`src/main.ml:8384`](File-src-main-ml-186468670.md)
- [`src/main.ml:9205`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 121 — 11 occurrences</summary>

    st . running = false
    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == dlg then
    done = true
    handled = true

- [`src/main.ml:4763`](File-src-main-ml-186468670.md)
- [`src/main.ml:5216`](File-src-main-ml-186468670.md)
- [`src/main.ml:5441`](File-src-main-ml-186468670.md)
- [`src/main.ml:5580`](File-src-main-ml-186468670.md)
- [`src/main.ml:6170`](File-src-main-ml-186468670.md)
- [`src/main.ml:6347`](File-src-main-ml-186468670.md)
- [`src/main.ml:6542`](File-src-main-ml-186468670.md)
- [`src/main.ml:7181`](File-src-main-ml-186468670.md)
- [`src/main.ml:7315`](File-src-main-ml-186468670.md)
- [`src/main.ml:8385`](File-src-main-ml-186468670.md)
- [`src/main.ml:9206`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 122 — 9 occurrences</summary>

    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == dlg then
    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == st . hwnd then

- [`src/main.ml:4764`](File-src-main-ml-186468670.md)
- [`src/main.ml:5217`](File-src-main-ml-186468670.md)
- [`src/main.ml:5442`](File-src-main-ml-186468670.md)
- [`src/main.ml:5581`](File-src-main-ml-186468670.md)
- [`src/main.ml:6171`](File-src-main-ml-186468670.md)
- [`src/main.ml:6348`](File-src-main-ml-186468670.md)
- [`src/main.ml:6543`](File-src-main-ml-186468670.md)
- [`src/main.ml:7182`](File-src-main-ml-186468670.md)
- [`src/main.ml:7316`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 123 — 9 occurrences</summary>

    handled = true
    else if code == win . WM_CLOSE and hwnd == dlg then
    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == st . hwnd then
    st = _request_exit ( st )

- [`src/main.ml:4765`](File-src-main-ml-186468670.md)
- [`src/main.ml:5218`](File-src-main-ml-186468670.md)
- [`src/main.ml:5443`](File-src-main-ml-186468670.md)
- [`src/main.ml:5582`](File-src-main-ml-186468670.md)
- [`src/main.ml:6172`](File-src-main-ml-186468670.md)
- [`src/main.ml:6349`](File-src-main-ml-186468670.md)
- [`src/main.ml:6544`](File-src-main-ml-186468670.md)
- [`src/main.ml:7183`](File-src-main-ml-186468670.md)
- [`src/main.ml:7317`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 124 — 9 occurrences</summary>

    else if code == win . WM_CLOSE and hwnd == dlg then
    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == st . hwnd then
    st = _request_exit ( st )
    done = true

- [`src/main.ml:4766`](File-src-main-ml-186468670.md)
- [`src/main.ml:5219`](File-src-main-ml-186468670.md)
- [`src/main.ml:5444`](File-src-main-ml-186468670.md)
- [`src/main.ml:5583`](File-src-main-ml-186468670.md)
- [`src/main.ml:6173`](File-src-main-ml-186468670.md)
- [`src/main.ml:6350`](File-src-main-ml-186468670.md)
- [`src/main.ml:6545`](File-src-main-ml-186468670.md)
- [`src/main.ml:7184`](File-src-main-ml-186468670.md)
- [`src/main.ml:7318`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 125 — 9 occurrences</summary>

    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == st . hwnd then
    st = _request_exit ( st )
    done = true
    handled = true

- [`src/main.ml:4767`](File-src-main-ml-186468670.md)
- [`src/main.ml:5220`](File-src-main-ml-186468670.md)
- [`src/main.ml:5445`](File-src-main-ml-186468670.md)
- [`src/main.ml:5584`](File-src-main-ml-186468670.md)
- [`src/main.ml:6174`](File-src-main-ml-186468670.md)
- [`src/main.ml:6351`](File-src-main-ml-186468670.md)
- [`src/main.ml:6546`](File-src-main-ml-186468670.md)
- [`src/main.ml:7185`](File-src-main-ml-186468670.md)
- [`src/main.ml:7319`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 126 — 9 occurrences</summary>

    handled = true
    else if code == win . WM_CLOSE and hwnd == st . hwnd then
    st = _request_exit ( st )
    done = true
    handled = true
    else if ( code == win . WM_DESTROY or code == win . WM_NCDESTROY ) and hwnd == dlg then

- [`src/main.ml:4768`](File-src-main-ml-186468670.md)
- [`src/main.ml:5221`](File-src-main-ml-186468670.md)
- [`src/main.ml:5446`](File-src-main-ml-186468670.md)
- [`src/main.ml:5585`](File-src-main-ml-186468670.md)
- [`src/main.ml:6175`](File-src-main-ml-186468670.md)
- [`src/main.ml:6352`](File-src-main-ml-186468670.md)
- [`src/main.ml:6547`](File-src-main-ml-186468670.md)
- [`src/main.ml:7186`](File-src-main-ml-186468670.md)
- [`src/main.ml:7320`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 127 — 9 occurrences</summary>

    else if code == win . WM_CLOSE and hwnd == st . hwnd then
    st = _request_exit ( st )
    done = true
    handled = true
    else if ( code == win . WM_DESTROY or code == win . WM_NCDESTROY ) and hwnd == dlg then
    done = true

- [`src/main.ml:4769`](File-src-main-ml-186468670.md)
- [`src/main.ml:5222`](File-src-main-ml-186468670.md)
- [`src/main.ml:5447`](File-src-main-ml-186468670.md)
- [`src/main.ml:5586`](File-src-main-ml-186468670.md)
- [`src/main.ml:6176`](File-src-main-ml-186468670.md)
- [`src/main.ml:6353`](File-src-main-ml-186468670.md)
- [`src/main.ml:6548`](File-src-main-ml-186468670.md)
- [`src/main.ml:7187`](File-src-main-ml-186468670.md)
- [`src/main.ml:7321`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 128 — 9 occurrences</summary>

    st = _request_exit ( st )
    done = true
    handled = true
    else if ( code == win . WM_DESTROY or code == win . WM_NCDESTROY ) and hwnd == dlg then
    done = true
    handled = true

- [`src/main.ml:4770`](File-src-main-ml-186468670.md)
- [`src/main.ml:5223`](File-src-main-ml-186468670.md)
- [`src/main.ml:5448`](File-src-main-ml-186468670.md)
- [`src/main.ml:5587`](File-src-main-ml-186468670.md)
- [`src/main.ml:6177`](File-src-main-ml-186468670.md)
- [`src/main.ml:6354`](File-src-main-ml-186468670.md)
- [`src/main.ml:6549`](File-src-main-ml-186468670.md)
- [`src/main.ml:7188`](File-src-main-ml-186468670.md)
- [`src/main.ml:7322`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 129 — 8 occurrences</summary>

    done = true
    handled = true
    else if ( code == win . WM_DESTROY or code == win . WM_NCDESTROY ) and hwnd == dlg then
    done = true
    handled = true
    else if code == win . WM_KEYDOWN then

- [`src/main.ml:4771`](File-src-main-ml-186468670.md)
- [`src/main.ml:5224`](File-src-main-ml-186468670.md)
- [`src/main.ml:5588`](File-src-main-ml-186468670.md)
- [`src/main.ml:6178`](File-src-main-ml-186468670.md)
- [`src/main.ml:6355`](File-src-main-ml-186468670.md)
- [`src/main.ml:6550`](File-src-main-ml-186468670.md)
- [`src/main.ml:7189`](File-src-main-ml-186468670.md)
- [`src/main.ml:7323`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 130 — 8 occurrences</summary>

    handled = true
    else if ( code == win . WM_DESTROY or code == win . WM_NCDESTROY ) and hwnd == dlg then
    done = true
    handled = true
    else if code == win . WM_KEYDOWN then
    key = win . msg_wparam_u32 ( msg )

- [`src/main.ml:4772`](File-src-main-ml-186468670.md)
- [`src/main.ml:5225`](File-src-main-ml-186468670.md)
- [`src/main.ml:5589`](File-src-main-ml-186468670.md)
- [`src/main.ml:6179`](File-src-main-ml-186468670.md)
- [`src/main.ml:6356`](File-src-main-ml-186468670.md)
- [`src/main.ml:6551`](File-src-main-ml-186468670.md)
- [`src/main.ml:7190`](File-src-main-ml-186468670.md)
- [`src/main.ml:7324`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 131 — 8 occurrences</summary>

    else if ( code == win . WM_DESTROY or code == win . WM_NCDESTROY ) and hwnd == dlg then
    done = true
    handled = true
    else if code == win . WM_KEYDOWN then
    key = win . msg_wparam_u32 ( msg )
    if key == win . VK_ESCAPE then

- [`src/main.ml:4773`](File-src-main-ml-186468670.md)
- [`src/main.ml:5226`](File-src-main-ml-186468670.md)
- [`src/main.ml:5590`](File-src-main-ml-186468670.md)
- [`src/main.ml:6180`](File-src-main-ml-186468670.md)
- [`src/main.ml:6357`](File-src-main-ml-186468670.md)
- [`src/main.ml:6552`](File-src-main-ml-186468670.md)
- [`src/main.ml:7191`](File-src-main-ml-186468670.md)
- [`src/main.ml:7325`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 132 — 10 occurrences</summary>

    done = true
    handled = true
    else if code == win . WM_KEYDOWN then
    key = win . msg_wparam_u32 ( msg )
    if key == win . VK_ESCAPE then
    done = true

- [`src/main.ml:4774`](File-src-main-ml-186468670.md)
- [`src/main.ml:5227`](File-src-main-ml-186468670.md)
- [`src/main.ml:5456`](File-src-main-ml-186468670.md)
- [`src/main.ml:5591`](File-src-main-ml-186468670.md)
- [`src/main.ml:6181`](File-src-main-ml-186468670.md)
- [`src/main.ml:6358`](File-src-main-ml-186468670.md)
- [`src/main.ml:6553`](File-src-main-ml-186468670.md)
- [`src/main.ml:7192`](File-src-main-ml-186468670.md)
- [`src/main.ml:7326`](File-src-main-ml-186468670.md)
- [`src/main.ml:8389`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 133 — 10 occurrences</summary>

    handled = true
    else if code == win . WM_KEYDOWN then
    key = win . msg_wparam_u32 ( msg )
    if key == win . VK_ESCAPE then
    done = true
    handled = true

- [`src/main.ml:4775`](File-src-main-ml-186468670.md)
- [`src/main.ml:5228`](File-src-main-ml-186468670.md)
- [`src/main.ml:5457`](File-src-main-ml-186468670.md)
- [`src/main.ml:5592`](File-src-main-ml-186468670.md)
- [`src/main.ml:6182`](File-src-main-ml-186468670.md)
- [`src/main.ml:6359`](File-src-main-ml-186468670.md)
- [`src/main.ml:6554`](File-src-main-ml-186468670.md)
- [`src/main.ml:7193`](File-src-main-ml-186468670.md)
- [`src/main.ml:7327`](File-src-main-ml-186468670.md)
- [`src/main.ml:8390`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 134 — 9 occurrences</summary>

    else if code == win . WM_KEYDOWN then
    key = win . msg_wparam_u32 ( msg )
    if key == win . VK_ESCAPE then
    done = true
    handled = true
    else if key == win . VK_RETURN then

- [`src/main.ml:4776`](File-src-main-ml-186468670.md)
- [`src/main.ml:5229`](File-src-main-ml-186468670.md)
- [`src/main.ml:5458`](File-src-main-ml-186468670.md)
- [`src/main.ml:5593`](File-src-main-ml-186468670.md)
- [`src/main.ml:6360`](File-src-main-ml-186468670.md)
- [`src/main.ml:6555`](File-src-main-ml-186468670.md)
- [`src/main.ml:7194`](File-src-main-ml-186468670.md)
- [`src/main.ml:7328`](File-src-main-ml-186468670.md)
- [`src/main.ml:8391`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 135 — 2 occurrences</summary>

    created = _new_project_create_from_dialog ( dlg , name_edit , parent_edit , kind_combo , parent )
    if created != "" then
    created_root = created
    done = true
    end if
    handled = true

- [`src/main.ml:4782`](File-src-main-ml-186468670.md)
- [`src/main.ml:4795`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 136 — 2 occurrences</summary>

    if created != "" then
    created_root = created
    done = true
    end if
    handled = true
    end if

- [`src/main.ml:4783`](File-src-main-ml-186468670.md)
- [`src/main.ml:4796`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 137 — 4 occurrences</summary>

    done = true
    end if
    handled = true
    end if
    else if code == win . WM_COMMAND and hwnd == dlg then
    cid = win . msg_command_id ( msg )

- [`src/main.ml:4785`](File-src-main-ml-186468670.md)
- [`src/main.ml:5468`](File-src-main-ml-186468670.md)
- [`src/main.ml:7203`](File-src-main-ml-186468670.md)
- [`src/main.ml:8400`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 138 — 9 occurrences</summary>

    if handled == false then
    win . dispatch_event ( msg )
    end if
    if done then break end if
    end while
    if done == false then win . sleep_ms ( 15 ) end if

- [`src/main.ml:4804`](File-src-main-ml-186468670.md)
- [`src/main.ml:5510`](File-src-main-ml-186468670.md)
- [`src/main.ml:5615`](File-src-main-ml-186468670.md)
- [`src/main.ml:6240`](File-src-main-ml-186468670.md)
- [`src/main.ml:6384`](File-src-main-ml-186468670.md)
- [`src/main.ml:6579`](File-src-main-ml-186468670.md)
- [`src/main.ml:7222`](File-src-main-ml-186468670.md)
- [`src/main.ml:7350`](File-src-main-ml-186468670.md)
- [`src/main.ml:8418`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 139 — 9 occurrences</summary>

    win . dispatch_event ( msg )
    end if
    if done then break end if
    end while
    if done == false then win . sleep_ms ( 15 ) end if
    end while

- [`src/main.ml:4805`](File-src-main-ml-186468670.md)
- [`src/main.ml:5511`](File-src-main-ml-186468670.md)
- [`src/main.ml:5616`](File-src-main-ml-186468670.md)
- [`src/main.ml:6241`](File-src-main-ml-186468670.md)
- [`src/main.ml:6385`](File-src-main-ml-186468670.md)
- [`src/main.ml:6580`](File-src-main-ml-186468670.md)
- [`src/main.ml:7223`](File-src-main-ml-186468670.md)
- [`src/main.ml:7351`](File-src-main-ml-186468670.md)
- [`src/main.ml:8419`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 140 — 9 occurrences</summary>

    end if
    if done then break end if
    end while
    if done == false then win . sleep_ms ( 15 ) end if
    end while
    desktop . finishDialog ( dlg )

- [`src/main.ml:4806`](File-src-main-ml-186468670.md)
- [`src/main.ml:5512`](File-src-main-ml-186468670.md)
- [`src/main.ml:5617`](File-src-main-ml-186468670.md)
- [`src/main.ml:6242`](File-src-main-ml-186468670.md)
- [`src/main.ml:6386`](File-src-main-ml-186468670.md)
- [`src/main.ml:6581`](File-src-main-ml-186468670.md)
- [`src/main.ml:7224`](File-src-main-ml-186468670.md)
- [`src/main.ml:7352`](File-src-main-ml-186468670.md)
- [`src/main.ml:8420`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 141 — 2 occurrences</summary>

    values = _read_compile_settings_values ( st , controls , entry_value , output_value , compiler_value )
    applied = _apply_compile_settings ( st , dlg , values , keep_going , subsystem )
    st = applied [ 0 ]
    if applied [ 1 ] then
    done = true
    end if

- [`src/main.ml:5464`](File-src-main-ml-186468670.md)
- [`src/main.ml:5500`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 142 — 2 occurrences</summary>

    applied = _apply_compile_settings ( st , dlg , values , keep_going , subsystem )
    st = applied [ 0 ]
    if applied [ 1 ] then
    done = true
    end if
    handled = true

- [`src/main.ml:5465`](File-src-main-ml-186468670.md)
- [`src/main.ml:5501`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 143 — 2 occurrences</summary>

    st = applied [ 0 ]
    if applied [ 1 ] then
    done = true
    end if
    handled = true
    end if

- [`src/main.ml:5466`](File-src-main-ml-186468670.md)
- [`src/main.ml:5502`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 144 — 2 occurrences</summary>

    query = ""
    done = false
    while done == false and win . is_alive ( dlg )
    msg = bytes ( 48 , 0 )
    while win . next_event ( msg )
    code = win . msg_message ( msg )

- [`src/main.ml:5570`](File-src-main-ml-186468670.md)
- [`src/main.ml:7305`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 145 — 9 occurrences</summary>

    done = false
    while done == false and win . is_alive ( dlg )
    msg = bytes ( 48 , 0 )
    while win . next_event ( msg )
    code = win . msg_message ( msg )
    hwnd = win . msg_hwnd ( msg )

- [`src/main.ml:5571`](File-src-main-ml-186468670.md)
- [`src/main.ml:6161`](File-src-main-ml-186468670.md)
- [`src/main.ml:6338`](File-src-main-ml-186468670.md)
- [`src/main.ml:6533`](File-src-main-ml-186468670.md)
- [`src/main.ml:7172`](File-src-main-ml-186468670.md)
- [`src/main.ml:7306`](File-src-main-ml-186468670.md)
- [`src/main.ml:8377`](File-src-main-ml-186468670.md)
- [`src/main.ml:9198`](File-src-main-ml-186468670.md)
- [`src/ui/asset_preview.ml:184`](File-src-ui-asset-preview-ml-1162640623.md)

</details>

<details>
<summary>Clone 146 — 4 occurrences</summary>

    rows = [ ]
    files = [ ]
    lines_out = [ ]
    cols = [ ]
    for i = 0 to len ( items ) - 1
    item = items [ i ]

- [`src/main.ml:6269`](File-src-main-ml-186468670.md)
- [`src/main.ml:6452`](File-src-main-ml-186468670.md)
- [`src/main.ml:6479`](File-src-main-ml-186468670.md)
- [`src/main.ml:7081`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 147 — 3 occurrences</summary>

    files = [ ]
    lines_out = [ ]
    cols = [ ]
    for i = 0 to len ( items ) - 1
    item = items [ i ]
    if typeof ( item ) != "struct" then continue end if

- [`src/main.ml:6270`](File-src-main-ml-186468670.md)
- [`src/main.ml:6480`](File-src-main-ml-186468670.md)
- [`src/main.ml:7082`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 148 — 2 occurrences</summary>

    query = ""
    accepted = false
    done = false
    while done == false and win . is_alive ( dlg )
    msg = bytes ( 48 , 0 )
    while win . next_event ( msg )

- [`src/main.ml:6336`](File-src-main-ml-186468670.md)
- [`src/main.ml:6531`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 149 — 2 occurrences</summary>

    accepted = false
    done = false
    while done == false and win . is_alive ( dlg )
    msg = bytes ( 48 , 0 )
    while win . next_event ( msg )
    code = win . msg_message ( msg )

- [`src/main.ml:6337`](File-src-main-ml-186468670.md)
- [`src/main.ml:6532`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 150 — 2 occurrences</summary>

    accepted = true
    done = true
    handled = true
    end if
    else if code == win . WM_COMMAND and hwnd == dlg then
    cid = win . msg_command_id ( msg )

- [`src/main.ml:6367`](File-src-main-ml-186468670.md)
- [`src/main.ml:6562`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 151 — 2 occurrences</summary>

    for pi = 0 to len ( project_items ) - 1
    d = project_items [ pi ]
    if typeof ( d ) != "struct" then continue end if
    rows = rows + [ d . kind + "  " + _project_relative_path ( st , d . file ) + ":" + d . line + ":" + d . col + "  " + d . message ]
    files = files + [ d . file ]
    lines_out = lines_out + [ d . line ]

- [`src/main.ml:6630`](File-src-main-ml-186468670.md)
- [`src/main.ml:6856`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 152 — 2 occurrences</summary>

    d = project_items [ pi ]
    if typeof ( d ) != "struct" then continue end if
    rows = rows + [ d . kind + "  " + _project_relative_path ( st , d . file ) + ":" + d . line + ":" + d . col + "  " + d . message ]
    files = files + [ d . file ]
    lines_out = lines_out + [ d . line ]
    cols = cols + [ d . col ]

- [`src/main.ml:6631`](File-src-main-ml-186468670.md)
- [`src/main.ml:6857`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 153 — 2 occurrences</summary>

    lines_out = lines_out + [ d . line ]
    cols = cols + [ d . col ]
    if d . kind == "error" then problem_error_count = problem_error_count + 1 end if
    if d . kind == "warning" then problem_warning_count = problem_warning_count + 1 end if
    if d . kind == "info" then problem_info_count = problem_info_count + 1 end if
    end for

- [`src/main.ml:6861`](File-src-main-ml-186468670.md)
- [`src/main.ml:6895`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 154 — 2 occurrences</summary>

    cols = cols + [ d . col ]
    if d . kind == "error" then problem_error_count = problem_error_count + 1 end if
    if d . kind == "warning" then problem_warning_count = problem_warning_count + 1 end if
    if d . kind == "info" then problem_info_count = problem_info_count + 1 end if
    end for
    end if

- [`src/main.ml:6862`](File-src-main-ml-186468670.md)
- [`src/main.ml:6896`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 155 — 2 occurrences</summary>

    value = _read_goto_line ( dlg , line_edit )
    if value > 0 then
    line_to_go = value
    done = true
    end if
    handled = true

- [`src/main.ml:7200`](File-src-main-ml-186468670.md)
- [`src/main.ml:7213`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 156 — 2 occurrences</summary>

    if value > 0 then
    line_to_go = value
    done = true
    end if
    handled = true
    end if

- [`src/main.ml:7201`](File-src-main-ml-186468670.md)
- [`src/main.ml:7214`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 157 — 2 occurrences</summary>

    st = _hide_autocomplete ( st )
    st = _sync_active_tab ( st )
    st . last_undo_ms = 0
    idx = gestures . pinned ( st , true )
    if idx < 0 then idx = st . active_tab end if
    if idx < 0 or idx >= len ( st . open_texts ) then return st end if

- [`src/main.ml:7510`](File-src-main-ml-186468670.md)
- [`src/main.ml:7531`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 158 — 2 occurrences</summary>

    st = _invalidate_highlight ( st )
    st . last_line_numbers_text = ""
    st . last_status_text = ""
    st . last_first_visible_line = - 1
    st = _write_editor ( st , "" )
    win . edit_set_readonly ( st . editor , true )

- [`src/main.ml:7875`](File-src-main-ml-186468670.md)
- [`src/main.ml:7987`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 159 — 2 occurrences</summary>

    st . last_line_numbers_text = ""
    st . last_status_text = ""
    st . last_first_visible_line = - 1
    st = _write_editor ( st , "" )
    win . edit_set_readonly ( st . editor , true )
    st . last_w = - 1

- [`src/main.ml:7876`](File-src-main-ml-186468670.md)
- [`src/main.ml:7988`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 160 — 2 occurrences</summary>

    st . last_status_text = ""
    st . last_first_visible_line = - 1
    st = _write_editor ( st , "" )
    win . edit_set_readonly ( st . editor , true )
    st . last_w = - 1
    st = _refresh_tabs ( st )

- [`src/main.ml:7877`](File-src-main-ml-186468670.md)
- [`src/main.ml:7989`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 161 — 2 occurrences</summary>

    st . last_first_visible_line = - 1
    st = _write_editor ( st , "" )
    win . edit_set_readonly ( st . editor , true )
    st . last_w = - 1
    st = _refresh_tabs ( st )
    _set_title ( st )

- [`src/main.ml:7878`](File-src-main-ml-186468670.md)
- [`src/main.ml:7990`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 162 — 2 occurrences</summary>

    st = _write_editor ( st , "" )
    win . edit_set_readonly ( st . editor , true )
    st . last_w = - 1
    st = _refresh_tabs ( st )
    _set_title ( st )
    st = _session_tick ( st , true , false )

- [`src/main.ml:7879`](File-src-main-ml-186468670.md)
- [`src/main.ml:7991`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 163 — 3 occurrences</summary>

    msg = bytes ( 48 , 0 )
    while win . next_event ( msg )
    code = win . msg_message ( msg )
    hwnd = win . msg_hwnd ( msg )
    handled = false
    if code == win . WM_QUIT then

- [`src/main.ml:8379`](File-src-main-ml-186468670.md)
- [`src/main.ml:9200`](File-src-main-ml-186468670.md)
- [`src/ui/asset_preview.ml:186`](File-src-ui-asset-preview-ml-1162640623.md)

</details>

<details>
<summary>Clone 164 — 2 occurrences</summary>

    while win . next_event ( msg )
    code = win . msg_message ( msg )
    hwnd = win . msg_hwnd ( msg )
    handled = false
    if code == win . WM_QUIT then
    st . running = false

- [`src/main.ml:8380`](File-src-main-ml-186468670.md)
- [`src/main.ml:9201`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 165 — 2 occurrences</summary>

    code = win . msg_message ( msg )
    hwnd = win . msg_hwnd ( msg )
    handled = false
    if code == win . WM_QUIT then
    st . running = false
    done = true

- [`src/main.ml:8381`](File-src-main-ml-186468670.md)
- [`src/main.ml:9202`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 166 — 2 occurrences</summary>

    hwnd = win . msg_hwnd ( msg )
    handled = false
    if code == win . WM_QUIT then
    st . running = false
    done = true
    handled = true

- [`src/main.ml:8382`](File-src-main-ml-186468670.md)
- [`src/main.ml:9203`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 167 — 2 occurrences</summary>

    handled = false
    if code == win . WM_QUIT then
    st . running = false
    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == dlg then

- [`src/main.ml:8383`](File-src-main-ml-186468670.md)
- [`src/main.ml:9204`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 168 — 2 occurrences</summary>

    done = true
    handled = true
    else if code == win . WM_CLOSE and hwnd == dlg then
    done = true
    handled = true
    else if code == win . WM_KEYDOWN then

- [`src/main.ml:8386`](File-src-main-ml-186468670.md)
- [`src/main.ml:9207`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 169 — 2 occurrences</summary>

    handled = true
    else if code == win . WM_CLOSE and hwnd == dlg then
    done = true
    handled = true
    else if code == win . WM_KEYDOWN then
    key = win . msg_wparam_u32 ( msg )

- [`src/main.ml:8387`](File-src-main-ml-186468670.md)
- [`src/main.ml:9208`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 170 — 2 occurrences</summary>

    value = _read_rename_name ( dlg , name_edit )
    if value != "" then
    new_name = value
    done = true
    end if
    handled = true

- [`src/main.ml:8397`](File-src-main-ml-186468670.md)
- [`src/main.ml:8410`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 171 — 2 occurrences</summary>

    if value != "" then
    new_name = value
    done = true
    end if
    handled = true
    end if

- [`src/main.ml:8398`](File-src-main-ml-186468670.md)
- [`src/main.ml:8411`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 172 — 2 occurrences</summary>

    handled = true
    end if
    end if
    if handled == false then
    win . dispatch_event ( msg )
    end if

- [`src/main.ml:8415`](File-src-main-ml-186468670.md)
- [`src/ui/asset_preview.ml:230`](File-src-ui-asset-preview-ml-1162640623.md)

</details>

<details>
<summary>Clone 173 — 2 occurrences</summary>

    st . last_context_ms = win . ticks_ms ( )
    if cmd == 0 then return st end if
    st = _perform_command ( st , cmd )
    st . last_context_ms = win . ticks_ms ( )
    return st
    end function

- [`src/main.ml:8795`](File-src-main-ml-186468670.md)
- [`src/main.ml:8809`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 174 — 2 occurrences</summary>

    win . show_window ( st . hwnd , win . SW_RESTORE )
    st . last_w = 0
    st . last_h = 0
    return st
    end if
    return st

- [`src/main.ml:9401`](File-src-main-ml-186468670.md)
- [`src/main.ml:9544`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 175 — 3 occurrences</summary>

    st . last_w = 0
    st . last_h = 0
    return st
    end if
    return st
    end function

- [`src/main.ml:9402`](File-src-main-ml-186468670.md)
- [`src/main.ml:9517`](File-src-main-ml-186468670.md)
- [`src/main.ml:9545`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 176 — 2 occurrences</summary>

    win . set_cursor_hand ( )
    else
    win . set_cursor_ibeam ( )
    end if
    return true
    end if

- [`src/main.ml:9478`](File-src-main-ml-186468670.md)
- [`src/main.ml:9487`](File-src-main-ml-186468670.md)

</details>

<details>
<summary>Clone 177 — 3 occurrences</summary>

    file_buf = GlobalAlloc ( 0x40 , 8192 )
    if file_buf is void then
    _wide_free ( filter )
    _wide_free ( title )
    return ""
    end if

- [`src/platform/win32.ml:1906`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1940`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1974`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 178 — 3 occurrences</summary>

    if file_buf is void then
    _wide_free ( filter )
    _wide_free ( title )
    return ""
    end if
    ofn = bytes ( 152 , 0 )

- [`src/platform/win32.ml:1907`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1941`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1975`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 179 — 3 occurrences</summary>

    _wide_free ( filter )
    _wide_free ( title )
    return ""
    end if
    ofn = bytes ( 152 , 0 )
    _write_u32 ( ofn , 0 , 152 )

- [`src/platform/win32.ml:1908`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1942`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1976`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 180 — 3 occurrences</summary>

    _wide_free ( title )
    return ""
    end if
    ofn = bytes ( 152 , 0 )
    _write_u32 ( ofn , 0 , 152 )
    _write_ptr ( ofn , 8 , hwnd )

- [`src/platform/win32.ml:1909`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1943`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1977`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 181 — 3 occurrences</summary>

    return ""
    end if
    ofn = bytes ( 152 , 0 )
    _write_u32 ( ofn , 0 , 152 )
    _write_ptr ( ofn , 8 , hwnd )
    _write_ptr ( ofn , 24 , filter )

- [`src/platform/win32.ml:1910`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1944`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1978`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 182 — 3 occurrences</summary>

    end if
    ofn = bytes ( 152 , 0 )
    _write_u32 ( ofn , 0 , 152 )
    _write_ptr ( ofn , 8 , hwnd )
    _write_ptr ( ofn , 24 , filter )
    _write_u32 ( ofn , 44 , 1 )

- [`src/platform/win32.ml:1911`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1945`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1979`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 183 — 3 occurrences</summary>

    ofn = bytes ( 152 , 0 )
    _write_u32 ( ofn , 0 , 152 )
    _write_ptr ( ofn , 8 , hwnd )
    _write_ptr ( ofn , 24 , filter )
    _write_u32 ( ofn , 44 , 1 )
    _write_ptr ( ofn , 48 , file_buf )

- [`src/platform/win32.ml:1912`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1946`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1980`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 184 — 3 occurrences</summary>

    _write_u32 ( ofn , 0 , 152 )
    _write_ptr ( ofn , 8 , hwnd )
    _write_ptr ( ofn , 24 , filter )
    _write_u32 ( ofn , 44 , 1 )
    _write_ptr ( ofn , 48 , file_buf )
    _write_u32 ( ofn , 56 , 4096 )

- [`src/platform/win32.ml:1913`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1947`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1981`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 185 — 3 occurrences</summary>

    _write_ptr ( ofn , 8 , hwnd )
    _write_ptr ( ofn , 24 , filter )
    _write_u32 ( ofn , 44 , 1 )
    _write_ptr ( ofn , 48 , file_buf )
    _write_u32 ( ofn , 56 , 4096 )
    _write_ptr ( ofn , 88 , title )

- [`src/platform/win32.ml:1914`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1948`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1982`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 186 — 3 occurrences</summary>

    _write_ptr ( ofn , 24 , filter )
    _write_u32 ( ofn , 44 , 1 )
    _write_ptr ( ofn , 48 , file_buf )
    _write_u32 ( ofn , 56 , 4096 )
    _write_ptr ( ofn , 88 , title )
    _write_u32 ( ofn , 96 , 0x00080000 | 0x00001000 | 0x00000800 | 0x00000008 | 0x00000004 )

- [`src/platform/win32.ml:1915`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1949`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1983`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 187 — 3 occurrences</summary>

    _write_u32 ( ofn , 44 , 1 )
    _write_ptr ( ofn , 48 , file_buf )
    _write_u32 ( ofn , 56 , 4096 )
    _write_ptr ( ofn , 88 , title )
    _write_u32 ( ofn , 96 , 0x00080000 | 0x00001000 | 0x00000800 | 0x00000008 | 0x00000004 )
    ok = GetOpenFileNameW ( ofn )

- [`src/platform/win32.ml:1916`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1950`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1984`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 188 — 3 occurrences</summary>

    _write_ptr ( ofn , 48 , file_buf )
    _write_u32 ( ofn , 56 , 4096 )
    _write_ptr ( ofn , 88 , title )
    _write_u32 ( ofn , 96 , 0x00080000 | 0x00001000 | 0x00000800 | 0x00000008 | 0x00000004 )
    ok = GetOpenFileNameW ( ofn )
    result = ""

- [`src/platform/win32.ml:1917`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1951`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1985`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 189 — 3 occurrences</summary>

    _write_u32 ( ofn , 56 , 4096 )
    _write_ptr ( ofn , 88 , title )
    _write_u32 ( ofn , 96 , 0x00080000 | 0x00001000 | 0x00000800 | 0x00000008 | 0x00000004 )
    ok = GetOpenFileNameW ( ofn )
    result = ""
    if ok then

- [`src/platform/win32.ml:1918`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1952`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1986`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 190 — 3 occurrences</summary>

    _write_ptr ( ofn , 88 , title )
    _write_u32 ( ofn , 96 , 0x00080000 | 0x00001000 | 0x00000800 | 0x00000008 | 0x00000004 )
    ok = GetOpenFileNameW ( ofn )
    result = ""
    if ok then
    buf = bytes ( 8192 , 0 )

- [`src/platform/win32.ml:1919`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1953`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1987`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 191 — 3 occurrences</summary>

    _write_u32 ( ofn , 96 , 0x00080000 | 0x00001000 | 0x00000800 | 0x00000008 | 0x00000004 )
    ok = GetOpenFileNameW ( ofn )
    result = ""
    if ok then
    buf = bytes ( 8192 , 0 )
    RtlMoveMemoryFromPtr ( buf , file_buf , 8192 )

- [`src/platform/win32.ml:1920`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1954`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1988`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 192 — 3 occurrences</summary>

    ok = GetOpenFileNameW ( ofn )
    result = ""
    if ok then
    buf = bytes ( 8192 , 0 )
    RtlMoveMemoryFromPtr ( buf , file_buf , 8192 )
    decoded = decode16Z ( buf )

- [`src/platform/win32.ml:1921`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1955`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1989`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 193 — 3 occurrences</summary>

    result = ""
    if ok then
    buf = bytes ( 8192 , 0 )
    RtlMoveMemoryFromPtr ( buf , file_buf , 8192 )
    decoded = decode16Z ( buf )
    if typeof ( decoded ) == "string" then result = decoded end if

- [`src/platform/win32.ml:1922`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1956`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1990`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 194 — 3 occurrences</summary>

    if ok then
    buf = bytes ( 8192 , 0 )
    RtlMoveMemoryFromPtr ( buf , file_buf , 8192 )
    decoded = decode16Z ( buf )
    if typeof ( decoded ) == "string" then result = decoded end if
    end if

- [`src/platform/win32.ml:1923`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1957`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1991`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 195 — 3 occurrences</summary>

    buf = bytes ( 8192 , 0 )
    RtlMoveMemoryFromPtr ( buf , file_buf , 8192 )
    decoded = decode16Z ( buf )
    if typeof ( decoded ) == "string" then result = decoded end if
    end if
    GlobalFree ( file_buf )

- [`src/platform/win32.ml:1924`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1958`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1992`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 196 — 3 occurrences</summary>

    RtlMoveMemoryFromPtr ( buf , file_buf , 8192 )
    decoded = decode16Z ( buf )
    if typeof ( decoded ) == "string" then result = decoded end if
    end if
    GlobalFree ( file_buf )
    _wide_free ( filter )

- [`src/platform/win32.ml:1925`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1959`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1993`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 197 — 3 occurrences</summary>

    decoded = decode16Z ( buf )
    if typeof ( decoded ) == "string" then result = decoded end if
    end if
    GlobalFree ( file_buf )
    _wide_free ( filter )
    _wide_free ( title )

- [`src/platform/win32.ml:1926`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1960`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1994`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 198 — 3 occurrences</summary>

    if typeof ( decoded ) == "string" then result = decoded end if
    end if
    GlobalFree ( file_buf )
    _wide_free ( filter )
    _wide_free ( title )
    return result

- [`src/platform/win32.ml:1927`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1961`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1995`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 199 — 3 occurrences</summary>

    end if
    GlobalFree ( file_buf )
    _wide_free ( filter )
    _wide_free ( title )
    return result
    end function

- [`src/platform/win32.ml:1928`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1962`](File-src-platform-win32-ml-830830664.md)
- [`src/platform/win32.ml:1996`](File-src-platform-win32-ml-830830664.md)

</details>

<details>
<summary>Clone 200 — 2 occurrences</summary>

    end if
    end while
    win . sleep_ms ( 15 )
    end while
    desktop . finishDialog ( dlg )
    win . focus_control ( st . editor )

- [`src/ui/debug_inspector.ml:119`](File-src-ui-debug-inspector-ml-562643997.md)
- [`src/ui/debug_inspector.ml:295`](File-src-ui-debug-inspector-ml-562643997.md)

</details>


## Definitions

- **Cognitive complexity:** decision complexity weighted by nesting; logical `and`/`or` operators add one.
- **Cyclomatic complexity:** one plus decisions from conditions, loops, switch cases, and logical `and`/`or` operators.
- **Documentation coverage:** percentage of documented API summaries, parameter contracts, fields, constants, globals, and enum variants. Empty categories report 100% and do not affect the overall ratio.
- **Halstead metrics:** operators and operands are counted from MiniLang lexical tokens. Estimated defects are volume divided by 3,000.
- **Maintainability index:** normalized 0–100 index based on Halstead volume, cyclomatic complexity, and source lines. Project MI is source-line weighted across files.
- **SLOC:** non-empty lines containing MiniLang tokens after conditional preprocessing; comment-only lines are excluded.
