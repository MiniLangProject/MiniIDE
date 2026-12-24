// Copyright 2026 Nils Kopal
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//     http://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.

//! Native MiniIDE window, commands, editor layout, project tools, and debugger integration.

import std.fs as fs
import std.string as s
import std.process as process
import std.encoding.base64 as b64
#if TARGET_OS == "linux"
import "platform/gtk.ml" as win
#else
import "platform/win32.ml" as win
#endif
import "ui/desktop.ml" as desktop
import "ui/designer.ml" as designer
import "build/gui_project.ml" as gui_build
import "ui/debug_inspector.ml" as debugger_ui
import "ui/refactor.ml" as refactor_ui
import "ui/git_workbench.ml" as workbench
import "ui/choices.ml" as choices
import "editor/session.ml" as session
import "editor/viewport.ml" as viewport
import "ui/terminal.ml" as terminal
import "ui/output.ml" as transcript
import "ui/preferences.ml" as prefs
import "ui/workspace.ml" as workspace
import "ui/toolbar.ml" as toolbar
import "editor/actions.ml" as gestures
import "editor/typing.ml" as typing
import "editor/tools.ml" as edit_tools
import "ui/editor_search.ml" as edit_search
import MiniGuiLib.minigui as gui
import "project/sdk.ml" as sdk
import "project/project.ml" as project_model
import "project/rename.ml" as root_rename
import "project/config.ml" as project_config
import "project/templates.ml" as templates
import "build/build_service.ml" as build_service
import "lang/syntax.ml" as syntax
import "help/language.ml" as help_lang
import "ai/assistant.ml" as assistant
import "ai/provider.ml" as ai_provider
import "ui/theme.ml" as theme
import "ui/markdown.ml" as markdown
import "ui/asset_preview.ml" as asset_preview
import "ui/commands.ml" as commands
import "lang/intellisense.ml" as hints
import "ui/intelli.ml" as hints_ui
import "lang/symbols.ml" as symbols
import "lang/index.ml" as lang_index
import "lang/service.ml" as lang_service
import "git/repository.ml" as git_repository
import "git/status.ml" as git_status
import "git/index.ml" as git_index
import "git/commit.ml" as git_commit
import "git/diff.ml" as git_diff
import "git/history.ml" as git_history
import "diagnostics/logging.ml" as diagnostic_log

/// Represents the app state data used by the main module.
struct AppState
  /// Stores the hwnd value associated with app state.
  hwnd,
  /// Stores the main menu value associated with app state.
  main_menu,
  /// Stores the file menu value associated with app state.
  file_menu,
  /// Stores the edit menu value associated with app state.
  edit_menu,
  /// Stores the nav menu value associated with app state.
  nav_menu,
  /// Stores the config menu value associated with app state.
  config_menu,
  /// Stores the help menu value associated with app state.
  help_menu,
  /// MiniGui workspace commands and dock geometry.
  chrome,
  /// Stores the tree images value associated with app state.
  tree_images,
  /// Stores the tree value associated with app state.
  tree,
  /// Stores the tabbar value associated with app state.
  tabbar,
  /// Stores the line numbers value associated with app state.
  line_numbers,
  /// Stores the editor value associated with app state.
  editor,
  /// Stores the code editor value associated with app state.
  code_editor,
  /// Stores the log value associated with app state.
  log,
  /// Stores the panel title value associated with app state.
  panel_title,
  /// Stores the result list value associated with app state.
  result_list,
  /// Stores the autocomplete list value associated with app state.
  autocomplete_list,
  /// Stores the assistant output value associated with app state.
  assistant_output,
  /// Stores the assistant input value associated with app state.
  assistant_input,
  /// Stores the assistant send value associated with app state.
  assistant_send,
  /// Start a new MiniLLM conversation.
  assistant_new,
  /// Background MiniLLM session.
  agent,
  /// Stores the status value associated with app state.
  status,
  /// Stores the font ui value associated with app state.
  font_ui,
  /// Stores the font code value associated with app state.
  font_code,
  /// Stores the project value associated with app state.
  project,
  /// Stores the compiler path value associated with app state.
  compiler_path,
  /// Stores the build keep going value associated with app state.
  build_keep_going,
  /// Stores the build max errors value associated with app state.
  build_max_errors,
  /// Stores the build subsystem value associated with app state.
  build_subsystem,
  /// Stores the build extra args value associated with app state.
  build_extra_args,
  /// Stores the build profile value associated with app state.
  build_profile,
  /// Stores the theme mode value associated with app state.
  theme_mode,
  /// Stores the assistant config value associated with app state.
  assistant_config,
  /// Stores the assistant transcript value associated with app state.
  assistant_transcript,
  /// Stores the tree handles value associated with app state.
  tree_handles,
  /// Stores the tree paths value associated with app state.
  tree_paths,
  /// Stores the tree is dir value associated with app state.
  tree_is_dir,
  /// Stores the open files value associated with app state.
  open_files,
  /// Stores the open texts value associated with app state.
  open_texts,
  /// Stores the open saved texts value associated with app state.
  open_saved_texts,
  /// Stores the open dirty value associated with app state.
  open_dirty,
  /// Stores the open undo value associated with app state.
  open_undo,
  /// Stores the open redo value associated with app state.
  open_redo,
  /// Stores the open folds value associated with app state.
  open_folds,
  /// Stores the open markdown sources value associated with app state.
  open_markdown_sources,
  /// Stores the open markdown docs value associated with app state.
  open_markdown_docs,
  /// Stores the open markdown views value associated with app state.
  open_markdown_views,
  /// Stores the open markdown view sources value associated with app state.
  open_markdown_view_sources,
  /// Stores the open markdown view themes value associated with app state.
  open_markdown_view_themes,
  /// Stores the active tab value associated with app state.
  active_tab,
  /// Stores the current file value associated with app state.
  current_file,
  /// Stores the current sel value associated with app state.
  current_sel,
  /// Stores the nav back value associated with app state.
  nav_back,
  /// Stores the nav forward value associated with app state.
  nav_forward,
  /// Stores the bookmarks value associated with app state.
  bookmarks,
  /// Stores the last editor text value associated with app state.
  last_editor_text,
  /// Stores the last highlight text value associated with app state.
  last_highlight_text,
  /// Stores the last highlight first line value associated with app state.
  last_highlight_first_line,
  /// Stores the last edit ms value associated with app state.
  last_edit_ms,
  /// Stores the last undo ms value associated with app state.
  last_undo_ms,
  /// Stores the highlight pending value associated with app state.
  highlight_pending,
  /// Stores the last line numbers text value associated with app state.
  last_line_numbers_text,
  /// Stores the last line numbers count value associated with app state.
  last_line_numbers_count,
  /// Stores the last status text value associated with app state.
  last_status_text,
  /// Stores the last first visible line value associated with app state.
  last_first_visible_line,
  /// Stores the last scroll ms value associated with app state.
  last_scroll_ms,
  /// Stores the line numbers pending value associated with app state.
  line_numbers_pending,
  /// Stores the last w value associated with app state.
  last_w,
  /// Stores the last h value associated with app state.
  last_h,
  /// Stores the prev keys value associated with app state.
  prev_keys,
  /// Stores the context tab value associated with app state.
  context_tab,
  /// Stores the file clipboard path value associated with app state.
  file_clipboard_path,
  /// Stores the last context ms value associated with app state.
  last_context_ms,
  /// Stores the last search text value associated with app state.
  last_search_text,
  /// Stores the result mode value associated with app state.
  result_mode,
  /// Stores the result files value associated with app state.
  result_files,
  /// Stores the result lines value associated with app state.
  result_lines,
  /// Stores the result cols value associated with app state.
  result_cols,
  /// Stores the autocomplete items value associated with app state.
  autocomplete_items,
  /// Stores the autocomplete prefix value associated with app state.
  autocomplete_prefix,
  /// Stores the build job value associated with app state.
  build_job,
  /// Stores the build mode value associated with app state.
  build_mode,
  /// Stores the build running value associated with app state.
  build_running,
  /// Stores the build last log value associated with app state.
  build_last_log,
  /// Stores the build log prefix value associated with app state.
  build_log_prefix,
  /// Stores the build last poll ms value associated with app state.
  build_last_poll_ms,
  /// Stores the live diagnostics text value associated with app state.
  live_diagnostics_text,
  /// Stores the live diagnostics key value associated with app state.
  live_diagnostics_key,
  /// Stores the last live diagnostics ms value associated with app state.
  last_live_diagnostics_ms,
  /// Stores the running value associated with app state.
  running,
  /// Last individually selected test file.
  test_case_file,
  /// Last individually selected test function.
  test_case_name,
  /// Source line of the selected test function.
  test_case_line,
  /// Whether the last individual test failed.
  test_case_failed,
  /// Individual test results collected during the current project session.
  test_result_rows,
  /// Source files for collected test results.
  test_result_files,
  /// Source lines for collected test results.
  test_result_lines,
  /// Source columns for collected test results.
  test_result_cols,
  /// Files of individual test cases currently failing.
  test_failed_files,
  /// Names of individual test cases currently failing.
  test_failed_names,
  /// Source lines of individual test cases currently failing.
  test_failed_lines,
  /// Files queued for a rerun of failed cases.
  test_rerun_files,
  /// Names queued for a rerun of failed cases.
  test_rerun_names,
  /// Source lines queued for a rerun of failed cases.
  test_rerun_lines,
  /// Source breakpoint keys for the current project.
  debug_breakpoints,
  /// Last debugger event already handled by the editor.
  debug_last_event,
  /// Current stopped source file.
  debug_file,
  /// Current stopped source line.
  debug_line,
  /// Instrumented call stack at the current stop.
  debug_stack,
  /// Runtime scalar previews at the current stop.
  debug_values,
  /// Whether the debugged program waits at a source probe.
  debug_paused,
  /// Switchable bottom output panel state.
  panel,
end struct

/// Saved list content for one bottom-panel tab.
struct PanelView
  /// Navigation mode associated with the rows.
  mode,
  /// Caption shown above the rows.
  title,
  /// Visible result rows.
  rows,
  /// Source paths opened from rows.
  files,
  /// Source lines opened from rows.
  lines,
  /// Source columns opened from rows.
  cols,
end struct

/// Controls, saved views, and recovery counters for the bottom panel.
struct PanelState
  /// Tab button handles.
  tabs,
  /// Read-only structured event log control.
  activity,
  /// Active bottom tab index.
  active,
  /// Last console text, retained while another tab is visible.
  console_text,
  /// Saved Problems, Git, and Results views.
  views,
  /// Last repeated error signature.
  last_error,
  /// Count of identical consecutive errors.
  error_repeats,
  /// Failing background phases disabled until restart.
  disabled_phases,
  /// Project diagnostic log path.
  log_path,
end struct

/// Represents the fold range data used by the main module.
struct FoldRange
  /// Stores the start line value associated with fold range.
  start_line,
  /// Stores the end line value associated with fold range.
  end_line,
end struct

/// Represents the compile settings controls data used by the main module.
struct CompileSettingsControls
  /// Stores the dlg value associated with compile settings controls.
  dlg,
  /// Stores the entry edit value associated with compile settings controls.
  entry_edit,
  /// Stores the output edit value associated with compile settings controls.
  output_edit,
  /// Stores the test entry edit value associated with compile settings controls.
  test_entry_edit,
  /// Stores the run args edit value associated with compile settings controls.
  run_args_edit,
  /// Stores the working dir edit value associated with compile settings controls.
  working_dir_edit,
  /// Stores the compiler edit value associated with compile settings controls.
  compiler_edit,
  /// Stores the max edit value associated with compile settings controls.
  max_edit,
  /// Stores the extra edit value associated with compile settings controls.
  extra_edit,
end struct

/// Represents the compile settings values data used by the main module.
struct CompileSettingsValues
  /// Stores the entry value associated with compile settings values.
  entry,
  /// Stores the output value associated with compile settings values.
  output,
  /// Stores the test entry value associated with compile settings values.
  test_entry,
  /// Stores the run args value associated with compile settings values.
  run_args,
  /// Stores the working dir value associated with compile settings values.
  working_dir,
  /// Stores the compiler value associated with compile settings values.
  compiler,
  /// Stores the max text value associated with compile settings values.
  max_text,
  /// Stores the extra args value associated with compile settings values.
  extra_args,
end struct

/// Represents the nav location data used by the main module.
struct NavLocation
  /// Stores the file value associated with nav location.
  file,
  /// Stores the line value associated with nav location.
  line,
  /// Stores the col value associated with nav location.
  col,
end struct

/// Defines the max tabs constant used by the main module.
const MAX_TABS = 32
/// Defines the max undo constant used by the main module.
const MAX_UNDO = 80
/// Defines the undo group ms constant used by the main module.
const UNDO_GROUP_MS = 900
/// Defines the edit sync idle ms constant used by the main module.
const EDIT_SYNC_IDLE_MS = 85
/// Defines the live diagnostics idle ms constant used by the main module.
const LIVE_DIAGNOSTICS_IDLE_MS = 850
/// Defines the highlight visible lines constant used by the main module.
const HIGHLIGHT_VISIBLE_LINES = 56
/// Defines the context suppress ms constant used by the main module.
const CONTEXT_SUPPRESS_MS = 650
/// Defines the context force dup ms constant used by the main module.
const CONTEXT_FORCE_DUP_MS = 120

/// Defines the id project tree constant used by the main module.
const ID_PROJECT_TREE = 1000
/// Defines the id editor tabs constant used by the main module.
const ID_EDITOR_TABS = 1005
/// Defines the id result list constant used by the main module.
const ID_RESULT_LIST = 1090
/// Defines the id autocomplete list constant used by the main module.
const ID_AUTOCOMPLETE_LIST = 1091
/// Bottom output tab command IDs.
const ID_PANEL_BUILD = 1777
const ID_PANEL_CONSOLE = 1130
const ID_PANEL_ACTIVITY = 1131
const ID_PANEL_PROBLEMS = 1132
const ID_PANEL_GIT = 1133
const ID_PANEL_RESULTS = 1134
const ID_PANEL_ASSISTANT = 1135
/// Read-only structured activity log control.
const ID_ACTIVITY_LOG = 1136
/// Defines the id file open project constant used by the main module.
const ID_FILE_OPEN_PROJECT = 1006
/// Defines the id file save constant used by the main module.
const ID_FILE_SAVE = 1001
/// Defines the id file build constant used by the main module.
const ID_FILE_BUILD = 1002
/// Defines the id file reload constant used by the main module.
const ID_FILE_RELOAD = 1003
/// Defines the id file exit constant used by the main module.
const ID_FILE_EXIT = 1004
/// Defines the id file run constant used by the main module.
const ID_FILE_RUN = 1007
/// Defines the id file new project constant used by the main module.
const ID_FILE_NEW_PROJECT = 1008
/// Open a MiniGui designer window.
const ID_DESIGNER = 1700
const ID_NEW_FORM = 1730
const ID_EXTRACT_VARIABLE = 1731
const ID_EXTRACT_FUNCTION = 1732
const ID_ORGANIZE_IMPORTS = 1733
const ID_DEBUG_OVER = 1740
const ID_DEBUG_OUT = 1741
const ID_DEBUG_INSPECT = 1742
const ID_DEBUG_CONDITION = 1743
/// Defines the id file test constant used by the main module.
const ID_FILE_TEST = 1009
/// Defines the id file clean constant used by the main module.
const ID_FILE_CLEAN = 1040
/// Defines the id file rebuild constant used by the main module.
const ID_FILE_REBUILD = 1041
/// Defines the id file stop constant used by the main module.
const ID_FILE_STOP = 1042
/// Defines the id file quick open constant used by the main module.
const ID_FILE_QUICK_OPEN = 1056
/// Defines the id edit cut constant used by the main module.
const ID_EDIT_CUT = 1010
/// Defines the id edit copy constant used by the main module.
const ID_EDIT_COPY = 1011
/// Defines the id edit paste constant used by the main module.
const ID_EDIT_PASTE = 1012
/// Defines the id edit undo constant used by the main module.
const ID_EDIT_UNDO = 1013
/// Defines the id edit redo constant used by the main module.
const ID_EDIT_REDO = 1014
/// Defines the id config compiler select constant used by the main module.
const ID_CONFIG_COMPILER_SELECT = 1015
/// Defines the id config compiler reset constant used by the main module.
const ID_CONFIG_COMPILER_RESET = 1016
/// Defines the id config show constant used by the main module.
const ID_CONFIG_SHOW = 1017
/// Defines the id config reload constant used by the main module.
const ID_CONFIG_RELOAD = 1018
/// Defines the id config toggle keep going constant used by the main module.
const ID_CONFIG_TOGGLE_KEEP_GOING = 1019
/// Defines the id config toggle subsystem constant used by the main module.
const ID_CONFIG_TOGGLE_SUBSYSTEM = 1021
/// Defines the id config toggle max errors constant used by the main module.
const ID_CONFIG_TOGGLE_MAX_ERRORS = 1022
/// Defines the id help about constant used by the main module.
const ID_HELP_ABOUT = 1020
/// Defines the id help language constant used by the main module.
const ID_HELP_LANGUAGE = 1023
/// Defines the id help language search constant used by the main module.
const ID_HELP_LANGUAGE_SEARCH = 1045
/// Defines the id config compile settings constant used by the main module.
const ID_CONFIG_COMPILE_SETTINGS = 1024
/// Defines the id config profile debug constant used by the main module.
const ID_CONFIG_PROFILE_DEBUG = 1043
/// Defines the id config profile release constant used by the main module.
const ID_CONFIG_PROFILE_RELEASE = 1044
/// Defines the id config theme light constant used by the main module.
const ID_CONFIG_THEME_LIGHT = 1046
/// Defines the id config theme dark constant used by the main module.
const ID_CONFIG_THEME_DARK = 1047
/// Defines the id nav outline constant used by the main module.
const ID_NAV_OUTLINE = 1030
/// Defines the id nav search word constant used by the main module.
const ID_NAV_SEARCH_WORD = 1031
/// Defines the id nav problems constant used by the main module.
const ID_NAV_PROBLEMS = 1032
/// Defines the id nav project index constant used by the main module.
const ID_NAV_PROJECT_INDEX = 1048
/// Defines the id nav find references constant used by the main module.
const ID_NAV_FIND_REFERENCES = 1049
/// Defines the id nav project symbols constant used by the main module.
const ID_NAV_PROJECT_SYMBOLS = 1050
/// Defines the id nav goto symbol constant used by the main module.
const ID_NAV_GOTO_SYMBOL = 1051
/// Defines the id command palette constant used by the main module.
const ID_COMMAND_PALETTE = 1052
/// Defines the id nav workspace health constant used by the main module.
const ID_NAV_WORKSPACE_HEALTH = 1053
/// Defines the id nav todos constant used by the main module.
const ID_NAV_TODOS = 1054
/// Defines the id nav test explorer constant used by the main module.
const ID_NAV_TEST_EXPLORER = 1055
/// Defines the id nav import graph constant used by the main module.
const ID_NAV_IMPORT_GRAPH = 1057
/// Defines the id nav call hierarchy constant used by the main module.
const ID_NAV_CALL_HIERARCHY = 1058
/// Defines the id nav symbol info constant used by the main module.
const ID_NAV_SYMBOL_INFO = 1059
/// Defines the id nav code inspections constant used by the main module.
const ID_NAV_CODE_INSPECTIONS = 1060
/// Defines the id nav related tests constant used by the main module.
const ID_NAV_RELATED_TESTS = 1061
/// Defines the id edit rename symbol constant used by the main module.
const ID_EDIT_RENAME_SYMBOL = 1062
/// Defines the id file test current constant used by the main module.
const ID_FILE_TEST_CURRENT = 1063
/// Defines the id file test related constant used by the main module.
const ID_FILE_TEST_RELATED = 1064
/// Defines the id file recent files constant used by the main module.
const ID_FILE_RECENT_FILES = 1065
/// Defines the id nav back constant used by the main module.
const ID_NAV_BACK = 1066
/// Defines the id nav forward constant used by the main module.
const ID_NAV_FORWARD = 1067
/// Defines the id nav toggle bookmark constant used by the main module.
const ID_NAV_TOGGLE_BOOKMARK = 1068
/// Defines the id nav bookmarks constant used by the main module.
const ID_NAV_BOOKMARKS = 1069
/// Defines the id nav next bookmark constant used by the main module.
const ID_NAV_NEXT_BOOKMARK = 1070
/// Defines the id nav prev bookmark constant used by the main module.
const ID_NAV_PREV_BOOKMARK = 1071
/// Defines the id nav file structure constant used by the main module.
const ID_NAV_FILE_STRUCTURE = 1072
/// Defines the id nav reveal active file constant used by the main module.
const ID_NAV_REVEAL_ACTIVE_FILE = 1073
/// Defines the id file save all constant used by the main module.
const ID_FILE_SAVE_ALL = 1074
/// Defines the MiniPixels validation command.
const ID_PIXELS_VALIDATE = 1081
/// Defines the MiniPixels pack command.
const ID_PIXELS_PACK = 1082
/// Defines the MiniPixels build command.
const ID_PIXELS_BUILD = 1083
/// Defines the MiniPixels run command.
const ID_PIXELS_RUN = 1084
/// Defines the MiniPixels asset catalog command.
const ID_PIXELS_CATALOG = 1085
/// Defines the MiniPixels visual gallery command.
const ID_PIXELS_PREVIEW = 1086
/// Defines the MiniDoc generation command.
const ID_MINIDOC_GENERATE = 1087
/// Defines the MiniDoc documentation view command.
const ID_MINIDOC_VIEW = 1088
/// Defines the self-hosted compiler selection command.
const ID_CONFIG_COMPILER_ML = 1089
/// Defines the active-file variable preview command.
const ID_NAV_VARIABLES = 1093
/// Defines the id edit select all constant used by the main module.
const ID_EDIT_SELECT_ALL = 1075
/// Defines the id file close tab constant used by the main module.
const ID_FILE_CLOSE_TAB = 1076
const ID_FILE_TEST_SELECTED = 1094
const ID_FILE_TEST_RERUN_FAILED = 1095
const ID_DEBUG_START = 1110
const ID_DEBUG_TOGGLE_BREAKPOINT = 1111
const ID_DEBUG_CONTINUE = 1112
const ID_DEBUG_STEP = 1113
const ID_DEBUG_STACK = 1114
const ID_DEBUG_VARIABLES = 1115
const ID_DEBUG_BREAKPOINTS = 1116
/// Start a source-level session using compiler-emitted DWARF records.
const ID_DEBUG_NATIVE = 1117
const ID_DEBUG_NATIVE_LOCALS = 1776
const ID_GIT_STATUS = 1120
const ID_GIT_DIFF_WORKING = 1121
const ID_GIT_DIFF_STAGED = 1122
const ID_GIT_STAGE = 1123
const ID_GIT_UNSTAGE = 1124
const ID_GIT_COMMIT = 1125
const ID_GIT_HISTORY = 1126
const ID_GIT_VISUAL = 1750
const ID_GIT_STAGED_VIEW = 1751
const ID_GIT_BRANCHES = 1752
const ID_GIT_BROWSER = 1753
const ID_GIT_CONFLICTS = 1754
const ID_GIT_RESOLVED = 1755
const ID_GIT_FETCH = 1756
const ID_GIT_PUSH = 1757
const ID_GIT_MERGE = 1758
const ID_GIT_REBASE = 1759
const ID_GIT_FORCE = 1775
const ID_LAYOUT = 1760
const ID_MINIMAP = 1761
const ID_KEYS = 1762
const ID_GIT_MESSAGE_EDIT = 1127
const ID_GIT_MESSAGE_OK = 1128
const ID_GIT_MESSAGE_CANCEL = 1129
/// Defines the id edit complete constant used by the main module.
const ID_EDIT_COMPLETE = 1033
/// Defines the id edit format constant used by the main module.
const ID_EDIT_FORMAT = 1034
/// Defines the id help welcome constant used by the main module.
const ID_HELP_WELCOME = 1035
/// Defines the id nav goto line constant used by the main module.
const ID_NAV_GOTO_LINE = 1036
/// Defines the id edit find constant used by the main module.
const ID_EDIT_FIND = 1037
/// Defines the id edit find next constant used by the main module.
const ID_EDIT_FIND_NEXT = 1038
/// Defines the id nav goto definition constant used by the main module.
const ID_NAV_GOTO_DEFINITION = 1039
/// Defines the id assistant panel constant used by the main module.
const ID_ASSISTANT_PANEL = 1077
/// Defines the id assistant send constant used by the main module.
const ID_ASSISTANT_SEND = 1078
/// Defines the id assistant context constant used by the main module.
const ID_ASSISTANT_CONTEXT = 1079
/// Defines the id config assistant settings constant used by the main module.
const ID_CONFIG_ASSISTANT_SETTINGS = 1080
/// Defines the id window minimize constant used by the main module.
const ID_WINDOW_MINIMIZE = 1101
/// Defines the id window maximize constant used by the main module.
const ID_WINDOW_MAXIMIZE = 1102
/// Defines the id window restore constant used by the main module.
const ID_WINDOW_RESTORE = 1103

/// Defines the id settings entry browse constant used by the main module.
const ID_SETTINGS_ENTRY_BROWSE = 1401
/// Defines the id settings compiler browse constant used by the main module.
const ID_SETTINGS_COMPILER_BROWSE = 1402
/// Defines the id settings keep going constant used by the main module.
const ID_SETTINGS_KEEP_GOING = 1403
/// Defines the id settings subsystem constant used by the main module.
const ID_SETTINGS_SUBSYSTEM = 1404
/// Defines the id settings ok constant used by the main module.
const ID_SETTINGS_OK = 1405
/// Defines the id settings cancel constant used by the main module.
const ID_SETTINGS_CANCEL = 1406
/// Defines the id settings entry edit constant used by the main module.
const ID_SETTINGS_ENTRY_EDIT = 1411
/// Defines the id settings output edit constant used by the main module.
const ID_SETTINGS_OUTPUT_EDIT = 1412
/// Defines the id settings compiler edit constant used by the main module.
const ID_SETTINGS_COMPILER_EDIT = 1413
/// Defines the id settings max edit constant used by the main module.
const ID_SETTINGS_MAX_EDIT = 1414
/// Defines the id settings extra edit constant used by the main module.
const ID_SETTINGS_EXTRA_EDIT = 1415
/// Defines the id settings test edit constant used by the main module.
const ID_SETTINGS_TEST_EDIT = 1416
/// Defines the id settings run args edit constant used by the main module.
const ID_SETTINGS_RUN_ARGS_EDIT = 1417
/// Defines the id settings workdir edit constant used by the main module.
const ID_SETTINGS_WORKDIR_EDIT = 1418

/// Defines the id new project name edit constant used by the main module.
const ID_NEW_PROJECT_NAME_EDIT = 1501
/// Defines the id new project parent edit constant used by the main module.
const ID_NEW_PROJECT_PARENT_EDIT = 1502
/// Defines the id new project kind constant used by the main module.
const ID_NEW_PROJECT_KIND = 1503
/// Defines the id new project ok constant used by the main module.
const ID_NEW_PROJECT_OK = 1504
/// Defines the id new project cancel constant used by the main module.
const ID_NEW_PROJECT_CANCEL = 1505
/// Defines the id goto line edit constant used by the main module.
const ID_GOTO_LINE_EDIT = 1511
/// Defines the id goto line ok constant used by the main module.
const ID_GOTO_LINE_OK = 1512
/// Defines the id goto line cancel constant used by the main module.
const ID_GOTO_LINE_CANCEL = 1513
/// Defines the id find text edit constant used by the main module.
const ID_FIND_TEXT_EDIT = 1521
/// Defines the id find ok constant used by the main module.
const ID_FIND_OK = 1522
/// Defines the id find cancel constant used by the main module.
const ID_FIND_CANCEL = 1523
/// Defines the id rename text edit constant used by the main module.
const ID_RENAME_TEXT_EDIT = 1531
/// Defines the id rename ok constant used by the main module.
const ID_RENAME_OK = 1532
/// Defines the id rename cancel constant used by the main module.
const ID_RENAME_CANCEL = 1533
/// Defines the id help search text edit constant used by the main module.
const ID_HELP_SEARCH_TEXT_EDIT = 1541
/// Defines the id help search ok constant used by the main module.
const ID_HELP_SEARCH_OK = 1542
/// Defines the id help search cancel constant used by the main module.
const ID_HELP_SEARCH_CANCEL = 1543
/// Defines the id symbol search text edit constant used by the main module.
const ID_SYMBOL_SEARCH_TEXT_EDIT = 1551
/// Defines the id symbol search ok constant used by the main module.
const ID_SYMBOL_SEARCH_OK = 1552
/// Defines the id symbol search cancel constant used by the main module.
const ID_SYMBOL_SEARCH_CANCEL = 1553
/// Defines the id command search text edit constant used by the main module.
const ID_COMMAND_SEARCH_TEXT_EDIT = 1561
/// Defines the id command list constant used by the main module.
const ID_COMMAND_LIST = 1562
/// Defines the id command run constant used by the main module.
const ID_COMMAND_RUN = 1563
/// Defines the id command cancel constant used by the main module.
const ID_COMMAND_CANCEL = 1564
/// Defines the id quick open text edit constant used by the main module.
const ID_QUICK_OPEN_TEXT_EDIT = 1571
/// Defines the id quick open ok constant used by the main module.
const ID_QUICK_OPEN_OK = 1572
/// Defines the id quick open cancel constant used by the main module.
const ID_QUICK_OPEN_CANCEL = 1573
/// Defines the id ai provider edit constant used by the main module.
const ID_AI_PROVIDER_EDIT = 1591
/// Defines the id ai base url edit constant used by the main module.
const ID_AI_BASE_URL_EDIT = 1592
/// Defines the id ai key env edit constant used by the main module.
const ID_AI_KEY_ENV_EDIT = 1593
/// Defines the id ai model edit constant used by the main module.
const ID_AI_MODEL_EDIT = 1594
/// Defines the id ai tool mode edit constant used by the main module.
const ID_AI_TOOL_MODE_EDIT = 1595
/// Defines the id ai enabled constant used by the main module.
const ID_AI_ENABLED = 1596
/// Defines the id ai include tabs constant used by the main module.
const ID_AI_INCLUDE_TABS = 1597
/// Defines the id ai include project constant used by the main module.
const ID_AI_INCLUDE_PROJECT = 1598
/// Defines the id ai include help constant used by the main module.
const ID_AI_INCLUDE_HELP = 1599
/// Defines the id ai settings ok constant used by the main module.
const ID_AI_SETTINGS_OK = 1600
/// Defines the id ai settings cancel constant used by the main module.
const ID_AI_SETTINGS_CANCEL = 1601
/// Defines the id ai key mode constant used by the main module.
const ID_AI_KEY_MODE = 1603
/// Defines the id ai api key edit constant used by the main module.
const ID_AI_API_KEY_EDIT = 1604
/// Reset the MiniLLM conversation and any pending inference.
const ID_ASSISTANT_NEW = 1784

/// Defines the id ctx tab close constant used by the main module.
const ID_CTX_TAB_CLOSE = 1201
/// Defines the id ctx tab close others constant used by the main module.
const ID_CTX_TAB_CLOSE_OTHERS = 1202
/// Defines the id ctx tab close all constant used by the main module.
const ID_CTX_TAB_CLOSE_ALL = 1203
/// Defines the id ctx tree open constant used by the main module.
const ID_CTX_TREE_OPEN = 1210
/// Defines the id ctx tree new file constant used by the main module.
const ID_NEW_MODERN_FILE = 1440
const ID_NEW_MODERN_TEST = 1441
const ID_CTX_TREE_NEW_FILE = 1211
/// Defines the id ctx tree new folder constant used by the main module.
const ID_CTX_TREE_NEW_FOLDER = 1212
/// Defines the id ctx tree copy constant used by the main module.
const ID_CTX_TREE_COPY = 1213
/// Defines the id ctx tree paste constant used by the main module.
const ID_CTX_TREE_PASTE = 1214
/// Defines the id ctx tree rename constant used by the main module.
const ID_CTX_TREE_RENAME = 1215
/// Defines the id ctx tree delete constant used by the main module.
const ID_CTX_TREE_DELETE = 1216
/// Defines the id ctx tree new test constant used by the main module.
const ID_CTX_TREE_NEW_TEST = 1217
/// Defines the id ctx editor select all constant used by the main module.
const ID_CTX_EDITOR_SELECT_ALL = 1220
/// Defines the id ctx log copy constant used by the main module.
const ID_CTX_LOG_COPY = 1230
/// Defines the id ctx log select all constant used by the main module.
const ID_CTX_LOG_SELECT_ALL = 1231
/// Defines the id ctx log clear constant used by the main module.
const ID_CTX_LOG_CLEAR = 1232

/// Return true when a path is already absolute.
/// @param path Path of the file or directory used by the operation.
function _is_abs(path)
  if typeof(path) != "string" then return false end if
  if len(path) > 2 and path[1] == ":" then return true end if
  if s.startsWith(path, "\\") or s.startsWith(path, "/") then return true end if
  return false
end function

/// Resolve a possibly relative path against the project root.
/// @param root root value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
function _resolve(root, path)
  if _is_abs(path) then return path end if
  return project_model.path_join(root, path)
end function

/// Return the file name portion of a path.
/// @param path Path of the file or directory used by the operation.
function _basename(path)
  return project_model.basename(path)
end function

/// Return the index of a path in an array, or -1 when absent.
/// @param paths paths value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
function _path_index(paths, path)
  // Walk collections defensively because project data can be partially populated.
  if typeof(paths) != "array" then return -1 end if
  if typeof(path) != "string" then return -1 end if
  if len(paths) <= 0 then return -1 end if
  for i = 0 to len(paths) - 1
    if paths[i] == path then return i end if
  end for
  return -1
end function

/// Return true when a path refers to a built-in virtual document.
/// @param path Path of the file or directory used by the operation.
function _is_virtual_doc_path(path)
  return typeof(path) == "string" and s.startsWith(path, "miniide://")
end function

/// Return true when a path names a Markdown document.
/// @param path Path of the file or directory used by the operation.
function _is_markdown_path(path)
  if typeof(path) != "string" then return false end if
  lower = s.toLowerAscii(path)
  return s.endsWith(lower, ".md") or s.endsWith(lower, ".markdown")
end function

/// Return true when a tab path is read-only.
/// @param path Path of the file or directory used by the operation.
function _is_readonly_tab_path(path)
  return _is_virtual_doc_path(path)
end function

/// Return true when a tab shows generated editor text instead of editable source.
/// @param path Path of the file or directory used by the operation.
function _is_generated_editor_path(path)
  if _is_readonly_tab_path(path) then return true end if
  return _is_markdown_path(path)
end function

/// Return true when the active tab has unsaved changes.
/// @param st st value consumed by this operation.
function _active_dirty(st)
  if typeof(st.open_dirty) != "array" then return false end if
  if st.active_tab < 0 or st.active_tab >= len(st.open_dirty) then return false end if
  if st.active_tab < len(st.open_files) then
    if _is_generated_editor_path(st.open_files[st.active_tab]) then return false end if
  end if
  return st.open_dirty[st.active_tab]
end function

/// Return the saved text at the requested location.
/// @param st st value consumed by this operation.
/// @param idx idx value consumed by this operation.
function _saved_text_at(st, idx)
  if typeof(st.open_saved_texts) != "array" then return "" end if
  if idx < 0 or idx >= len(st.open_saved_texts) then return "" end if
  return st.open_saved_texts[idx]
end function

/// Update a tab dirty flag by comparing it with the saved snapshot.
/// @param st st value consumed by this operation.
/// @param idx idx value consumed by this operation.
function _set_dirty_from_saved(st, idx)
  if idx < 0 or idx >= len(st.open_texts) or idx >= len(st.open_dirty) then return st end if
  if idx < len(st.open_files) then
    if _is_generated_editor_path(st.open_files[idx]) then
      st.open_dirty[idx] = false
      return st
    end if
  end if
  st.open_dirty[idx] = st.open_texts[idx] != _saved_text_at(st, idx)
  return st
end function

/// Push a text snapshot onto an undo or redo stack.
/// @param stack stack value consumed by this operation.
/// @param text Text consumed by the operation.
function _push_snapshot(stack, text)
  // Walk collections defensively because project data can be partially populated.
  if typeof(stack) != "array" then stack = [] end if
  if typeof(text) != "string" then text = "" end if
  if len(stack) > 0 and stack[len(stack) - 1] == text then return stack end if
  stack = stack + [text]
  if len(stack) <= MAX_UNDO then return stack end if
  trimmed = []
  start = len(stack) - MAX_UNDO
  for i = start to len(stack) - 1
    trimmed = trimmed + [stack[i]]
  end for
  return trimmed
end function

/// Remove the top snapshot from an undo or redo stack.
/// @param stack stack value consumed by this operation.
function _pop_snapshot(stack)
  // Walk collections defensively because project data can be partially populated.
  if typeof(stack) != "array" or len(stack) <= 1 then return [] end if
  result_stack = []
  for i = 0 to len(stack) - 2
    result_stack = result_stack + [stack[i]]
  end for
  return result_stack
end function

_page = void

/// Clear cached syntax highlighting so it will be recomputed.
/// @param st st value consumed by this operation.
function _invalidate_highlight(st)
  global _page
  _page = void
  st.last_highlight_text = ""
  st.last_highlight_first_line = -1
  st.highlight_pending = true
  return st
end function

/// Record editor activity used for undo and dirty tracking.
/// @param st st value consumed by this operation.
function _record_edit_activity(st)
  now = win.ticks_ms()
  st.last_edit_ms = now
  st.highlight_pending = true
  st.line_numbers_pending = true
  return st
end function

/// Capture the current editor state on the undo stack when needed.
/// @param st st value consumed by this operation.
/// @param idx idx value consumed by this operation.
function _record_undo_snapshot(st, idx)
  if idx < 0 or idx >= len(st.open_texts) or idx >= len(st.open_undo) then return st end if
  now = win.ticks_ms()
  should_push = false
  if idx >= len(st.open_dirty) then
    should_push = true
  else if st.open_dirty[idx] == false then
    should_push = true
  else if st.last_undo_ms <= 0 then
    should_push = true
  else if now - st.last_undo_ms >= UNDO_GROUP_MS then
    should_push = true
  end if
  if should_push then
    st.open_undo[idx] = _push_snapshot(st.open_undo[idx], st.open_texts[idx])
    st.last_undo_ms = now
  end if
  return st
end function

/// Return true when a cached Markdown view handle is still a live window.
/// @param view view value consumed by this operation.
function _markdown_view_is_live(view)
  // MiniGui can return an integer native handle. Empty cache slots contain zero.
  if view is void or view == 0 then return false end if
  return win.is_alive(view)
end function

/// Create a hidden RichEdit view used to cache one rendered Markdown tab.
/// @param st st value consumed by this operation.
function _create_markdown_view(st)
  view = desktop.widget(st.hwnd, "output", 0, "", st.font_ui)
  if view is void then return view end if
  win.set_control_font(view, st.font_ui)
  win.edit_set_readonly(view, true)
#if TARGET_OS == "windows"
  win.edit_allow_large_text(view)
#endif
  desktop.visible(view, false)
  return view
end function

/// Destroy a cached Markdown view when its tab is removed.
/// @param view view value consumed by this operation.
function _destroy_markdown_view(view)
  if _markdown_view_is_live(view) then desktop.release(view) end if
end function

/// Destroy all cached Markdown views.
/// @param st st value consumed by this operation.
function _destroy_all_markdown_views(st)
  if typeof(st.open_markdown_views) != "array" then return st end if
  for each view in st.open_markdown_views
    _destroy_markdown_view(view)
  end for
  return st
end function

/// Ensure the Markdown view cache arrays match the open tab list.
/// @param st st value consumed by this operation.
function _ensure_markdown_view_slots(st)
  if typeof(st.open_markdown_views) != "array" then st.open_markdown_views = [] end if
  if typeof(st.open_markdown_view_sources) != "array" then st.open_markdown_view_sources = [] end if
  if typeof(st.open_markdown_view_themes) != "array" then st.open_markdown_view_themes = [] end if
  count = 0
  if typeof(st.open_files) == "array" then count = len(st.open_files) end if
  while len(st.open_markdown_views) < count
    st.open_markdown_views = st.open_markdown_views + [0]
  end while
  while len(st.open_markdown_view_sources) < count
    st.open_markdown_view_sources = st.open_markdown_view_sources + [""]
  end while
  while len(st.open_markdown_view_themes) < count
    st.open_markdown_view_themes = st.open_markdown_view_themes + [""]
  end while
  return st
end function

/// Hide every cached Markdown view except the requested tab.
/// @param st st value consumed by this operation.
/// @param keep_idx keep_idx value consumed by this operation.
function _hide_markdown_views_except(st, keep_idx)
  if typeof(st.open_markdown_views) != "array" then return st end if
  if len(st.open_markdown_views) == 0 then return st end if
  for i = 0 to len(st.open_markdown_views) - 1
    view = st.open_markdown_views[i]
    if i != keep_idx and _markdown_view_is_live(view) then desktop.visible(view, false) end if
  end for
  return st
end function

/// Mark one cached Markdown view stale without destroying the rendered document cache.
/// @param st st value consumed by this operation.
/// @param idx idx value consumed by this operation.
function _invalidate_markdown_view(st, idx)
  if idx < 0 then return st end if
  st = _ensure_markdown_view_slots(st)
  if idx < len(st.open_markdown_view_sources) then st.open_markdown_view_sources[idx] = "" end if
  if idx < len(st.open_markdown_view_themes) then st.open_markdown_view_themes[idx] = "" end if
  return st
end function

/// Mark the active tab dirty after a pending editor notification.
/// @param st st value consumed by this operation.
function _mark_active_dirty_pending(st)
  idx = st.active_tab
  if idx < 0 or idx >= len(st.open_files) or idx >= len(st.open_dirty) then return st end if
  if _is_generated_editor_path(st.open_files[idx]) then
    st.open_dirty[idx] = false
    win.edit_set_modified(st.editor, false)
    return st
  end if
  if st.open_dirty[idx] == false then
    st = _record_undo_snapshot(st, idx)
    st.open_redo[idx] = []
    st.open_dirty[idx] = true
    st.line_numbers_pending = true
    st = _refresh_tabs(st)
    _set_title(st)
  end if
  return st
end function

_compilerOutput = ""
_buildStart = 0

/// @internal
function _compiling(mode)
  return mode == "compile" or mode == "compile-run" or mode == "rebuild" or mode == "test-compile" or mode == "test-current-compile" or mode == "test-related-compile"
end function

/// Keep the latest compiler transcript available after a chained run or test.
/// @internal
function _compiler_log(st,value,activate)
  global _compilerOutput
  old = _compilerOutput
  _compilerOutput = value
  if activate then return _panel_activate(st,7) end if
  if st.panel.active != 7 then return st end if
  transcript.render(st,st.log,value,old,true)
  return st
end function

/// Update console output without switching the user's selected bottom tab.
/// @param st Current IDE state.
/// @param value Complete console output.
function _update_console(st, value)
  if typeof(value) != "string" then value = "" end if
  previous = st.panel.console_text
  st.panel.console_text = value
  if st.panel.active == 0 then transcript.render(st,st.log,value,previous,true) end if
  return st
end function

/// Select and restore one of the persistent bottom views.
/// @param st Current IDE state.
/// @param tab Tab index: Console, Log, Problems, Git, Results, or Assistant.
function _panel_activate(st, tab)
  global _compilerOutput
  if typeof(st.panel) != "struct" or tab < 0 or tab > 7 then return st end if
  st.panel.active = tab
  // Keep the selected view mapped while updating its contents.
  desktop.visible(st.log, tab == 0 or tab == 7)
  desktop.visible(st.panel.activity, tab == 1)
  desktop.visible(st.panel_title, tab >= 2 and tab < 6)
  terminal.show(tab == 6)
  desktop.visible(st.result_list, tab >= 2 and tab < 5)
  desktop.visible(st.assistant_output, tab == 5)
  desktop.visible(st.assistant_input, tab == 5)
  desktop.visible(st.assistant_send, tab == 5)
  desktop.visible(st.assistant_new, tab == 5)
  st = _hide_autocomplete(st)
  if tab == 0 then
    st.result_mode = "log"
    transcript.render(st,st.log,st.panel.console_text)
  else if tab == 7 then
    st.result_mode = "log"
    transcript.render(st,st.log,_compilerOutput)
  else if tab == 1 then
    st.result_mode = "activity"
    events = try(diagnostic_log.recent(st.panel.log_path))
    if typeof(events) == "error" then events = "Diagnostic log could not be read." end if
    transcript.render(st,st.panel.activity,events)
  else if tab == 5 then
    st.result_mode = "assistant"
    win.set_window_text(st.panel_title, "Assistant")
    win.set_window_text(st.assistant_output, st.assistant_transcript)
  else if tab == 6 then
    st.result_mode = "terminal"
  else
    view = st.panel.views[tab]
    st.result_mode = view.mode
    st.result_files = view.files
    st.result_lines = view.lines
    st.result_cols = view.cols
    win.set_window_text(st.panel_title, view.title)
    win.listbox_reset(st.result_list)
    if len(view.rows) > 0 then
      for i = 0 to len(view.rows) - 1
        win.listbox_add(st.result_list, view.rows[i])
      end for
      win.listbox_setsel(st.result_list, 0)
    end if
  end if
  workspace.panelSelection(st)
  return st
end function

/// Replace the console output and switch to its tab.
/// @param st Current IDE state.
/// @param text Complete console text.
function _set_log(st, text)
  st.panel.console_text = text
  return _panel_activate(st, 0)
end function

/// Record one durable event and update the Log tab if it is visible.
/// @param st Current IDE state.
/// @param level INFO, WARN, or ERROR.
/// @param component Subsystem name.
/// @param message Short event description.
function _record_event(st, level, component, message)
  if typeof(st.panel) != "struct" then return st end if
  written = try(diagnostic_log.append(st.panel.log_path, level, component, message))
  if typeof(st.panel) == "struct" and st.panel.active == 1 then
    events = try(diagnostic_log.recent(st.panel.log_path))
    if typeof(events) == "error" then events = "Diagnostic log could not be read." end if
    refreshed = try(transcript.render(st,st.panel.activity,events,"",true))
  end if
  return st
end function

/// Return whether a recovery phase is already disabled.
/// @param phases Disabled phase names.
/// @param name Phase to find.
function _has_disabled_phase(phases, name)
  if typeof(phases) != "array" or len(phases) == 0 then return false end if
  for i = 0 to len(phases) - 1
    if phases[i] == name then return true end if
  end for
  return false
end function

/// Keep the IDE responsive after a failed UI operation and preserve diagnostics.
/// @param st Last usable IDE state.
/// @param phase Operation that failed.
/// @param err Caught MiniLang error.
function _recover_error(st, phase, err)
  details = try(diagnostic_log.errorText(err))
  if typeof(details) != "string" then details = "Unknown error" end if
  signature = phase + " " + details
  if signature == st.panel.last_error then
    st.panel.error_repeats = st.panel.error_repeats + 1
  else
    st.panel.last_error = signature
    st.panel.error_repeats = 1
  end if
  if st.panel.error_repeats == 1 or st.panel.error_repeats == 3 then
    st = _record_event(st, "ERROR", phase, details + " repeat=" + st.panel.error_repeats)
  end if
  if st.panel.error_repeats >= 3 and phase != "messages" and _has_disabled_phase(st.panel.disabled_phases, phase) == false then
    st.panel.disabled_phases = st.panel.disabled_phases + [phase]
    st = _record_event(st, "WARN", phase, "Disabled after repeated errors; restart MiniIDE to retry")
  end if
  status_updated = try(win.set_window_text(st.status, "Error in " + phase + " - see Log"))
  if st.panel.error_repeats == 1 then
    shown = try(_panel_activate(st, 1))
    if typeof(shown) == "struct" then st = shown end if
  end if
  return st
end function

/// Return whether a repeatedly failing background phase is disabled.
/// @param st Current IDE state.
/// @param phase Background phase name.
function _phase_disabled(st, phase)
  return _has_disabled_phase(st.panel.disabled_phases, phase)
end function

/// Show result panel.
/// @param st st value consumed by this operation.
/// @param mode Mode selecting the requested behavior.
/// @param title Human-readable title presented to the user.
/// @param rows rows value consumed by this operation.
/// @param files files value consumed by this operation.
/// @param lines lines value consumed by this operation.
/// @param cols cols value consumed by this operation.
function _show_result_panel(st, mode, title, rows, files, lines, cols)
  // Walk collections defensively because project data can be partially populated.
  if typeof(mode) != "string" then mode = "results" end if
  if typeof(title) != "string" then title = "Results" end if
  if typeof(rows) != "array" then rows = [] end if
  if typeof(files) != "array" then files = [] end if
  if typeof(lines) != "array" then lines = [] end if
  if typeof(cols) != "array" then cols = [] end if
  tab = 4
  if mode == "problems" then tab = 2 end if
  if s.startsWith(mode, "git-") then tab = 3 end if
  st.panel.views[tab] = PanelView(mode, title, rows, files, lines, cols)
  return _panel_activate(st, tab)
end function

/// Append text to the assistant transcript.
/// @param st st value consumed by this operation.
/// @param role role value consumed by this operation.
/// @param text Text consumed by the operation.
function _assistant_append(st, role, text)
  if typeof(role) != "string" or role == "" then role = "Assistant" end if
  if typeof(text) != "string" then text = "" end if
  if typeof(st.assistant_transcript) != "string" then st.assistant_transcript = "" end if
  if st.assistant_transcript != "" then st.assistant_transcript = st.assistant_transcript + "\r\n\r\n" end if
  st.assistant_transcript = st.assistant_transcript + role + ":\r\n" + text
  return st
end function

/// Return the current assistant tool context assembled by the AI module.
/// @param st st value consumed by this operation.
function _assistant_tool_context(st)
  context = assistant.tool_context(st.project, _effective_compiler(st), st.assistant_config, st.current_file, st.open_files, st.open_dirty, st.active_tab, st.open_texts, st.build_last_log)
  if assistant.allowed(st.project.root, st.current_file) and not _active_is_markdown(st) then
    sel = win.edit_getsel(st.editor)
    if sel[0] != sel[1] then context = _assistant_selection_text(st) + "\n" + context end if
  end if
  return assistant.excerpt(context,8500)
end function

/// @internal
function _assistant_arg(args, name)
  for each pair in args
    if pair[0] == name then return pair[1] end if
  end for
  return ""
end function

/// @internal
function _assistant_tab(st, path)
  if len(st.open_files) == 0 then return -1 end if
  for i = 0 to len(st.open_files) - 1
    current = project_model.abspath(st.open_files[i])
#if TARGET_OS == "windows"
    if s.toLowerAscii(current) == s.toLowerAscii(path) then return i end if
#else
    if current == path then return i end if
#endif
  end for
  return -1
end function

/// Return true when assistant tools may modify project files.
/// @param st st value consumed by this operation.
function _assistant_write_tools_enabled(st)
  if typeof(st.assistant_config) != "struct" then return false end if
  mode = assistant.normalize_tool_mode(st.assistant_config.tool_mode)
  return mode == "write"
end function

/// Keep open editor state in sync after an assistant file write.
/// @param st st value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
/// @param text Text consumed by the operation.
function _assistant_sync_written_file(st, path, text)
  text = _normalize_editor_text(text)
  idx = _assistant_tab(st, path)
  if idx >= 0 then
    if idx < len(st.open_texts) then st.open_texts[idx] = text end if
    if idx < len(st.open_saved_texts) then st.open_saved_texts[idx] = text end if
    if idx < len(st.open_dirty) then st.open_dirty[idx] = false end if
    if idx == st.active_tab then
      st = _write_active_editor(st, text)
      st.last_editor_text = text
      win.edit_set_modified(st.editor, false)
      st = _invalidate_highlight(st)
      st.last_line_numbers_text = ""
    end if
  end if
  return _reload_tree_only(st)
end function

/// @internal
function _assistant_review(st, path, before, after)
  dlg = desktop.dialog("MiniLLM - Review change", 820, 560)
  if dlg is void then return false end if
  desktop.widget(dlg,"label",0,"Save to " + path + "?",st.font_ui,16,12,770,28)
  preview = desktop.widget(dlg,"output",0,"",st.font_code,16,48,770,402)
  win.set_window_text(preview,"--- Before\r\n" + before + "\r\n\r\n+++ After\r\n" + after)
  win.edit_setsel(preview,0,0)
  win.edit_scroll_caret(preview)
  reject = desktop.widget(dlg,"button",2310,"Reject",st.font_ui,490,464,140,36)
  accept = desktop.widget(dlg,"button",2311,"Save change",st.font_ui,644,464,142,36)
  desktop.show(dlg)
  win.focus_control(reject)
  action = -1
  while action == -1
    action = choices.poll(dlg,2310,[reject,accept])
  end while
  desktop.finishDialog(dlg)
  return action == 2311
end function

/// @internal
function _assistant_edit(st, call)
  global _workspace
  if not _assistant_write_tools_enabled(st) then return [st,"Read-only mode."] end if
  name = _assistant_arg(call.arguments,"path")
  path = assistant.resolve(st.project.root,name)
  if path == "" then return [st,"Denied: expected a relative project source or documentation file."] end if
  idx = _assistant_tab(st,path)
  if idx >= 0 and st.open_dirty[idx] then return [st,"Blocked: unsaved changes in " + name] end if
  exists = fs.exists(path)
  original = ""
  if exists then
    original = session.normalized(fs.readAllText(path))
    if idx >= 0 and original != _saved_text_at(st,idx) then return [st,"Blocked: file changed on disk."] end if
  else if idx >= 0 then return [st,"Blocked: file removed on disk."] end if
  before = original
  after = session.normalized(_assistant_arg(call.arguments,"content"))
  updated = after
  if call.name == "miniide_replace_in_project_file" then
    before = session.normalized(_assistant_arg(call.arguments,"old_text"))
    after = session.normalized(_assistant_arg(call.arguments,"new_text"))
    if before == "" then return [st,"Missing original text."] end if
    pos = s.indexOf(original,before,0)
    if pos < 0 then return [st,"Original text not found. Read the file again."] end if
    if s.indexOf(original,before,pos+1) >= 0 then return [st,"Ambiguous match. Include more surrounding text."] end if
    updated = s.replaceAll(original,before,after)
  end if
  if exists and updated == original then return [st,"Already up to date."] end if
  if not _assistant_review(st,name,before,after) then return [st,"User rejected the change. Do not retry."] end if
  if assistant.resolve(st.project.root,name) != path then return [st,"Path changed."] end if
  if exists then
    session.save(_workspace,path,updated,original)
  else
    session._publish(path,updated,void,false)
  end if
  st = _assistant_sync_written_file(st,path,updated)
  return [st,"Saved " + name]
end function

/// Build a project language snapshot using the current open editor buffers.
/// @param st st value consumed by this operation.
function _language_snapshot(st)
  st = _sync_active_tab(st)
  return lang_service.analyze_project_with_open_files(st.project, st.open_files, st.open_texts)
end function

/// Return project diagnostics in assistant-friendly text form.
/// @param st st value consumed by this operation.
function _assistant_diagnostics_text(st)
  snapshot = _language_snapshot(st)
  diagnostics = lang_service.diagnostics(snapshot)
  inspections = lang_service.code_inspection_items(snapshot, 100)
  text = "diagnostics:\n"
  count = 0
  if typeof(diagnostics) == "array" then
    for i = 0 to len(diagnostics) - 1
      d = diagnostics[i]
      if typeof(d) != "struct" then continue end if
      text = text + "- " + d.kind + " " + _project_relative_path(st, d.file) + ":" + d.line + ":" + d.col + " " + d.message + "\n"
      count = count + 1
    end for
  end if
  if count <= 0 then text = text + "- none\n" end if

  text = text + "\ncode_inspections:\n"
  inspection_count = 0
  if typeof(inspections) == "array" then
    for i = 0 to len(inspections) - 1
      item = inspections[i]
      if typeof(item) != "struct" then continue end if
      text = text + "- " + item.severity + " " + _project_relative_path(st, item.file) + ":" + item.line + ":" + item.col + " " + item.message + "\n"
      inspection_count = inspection_count + 1
    end for
  end if
  if inspection_count <= 0 then text = text + "- none\n" end if
  return text
end function

/// Return project symbols matching a query in assistant-friendly text form.
/// @param st st value consumed by this operation.
/// @param query query value consumed by this operation.
function _assistant_symbols_text(st, query)
  snapshot = _language_snapshot(st)
  items = lang_service.symbol_items(snapshot, query, 80)
  text = "symbols"
  if typeof(query) == "string" and s.trim(query) != "" then text = text + " for " + s.trim(query) end if
  text = text + ":\n"
  if typeof(items) != "array" or len(items) <= 0 then return text + "- none\n" end if
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    text = text + "- " + item.kind + " " + item.name + " " + _project_relative_path(st, item.file) + ":" + (item.line + 1) + "\n"
  end for
  return text
end function

/// Return references for a symbol in assistant-friendly text form.
/// @param st st value consumed by this operation.
/// @param word word value consumed by this operation.
function _assistant_references_text(st, word)
  if typeof(word) != "string" or s.trim(word) == "" then
    editor_text = win.edit_get_text(st.editor)
    sel = win.edit_getsel(st.editor)
    word = _word_at_pos(editor_text, sel[0])
  end if
  word = s.trim(word)
  if word == "" then return "references:\n- no symbol provided and no symbol at cursor\n" end if
  snapshot = _language_snapshot(st)
  refs = lang_service.references(snapshot, word, 120)
  text = "references for " + word + ":\n"
  if typeof(refs) != "array" or len(refs) <= 0 then return text + "- none\n" end if
  for i = 0 to len(refs) - 1
    ref = refs[i]
    if typeof(ref) != "struct" then continue end if
    text = text + "- " + _project_relative_path(st, ref.file) + ":" + ref.line + ":" + ref.col + " " + ref.text + "\n"
  end for
  return text
end function

/// Return current selection or cursor context.
/// @param st st value consumed by this operation.
function _assistant_selection_text(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return "selection:\n- no active editor tab\n" end if
  text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  start = sel[0]
  finish = sel[1]
  if finish < start then
    tmp = start
    start = finish
    finish = tmp
  end if
  line = win.edit_line_from_char(st.editor, start) + 1
  line_start = win.edit_line_index(st.editor, line - 1)
  col = 1
  if typeof(line_start) == "int" and line_start >= 0 then col = start - line_start + 1 end if
  before = start - 300
  if before < 0 then before = 0 end if
  after = finish + 300
  if after > len(text) then after = len(text) end if
  selected = ""
  if finish > start then selected = s.substr(text, start, finish - start) end if
  excerpt = ""
  if after > before then excerpt = s.substr(text, before, after - before) end if
  result = "selection:\nfile: " + _project_relative_path(st, st.current_file) + "\nline: " + line + "\ncol: " + col + "\nselected_chars: " + len(selected) + "\n"
  if selected != "" then result = result + "selected_text:\n```minilang\n" + assistant.excerpt(selected, 4000) + "\n```\n" end if
  result = result + "nearby_excerpt:\n```minilang\n" + assistant.excerpt(excerpt, 4000) + "\n```\n"
  return result
end function

/// Execute one assistant tool call against the current IDE state.
/// @param st st value consumed by this operation.
/// @param call call value consumed by this operation.
function _assistant_execute_tool_call(st, call)
  if typeof(call) != "struct" then return [st, "Invalid tool call."] end if
  name = call.name
  if name == "miniide_get_selection" and not assistant.allowed(st.project.root, st.current_file) then return [st,"Selection unavailable."] end if
  if name == "miniide_get_active_file" then
    return [st, assistant.active_file_text(st.project.root, st.current_file, st.active_tab, st.open_texts)]
  end if
  if name == "miniide_get_open_tabs" then
    return [st, assistant.open_tabs_text(st.project.root, st.open_files, st.open_dirty, st.active_tab)]
  end if
  if name == "miniide_list_project_files" then
    return [st, assistant.project_files_text(st.project.root, st.project.files, 120)]
  end if
  if name == "miniide_get_build_log" then
    return [st, assistant.build_log_text(st.build_last_log)]
  end if
  if name == "miniide_get_minilang_help" then
    return [st, assistant.help_text(st.project.root, _effective_compiler(st))]
  end if
  if name == "miniide_get_diagnostics" then
    return [st, _assistant_diagnostics_text(st)]
  end if
  if name == "miniide_search_symbols" then
    return [st, _assistant_symbols_text(st, _assistant_arg(call.arguments, "query"))]
  end if
  if name == "miniide_find_references" then
    return [st, _assistant_references_text(st, _assistant_arg(call.arguments, "symbol"))]
  end if
  if name == "miniide_get_selection" then
    return [st, _assistant_selection_text(st)]
  end if
  if name == "miniide_write_project_file" or name == "miniide_replace_in_project_file" then return _assistant_edit(st,call) end if
  if name == "miniide_read_project_file" then
    rel = _assistant_arg(call.arguments,"path")
    path = assistant.resolve(st.project.root,rel)
    if path == "" then return [st,"Denied: invalid project path or file type."] end if
    idx = _assistant_tab(st,path)
    text = ""
    if idx >= 0 then
      text = st.open_texts[idx]
    else
      if not fs.isFile(path) then return [st,"File not found."] end if
      text = session.normalized(fs.readAllText(path))
    end if
    first = project_config.int_from_text(_assistant_arg(call.arguments,"start_line"),1)
    pos = 0
    if first < 1 then return [st,"Invalid line number."] end if
    if first > 1 then
      for line = 2 to first
        pos = s.indexOf(text,"\n",pos) + 1
        if pos == 0 then return [st,"End of file."] end if
      end for
    end if
    return [st, rel + " from line " + first + "\n" + assistant.excerpt(s.substr(text,pos,len(text)-pos),8000)]
  end if
  return [st, "Unsupported assistant tool: " + name]
end function

/// @internal
function _assistant_render(st)
  label = "Send"
  if st.agent.busy then label = "Stop" end if
  win.set_window_text(st.assistant_send,label)
  if st.panel.active != 5 then return st end if
  text = st.assistant_transcript
  if len(text) > 96000 then
    text = s.substr(text,len(text)-80000,80000)
    st.assistant_transcript = text
  end if
  if st.agent.busy and not st.agent.streaming then text = text + "\r\n\r\nMiniLLM is working..." end if
  win.set_window_text(st.assistant_output,text)
  win.edit_set_background(st.assistant_output, theme.panel_bg(st))
  win.rich_set_all_color(st.assistant_output, theme.editor_fg(st))
  win.edit_setsel(st.assistant_output,len(text),len(text))
  win.edit_scroll_caret(st.assistant_output)
  return st
end function

/// @internal
function _show_assistant_panel(st)
  if st.assistant_transcript == "" then
    st.assistant_transcript = "MiniLLM  |  " + st.assistant_config.model + "  |  " + st.assistant_config.tool_mode
    if st.assistant_config.provider == "minillm-vulkan" then st.assistant_transcript = st.assistant_transcript + "  |  Vulkan" end if
    if not st.assistant_config.enabled then st.assistant_transcript = "Set up MiniLLM in Configuration > AI Assistant Settings." end if
  end if
  st = _panel_activate(st,5)
  return _assistant_render(st)
end function

/// @internal
function _assistant_reset(st)
  if st.agent.waiting and st.build_running then st = _stop_build_job(st) end if
  ai_provider.stop(st.agent)
  st.assistant_transcript = ""
  win.set_window_text(st.assistant_input,"")
  return _assistant_render(st)
end function

/// @internal
function _assistant_send(st)
  global _workspace
  if st.agent.busy then
    if st.agent.waiting and st.build_running then st = _stop_build_job(st) end if
    ai_provider.stop(st.agent)
    st = _assistant_append(st,"MiniLLM","Stopped. The next message starts a new conversation.")
    return _assistant_render(st)
  end if
  prompt = s.trim(win.get_control_text(st.assistant_input))
  if prompt == "" then return _show_assistant_panel(st) end if
  cfg = st.assistant_config
  if not cfg.enabled then
    st = _assistant_append(st,"MiniLLM","Enable the assistant in Configuration > AI Assistant Settings.")
    return _show_assistant_panel(st)
  end if
  if not assistant.is_local(cfg.provider) and st.agent.job is void then
    source = cfg.api_key_env
    if cfg.api_key_mode == "direct" then source = "direct API key" end if
    question = "Send prompts, project code and tool results to this endpoint for this chat?\n\n" + cfg.base_url + "\nModel: " + cfg.model + "\nCredentials: " + source
    if win.message_box(st.hwnd,question,"MiniLLM - Remote chat",win.MB_YESNO | win.MB_DEFBUTTON2) != win.IDYES then return st end if
  end if
  st = _sync_active_tab(st)
  context = _assistant_tool_context(st)
  started = try(ai_provider.start(st.agent,_workspace,cfg,prompt,context))
  if typeof(started) == "error" then
    ai_provider.stop(st.agent)
    st = _assistant_append(st,"MiniLLM",started.message)
  else
    win.set_window_text(st.assistant_input,"")
    st = _assistant_append(st,"You",prompt)
  end if
  return _show_assistant_panel(st)
end function

/// @internal
function _assistant_action(st, name)
  if not _assistant_write_tools_enabled(st) then return [st,"Read-only mode."] end if
  if st.build_running then return [st,"Another job is running."] end if
  if _has_dirty_tabs(st) then return [st,"Blocked: ask the user to save unsaved tabs first."] end if
  action = "Build the project"
  if name == "miniide_run_tests" then action = "Build and execute the project tests" end if
  if win.message_box(st.hwnd,action + " in " + st.project.root + "?","MiniLLM",win.MB_YESNO | win.MB_DEFBUTTON2) != win.IDYES then return [st,"User declined. Do not retry."] end if
  if name == "miniide_build" then st = _build_project(st) else st = _run_tests(st) end if
  if not st.build_running then return [st,"Could not start the requested job. Check project settings."] end if
  st.agent.waiting = true
  return [_show_assistant_panel(st),"Started"]
end function

/// @internal
function _assistant_tick(st)
  if st.agent.job is void then return st end if
  if st.agent.root != project_model.abspath(st.project.root) then return _assistant_reset(st) end if
  if st.agent.waiting and not st.build_running then
    log = st.build_last_log
    if len(log) > 10000 then log = s.substr(log,0,5000) + "\n...\n" + s.substr(log,len(log)-5000,5000) end if
    ai_provider.reply(st.agent,log)
    st = _assistant_append(st,"Result",assistant.excerpt(log,400))
    return _show_assistant_panel(st)
  end if
  event = ai_provider.poll(st.agent)
  if event is void then return st end if
  kind = event[0]
  value = event[1]
  if kind == "device" then
    st = _assistant_append(st,"Inference",value)
  else if kind == "text" then
    if not st.agent.streaming then st = _assistant_append(st,"MiniLLM","") end if
    st.agent.streaming = true
    st.assistant_transcript = st.assistant_transcript + value
  else if kind == "tool" then
    st.agent.streaming = false
    st = _sync_active_tab(st)
    call = ai_provider.ToolCall(value,event[2])
    path = _assistant_arg(call.arguments,"path")
    st = _assistant_append(st,"Tool",value + " " + path)
    st = _assistant_render(st)
    result = void
    if value == "miniide_build" or value == "miniide_run_tests" then
      result = try(_assistant_action(st,value))
    else
      result = try(_assistant_execute_tool_call(st,call))
    end if
    if typeof(result) == "error" then result = [st,"Tool failed: " + result.message] end if
    st = result[0]
    if not st.agent.waiting then
      reply = assistant.excerpt(result[1],11500)
      ai_provider.reply(st.agent,reply)
      if s.startsWith(value,"miniide_write") or s.startsWith(value,"miniide_replace") or value == "miniide_build" or value == "miniide_run_tests" or s.startsWith(reply,"Denied") or s.startsWith(reply,"Tool failed") then
        st = _assistant_append(st,"Result",reply)
      end if
    end if
  else
    if kind == "done" then
      if not st.agent.streaming then st = _assistant_append(st,"MiniLLM","No visible answer returned.") end if
      if value == "length" or value == "max_tokens" then st = _assistant_append(st,"MiniLLM","Token limit reached.") end if
    else
      if kind == "error" and st.assistant_config.provider == "minillm-vulkan" and st.agent.job is void then
        value = value + " Check the Vulkan and OpenCL drivers or choose MiniLLM local (CPU)."
      end if
      st = _assistant_append(st,"MiniLLM",value)
    end if
    st.agent.busy = false
    st.agent.streaming = false
  end if
  return _assistant_render(st)
end function

/// Show assistant tool context in the assistant panel.
/// @param st st value consumed by this operation.
function _assistant_show_context(st)
  st = _assistant_append(st, "Assistant", _assistant_tool_context(st))
  return _show_assistant_panel(st)
end function

/// Resolve result file.
/// @param st st value consumed by this operation.
/// @param file file value consumed by this operation.
function _resolve_result_file(st, file)
  if typeof(file) != "string" or file == "" then return "" end if
  if _is_abs(file) == false and typeof(st.project) == "struct" then
    return project_model.resolve_project_path(st.project, file)
  end if
  return file
end function

/// Return the current editor location for navigation history.
/// @param st st value consumed by this operation.
function _current_nav_location(st)
  if typeof(st.current_file) != "string" or st.current_file == "" then return end if
  if st.active_tab < 0 or st.active_tab >= len(st.open_files) then return end if
  sel = win.edit_getsel(st.editor)
  pos = sel[0]
  line = win.edit_line_from_char(st.editor, pos) + 1
  line_start = win.edit_line_index(st.editor, line - 1)
  col = 1
  if typeof(line_start) == "int" and line_start >= 0 then col = pos - line_start + 1 end if
  if line < 1 then line = 1 end if
  if col < 1 then col = 1 end if
  return NavLocation(st.current_file, line, col)
end function

/// Return true when two navigation locations point to the same place.
/// @param a a value consumed by this operation.
/// @param b b value consumed by this operation.
function _same_nav_location(a, b)
  if typeof(a) != "struct" or typeof(b) != "struct" then return false end if
  return a.file == b.file and a.line == b.line and a.col == b.col
end function

/// Push one location onto a bounded navigation stack.
/// @param stack stack value consumed by this operation.
/// @param loc loc value consumed by this operation.
function _push_nav_stack(stack, loc)
  if typeof(stack) != "array" then stack = [] end if
  if typeof(loc) != "struct" then return stack end if
  if len(stack) > 0 and _same_nav_location(stack[len(stack) - 1], loc) then return stack end if
  stack = stack + [loc]
  if len(stack) <= 80 then return stack end if
  trimmed = []
  for i = len(stack) - 80 to len(stack) - 1
    trimmed = trimmed + [stack[i]]
  end for
  return trimmed
end function

/// Return a stack without the last navigation item.
/// @param stack stack value consumed by this operation.
function _pop_nav_stack(stack)
  if typeof(stack) != "array" or len(stack) <= 0 then return [] end if
  result = []
  for i = 0 to len(stack) - 2
    result = result + [stack[i]]
  end for
  return result
end function

/// Record the current location before an explicit navigation jump.
/// @param st st value consumed by this operation.
function _record_navigation(st)
  loc = _current_nav_location(st)
  if typeof(loc) != "struct" then return st end if
  st.nav_back = _push_nav_stack(st.nav_back, loc)
  st.nav_forward = []
  return st
end function

/// Open a navigation location without recording a new history entry.
/// @param st st value consumed by this operation.
/// @param loc loc value consumed by this operation.
function _open_nav_location(st, loc)
  if typeof(loc) != "struct" then return st end if
  st = _open_file(st, loc.file)
  return _jump_to_line_col(st, loc.line, loc.col)
end function

/// Navigate backward through jump history.
/// @param st st value consumed by this operation.
function _navigate_back(st)
  if typeof(st.nav_back) != "array" or len(st.nav_back) <= 0 then return _set_log(st, "Navigation Back: no previous location.") end if
  current = _current_nav_location(st)
  loc = st.nav_back[len(st.nav_back) - 1]
  st.nav_back = _pop_nav_stack(st.nav_back)
  if typeof(current) == "struct" then st.nav_forward = _push_nav_stack(st.nav_forward, current) end if
  st = _open_nav_location(st, loc)
  return _set_log(st, "Navigation Back: " + _project_relative_path(st, loc.file) + ":" + loc.line + ":" + loc.col)
end function

/// Navigate forward through jump history.
/// @param st st value consumed by this operation.
function _navigate_forward(st)
  if typeof(st.nav_forward) != "array" or len(st.nav_forward) <= 0 then return _set_log(st, "Navigation Forward: no next location.") end if
  current = _current_nav_location(st)
  loc = st.nav_forward[len(st.nav_forward) - 1]
  st.nav_forward = _pop_nav_stack(st.nav_forward)
  if typeof(current) == "struct" then st.nav_back = _push_nav_stack(st.nav_back, current) end if
  st = _open_nav_location(st, loc)
  return _set_log(st, "Navigation Forward: " + _project_relative_path(st, loc.file) + ":" + loc.line + ":" + loc.col)
end function

/// Toggle a bookmark at the current editor line.
/// @param st st value consumed by this operation.
function _toggle_bookmark(st)
  loc = _current_nav_location(st)
  if typeof(loc) != "struct" then return _set_log(st, "Toggle Bookmark: no file is open.") end if
  if typeof(st.bookmarks) != "array" then st.bookmarks = [] end if
  label = _project_relative_path(st, loc.file) + ":" + loc.line
  updated = []
  removed = false
  for i = 0 to len(st.bookmarks) - 1
    item = st.bookmarks[i]
    if typeof(item) == "struct" and item.file == loc.file and item.line == loc.line then
      removed = true
    else
      updated = updated + [item]
    end if
  end for
  if removed then
    st.bookmarks = updated
    return _set_log(st, "Bookmark removed: " + label)
  end if
  st.bookmarks = st.bookmarks + [loc]
  return _set_log(st, "Bookmark added: " + label)
end function

/// Show all session bookmarks in the result panel.
/// @param st st value consumed by this operation.
function _show_bookmarks(st)
  if typeof(st.bookmarks) != "array" or len(st.bookmarks) <= 0 then return _set_log(st, "Bookmarks: no bookmarks set.") end if

  rows = []
  files = []
  lines_out = []
  cols = []
  for i = 0 to len(st.bookmarks) - 1
    item = st.bookmarks[i]
    if typeof(item) != "struct" then continue end if
    rows = rows + [_project_relative_path(st, item.file) + ":" + item.line + ":" + item.col]
    files = files + [item.file]
    lines_out = lines_out + [item.line]
    cols = cols + [item.col]
  end for

  if len(rows) <= 0 then return _set_log(st, "Bookmarks: no bookmarks set.") end if
  return _show_result_panel(st, "bookmarks", "Bookmarks", rows, files, lines_out, cols)
end function

/// Jump to the next or previous session bookmark.
/// @param st st value consumed by this operation.
/// @param step step value consumed by this operation.
function _goto_bookmark(st, step)
  if typeof(st.bookmarks) != "array" or len(st.bookmarks) <= 0 then return _set_log(st, "Bookmarks: no bookmarks set.") end if
  current = _current_nav_location(st)
  idx = -1
  if typeof(current) == "struct" then
    for i = 0 to len(st.bookmarks) - 1
      item = st.bookmarks[i]
      if typeof(item) == "struct" and item.file == current.file and item.line == current.line then idx = i end if
    end for
  end if

  target = 0
  label = "Next Bookmark"
  if step < 0 then
    label = "Previous Bookmark"
    target = len(st.bookmarks) - 1
    if idx >= 0 then target = idx - 1 end if
    if target < 0 then target = len(st.bookmarks) - 1 end if
  else
    if idx >= 0 then target = idx + 1 end if
    if target >= len(st.bookmarks) then target = 0 end if
  end if

  loc = st.bookmarks[target]
  if typeof(loc) != "struct" then return _set_log(st, label + ": invalid bookmark.") end if
  st = _record_navigation(st)
  st = _open_nav_location(st, loc)
  return _set_log(st, label + ": " + _project_relative_path(st, loc.file) + ":" + loc.line + ":" + loc.col)
end function

/// Open problem location.
/// @param st st value consumed by this operation.
/// @param file file value consumed by this operation.
/// @param line_no line_no value consumed by this operation.
/// @param col_no col_no value consumed by this operation.
function _open_problem_location(st, file, line_no, col_no)
  file = _resolve_result_file(st, file)
  if typeof(file) != "string" or file == "" then return st end if
  if typeof(line_no) != "int" then line_no = 1 end if
  if typeof(col_no) != "int" then col_no = 1 end if
  if line_no < 1 then line_no = 1 end if
  if col_no < 1 then col_no = 1 end if
  st = _record_navigation(st)
  st = _open_file(st, file)
  return _jump_to_line_col(st, line_no, col_no)
end function

/// Open result selection.
/// @param st st value consumed by this operation.
function _open_result_selection(st)
  idx = win.listbox_getsel(st.result_list)
  if typeof(idx) != "int" or idx < 0 then return st end if
  if typeof(st.result_files) != "array" or idx >= len(st.result_files) then return st end if
  file = st.result_files[idx]
  if typeof(file) != "string" or file == "" then return st end if
  line_no = 1
  if typeof(st.result_lines) == "array" and idx < len(st.result_lines) then line_no = st.result_lines[idx] end if
  col_no = 1
  if typeof(st.result_cols) == "array" and idx < len(st.result_cols) then col_no = st.result_cols[idx] end if
  return _open_problem_location(st, file, line_no, col_no)
end function

/// Split the result log into individual display lines.
/// @param text Text consumed by the operation.
function _log_lines(text)
  if typeof(text) != "string" then text = "" end if
  text = s.replaceAll(text, "\r\n", "\n")
  text = s.replaceAll(text, "\r", "\n")
  return s.split(text, "\n")
end function

/// Find the diagnostic associated with a result-log line.
/// @param lines lines value consumed by this operation.
/// @param line_idx line_idx value consumed by this operation.
function _diagnostic_near_log_line(lines, line_idx)
  // Walk collections defensively because project data can be partially populated.
  if typeof(lines) != "array" or len(lines) <= 0 then return end if
  if typeof(line_idx) != "int" then return end if
  first = line_idx - 3
  if first < 0 then first = 0 end if
  last = line_idx + 3
  if last >= len(lines) then last = len(lines) - 1 end if
  snippet = ""
  for i = first to last
    if i > first then snippet = snippet + "\n" end if
    snippet = snippet + lines[i]
  end for
  items = build_service.parse_diagnostics(snippet)
  if typeof(items) == "array" and len(items) > 0 then return items[0] end if
end function

/// Open log diagnostic at.
/// @param st st value consumed by this operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
function _open_log_diagnostic_at(st, x, y)
  d = _log_diagnostic_at(st, x, y)
  if typeof(d) != "struct" then return st end if
  return _open_problem_location(st, d.file, d.line, d.col)
end function

/// Return the log diagnostic at the requested location.
/// @param st st value consumed by this operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
function _log_diagnostic_at(st, x, y)
  line_idx = win.edit_line_from_pos(st.log, x, y)
  if typeof(line_idx) != "int" or line_idx < 0 then return end if
  lines = _log_lines(win.edit_get_text(st.log))
  return _diagnostic_near_log_line(lines, line_idx)
end function

/// Return true when the mouse is over a clickable log diagnostic.
/// @param st st value consumed by this operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
function _mouse_over_log_diagnostic(st, x, y)
  return typeof(_log_diagnostic_at(st, x, y)) == "struct"
end function

/// Normalize editor text so RichEdit and MiniLang use the same line endings.
/// @param text Text consumed by the operation.
function _normalize_editor_text(text)
  if typeof(text) != "string" then return "" end if
  text = s.replaceAll(text, "\r\n", "\n")
  text = s.replaceAll(text, "\r", "\n")
  return text
end function

/// Convert internal editor text to the display form expected by RichEdit.
/// @param text Text consumed by the operation.
function _editor_display_text(text)
  text = _normalize_editor_text(text)
  return s.replaceAll(text, "\n", "\r\n")
end function

/// Return the active folds.
/// @param st st value consumed by this operation.
function _active_folds(st)
  return []
end function

/// Return the fold index at the requested location.
/// @param folds folds value consumed by this operation.
/// @param source_line source_line value consumed by this operation.
function _fold_index_at(folds, source_line)
  // Walk collections defensively because project data can be partially populated.
  if typeof(folds) != "array" or len(folds) <= 0 then return -1 end if
  for i = 0 to len(folds) - 1
    f = folds[i]
    if typeof(f) == "struct" and f.start_line == source_line then return i end if
  end for
  return -1
end function

/// Return the fold end at the requested location.
/// @param folds folds value consumed by this operation.
/// @param source_line source_line value consumed by this operation.
function _fold_end_at(folds, source_line)
  idx = _fold_index_at(folds, source_line)
  if idx < 0 then return -1 end if
  return folds[idx].end_line
end function

/// Return the fold start kind.
/// @param line line value consumed by this operation.
function _fold_start_kind(line)
  line = s.trim(s.toLowerAscii(_strip_cr(line)))
  if s.startsWith(line, "function ") then return "function" end if
  if s.startsWith(line, "if ") and s.indexOf(line, " then", 0) >= 0 then return "if" end if
  if s.startsWith(line, "for ") then return "for" end if
  if s.startsWith(line, "while ") then return "while" end if
  if s.startsWith(line, "struct ") then return "struct" end if
  return ""
end function

/// Return the fold end kind.
/// @param line line value consumed by this operation.
function _fold_end_kind(line)
  line = s.trim(s.toLowerAscii(_strip_cr(line)))
  if line == "end function" then return "function" end if
  if line == "end if" then return "if" end if
  if line == "end for" then return "for" end if
  if line == "end while" then return "while" end if
  if line == "end struct" then return "struct" end if
  return ""
end function

/// Find the matching end line for a fold starting at start_line.
/// @param lines lines value consumed by this operation.
/// @param start_line start_line value consumed by this operation.
function _find_fold_end(lines, start_line)
  if typeof(lines) != "array" or start_line < 0 or start_line >= len(lines) then return -1 end if
  kind = _fold_start_kind(lines[start_line])
  if kind == "" then return -1 end if
  depth = 0
  i = start_line + 1
  while i < len(lines)
    k = _fold_start_kind(lines[i])
    e = _fold_end_kind(lines[i])
    if k == kind then depth = depth + 1 end if
    if e == kind then
      if depth == 0 then return i end if
      depth = depth - 1
    end if
    i = i + 1
  end while
  return -1
end function

/// Return source text with folded line ranges collapsed.
/// @param text Text consumed by the operation.
/// @param folds folds value consumed by this operation.
function _visible_text_from_source(text, folds)
  text = _normalize_editor_text(text)
  if typeof(folds) != "array" or len(folds) <= 0 then return text end if
  lines = s.split(text, "\n")
  visible_text = ""
  i = 0
  while i < len(lines)
    if i > 0 then visible_text = visible_text + "\n" end if
    end_line = _fold_end_at(folds, i)
    if end_line > i then
      visible_text = visible_text + lines[i] + "  ..."
      i = end_line + 1
    else
      visible_text = visible_text + lines[i]
      i = i + 1
    end if
  end while
  return visible_text
end function

/// Map a visible editor line back to its original source line.
/// @param text Text consumed by the operation.
/// @param folds folds value consumed by this operation.
/// @param display_line display_line value consumed by this operation.
function _display_to_source_line(text, folds, display_line)
  if len(folds) == 0 then return display_line end if
  text = _normalize_editor_text(text)
  if display_line <= 0 then return 0 end if
  lines = s.split(text, "\n")
  visible = 0
  i = 0
  while i < len(lines)
    if visible == display_line then return i end if
    end_line = _fold_end_at(folds, i)
    if end_line > i then
      i = end_line + 1
    else
      i = i + 1
    end if
    visible = visible + 1
  end while
  if len(lines) <= 0 then return 0 end if
  return len(lines) - 1
end function

/// Map an original source line to its visible editor line.
/// @param text Text consumed by the operation.
/// @param folds folds value consumed by this operation.
/// @param source_line source_line value consumed by this operation.
function _source_line_to_display_line(text, folds, source_line)
  text = _normalize_editor_text(text)
  lines = s.split(text, "\n")
  visible = 0
  i = 0
  while i < len(lines)
    if i >= source_line then return visible end if
    end_line = _fold_end_at(folds, i)
    if end_line > i then
      if source_line <= end_line then return visible end if
      i = end_line + 1
    else
      i = i + 1
    end if
    visible = visible + 1
  end while
  return visible
end function

/// Read the active editor, routing Markdown tabs through their cached source.
/// @param st st value consumed by this operation.
function _read_editor(st)
  return _normalize_editor_text(win.edit_get_text(st.editor))
end function

/// Write text to the active editor control without changing tab metadata.
/// @param st st value consumed by this operation.
/// @param text Text consumed by the operation.
function _write_editor(st, text)
  win.edit_set_readonly(st.editor, false)
  win.set_window_text(st.editor, _editor_display_text(text))
  win.edit_set_background(st.editor, theme.editor_bg(st))
  win.rich_set_all_color(st.editor, theme.editor_fg(st))
  win.edit_setsel(st.editor, 0, 0)
  win.edit_scroll_caret(st.editor)
  win.edit_set_modified(st.editor, false)
  return st
end function

/// Activate and populate the cached view for the current Markdown tab.
/// @param st st value consumed by this operation.
/// @param text Text consumed by the operation.
/// @param preserve_view preserve_view value consumed by this operation.
function _write_markdown_active_editor(st, text, preserve_view)
  idx = st.active_tab
  source = _normalize_editor_text(text)
  st = _ensure_markdown_view_slots(st)
  if idx < 0 or idx >= len(st.open_files) then
    return markdown.write_editor(st, text, preserve_view)
  end if

  view = st.open_markdown_views[idx]
  if _markdown_view_is_live(view) == false then
    view = _create_markdown_view(st)
    if view is void then return markdown.write_editor(st, text, preserve_view) end if
    st.open_markdown_views[idx] = view
    st.open_markdown_view_sources[idx] = ""
    st.open_markdown_view_themes[idx] = ""
  end if

  st = _hide_markdown_views_except(st, idx)
  desktop.visible(st.code_editor, false)
  st.editor = view

  if st.open_markdown_view_sources[idx] == source and st.open_markdown_view_themes[idx] == st.theme_mode then
    desktop.visible(view, true)
    win.edit_set_modified(view, false)
    st.highlight_pending = false
    return st
  end if

  st = markdown.write_editor(st, text, preserve_view)
  st.open_markdown_view_sources[idx] = source
  st.open_markdown_view_themes[idx] = st.theme_mode
  desktop.visible(view, true)
  return st
end function

/// Write active editor.
/// @param st st value consumed by this operation.
/// @param text Text consumed by the operation.
function _write_active_editor(st, text)
  if _active_is_markdown(st) then return _write_markdown_active_editor(st, text, false) end if
  st = _hide_markdown_views_except(st, -1)
  st.editor = st.code_editor
  desktop.visible(st.code_editor, true)
  win.set_control_font(st.editor, st.font_code)
  folds = _active_folds(st)
  return _write_editor(st, _visible_text_from_source(text, folds))
end function

/// Remove carriage returns from editor or log text.
/// @param line line value consumed by this operation.
function _strip_cr(line)
  if typeof(line) != "string" then return "" end if
  if len(line) > 0 and line[len(line) - 1] == "\r" then
    return s.substr(line, 0, len(line) - 1)
  end if
  return line
end function

/// Return true when the active tab displays Markdown content.
/// @param st st value consumed by this operation.
function _active_is_markdown(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_files) then return false end if
  return _is_markdown_path(st.open_files[st.active_tab])
end function

/// Re-render the active Markdown tab with the current theme.
/// @param st st value consumed by this operation.
/// @param preserve_view preserve_view value consumed by this operation.
function _refresh_active_markdown_view(st, preserve_view)
  raw = ""
  if st.active_tab >= 0 then
    if st.active_tab < len(st.open_texts) then raw = st.open_texts[st.active_tab] end if
  end if
  st = _write_markdown_active_editor(st, raw, preserve_view)
  if st.active_tab >= 0 then
    if st.active_tab < len(st.open_dirty) then
      was_dirty = st.open_dirty[st.active_tab]
      st.open_dirty[st.active_tab] = false
      if was_dirty then
        st = _refresh_tabs(st)
        _set_title(st)
      end if
    end if
  end if
  return st
end function

/// Apply syntax highlight.
/// @param st st value consumed by this operation.
function _apply_syntax_highlight(st)
  global _page
  if _active_is_markdown(st) then return _refresh_active_markdown_view(st,true) end if
  if st.active_tab < 0 or win.edit_is_modified(st.editor) then return st end if
  text = st.open_texts[st.active_tab]
  first = win.edit_first_visible_line(st.editor)
  if first < 0 then first = 0 end if
  modern = project_model.is_modern(st.current_file)
  if _page is void or text != st.last_highlight_text then
    _page = viewport.index(text,modern,_page)
    st.last_highlight_text = text
  else if st.highlight_pending then
    // New diagnostics, changed theme or linked carets.
    _page.painted = array(len(_page.rows),false)
  end if
  last = first + _visible_rows(st)
  if last >= len(_page.rows) then last = len(_page.rows)-1 end if
  start = first
  if start > 5 then start = start-5 else start = 0 end if
  st.last_highlight_first_line = first
  st.highlight_pending = false
  while start <= last and _page.painted[start]
    start = start+1
  end while
  if start > last then return st end if
  base = theme.editor_fg(st)
  sel = win.edit_getsel(st.editor)
  scroll = win.edit_get_scroll_pos(st.editor)
  win.edit_set_redraw(st.editor,false)
#if TARGET_OS == "windows"
  defer win.end_syntax(st.editor,sel,scroll)
  win.begin_syntax(st.editor)
#endif
  for li = start to last
    if _page.painted[li] then continue end if
    pos = win.edit_line_index(st.editor, li)
    if pos < 0 then break end if
    row = _page.rows[li]
    _page.painted[li] = true
    if len(row) == 0 then continue end if
    win.rich_set_color(st.editor,pos,pos+len(row),base)
    parts = syntax.line_segments_with_state(row,_page.comments[li],modern)
    for each seg in parts[0]
      color = theme.syntax_color(st,seg.kind)
      stop = pos + len(seg.text)
      if color != base then win.rich_set_color(st.editor,pos,stop,color) end if
      pos = stop
    end for
  end for
  hints_ui.mark(st,text,start,last,_page.rows)
#if TARGET_OS == "linux"
  win.edit_setsel(st.editor,sel[0],sel[1])
  win.edit_set_scroll_pos(st.editor,scroll[0],scroll[1])
  win.edit_set_modified(st.editor,false)
  win.edit_set_redraw(st.editor,true)
#endif
  return st
end function

/// @internal
function _visible_rows(st)
  if st.last_h < 1 then return HIGHLIGHT_VISIBLE_LINES end if
  return (st.last_h - st.chrome.outputHeight - workspace.TOP) div 14 + 12
end function

/// Refresh the window title with project, active file, and dirty marker.
/// @param st st value consumed by this operation.
function _set_title(st)
  name = "MiniIDE"
  if typeof(st.project) == "struct" then name = st.project.name end if
  file = _basename(st.current_file)
  if file != "" and _active_dirty(st) then file = "*" + file end if
  if file != "" then
    desktop.title("MiniIDE - " + name + " - " + file)
  else
    desktop.title("MiniIDE - " + name)
  end if
end function

/// Load build profile.
/// @param p p value consumed by this operation.
function _load_build_profile(p)
  value = s.toLowerAscii(project_config.load_value(p, "profile", "debug"))
  if value == "release" then return "release" end if
  return "debug"
end function

/// Load theme mode.
/// @param p p value consumed by this operation.
function _load_theme_mode(p)
  value = s.toLowerAscii(project_config.load_value(p, "theme", "dark"))
  if value == "light" then return "light" end if
  return "dark"
end function

/// Return the profile config value.
/// @param p p value consumed by this operation.
/// @param profile profile value consumed by this operation.
/// @param key key value consumed by this operation.
/// @param default_value default_value value consumed by this operation.
function _profile_config_value(p, profile, key, default_value)
  if typeof(profile) != "string" or profile == "" then return default_value end if
  value = project_config.load_value(p, profile + "." + key, "")
  if value != "" then return value end if
  return default_value
end function

/// Load compiler path.
/// @param p p value consumed by this operation.
function _load_compiler_path(p)
  path = project_config.load_value(p, "compiler", "")
  // Migrate old script paths in memory without changing the user configuration.
  if project_model.has_ext(path, ".py") then return "" end if
#if TARGET_OS == "linux"
  if s.indexOf(path, ":", 0) >= 0 or s.endsWith(s.toLowerAscii(path), ".exe") then return "" end if
#endif
  return path
end function

/// Load build keep going.
/// @param p p value consumed by this operation.
function _load_build_keep_going(p)
  return project_config.load_bool(p, "keepGoing", true)
end function

/// Load build max errors.
/// @param p p value consumed by this operation.
function _load_build_max_errors(p)
  n = project_config.load_int(p, "maxErrors", 20)
  if n < 1 then n = 1 end if
  return n
end function

/// Load build subsystem.
/// @param p p value consumed by this operation.
function _load_build_subsystem(p)
  value = s.toLowerAscii(project_config.load_value(p, "subsystem", "windows"))
  if value == "console" or value == "cui" then return "console" end if
  return "windows"
end function

/// Load build extra args.
/// @param p p value consumed by this operation.
function _load_build_extra_args(p)
  return project_config.load_value(p, "extraArgs", "")
end function

/// Load assistant provider.
/// @param p p value consumed by this operation.
function _load_assistant_provider(p)
  return assistant.normalize_provider(project_config.load_value(p, "ai.provider", "openai"))
end function

/// Load assistant base URL.
/// @param p p value consumed by this operation.
function _load_assistant_base_url(p)
  return project_config.load_value(p, "ai.baseUrl", "https://api.openai.com/v1")
end function

/// Load whether the assistant API key is read from an environment variable or config.
/// @param p p value consumed by this operation.
function _load_assistant_api_key_mode(p)
  return assistant.normalize_api_key_mode(project_config.load_value(p, "ai.apiKeyMode", "env"))
end function

/// Load assistant API key environment variable name.
/// @param p p value consumed by this operation.
function _load_assistant_api_key_env(p)
  return project_config.load_value(p, "ai.apiKeyEnv", "OPENAI_API_KEY")
end function

/// Load the optional direct assistant API key.
/// @param p p value consumed by this operation.
function _load_assistant_api_key(p)
  return project_config.load_value(p, "ai.apiKey", "")
end function

/// Load assistant model.
/// @param p p value consumed by this operation.
function _load_assistant_model(p)
  return project_config.load_value(p, "ai.model", "gpt-5.1")
end function

/// Load assistant tool mode.
/// @param p p value consumed by this operation.
function _load_assistant_tool_mode(p)
  return assistant.normalize_tool_mode(project_config.load_value(p, "ai.toolMode", "read-only"))
end function

/// Load build configuration.
/// @param st st value consumed by this operation.
function _load_build_config(st)
  st = _assistant_reset(st)
  profile = _load_build_profile(st.project)
  st.build_profile = profile
  st.theme_mode = _load_theme_mode(st.project)
  st.compiler_path = _load_compiler_path(st.project)
  st.build_keep_going = _load_build_keep_going(st.project)
  st.build_max_errors = _load_build_max_errors(st.project)
  st.build_subsystem = _load_build_subsystem(st.project)
  st.build_extra_args = _load_build_extra_args(st.project)
  st.build_keep_going = project_config.bool_from_text(_profile_config_value(st.project, profile, "keepGoing", ""), st.build_keep_going)
  st.build_max_errors = project_config.int_from_text(_profile_config_value(st.project, profile, "maxErrors", ""), st.build_max_errors)
  if st.build_max_errors < 1 then st.build_max_errors = 1 end if
  prof_subsystem = s.toLowerAscii(_profile_config_value(st.project, profile, "subsystem", ""))
  if prof_subsystem == "console" or prof_subsystem == "cui" then
    st.build_subsystem = "console"
  else if prof_subsystem == "windows" or prof_subsystem == "gui" then
    st.build_subsystem = "windows"
  end if
  st.build_extra_args = _profile_config_value(st.project, profile, "extraArgs", st.build_extra_args)
  st.assistant_config = assistant.AssistantConfig(
    project_config.load_bool(st.project, "ai.enabled", false),
    _load_assistant_provider(st.project),
    _load_assistant_base_url(st.project),
    _load_assistant_api_key_mode(st.project),
    _load_assistant_api_key_env(st.project),
    _load_assistant_api_key(st.project),
    _load_assistant_model(st.project),
    _load_assistant_tool_mode(st.project),
    project_config.load_bool(st.project, "ai.includeOpenTabs", true),
    project_config.load_bool(st.project, "ai.includeProjectFiles", true),
    project_config.load_bool(st.project, "ai.includeMiniLangHelp", true))
  return st
end function

/// Save configuration.
/// @param st st value consumed by this operation.
function _save_config(st)
  cfg = project_config.path(st.project)
  text = "# MiniIDE project configuration\n"
  text = text + "# Build options are used by File > Build.\n"
  text = text + "profile=" + st.build_profile + "\n"
  text = text + "theme=" + st.theme_mode + "\n"
  text = text + "compiler=" + st.compiler_path + "\n"
  text = text + "keepGoing=" + st.build_keep_going + "\n"
  text = text + "maxErrors=" + st.build_max_errors + "\n"
  text = text + "subsystem=" + st.build_subsystem + "\n"
  text = text + "extraArgs=" + st.build_extra_args + "\n"
  text = text + "debug.pdb=" + project_config.load_bool(st.project, "debug.pdb", false) + "\n"
  direct_key = ""
  if st.assistant_config.api_key_mode == "direct" then direct_key = st.assistant_config.api_key end if
  text = text + "\n# AI assistant options. Environment-variable mode avoids storing secrets; direct mode stores ai.apiKey in this file.\n"
  text = text + "ai.enabled=" + st.assistant_config.enabled + "\n"
  text = text + "ai.provider=" + st.assistant_config.provider + "\n"
  text = text + "ai.baseUrl=" + st.assistant_config.base_url + "\n"
  text = text + "ai.apiKeyMode=" + st.assistant_config.api_key_mode + "\n"
  text = text + "ai.apiKeyEnv=" + st.assistant_config.api_key_env + "\n"
  text = text + "ai.apiKey=" + direct_key + "\n"
  text = text + "ai.model=" + st.assistant_config.model + "\n"
  text = text + "ai.toolMode=" + st.assistant_config.tool_mode + "\n"
  text = text + "ai.includeOpenTabs=" + st.assistant_config.include_tabs + "\n"
  text = text + "ai.includeProjectFiles=" + st.assistant_config.include_project + "\n"
  text = text + "ai.includeMiniLangHelp=" + st.assistant_config.include_help + "\n"
  text = text + "\n# Optional profile overrides, for example:\n"
  text = text + "# debug.maxErrors=80\n"
  text = text + "# debug.pdb requires the MSVC x64 linker (link.exe).\n"
  text = text + "# release.keepGoing=false\n"
  text = text + "# release.extraArgs=\n"
  wr = fs.writeAllText(cfg, text)
  if typeof(wr) == "error" then
    return _set_log(st, "Config save failed: " + wr.message)
  end if
  return _set_log(st, "Saved configuration: " + cfg)
end function

/// Save compiler path.
/// @param st st value consumed by this operation.
function _save_compiler_path(st)
  return _save_config(st)
end function

/// Return the effective compiler.
/// @param st st value consumed by this operation.
function _effective_compiler(st)
  if typeof(st.compiler_path) == "string" and st.compiler_path != "" then return st.compiler_path end if
  return build_service.default_compiler(st.project)
end function

/// Apply theme.
/// @param st st value consumed by this operation.
function _apply_theme(st)
  // Walk collections defensively because project data can be partially populated.
  dark = theme.is_dark(st)
  win.set_window_dark_mode(st.hwnd, dark)
  win.set_control_dark_theme(st.tree, dark)
  win.set_control_dark_theme(st.tabbar, dark)
  win.set_control_dark_theme(st.result_list, dark)
  win.set_control_dark_theme(st.autocomplete_list, dark)
  win.set_control_dark_theme(st.assistant_input, dark)
  win.set_control_dark_theme(st.assistant_send, dark)
  win.set_control_dark_theme(st.assistant_new, dark)
  win.tree_set_colors(st.tree, theme.panel_bg(st), theme.editor_fg(st), theme.border_color(st))
  workspace.applyColors(st, dark)
  win.invalidate(st.tabbar, void, true)
  win.edit_set_background(st.editor, theme.editor_bg(st))
  win.rich_set_all_color(st.editor, theme.editor_fg(st))
  win.edit_set_background(st.line_numbers, theme.gutter_bg(st))
  win.rich_set_all_color(st.line_numbers, theme.muted_fg(st))
  if st.panel.active == 0 or st.panel.active == 1 or st.panel.active == 7 then st = _panel_activate(st,st.panel.active) end if
  workspace.panelSelection(st)
  win.edit_set_background(st.assistant_output, theme.panel_bg(st))
  win.rich_set_all_color(st.assistant_output, theme.editor_fg(st))
  st = _invalidate_highlight(st)
  st.last_line_numbers_text = ""
  st.last_status_text = ""
  win.invalidate(st.hwnd, void, true)
  return st
end function

/// Select theme.
/// @param st st value consumed by this operation.
/// @param mode Mode selecting the requested behavior.
function _select_theme(st, mode)
  if mode != "light" then mode = "dark" end if
  st.theme_mode = mode
  st = _apply_theme(st)
  if _active_is_markdown(st) then st = _refresh_active_markdown_view(st, true) end if
  st = _save_config(st)
  return _set_log(st, "Theme active: " + mode)
end function

/// Join imports.
/// @param imports imports value consumed by this operation.
function _join_imports(imports)
  // Walk collections defensively because project data can be partially populated.
  if typeof(imports) != "array" or len(imports) <= 0 then return "(none)" end if
  text = ""
  for i = 0 to len(imports) - 1
    if i > 0 then text = text + "; " end if
    text = text + imports[i]
  end for
  return text
end function

/// Create menus.
function _create_menus()
  // Keep validation near the top so callers can treat invalid input as a no-op.
  main_menu = win.create_menu()
  file_menu = win.create_popup_menu()
  edit_menu = win.create_popup_menu()
  nav_menu = win.create_popup_menu()
  config_menu = win.create_popup_menu()
  help_menu = win.create_popup_menu()
  git_menu = win.create_popup_menu()
  debug_menu = win.create_popup_menu()
  refactor_menu = win.create_popup_menu()

  win.menu_item(config_menu, win.MF_STRING, ID_LAYOUT, "Workspace &Layout...")
  win.menu_item(config_menu, win.MF_STRING, ID_MINIMAP, "Toggle Minimap")
  win.menu_item(config_menu, win.MF_STRING, ID_KEYS, "Keyboard Shortcuts...")
  win.menu_item(config_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_COMPILE_SETTINGS, "&Compile Settings...")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_PROFILE_DEBUG, "Build Profile: &Debug")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_PROFILE_RELEASE, "Build Profile: &Release")
  win.menu_item(config_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_THEME_DARK, "Theme: &Dark")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_THEME_LIGHT, "Theme: &Light")
  win.menu_item(config_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_ASSISTANT_SETTINGS, "&AI Assistant Settings...")
  win.menu_item(config_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_COMPILER_SELECT, "Select &Compiler...")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_COMPILER_ML, "Use MiniLang &ML Compiler")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_COMPILER_RESET, "Reset Compiler to &Default")
  win.menu_item(config_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_TOGGLE_KEEP_GOING, "Toggle &Keep-going")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_TOGGLE_MAX_ERRORS, "Max &Errors 20/80")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_TOGGLE_SUBSYSTEM, "&Subsystem Windows/Console")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_RELOAD, "&Reload Configuration")
  win.menu_item(config_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(config_menu, win.MF_STRING, ID_CONFIG_SHOW, "&Show Configuration")

  win.menu_item(file_menu, win.MF_STRING, ID_FILE_OPEN_PROJECT, "&Open Project...\tCtrl+O")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_QUICK_OPEN, "Quick Open &File...\tCtrl+P")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_RECENT_FILES, "Recent Fil&es\tCtrl+E")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_NEW_PROJECT, "&New Project...")
  win.menu_item(file_menu, win.MF_STRING, ID_DESIGNER, "MiniGui &Designer...\tCtrl+Shift+M")
  win.menu_item(file_menu, win.MF_STRING, ID_NEW_FORM, "New MiniGui Form...")
  win.menu_item(file_menu, win.MF_STRING, ID_RELOAD_DISK, "Reload from Disk")
  win.menu_item(file_menu, win.MF_STRING, ID_RESTORE_PREVIOUS, "Restore Previous Save...")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_RELOAD, "&Reload Project\tCtrl+R")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_CLOSE_TAB, "&Close Tab")
  win.menu_item(file_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_SAVE, "&Save\tCtrl+S")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_SAVE_ALL, "Save &All\tCtrl+Shift+S")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_CLEAN, "&Clean")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_BUILD, "&Build\tF5")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_REBUILD, "&Rebuild")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_RUN, "&Run\tF6")
  win.menu_item(file_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_START, "Start &Debugging\tCtrl+F6")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_NATIVE, "Start Native Debugging\tCtrl+Shift+F6")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_NATIVE_LOCALS, "Start Native Debugging with Locals")
  win.menu_item(debug_menu, win.MF_STRING, ID_FILE_STOP, "Stop Debugging\tShift+F5")
  win.menu_item(debug_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_TOGGLE_BREAKPOINT, "Toggle Breakpoint\tF9")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_CONTINUE, "Debug Continue\tCtrl+F5")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_STEP, "Debug Step Into\tF10")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_OVER, "Debug Step Over\tF11")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_OUT, "Debug Step Out\tShift+F11")
  win.menu_item(debug_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_INSPECT, "Watch and Inspect...\tShift+F9")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_CONDITION, "Conditional Breakpoint...\tCtrl+Shift+F9")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_STACK, "Debug Call Stack")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_VARIABLES, "Debug Variables")
  win.menu_item(debug_menu, win.MF_STRING, ID_DEBUG_BREAKPOINTS, "Debug Breakpoints")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_STOP, "St&op\tShift+F5")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_TEST, "Run &Tests\tF7")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_TEST_CURRENT, "Run Current Test &File\tCtrl+F7")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_TEST_RELATED, "Run &Related Test File\tCtrl+Shift+F7")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_TEST_SELECTED, "Run Selected Test Case")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_TEST_RERUN_FAILED, "Rerun Failed Test Cases")
  win.menu_item(file_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(file_menu, win.MF_STRING, ID_PIXELS_VALIDATE, "MiniPixels: &Validate")
  win.menu_item(file_menu, win.MF_STRING, ID_PIXELS_PACK, "MiniPixels: &Pack Assets")
  win.menu_item(file_menu, win.MF_STRING, ID_PIXELS_BUILD, "MiniPixels: &Build")
  win.menu_item(file_menu, win.MF_STRING, ID_PIXELS_RUN, "MiniPixels: &Run")
  win.menu_item(file_menu, win.MF_STRING, ID_PIXELS_CATALOG, "MiniPixels: Asset &Catalog")
  win.menu_item(file_menu, win.MF_STRING, ID_PIXELS_PREVIEW, "MiniPixels: Visual P&review")
  win.menu_item(file_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_STATUS, "&Changes")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_DIFF_WORKING, "Working &Diff")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_DIFF_STAGED, "&Staged Diff")
  win.menu_item(git_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_STAGE, "&Stage Selected File")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_UNSTAGE, "&Unstage Selected File")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_COMMIT, "&Commit Staged Changes...")
  win.menu_item(git_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_HISTORY, "Commit &History")
  win.menu_item(git_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_VISUAL, "Visual Diff...")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_STAGED_VIEW, "Visual Staged Diff...")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_BRANCHES, "Local Branches...")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_BROWSER, "Commit Browser...")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_CONFLICTS, "Resolve Conflicts...")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_RESOLVED, "Mark Resolved...")
  win.menu_item(git_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_FETCH, "Fetch Current Branch from Origin...")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_PUSH, "Push Current Branch to Origin...")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_MERGE, "Merge Branch...")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_REBASE, "Rebase Current Branch...")
  win.menu_item(git_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(git_menu, win.MF_STRING, ID_GIT_FORCE, "Force Push with Lease...")
  win.menu_item(file_menu, win.MF_STRING, ID_FILE_EXIT, "E&xit")

  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_UNDO, "&Undo\tCtrl+Z")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_REDO, "&Redo\tCtrl+Y")
  win.menu_item(edit_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_CUT, "Cu&t\tCtrl+X")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_COPY, "&Copy\tCtrl+C")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_PASTE, "&Paste\tCtrl+V")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_SELECT_ALL, "Select &All\tCtrl+A")
  win.menu_item(edit_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_FIND, "&Find...\tCtrl+F")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_FIND_NEXT, "Find &Next\tF3")
  win.menu_item(edit_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(edit_menu, win.MF_STRING, ID_COMMAND_PALETTE, "Command &Palette...\tCtrl+Shift+P")
  win.menu_item(edit_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(refactor_menu, win.MF_STRING, ID_EDIT_RENAME_SYMBOL, "Rename &Symbol...\tF2")
  win.menu_item(refactor_menu, win.MF_STRING, ID_EXTRACT_VARIABLE, "Extract Variable...\tCtrl+Shift+E")
  win.menu_item(refactor_menu, win.MF_STRING, ID_EXTRACT_FUNCTION, "Extract Function...\tCtrl+Shift+T")
  win.menu_item(refactor_menu, win.MF_STRING, ID_ORGANIZE_IMPORTS, "Organize Imports...\tCtrl+Shift+I")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_COMPLETE, "&Complete\tCtrl+Space")
  win.menu_item(edit_menu, win.MF_STRING, hints.QUICK_FIX, "Quick Fix...\tCtrl+.")
  win.menu_item(edit_menu, win.MF_STRING, hints.PROBLEMS, "Live Compiler Problems")
  win.menu_item(edit_menu, win.MF_STRING, ID_EDIT_FORMAT, "Format &Document\tCtrl+Alt+F")
  gestures.menu(edit_menu)

  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_BACK, "Navigate &Back\tAlt+Left")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_FORWARD, "Navigate &Forward\tAlt+Right")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_TOGGLE_BOOKMARK, "Toggle &Bookmark\tCtrl+F2")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_BOOKMARKS, "&Bookmarks\tShift+F2")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_NEXT_BOOKMARK, "Next Bookmark\tAlt+Down")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_PREV_BOOKMARK, "Previous Bookmark\tAlt+Up")
  win.menu_item(nav_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_REVEAL_ACTIVE_FILE, "Reveal Active &File\tAlt+F1")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_OUTLINE, "&Outline")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_FILE_STRUCTURE, "File &Structure\tCtrl+F12")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_VARIABLES, "Variables && &Attributes")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_WORKSPACE_HEALTH, "Workspace &Health")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_TODOS, "&TODOs")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_TEST_EXPLORER, "Test &Explorer")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_RELATED_TESTS, "Related Te&sts")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_IMPORT_GRAPH, "Import &Graph")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_CALL_HIERARCHY, "Call &Hierarchy")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_SYMBOL_INFO, "Symbol &Info")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_CODE_INSPECTIONS, "Code &Inspections")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_PROJECT_INDEX, "Project &Index")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_PROJECT_SYMBOLS, "Project &Symbols")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_GOTO_SYMBOL, "Go to &Symbol...\tCtrl+T")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_GOTO_LINE, "&Go to Line...\tCtrl+G")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_GOTO_DEFINITION, "Go to &Definition\tF12")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_FIND_REFERENCES, "Find &References\tShift+F12")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_SEARCH_WORD, "Search &Word in Project")
  win.menu_item(nav_menu, win.MF_STRING, ID_NAV_PROBLEMS, "&Problems")
  win.menu_item(nav_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(nav_menu, win.MF_STRING, ID_ASSISTANT_PANEL, "&Assistant")
  win.menu_item(nav_menu, win.MF_STRING, ID_ASSISTANT_CONTEXT, "Assistant Tool &Context")

  win.menu_item(help_menu, win.MF_STRING, ID_HELP_WELCOME, "&Home")
  win.menu_item(help_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(help_menu, win.MF_STRING, ID_HELP_LANGUAGE, "MiniLang Language &Reference")
  win.menu_item(help_menu, win.MF_STRING, ID_HELP_LANGUAGE_SEARCH, "&Search MiniLang Help...")
  win.menu_item(help_menu, win.MF_STRING, ID_MINIDOC_GENERATE, "Generate Project Mini&Doc")
  win.menu_item(help_menu, win.MF_STRING, ID_MINIDOC_VIEW, "View Project MiniDoc")
  win.menu_item(help_menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(help_menu, win.MF_STRING, ID_HELP_ABOUT, "&About MiniIDE")

  win.menu_submenu(main_menu, win.MF_POPUP, file_menu, "&File")
  win.menu_submenu(main_menu, win.MF_POPUP, edit_menu, "&Edit")
  win.menu_submenu(main_menu, win.MF_POPUP, nav_menu, "&Navigation")
  win.menu_submenu(main_menu, win.MF_POPUP, refactor_menu, "&Refactor")
  win.menu_submenu(main_menu, win.MF_POPUP, debug_menu, "&Debug")
  win.menu_submenu(main_menu, win.MF_POPUP, git_menu, "&Git")
  win.menu_submenu(main_menu, win.MF_POPUP, config_menu, "&Configuration")
  win.menu_submenu(main_menu, win.MF_POPUP, help_menu, "&Help")

  return [main_menu, file_menu, edit_menu, nav_menu, config_menu, help_menu, git_menu, refactor_menu, debug_menu]
end function

/// Return the first project file.
/// @param p p value consumed by this operation.
function _first_project_file(p)
  // Walk collections defensively because project data can be partially populated.
  if typeof(p) != "struct" or typeof(p.files) != "array" then return "" end if
  if len(p.files) <= 0 then return "" end if
  for i = 0 to len(p.files) - 1
    f = p.files[i]
    if typeof(f) == "struct" and f.is_dir == false and project_model.is_source(f.path) then
      return f.path
    end if
  end for
  return ""
end function

/// Return the entry file.
/// @param p p value consumed by this operation.
function _entry_file(p)
  if gui_build.enabled(p) then
    code = try(gui_build.code_file(p))
    if typeof(code) == "string" and code != "" then return code end if
  end if
  path = project_model.project_entry_path(p)
  if fs.exists(path) then return path end if
  return _first_project_file(p)
end function

/// Send the label operation to a tab control.
/// @param st st value consumed by this operation.
/// @param idx idx value consumed by this operation.
function _tab_label(st, idx)
  if typeof(st.open_files) != "array" or idx < 0 or idx >= len(st.open_files) then return "" end if
  label = _basename(st.open_files[idx])
  if label == "" then label = "untitled" end if
  dirty = false
  if typeof(st.open_dirty) == "array" and idx < len(st.open_dirty) then
    if _is_generated_editor_path(st.open_files[idx]) == false then dirty = st.open_dirty[idx] end if
  end if
  if dirty then
    label = "*" + label
  end if
  return label
end function

/// Refresh tabs.
/// @param st st value consumed by this operation.
function _refresh_tabs(st)
  // Walk collections defensively because project data can be partially populated.
  win.tab_clear(st.tabbar)
  if typeof(st.open_files) == "array" and len(st.open_files) > 0 then
    for i = 0 to len(st.open_files) - 1
      gui.TabControl.addTab(desktop.control(st.tabbar), i, _tab_label(st, i))
    end for
  end if
  if st.active_tab >= 0 then gui.Control.setSelectedIndex(desktop.control(st.tabbar), st.active_tab) end if
  win.invalidate(st.tabbar, void, true)
  return st
end function

/// Keep the right editor in the same undo, save and recovery model as other tabs.
/// @param st Current IDE state.
function _sync_pin(st)
  change = gestures.pinChange(st)
  if typeof(change) != "array" then return st end if
  idx = change[0]
  st = _record_undo_snapshot(st, idx)
  st.open_redo[idx] = []
  return _replace_pin(st, idx, change[1])
end function

/// Transfer a secondary edit to the tab and refresh the dirty marker.
/// @param st Current IDE state.
/// @param idx Index of the pinned tab.
/// @param text Normalized document or transcript text.
function _replace_pin(st, idx, text)
  dirty = st.open_dirty[idx]
  st.open_texts[idx] = text
  st.open_folds[idx] = []
  st = _set_dirty_from_saved(st, idx)
  if dirty != st.open_dirty[idx] then st = _refresh_tabs(st) end if
  return st
end function

/// Synchronize active tab.
/// @param st st value consumed by this operation.
function _sync_active_tab(st)
  st = _sync_pin(st)
  if typeof(st.open_files) != "array" then return st end if
  idx = st.active_tab
  if idx < 0 or idx >= len(st.open_files) then return st end if
  if _is_generated_editor_path(st.open_files[idx]) then
    if idx < len(st.open_dirty) then st.open_dirty[idx] = false end if
    win.edit_set_modified(st.editor, false)
    return st
  end if
  if win.edit_is_modified(st.editor) == false then return st end if
  text = _read_editor(st)
  if idx < len(st.open_texts) and text != st.open_texts[idx] then
    was_dirty = st.open_dirty[idx]
    st = _record_undo_snapshot(st, idx)
    st.open_redo[idx] = []
    st.open_texts[idx] = text
    st = markdown.clear_cache(st, idx)
    st = _invalidate_markdown_view(st, idx)
    st = _set_dirty_from_saved(st, idx)
    st.last_editor_text = text
    st = _record_edit_activity(st)
    if was_dirty != st.open_dirty[idx] then
      st = _refresh_tabs(st)
      _set_title(st)
    end if
  else if idx < len(st.open_dirty) and st.open_dirty[idx] then
    // An edit and its undo may both precede the next editor snapshot.
    st = _set_dirty_from_saved(st, idx)
    if not st.open_dirty[idx] then
      st = _refresh_tabs(st)
      _set_title(st)
    end if
  end if
  win.edit_set_modified(st.editor, false)
  return st
end function

/// Switch to tab.
/// @param st st value consumed by this operation.
/// @param idx idx value consumed by this operation.
function _activate_tab(st, idx)
  st = _sync_pin(st)
  st = gestures.cancel(st)
  global _workspace
  _remember_caret(st)
  if typeof(st.open_files) != "array" then return st end if
  if idx < 0 or idx >= len(st.open_files) then return st end if
  st = _hide_autocomplete(st)
  st.last_undo_ms = 0
  st.active_tab = idx
  st.current_file = st.open_files[idx]
  text = ""
  if idx < len(st.open_texts) then text = st.open_texts[idx] end if
  st = _write_active_editor(st, text)
  win.edit_set_readonly(st.editor, _is_readonly_tab_path(st.current_file) or _active_is_markdown(st))
  st.last_editor_text = text
  if _active_is_markdown(st) == false then st = _invalidate_highlight(st) end if
  st.last_line_numbers_text = ""
  st.last_status_text = ""
  st.last_first_visible_line = -1
  st = _refresh_tabs(st)
  _set_title(st)
  st.last_w = -1
  st = _layout(st)
  if _active_is_markdown(st) == false then st = _apply_syntax_highlight(st) end if
  if _workspace is void == false then
    caret = _workspace.positions.getOr(st.current_file, 0)
    if caret > len(text) then caret = len(text) end if
    if caret > 0 then win.edit_setsel(st.editor, caret, caret); win.edit_scroll_caret(st.editor) end if
  end if
  win.focus_control(st.editor)
  return st
end function

/// Edit the startup form when available, otherwise create a new form.
/// @param st Current IDE state.
function _open_designer(st)
  path = ""
  if gui_build.enabled(st.project) then path = project_model.project_entry_path(st.project) end if
  if project_model.has_ext(st.current_file, ".mson") then path = st.current_file end if
  if path == "" then return _design_form(st, "") end if
  st = _sync_active_tab(st)
  idx = _path_index(st.open_files, path)
  if idx >= 0 then
    st = _close_tab(st, idx)
    if _path_index(st.open_files, path) >= 0 then return st end if
  end if
  return _open_file(st, path)
end function

/// Open a MiniGui form without replacing the active editor.
/// @param st Current IDE state.
/// @param path Local file path.
function _design_form(st, path)
  if typeof(st.project) != "struct" then return _set_log(st, "Open a project before designing a form.") end if
  st = _sync_active_tab(st)
  result = try(designer.show(st.project.root, path, st.font_ui, st.theme_mode == "dark", st.open_files, st.open_texts))
  win.focus_control(st.editor)
  if typeof(result) == "error" then
    if path != "" then return result end if
    return _set_log(st, "MiniGui Designer: " + result.message)
  end if
  if result != "" then
    st = _reload_tree_only(st)
    pending = designer.pending_handlers()
    if len(pending) == 3 then
      patch = [pending[0], pending[1], pending[2], len(pending[1])]
      return _stage_edits(st, [patch], "Saved form. Added missing handlers in " + _basename(pending[0]) + ".", false)
    end if
    return _set_log(st, "Saved MiniGui form: " + result)
  end if
  return st
end function

/// Open file.
/// @param st st value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
/// @param restore_text Open MSON as text when restoring a tab.
function _open_file(st, path, restore_text = false)
  if typeof(path) != "string" or path == "" then return st end if
  if s.endsWith(s.toLowerAscii(path), ".mlproj") then return _open_project_file(st, path) end if
  if not restore_text and s.endsWith(s.toLowerAscii(path), ".mson") and _path_index(st.open_files, path) < 0 then
    // Complex layouts remain editable in the normal source editor.
    shown = try(_design_form(st, path))
    if typeof(shown) == "struct" then return shown end if
    st = _set_log(st, "Opening MSON source: " + shown.message)
  end if
  lower_path = s.toLowerAscii(path)
  if s.endsWith(lower_path, ".png") or s.endsWith(lower_path, ".jpg") or s.endsWith(lower_path, ".jpeg") or s.endsWith(lower_path, ".gif") or s.endsWith(lower_path, ".webp") or s.endsWith(lower_path, ".wav") or s.endsWith(lower_path, ".mp3") or s.endsWith(lower_path, ".ogg") or s.endsWith(lower_path, ".flac") or s.endsWith(lower_path, ".mp4") or s.endsWith(lower_path, ".webm") then
    if asset_preview.show_file(path, st.font_ui) then return _set_log(st, "Previewed asset: " + path) end if
    return _set_log(st, "Asset preview could not be opened: " + path)
  end if
  st = _sync_active_tab(st)
  idx = _path_index(st.open_files, path)
  if idx >= 0 then
    if _is_markdown_path(path) and fs.exists(path) then
      updated = fs.readAllText(path)
      if typeof(updated) == "string" then
        updated = _normalize_editor_text(updated)
        if idx < len(st.open_texts) and st.open_texts[idx] != updated then
          st.open_texts[idx] = updated
          if idx < len(st.open_saved_texts) then st.open_saved_texts[idx] = updated end if
          st = _invalidate_markdown_view(st, idx)
        end if
      end if
    end if
    return _activate_tab(st, idx)
  end if

  if len(st.open_files) >= MAX_TABS then
    return _set_log(st, "Tab limit reached. Save or close a file before opening another one.")
  end if

  text = ""
  if fs.exists(path) then
    r = fs.readAllText(path)
    if typeof(r) == "string" then text = r end if
  end if
  text = _normalize_editor_text(text)
  st.open_files = st.open_files + [path]
  st.open_texts = st.open_texts + [text]
  st.open_saved_texts = st.open_saved_texts + [text]
  st.open_dirty = st.open_dirty + [false]
  st.open_undo = st.open_undo + [[]]
  st.open_redo = st.open_redo + [[]]
  st.open_folds = st.open_folds + [[]]
  st.open_markdown_sources = st.open_markdown_sources + [""]
  st.open_markdown_docs = st.open_markdown_docs + [markdown.empty_doc()]
  st.open_markdown_views = st.open_markdown_views + [0]
  st.open_markdown_view_sources = st.open_markdown_view_sources + [""]
  st.open_markdown_view_themes = st.open_markdown_view_themes + [""]
  return _activate_tab(st, len(st.open_files) - 1)
end function

/// Follow a Markdown link to another local page, an anchor, or an external file.
/// @param st Current IDE state.
/// @param x Horizontal click coordinate.
/// @param y Vertical click coordinate.
function _follow_markdown_link(st, x, y)
  link = markdown.link_at_editor(st, x, y)
  if typeof(link) != "struct" then return st end if
  target = link.link_target
  if typeof(target) != "string" or target == "" then return st end if
  if s.startsWith(target, "#") then return markdown.open_link_at(st, x, y) end if
  if s.startsWith(target, "http://") or s.startsWith(target, "https://") or s.startsWith(target, "mailto:") then
    win.open_external(st.hwnd, target)
    return st
  end if
  hash = s.indexOf(target, "#", 0)
  path_part = target
  anchor = ""
  if hash >= 0 then
    path_part = s.substr(target, 0, hash)
    anchor = s.substr(target, hash, len(target) - hash)
  end if
  if path_part == "" then return markdown.jump_to_anchor(st, anchor) end if
  if _is_virtual_doc_path(st.current_file) then return _set_log(st, "Link: " + target) end if
  resolved = path_part
  if _is_abs(path_part) == false then resolved = project_model.path_join(project_model.dirname(st.current_file), path_part) end if
  if fs.exists(resolved) == false then return _set_log(st, "Linked file not found: " + resolved) end if
  lower = s.toLowerAscii(path_part)
  if s.endsWith(lower, ".md") or s.endsWith(lower, ".markdown") then
    st = _open_file(st, resolved)
    if anchor != "" then return markdown.jump_to_anchor(st, anchor) end if
    return st
  end if
  win.open_external(st.hwnd, resolved)
  return st
end function

/// Open virtual tab.
/// @param st st value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
/// @param text Text consumed by the operation.
function _open_virtual_tab(st, path, text)
  if typeof(path) != "string" or path == "" then return st end if
  if typeof(text) != "string" then text = "" end if
  st = _sync_active_tab(st)
  text = _normalize_editor_text(text)
  idx = _path_index(st.open_files, path)
  if idx >= 0 then
    st.open_texts[idx] = text
    st.open_saved_texts[idx] = text
    st.open_dirty[idx] = false
    st.open_undo[idx] = []
    st.open_redo[idx] = []
    st.open_folds[idx] = []
    st = markdown.clear_cache(st, idx)
    st = _invalidate_markdown_view(st, idx)
    return _activate_tab(st, idx)
  end if

  if len(st.open_files) >= MAX_TABS then
    return _set_log(st, "Tab limit reached. Save or close a file before opening another one.")
  end if

  st.open_files = st.open_files + [path]
  st.open_texts = st.open_texts + [text]
  st.open_saved_texts = st.open_saved_texts + [text]
  st.open_dirty = st.open_dirty + [false]
  st.open_undo = st.open_undo + [[]]
  st.open_redo = st.open_redo + [[]]
  st.open_folds = st.open_folds + [[]]
  st.open_markdown_sources = st.open_markdown_sources + [""]
  st.open_markdown_docs = st.open_markdown_docs + [markdown.empty_doc()]
  st.open_markdown_views = st.open_markdown_views + [0]
  st.open_markdown_view_sources = st.open_markdown_view_sources + [""]
  st.open_markdown_view_themes = st.open_markdown_view_themes + [""]
  return _activate_tab(st, len(st.open_files) - 1)
end function

/// Check editor dirty.
/// @param st st value consumed by this operation.
function _check_editor_dirty(st)
  st = _sync_pin(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_files) then return st end if
  if _is_generated_editor_path(st.open_files[st.active_tab]) then
    if _active_is_markdown(st) then
      if st.highlight_pending then st = _refresh_active_markdown_view(st, true) end if
    end if
    if st.active_tab < len(st.open_dirty) and st.open_dirty[st.active_tab] then
      st.open_dirty[st.active_tab] = false
      st = _refresh_tabs(st)
      _set_title(st)
    end if
    win.edit_set_modified(st.editor, false)
    return st
  end if
  if win.edit_is_modified(st.editor) == false then return st end if
  now = win.ticks_ms()
  if st.last_edit_ms > 0 and now - st.last_edit_ms < EDIT_SYNC_IDLE_MS then
    st = _mark_active_dirty_pending(st)
    st.highlight_pending = true
    return st
  end if
  return _sync_active_tab(st)
end function

/// Send the handle index operation to a tree-view control.
/// @param st st value consumed by this operation.
/// @param handle Native or runtime handle used by the operation.
function _tree_handle_index(st, handle)
  // Walk collections defensively because project data can be partially populated.
  if typeof(st.tree_handles) != "array" then return -1 end if
  if len(st.tree_handles) <= 0 then return -1 end if
  for i = 0 to len(st.tree_handles) - 1
    if st.tree_handles[i] == handle then return i end if
  end for
  return -1
end function

/// Send the icon operation to a tree-view control.
/// @param path Path of the file or directory used by the operation.
/// @param is_dir is_dir value consumed by this operation.
function _tree_icon(path, is_dir)
  if is_dir then return 0 end if
  if s.endsWith(s.toLowerAscii(path), ".mlproj") then return 2 end if
  return 1
end function

/// Populate project tree.
/// @param st st value consumed by this operation.
function _populate_project_tree(st)
  previous = try(prefs.saveTree(st))
  // Walk collections defensively because project data can be partially populated.
  win.tree_clear(st.tree)
  handles = []
  paths = []
  dirs = []

  root_name = "MiniIDE"
  root_path = "."
  if typeof(st.project) == "struct" then
    root_name = st.project.name
    root_path = st.project.root
  end if
  folder = project_model.basename(root_path)
  if folder != "" and folder != root_name then root_name = root_name + "  [" + folder + "]" end if
  root_handle = win.tree_insert(st.tree, win.TVI_ROOT, root_name, -1, 2)
  handles = handles + [root_handle]
  paths = paths + [root_path]
  dirs = dirs + [true]

  parents = array(32, root_handle)
  if typeof(st.project) == "struct" and typeof(st.project.files) == "array" and len(st.project.files) > 0 then
    for i = 0 to len(st.project.files) - 1
      f = st.project.files[i]
      if typeof(f) != "struct" then continue end if
      parent = root_handle
      if f.depth >= 0 and f.depth < len(parents) then parent = parents[f.depth] end if
      item_handle = win.tree_insert(st.tree, parent, f.name, i, _tree_icon(f.path, f.is_dir))
      handles = handles + [item_handle]
      paths = paths + [f.path]
      dirs = dirs + [f.is_dir]
      if f.is_dir and f.depth + 1 < len(parents) then
        parents[f.depth + 1] = item_handle
      end if
    end for
  end if
  st.tree_handles = handles
  st.tree_paths = paths
  st.tree_is_dir = dirs
  restored = try(prefs.restoreTree(st))
  st.current_sel = -1
  return st
end function

// One workspace is attached to each running IDE instance.
_workspace = void
const ID_RELOAD_DISK = 1442
const ID_RESTORE_PREVIOUS = 1443

/// Remember the caret separately for each mounted document.
/// @param st Current IDE state.
function _remember_caret(st)
  global _workspace
  if _workspace is void or st.active_tab < 0 or st.current_file == "" then return end if
  if st.active_tab >= len(st.open_files) or st.open_files[st.active_tab] != st.current_file then return end if
  _workspace.positions.set(st.current_file, win.edit_getsel(st.editor)[1])
end function

/// Restore only files from this workspace, never execute a saved command.
/// @param st Current IDE state.
function _restore_session(st)
  global _workspace
  global _compilerOutput
  _compilerOutput = "Build the project (F5) to see compiler output."
  _workspace = session.create(st.project.root)
  terminal.reset(st)
  prefs.load(_workspace.dir)
  st.last_w = -1
  data = try(session.load(_workspace))
  if typeof(data) != "array" then data = [[], "", []] end if
  st.debug_breakpoints = data[2]
  for each row in data[0]
    if len(st.open_files) >= MAX_TABS then break end if
    path = row[0]
    st = _open_file(st, path, true)
    idx = _path_index(st.open_files, path)
    if idx >= 0 and row[2] != row[3] and row[2] != st.open_texts[idx] and not _is_generated_editor_path(path) then
      st.open_saved_texts[idx] = row[3]
      st.open_texts[idx] = row[2]
      st.open_dirty[idx] = true
      _workspace.recovered = _workspace.recovered + 1
      st = _activate_tab(st, idx)
    end if
  end for
  if len(st.open_files) == 0 then return _open_file(st, _entry_file(st.project), true) end if
  active = _path_index(st.open_files, data[1])
  if active >= 0 then st = _activate_tab(st, active) end if
  return st
end function

/// Periodically write a private snapshot. Never save a draft into the project.
/// @param st Current IDE state.
/// @param force Bypass the periodic checkpoint delay.
/// @param discard Remove recovery drafts when true.
function _session_tick(st, force, discard)
  global _workspace
  if _workspace is void then return st end if
  now = win.ticks_ms()
  if not force and now >= _workspace.lastTick and now - _workspace.lastTick < 2000 then return st end if
  if not force and (now - st.last_scroll_ms < 250 or now - st.last_edit_ms < 250) and now - _workspace.lastTick < 10000 then return st end if
  _workspace.lastTick = now
  treeSaved = try(prefs.saveTree(st))
  st = _sync_active_tab(st)
  _remember_caret(st)
  if not force and st.active_tab >= 0 and not _is_generated_editor_path(st.current_file) then
    path = st.current_file
    current = try(fs.readAllText(path))
    changed = typeof(current) != "string"
    if not changed then changed = session.normalized(current) != st.open_saved_texts[st.active_tab] end if
    if changed and not _workspace.changed.has(path) then
      _workspace.changed.set(path, true)
      st = _record_event(st, "WARN", "editor", "External change: " + path)
    else if not changed then
      _workspace.changed.remove(path)
    end if
  end if
  stored = try(session.checkpoint(_workspace, st, discard))
  if typeof(stored) == "error" then _workspace.warning = "Session backup failed" end if
  return st
end function

/// Reload a changed file with confirmation, or stage its previous save for review.
/// @param st Current IDE state.
/// @param from_history Read the previous saved version instead of the current disk file.
function _restore_version(st, from_history)
  global _workspace
  st = _sync_active_tab(st)
  i = st.active_tab
  if i < 0 or _is_generated_editor_path(st.current_file) then return _set_log(st, "Open an editable file first.") end if
  path = st.current_file
  source = void
  if from_history then
    source = try(session.previous(_workspace, path))
  else
    source = try(fs.readAllText(path))
  end if
  if typeof(source) != "string" then return _set_log(st, "No readable version available for " + path) end if
  if st.open_dirty[i] then
    answer = win.message_box(st.hwnd, "Replace unsaved edits in " + _basename(path) + "? You can undo this action.", "Restore File", win.MB_YESNO | win.MB_ICONWARNING | win.MB_DEFBUTTON2)
    if answer != win.IDYES then return st end if
  end if
  source = session.normalized(source)
  st = _record_undo_snapshot(st, i)
  st.open_redo[i] = []
  if not from_history then
    st.open_saved_texts[i] = source
    _workspace.changed.remove(path)
  end if
  st = _replace_active_text(st, source)
  if from_history then return _set_log(st, "Previous save loaded into the editor. Review it before saving.") end if
  return _set_log(st, "Reloaded " + path)
end function

/// Save current.
/// @param st st value consumed by this operation.
function _save_current(st)
  global _workspace
  secondary = gestures.pinned(st, true)
  if secondary >= 0 then
    result = _save_all_open(st, secondary)
    if not result[1] then return _set_log(result[0], result[2]) end if
    return result[0]
  end if
  if typeof(st.current_file) != "string" or st.current_file == "" then
    return _set_log(st, "No file is open.")
  end if
  if _is_readonly_tab_path(st.current_file) then
    return _set_log(st, "This tab is read-only.")
  end if
  idx = st.active_tab
  st = _sync_active_tab(st)
  text = ""
  if idx >= 0 and idx < len(st.open_texts) then
    text = st.open_texts[idx]
  else
    text = _read_editor(st)
  end if
  if idx >= 0 and idx < len(st.open_files) then
    st.open_texts[idx] = text
  end if
  wr = try(session.save(_workspace, st.current_file, text, _saved_text_at(st, idx)))
  if typeof(wr) == "error" then
    return _set_log(st, "Save failed: " + wr.message)
  end if
  if idx >= 0 and idx < len(st.open_saved_texts) then st.open_saved_texts[idx] = text end if
  if idx >= 0 and idx < len(st.open_dirty) then st.open_dirty[idx] = false end if
  st.last_editor_text = text
  st = _refresh_tabs(st)
  _set_title(st)
  return _set_log(st, "Saved " + st.current_file)
end function

/// Return the dirty tab names.
/// @param st st value consumed by this operation.
function _dirty_tab_names(st)
  // Walk collections defensively because project data can be partially populated.
  if typeof(st.open_files) != "array" or typeof(st.open_dirty) != "array" then return "" end if
  if len(st.open_files) == 0 then return "" end if
  names = ""
  for i = 0 to len(st.open_files) - 1
    if i < len(st.open_dirty) and st.open_dirty[i] then
      if _is_generated_editor_path(st.open_files[i]) then continue end if
      if names != "" then names = names + ", " end if
      names = names + _basename(st.open_files[i])
    end if
  end for
  return names
end function

/// Return true when any open tab has unsaved changes.
/// @param st st value consumed by this operation.
function _has_dirty_tabs(st)
  return _dirty_tab_names(st) != ""
end function

/// Guard no dirty.
/// @param st st value consumed by this operation.
/// @param action_name action_name value consumed by this operation.
function _guard_no_dirty(st, action_name)
  st = _sync_active_tab(st)
  dirty = _dirty_tab_names(st)
  if dirty == "" then return [st, true] end if
  st = _set_log(st, "Unsaved changes: " + dirty + ". Please save before " + action_name + ".")
  return [st, false]
end function

/// Collect decisions before saving anything. The caller closes tabs only on success.
/// @param st Current IDE state.
/// @param only Index of the single tab being closed, or -1 for a group.
/// @param keep Index of a tab excluded from the group.
function _confirm_close(st, only = -1, keep = -1)
  st = _sync_active_tab(st)
  st.context_tab = -1
  if len(st.open_files) == 0 then return [st, true] end if
  pending = []
  for i = 0 to len(st.open_files) - 1
    if i == keep or (only >= 0 and i != only) then continue end if
    if i >= len(st.open_dirty) or not st.open_dirty[i] then continue end if
    if _is_generated_editor_path(st.open_files[i]) then continue end if
    pending = pending + [i]
  end for
  saves = []
  position = 0
  for each idx in pending
    position = position + 1
    path = st.open_files[idx]
    choice = choices.saveChanges(st, _basename(path), path, position, len(pending))
    if choice == "cancel" then
      win.focus_control(st.editor)
      return [st, false]
    end if
    if choice == "save" then saves = saves + [idx] end if
  end for
  for each idx in saves
    result = _save_all_open(st, idx)
    st = result[0]
    if not result[1] then
      st = _set_log(st, result[2])
      win.message_box(st.hwnd, result[2], "Save failed", win.MB_ICONWARNING)
      win.focus_control(st.editor)
      return [st, false]
    end if
  end for
  return [st, true]
end function

/// Save all open.
/// @param st st value consumed by this operation.
/// @param only Tab to save, or -1 for all dirty tabs.
function _save_all_open(st, only = -1)
  global _workspace
  // Walk collections defensively because project data can be partially populated.
  st = _sync_active_tab(st)
  if typeof(st.open_files) != "array" or len(st.open_files) == 0 then return [st, true, ""] end if
  for i = 0 to len(st.open_files) - 1
    if only >= 0 and i != only then continue end if
    dirty = false
    if i < len(st.open_dirty) then dirty = st.open_dirty[i] end if
    if _is_generated_editor_path(st.open_files[i]) then dirty = false end if
    if dirty == false then continue end if
    text = ""
    if i < len(st.open_texts) then text = st.open_texts[i] end if
    wr = try(session.save(_workspace, st.open_files[i], text, _saved_text_at(st, i)))
    if typeof(wr) == "error" then
      return [st, false, "Save failed: " + st.open_files[i] + ": " + wr.message]
    end if
    if i < len(st.open_saved_texts) then st.open_saved_texts[i] = text end if
    if i < len(st.open_dirty) then st.open_dirty[i] = false end if
  end for
  st = _refresh_tabs(st)
  _set_title(st)
  return [st, true, ""]
end function

/// Save all dirty editable tabs.
/// @param st st value consumed by this operation.
function _save_all(st)
  dirty = _dirty_tab_names(st)
  result = _save_all_open(st)
  st = result[0]
  if result[1] == false then return _set_log(st, result[2]) end if
  if dirty == "" then return _set_log(st, "Save All: no unsaved files.") end if
  return _set_log(st, "Save All: saved " + dirty + ".")
end function

/// Find a workspace tool relative to the project, IDE executable, or launch directory.
/// @param st Current IDE state.
/// @param relative_path Workspace-relative tool path.
function _find_workspace_tool(st, relative_path)
  base = st.project.root
  for i = 0 to 5
    candidate = project_model.path_join(base, relative_path)
    if fs.exists(candidate) then return project_model.abspath(candidate) end if
    base = project_model.path_join(base, "..")
  end for
  executable = try(process.executablePath())
  if typeof(executable) == "string" and executable != "" then
    base = project_model.dirname(executable)
    for i = 0 to 5
      candidate = project_model.path_join(base, relative_path)
      if fs.exists(candidate) then return project_model.abspath(candidate) end if
      base = project_model.path_join(base, "..")
    end for
  end if
  launch_dir = try(process.currentDirectory())
  if typeof(launch_dir) == "string" and launch_dir != "" then
    base = launch_dir
    for i = 0 to 5
      candidate = project_model.path_join(base, relative_path)
      if fs.exists(candidate) then return project_model.abspath(candidate) end if
      base = project_model.path_join(base, "..")
    end for
  end if
  return ""
end function

/// Start a background integration command with captured output.
/// @param st Current IDE state.
/// @param mode Name of the running integration.
/// @param tool Native executable path.
/// @param args Quoted argument tail.
function _start_integration_job(st, mode, tool, args)
  if st.build_running then return _set_log(st, "A background process is already running. Stop it first.") end if
  st.build_log_prefix = ""
  job = build_service.start_tool(st.project.root, tool, args, project_model.path_join(st.project.root, "build\\last_" + mode + ".log"))
  st.build_job = job
  st.build_mode = mode
  st.build_running = build_service.job_started(job)
  st.build_last_poll_ms = 0
  st.build_last_log = _format_build_log(st, job.log_text, st.build_running, job.exit_code)
  return _set_log(st, st.build_last_log)
end function

/// Locate the optional MiniPixels adapter beside the installed IDE.
function _pixels_tool()
  filename = "miniide_pixels"
#if TARGET_OS == "windows"
  filename = filename + ".exe"
#endif
  return project_model.path_join(project_model.dirname(process.executablePath()),filename)
end function

/// Locate the SDK source tree for compiling MiniPixels applications.
function _pixels_sdk()
  configured = process.environment("MINIPIXELS_ROOT")
  if typeof(configured) == "string" and configured != "" then return project_model.abspath(configured) end if
  base = project_model.dirname(process.executablePath())
  for i = 0 to 4
    candidate = project_model.path_join(base,"MiniPixels")
    if fs.isFile(project_model.path_join(candidate,"src/minipixels/tools/generator.ml")) then return candidate end if
    base = project_model.dirname(base)
  end for
  return ""
end function

/// Run the native MiniPixels project adapter.
/// @param st Current IDE state.
/// @param action MiniPixels command.
function _run_pixels_command(st, action)
  manifest = project_model.path_join(st.project.root, "minipixels.json")
  if not fs.isFile(manifest) then return _set_log(st, "MiniPixels: minipixels.json is missing from this project.") end if
  driver = _pixels_tool()
  if not fs.isFile(driver) then return _set_log(st,"Rebuild MiniIDE with the MiniPixels SDK to enable this command.") end if
  saved = _save_all_open(st)
  st = saved[0]
  if saved[1] == false then return _set_log(st, saved[2]) end if
  args = action + " " + build_service._q(manifest)
  if action == "build" or action == "rebuild" or action == "run" then
    root = _pixels_sdk()
    if root == "" then return _set_log(st,"Set MINIPIXELS_ROOT to the native SDK.") end if
    compiler = project_model.resolve_project_path(st.project,_effective_compiler(st))
    args = args + " " + build_service._q(compiler) + " " + build_service._q(root) + " " + st.build_profile
  end if
  return _start_integration_job(st, "pixels-" + action, driver, args)
end function

/// Build the local asset catalog and optional visual gallery.
/// @param st Current IDE state.
/// @param preview Open the visual gallery after generation.
function _generate_pixels_catalog(st, preview)
  manifest = project_model.path_join(st.project.root, "minipixels.json")
  if fs.exists(manifest) == false then return _set_log(st, "MiniPixels: minipixels.json is missing from this project.") end if
  tool = _pixels_tool()
  if not fs.isFile(tool) then return _set_log(st, "Install the native MiniPixels adapter beside MiniIDE.") end if
  saved = _save_all_open(st)
  st = saved[0]
  if saved[1] == false then return _set_log(st, saved[2]) end if
  out_dir = project_model.path_join(st.project.root, "build\\miniide-assets")
  args = "catalog " + build_service._q(manifest) + " " + build_service._q(out_dir)
  mode = "pixels-catalog"
  if preview then mode = "pixels-preview" end if
  return _start_integration_job(st, mode, tool, args)
end function

/// Generate MiniDoc for the active project.
/// @param st Current IDE state.
function _generate_minidoc(st)
  if st.project.kind == "minipixels" then
    generated_assets = project_model.path_join(st.project.root, "build\\generated\\generated\\assets.ml")
    if fs.exists(generated_assets) == false then return _run_pixels_command(st, "generate") end if
  end if
#if TARGET_OS == "linux"
  tool = _find_workspace_tool(st, "MiniDoc/build/minidoc")
#else
  tool = _find_workspace_tool(st, "MiniDoc\\build\\minidoc.exe")
#endif
  if tool == "" then return _set_log(st, "MiniDoc: build\\minidoc.exe was not found in the workspace.") end if
  saved = _save_all_open(st)
  st = saved[0]
  if saved[1] == false then return _set_log(st, saved[2]) end if
  config = project_model.path_join(st.project.root, "minidoc.toml")
  args = ""
  has_compiler_include = false
  if fs.exists(config) then
    args = "--config \"" + config + "\""
    config_text = try(fs.readAllText(config))
    if typeof(config_text) == "string" then
      config_text = s.toLowerAscii(config_text)
      has_compiler_include = s.indexOf(config_text, "minilangcompiler", 0) >= 0 or s.indexOf(config_text, "release_", 0) >= 0
    end if
  else
    args = "\"" + project_model.project_entry_path(st.project) + "\" --name \"" + st.project.name + "\""
    if typeof(st.project.import_paths) == "array" then
      for i = 0 to len(st.project.import_paths) - 1
        args = args + " -I \"" + project_model.resolve_project_path(st.project, st.project.import_paths[i]) + "\""
      end for
    end if
    if st.project.kind == "minipixels" then
      pixels_root = _pixels_sdk()
      if pixels_root != "" then
        pixels_src = project_model.path_join(pixels_root,"src")
        args = args + " -I \"" + pixels_src + "\""
      end if
      generated_src = project_model.path_join(st.project.root, "build\\generated")
      if fs.exists(generated_src) then args = args + " -I \"" + generated_src + "\"" end if
    end if
  end if
  compiler = _effective_compiler(st)
  compiler_root = project_model.dirname(compiler)
  compiler_root = project_model.dirname(compiler_root)
  if has_compiler_include == false and fs.exists(project_model.path_join(compiler_root, "std")) then args = args + " -I \"" + compiler_root + "\"" end if
  md_out = project_model.path_join(st.project.root, "build\\minidoc\\markdown")
  html_out = project_model.path_join(st.project.root, "build\\minidoc\\html")
  args = args + " --format all --keep-going --md-out \"" + md_out + "\" --html-out \"" + html_out + "\""
  return _start_integration_job(st, "minidoc-generate", tool, args)
end function

/// Return true when generated MiniDoc predates a relevant source file.
/// @param st Current IDE state.
/// @param path Generated Markdown index path.
function _minidoc_is_stale(st, path)
  output_time = build_service._file_write_time(path)
  if output_time < 0 then return true end if
  if _has_dirty_tabs(st) then return true end if
  project_files = project_model.scan_files(st.project.root)
  if typeof(project_files) == "array" and len(project_files) > 0 then
    for i = 0 to len(project_files) - 1
      file = project_files[i]
      if typeof(file) != "struct" or file.is_dir then continue end if
      lower = s.toLowerAscii(file.path)
      if project_model.is_source(lower) or s.endsWith(lower, ".mlproj") or s.endsWith(lower, "minipixels.json") or s.endsWith(lower, "minidoc.toml") then
        if build_service._file_write_time(file.path) > output_time then return true end if
      end if
    end for
  end if
  config = project_model.path_join(st.project.root, "minidoc.toml")
  if build_service._file_write_time(config) > output_time then return true end if
  generated = project_model.path_join(st.project.root, "build\\generated\\generated\\assets.ml")
  if build_service._file_write_time(generated) > output_time then return true end if
  return false
end function

/// Open fresh generated documentation, regenerating it after source changes.
/// @param st Current IDE state.
function _view_minidoc(st)
  path = project_model.path_join(st.project.root, "build\\minidoc\\markdown\\README.md")
  if _minidoc_is_stale(st, path) == false then return _open_file(st, path) end if
  return _generate_minidoc(st)
end function

/// Add native source symbols for the Debug profile without changing Release builds.
/// @param st Current IDE state.
function _profile_compile_args(st)
  args = st.build_extra_args
  if typeof(args) != "string" then args = "" end if
  if project_config.load_bool(st.project,"compilerTimings",true) and not s.contains(args,"--profile-compiler") then args = s.trim(args+" --profile-compiler") end if
  if st.build_profile != "debug" then return args end if
  if s.indexOf(" " + args + " ", " --debug-info ", 0) < 0 then args = args + " --debug-info" end if
#if TARGET_OS == "windows"
  if project_config.load_bool(st.project, "debug.pdb", false) and s.indexOf(" " + args + " ", " --pdb ", 0) < 0 then args = args + " --pdb" end if
#endif
  return s.trim(args)
end function

/// Start compile job.
/// @param st st value consumed by this operation.
/// @param mode Mode selecting the requested behavior.
function _start_compile_job(st, mode)
  if gui_build.enabled(st.project) then
    args = try(gui_build.prepare(st.project))
    if typeof(args) == "error" then return _set_log(st, "MiniGui: " + args.message) end if
    return _start_integration_job(st, "generate-" + mode, gui_build.generator(), args)
  end if
  return _compile_source(st, mode)
end function

/// Compile the generated wrapper with the selected build profile and import paths.
/// @param st Current IDE state.
/// @param mode Requested operation.
function _compile_source(st, mode)
  global _buildStart
  _buildStart = win.ticks_ms()
  st.build_log_prefix = ""
  target = st.project
  subsystem = st.build_subsystem
  if gui_build.enabled(target) then
    target = gui_build.compile_project(target, _effective_compiler(st))
    subsystem = "windows"
  end if
  job = build_service.start_compile_with_options(target, st.compiler_path, st.build_keep_going, st.build_max_errors, subsystem, _profile_compile_args(st))
  st.build_job = job
  st.build_mode = mode
  st.build_running = build_service.job_started(job)
  st.build_last_poll_ms = 0
  if st.build_running == false then
    log = _format_build_log(st, job.log_text, false, job.exit_code)
    st.build_last_log = log
    return _compiler_log(st,log,true)
  end if
  log = _format_build_log(st, "", true, build_service.STILL_ACTIVE)
  if mode == "compile-run" then
    log = "Run: the project is newer than the program, building first.\r\n\r\n" + log
  end if
  st.build_last_log = log
  st = _compiler_log(st,log,true)
  return st
end function

/// Start run job, optionally keeping a previous compile log above live program output.
/// @param st st value consumed by this operation.
/// @param prefix prefix value consumed by this operation.
function _start_run_job_with_prefix(st, prefix)
  // Keep process setup and state capture together for reliable polling.
  job = build_service.start_run_output(st.project)
  st.build_job = job
  st.build_mode = "run"
  st.build_running = build_service.job_started(job)
  st.build_last_poll_ms = 0
  if typeof(prefix) != "string" then prefix = "" end if
  st.build_log_prefix = prefix
  if st.build_running == false then
    log = _format_build_log(st, job.log_text, false, job.exit_code)
    st.build_last_log = log
    return _set_log(st, log)
  end if
  log = _format_build_log(st, "", true, build_service.STILL_ACTIVE)
  st.build_last_log = log
  st = _set_log(st, log)
  return st
end function

/// Start run job.
/// @param st st value consumed by this operation.
function _start_run_job(st)
  return _start_run_job_with_prefix(st, "")
end function

/// Start test compile job.
/// @param st st value consumed by this operation.
function _start_test_compile_job(st)
  global _buildStart
  _buildStart = win.ticks_ms()
  // Keep process setup and state capture together for reliable polling.
  job = build_service.start_test_compile_with_options(st.project, st.compiler_path, st.build_keep_going, st.build_max_errors, "console", _profile_compile_args(st))
  st.build_job = job
  st.build_mode = "test-compile"
  st.build_running = build_service.job_started(job)
  st.build_last_poll_ms = 0
  st.build_log_prefix = ""
  if st.build_running == false then
    log = _format_build_log(st, job.log_text, false, job.exit_code)
    st.build_last_log = log
    return _compiler_log(st,log,true)
  end if
  log = _format_build_log(st, "", true, build_service.STILL_ACTIVE)
  st.build_last_log = log
  return _compiler_log(st,log,true)
end function

/// Start compiling a specific test file.
/// @param st st value consumed by this operation.
/// @param test_file test_file value consumed by this operation.
/// @param mode Mode selecting the requested behavior.
/// @param label label value consumed by this operation.
function _start_test_file_compile_job(st, test_file, mode, label)
  global _buildStart
  _buildStart = win.ticks_ms()
  // Keep process setup and state capture together for reliable polling.
  if typeof(mode) != "string" or mode == "" then mode = "test-current-compile" end if
  if typeof(label) != "string" or label == "" then label = "Run Current Test File" end if
  job = build_service.start_test_file_compile_with_options(st.project, test_file, st.compiler_path, st.build_keep_going, st.build_max_errors, "console", _profile_compile_args(st))
  st.build_job = job
  st.build_mode = mode
  st.build_running = build_service.job_started(job)
  st.build_last_poll_ms = 0
  st.build_log_prefix = ""
  if st.build_running == false then
    log = _format_build_log(st, job.log_text, false, job.exit_code)
    st.build_last_log = log
    return _compiler_log(st,log,true)
  end if
  log = label + ": " + _project_relative_path(st, test_file) + "\r\n\r\n" + _format_build_log(st, "", true, build_service.STILL_ACTIVE)
  st.build_last_log = log
  return _compiler_log(st,log,true)
end function

/// Start compiling the current test file.
/// @param st st value consumed by this operation.
/// @param test_file test_file value consumed by this operation.
function _start_current_test_compile_job(st, test_file)
  return _start_test_file_compile_job(st, test_file, "test-current-compile", "Run Current Test File")
end function

/// Start compiling a related test file.
/// @param st st value consumed by this operation.
/// @param test_file test_file value consumed by this operation.
function _start_related_test_compile_job(st, test_file)
  return _start_test_file_compile_job(st, test_file, "test-related-compile", "Run Related Test File")
end function

/// Start test run job, optionally keeping a previous test compile log above live test output.
/// @param st st value consumed by this operation.
/// @param prefix prefix value consumed by this operation.
function _start_test_run_job_with_prefix(st, prefix)
  // Keep process setup and state capture together for reliable polling.
  job = build_service.start_test_output(st.project)
  st.build_job = job
  st.build_mode = "test-run"
  st.build_running = build_service.job_started(job)
  st.build_last_poll_ms = 0
  if typeof(prefix) != "string" then prefix = "" end if
  st.build_log_prefix = prefix
  if st.build_running == false then
    log = _format_build_log(st, job.log_text, false, job.exit_code)
    st.build_last_log = log
    return _set_log(st, log)
  end if
  log = _format_build_log(st, "", true, build_service.STILL_ACTIVE)
  st.build_last_log = log
  return _set_log(st, log)
end function

/// Start test run job.
/// @param st st value consumed by this operation.
function _start_test_run_job(st)
  return _start_test_run_job_with_prefix(st, "")
end function

/// Build project.
/// @param st st value consumed by this operation.
function _build_project(st)
  if st.project.kind == "minipixels" then return _run_pixels_command(st, "build") end if
  if st.build_running then
    return _set_log(st, st.build_last_log + "\r\n\r\nA background process is already running.")
  end if
  save_result = _save_all_open(st)
  st = save_result[0]
  if save_result[1] == false then return _set_log(st, save_result[2]) end if
  return _start_compile_job(st, "compile")
end function

/// Run project.
/// @param st st value consumed by this operation.
function _run_project(st)
  if st.project.kind == "minipixels" then return _run_pixels_command(st, "run") end if
  if st.build_running then
    return _set_log(st, st.build_last_log + "\r\n\r\nA background process is already running.")
  end if
  save_result = _save_all_open(st)
  st = save_result[0]
  if save_result[1] == false then return _set_log(st, save_result[2]) end if
  if build_service.needs_recompile(st.project) then
    return _start_compile_job(st, "compile-run")
  end if
  return _start_run_job(st)
end function

/// Return the per-project debug-control directory.
/// @param st Current IDE state.
function _debug_dir(st)
  return project_model.path_join(st.project.root, "build\\miniide-debug")
end function

/// Keep watch expressions and conditions with the current user's project preferences.
/// @param st Current IDE state.
function _debug_settings(st)
  global _workspace
  return debugger_ui.settings_path(_workspace, _debug_dir(st))
end function

/// Inspect the current frame or prepare watches for the next stop.
/// @param st Current IDE state.
function _debug_inspect(st)
  if st.build_running and st.build_mode == "debug" then st = _debug_poll_break(st, build_service.job_log(st.build_job)) end if
  initial = ""
  if st.active_tab >= 0 and project_model.is_source(st.current_file) then
    sel = win.edit_getsel(st.editor)
    if sel[1] > sel[0] and sel[1] - sel[0] <= 256 then initial = s.substr(_read_editor(st), sel[0], sel[1] - sel[0]) end if
    if s.indexOf(initial, "\n", 0) >= 0 then initial = "" end if
  end if
  debugger_ui.inspect(st, _debug_dir(st), _debug_settings(st), initial)
  return st
end function

/// Edit a condition or create a new breakpoint at the cursor.
/// @param st Current IDE state.
function _debug_condition(st)
  if not project_model.is_source(st.current_file) then return _set_log(st, "Open a MiniLang source file first.") end if
  line_no = _display_to_source_line(_read_editor(st), _active_folds(st), win.edit_line_from_char(st.editor, win.edit_getsel(st.editor)[0])) + 1
  key = _debug_breakpoint_key(st, st.current_file, line_no)
  path = _debug_settings(st)
  expr = debugger_ui.condition(st, key, debugger_ui.lookup(debugger_ui.conditions(path), key))
  if typeof(expr) != "string" then return st end if
  if not debugger_ui.set_condition(path, key, expr) then return _set_log(st, "Could not save breakpoint condition.") end if
  if _path_index(st.debug_breakpoints, key) < 0 then st.debug_breakpoints = st.debug_breakpoints + [key] end if
  st.last_line_numbers_text = ""
  if not _write_debug_breakpoints(st) then return _set_log(st, "Could not save debug breakpoints.") end if
  if expr == "" then return _set_log(st, "Unconditional breakpoint at " + key) end if
  return _set_log(st, "Breakpoint at " + key + " when " + expr)
end function

/// Normalize a source file and line to the debugger's breakpoint key.
/// @param st Current IDE state.
/// @param file Source path.
/// @param line_no One-based source line.
function _debug_breakpoint_key(st, file, line_no)
  return s.replaceAll(_project_relative_path(st, file), "\\", "/") + ":" + line_no
end function

/// Resolve a debugger source path from project-relative or absolute GDB output.
/// @param st Current IDE state.
/// @param path Reported source path.
function _debug_source_path(st, path)
  if typeof(path) != "string" or path == "" then return "" end if
  if len(path) >= 2 and path[1] == ":" then return path end if
  if s.startsWith(path, "\\\\") or s.startsWith(path, "/") then return path end if
  return project_model.path_join(st.project.root, path)
end function

/// Persist source breakpoints for the instrumented child process.
/// @param st Current IDE state.
function _write_debug_breakpoints(st)
  build_service._ensure_dir(project_model.path_join(st.project.root, "build"))
  if build_service._ensure_dir(_debug_dir(st)) == false then return false end if
  content = "\n"
  if len(st.debug_breakpoints) > 0 then
    for i = 0 to len(st.debug_breakpoints) - 1
      content = content + st.debug_breakpoints[i] + "\n"
    end for
  end if
  result = fs.writeAllText(project_model.path_join(_debug_dir(st), "breakpoints.txt"), content)
  return typeof(result) != "error"
end function

/// Toggle a source-line breakpoint at the editor caret.
/// @param st Current IDE state.
function _debug_toggle_breakpoint(st)
  if typeof(st.current_file) != "string" or project_model.is_source(st.current_file) == false then return _set_log(st, "Open a MiniLang source file to set a breakpoint.") end if
  line_no = _display_to_source_line(_read_editor(st), _active_folds(st), win.edit_line_from_char(st.editor, win.edit_getsel(st.editor)[0])) + 1
  key = _debug_breakpoint_key(st, st.current_file, line_no)
  retained = []
  removed = false
  if len(st.debug_breakpoints) > 0 then
    for i = 0 to len(st.debug_breakpoints) - 1
      if st.debug_breakpoints[i] == key then removed = true else retained = retained + [st.debug_breakpoints[i]] end if
    end for
  end if
  if removed == false then retained = retained + [key] end if
  st.debug_breakpoints = retained
  st.last_line_numbers_text = ""
  if _write_debug_breakpoints(st) == false then return _set_log(st, "Could not save debug breakpoints.") end if
  if removed then
    debugger_ui.set_condition(_debug_settings(st), key, "")
    return _set_log(st, "Breakpoint removed: " + key)
  end if
  return _set_log(st, "Breakpoint added: " + key)
end function

/// Locate the bundled native runner beside the IDE.
function _debug_runner()
  name = "miniide_debug"
#if TARGET_OS == "windows"
  name = name + ".exe"
#endif
  return project_model.path_join(project_model.dirname(process.executablePath()), name)
end function

/// Compile and launch a source-level debug session.
/// @param st Current IDE state.
/// @param native Select the built-in source debugger.
/// @param generated Include MiniGui sources for a generated application.
/// @param snapshots Capture locals in a private native debug build.
function _debug_start(st, native = false, generated = false, snapshots = false)
  if st.build_running then return _set_log(st, "A background process is already running. Stop it first.") end if
  tool = _debug_runner()
  if not fs.isFile(tool) then return _set_log(st, "MiniIDE debug runner was not found.") end if
  saved = _save_all_open(st)
  st = saved[0]
  if saved[1] == false then return _set_log(st, saved[2]) end if
  if _write_debug_breakpoints(st) == false then return _set_log(st, "Could not save debug breakpoints.") end if
  compiler = project_model.resolve_project_path(st.project, _effective_compiler(st))
  entry = project_model.project_entry_path(st.project)
  if gui_build.enabled(st.project) then
    if not generated then
      options = try(gui_build.prepare(st.project, _debug_dir(st)))
      if typeof(options) == "error" then return _set_log(st, "MiniGui: " + options.message) end if
      mode = "generate-debug"
      if native then mode = "generate-native" end if
      if snapshots then mode = "generate-inspect" end if
      return _start_integration_job(st, mode, gui_build.generator(), options)
    end if
    entry = gui_build.generated(st.project)
  end if
  action = "probe"
  if native then action = "native" end if
  if snapshots then action = "inspect" end if
  args = action + " " + build_service._q(st.project.root) + " " + build_service._q(entry) + " " + build_service._q(compiler)
  args = args + " --settings " + build_service._q(_debug_settings(st))
  if generated then args = args + " --include " + build_service._q(sdk.minigui()) end if
  if typeof(st.project.import_paths) == "array" and len(st.project.import_paths) > 0 then
    for i = 0 to len(st.project.import_paths) - 1
      include_path = project_model.resolve_project_path(st.project, st.project.import_paths[i])
      args = args + " --include " + build_service._q(include_path)
    end for
  end if
  if typeof(st.project.run_args) == "string" and st.project.run_args != "" then
#if TARGET_OS == "linux"
    args = args + " --run-args " + build_service._q(st.project.run_args)
#else
    args = args + " --run-args \"" + s.replaceAll(st.project.run_args, "\"", "\\\"") + "\""
#endif
  end if
#if TARGET_OS == "windows"
  if native and project_config.load_bool(st.project, "debug.pdb", false) then args = args + " --pdb" end if
#endif
  st.debug_last_event = ""
  st.debug_file = ""
  st.debug_line = 0
  st.debug_stack = ""
  st.debug_values = ""
  st.debug_paused = false
  st.last_line_numbers_text = ""
  backend = "probe"
  if native then backend = "native" end if
  if snapshots then backend = "native-snapshots" end if
  st = _record_event(st, "INFO", "debug", "starting backend=" + backend)
  return _start_integration_job(st, "debug", tool, args)
end function

/// Continue to the next breakpoint or step to the next source probe.
/// @param st Current IDE state.
/// @param command continue, step, over or out.
function _debug_resume(st, command)
  if st.build_mode != "debug" or st.build_running == false or st.debug_paused == false then return _set_log(st, "The debugger is not paused.") end if
  path = project_model.path_join(_debug_dir(st), "control.txt")
  result = fs.writeAllText(path, command)
  if typeof(result) == "error" then return _set_log(st, "Could not resume the debugged program.") end if
  st.debug_paused = false
  st.last_line_numbers_text = ""
  return _set_log(st, "Debug " + command + " requested.")
end function

/// Show the call stack at the current source stop.
/// @param st Current IDE state.
function _debug_show_stack(st)
  // A breakpoint can arrive between two periodic build polls.
  if st.build_running and st.build_mode == "debug" then st = _debug_poll_break(st, build_service.job_log(st.build_job)) end if
  if st.debug_paused == false or st.debug_stack == "" then return _set_log(st, "Pause the debugger to inspect its call stack.") end if
  frames = s.split(st.debug_stack, " > ")
  rows = []
  files = []
  lines = []
  cols = []
  i = len(frames) - 1
  while i >= 0
    frame = frames[i]
    at = s.lastIndexOf(frame, "@")
    file = st.debug_file
    line_no = 1
    if at >= 0 then
      location = s.substr(frame, at + 1, len(frame) - at - 1)
      colon = s.lastIndexOf(location, ":")
      if colon >= 0 then
        parsed_line = toNumber(s.substr(location, colon + 1, len(location) - colon - 1))
        if typeof(parsed_line) == "int" and parsed_line > 0 then
          line_no = parsed_line
          location = s.substr(location, 0, colon)
        end if
      end if
      if location != "" then file = _debug_source_path(st, location) end if
    end if
    if i == len(frames) - 1 then line_no = st.debug_line end if
    rows = rows + [frame]
    files = files + [file]
    lines = lines + [line_no]
    cols = cols + [1]
    i = i - 1
  end while
  return _show_result_panel(st, "debug-stack", "Debug Call Stack", rows, files, lines, cols)
end function

/// Show the runtime values captured at the current source stop.
/// @param st Current IDE state.
function _debug_show_variables(st)
  if st.debug_paused == false then return _set_log(st, "Pause the debugger to inspect variables.") end if
  if st.debug_values == "" then return _set_log(st, "No variables at this source line. Step to the next statement.") end if
  values = s.split(st.debug_values, " | ")
  rows = []
  files = []
  lines = []
  cols = []
  for i = 0 to len(values) - 1
    rows = rows + [values[i]]
    files = files + [st.debug_file]
    lines = lines + [st.debug_line]
    cols = cols + [1]
  end for
  return _show_result_panel(st, "debug-variables", "Debug Variables", rows, files, lines, cols)
end function

/// List active source breakpoints and let users jump to them.
/// @param st Current IDE state.
function _debug_show_breakpoints(st)
  if len(st.debug_breakpoints) <= 0 then return _set_log(st, "No source breakpoints are set.") end if
  conditions = debugger_ui.conditions(_debug_settings(st))
  rows = []
  files = []
  lines = []
  cols = []
  for i = 0 to len(st.debug_breakpoints) - 1
    key = st.debug_breakpoints[i]
    colon = s.lastIndexOf(key, ":")
    if colon < 0 then continue end if
    path = s.substr(key, 0, colon)
    line_no = toNumber(s.substr(key, colon + 1, len(key) - colon - 1))
    if typeof(line_no) != "int" then continue end if
    expr = debugger_ui.lookup(conditions, key)
    if expr != "" then key = key + "   when   " + expr end if
    rows = rows + [key]
    files = files + [project_model.path_join(st.project.root, path)]
    lines = lines + [line_no]
    cols = cols + [1]
  end for
  return _show_result_panel(st, "debug-breakpoints", "Debug Breakpoints", rows, files, lines, cols)
end function

/// Run tests.
/// @param st st value consumed by this operation.
function _run_tests(st)
  if st.build_running then
    return _set_log(st, st.build_last_log + "\r\n\r\nA background process is already running.")
  end if
  save_result = _save_all_open(st)
  st = save_result[0]
  if save_result[1] == false then return _set_log(st, save_result[2]) end if
  return _start_test_compile_job(st)
end function

/// Return true when a path looks like a MiniLang test file.
/// @param path Path of the file or directory used by the operation.
function _is_test_file_path(path)
  return lang_service._is_test_path(path)
end function

/// Run the currently open test file.
/// @param st st value consumed by this operation.
function _run_current_test_file(st)
  if st.build_running then
    return _set_log(st, st.build_last_log + "\r\n\r\nA background process is already running.")
  end if
  if typeof(st.current_file) != "string" or st.current_file == "" then return _set_log(st, "Run Current Test File: no file is open.") end if
  if _is_test_file_path(st.current_file) == false then return _set_log(st, "Run Current Test File: current file is not a test file.") end if
  save_result = _save_all_open(st)
  st = save_result[0]
  if save_result[1] == false then return _set_log(st, save_result[2]) end if
  return _start_current_test_compile_job(st, st.current_file)
end function

/// Run the first test file related to the currently open source file.
/// @param st st value consumed by this operation.
function _run_related_test_file(st)
  if st.build_running then
    return _set_log(st, st.build_last_log + "\r\n\r\nA background process is already running.")
  end if
  if typeof(st.current_file) != "string" or st.current_file == "" then return _set_log(st, "Run Related Test File: no file is open.") end if
  snapshot = _language_snapshot(st)
  test_file = lang_service.related_test_file(snapshot, st.current_file)
  if typeof(test_file) != "string" or test_file == "" then return _set_log(st, "Run Related Test File: no related test file found for " + _project_relative_path(st, st.current_file)) end if
  save_result = _save_all_open(st)
  st = save_result[0]
  if save_result[1] == false then return _set_log(st, save_result[2]) end if
  return _start_related_test_compile_job(st, test_file)
end function

/// Compile and run one selected zero-argument test function in an isolated harness.
/// @param st Current IDE state.
/// @param file Source test file.
/// @param name Test function name.
/// @param line_no Source line of the function.
function _run_test_case(st, file, name, line_no)
  if st.build_running then return _set_log(st, "A background process is already running. Stop it first.") end if
  if typeof(file) != "string" or file == "" or typeof(name) != "string" or name == "" then return _set_log(st, "Select a test function in Test Explorer first.") end if
  tool = _debug_runner()
  if not fs.isFile(tool) then return _set_log(st, "Individual test runner was not found.") end if
  saved = _save_all_open(st)
  st = saved[0]
  if saved[1] == false then return _set_log(st, saved[2]) end if
  compiler = project_model.resolve_project_path(st.project, _effective_compiler(st))
  args = "test " + build_service._q(st.project.root) + " " + build_service._q(file) + " " + build_service._q(name) + " " + build_service._q(compiler)
  if typeof(st.project.import_paths) == "array" and len(st.project.import_paths) > 0 then
    for i = 0 to len(st.project.import_paths) - 1
      include_path = project_model.resolve_project_path(st.project, st.project.import_paths[i])
      args = args + " --include " + build_service._q(include_path)
    end for
  end if
  st.test_case_file = file
  st.test_case_name = name
  st.test_case_line = line_no
  st.test_case_failed = false
  return _start_integration_job(st, "test-case", tool, args)
end function

/// Run the test case selected in the Test Explorer results.
/// @param st Current IDE state.
function _run_selected_test_case(st)
  if st.result_mode != "test-explorer" then return _set_log(st, "Open Navigation > Test Explorer and select a test function first.") end if
  selected = win.listbox_getsel(st.result_list)
  items = lang_service.test_items(_language_snapshot(st), 300)
  if selected < 0 or selected >= len(items) then return _set_log(st, "Select a test function first.") end if
  item = items[selected]
  if item.kind == "entry" then return _run_tests(st) end if
  if item.kind != "function" then return _set_log(st, "Only top-level test functions can run individually.") end if
  name = item.name
  dot = s.lastIndexOf(name, ".")
  if dot >= 0 then name = s.substr(name, dot + 1, len(name) - dot - 1) end if
  return _run_test_case(st, item.file, name, item.line)
end function

/// Start the next queued individual test case.
/// @param st Current IDE state.
function _run_next_queued_test(st)
  if len(st.test_rerun_files) <= 0 then return st end if
  file = st.test_rerun_files[0]
  name = st.test_rerun_names[0]
  line_no = st.test_rerun_lines[0]
  remaining_files = []
  remaining_names = []
  remaining_lines = []
  if len(st.test_rerun_files) > 1 then
    for i = 1 to len(st.test_rerun_files) - 1
      remaining_files = remaining_files + [st.test_rerun_files[i]]
      remaining_names = remaining_names + [st.test_rerun_names[i]]
      remaining_lines = remaining_lines + [st.test_rerun_lines[i]]
    end for
  end if
  st.test_rerun_files = remaining_files
  st.test_rerun_names = remaining_names
  st.test_rerun_lines = remaining_lines
  return _run_test_case(st, file, name, line_no)
end function

/// Rerun every individual test case that is currently failing.
/// @param st Current IDE state.
function _rerun_failed_test_case(st)
  if st.build_running then return _set_log(st, "A background process is already running. Stop it first.") end if
  if len(st.test_failed_files) <= 0 then return _set_log(st, "No failed individual test is available to rerun.") end if
  st.test_rerun_files = st.test_failed_files
  st.test_rerun_names = st.test_failed_names
  st.test_rerun_lines = st.test_failed_lines
  return _run_next_queued_test(st)
end function

/// Clean project.
/// @param st st value consumed by this operation.
function _clean_project(st)
  if st.build_running then
    return _set_log(st, st.build_last_log + "\r\n\r\nPlease stop the running process first.")
  end if
  text = build_service.clean_project(st.project)
  return _set_log(st, text)
end function

/// Rebuild project.
/// @param st st value consumed by this operation.
function _rebuild_project(st)
  if st.project.kind == "minipixels" then return _run_pixels_command(st, "rebuild") end if
  if st.build_running then
    return _set_log(st, st.build_last_log + "\r\n\r\nPlease stop the running process first.")
  end if
  save_result = _save_all_open(st)
  st = save_result[0]
  if save_result[1] == false then return _set_log(st, save_result[2]) end if
  clean_text = build_service.clean_project(st.project)
  st = _start_compile_job(st, "rebuild")
  st.build_log_prefix = clean_text
  st.build_last_log = clean_text + "\r\n\r\n" + st.build_last_log
  if _compiling(st.build_mode) then return _compiler_log(st,st.build_last_log,true) end if
  return _set_log(st, st.build_last_log)
end function

/// Stop build job.
/// @param st st value consumed by this operation.
function _stop_build_job(st)
  if st.build_running == false then return _set_log(st, "No background process is running.") end if
  if st.build_mode == "debug" or st.build_mode == "test-case" then
    dir = _debug_dir(st)
    if st.build_mode == "test-case" then dir = project_model.path_join(st.project.root, "build\\miniide-test-cases") end if
    requested = try(fs.writeAllText(project_model.path_join(dir, "control.txt"), "stop"))
    // Give the native runner a chance to reap the debuggee or selected test.
    for i = 1 to 25
      if not build_service.job_is_running(st.build_job) then break end if
      win.sleep_ms(10)
    end for
    st.debug_paused = false
    st.last_line_numbers_text = ""
  end if
  st.build_job = build_service.stop_job(st.build_job)
  st.build_running = false
  st.test_rerun_files = []
  st.test_rerun_names = []
  st.test_rerun_lines = []
  log_text = build_service.job_log(st.build_job)
  st.build_last_log = _format_build_log(st, log_text, false, 1) + "\r\nCanceled."
  wasCompiler = _compiling(st.build_mode)
  st.build_mode = ""
  if wasCompiler then return _compiler_log(st,st.build_last_log,true) end if
  return _set_log(st, st.build_last_log)
end function

/// Select build profile.
/// @param st st value consumed by this operation.
/// @param profile profile value consumed by this operation.
function _select_build_profile(st, profile)
  if profile != "release" then profile = "debug" end if
  st.build_profile = profile
  if profile == "release" then
    st.build_keep_going = false
    st.build_max_errors = 20
  else
    st.build_keep_going = true
    st.build_max_errors = 80
  end if
  st = _save_config(st)
  label = "Debug"
  if profile == "release" then label = "Release" end if
  return _set_log(st, "Build profile active: " + label)
end function

/// Format build log.
/// @param st st value consumed by this operation.
/// @param log_text log_text value consumed by this operation.
/// @param running running value consumed by this operation.
/// @param exit_code exit_code value consumed by this operation.
function _format_build_log(st, log_text, running, exit_code)
  global _buildStart
  // Keep validation near the top so callers can treat invalid input as a no-op.
  compiler = _effective_compiler(st)
  label = "Compiler"
  running_text = "Build is running in the background..."
  ok_text = "Build finished: OK"
  fail_text = "Build failed: exit "
  if s.startsWith(st.build_mode, "generate-") then
    label = "MiniGui"
    compiler = gui_build.generator()
    running_text = "Validating the form and generating MiniLang source..."
    fail_text = "MiniGui generation failed: exit "
  else if st.build_mode == "debug" then
    label = "Debugger"
    running_text = "Debug session active."
    if st.debug_paused then running_text = "Paused in " + _basename(st.debug_file) + " at line " + st.debug_line end if
    ok_text = "Debug session finished."
    fail_text = "Debugger exited with code "
  else if st.build_mode == "run" then
    label = "Program"
    compiler = project_model.project_output_path(st.project)
    running_text = "Program is running in the background..."
    ok_text = "Program finished: exit 0"
    fail_text = "Program finished: exit "
  else if st.build_mode == "test-compile" or st.build_mode == "test-current-compile" or st.build_mode == "test-related-compile" then
    label = "Test Compiler"
    compiler = project_model.project_test_entry_path(st.project)
    running_text = "Tests are being built..."
    if st.build_mode == "test-current-compile" then running_text = "Current test file is being built..." end if
    if st.build_mode == "test-related-compile" then running_text = "Related test file is being built..." end if
    ok_text = "Test-Build finished: OK"
    fail_text = "Test-Build failed: exit "
  else if st.build_mode == "test-run" then
    label = "Tests"
    compiler = project_model.project_test_entry_path(st.project)
    running_text = "Tests are running in the background..."
    ok_text = "Tests finished: exit 0"
    fail_text = "Tests finished: exit "
  else if s.startsWith(st.build_mode, "pixels-") or st.build_mode == "minidoc-generate" then
    label = "Tool"
    running_text = "Tool is running in the background..."
    ok_text = "Tool finished: OK"
    fail_text = "Tool failed: exit "
  end if
  if typeof(st.build_job) == "struct" and typeof(st.build_job.compiler) == "string" then
    compiler = st.build_job.compiler
  end if
  if typeof(log_text) != "string" then log_text = "" end if
  log = label + ": " + compiler + "\r\n"
  if st.build_mode == "compile" or st.build_mode == "compile-run" or st.build_mode == "rebuild" or st.build_mode == "test-compile" or st.build_mode == "test-current-compile" or st.build_mode == "test-related-compile" then
    log = log + "Profile: " + st.build_profile + "\r\nLog: " + st.build_job.log_path + "\r\n"
  end if
  if typeof(st.build_job) == "struct" and typeof(st.build_job.command_line) == "string" then
    log = log + "Command: " + st.build_job.command_line + "\r\n"
  end if
  if running then
    log = log + running_text + "\r\n\r\n"
  else
    log = log + "\r\n"
  end if
  log = log + log_text
  if running == false then
    if exit_code == 0 then
      log = log + "\r\n" + ok_text
    else
      log = log + "\r\n" + fail_text + exit_code
    end if
  end if
  if not running and _compiling(st.build_mode) then log = log + "  (" + (win.ticks_ms()-_buildStart) + " ms)" end if
  if typeof(st.build_log_prefix) == "string" and st.build_log_prefix != "" then
    log = st.build_log_prefix + "\r\n\r\n" + log
  end if
  return log
end function

/// Navigate to a newly reported source-level debugger stop.
/// @param st Current IDE state.
/// @param log_text Captured debugger output.
function _debug_poll_break(st, log_text)
  if st.build_mode != "debug" or typeof(log_text) != "string" then return st end if
  rows = s.split(s.replaceAll(log_text, "\r\n", "\n"), "\n")
  event = ""
  if len(rows) <= 0 then return st end if
  for i = 0 to len(rows) - 1
    if s.startsWith(rows[i], "MINIIDE_DEBUG_BREAK\t") then event = rows[i] end if
  end for
  if event == "" or event == st.debug_last_event then return st end if
  fields = s.split(event, "\t")
  if len(fields) < 6 then return st end if
  line_no = toNumber(fields[3])
  if typeof(line_no) != "int" or line_no < 1 then return st end if
  st.debug_last_event = event
  st.debug_file = _debug_source_path(st, fields[2])
  st.debug_line = line_no
  st.debug_stack = fields[5]
  st.debug_values = ""
  if len(fields) >= 7 then st.debug_values = fields[6] end if
  st.debug_paused = true
  st.last_line_numbers_text = ""
  st = _open_problem_location(st, st.debug_file, st.debug_line, 1)
  return _set_log(st, st.build_last_log)
end function

/// Poll build_service.
/// @param st st value consumed by this operation.
function _poll_build(st)
  if st.build_running == false then return st end if
  now = win.ticks_ms()
  if now - st.build_last_poll_ms < 100 then return st end if
  st.build_last_poll_ms = now
  running = build_service.job_is_running(st.build_job)
  log_text = build_service.job_log(st.build_job)
  exit_code = build_service.STILL_ACTIVE
  if running == false then exit_code = build_service.job_exit_code(st.build_job) end if
  log = _format_build_log(st, log_text, running, exit_code)
  if log != st.build_last_log then
    st.build_last_log = log
    if _compiling(st.build_mode) then
      st = _compiler_log(st,log,false)
    else
      st = _update_console(st, log)
    end if
  end if
  if st.build_mode == "debug" then st = _debug_poll_break(st, log_text) end if
  if running == false then
    finished_mode = st.build_mode
    st.build_job = build_service.close_job(st.build_job)
    st.build_running = false
    outcome = "INFO"
    if exit_code != 0 then outcome = "ERROR" end if
    st = _record_event(st, outcome, "build", finished_mode + " exit=" + exit_code)
    if finished_mode == "debug" then
      st.debug_paused = false
      st.last_line_numbers_text = ""
    end if
    if s.startsWith(finished_mode, "generate-") and exit_code == 0 then
      if finished_mode == "generate-debug" then return _debug_start(st, false, true) end if
      if finished_mode == "generate-native" then return _debug_start(st, true, true) end if
      if finished_mode == "generate-inspect" then return _debug_start(st, true, true, true) end if
      return _compile_source(st, s.substr(finished_mode, 9, len(finished_mode) - 9))
    end if
    if finished_mode == "compile-run" and exit_code == 0 then
      return _start_run_job_with_prefix(st, st.build_last_log)
    end if
    if (finished_mode == "test-compile" or finished_mode == "test-current-compile" or finished_mode == "test-related-compile") and exit_code == 0 then
      return _start_test_run_job_with_prefix(st, st.build_last_log)
    end if
    if exit_code == 0 and finished_mode == "pixels-catalog" then
      return _open_file(st, project_model.path_join(st.project.root, "build\\miniide-assets\\Catalog.md"))
    end if
    if exit_code == 0 and finished_mode == "pixels-generate" then return _generate_minidoc(st) end if
    if exit_code == 0 and finished_mode == "pixels-preview" then
      catalog = project_model.path_join(st.project.root, "build\\miniide-assets\\Catalog.tsv")
      if asset_preview.show_catalog(catalog, st.font_ui) then return _set_log(st, st.build_last_log + "\r\nVisual preview: " + catalog) end if
      return _set_log(st, st.build_last_log + "\r\nVisual preview could not be opened: " + catalog)
    end if
    if finished_mode == "minidoc-generate" and s.indexOf(log_text, "MiniDoc:", 0) >= 0 then
      doc = project_model.path_join(st.project.root, "build\\minidoc\\markdown\\README.md")
      if fs.exists(doc) then return _open_file(st, doc) end if
    end if
    if finished_mode == "test-case" then
      st.test_case_failed = exit_code != 0
      label = "PASS"
      if st.test_case_failed then label = "FAIL" end if
      failed_files = []
      failed_names = []
      failed_lines = []
      if len(st.test_failed_files) > 0 then
        for i = 0 to len(st.test_failed_files) - 1
          same = st.test_failed_files[i] == st.test_case_file and st.test_failed_names[i] == st.test_case_name
          if same == false then
            failed_files = failed_files + [st.test_failed_files[i]]
            failed_names = failed_names + [st.test_failed_names[i]]
            failed_lines = failed_lines + [st.test_failed_lines[i]]
          end if
        end for
      end if
      if st.test_case_failed then
        failed_files = failed_files + [st.test_case_file]
        failed_names = failed_names + [st.test_case_name]
        failed_lines = failed_lines + [st.test_case_line]
      end if
      st.test_failed_files = failed_files
      st.test_failed_names = failed_names
      st.test_failed_lines = failed_lines
      row = label + "  " + st.test_case_name + "  " + _project_relative_path(st, st.test_case_file) + ":" + st.test_case_line
      if st.test_case_failed then row = row + "  (see Output for details)" end if
      st.test_result_rows = st.test_result_rows + [row]
      st.test_result_files = st.test_result_files + [st.test_case_file]
      st.test_result_lines = st.test_result_lines + [st.test_case_line]
      st.test_result_cols = st.test_result_cols + [1]
      st = _show_result_panel(st, "test-results", "Individual Test Results", st.test_result_rows, st.test_result_files, st.test_result_lines, st.test_result_cols)
      if len(st.test_rerun_files) > 0 then return _run_next_queued_test(st) end if
      return st
    end if
    if exit_code != 0 then
      if finished_mode == "compile" or finished_mode == "compile-run" or finished_mode == "rebuild" or finished_mode == "test-compile" or finished_mode == "test-current-compile" or finished_mode == "test-related-compile" then
        st.build_last_log = st.build_last_log + "\r\n\r\nDiagnostics are also available through Navigation > Problems."
        return _compiler_log(st,st.build_last_log,true)
      end if
    end if
  end if
  return st
end function

/// Reload project.
/// @param st st value consumed by this operation.
function _reload_project(st)
  if st.build_running then return _set_log(st, "Stop the active job before changing projects or build settings.") end if
  root = "."
  if typeof(st.project) == "struct" then root = st.project.root end if
  loaded_project = try(project_model.load_project(root))
  if typeof(loaded_project) == "error" then return _set_log(st, "Reload project failed: " + loaded_project.message) end if
  guard = _confirm_close(st)
  st = guard[0]
  if not guard[1] then return st end if
  st = _session_tick(st, true, true)
  st = _destroy_all_markdown_views(st)
  st.editor = st.code_editor
  desktop.visible(st.code_editor, true)
  st.project = loaded_project
  st = _load_build_config(st)
  st.test_result_rows = []
  st.test_result_files = []
  st.test_result_lines = []
  st.test_result_cols = []
  st.test_failed_files = []
  st.test_failed_names = []
  st.test_failed_lines = []
  st.test_rerun_files = []
  st.test_rerun_names = []
  st.test_rerun_lines = []
  st.open_files = []
  st.open_texts = []
  st.open_saved_texts = []
  st.open_dirty = []
  st.open_undo = []
  st.open_redo = []
  st.open_folds = []
  st.open_markdown_sources = []
  st.open_markdown_docs = []
  st.open_markdown_views = []
  st.open_markdown_view_sources = []
  st.open_markdown_view_themes = []
  st.active_tab = -1
  st.current_file = ""
  st.nav_back = []
  st.nav_forward = []
  st.bookmarks = []
  st.last_editor_text = ""
  st = _invalidate_highlight(st)
  st.last_line_numbers_text = ""
  st.last_status_text = ""
  st.last_first_visible_line = -1
  st = _populate_project_tree(st)
  st = _restore_session(st)
  st = _refresh_tabs(st)
  st = _set_log(st, "Reloaded project " + st.project.name + "\r\n" + _project_index_summary(st))
  st = _apply_theme(st)
  return st
end function

/// Open project file.
/// @param st st value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
function _open_project_file(st, path)
  if st.build_running then return _set_log(st, "Stop the active job before changing projects or build settings.") end if
  if typeof(path) != "string" or path == "" then return st end if
  loaded_project = try(project_model.load_project_file(path))
  if typeof(loaded_project) == "error" then
    details = try(diagnostic_log.errorText(loaded_project))
    if typeof(details) != "string" then details = loaded_project.message end if
    st = _record_event(st, "ERROR", "project.open", details)
    return _set_log(st, "Open project failed: " + loaded_project.message)
  end if
  guard = _confirm_close(st)
  st = guard[0]
  if not guard[1] then return st end if
  st = _session_tick(st, true, true)
  st = _destroy_all_markdown_views(st)
  st.editor = st.code_editor
  desktop.visible(st.code_editor, true)
  st.project = loaded_project
  st.build_last_log = ""
  next_log = try(diagnostic_log.configure(loaded_project.root))
  if typeof(next_log) == "string" then st.panel.log_path = next_log end if
  st = _record_event(st, "INFO", "project.open", "Opened " + loaded_project.root)
  st.panel.views[2] = PanelView("problems", "Problems", ["No problems reported."], [""], [0], [0])
  st.panel.views[3] = PanelView("git-status", "Git", ["Open Git > Changes to inspect the worktree."], [""], [0], [0])
  st.panel.views[4] = PanelView("results", "Results", ["No results yet."], [""], [0], [0])
  st.test_result_rows = []
  st.test_result_files = []
  st.test_result_lines = []
  st.test_result_cols = []
  st.test_failed_files = []
  st.test_failed_names = []
  st.test_failed_lines = []
  st.test_rerun_files = []
  st.test_rerun_names = []
  st.test_rerun_lines = []
  st.test_case_failed = false
  st.debug_breakpoints = []
  st.debug_last_event = ""
  st.debug_paused = false
  loaded_config = try(_load_build_config(st))
  if typeof(loaded_config) == "error" then
    return _set_log(st, "Open project failed while reading configuration: " + loaded_config.message)
  end if
  st = loaded_config
  st.open_files = []
  st.open_texts = []
  st.open_saved_texts = []
  st.open_dirty = []
  st.open_undo = []
  st.open_redo = []
  st.open_folds = []
  st.open_markdown_sources = []
  st.open_markdown_docs = []
  st.open_markdown_views = []
  st.open_markdown_view_sources = []
  st.open_markdown_view_themes = []
  st.active_tab = -1
  st.current_file = ""
  st.current_sel = -1
  st.nav_back = []
  st.nav_forward = []
  st.bookmarks = []
  st.last_editor_text = ""
  st = _invalidate_highlight(st)
  st.last_line_numbers_text = ""
  st.last_status_text = ""
  st.last_first_visible_line = -1
  st = _write_editor(st, "")
  st = _populate_project_tree(st)
  entry_open = try(_restore_session(st))
  if typeof(entry_open) == "error" then
    st = _refresh_tabs(st)
    _set_title(st)
    return _set_log(st, "Opened project, but the entry file could not be opened: " + entry_open.message)
  end if
  st = entry_open
  st = _refresh_tabs(st)
  st = _set_log(st, "Opened project " + st.project.name + "\r\n" + _project_index_summary(st))
  st = _apply_theme(st)
  return st
end function

/// Open project dialog.
/// @param st st value consumed by this operation.
function _open_project_dialog(st)
  path = win.open_project_dialog(st.hwnd)
  if typeof(path) != "string" or path == "" then return st end if
  return _open_project_file(st, path)
end function

/// Normalize project kind.
/// @param value Value consumed or transformed by the operation.
function _normalize_project_kind(value)
  if typeof(value) != "string" then return "console" end if
  value = s.toLowerAscii(s.trim(value))
  if value == "library" then return "library" end if
  return "console"
end function

/// Return the selected project kind.
/// @param kind_combo kind_combo value consumed by this operation.
function _selected_project_kind(kind_combo)
  idx = win.combo_getsel(kind_combo)
  if idx == 4 then return "minigui" end if
  if idx == 1 or idx == 3 then return "library" end if
  return "console"
end function

/// Try to create a project from the New Project dialog fields.
/// @param dlg dlg value consumed by this operation.
/// @param name_edit name_edit value consumed by this operation.
/// @param parent_edit parent_edit value consumed by this operation.
/// @param kind_combo kind_combo value consumed by this operation.
/// @param default_parent default_parent value consumed by this operation.
function _new_project_create_from_dialog(dlg, name_edit, parent_edit, kind_combo, default_parent)
  name = s.trim(win.get_control_text(name_edit))
  target_parent = s.trim(win.get_control_text(parent_edit))
  if target_parent == "" then target_parent = default_parent end if
  if name == "" then
    win.message_box(dlg, "Please enter a project name.", "New Project", 0)
    return ""
  end if
  if fs.exists(target_parent) == false then win.create_directory(target_parent) end if
  if fs.exists(target_parent) == false then
    win.message_box(dlg, "The target folder could not be created:\n" + target_parent, "New Project", 0)
    return ""
  end if
  created = try(templates.create_standard_project(target_parent, name, _selected_project_kind(kind_combo), win.combo_getsel(kind_combo) >= 2))
  if typeof(created) == "error" then
    win.message_box(dlg, created.message + "\n\nPlease choose another project name.", "New Project", 0)
    win.focus_control(name_edit)
    return ""
  end if
  return created
end function

/// Return a compact project index summary.
/// @param st st value consumed by this operation.
function _project_index_summary(st)
  if typeof(st.project) != "struct" then return "Project index unavailable." end if
  idx = try(lang_index.build_project_index(st.project))
  if typeof(idx) == "error" then return "Project index failed: " + idx.message end if
  return lang_index.summary(idx)
end function

/// Create standard project.
/// @param st st value consumed by this operation.
function _new_standard_project(st)
  if st.build_running then return _set_log(st, "Stop the active job before changing projects or build settings.") end if
  // Run a local message loop so the modal UI stays responsive.
  parent = "projects"
  if typeof(st.project) == "struct" then parent = project_model.path_join(st.project.root, "projects") end if

  dlg = desktop.dialog("New Project", 620, 260)
  if dlg is void then return _set_log(st, "New Project could not be opened.") end if

  _settings_label(dlg, st.font_ui, "Project name", 20, 28, 120, 24)
  name_edit = _settings_edit_id(dlg, st.font_ui, "MiniLangProject", 150, 24, 420, 26, ID_NEW_PROJECT_NAME_EDIT)

  _settings_label(dlg, st.font_ui, "Target folder", 20, 72, 120, 24)
  parent_edit = _settings_edit_id(dlg, st.font_ui, parent, 150, 68, 420, 26, ID_NEW_PROJECT_PARENT_EDIT)

  _settings_label(dlg, st.font_ui, "Type", 20, 116, 120, 24)
  kind_combo = desktop.widget(dlg, "choice", ID_NEW_PROJECT_KIND, "", st.font_ui, 150, 112, 270, 180)
  win.combo_add(kind_combo, "console")
  win.combo_add(kind_combo, "library")
  win.combo_add(kind_combo, "console (.ml2)")
  win.combo_add(kind_combo, "library (.ml2)")
  win.combo_add(kind_combo, "MiniGui (.mson + .ml2)")
  win.combo_setsel(kind_combo, 0)

  ok_btn = _settings_button(dlg, st.font_ui, "OK", 370, 178, 88, 30, ID_NEW_PROJECT_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 470, 178, 100, 30, ID_NEW_PROJECT_CANCEL)

  created_root = ""
  done = false
  desktop.show(dlg)
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          created = _new_project_create_from_dialog(dlg, name_edit, parent_edit, kind_combo, parent)
          if created != "" then
            created_root = created
            done = true
          end if
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_NEW_PROJECT_CANCEL then
          done = true
          handled = true
        else if cid == ID_NEW_PROJECT_OK then
          created = _new_project_create_from_dialog(dlg, name_edit, parent_edit, kind_combo, parent)
          if created != "" then
            created_root = created
            done = true
          end if
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if created_root != "" then
    st = _open_project_file(st, created_root)
    if st.project.root != project_model.abspath(created_root) then return st end if
    if gui_build.enabled(st.project) then return _open_designer(st) end if
    return _set_log(st, "Created standard project: " + created_root)
  end if
  if st.running and win.is_alive(st.hwnd) then win.focus_control(st.editor) end if
  return st
end function

/// Show welcome.
/// @param st st value consumed by this operation.
function _show_welcome(st)
  root = "."
  name = "MiniIDE"
  if typeof(st.project) == "struct" then
    root = st.project.root
    name = st.project.name
  end if
  text = "# MiniIDE Home\n\n"
  text = text + "**Project:** " + name + "\n"
  text = text + "**Folder:** `" + root + "`\n\n"
  text = text + "## Typical Layout\n\n"
  text = text + "- `src\\main.ml` - main entry file\n"
  text = text + "- `src\\app\\` - application code\n"
  text = text + "- `src\\lib\\` - project modules\n"
  text = text + "- `lib\\` - local libraries\n"
  text = text + "- `tests\\main_test.ml` - test entry point\n"
  text = text + "- `assets\\` - data and icons\n"
  text = text + "- `build\\` - build output and logs\n\n"
  text = text + "## Useful Commands\n\n"
  text = text + "- `F5` Build\n"
  text = text + "- `F6` Run\n"
  text = text + "- `F7` Run tests\n"
  text = text + "- `Ctrl+F7` Run current test file\n"
  text = text + "- `Ctrl+Shift+F7` Run related test file\n"
  text = text + "- `Ctrl+E` Recent files\n"
  text = text + "- `F2` Rename symbol preview\n"
  text = text + "- `Ctrl+Space` Complete\n"
  text = text + "- `Navigation > Outline`, `Problems`, and `Search Word in Project`\n"
  return _open_virtual_tab(st, "miniide://MiniIDE Home.md", text)
end function

/// Select compiler.
/// @param st st value consumed by this operation.
function _select_compiler(st)
  path = win.open_compiler_dialog(st.hwnd)
  if typeof(path) != "string" or path == "" then return st end if
  if project_model.has_ext(path, ".py") then return _set_log(st, "Select a native MiniLang compiler.") end if
  st.compiler_path = path
  st = _save_config(st)
  return _set_log(st, "Compiler set: " + path)
end function

/// Select a compiler supplied by the current workspace.
/// @param st Current IDE state.
/// @param kind Native compiler family.
function _select_workspace_compiler(st, kind)
  path = build_service.workspace_compiler(st.project, kind)
  if fs.exists(path) == false then return _set_log(st, "Compiler not found: " + path) end if
  st.compiler_path = project_model.abspath(path)
  st = _save_config(st)
  return _set_log(st, "Compiler set: " + st.compiler_path)
end function

/// Reset compiler.
/// @param st st value consumed by this operation.
function _reset_compiler(st)
  st.compiler_path = ""
  st = _save_config(st)
  return _set_log(st, "Compiler reset to default: " + build_service.default_compiler(st.project))
end function

/// Reload config.
/// @param st st value consumed by this operation.
function _reload_config(st)
  st = _load_build_config(st)
  st = _apply_theme(st)
  return _set_log(st, "Configuration reloaded: " + project_config.path(st.project))
end function

/// Toggle keep going.
/// @param st st value consumed by this operation.
function _toggle_keep_going(st)
  st.build_keep_going = st.build_keep_going == false
  st = _save_config(st)
  return _set_log(st, "Keep-going: " + st.build_keep_going)
end function

/// Toggle subsystem.
/// @param st st value consumed by this operation.
function _toggle_subsystem(st)
  if st.build_subsystem == "windows" then
    st.build_subsystem = "console"
  else
    st.build_subsystem = "windows"
  end if
  st = _save_config(st)
  return _set_log(st, "Subsystem: " + st.build_subsystem)
end function

/// Toggle max errors.
/// @param st st value consumed by this operation.
function _toggle_max_errors(st)
  if st.build_max_errors <= 20 then
    st.build_max_errors = 80
  else
    st.build_max_errors = 20
  end if
  st = _save_config(st)
  return _set_log(st, "Max errors: " + st.build_max_errors)
end function

/// Return a redacted value for secrets shown in diagnostics dialogs.
/// @param text Text consumed by the operation.
function _mask_secret(text)
  if typeof(text) != "string" or text == "" then return "(empty)" end if
  if len(text) <= 4 then return "****" end if
  return "****" + s.substr(text, len(text) - 4, 4)
end function

/// Show configuration.
/// @param st st value consumed by this operation.
function _show_config(st)
  msg = "Project: " + st.project.name + "\n"
  msg = msg + "Config: " + project_config.path(st.project) + "\n"
  msg = msg + "Compiler: " + _effective_compiler(st) + "\n"
  msg = msg + "Entry: " + st.project.entry + "\n"
  msg = msg + "Output: " + st.project.output + "\n"
  msg = msg + "Test entry: " + st.project.test_entry + "\n"
  msg = msg + "Run args: " + st.project.run_args + "\n"
  msg = msg + "Working dir: " + st.project.working_dir + "\n"
  msg = msg + "Import paths: " + _join_imports(st.project.import_paths) + "\n"
  msg = msg + "Profile: " + st.build_profile + "\n"
  msg = msg + "Theme: " + st.theme_mode + "\n"
  msg = msg + "Keep-going: " + st.build_keep_going + "\n"
  msg = msg + "Max errors: " + st.build_max_errors + "\n"
  msg = msg + "Subsystem: " + st.build_subsystem + "\n"
  msg = msg + "Extra args: " + st.build_extra_args + "\n\n"
  msg = msg + "AI assistant: " + st.assistant_config.enabled + "\n"
  msg = msg + "AI provider: " + st.assistant_config.provider + "\n"
  msg = msg + "AI base URL: " + st.assistant_config.base_url + "\n"
  msg = msg + "AI API key source: " + st.assistant_config.api_key_mode + "\n"
  msg = msg + "AI API key env: " + st.assistant_config.api_key_env + "\n"
  msg = msg + "AI direct API key: " + _mask_secret(st.assistant_config.api_key) + "\n"
  msg = msg + "AI model: " + st.assistant_config.model + "\n"
  msg = msg + "AI tool mode: " + st.assistant_config.tool_mode + "\n"
  msg = msg + "Edit .miniide.cfg for advanced options:\n"
  msg = msg + "compiler, profile, theme, keepGoing, maxErrors, subsystem, extraArgs, ai.*"
  win.message_box(st.hwnd, msg, "MiniIDE configuration", 0)
  return st
end function

/// Create a static label for settings dialogs.
/// @param parent parent value consumed by this operation.
/// @param font font value consumed by this operation.
/// @param text Text consumed by the operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
/// @param w w value consumed by this operation.
/// @param h h value consumed by this operation.
function _settings_label(parent, font, text, x, y, w, h)
  return desktop.widget(parent, "label", 0, text, font, x, y, w, h)
end function

/// Create a standard settings edit control.
/// @param parent parent value consumed by this operation.
/// @param font font value consumed by this operation.
/// @param text Text consumed by the operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
/// @param w w value consumed by this operation.
/// @param h h value consumed by this operation.
function _settings_edit(parent, font, text, x, y, w, h)
  return desktop.widget(parent, "input", 0, text, font, x, y, w, h)
end function

/// Create a settings edit control with a stable command ID.
/// @param parent parent value consumed by this operation.
/// @param font font value consumed by this operation.
/// @param text Text consumed by the operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
/// @param w w value consumed by this operation.
/// @param h h value consumed by this operation.
/// @param control_id Identifier of control.
function _settings_edit_id(parent, font, text, x, y, w, h, control_id)
  return desktop.widget(parent, "input", control_id, text, font, x, y, w, h)
end function

/// Create a password-style settings edit control for direct API keys.
/// @param parent parent value consumed by this operation.
/// @param font font value consumed by this operation.
/// @param text Text consumed by the operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
/// @param w w value consumed by this operation.
/// @param h h value consumed by this operation.
/// @param control_id Identifier of control.
function _settings_password_id(parent, font, text, x, y, w, h, control_id)
  return desktop.widget(parent, "password", control_id, text, font, x, y, w, h)
end function

/// Create a settings combo box with fixed choices.
/// @param parent parent value consumed by this operation.
/// @param font font value consumed by this operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
/// @param w w value consumed by this operation.
/// @param h h value consumed by this operation.
/// @param control_id Identifier of control.
function _settings_combo_id(parent, font, x, y, w, h, control_id)
  return desktop.widget(parent, "choice", control_id, "", font, x, y, w, h)
end function

/// Return the settings button.
/// @param parent parent value consumed by this operation.
/// @param font font value consumed by this operation.
/// @param text Text consumed by the operation.
/// @param x Horizontal coordinate used by the operation.
/// @param y Vertical coordinate used by the operation.
/// @param w w value consumed by this operation.
/// @param h h value consumed by this operation.
/// @param control_id Identifier of control.
function _settings_button(parent, font, text, x, y, w, h, control_id)
  return desktop.widget(parent, "button", control_id, text, font, x, y, w, h)
end function

/// Return a compact On/Off label for toggle buttons.
/// @param value Value consumed or transformed by the operation.
function _on_off(value)
  if value then return "On" end if
  return "Off"
end function

/// Refresh settings buttons.
/// @param keep_btn keep_btn value consumed by this operation.
/// @param subsystem_btn subsystem_btn value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
function _refresh_settings_buttons(keep_btn, subsystem_btn, keep_going, subsystem)
  win.set_window_text(keep_btn, "Keep-going: " + _on_off(keep_going))
  win.set_window_text(subsystem_btn, "Subsystem: " + subsystem)
end function

/// Return the combo-box index for a provider type.
/// @param provider provider value consumed by this operation.
function _provider_combo_index(provider)
  provider = assistant.normalize_provider(provider)
  if provider == "minillm-vulkan" then return 3 end if
  if provider == "minillm" then return 2 end if
  if provider == "openai-compatible" then return 1 end if
  return 0
end function

/// Return the provider type represented by the combo-box selection.
/// @param provider_combo provider_combo value consumed by this operation.
function _provider_from_combo(provider_combo)
  idx = win.combo_getsel(provider_combo)
  if idx == 3 then return "minillm-vulkan" end if
  if idx == 2 then return "minillm" end if
  if idx == 1 then return "openai-compatible" end if
  return "openai"
end function

/// Populate the provider type combo box.
/// @param provider_combo provider_combo value consumed by this operation.
/// @param provider provider value consumed by this operation.
function _populate_provider_combo(provider_combo, provider)
  win.combo_add(provider_combo, "openai")
  win.combo_add(provider_combo, "openai-compatible")
  win.combo_add(provider_combo, "MiniLLM local (CPU)")
  win.combo_add(provider_combo, "MiniLLM local (GPU - Vulkan)")
  win.combo_setsel(provider_combo, _provider_combo_index(provider))
end function

/// Return the combo-box index for the assistant API-key source.
/// @param mode Mode selecting the requested behavior.
function _api_key_mode_combo_index(mode)
  mode = assistant.normalize_api_key_mode(mode)
  if mode == "direct" then return 1 end if
  return 0
end function

/// Return the API-key source represented by the combo-box selection.
/// @param key_mode_combo key_mode_combo value consumed by this operation.
function _api_key_mode_from_combo(key_mode_combo)
  idx = win.combo_getsel(key_mode_combo)
  if idx == 1 then return "direct" end if
  return "env"
end function

/// Populate the API-key source combo box.
/// @param key_mode_combo key_mode_combo value consumed by this operation.
/// @param mode Mode selecting the requested behavior.
function _populate_api_key_mode_combo(key_mode_combo, mode)
  win.combo_add(key_mode_combo, "Environment variable")
  win.combo_add(key_mode_combo, "Direct key")
  win.combo_setsel(key_mode_combo, _api_key_mode_combo_index(mode))
end function

/// Refresh assistant settings toggle buttons.
/// @param enabled_btn enabled_btn value consumed by this operation.
/// @param tabs_btn tabs_btn value consumed by this operation.
/// @param project_btn project_btn value consumed by this operation.
/// @param help_btn help_btn value consumed by this operation.
/// @param enabled enabled value consumed by this operation.
/// @param include_tabs include_tabs value consumed by this operation.
/// @param include_project include_project value consumed by this operation.
/// @param include_help include_help value consumed by this operation.
function _refresh_assistant_settings_buttons(enabled_btn, tabs_btn, project_btn, help_btn, enabled, include_tabs, include_project, include_help)
  win.set_window_text(enabled_btn, "Assistant: " + _on_off(enabled))
  win.set_window_text(tabs_btn, "Open tabs: " + _on_off(include_tabs))
  win.set_window_text(project_btn, "Project files: " + _on_off(include_project))
  win.set_window_text(help_btn, "MiniLang help: " + _on_off(include_help))
end function

/// Read assistant settings from controls.
/// @param provider_combo provider_combo value consumed by this operation.
/// @param base_url_edit base_url_edit value consumed by this operation.
/// @param key_mode_combo key_mode_combo value consumed by this operation.
/// @param key_env_edit key_env_edit value consumed by this operation.
/// @param api_key_edit api_key_edit value consumed by this operation.
/// @param model_edit model_edit value consumed by this operation.
/// @param tool_mode_edit tool_mode_edit value consumed by this operation.
/// @param enabled enabled value consumed by this operation.
/// @param include_tabs include_tabs value consumed by this operation.
/// @param include_project include_project value consumed by this operation.
/// @param include_help include_help value consumed by this operation.
function _read_assistant_dialog_config(provider_combo, base_url_edit, key_mode_combo, key_env_edit, api_key_edit, model_edit, tool_mode_edit, enabled, include_tabs, include_project, include_help)
  return assistant.AssistantConfig(
    enabled,
    _provider_from_combo(provider_combo),
    s.trim(win.get_control_text(base_url_edit)),
    _api_key_mode_from_combo(key_mode_combo),
    s.trim(win.get_control_text(key_env_edit)),
    s.trim(win.get_control_text(api_key_edit)),
    s.trim(win.get_control_text(model_edit)),
    assistant.normalize_tool_mode(win.get_control_text(tool_mode_edit)),
    include_tabs,
    include_project,
    include_help)
end function

/// Open assistant settings window.
/// @param st st value consumed by this operation.
function _open_assistant_settings_window(st)
  dlg = desktop.dialog("AI Assistant Settings", 800, 540)
  if dlg is void then return _set_log(st, "AI Assistant Settings could not be opened.") end if

  _settings_label(dlg, st.font_ui, "Provider", 20, 26, 140, 24)
  provider_combo = _settings_combo_id(dlg, st.font_ui, 180, 22, 250, 120, ID_AI_PROVIDER_EDIT)
  _populate_provider_combo(provider_combo, st.assistant_config.provider)
  _settings_label(dlg, st.font_ui, "Local GGUF ignores URL and API credentials.", 448, 26, 320, 24)

  _settings_label(dlg, st.font_ui, "Base URL", 20, 76, 140, 24)
  base_url_edit = _settings_edit_id(dlg, st.font_ui, st.assistant_config.base_url, 180, 72, 560, 26, ID_AI_BASE_URL_EDIT)

  _settings_label(dlg, st.font_ui, "API key source", 20, 116, 140, 24)
  key_mode_combo = _settings_combo_id(dlg, st.font_ui, 180, 112, 220, 120, ID_AI_KEY_MODE)
  _populate_api_key_mode_combo(key_mode_combo, st.assistant_config.api_key_mode)
  _settings_label(dlg, st.font_ui, "Env mode stores only a variable name.", 414, 116, 326, 24)

  _settings_label(dlg, st.font_ui, "API key env", 20, 156, 140, 24)
  key_env_edit = _settings_edit_id(dlg, st.font_ui, st.assistant_config.api_key_env, 180, 152, 220, 26, ID_AI_KEY_ENV_EDIT)
  _settings_label(dlg, st.font_ui, "Used when source is Environment variable.", 414, 156, 326, 24)

  _settings_label(dlg, st.font_ui, "Direct API key", 20, 196, 140, 24)
  api_key_edit = _settings_password_id(dlg, st.font_ui, st.assistant_config.api_key, 180, 192, 320, 26, ID_AI_API_KEY_EDIT)
  _settings_label(dlg, st.font_ui, "Used only in Direct key mode; saved in .miniide.cfg.", 514, 196, 248, 24)

  _settings_label(dlg, st.font_ui, "Model / GGUF path", 20, 236, 140, 24)
  model_edit = _settings_edit_id(dlg, st.font_ui, st.assistant_config.model, 180, 232, 560, 26, ID_AI_MODEL_EDIT)

  _settings_label(dlg, st.font_ui, "Tool mode", 20, 276, 140, 24)
  tool_mode_edit = _settings_edit_id(dlg, st.font_ui, st.assistant_config.tool_mode, 180, 272, 220, 26, ID_AI_TOOL_MODE_EDIT)
  _settings_label(dlg, st.font_ui, "read-only or write (confirm edits and jobs)", 414, 276, 326, 24)

  enabled = st.assistant_config.enabled
  include_tabs = st.assistant_config.include_tabs
  include_project = st.assistant_config.include_project
  include_help = st.assistant_config.include_help
  enabled_btn = _settings_button(dlg, st.font_ui, "", 180, 326, 150, 28, ID_AI_ENABLED)
  _settings_label(dlg, st.font_ui, "Remote HTTPS requires a trusted certificate.", 342, 330, 400, 24)
  tabs_btn = _settings_button(dlg, st.font_ui, "", 180, 366, 150, 28, ID_AI_INCLUDE_TABS)
  project_btn = _settings_button(dlg, st.font_ui, "", 342, 366, 150, 28, ID_AI_INCLUDE_PROJECT)
  help_btn = _settings_button(dlg, st.font_ui, "", 504, 366, 150, 28, ID_AI_INCLUDE_HELP)
  _refresh_assistant_settings_buttons(enabled_btn, tabs_btn, project_btn, help_btn, enabled, include_tabs, include_project, include_help)

  ok_btn = _settings_button(dlg, st.font_ui, "OK", 540, 460, 92, 30, ID_AI_SETTINGS_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 644, 460, 100, 30, ID_AI_SETTINGS_CANCEL)

  done = false
  desktop.show(dlg)
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          st = _assistant_reset(st)
          st.assistant_config = _read_assistant_dialog_config(provider_combo, base_url_edit, key_mode_combo, key_env_edit, api_key_edit, model_edit, tool_mode_edit, enabled, include_tabs, include_project, include_help)
          st = _save_config(st)
          done = true
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_AI_ENABLED then enabled = enabled == false end if
        if cid == ID_AI_INCLUDE_TABS then include_tabs = include_tabs == false end if
        if cid == ID_AI_INCLUDE_PROJECT then include_project = include_project == false end if
        if cid == ID_AI_INCLUDE_HELP then include_help = include_help == false end if
        if cid == ID_AI_ENABLED or cid == ID_AI_INCLUDE_TABS or cid == ID_AI_INCLUDE_PROJECT or cid == ID_AI_INCLUDE_HELP then
          _refresh_assistant_settings_buttons(enabled_btn, tabs_btn, project_btn, help_btn, enabled, include_tabs, include_project, include_help)
          handled = true
        else if cid == ID_AI_SETTINGS_CANCEL then
          done = true
          handled = true
        else if cid == ID_AI_SETTINGS_OK then
          st = _assistant_reset(st)
          st.assistant_config = _read_assistant_dialog_config(provider_combo, base_url_edit, key_mode_combo, key_env_edit, api_key_edit, model_edit, tool_mode_edit, enabled, include_tabs, include_project, include_help)
          st = _save_config(st)
          done = true
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
    end while
    win.sleep_ms(10)
  end while
  desktop.finishDialog(dlg)
  return st
end function

/// Return the project relative path.
/// @param st st value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
function _project_relative_path(st, path)
  if typeof(path) != "string" or path == "" then return "" end if
  abs = project_model.abspath(path)
  root = project_model.abspath(st.project.root)
  abs_l = s.toLowerAscii(abs)
  root_l = s.toLowerAscii(root)
  if len(abs) > len(root) and s.startsWith(abs_l, root_l) then
    rel = s.substr(abs, len(root), len(abs) - len(root))
    if s.startsWith(rel, "\\") or s.startsWith(rel, "/") then
      rel = s.substr(rel, 1, len(rel) - 1)
    end if
    return rel
  end if
  return abs
end function

/// Read compile settings values.
/// @param st st value consumed by this operation.
/// @param controls controls value consumed by this operation.
/// @param entry_value entry_value value consumed by this operation.
/// @param output_value output_value value consumed by this operation.
/// @param compiler_value compiler_value value consumed by this operation.
function _read_compile_settings_values(st, controls, entry_value, output_value, compiler_value)
  entry = entry_value
  output = output_value
  compiler = compiler_value
  read_entry = s.trim(win.get_control_text(controls.entry_edit))
  read_output = s.trim(win.get_control_text(controls.output_edit))
  test_entry = s.trim(win.get_control_text(controls.test_entry_edit))
  run_args = s.trim(win.get_control_text(controls.run_args_edit))
  working_dir = s.trim(win.get_control_text(controls.working_dir_edit))
  read_compiler = s.trim(win.get_control_text(controls.compiler_edit))
  if read_entry != "" and read_entry != st.project.entry then entry = read_entry end if
  if read_output != "" and read_output != st.project.output then output = read_output end if
  if test_entry == "" then test_entry = st.project.test_entry end if
  if working_dir == "" then working_dir = "." end if
  if compiler == st.compiler_path then
    compiler = read_compiler
  else if read_compiler != "" and read_compiler != st.compiler_path then
    compiler = read_compiler
  end if
  max_text = s.trim(win.get_control_text(controls.max_edit))
  extra_args = s.trim(win.get_control_text(controls.extra_edit))
  return CompileSettingsValues(entry, output, test_entry, run_args, working_dir, compiler, max_text, extra_args)
end function

/// Apply compile settings.
/// @param st st value consumed by this operation.
/// @param dlg dlg value consumed by this operation.
/// @param values values value consumed by this operation.
/// @param keep_going keep_going value consumed by this operation.
/// @param subsystem subsystem value consumed by this operation.
function _apply_compile_settings(st, dlg, values, keep_going, subsystem)
  // Keep validation near the top so callers can treat invalid input as a no-op.
  entry = s.trim(values.entry)
  output = s.trim(values.output)
  test_entry = s.trim(values.test_entry)
  run_args = s.trim(values.run_args)
  working_dir = s.trim(values.working_dir)
  compiler = s.trim(values.compiler)
  if project_model.has_ext(compiler, ".py") then
    win.message_box(dlg, "Choose the native MiniLang compiler or leave the field empty.", "Compile Settings", 0)
    return [st, false]
  end if
  max_text = s.trim(values.max_text)
  extra_args = s.trim(values.extra_args)

  if entry == "" then
    win.message_box(dlg, "Please select a main file.", "Compile Settings", 0)
    return [st, false]
  end if
  entry_path = project_model.resolve_project_path(st.project, entry)
  if fs.exists(entry_path) == false then
    win.message_box(dlg, "The main file was not found:\n" + entry_path, "Compile Settings", 0)
    return [st, false]
  end if
  if output == "" then output = "build\\" + st.project.name + ".exe" end if
  if test_entry == "" then test_entry = "tests\\main_test.ml" end if
  if working_dir == "" then working_dir = "." end if
  max_errors = toNumber(max_text)
  if typeof(max_errors) != "int" or max_errors < 1 then
    win.message_box(dlg, "Max errors must be a number greater than 0.", "Compile Settings", 0)
    return [st, false]
  end if
  if subsystem != "console" then subsystem = "windows" end if

  st.project = project_model.with_compile_settings(st.project, entry, output)
  st.project = project_model.with_run_settings(st.project, test_entry, run_args, working_dir)
  st.compiler_path = compiler
  st.build_keep_going = keep_going
  st.build_max_errors = max_errors
  st.build_subsystem = subsystem
  st.build_extra_args = extra_args

  wr = project_model.save_project(st.project)
  if typeof(wr) == "error" then
    win.message_box(dlg, "The project file could not be saved:\n" + wr.message, "Compile Settings", 0)
    return [st, false]
  end if
  st = _save_config(st)
  st.project = project_model.load_project(st.project.root)
  st = _populate_project_tree(st)
  st = _refresh_tabs(st)
  st = _set_log(st, "Compile settings saved. Main file: " + st.project.entry)
  return [st, true]
end function

/// Open compile settings window.
/// @param st st value consumed by this operation.
function _open_compile_settings_window(st)
  if st.build_running then return _set_log(st, "Stop the active job before changing projects or build settings.") end if
  if st.project.kind == "minipixels" then return _open_file(st, project_model.path_join(st.project.root, "minipixels.json")) end if
  // Run a local message loop so the modal UI stays responsive.
  st = _sync_active_tab(st)
  dlg = desktop.dialog("Compile Settings", 760, 460)
  if dlg is void then return _set_log(st, "Compile Settings could not be opened.") end if

  _settings_label(dlg, st.font_ui, "Main file", 20, 26, 120, 24)
  entry_edit = _settings_edit_id(dlg, st.font_ui, st.project.entry, 150, 22, 450, 26, ID_SETTINGS_ENTRY_EDIT)
  entry_browse = _settings_button(dlg, st.font_ui, "Browse", 612, 22, 92, 26, ID_SETTINGS_ENTRY_BROWSE)

  _settings_label(dlg, st.font_ui, "Output", 20, 66, 120, 24)
  output_edit = _settings_edit_id(dlg, st.font_ui, st.project.output, 150, 62, 554, 26, ID_SETTINGS_OUTPUT_EDIT)

  _settings_label(dlg, st.font_ui, "Test file", 20, 106, 120, 24)
  test_entry_edit = _settings_edit_id(dlg, st.font_ui, st.project.test_entry, 150, 102, 554, 26, ID_SETTINGS_TEST_EDIT)

  _settings_label(dlg, st.font_ui, "Run arguments", 20, 146, 120, 24)
  run_args_edit = _settings_edit_id(dlg, st.font_ui, st.project.run_args, 150, 142, 554, 26, ID_SETTINGS_RUN_ARGS_EDIT)

  _settings_label(dlg, st.font_ui, "Working folder", 20, 186, 120, 24)
  working_dir_edit = _settings_edit_id(dlg, st.font_ui, st.project.working_dir, 150, 182, 554, 26, ID_SETTINGS_WORKDIR_EDIT)

  _settings_label(dlg, st.font_ui, "Compiler", 20, 226, 120, 24)
  compiler_edit = _settings_edit_id(dlg, st.font_ui, st.compiler_path, 150, 222, 450, 26, ID_SETTINGS_COMPILER_EDIT)
  compiler_browse = _settings_button(dlg, st.font_ui, "Browse", 612, 222, 92, 26, ID_SETTINGS_COMPILER_BROWSE)
  _settings_label(dlg, st.font_ui, "Leave empty for default: " + build_service.default_compiler(st.project), 150, 250, 554, 22)

  _settings_label(dlg, st.font_ui, "Max errors", 20, 286, 120, 24)
  max_edit = _settings_edit_id(dlg, st.font_ui, "" + st.build_max_errors, 150, 282, 100, 26, ID_SETTINGS_MAX_EDIT)
  keep_btn = _settings_button(dlg, st.font_ui, "", 270, 282, 160, 26, ID_SETTINGS_KEEP_GOING)
  subsystem_btn = _settings_button(dlg, st.font_ui, "", 442, 282, 180, 26, ID_SETTINGS_SUBSYSTEM)

  _settings_label(dlg, st.font_ui, "Extra Args", 20, 326, 120, 24)
  extra_edit = _settings_edit_id(dlg, st.font_ui, st.build_extra_args, 150, 322, 554, 26, ID_SETTINGS_EXTRA_EDIT)
  controls = CompileSettingsControls(dlg, entry_edit, output_edit, test_entry_edit, run_args_edit, working_dir_edit, compiler_edit, max_edit, extra_edit)

  ok_btn = _settings_button(dlg, st.font_ui, "OK", 500, 388, 92, 30, ID_SETTINGS_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 604, 388, 100, 30, ID_SETTINGS_CANCEL)

  keep_going = st.build_keep_going
  subsystem = st.build_subsystem
  entry_value = st.project.entry
  output_value = st.project.output
  compiler_value = st.compiler_path
  _refresh_settings_buttons(keep_btn, subsystem_btn, keep_going, subsystem)

  done = false
  desktop.show(dlg)
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == st.hwnd then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          values = _read_compile_settings_values(st, controls, entry_value, output_value, compiler_value)
          applied = _apply_compile_settings(st, dlg, values, keep_going, subsystem)
          st = applied[0]
          if applied[1] then
            done = true
          end if
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_SETTINGS_ENTRY_BROWSE then
          path = win.open_minilang_file_dialog(dlg)
          if typeof(path) == "string" and path != "" then
            entry_value = _project_relative_path(st, path)
            win.set_window_text(entry_edit, entry_value)
          end if
          handled = true
        else if cid == ID_SETTINGS_COMPILER_BROWSE then
          path = win.open_compiler_dialog(dlg)
          if typeof(path) == "string" and path != "" then
            compiler_value = path
            win.set_window_text(compiler_edit, compiler_value)
          end if
          handled = true
        else if cid == ID_SETTINGS_KEEP_GOING then
          keep_going = keep_going == false
          _refresh_settings_buttons(keep_btn, subsystem_btn, keep_going, subsystem)
          handled = true
        else if cid == ID_SETTINGS_SUBSYSTEM then
          if subsystem == "windows" then subsystem = "console" else subsystem = "windows" end if
          _refresh_settings_buttons(keep_btn, subsystem_btn, keep_going, subsystem)
          handled = true
        else if cid == ID_SETTINGS_CANCEL then
          done = true
          handled = true
        else if cid == ID_SETTINGS_OK then
          values = _read_compile_settings_values(st, controls, entry_value, output_value, compiler_value)
          applied = _apply_compile_settings(st, dlg, values, keep_going, subsystem)
          st = applied[0]
          if applied[1] then
            done = true
          end if
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if st.running and win.is_alive(st.hwnd) then win.focus_control(st.editor) end if
  return st
end function

/// Return the language help path.
/// @param st st value consumed by this operation.
function _language_help_path(st)
  root = "."
  if typeof(st.project) == "struct" then root = st.project.root end if
  return help_lang.reference_path(root, _effective_compiler(st))
end function

/// Open language help.
/// @param st st value consumed by this operation.
function _open_language_help(st)
  root = "."
  if typeof(st.project) == "struct" then root = st.project.root end if
  loaded = help_lang.read_reference(root, _effective_compiler(st))
  if loaded[2] != "" then return _set_log(st, loaded[2]) end if
  return _open_virtual_tab(st, "miniide://MiniLang Language Reference.md", loaded[1])
end function

/// Search language help.
/// @param st st value consumed by this operation.
/// @param query query value consumed by this operation.
function _search_language_help(st, query)
  query = s.trim(query)
  if query == "" then return _set_log(st, "Help search: the search text is empty.") end if
  root = "."
  if typeof(st.project) == "struct" then root = st.project.root end if
  loaded = help_lang.read_reference(root, _effective_compiler(st))
  if loaded[2] != "" then return _set_log(st, loaded[2]) end if
  doc = help_lang.search_document(loaded[1], query)
  return _open_virtual_tab(st, "miniide://MiniLang Help Search.md", doc)
end function

/// Open language help search.
/// @param st st value consumed by this operation.
function _open_language_help_search(st)
  // Run a local message loop so the modal UI stays responsive.
  initial = _initial_find_text(st)
  dlg = desktop.dialog("Search MiniLang Help", 500, 170)
  if dlg is void then return st end if
  _settings_label(dlg, st.font_ui, "Search text", 20, 28, 90, 24)
  help_edit = _settings_edit_id(dlg, st.font_ui, initial, 116, 24, 340, 26, ID_HELP_SEARCH_TEXT_EDIT)
  ok_btn = _settings_button(dlg, st.font_ui, "Search", 244, 92, 96, 30, ID_HELP_SEARCH_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 350, 92, 106, 30, ID_HELP_SEARCH_CANCEL)
  win.edit_select_all(help_edit)
  desktop.show(dlg)
  win.focus_control(help_edit)

  query = ""
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          query = win.get_control_text(help_edit)
          done = true
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_HELP_SEARCH_CANCEL then
          done = true
          handled = true
        else if cid == ID_HELP_SEARCH_OK then
          query = win.get_control_text(help_edit)
          done = true
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if query != "" then return _search_language_help(st, query) end if
  if st.running and win.is_alive(st.hwnd) then win.focus_control(st.editor) end if
  return st
end function

/// Return true when a character belongs to an editor word.
/// @param ch ch value consumed by this operation.
function _is_word_char(ch)
  if typeof(ch) != "string" or ch == "" then return false end if
  if ch == "_" or ch == "." then return true end if
  b = bytes(ch)
  if len(b) <= 0 then return false end if
  c = b[0]
  return (c >= 65 and c <= 90) or (c >= 97 and c <= 122) or (c >= 48 and c <= 57)
end function

/// Return the word prefix before.
/// @param text Text consumed by the operation.
/// @param pos pos value consumed by this operation.
function _word_prefix_before(text, pos)
  if typeof(text) != "string" then return "" end if
  if typeof(pos) != "int" then pos = len(text) end if
  if pos > len(text) then pos = len(text) end if
  if pos <= 0 then return "" end if
  i = pos - 1
  while i >= 0 and _is_word_char(text[i])
    i = i - 1
  end while
  start = i + 1
  if start >= pos then return "" end if
  return s.substr(text, start, pos - start)
end function

/// Return the word at position.
/// @param text Text consumed by the operation.
/// @param pos pos value consumed by this operation.
function _word_at_pos(text, pos)
  if typeof(text) != "string" then return "" end if
  if typeof(pos) != "int" then pos = 0 end if
  if pos < 0 then pos = 0 end if
  if pos > len(text) then pos = len(text) end if
  left = pos - 1
  while left >= 0 and _is_word_char(text[left])
    left = left - 1
  end while
  right = pos
  while right < len(text) and _is_word_char(text[right])
    right = right + 1
  end while
  start = left + 1
  if right <= start then return "" end if
  return s.substr(text, start, right - start)
end function

/// Replace the active source in one undo step.
/// @param st Current IDE state.
/// @param value Replacement document text.
/// @param caret Caret offset after the edit.
function _editor_replace(st, value, caret)
  index = st.active_tab
  st.open_undo[index] = _push_snapshot(st.open_undo[index], st.open_texts[index])
  st.open_redo[index] = []
  st = _replace_active_text(st, value)
  if caret > len(value) then caret = len(value) end if
  win.edit_setsel(st.editor, caret, caret)
  win.edit_scroll_caret(st.editor)
  return st
end function

/// Format a copy of the active buffer using the compiler's Classic/Modern formatter.
/// @param st Current IDE state.
function _format_current(st)
  if st.active_tab < 0 or _is_generated_editor_path(st.current_file) or typing.source(st.current_file) == false then return _set_log(st, "Open an editable .ml or .ml2 source file first.") end if
  st = _sync_active_tab(st)
  sel = win.edit_getsel(st.editor)
  result = edit_tools.format_buffer(st)
  if result[0] == false then return _set_log(st, result[1]) end if
  if st.open_texts[st.active_tab] == result[1] then return _set_log(st, "Document is already formatted.") end if
  st = _editor_replace(st, result[1], sel[0])
  return _set_log(st, "Document formatted: " + _basename(st.current_file))
end function

/// Present project matches or stage replacements in unsaved tabs.
/// @param st Current IDE state.
/// @param id Editor command identifier.
function _editor_search(st, id)
  project = 0
  if id != gestures.REPLACE then project = 1 end if
  opts = edit_search.show(st, _initial_find_text(st), project, id == gestures.PROJECT_FIND)
  if typeof(opts) != "array" then return st end if
  if opts[4] == false and _is_generated_editor_path(st.current_file) then return _set_log(st, "This view is read-only.") end if
  response = edit_tools.search(st, opts)
  if response[0] == false then return _set_log(st, response[1]) end if
  count = response[1]
  patches = response[3]
  if count == 0 then return _set_log(st, "No matches for: " + opts[0]) end if
  if opts[5] == "find" then
    rows = []
    paths = []
    lines = []
    cols = []
    for each hit in response[2]
      rows = rows + [_project_relative_path(st, hit[0]) + ":" + hit[1] + ":" + hit[2] + "    " + hit[3]]
      paths = paths + [hit[0]]
      lines = lines + [hit[1]]
      cols = cols + [hit[2]]
    end for
    return _show_result_panel(st, "search", "Find All: " + opts[0] + "   (" + len(rows) + " of " + count + " matches)", rows, paths, lines, cols)
  end if
  if len(patches) == 0 then return _set_log(st, "No text changed.") end if
  if opts[4] then
    prompt = "Replace " + count + " matches in " + len(patches) + " files?\n\nFind: " + opts[0] + "\nReplace: " + opts[1] + "\n\nReview changes in editor tabs before Save All."
    if win.message_box(st.hwnd, prompt, "Replace in Project", win.MB_YESNO | win.MB_DEFBUTTON2) != win.IDYES then return st end if
  end if
  return _stage_edits(st, patches, "Replaced " + count + " matches in " + len(patches) + " file(s).", false)
end function

/// Apply a confirmed batch to undoable editor buffers after validating the entire set.
/// @param st Current IDE state.
/// @param patches File paths, original texts, replacements and caret offsets.
/// @param summary Message to show after applying the edits.
/// @param keep_active Restore the original active tab when true.
function _stage_edits(st, patches, summary, keep_active)
  previous = st.current_file
  needed = 0
  for each patch in patches
    if _path_index(st.open_files, patch[0]) < 0 then needed = needed + 1 end if
  end for
  if len(st.open_files) + needed > MAX_TABS then return _set_log(st, "Not enough open tabs for this change. Close tabs or narrow the change.") end if
  // Check every buffer first. Never apply a stale preview to newer text.
  for each patch in patches
    if _path_index(st.open_files, patch[0]) < 0 then st = _open_file(st, patch[0], true) end if
    index = _path_index(st.open_files, patch[0])
    if index < 0 or st.open_texts[index] != patch[1] then return _set_log(st, "Text changed during preview. No edits applied.") end if
  end for
  for each patch in patches
    idx = _path_index(st.open_files, patch[0])
    if st.active_tab != idx then st = _activate_tab(st, idx) end if
    st = _editor_replace(st, patch[2], patch[3])
  end for
  if keep_active or len(patches) > 1 then st = _activate_tab(st, _path_index(st.open_files, previous)) end if
  return _set_log(st, summary + " Review the open tabs before saving.")
end function

/// Dispatch gestures from keyboard, menu or palette.
/// @param st Current IDE state.
/// @param id Editor command identifier.
function _editor_command(st, id)
  if id == gestures.FORMAT then return _format_current(st) end if
  if st.active_tab < 0 then return _set_log(st, "No file is open.") end if
  st = _sync_active_tab(st)
  if id == gestures.SPLIT then return _layout(gestures.split(st)) end if
  if id == gestures.REPLACE or id == gestures.PROJECT or id == gestures.PROJECT_FIND then
    st = gestures.cancel(st)
    return _editor_search(st, id)
  end if
  if _is_generated_editor_path(st.current_file) then return _set_log(st, "This view is read-only.") end if
  text = st.open_texts[st.active_tab]
  sel = win.edit_getsel(st.editor)
  if id == gestures.COMMENT then
    st = gestures.cancel(st)
    gestures.apply(st.editor, typing.comment(text, sel[0], sel[1]))
    win.focus_control(st.editor)
    return _sync_active_tab(_record_edit_activity(st))
  end if
  if gestures.extend(st, text, id, _word_at_pos(text, sel[0])) == false then return _set_log(st, "Select a word or range to extend.") end if
  gestures.decorate(st)
  return st
end function



/// Show active-file compiler diagnostics or apply one confirmed fix as an undoable edit.
/// @param st Current IDE state.
/// @param fix_mode Apply a suggestion on the caret line.
function _inline_action(st, fix_mode)
  if st.active_tab < 0 or not hints.supports(st.current_file) then return _set_log(st, "Open a MiniLang source file first.") end if
  st = _sync_active_tab(st)
  idx = st.active_tab
  text = st.open_texts[idx]
  analysis = hints.result(st.current_file, text)
  if typeof(analysis) != "struct" then return _set_log(st, "Waiting for analysis. Check that minilang_lsp is installed beside MiniIDE.") end if
  if not fix_mode then
    rows = []
    files = []
    lines = []
    cols = []
    for each issue in analysis.errors
      rows = rows + [_basename(st.current_file) + ":" + issue[0] + ":" + issue[1] + "  " + issue[2]]
      files = files + [st.current_file]
      lines = lines + [issue[0]]
      cols = cols + [issue[1]]
    end for
    return _show_result_panel(st, "problems", "Live compiler diagnostics (" + len(rows) + ")", rows, files, lines, cols)
  end if
  pos = win.edit_getsel(st.editor)[0]
  line = win.edit_line_from_char(st.editor, pos)
  col = pos - win.edit_line_index(st.editor, line) + 1
  fix = hints.fix_at(analysis, line + 1)
  if typeof(fix) != "array" then return _set_log(st, "No safe fix available on this line.") end if
  if win.message_box(st.hwnd, "Insert into the unsaved editor buffer?\n\n" + fix[2], "Quick Fix", win.MB_YESNO) != win.IDYES then return st end if
  changed = hints.apply_fix(text, fix)
  if changed == text then return st end if
  st.open_undo[idx] = _push_snapshot(st.open_undo[idx], text)
  st.open_redo[idx] = []
  st = _hide_autocomplete(st)
  st = _replace_active_text(st, changed)
  if fix[3] == "IMPORT" then line = line + 1 else col = fix[1] + len(fix[2]) end if
  return _jump_to_line_col(st, line + 1, col)
end function

/// Hide autocomplete.
/// @param st st value consumed by this operation.
function _hide_autocomplete(st)
  hints_ui.dismiss()
#if TARGET_OS == "linux"
  win.completion_keys(false)
#endif
  desktop.visible(st.autocomplete_list, false)
  st.autocomplete_items = []
  st.autocomplete_prefix = ""
  return st
end function

/// Show autocomplete popup.
/// @param st st value consumed by this operation.
/// @param items Items consumed or updated by the operation.
/// @param prefix prefix value consumed by this operation.
/// @param automatic Whether typing triggered completion.
function _show_autocomplete_popup(st, items, prefix, automatic = false)
  // Walk collections defensively because project data can be partially populated.
  if typeof(items) != "array" or len(items) <= 0 then return st end if
  st.autocomplete_items = items
  st.autocomplete_prefix = prefix
  win.listbox_reset(st.autocomplete_list)
  for i = 0 to len(items) - 1
    win.listbox_add(st.autocomplete_list, _completion_display_text(st, items[i]))
  end for
  win.listbox_setsel(st.autocomplete_list, 0)
  sel = win.edit_getsel(st.editor)
  line = win.edit_line_from_char(st.editor, sel[0])
  first = win.edit_first_visible_line(st.editor)
  rel_line = line - first
  if rel_line < 0 then rel_line = 0 end if
  x = st.chrome.left + workspace.GUTTER + 18
  y = st.chrome.top + workspace.TABS + 24 + rel_line * 18
  if y > st.last_h - st.chrome.bottom - 170 then y = st.last_h - st.chrome.bottom - 170 end if
  if y < st.chrome.top + workspace.TABS + 8 then y = st.chrome.top + workspace.TABS + 8 end if
  if automatic then
    col = sel[0] - win.edit_line_index(st.editor, line)
    x = x + col * 8
    if x > st.last_w - 270 then x = st.last_w - 270 end if
    if x < 0 then x = 0 end if
  end if
  desktop.bounds(st.autocomplete_list, x, y, 260, 150)
  desktop.visible(st.autocomplete_list, true)
  win.raise_control(st.autocomplete_list)
#if TARGET_OS == "linux"
  win.completion_keys(automatic and s.lastIndexOf(prefix, ".") > 0)
#endif
  if not automatic then win.focus_control(st.autocomplete_list) end if
  return st
end function

/// Return the user-facing label for a completion item.
/// @param item item value consumed by this operation.
function _completion_item_label(item)
  if typeof(item) == "struct" then
    if typeof(item.label) == "string" and item.label != "" then return item.label end if
    if typeof(item.insert_text) == "string" then return item.insert_text end if
    return ""
  end if
  if typeof(item) == "string" then return item end if
  return ""
end function

/// Return the popup display text for a completion item.
/// @param st st value consumed by this operation.
/// @param item item value consumed by this operation.
function _completion_display_text(st, item)
  label = _completion_item_label(item)
  if typeof(item) == "struct" and typeof(item.kind) == "string" and item.kind != "" then
    display = label + "  " + item.kind
    if typeof(item.file) == "string" and item.file != "" then display = display + "  " + _project_relative_path(st, item.file) end if
    return display
  end if
  return label
end function

/// Return the text to insert for a completion item.
/// @param item item value consumed by this operation.
/// @param prefix prefix value consumed by this operation.
function _completion_insert_text(item, prefix)
  item_text = _completion_item_label(item)
  if typeof(item) == "struct" and typeof(item.insert_text) == "string" and item.insert_text != "" then item_text = item.insert_text end if
  if item_text == "" then return "" end if
  if typeof(prefix) != "string" then prefix = "" end if
  if prefix != "" and len(item_text) >= len(prefix) and s.startsWith(item_text, prefix) then
    return s.substr(item_text, len(prefix), len(item_text) - len(prefix))
  end if
  return item_text
end function

/// Select the current prefix when a fuzzy completion replaces it.
/// @param editor editor value consumed by this operation.
/// @param prefix prefix value consumed by this operation.
function _select_completion_prefix(editor, prefix)
  if typeof(prefix) != "string" or prefix == "" then return end if
  sel = win.edit_getsel(editor)
  if typeof(sel) != "array" or len(sel) < 2 then return end if
  if sel[0] < len(prefix) then return end if
  win.edit_setsel(editor, sel[0] - len(prefix), sel[0])
end function

/// Accept autocomplete.
/// @param st st value consumed by this operation.
function _accept_autocomplete(st)
  idx = win.listbox_getsel(st.autocomplete_list)
  if typeof(idx) != "int" or idx < 0 then idx = 0 end if
  if typeof(st.autocomplete_items) != "array" or idx >= len(st.autocomplete_items) then return _hide_autocomplete(st) end if
  item = st.autocomplete_items[idx]
  prefix = st.autocomplete_prefix
  if typeof(prefix) != "string" then prefix = "" end if
  label = _completion_item_label(item)
  insert_text = _completion_insert_text(item, prefix)
  if insert_text == label then _select_completion_prefix(st.editor, prefix) end if
  win.focus_control(st.editor)
  st.last_undo_ms = 0
  win.edit_replace_sel(st.editor, insert_text)
  st = _record_edit_activity(st)
  st = _sync_active_tab(st)
  st.last_undo_ms = 0
  st = _hide_autocomplete(st)
  return _set_log(st, "Completed: " + label)
end function

/// Ask the native MiniLang frontend for scoped members of a receiver.
/// @param st Current IDE state.
/// @param source Current editor source, including unsaved edits.
/// @param cursor Editor character offset.
/// @param receiver Dotted expression before the requested member.
function _semantic_members(st, source, cursor, receiver)
  if typeof(receiver) != "string" or receiver == "" or typeof(st.current_file) != "string" or st.current_file == "" then return ["", []] end if
  if project_model.is_source(st.current_file) == false then return ["", []] end if
  tool = hints.executable()
  if not fs.isFile(tool) then return ["", []] end if
  work_dir = project_model.path_join(st.project.root, "build\\miniide-semantic")
  build_service._ensure_dir(project_model.path_join(st.project.root, "build"))
  if build_service._ensure_dir(work_dir) == false then return ["", []] end if
  input_path = project_model.path_join(work_dir, "current" + project_model.source_extension(st.current_file))
  written = fs.writeAllText(input_path, source)
  if typeof(written) == "error" then return ["", []] end if
  line_no = win.edit_line_from_char(st.editor, cursor) + 1
  args = "--members " + build_service._q(st.project.root) + " " + build_service._q(st.current_file) + " " + build_service._q(input_path) + " " + line_no + " " + build_service._q(receiver)
  for each path in sdk.source_paths(st.project)
    args = args + " --include " + build_service._q(project_model.resolve_project_path(st.project, path))
  end for
  log_path = project_model.path_join(work_dir, "query.log")
  job = build_service.start_tool(st.project.root, tool, args, log_path)
  if build_service.job_started(job) == false then return ["", []] end if
  started = win.ticks_ms()
  while build_service.job_is_running(job)
    if win.ticks_ms() - started > 5000 then
      job = build_service.stop_job(job)
      return ["", []]
    end if
    win.sleep_ms(10)
  end while
  output = build_service.job_log(job)
  exit_code = build_service.job_exit_code(job)
  job = build_service.close_job(job)
  if exit_code != 0 then return ["", []] end if
  rows = s.split(s.replaceAll(output, "\r\n", "\n"), "\n")
  owner = ""
  members = []
  if len(rows) <= 0 then return [owner, members] end if
  for i = 0 to len(rows) - 1
    fields = s.split(rows[i], "\t")
    if len(fields) >= 2 and fields[0] == "TYPE" then owner = fields[1] end if
    if len(fields) >= 6 and fields[0] == "MEMBER" then
      line = toNumber(fields[5])
      if typeof(line) == "int" then members = members + [[fields[1], fields[2], fields[3], fields[4], line]] end if
    end if
  end for
  return [owner, members]
end function

/// Return the autocomplete.
/// @param st st value consumed by this operation.
function _autocomplete(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  display_text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  prefix = _word_prefix_before(display_text, sel[0])
  snapshot = _language_snapshot(st)
  items = lang_service.completion_items_for_source(snapshot, prefix, display_text, sel[0], 24, project_model.is_modern(st.current_file))
  dot = s.lastIndexOf(prefix, ".")
  if dot > 0 then
    receiver = s.substr(prefix, 0, dot)
    member_prefix = s.toLowerAscii(s.substr(prefix, dot + 1, len(prefix) - dot - 1))
    semantic = _semantic_members(st, display_text, sel[0], receiver)
    if len(semantic[1]) > 0 then
      semantic_items = []
      for i = 0 to len(semantic[1]) - 1
        member = semantic[1][i]
        if s.startsWith(s.toLowerAscii(member[0]), member_prefix) then
          label = receiver + "." + member[0]
          semantic_items = semantic_items + [lang_service.CompletionItem(label, label, member[1], member[3], member[4])]
        end if
      end for
      if len(semantic_items) > 0 then items = semantic_items end if
    end if
  end if
  if typeof(items) != "array" or len(items) <= 0 then
    if prefix == "" then return _set_log(st, "No completions found.") end if
    return _set_log(st, "No completions for: " + prefix)
  end if

  if len(items) == 1 and prefix != "" then
    item = items[0]
    label = _completion_item_label(item)
    insert_text = _completion_insert_text(item, prefix)
    if insert_text == label then _select_completion_prefix(st.editor, prefix) end if
    win.edit_replace_sel(st.editor, insert_text)
    st = _record_edit_activity(st)
    st = _sync_active_tab(st)
    return _set_log(st, "Completed: " + label)
  end if

  return _show_autocomplete_popup(st, items, prefix)
end function

/// Return the command IDs exposed by the command palette.
function _command_palette_ids()
  return [
    ID_LAYOUT, ID_MINIMAP, ID_KEYS, terminal.PANEL, ID_PANEL_BUILD,
    ID_PANEL_CONSOLE, ID_PANEL_ACTIVITY, ID_PANEL_PROBLEMS, ID_PANEL_GIT, ID_PANEL_RESULTS, ID_PANEL_ASSISTANT,
    ID_FILE_OPEN_PROJECT, ID_FILE_QUICK_OPEN, ID_FILE_RECENT_FILES, ID_FILE_NEW_PROJECT, ID_DESIGNER, ID_NEW_FORM, ID_FILE_RELOAD, ID_FILE_CLOSE_TAB, ID_FILE_SAVE, ID_FILE_SAVE_ALL, ID_CTX_TAB_CLOSE_OTHERS, ID_CTX_TAB_CLOSE_ALL, ID_CTX_LOG_COPY, ID_CTX_LOG_SELECT_ALL, ID_CTX_LOG_CLEAR,
    ID_FILE_CLEAN, ID_FILE_BUILD, ID_FILE_REBUILD, ID_FILE_RUN, ID_FILE_STOP, ID_FILE_TEST, ID_FILE_TEST_CURRENT, ID_FILE_TEST_RELATED, ID_FILE_TEST_SELECTED, ID_FILE_TEST_RERUN_FAILED, ID_DEBUG_START, ID_DEBUG_NATIVE, ID_DEBUG_NATIVE_LOCALS, ID_DEBUG_TOGGLE_BREAKPOINT, ID_DEBUG_CONTINUE, ID_DEBUG_STEP, ID_DEBUG_OVER, ID_DEBUG_OUT, ID_DEBUG_INSPECT, ID_DEBUG_CONDITION, ID_DEBUG_STACK, ID_DEBUG_VARIABLES, ID_DEBUG_BREAKPOINTS, ID_PIXELS_VALIDATE, ID_PIXELS_PACK, ID_PIXELS_BUILD, ID_PIXELS_RUN, ID_PIXELS_CATALOG, ID_PIXELS_PREVIEW, ID_GIT_STATUS, ID_GIT_DIFF_WORKING, ID_GIT_DIFF_STAGED, ID_GIT_STAGE, ID_GIT_UNSTAGE, ID_GIT_COMMIT, ID_GIT_HISTORY,
    ID_GIT_VISUAL, ID_GIT_STAGED_VIEW, ID_GIT_BRANCHES, ID_GIT_BROWSER, ID_GIT_CONFLICTS, ID_GIT_RESOLVED,
    ID_GIT_FETCH, ID_GIT_PUSH, ID_GIT_MERGE, ID_GIT_REBASE, ID_GIT_FORCE,
    ID_EDIT_UNDO, ID_EDIT_REDO, ID_EDIT_CUT, ID_EDIT_COPY, ID_EDIT_PASTE, ID_EDIT_FIND, ID_EDIT_FIND_NEXT, ID_EDIT_SELECT_ALL, ID_EDIT_RENAME_SYMBOL, ID_EXTRACT_VARIABLE, ID_EXTRACT_FUNCTION, ID_ORGANIZE_IMPORTS, ID_EDIT_COMPLETE, ID_EDIT_FORMAT,
    gestures.REPLACE, gestures.PROJECT_FIND, gestures.PROJECT, gestures.COMMENT, gestures.NEXT, gestures.COLUMN_DOWN, gestures.SPLIT,
    hints.QUICK_FIX, hints.PROBLEMS, ID_RELOAD_DISK, ID_RESTORE_PREVIOUS,
    ID_NAV_BACK, ID_NAV_FORWARD, ID_NAV_TOGGLE_BOOKMARK, ID_NAV_BOOKMARKS, ID_NAV_NEXT_BOOKMARK, ID_NAV_PREV_BOOKMARK, ID_NAV_REVEAL_ACTIVE_FILE, ID_NAV_OUTLINE, ID_NAV_FILE_STRUCTURE, ID_NAV_VARIABLES, ID_NAV_WORKSPACE_HEALTH, ID_NAV_TODOS, ID_NAV_TEST_EXPLORER, ID_NAV_RELATED_TESTS, ID_NAV_IMPORT_GRAPH, ID_NAV_CALL_HIERARCHY, ID_NAV_SYMBOL_INFO, ID_NAV_CODE_INSPECTIONS, ID_NAV_PROJECT_INDEX, ID_NAV_PROJECT_SYMBOLS, ID_NAV_GOTO_SYMBOL,
    ID_NAV_GOTO_LINE, ID_NAV_GOTO_DEFINITION, ID_NAV_FIND_REFERENCES, ID_NAV_SEARCH_WORD, ID_NAV_PROBLEMS, ID_ASSISTANT_PANEL, ID_ASSISTANT_CONTEXT,
    ID_CONFIG_COMPILE_SETTINGS, ID_CONFIG_PROFILE_DEBUG, ID_CONFIG_PROFILE_RELEASE,
    ID_CONFIG_THEME_DARK, ID_CONFIG_THEME_LIGHT, ID_CONFIG_COMPILER_SELECT, ID_CONFIG_COMPILER_ML, ID_CONFIG_COMPILER_RESET,
    ID_CONFIG_TOGGLE_KEEP_GOING, ID_CONFIG_TOGGLE_MAX_ERRORS, ID_CONFIG_TOGGLE_SUBSYSTEM, ID_CONFIG_RELOAD, ID_CONFIG_ASSISTANT_SETTINGS, ID_CONFIG_SHOW,
    ID_HELP_WELCOME, ID_HELP_LANGUAGE, ID_HELP_LANGUAGE_SEARCH, ID_MINIDOC_GENERATE, ID_MINIDOC_VIEW, ID_HELP_ABOUT,
  ]
end function

/// Dispatch a command selected through the command palette through the normal command path.
/// @param st st value consumed by this operation.
/// @param id Stable identifier of the affected item.
function _perform_palette_command(st, id)
  return _perform_command(st, id)
end function

/// Refresh the visible command palette list and return visible command IDs.
/// @param command_list command_list value consumed by this operation.
/// @param ids ids value consumed by this operation.
/// @param labels labels value consumed by this operation.
/// @param search_texts search_texts value consumed by this operation.
/// @param query query value consumed by this operation.
function _refresh_command_palette_list(command_list, ids, labels, search_texts, query)
  visible_ids = []
  win.listbox_reset(command_list)
  count = len(ids)
  if len(labels) < count then count = len(labels) end if
  ranked = commands.ranked_indices(labels, search_texts, query)
  if len(ranked) > 0 then
    for pos = 0 to len(ranked) - 1
      i = ranked[pos]
      if i >= 0 and i < count then
        win.listbox_add(command_list, labels[i])
        visible_ids = visible_ids + [ids[i]]
      end if
    end for
  end if
  if len(visible_ids) > 0 then win.listbox_setsel(command_list, 0) end if
  return visible_ids
end function

/// Return the selected command ID from a filtered command palette list.
/// @param visible_ids visible_ids value consumed by this operation.
/// @param selected selected value consumed by this operation.
function _selected_command_palette_id(visible_ids, selected)
  if typeof(visible_ids) != "array" or selected < 0 or selected >= len(visible_ids) then return 0 end if
  return visible_ids[selected]
end function

/// Move the selected command palette row.
/// @param command_list command_list value consumed by this operation.
/// @param visible_ids visible_ids value consumed by this operation.
/// @param delta delta value consumed by this operation.
function _move_command_palette_selection(command_list, visible_ids, delta)
  if typeof(visible_ids) != "array" or len(visible_ids) <= 0 then return end if
  selected = win.listbox_getsel(command_list)
  if selected < 0 then selected = 0 else selected = selected + delta end if
  if selected < 0 then selected = 0 end if
  if selected >= len(visible_ids) then selected = len(visible_ids) - 1 end if
  win.listbox_setsel(command_list, selected)
end function

/// Set the selected command palette row.
/// @param command_list command_list value consumed by this operation.
/// @param visible_ids visible_ids value consumed by this operation.
/// @param selected selected value consumed by this operation.
function _set_command_palette_selection(command_list, visible_ids, selected)
  if typeof(visible_ids) != "array" or len(visible_ids) <= 0 then return end if
  if selected < 0 then selected = 0 end if
  if selected >= len(visible_ids) then selected = len(visible_ids) - 1 end if
  win.listbox_setsel(command_list, selected)
end function

/// Open command palette window.
/// @param st st value consumed by this operation.
function _open_command_palette(st)
  // Run a local message loop so the modal UI stays responsive.
  ids = _command_palette_ids()
  labels = commands.labels()
  search_texts = commands.search_texts()
  dlg = desktop.dialog("Command Palette", 620, 420)
  if dlg is void then return _set_log(st, "Command Palette could not be opened.") end if

  _settings_label(dlg, st.font_ui, "Command", 20, 26, 90, 24)
  command_edit = desktop.widget(dlg, "search", ID_COMMAND_SEARCH_TEXT_EDIT, "", st.font_ui, 116, 22, 460, 26)
  command_list = desktop.widget(dlg, "list", ID_COMMAND_LIST, "", st.font_ui, 20, 62, 556, 270)
  visible_ids = _refresh_command_palette_list(command_list, ids, labels, search_texts, "")
  run_btn = _settings_button(dlg, st.font_ui, "Run", 382, 352, 86, 30, ID_COMMAND_RUN)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 480, 352, 96, 30, ID_COMMAND_CANCEL)
  desktop.show(dlg)
  win.focus_control(command_edit)

  selected_id = 0
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_DOWN then
          _move_command_palette_selection(command_list, visible_ids, 1)
          handled = true
        else if key == win.VK_UP then
          _move_command_palette_selection(command_list, visible_ids, -1)
          handled = true
        else if key == win.VK_NEXT then
          _move_command_palette_selection(command_list, visible_ids, 8)
          handled = true
        else if key == win.VK_PRIOR then
          _move_command_palette_selection(command_list, visible_ids, -8)
          handled = true
        else if key == win.VK_HOME then
          _set_command_palette_selection(command_list, visible_ids, 0)
          handled = true
        else if key == win.VK_END then
          _set_command_palette_selection(command_list, visible_ids, len(visible_ids) - 1)
          handled = true
        else if key == win.VK_RETURN then
          query = win.get_control_text(command_edit)
          selected_id = _selected_command_palette_id(visible_ids, win.listbox_getsel(command_list))
          if selected_id == 0 then selected_id = commands.pick(ids, labels, search_texts, query, -1) end if
          done = true
          handled = true
        end if
      else if code == win.WM_LBUTTONDBLCLK and hwnd == command_list then
        selected_id = _selected_command_palette_id(visible_ids, win.listbox_getsel(command_list))
        done = true
        handled = true
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        notify = win.msg_command_notify(msg)
        if cid == ID_COMMAND_SEARCH_TEXT_EDIT and notify == win.EN_CHANGE then
          query = win.get_control_text(command_edit)
          visible_ids = _refresh_command_palette_list(command_list, ids, labels, search_texts, query)
          handled = true
        else if cid == ID_COMMAND_CANCEL then
          done = true
          handled = true
        else if cid == ID_COMMAND_RUN then
          query = win.get_control_text(command_edit)
          selected_id = _selected_command_palette_id(visible_ids, win.listbox_getsel(command_list))
          if selected_id == 0 then selected_id = commands.pick(ids, labels, search_texts, query, -1) end if
          done = true
          handled = true
        else if cid == ID_COMMAND_LIST and notify == win.LBN_DBLCLK then
          selected_id = _selected_command_palette_id(visible_ids, win.listbox_getsel(command_list))
          done = true
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if selected_id != 0 then return _perform_palette_command(st, selected_id) end if
  if st.running and win.is_alive(st.hwnd) then win.focus_control(st.editor) end if
  return st
end function

/// Show or open project files matching a query.
/// @param st st value consumed by this operation.
/// @param query query value consumed by this operation.
function _quick_open_query(st, query)
  if typeof(query) != "string" then query = "" end if
  query = s.trim(query)
  snapshot = _language_snapshot(st)
  items = lang_service.file_items(snapshot, query, 300)
  if typeof(items) != "array" or len(items) <= 0 then
    if query == "" then return _set_log(st, "Quick Open: no project files found.") end if
    return _set_log(st, "Quick Open: no matches for " + query)
  end if

  if query != "" and len(items) == 1 then return _open_file(st, items[0].path) end if

  rows = []
  files = []
  lines_out = []
  cols = []
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    rows = rows + [item.relative_path + "  " + item.line_count + " lines"]
    files = files + [item.path]
    lines_out = lines_out + [1]
    cols = cols + [1]
  end for

  title = "Quick Open Files"
  if query != "" then title = "Quick Open: " + query + " (" + len(rows) + " matches)" end if
  if query == "" then title = title + " (" + len(rows) + " files)" end if
  if len(items) >= 300 then title = title + " (first 300)" end if
  return _show_result_panel(st, "quick-open", title, rows, files, lines_out, cols)
end function

/// Show the files currently open in this session.
/// @param st st value consumed by this operation.
function _show_recent_files(st)
  if typeof(st.open_files) != "array" or len(st.open_files) <= 0 then return _set_log(st, "Recent Files: no files are open.") end if

  rows = []
  files = []
  lines_out = []
  cols = []
  active_label = ""
  i = len(st.open_files) - 1
  while i >= 0
    file = st.open_files[i]
    if typeof(file) == "string" and file != "" then
      marker = "  "
      if i == st.active_tab then marker = "* " end if
      label = _project_relative_path(st, file)
      if _is_generated_editor_path(file) then label = _basename(file) end if
      if i == st.active_tab then active_label = label end if
      rows = rows + [marker + label]
      files = files + [file]
      lines_out = lines_out + [1]
      cols = cols + [1]
    end if
    i = i - 1
  end while

  if len(rows) <= 0 then return _set_log(st, "Recent Files: no files are open.") end if
  title = "Recent Files (" + len(rows) + " open)"
  if active_label != "" then title = title + ": " + active_label end if
  return _show_result_panel(st, "recent-files", title, rows, files, lines_out, cols)
end function

/// Open quick file window.
/// @param st st value consumed by this operation.
function _open_quick_open_window(st)
  // Run a local message loop so the modal UI stays responsive.
  dlg = desktop.dialog("Quick Open File", 520, 180)
  if dlg is void then return _set_log(st, "Quick Open could not be opened.") end if
  _settings_label(dlg, st.font_ui, "File", 20, 28, 90, 24)
  file_edit = _settings_edit_id(dlg, st.font_ui, "", 116, 24, 360, 26, ID_QUICK_OPEN_TEXT_EDIT)
  _settings_label(dlg, st.font_ui, "Leave empty to list project files.", 116, 56, 360, 22)
  ok_btn = _settings_button(dlg, st.font_ui, "Open", 264, 104, 94, 30, ID_QUICK_OPEN_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 368, 104, 108, 30, ID_QUICK_OPEN_CANCEL)
  desktop.show(dlg)
  win.focus_control(file_edit)

  query = ""
  accepted = false
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          query = s.trim(win.get_control_text(file_edit))
          accepted = true
          done = true
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_QUICK_OPEN_CANCEL then
          done = true
          handled = true
        else if cid == ID_QUICK_OPEN_OK then
          query = s.trim(win.get_control_text(file_edit))
          accepted = true
          done = true
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if accepted then return _quick_open_query(st, query) end if
  if st.running and win.is_alive(st.hwnd) then win.focus_control(st.editor) end if
  return st
end function

/// Show outline.
/// @param st st value consumed by this operation.
function _show_outline(st)
  // Walk collections defensively because project data can be partially populated.
  st = _sync_active_tab(st)
  current = st.current_file
  current_key = s.toLowerAscii(current)
  index = symbols.build_index(st.project)
  if typeof(index) != "struct" or typeof(index.symbols) != "array" or len(index.symbols) <= 0 then
    return _set_log(st, "Outline: no symbols found.")
  end if

  rows = []
  files = []
  lines_out = []
  cols = []
  outline_function_count = 0
  outline_type_count = 0
  outline_const_count = 0
  outline_field_count = 0
  outline_variable_count = 0
  outline_scope_count = 0
  for i = 0 to len(index.symbols) - 1
    sym = index.symbols[i]
    if typeof(sym) != "struct" then continue end if
    if current != "" and s.toLowerAscii(sym.file) != current_key then continue end if
    if sym.kind == "function" or sym.kind == "method" then outline_function_count = outline_function_count + 1 end if
    if sym.kind == "struct" or sym.kind == "class" or sym.kind == "interface" or sym.kind == "enum" then outline_type_count = outline_type_count + 1 end if
    if sym.kind == "const" then outline_const_count = outline_const_count + 1 end if
    if sym.kind == "field" then outline_field_count = outline_field_count + 1 end if
    if sym.kind == "variable" then outline_variable_count = outline_variable_count + 1 end if
    if sym.kind == "package" or sym.kind == "namespace" then outline_scope_count = outline_scope_count + 1 end if
    rows = rows + ["" + (sym.line + 1) + "  " + sym.kind + "  " + sym.name]
    files = files + [sym.file]
    lines_out = lines_out + [sym.line + 1]
    cols = cols + [1]
  end for
  if len(rows) <= 0 and current != "" then return _set_log(st, "Outline: no symbols found in " + _basename(current) + ".") end if
  title = "Outline"
  if current != "" then title = "Outline: " + _basename(current) end if
  title = title + " (" + outline_function_count + " functions, " + outline_type_count + " types, " + outline_const_count + " constants, " + outline_field_count + " fields, " + outline_variable_count + " variables, " + outline_scope_count + " scopes)"
  return _show_result_panel(st, "outline", title, rows, files, lines_out, cols)
end function

/// Show source-level variables, parameters and fields in the current file.
/// @param st Current IDE state.
function _show_variables(st)
  st = _sync_active_tab(st)
  if typeof(st.current_file) != "string" or project_model.is_source(st.current_file) == false then
    return _set_log(st, "Variables: open a MiniLang source file first.")
  end if
  source = ""
  if st.active_tab >= 0 and st.active_tab < len(st.open_texts) then source = st.open_texts[st.active_tab] end if
  items = symbols.variable_previews(source, project_model.is_modern(st.current_file))
  rows = []
  files = []
  lines_out = []
  cols = []
  for i = 0 to len(items) - 1
    item = items[i]
    rows = rows + ["" + (item.line + 1) + "  " + item.kind + "  " + item.name + "  " + item.detail]
    files = files + [st.current_file]
    lines_out = lines_out + [item.line + 1]
    cols = cols + [1]
  end for
  return _show_result_panel(st, "variables", "Variables & Attributes: " + _basename(st.current_file) + " (" + len(rows) + ")", rows, files, lines_out, cols)
end function

/// Show project symbols matching a query.
/// @param st st value consumed by this operation.
/// @param query query value consumed by this operation.
function _show_project_symbols_query(st, query)
  // Walk collections defensively because project data can be partially populated.
  if typeof(query) != "string" then query = "" end if
  snapshot = _language_snapshot(st)
  items = lang_service.symbol_items(snapshot, query, 300)
  if typeof(items) != "array" or len(items) <= 0 then
    if query == "" then return _set_log(st, "Project symbols: no symbols found.") end if
    return _set_log(st, "Project symbols: no matches for " + query)
  end if

  rows = []
  files = []
  lines_out = []
  cols = []
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    rows = rows + [item.kind + "  " + item.name + "  " + _project_relative_path(st, item.file) + ":" + (item.line + 1)]
    files = files + [item.file]
    lines_out = lines_out + [item.line + 1]
    cols = cols + [1]
  end for

  title = "Project Symbols"
  if query != "" then title = "Project Symbols: " + query end if
  if len(items) >= 300 then title = title + " (first 300)" end if
  return _show_result_panel(st, "project-symbols", title, rows, files, lines_out, cols)
end function

/// Show all project symbols.
/// @param st st value consumed by this operation.
function _show_project_symbols(st)
  return _show_project_symbols_query(st, "")
end function

/// Return the initial symbol search text.
/// @param st st value consumed by this operation.
function _initial_symbol_search_text(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return "" end if
  text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  word = _word_at_pos(text, sel[0])
  if word != "" then return word end if
  return ""
end function

/// Open goto symbol window.
/// @param st st value consumed by this operation.
function _open_goto_symbol_window(st)
  // Run a local message loop so the modal UI stays responsive.
  initial = _initial_symbol_search_text(st)
  dlg = desktop.dialog("Go to Symbol", 500, 180)
  if dlg is void then return st end if
  _settings_label(dlg, st.font_ui, "Symbol", 20, 28, 90, 24)
  symbol_edit = _settings_edit_id(dlg, st.font_ui, initial, 116, 24, 340, 26, ID_SYMBOL_SEARCH_TEXT_EDIT)
  _settings_label(dlg, st.font_ui, "Leave empty to show all project symbols.", 116, 56, 340, 22)
  ok_btn = _settings_button(dlg, st.font_ui, "Search", 244, 104, 94, 30, ID_SYMBOL_SEARCH_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 348, 104, 108, 30, ID_SYMBOL_SEARCH_CANCEL)
  win.edit_select_all(symbol_edit)
  desktop.show(dlg)
  win.focus_control(symbol_edit)

  query = ""
  accepted = false
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          query = s.trim(win.get_control_text(symbol_edit))
          accepted = true
          done = true
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_SYMBOL_SEARCH_CANCEL then
          done = true
          handled = true
        else if cid == ID_SYMBOL_SEARCH_OK then
          query = s.trim(win.get_control_text(symbol_edit))
          accepted = true
          done = true
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if accepted then return _show_project_symbols_query(st, query) end if
  if st.running and win.is_alive(st.hwnd) then win.focus_control(st.editor) end if
  return st
end function

/// Show current file structure.
/// @param st st value consumed by this operation.
function _open_file_structure_window(st)
  return _show_outline(st)
end function

/// Show workspace health.
/// @param st st value consumed by this operation.
function _show_workspace_health(st)
  // Walk collections defensively because project data can be partially populated.
  snapshot = _language_snapshot(st)
  health = lang_service.workspace_health_lines(snapshot)
  rows = []
  files = []
  lines_out = []
  cols = []

  if typeof(health) == "array" and len(health) > 0 then
    for i = 0 to len(health) - 1
      rows = rows + [health[i]]
      files = files + [""]
      lines_out = lines_out + [0]
      cols = cols + [0]
    end for
  end if

  rows = rows + ["Build profile: " + st.build_profile]
  files = files + [""]
  lines_out = lines_out + [0]
  cols = cols + [0]

  project_items = lang_service.diagnostics(snapshot)
  if typeof(project_items) == "array" and len(project_items) > 0 then
    rows = rows + ["Diagnostics"]
    files = files + [""]
    lines_out = lines_out + [0]
    cols = cols + [0]
    for pi = 0 to len(project_items) - 1
      d = project_items[pi]
      if typeof(d) != "struct" then continue end if
      rows = rows + [d.kind + "  " + _project_relative_path(st, d.file) + ":" + d.line + ":" + d.col + "  " + d.message]
      files = files + [d.file]
      lines_out = lines_out + [d.line]
      cols = cols + [d.col]
    end for
  else
    rows = rows + ["Diagnostics: none"]
    files = files + [""]
    lines_out = lines_out + [0]
    cols = cols + [0]
  end if

  return _show_result_panel(st, "workspace-health", "Workspace Health", rows, files, lines_out, cols)
end function

/// Show TODO and FIXME items.
/// @param st st value consumed by this operation.
function _show_todos(st)
  // Walk collections defensively because project data can be partially populated.
  snapshot = _language_snapshot(st)
  items = lang_service.todo_items(snapshot, 300)
  if typeof(items) != "array" or len(items) <= 0 then return _set_log(st, "TODOs: no TODO or FIXME entries found.") end if

  rows = []
  files = []
  lines_out = []
  cols = []
  todo_count = 0
  fixme_count = 0
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    if item.kind == "TODO" then todo_count = todo_count + 1 end if
    if item.kind == "FIXME" then fixme_count = fixme_count + 1 end if
    rows = rows + [item.kind + "  " + _project_relative_path(st, item.file) + ":" + item.line + "  " + item.text]
    files = files + [item.file]
    lines_out = lines_out + [item.line]
    cols = cols + [1]
  end for

  title = "TODOs (" + todo_count + " TODO, " + fixme_count + " FIXME)"
  if len(items) >= 300 then title = title + " (first 300)" end if
  return _show_result_panel(st, "todos", title, rows, files, lines_out, cols)
end function

/// Show test explorer.
/// @param st st value consumed by this operation.
function _show_test_explorer(st)
  // Walk collections defensively because project data can be partially populated.
  snapshot = _language_snapshot(st)
  items = lang_service.test_items(snapshot, 300)
  if typeof(items) != "array" or len(items) <= 0 then return _set_log(st, "Test Explorer: no tests configured or discovered.") end if

  rows = []
  files = []
  lines_out = []
  cols = []
  configured_count = 0
  discovered_count = 0
  missing_count = 0
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    if item.status == "configured" then configured_count = configured_count + 1 end if
    if item.status == "discovered" then discovered_count = discovered_count + 1 end if
    if item.status == "missing" then missing_count = missing_count + 1 end if
    rows = rows + [item.kind + "  " + item.name + "  " + item.status + "  " + _project_relative_path(st, item.file) + ":" + item.line]
    files = files + [item.file]
    lines_out = lines_out + [item.line]
    cols = cols + [1]
  end for

  title = "Test Explorer (" + configured_count + " configured, " + discovered_count + " discovered, " + missing_count + " missing)"
  if len(items) >= 300 then title = title + " (first 300)" end if
  return _show_result_panel(st, "test-explorer", title, rows, files, lines_out, cols)
end function

/// Show tests related to the current file.
/// @param st st value consumed by this operation.
function _show_related_tests(st)
  // Walk collections defensively because project data can be partially populated.
  if typeof(st.current_file) != "string" or st.current_file == "" then return _set_log(st, "Related Tests: no file is open.") end if
  snapshot = _language_snapshot(st)
  items = lang_service.related_test_items(snapshot, st.current_file, 300)
  if typeof(items) != "array" or len(items) <= 0 then return _set_log(st, "Related Tests: no tests found for " + _project_relative_path(st, st.current_file)) end if

  rows = []
  files = []
  lines_out = []
  cols = []
  related_file_count = 0
  related_symbol_count = 0
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    if item.kind == "file" then related_file_count = related_file_count + 1 end if
    if item.kind == "function" or item.kind == "method" then related_symbol_count = related_symbol_count + 1 end if
    rows = rows + [item.kind + "  " + item.name + "  " + item.status + "  " + _project_relative_path(st, item.file) + ":" + item.line]
    files = files + [item.file]
    lines_out = lines_out + [item.line]
    cols = cols + [1]
  end for

  title = "Related Tests: " + _basename(st.current_file) + " (" + related_file_count + " files, " + related_symbol_count + " symbols)"
  if len(items) >= 300 then title = title + " (first 300)" end if
  return _show_result_panel(st, "related-tests", title, rows, files, lines_out, cols)
end function

/// Show import graph.
/// @param st st value consumed by this operation.
function _show_import_graph(st)
  // Walk collections defensively because project data can be partially populated.
  snapshot = _language_snapshot(st)
  items = lang_service.import_items(snapshot, "", 500)
  if typeof(items) != "array" or len(items) <= 0 then return _set_log(st, "Import Graph: no imports found.") end if

  rows = []
  files = []
  lines_out = []
  cols = []
  resolved_import_count = 0
  unresolved_import_count = 0
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    status = "unresolved"
    target = item.target
    if item.resolved then
      resolved_import_count = resolved_import_count + 1
      status = "resolved"
      target = _project_relative_path(st, item.resolved_path)
    else
      unresolved_import_count = unresolved_import_count + 1
    end if
    alias = ""
    if item.alias != "" then alias = " as " + item.alias end if
    rows = rows + [_project_relative_path(st, item.source_file) + ":" + item.line + "  ->  " + target + alias + "  [" + status + "]"]
    files = files + [item.source_file]
    lines_out = lines_out + [item.line]
    cols = cols + [1]
  end for

  title = "Import Graph (" + resolved_import_count + " resolved, " + unresolved_import_count + " unresolved)"
  if len(items) >= 500 then title = title + " (first 500)" end if
  return _show_result_panel(st, "import-graph", title, rows, files, lines_out, cols)
end function

/// Show project index.
/// @param st st value consumed by this operation.
function _show_project_index(st)
  // Walk collections defensively because project data can be partially populated.
  idx = try(lang_index.build_project_index(st.project))
  if typeof(idx) == "error" then return _set_log(st, "Project index failed: " + idx.message) end if
  if typeof(idx) != "struct" then return _set_log(st, "Project index unavailable.") end if

  rows = [lang_index.summary(idx)]
  files = [""]
  lines_out = [0]
  cols = [0]

  if typeof(idx.unresolved_imports) == "array" and len(idx.unresolved_imports) > 0 then
    rows = rows + ["Unresolved imports"]
    files = files + [""]
    lines_out = lines_out + [0]
    cols = cols + [0]
    for ui = 0 to len(idx.unresolved_imports) - 1
      imp = idx.unresolved_imports[ui]
      if typeof(imp) != "struct" then continue end if
      rows = rows + ["  " + _project_relative_path(st, imp.file) + ":" + (imp.line + 1) + "  import " + imp.target]
      files = files + [imp.file]
      lines_out = lines_out + [imp.line + 1]
      cols = cols + [1]
    end for
  end if

  if typeof(idx.files) == "array" and len(idx.files) > 0 then
    rows = rows + ["Files"]
    files = files + [""]
    lines_out = lines_out + [0]
    cols = cols + [0]
    for fi = 0 to len(idx.files) - 1
      f = idx.files[fi]
      if typeof(f) != "struct" then continue end if
      rows = rows + ["  " + f.relative_path + "  " + f.line_count + " lines"]
      files = files + [f.path]
      lines_out = lines_out + [1]
      cols = cols + [1]
    end for
  end if

  if typeof(idx.symbols) == "array" and len(idx.symbols) > 0 then
    rows = rows + ["Symbols"]
    files = files + [""]
    lines_out = lines_out + [0]
    cols = cols + [0]
    for si = 0 to len(idx.symbols) - 1
      sym = idx.symbols[si]
      if typeof(sym) != "struct" then continue end if
      rows = rows + ["  " + sym.kind + "  " + sym.name + "  " + _project_relative_path(st, sym.file) + ":" + (sym.line + 1)]
      files = files + [sym.file]
      lines_out = lines_out + [sym.line + 1]
      cols = cols + [1]
    end for
  end if

  return _show_result_panel(st, "project-index", "Project Index", rows, files, lines_out, cols)
end function

/// Show problems.
/// @param st st value consumed by this operation.
function _show_problems(st)
  // Walk collections defensively because project data can be partially populated.
  rows = []
  files = []
  lines_out = []
  cols = []
  problem_error_count = 0
  problem_warning_count = 0
  problem_info_count = 0

  snapshot = _language_snapshot(st)
  project_items = lang_service.diagnostics(snapshot)
  if typeof(project_items) == "array" and len(project_items) > 0 then
    for pi = 0 to len(project_items) - 1
      d = project_items[pi]
      if typeof(d) != "struct" then continue end if
      rows = rows + [d.kind + "  " + _project_relative_path(st, d.file) + ":" + d.line + ":" + d.col + "  " + d.message]
      files = files + [d.file]
      lines_out = lines_out + [d.line]
      cols = cols + [d.col]
      if d.kind == "error" then problem_error_count = problem_error_count + 1 end if
      if d.kind == "warning" then problem_warning_count = problem_warning_count + 1 end if
      if d.kind == "info" then problem_info_count = problem_info_count + 1 end if
    end for
  end if

  problem_inspection_items = lang_service.code_inspection_items(snapshot, 300)
  if typeof(problem_inspection_items) == "array" and len(problem_inspection_items) > 0 then
    for ii = 0 to len(problem_inspection_items) - 1
      item = problem_inspection_items[ii]
      if typeof(item) != "struct" then continue end if
      rows = rows + [item.severity + "  " + _project_relative_path(st, item.file) + ":" + item.line + ":" + item.col + "  " + item.message]
      files = files + [item.file]
      lines_out = lines_out + [item.line]
      cols = cols + [item.col]
      if item.severity == "error" then problem_error_count = problem_error_count + 1 end if
      if item.severity == "warning" then problem_warning_count = problem_warning_count + 1 end if
      if item.severity == "info" then problem_info_count = problem_info_count + 1 end if
    end for
  end if

  items = build_service.parse_diagnostics(st.build_last_log)
  if typeof(items) == "array" and len(items) > 0 then
    for i = 0 to len(items) - 1
      d = items[i]
      if typeof(d) != "struct" then continue end if
      file = d.file
      if file != "" and _is_abs(file) == false and typeof(st.project) == "struct" then
        file = project_model.resolve_project_path(st.project, file)
      end if
      rows = rows + [d.kind + "  " + _project_relative_path(st, file) + ":" + d.line + ":" + d.col + "  " + d.message]
      files = files + [file]
      lines_out = lines_out + [d.line]
      cols = cols + [d.col]
      if d.kind == "error" then problem_error_count = problem_error_count + 1 end if
      if d.kind == "warning" then problem_warning_count = problem_warning_count + 1 end if
      if d.kind == "info" then problem_info_count = problem_info_count + 1 end if
    end for
  end if

  if len(rows) <= 0 then return _set_log(st, "Problems: no entries in project analysis, code inspections, or the last build log.") end if
  title = "Problems (" + problem_error_count + " errors, " + problem_warning_count + " warnings, " + problem_info_count + " info)"
  return _show_result_panel(st, "problems", title, rows, files, lines_out, cols)
end function

/// Show code inspections.
/// @param st st value consumed by this operation.
function _show_code_inspections(st)
  // Walk collections defensively because project data can be partially populated.
  snapshot = _language_snapshot(st)
  items = lang_service.code_inspection_items(snapshot, 300)
  if typeof(items) != "array" or len(items) <= 0 then return _set_log(st, "Code Inspections: no findings.") end if

  rows = []
  files = []
  lines_out = []
  cols = []
  inspection_error_count = 0
  inspection_warning_count = 0
  inspection_info_count = 0
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    if item.severity == "error" then inspection_error_count = inspection_error_count + 1 end if
    if item.severity == "warning" then inspection_warning_count = inspection_warning_count + 1 end if
    if item.severity == "info" then inspection_info_count = inspection_info_count + 1 end if
    rows = rows + [item.severity + "  " + _project_relative_path(st, item.file) + ":" + item.line + ":" + item.col + "  " + item.message]
    files = files + [item.file]
    lines_out = lines_out + [item.line]
    cols = cols + [item.col]
  end for

  title = "Code Inspections (" + inspection_error_count + " errors, " + inspection_warning_count + " warnings, " + inspection_info_count + " info)"
  if len(items) >= 300 then title = title + " (first 300)" end if
  return _show_result_panel(st, "code-inspections", title, rows, files, lines_out, cols)
end function

/// Search current word.
/// @param st st value consumed by this operation.
function _search_current_word(st)
  // Walk collections defensively because project data can be partially populated.
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  display_text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  word = _word_at_pos(display_text, sel[0])
  if word == "" then return _set_log(st, "No word under the cursor.") end if

  rows = []
  files = []
  lines_out = []
  cols = []
  count = 0
  if typeof(st.project) == "struct" and typeof(st.project.files) == "array" and len(st.project.files) > 0 then
    for i = 0 to len(st.project.files) - 1
      f = st.project.files[i]
      if typeof(f) != "struct" or f.is_dir then continue end if
      if project_model.is_source(f.path) == false then continue end if
      content = fs.readAllText(f.path)
      if typeof(content) != "string" then continue end if
      lines = s.split(s.replaceAll(content, "\r\n", "\n"), "\n")
      if typeof(lines) != "array" then continue end if
      for li = 0 to len(lines) - 1
        if s.indexOf(lines[li], word, 0) >= 0 then
          rows = rows + [_project_relative_path(st, f.path) + ":" + (li + 1) + "  " + s.trim(lines[li])]
          files = files + [f.path]
          lines_out = lines_out + [li + 1]
          cols = cols + [1]
          count = count + 1
          if count >= 80 then break end if
        end if
      end for
      if count >= 80 then break end if
    end for
  end if
  if count <= 0 then return _set_log(st, "No matches for: " + word) end if
  title = "Search: " + word
  if count >= 80 then title = title + " (first 80 matches)" end if
  return _show_result_panel(st, "search", title, rows, files, lines_out, cols)
end function

/// Request a compiler-backed preview using the latest unsaved editor buffers.
/// @param st Current IDE state.
/// @param mode Requested operation.
function _refactor(st, mode)
  if st.active_tab < 0 or not project_model.is_source(st.current_file) or _is_generated_editor_path(st.current_file) then return _set_log(st, "Open an editable MiniLang source file first.") end if
  st = gestures.cancel(_sync_active_tab(st))
  st = _hide_autocomplete(st)
  response = try(refactor_ui.show(st, mode))
  if typeof(response) != "array" then return _set_log(st, "Unable to open the refactoring preview.") end if
  if not response[0] then return _set_log(st, response[1]) end if
  return _stage_edits(st, response[2], response[1], true)
end function

/// Find references for the current symbol-like word.
/// @param st st value consumed by this operation.
function _find_references(st)
  // Walk collections defensively because project data can be partially populated.
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  display_text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  word = _word_at_pos(display_text, sel[0])
  if word == "" then return _set_log(st, "No symbol under the cursor.") end if

  snapshot = _language_snapshot(st)
  refs = lang_service.references(snapshot, word, 100)
  if typeof(refs) != "array" or len(refs) <= 0 then return _set_log(st, "No references found: " + word) end if

  rows = []
  files = []
  lines_out = []
  cols = []
  reference_count = 0
  for i = 0 to len(refs) - 1
    ref = refs[i]
    if typeof(ref) != "struct" then continue end if
    reference_count = reference_count + 1
    rows = rows + [_project_relative_path(st, ref.file) + ":" + ref.line + ":" + ref.col + "  " + ref.text]
    files = files + [ref.file]
    lines_out = lines_out + [ref.line]
    cols = cols + [ref.col]
  end for

  title = "References: " + word + " (" + reference_count + " matches)"
  if len(refs) >= 100 then title = title + " (first 100 matches)" end if
  return _show_result_panel(st, "references", title, rows, files, lines_out, cols)
end function

/// Show call hierarchy for the current symbol-like word.
/// @param st st value consumed by this operation.
function _show_call_hierarchy(st)
  // Walk collections defensively because project data can be partially populated.
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  display_text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  word = _word_at_pos(display_text, sel[0])
  if word == "" then return _set_log(st, "No symbol under the cursor.") end if

  snapshot = _language_snapshot(st)
  items = lang_service.call_hierarchy_items(snapshot, word, 120)
  if typeof(items) != "array" or len(items) <= 0 then return _set_log(st, "Call Hierarchy: no entries found for " + word) end if

  rows = []
  files = []
  lines_out = []
  cols = []
  call_definition_count = 0
  call_reference_count = 0
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    if item.kind == "definition" then call_definition_count = call_definition_count + 1 end if
    if item.kind == "reference" then call_reference_count = call_reference_count + 1 end if
    rows = rows + [item.kind + "  " + _project_relative_path(st, item.file) + ":" + item.line + ":" + item.col + "  " + item.text]
    files = files + [item.file]
    lines_out = lines_out + [item.line]
    cols = cols + [item.col]
  end for

  title = "Call Hierarchy: " + word + " (" + call_definition_count + " definitions, " + call_reference_count + " references)"
  if len(items) >= 120 then title = title + " (first 120 entries)" end if
  return _show_result_panel(st, "call-hierarchy", title, rows, files, lines_out, cols)
end function

/// Show symbol info for the current symbol-like word.
/// @param st st value consumed by this operation.
function _show_symbol_info(st)
  // Walk collections defensively because project data can be partially populated.
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  display_text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  word = _word_at_pos(display_text, sel[0])
  if word == "" then return _set_log(st, "No symbol under the cursor.") end if

  snapshot = _language_snapshot(st)
  resolved_word = lang_service.resolved_symbol_name(snapshot, word, display_text, sel[0])
  items = lang_service.symbol_info(snapshot, resolved_word)
  if typeof(items) != "array" or len(items) <= 0 then return _set_log(st, "Symbol Info: no indexed symbol found for " + word) end if

  rows = []
  files = []
  lines_out = []
  cols = []
  for i = 0 to len(items) - 1
    item = items[i]
    if typeof(item) != "struct" then continue end if
    rows = rows + [item.kind + "  " + item.name + "  " + _project_relative_path(st, item.file) + ":" + item.line + "  references: " + item.reference_count]
    files = files + [item.file]
    lines_out = lines_out + [item.line]
    cols = cols + [1]
  end for

  return _show_result_panel(st, "symbol-info", "Symbol Info: " + word, rows, files, lines_out, cols)
end function

/// Move the editor caret to line col.
/// @param st st value consumed by this operation.
/// @param line_no line_no value consumed by this operation.
/// @param col_no col_no value consumed by this operation.
function _jump_to_line_col(st, line_no, col_no)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  count = win.edit_line_count(st.editor)
  if typeof(count) != "int" or count <= 0 then count = 1 end if
  if typeof(line_no) != "int" then line_no = 1 end if
  if typeof(col_no) != "int" then col_no = 1 end if
  if line_no < 1 then line_no = 1 end if
  if line_no > count then line_no = count end if
  if col_no < 1 then col_no = 1 end if
  pos = win.edit_line_index(st.editor, line_no - 1)
  if pos < 0 then pos = 0 end if
  pos = pos + col_no - 1
  win.focus_control(st.editor)
  win.edit_setsel(st.editor, pos, pos)
  win.edit_scroll_caret(st.editor)
  st.last_status_text = ""
  return st
end function

/// Move the editor caret to line col.
/// @param st st value consumed by this operation.
/// @param line_no line_no value consumed by this operation.
/// @param col_no col_no value consumed by this operation.
function _goto_line_col(st, line_no, col_no)
  st = _record_navigation(st)
  st = _jump_to_line_col(st, line_no, col_no)
  return _set_log(st, "Go to line " + line_no + ", column " + col_no + ".")
end function

/// Move the editor caret to line number.
/// @param st st value consumed by this operation.
/// @param line_no line_no value consumed by this operation.
function _goto_line_number(st, line_no)
  return _goto_line_col(st, line_no, 1)
end function

/// Read goto line.
/// @param dlg dlg value consumed by this operation.
/// @param edit edit value consumed by this operation.
function _read_goto_line(dlg, edit)
  text = s.trim(win.get_control_text(edit))
  line_no = toNumber(text)
  if typeof(line_no) != "int" or line_no < 1 then
    win.message_box(dlg, "Please enter a valid line number.", "Go to Line", 0)
    return -1
  end if
  return line_no
end function

/// Open goto line window.
/// @param st st value consumed by this operation.
function _open_goto_line_window(st)
  // Run a local message loop so the modal UI stays responsive.
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  sel = win.edit_getsel(st.editor)
  current_line = win.edit_line_from_char(st.editor, sel[0]) + 1
  count = win.edit_line_count(st.editor)
  if typeof(count) != "int" or count <= 0 then count = 1 end if

  dlg = desktop.dialog("Go to Line", 360, 170)
  if dlg is void then return st end if
  _settings_label(dlg, st.font_ui, "Line", 20, 28, 70, 24)
  line_edit = _settings_edit_id(dlg, st.font_ui, "" + current_line, 92, 24, 230, 26, ID_GOTO_LINE_EDIT)
  _settings_label(dlg, st.font_ui, "1 to " + count, 92, 54, 230, 22)
  ok_btn = _settings_button(dlg, st.font_ui, "OK", 132, 96, 86, 30, ID_GOTO_LINE_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 228, 96, 94, 30, ID_GOTO_LINE_CANCEL)
  win.edit_select_all(line_edit)
  desktop.show(dlg)
  win.focus_control(line_edit)

  line_to_go = -1
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          value = _read_goto_line(dlg, line_edit)
          if value > 0 then
            line_to_go = value
            done = true
          end if
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_GOTO_LINE_CANCEL then
          done = true
          handled = true
        else if cid == ID_GOTO_LINE_OK then
          value = _read_goto_line(dlg, line_edit)
          if value > 0 then
            line_to_go = value
            done = true
          end if
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if line_to_go > 0 then return _goto_line_number(st, line_to_go) end if
  if st.running and win.is_alive(st.hwnd) then win.focus_control(st.editor) end if
  return st
end function

/// Return the selected editor text.
/// @param st st value consumed by this operation.
function _selected_editor_text(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return "" end if
  sel = win.edit_getsel(st.editor)
  if sel[1] <= sel[0] then return "" end if
  text = win.edit_get_text(st.editor)
  if sel[0] < 0 or sel[1] > len(text) then return "" end if
  return s.substr(text, sel[0], sel[1] - sel[0])
end function

/// Return the initial find text.
/// @param st st value consumed by this operation.
function _initial_find_text(st)
  selected = _selected_editor_text(st)
  if selected != "" and s.indexOf(selected, "\n", 0) < 0 and s.indexOf(selected, "\r", 0) < 0 then return selected end if
  text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  word = _word_at_pos(text, sel[0])
  if word != "" then return word end if
  if typeof(st.last_search_text) == "string" then return st.last_search_text end if
  return ""
end function

/// Find next in editor.
/// @param st st value consumed by this operation.
/// @param query query value consumed by this operation.
function _find_next_in_editor(st, query)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  if typeof(query) != "string" then query = "" end if
  if query == "" then return _set_log(st, "Search text is empty.") end if
  st.last_search_text = query
  text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  start = sel[1]
  if start < 0 then start = 0 end if
  if start > len(text) then start = len(text) end if
  pos = s.indexOf(text, query, start)
  wrapped = false
  if pos < 0 and start > 0 then
    pos = s.indexOf(text, query, 0)
    wrapped = true
  end if
  if pos < 0 then return _set_log(st, "Not found: " + query) end if
  win.focus_control(st.editor)
  win.edit_setsel(st.editor, pos, pos + len(query))
  win.edit_scroll_caret(st.editor)
  st.last_status_text = ""
  msg = "Found: " + query
  if wrapped then msg = msg + " (wrapped)" end if
  return _set_log(st, msg)
end function

/// Open find window.
/// @param st st value consumed by this operation.
function _open_find_window(st)
  // Run a local message loop so the modal UI stays responsive.
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  initial = _initial_find_text(st)
  dlg = desktop.dialog("Find", 460, 170)
  if dlg is void then return st end if
  _settings_label(dlg, st.font_ui, "Search text", 20, 28, 90, 24)
  find_edit = _settings_edit_id(dlg, st.font_ui, initial, 116, 24, 300, 26, ID_FIND_TEXT_EDIT)
  ok_btn = _settings_button(dlg, st.font_ui, "Find Next", 204, 92, 112, 30, ID_FIND_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 324, 92, 92, 30, ID_FIND_CANCEL)
  win.edit_select_all(find_edit)
  desktop.show(dlg)
  win.focus_control(find_edit)

  query = ""
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false

      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == st.hwnd then
        st = _request_exit(st)
        done = true
        handled = true
      else if (code == win.WM_DESTROY or code == win.WM_NCDESTROY) and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          query = win.get_control_text(find_edit)
          done = true
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_FIND_CANCEL then
          done = true
          handled = true
        else if cid == ID_FIND_OK then
          query = win.get_control_text(find_edit)
          done = true
          handled = true
        end if
      end if

      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if query != "" then return _find_next_in_editor(st, query) end if
  if st.running and win.is_alive(st.hwnd) then win.focus_control(st.editor) end if
  return st
end function

/// Find next.
/// @param st st value consumed by this operation.
function _find_next(st)
  if typeof(st.last_search_text) != "string" or st.last_search_text == "" then return _open_find_window(st) end if
  return _find_next_in_editor(st, st.last_search_text)
end function

/// Return the short symbol name.
/// @param name Name of the affected item.
function _short_symbol_name(name)
  if typeof(name) != "string" then return "" end if
  i = len(name) - 1
  while i >= 0
    if name[i] == "." then return s.substr(name, i + 1, len(name) - i - 1) end if
    i = i - 1
  end while
  return name
end function

/// Find symbol.
/// @param index Zero-based index of the affected item.
/// @param name Name of the affected item.
function _find_symbol(index, name)
  // Walk collections defensively because project data can be partially populated.
  if typeof(index) != "struct" or typeof(index.symbols) != "array" then return end if
  target = s.toLowerAscii(name)
  short_target = s.toLowerAscii(_short_symbol_name(name))
  if target == "" then return end if
  for i = 0 to len(index.symbols) - 1
    sym = index.symbols[i]
    if typeof(sym) != "struct" then continue end if
    sym_name = s.toLowerAscii(sym.name)
    if sym_name == target then return sym end if
  end for
  for i = 0 to len(index.symbols) - 1
    sym = index.symbols[i]
    if typeof(sym) != "struct" then continue end if
    sym_name = s.toLowerAscii(_short_symbol_name(sym.name))
    if sym_name == short_target then return sym end if
  end for
end function

/// Move the editor caret to definition.
/// @param st st value consumed by this operation.
function _goto_definition(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return _set_log(st, "No file is open.") end if
  text = win.edit_get_text(st.editor)
  sel = win.edit_getsel(st.editor)
  word = _word_at_pos(text, sel[0])
  if word == "" then return _set_log(st, "No symbol under the cursor.") end if
  dot = s.lastIndexOf(word, ".")
  if dot > 0 then
    receiver = s.substr(word, 0, dot)
    member_name = s.substr(word, dot + 1, len(word) - dot - 1)
    semantic = _semantic_members(st, text, sel[0], receiver)
    if len(semantic[1]) > 0 then
      for i = 0 to len(semantic[1]) - 1
        member = semantic[1][i]
        if member[0] == member_name then
          st = _open_problem_location(st, member[3], member[4], 1)
          return _set_log(st, "Definition: " + semantic[0] + "." + member_name + " in " + _project_relative_path(st, member[3]) + ":" + member[4])
        end if
      end for
    end if
  end if
  snapshot = _language_snapshot(st)
  resolved_word = lang_service.resolved_symbol_name(snapshot, word, text, sel[0])
  sym = _find_symbol(symbols.SymbolIndex(snapshot.project_index.symbols), resolved_word)
  if typeof(sym) != "struct" then return _set_log(st, "Definition not found: " + word) end if
  st = _record_navigation(st)
  st = _open_file(st, sym.file)
  st = _jump_to_line_col(st, sym.line + 1, 1)
  return _set_log(st, "Definition: " + sym.name + " in " + _project_relative_path(st, sym.file) + ":" + (sym.line + 1))
end function

/// Send the cut operation to a edit control.
/// @param st st value consumed by this operation.
function _edit_cut(st)
  win.focus_control(st.editor)
  win.edit_cut(st.editor)
  st = _record_edit_activity(st)
  return st
end function

/// Send the copy operation to a edit control.
/// @param st st value consumed by this operation.
function _edit_copy(st)
  win.focus_control(st.editor)
  win.edit_copy(st.editor)
  return st
end function

/// Send the paste operation to a edit control.
/// @param st st value consumed by this operation.
function _edit_paste(st)
  win.focus_control(st.editor)
  win.edit_paste(st.editor)
  st = _record_edit_activity(st)
  return st
end function

/// Send the select all operation to a edit control.
/// @param st st value consumed by this operation.
function _edit_select_all(st)
  win.focus_control(st.editor)
  win.edit_select_all(st.editor)
  return st
end function

/// Replace active text.
/// @param st st value consumed by this operation.
/// @param text Text consumed by the operation.
/// @param fromHistory Restore the caret relative to the unchanged text after it.
function _replace_active_text(st, text, fromHistory = false)
  st = gestures.cancel(st)
  idx = st.active_tab
  if idx < 0 or idx >= len(st.open_texts) then return st end if
  text = _normalize_editor_text(text)
  st.open_texts[idx] = text
  st = markdown.clear_cache(st, idx)
  st = _invalidate_markdown_view(st, idx)
  st = _set_dirty_from_saved(st, idx)
  st.last_editor_text = text
  st = _invalidate_highlight(st)
  st.last_line_numbers_text = ""
  st.last_status_text = ""
  st.last_first_visible_line = -1
  tail = 0
  if fromHistory then tail = win.editor_length(st.editor) - win.edit_getsel(st.editor)[1] end if
  st = _write_active_editor(st, text)
  if fromHistory then
    caret = win.editor_length(st.editor) - tail
    if caret < 0 then caret = 0 end if
    win.edit_setsel(st.editor, caret, caret)
    win.edit_scroll_caret(st.editor)
  end if
  st = _refresh_tabs(st)
  _set_title(st)
  st = _apply_syntax_highlight(st)
  win.focus_control(st.editor)
  return st
end function

/// Send the undo operation to a edit control.
/// @param st st value consumed by this operation.
function _edit_undo(st)
  st = _hide_autocomplete(st)
  st = _sync_active_tab(st)
  st.last_undo_ms = 0
  idx = gestures.pinned(st, true)
  if idx < 0 then idx = st.active_tab end if
  if idx < 0 or idx >= len(st.open_texts) then return st end if
  stack = st.open_undo[idx]
  if typeof(stack) != "array" or len(stack) <= 0 then return _set_log(st, "Nothing to undo.") end if
  current = st.open_texts[idx]
  previous = stack[len(stack) - 1]
  st.open_undo[idx] = _pop_snapshot(stack)
  st.open_redo[idx] = _push_snapshot(st.open_redo[idx], current)
  if idx < len(st.open_folds) then st.open_folds[idx] = [] end if
  if idx != st.active_tab then return gestures.arrange(_replace_pin(st, idx, previous), false) end if
  st = _replace_active_text(st, previous, true)
  return _set_log(st, "Undo.")
end function

/// Send the redo operation to a edit control.
/// @param st st value consumed by this operation.
function _edit_redo(st)
  st = _hide_autocomplete(st)
  st = _sync_active_tab(st)
  st.last_undo_ms = 0
  idx = gestures.pinned(st, true)
  if idx < 0 then idx = st.active_tab end if
  if idx < 0 or idx >= len(st.open_texts) then return st end if
  stack = st.open_redo[idx]
  if typeof(stack) != "array" or len(stack) <= 0 then return _set_log(st, "Nothing to redo.") end if
  current = st.open_texts[idx]
  next_text = stack[len(stack) - 1]
  st.open_redo[idx] = _pop_snapshot(stack)
  st.open_undo[idx] = _push_snapshot(st.open_undo[idx], current)
  if idx < len(st.open_folds) then st.open_folds[idx] = [] end if
  if idx != st.active_tab then return gestures.arrange(_replace_pin(st, idx, next_text), false) end if
  st = _replace_active_text(st, next_text, true)
  return _set_log(st, "Redo.")
end function

/// Return the log copy.
/// @param st st value consumed by this operation.
function _log_copy(st)
  target = st.log
  if st.panel.active == 1 then target = st.panel.activity end if
  win.focus_control(target)
  win.edit_copy(target)
  return st
end function

/// Return the log select all.
/// @param st st value consumed by this operation.
function _log_select_all(st)
  target = st.log
  if st.panel.active == 1 then target = st.panel.activity end if
  win.focus_control(target)
  win.edit_select_all(target)
  return st
end function

/// Return the log clear.
/// @param st st value consumed by this operation.
function _log_clear(st)
  if st.panel.active != 0 then return st end if
  st.panel.console_text = ""
  win.set_window_text(st.log, "")
  return st
end function

/// Show the MiniIDE About dialog.
/// @param st st value consumed by this operation.
function _about(st)
  desktop.about()
  return st
end function

/// Create state.
/// @param root root value consumed by this operation.
function _create_state(root)
  global _workspace
  // Keep validation near the top so callers can treat invalid input as a no-op.
  startup_log = try(diagnostic_log.configure(root))
  if typeof(startup_log) != "string" then startup_log = fs.joinPath("build", "miniide.log") end if
  startup_event = try(diagnostic_log.append(startup_log, "INFO", "startup", "Loading project " + root))
  p = try(project_model.load_project(root))
  if typeof(p) == "error" then
    project_event = try(diagnostic_log.append(startup_log, "ERROR", "startup.project", diagnostic_log.errorText(p)))
    return p
  end if
  log_path = try(diagnostic_log.configure(p.root))
  if typeof(log_path) != "string" then log_path = startup_log end if
  project_event = try(diagnostic_log.append(log_path, "INFO", "startup", "Project loaded"))
  compiler_path = _load_compiler_path(p)
  build_keep_going = _load_build_keep_going(p)
  build_max_errors = _load_build_max_errors(p)
  build_subsystem = _load_build_subsystem(p)
  build_extra_args = _load_build_extra_args(p)
  build_profile = _load_build_profile(p)
  theme_mode = _load_theme_mode(p)
  assistant_enabled = project_config.load_bool(p, "ai.enabled", false)
  assistant_provider = _load_assistant_provider(p)
  assistant_base_url = _load_assistant_base_url(p)
  assistant_api_key_mode = _load_assistant_api_key_mode(p)
  assistant_api_key_env = _load_assistant_api_key_env(p)
  assistant_api_key = _load_assistant_api_key(p)
  assistant_model = _load_assistant_model(p)
  assistant_tool_mode = _load_assistant_tool_mode(p)
  assistant_include_tabs = project_config.load_bool(p, "ai.includeOpenTabs", true)
  assistant_include_project = project_config.load_bool(p, "ai.includeProjectFiles", true)
  assistant_include_help = project_config.load_bool(p, "ai.includeMiniLangHelp", true)
  assistant_config = assistant.AssistantConfig(assistant_enabled, assistant_provider, assistant_base_url, assistant_api_key_mode, assistant_api_key_env, assistant_api_key, assistant_model, assistant_tool_mode, assistant_include_tabs, assistant_include_project, assistant_include_help)
  hwnd = desktop.start()
  menus = _create_menus()
  font_ui = win.make_font(-16, "Segoe UI", false)
  font_code = win.make_font(-16, "Consolas", false)
  chrome = workspace.create(hwnd, font_ui, [
    [ID_FILE_OPEN_PROJECT, "Project"], [ID_FILE_SAVE, "Save"],
    [ID_FILE_BUILD, "Build"], [ID_FILE_RUN, "Run"], [ID_FILE_TEST, "Tests"],
    [ID_FILE_STOP, "Stop"], [ID_FILE_RELOAD, "Reload"],
    [ID_EDIT_CUT, "Cut"], [ID_EDIT_COPY, "Copy"], [ID_EDIT_PASTE, "Paste"],
  ], menus[6], menus[7], menus[8])
#if TARGET_OS == "linux"
  tree_images = void
#else
  tree_images = win.create_tree_image_list()
#endif
  tree = desktop.widget(hwnd, "tree", ID_PROJECT_TREE, "", font_ui)
#if TARGET_OS == "windows"
  win.tree_set_image_list(tree, tree_images)
#endif
  tabbar = desktop.widget(hwnd, "tabs", ID_EDITOR_TABS, "", font_ui)
  line_numbers = desktop.widget(hwnd, "gutter", 0, "", font_code)
  editor = desktop.widget(hwnd, "editor", 0, "", font_code)
  log = desktop.widget(hwnd, "output", 0, "", font_code)
  activity = desktop.widget(hwnd, "output", ID_ACTIVITY_LOG, "", font_code)
  terminal.create(hwnd, font_ui, font_code)
  panel_tabs = []
  names = ["Console", "Log", "Problems", "Git", "Results", "Assistant"]
  for i = 0 to 5
    panel_tabs = panel_tabs + [desktop.widget(hwnd, "action", ID_PANEL_CONSOLE + i, "  " + names[i], font_ui)]
  end for
  panel_tabs = panel_tabs + [desktop.widget(hwnd, "action", terminal.PANEL, "  Terminal", font_ui)]
  panel_tabs = panel_tabs + [desktop.widget(hwnd, "action", ID_PANEL_BUILD, "  Build Output", font_ui)]
  panel_title = desktop.widget(hwnd, "label", 0, "Results", font_ui)
  result_list = desktop.widget(hwnd, "list", ID_RESULT_LIST, "", font_ui)
  assistant_output = desktop.widget(hwnd, "output", 0, "", font_code)
  assistant_input = desktop.widget(hwnd, "input", ID_ASSISTANT_PANEL, "", font_ui)
  assistant_send = desktop.widget(hwnd, "button", ID_ASSISTANT_SEND, "Send", font_ui)
  assistant_new = desktop.widget(hwnd, "button", ID_ASSISTANT_NEW, "New chat", font_ui)
  autocomplete_list = desktop.widget(hwnd, "list", ID_AUTOCOMPLETE_LIST, "", font_ui)
  status = desktop.widget(hwnd, "label", 0, "", font_ui)
  for each item in [panel_title, activity, result_list, assistant_output, assistant_input, assistant_send, assistant_new, autocomplete_list]
    desktop.visible(item, false)
  end for

  views = [
    PanelView("log", "Console", [], [], [], []),
    PanelView("activity", "Log", [], [], [], []),
    PanelView("problems", "Problems", ["No problems reported."], [""], [0], [0]),
    PanelView("git-status", "Git", ["Open Git > Changes to inspect the worktree."], [""], [0], [0]),
    PanelView("results", "Results", ["No results yet."], [""], [0], [0]),
    PanelView("assistant", "Assistant", [], [], [], []),
  ]
  panel = PanelState(panel_tabs, activity, 0, "", views, "", 0, [], log_path)
  st = AppState(hwnd, menus[0], menus[1], menus[2], menus[3], menus[4], menus[5], chrome, tree_images, tree, tabbar, line_numbers, editor, editor, log, panel_title, result_list, autocomplete_list, assistant_output, assistant_input, assistant_send, assistant_new, ai_provider.create(), status, font_ui, font_code, p, compiler_path, build_keep_going, build_max_errors, build_subsystem, build_extra_args, build_profile, theme_mode, assistant_config, "", [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], -1, "", -1, [], [], [], "", "", -1, 0, 0, false, "", 0, "", -1, 0, false, 0, 0, array(256, 0), -1, "", 0, "", "log", [], [], [], [], "", void, "", false, "", "", 0, "", "", 0, true, "", "", 1, false, [], [], [], [], [], [], [], [], [], [], [], "", "", 0, "", "", false, panel)
  startup_event = try(diagnostic_log.append(log_path, "INFO", "startup", "Controls created"))
  next = try(_load_build_config(st))
  if typeof(next) == "error" then st = _recover_error(st, "startup.config", next) else st = next end if
  startup_event = try(diagnostic_log.append(log_path, "INFO", "startup", "Loading project tree"))
  next = try(_populate_project_tree(st))
  if typeof(next) == "error" then st = _recover_error(st, "startup.tree", next) else st = next end if
  startup_event = try(diagnostic_log.append(log_path, "INFO", "startup", "Opening entry file"))
  next = try(_restore_session(st))
  if typeof(next) == "error" then st = _recover_error(st, "startup.editor", next) else st = next end if
  next = try(_refresh_tabs(st))
  if typeof(next) == "error" then st = _recover_error(st, "startup.tabs", next) else st = next end if
  if st.panel.last_error == "" then st = _set_log(st, "MiniIDE ready.") else st = _update_console(st, "MiniIDE started with errors. See Log.") end if
  next = try(_apply_theme(st))
  if typeof(next) == "error" then st = _recover_error(st, "startup.theme", next) else st = next end if
  st = _layout(st)
  if _workspace is void == false and _workspace.recovered > 0 then
    st = _set_log(st, "Recovered " + _workspace.recovered + " unsaved document(s). Review the marked tabs before saving.")
  end if
  toolbar.update(st)
  desktop.show(hwnd)
  win.focus_control(st.editor)
  startup_event = try(diagnostic_log.append(log_path, "INFO", "startup", "IDE ready"))
  return st
end function

/// Arrange the MiniGui dock regions for the current document.
/// @param st Current IDE state.
function _layout(st)
  old_width = st.last_w
  old_height = st.last_h
  st = workspace.arrange(st, _active_is_markdown(st))
  if old_height != st.last_h or workspace.redocked() then
    st.last_line_numbers_text = ""
    st.last_first_visible_line = -1
  end if
  return gestures.arrange(st, old_width != st.last_w or old_height != st.last_h or workspace.redocked())
end function

/// Return the key pressed.
/// @param st st value consumed by this operation.
/// @param vk vk value consumed by this operation.
function _key_pressed(st, vk)
#if TARGET_OS == "linux"
  return win.key_down(vk)
#else
  down = win.key_down(vk)
  was = false
  if st.prev_keys[vk] != 0 then was = true end if
  if down then st.prev_keys[vk] = 1 else st.prev_keys[vk] = 0 end if
  return down and was == false
#endif
end function

/// Return the control down.
function _ctrl_down()
  return win.key_down(win.VK_CONTROL)
end function

/// Return the shift down.
function _shift_down()
  return win.key_down(win.VK_SHIFT)
end function

/// Return the alt down.
function _alt_down()
  return win.key_down(win.VK_MENU)
end function

/// Open tree file index.
/// @param st st value consumed by this operation.
/// @param idx idx value consumed by this operation.
function _open_tree_file_index(st, idx)
  if idx < 0 or idx >= len(st.tree_paths) then return st end if
  is_dir = true
  if idx < len(st.tree_is_dir) then is_dir = st.tree_is_dir[idx] end if
  if is_dir then return st end if
  st.current_sel = idx
  return _open_file(st, st.tree_paths[idx])
end function

/// Open tree file at.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _open_tree_file_at(st, mx, my)
  if not workspace.inTree(st, mx, my) then return st end if
  item = win.tree_hit_test(st.tree, mx - st.chrome.treeX, my - st.chrome.top)
  if item == 0 then return st end if
  idx = _tree_handle_index(st, item)
  if idx < 0 then return st end if
  win.tree_select(st.tree, item)
  return _open_tree_file_index(st, idx)
end function

/// Handle tab selection.
/// @param st st value consumed by this operation.
function _handle_tab_selection(st)
  sel = gui.Control.getSelectedIndex(desktop.control(st.tabbar))
  if typeof(sel) != "int" then return st end if
  if sel < 0 or sel == st.active_tab then return st end if
  if sel >= len(st.open_files) then return st end if
  st = _sync_active_tab(st)
  return _activate_tab(st, sel)
end function

/// Open selected tree file.
/// @param st st value consumed by this operation.
function _open_selected_tree_file(st)
  if st.current_sel >= 0 and st.current_sel < len(st.tree_paths) then
    return _open_tree_file_index(st, st.current_sel)
  end if
  item = win.tree_get_selection(st.tree)
  if item == 0 then return st end if
  idx = _tree_handle_index(st, item)
  return _open_tree_file_index(st, idx)
end function

/// Reveal the active editor file in the project tree.
/// @param st st value consumed by this operation.
function _reveal_active_file(st)
  if typeof(st.current_file) != "string" or st.current_file == "" then return _set_log(st, "Reveal Active File: no file is open.") end if
  if typeof(st.tree_paths) != "array" or typeof(st.tree_handles) != "array" then return _set_log(st, "Reveal Active File: project tree is unavailable.") end if
  current = s.toLowerAscii(st.current_file)
  for i = 0 to len(st.tree_paths) - 1
    if i >= len(st.tree_handles) then continue end if
    path = st.tree_paths[i]
    if typeof(path) != "string" then continue end if
    if s.toLowerAscii(path) == current then
      st.current_sel = i
      win.tree_select(st.tree, st.tree_handles[i])
      win.focus_control(st.tree)
      return _set_log(st, "Reveal Active File: " + _project_relative_path(st, path))
    end if
  end for
  return _set_log(st, "Reveal Active File: current file is not in the project tree.")
end function

/// Close tab.
/// @param st st value consumed by this operation.
/// @param idx idx value consumed by this operation.
function _close_tab(st, idx)
  // Walk collections defensively because project data can be partially populated.
  if typeof(st.open_files) != "array" then return st end if
  if idx < 0 or idx >= len(st.open_files) then return st end if
  guard = _confirm_close(st, idx)
  st = guard[0]
  if not guard[1] then return st end if

  old_active = st.active_tab
  st = _ensure_markdown_view_slots(st)
  if idx < len(st.open_markdown_views) then _destroy_markdown_view(st.open_markdown_views[idx]) end if
  files = []
  texts = []
  saved = []
  dirty = []
  undos = []
  redos = []
  folds = []
  md_sources = []
  md_docs = []
  md_views = []
  md_view_sources = []
  md_view_themes = []
  for i = 0 to len(st.open_files) - 1
    if i == idx then continue end if
    files = files + [st.open_files[i]]
    texts = texts + [st.open_texts[i]]
    saved = saved + [st.open_saved_texts[i]]
    keep_dirty = st.open_dirty[i]
    if _is_generated_editor_path(st.open_files[i]) then keep_dirty = false end if
    dirty = dirty + [keep_dirty]
    undos = undos + [st.open_undo[i]]
    redos = redos + [st.open_redo[i]]
    folds = folds + [st.open_folds[i]]
    if typeof(st.open_markdown_sources) == "array" and i < len(st.open_markdown_sources) then md_sources = md_sources + [st.open_markdown_sources[i]] else md_sources = md_sources + [""] end if
    if typeof(st.open_markdown_docs) == "array" and i < len(st.open_markdown_docs) and typeof(st.open_markdown_docs[i]) == "struct" then md_docs = md_docs + [st.open_markdown_docs[i]] else md_docs = md_docs + [markdown.empty_doc()] end if
    if typeof(st.open_markdown_views) == "array" and i < len(st.open_markdown_views) then md_views = md_views + [st.open_markdown_views[i]] else md_views = md_views + [0] end if
    if typeof(st.open_markdown_view_sources) == "array" and i < len(st.open_markdown_view_sources) then md_view_sources = md_view_sources + [st.open_markdown_view_sources[i]] else md_view_sources = md_view_sources + [""] end if
    if typeof(st.open_markdown_view_themes) == "array" and i < len(st.open_markdown_view_themes) then md_view_themes = md_view_themes + [st.open_markdown_view_themes[i]] else md_view_themes = md_view_themes + [""] end if
  end for

  st.open_files = files
  st.open_texts = texts
  st.open_saved_texts = saved
  st.open_dirty = dirty
  st.open_undo = undos
  st.open_redo = redos
  st.open_folds = folds
  st.open_markdown_sources = md_sources
  st.open_markdown_docs = md_docs
  st.open_markdown_views = md_views
  st.open_markdown_view_sources = md_view_sources
  st.open_markdown_view_themes = md_view_themes
  st.context_tab = -1

  if len(st.open_files) <= 0 then
    st.editor = st.code_editor
    desktop.visible(st.code_editor, true)
    st.active_tab = -1
    st.current_file = ""
    st.last_editor_text = ""
    st = _invalidate_highlight(st)
    st.last_line_numbers_text = ""
    st.last_status_text = ""
    st.last_first_visible_line = -1
    st = _write_editor(st, "")
    win.edit_set_readonly(st.editor, true)
    st.last_w = -1
    st = _refresh_tabs(st)
    _set_title(st)
    st = _session_tick(st, true, false)
    return _set_log(st, "Closed tab.")
  end if

  target = old_active
  if idx < old_active then target = old_active - 1 end if
  if idx == old_active then target = idx end if
  if target >= len(st.open_files) then target = len(st.open_files) - 1 end if
  if target < 0 then target = 0 end if
  st.active_tab = -1
  st = _activate_tab(st, target)
  return _session_tick(st, true, false)
end function

/// Close the active editor tab.
/// @param st st value consumed by this operation.
function _close_current_tab(st)
  return _close_tab(st, st.active_tab)
end function

/// Close other tabs.
/// @param st st value consumed by this operation.
function _close_other_tabs(st)
  // Walk collections defensively because project data can be partially populated.
  keep = st.context_tab
  if keep < 0 then keep = st.active_tab end if
  if typeof(st.open_files) != "array" or keep < 0 or keep >= len(st.open_files) then return st end if
  guard = _confirm_close(st, -1, keep)
  st = guard[0]
  if not guard[1] then return st end if
  file = st.open_files[keep]
  text = st.open_texts[keep]
  saved = st.open_saved_texts[keep]
  dirty = st.open_dirty[keep]
  if _is_generated_editor_path(file) then dirty = false end if
  undo = st.open_undo[keep]
  redo = st.open_redo[keep]
  folds = st.open_folds[keep]
  md_source = ""
  md_doc = markdown.empty_doc()
  md_view = 0
  md_view_source = ""
  md_view_theme = ""
  st = _ensure_markdown_view_slots(st)
  if typeof(st.open_markdown_sources) == "array" and keep < len(st.open_markdown_sources) then md_source = st.open_markdown_sources[keep] end if
  if typeof(st.open_markdown_docs) == "array" and keep < len(st.open_markdown_docs) and typeof(st.open_markdown_docs[keep]) == "struct" then md_doc = st.open_markdown_docs[keep] end if
  if typeof(st.open_markdown_views) == "array" and keep < len(st.open_markdown_views) then md_view = st.open_markdown_views[keep] end if
  if typeof(st.open_markdown_view_sources) == "array" and keep < len(st.open_markdown_view_sources) then md_view_source = st.open_markdown_view_sources[keep] end if
  if typeof(st.open_markdown_view_themes) == "array" and keep < len(st.open_markdown_view_themes) then md_view_theme = st.open_markdown_view_themes[keep] end if
  for i = 0 to len(st.open_files) - 1
    if i != keep and i < len(st.open_markdown_views) then _destroy_markdown_view(st.open_markdown_views[i]) end if
  end for
  if _is_markdown_path(file) == false then
    _destroy_markdown_view(md_view)
    md_view = 0
    md_view_source = ""
    md_view_theme = ""
  end if
  st.open_files = [file]
  st.open_texts = [text]
  st.open_saved_texts = [saved]
  st.open_dirty = [dirty]
  st.open_undo = [undo]
  st.open_redo = [redo]
  st.open_folds = [folds]
  st.open_markdown_sources = [md_source]
  st.open_markdown_docs = [md_doc]
  st.open_markdown_views = [md_view]
  st.open_markdown_view_sources = [md_view_source]
  st.open_markdown_view_themes = [md_view_theme]
  st.active_tab = -1
  st.context_tab = -1
  st = _activate_tab(st, 0)
  return _session_tick(st, true, false)
end function

/// Close all tabs.
/// @param st st value consumed by this operation.
function _close_all_tabs(st)
  // Walk collections defensively because project data can be partially populated.
  if typeof(st.open_files) != "array" then return st end if
  guard = _confirm_close(st)
  st = guard[0]
  if not guard[1] then return st end if
  st = _destroy_all_markdown_views(st)
  st.editor = st.code_editor
  desktop.visible(st.code_editor, true)
  st.open_files = []
  st.open_texts = []
  st.open_saved_texts = []
  st.open_dirty = []
  st.open_undo = []
  st.open_redo = []
  st.open_folds = []
  st.open_markdown_sources = []
  st.open_markdown_docs = []
  st.open_markdown_views = []
  st.open_markdown_view_sources = []
  st.open_markdown_view_themes = []
  st.active_tab = -1
  st.current_file = ""
  st.context_tab = -1
  st.last_editor_text = ""
  st = _invalidate_highlight(st)
  st.last_line_numbers_text = ""
  st.last_status_text = ""
  st.last_first_visible_line = -1
  st = _write_editor(st, "")
  win.edit_set_readonly(st.editor, true)
  st.last_w = -1
  st = _refresh_tabs(st)
  _set_title(st)
  st = _session_tick(st, true, false)
  return _set_log(st, "Closed all tabs.")
end function

/// Return the selected tree index.
/// @param st st value consumed by this operation.
function _selected_tree_index(st)
  if st.current_sel >= 0 and st.current_sel < len(st.tree_paths) then return st.current_sel end if
  item = win.tree_get_selection(st.tree)
  if item == 0 then return 0 end if
  idx = _tree_handle_index(st, item)
  if idx < 0 then return 0 end if
  return idx
end function

/// Send the target directory operation to a tree-view control.
/// @param st st value consumed by this operation.
function _tree_target_dir(st)
  idx = _selected_tree_index(st)
  path = "."
  if typeof(st.project) == "struct" then path = st.project.root end if
  if idx >= 0 and idx < len(st.tree_paths) then path = st.tree_paths[idx] end if
  is_dir = true
  if idx >= 0 and idx < len(st.tree_is_dir) then is_dir = st.tree_is_dir[idx] end if
  if is_dir then return path end if
  return project_model.dirname(path)
end function

/// Reload tree only.
/// @param st st value consumed by this operation.
function _reload_tree_only(st)
  root = "."
  if typeof(st.project) == "struct" then root = st.project.root end if
  st.project = project_model.load_project(root)
  st = _populate_project_tree(st)
  st = _refresh_tabs(st)
  _set_title(st)
  return st
end function

/// Return the unique file path.
/// @param dir dir value consumed by this operation.
/// @param stem stem value consumed by this operation.
/// @param ext ext value consumed by this operation.
function _unique_file_path(dir, stem, ext)
  candidate = project_model.path_join(dir, stem + ext)
  if fs.exists(candidate) == false then return candidate end if
  i = 2
  while i < 1000
    candidate = project_model.path_join(dir, stem + "_" + i + ext)
    if fs.exists(candidate) == false then return candidate end if
    i = i + 1
  end while
  return project_model.path_join(dir, stem + "_" + win.ticks_ms() + ext)
end function

/// Return the unique named path.
/// @param dir dir value consumed by this operation.
/// @param name Name of the affected item.
function _unique_named_path(dir, name)
  candidate = project_model.path_join(dir, name)
  if fs.exists(candidate) == false then return candidate end if
  i = 2
  while i < 1000
    candidate = project_model.path_join(dir, "copy_" + i + "_" + name)
    if fs.exists(candidate) == false then return candidate end if
    i = i + 1
  end while
  return project_model.path_join(dir, "copy_" + win.ticks_ms() + "_" + name)
end function

/// Return the norm path key.
/// @param path Path of the file or directory used by the operation.
function _norm_path_key(path)
  if typeof(path) != "string" then return "" end if
  key = s.replaceAll(path, "/", "\\")
#if TARGET_OS == "linux"
  return key
#else
  return s.toLowerAscii(key)
#endif
end function

/// Return the same or child path.
/// @param parent parent value consumed by this operation.
/// @param child child value consumed by this operation.
function _same_or_child_path(parent, child)
  p = _norm_path_key(parent)
  c = _norm_path_key(child)
  if p == "" or c == "" then return false end if
  if p == c then return true end if
  if s.endsWith(p, "\\") == false then p = p + "\\" end if
  return s.startsWith(c, p)
end function

/// Return true when open path under.
/// @param st st value consumed by this operation.
/// @param path Path of the file or directory used by the operation.
function _has_open_path_under(st, path)
  // Walk collections defensively because project data can be partially populated.
  if typeof(st.open_files) != "array" then return false end if
  for each f in st.open_files
    if f == path or _same_or_child_path(path, f) then return true end if
  end for
  return false
end function

/// Return the safe identifier.
/// @param name Name of the affected item.
function _safe_identifier(name)
  if typeof(name) != "string" or name == "" then return "new_module" end if
  name = s.replaceAll(name, ".ml2", "")
  name = s.replaceAll(name, ".ml", "")
  name = s.replaceAll(name, " ", "_")
  name = s.replaceAll(name, "-", "_")
  name = s.replaceAll(name, ".", "_")
  if name == "" then name = "new_module" end if
  return name
end function

/// Return the module source.
/// @param path Path of the file or directory used by the operation.
function _module_source(path)
  id = _safe_identifier(_basename(path))
  if project_model.is_modern(path) then return "int " + id + "() {\n    return 0;\n}\n" end if
  return "function " + id + "()\n  return 0\nend function\n"
end function

/// Return the test file source.
/// @param path Path of the file or directory used by the operation.
function _test_file_source(path)
  if project_model.is_modern(path) then return "int main(dynamic args) {\n    print(\"Running " + _basename(path) + "\");\n    return 0;\n}\n" end if
  return "function main(args)\n  print \"Running " + _basename(path) + "\"\n  return 0\nend function\n"
end function

/// Copy path recursive.
/// @param src src value consumed by this operation.
/// @param dest dest value consumed by this operation.
function _copy_path_recursive(src, dest)
  // Walk collections defensively because project data can be partially populated.
  if fs.isDir(src) then
    if fs.exists(dest) == false then
      ok = win.create_directory(dest)
      if ok == false then return "CreateDirectoryW failed for " + dest end if
    end if
    entries = fs.listDir(src)
    if typeof(entries) == "error" then return entries.message end if
    if typeof(entries) == "array" and len(entries) > 0 then
      for i = 0 to len(entries) - 1
        name = entries[i]
        child_src = project_model.path_join(src, name)
        child_dest = project_model.path_join(dest, name)
        err = _copy_path_recursive(child_src, child_dest)
        if err != "" then return err end if
      end for
    end if
    return ""
  end if
  cp = fs.copyFile(src, dest, false)
  if typeof(cp) == "error" then return cp.message end if
  return ""
end function

/// Delete path recursive.
/// @param path Path of the file or directory used by the operation.
function _delete_path_recursive(path)
  // Walk collections defensively because project data can be partially populated.
  if fs.isDir(path) then
    entries = fs.listDir(path)
    if typeof(entries) == "error" then return entries.message end if
    if typeof(entries) == "array" and len(entries) > 0 then
      for i = 0 to len(entries) - 1
        child = project_model.path_join(path, entries[i])
        err = _delete_path_recursive(child)
        if err != "" then return err end if
      end for
    end if
    if win.remove_directory(path) == false then return "Could not remove directory " + path end if
    return ""
  end if
  if fs.delete(path) == false then return "Delete failed for " + path end if
  return ""
end function

/// Create tree file.
/// @param st st value consumed by this operation.
/// @param ext File extension including the leading dot.
function _new_tree_file(st, ext = ".ml")
  dir = _tree_target_dir(st)
  path = _unique_file_path(dir, "new_file", ext)
  wr = fs.writeAllText(path, _module_source(path))
  if typeof(wr) == "error" then return _set_log(st, "New file failed: " + wr.message) end if
  st = _reload_tree_only(st)
  st = _open_file(st, path)
  return _set_log(st, "Created " + path)
end function

/// Create tree test file.
/// @param st st value consumed by this operation.
/// @param ext File extension including the leading dot.
function _new_tree_test_file(st, ext = ".ml")
  dir = _tree_target_dir(st)
  path = _unique_file_path(dir, "new_test", ext)
  wr = fs.writeAllText(path, _test_file_source(path))
  if typeof(wr) == "error" then return _set_log(st, "New test failed: " + wr.message) end if
  st = _reload_tree_only(st)
  st = _open_file(st, path)
  return _set_log(st, "Created test " + path)
end function

/// Create tree folder.
/// @param st st value consumed by this operation.
function _new_tree_folder(st)
  dir = _tree_target_dir(st)
  path = _unique_file_path(dir, "NewFolder", "")
  ok = win.create_directory(path)
  if ok == false then return _set_log(st, "New folder failed: " + path) end if
  st = _reload_tree_only(st)
  return _set_log(st, "Created folder " + path)
end function

/// Read rename name.
/// @param dlg dlg value consumed by this operation.
/// @param edit edit value consumed by this operation.
function _read_rename_name(dlg, edit)
  name = s.trim(win.get_control_text(edit))
  if name == "" then
    win.message_box(dlg, "Please enter a name.", "Rename", 0)
    return ""
  end if
  if s.indexOf(name, "\\", 0) >= 0 or s.indexOf(name, "/", 0) >= 0 then
    win.message_box(dlg, "The name must not contain a path.", "Rename", 0)
    return ""
  end if
  return name
end function

/// @internal
function _relocate_project(st, name, linked)
  global _workspace
  old = st.project.root
  if name == _basename(old) then return st end if
  st = _session_tick(st,true,false)
  stopped = try(hints.dispose())
  moved = try(root_rename.run(st.project,name,linked))
  if typeof(moved) == "error" then moved = [old,st.project.manifest,moved.message] end if
  dest = moved[0]
  if moved[2] != "" then win.message_box(st.hwnd,moved[2],"Rename Project",win.MB_ICONWARNING) end if
  if dest == old then return _set_log(st,"Rename failed: "+moved[2]) end if

  previous = _workspace
  files = root_rename.paths(st.open_files,old,dest)
  gestures.relocatePin(st.open_files,files)
  st.project.root = dest
  st.project.manifest = moved[1]
  st.current_file = root_rename.rebase(st.current_file,old,dest)
  st.open_files = files
  _workspace = session.create(dest)
  if len(files) > 0 then
    for i = 0 to len(files)-1
      path = files[i]
      prior = root_rename.rebase(path,dest,old)
      _workspace.positions.set(path,previous.positions.getOr(prior,0))
      if previous.changed.has(prior) then _workspace.changed.set(path,true) end if
      if previous.dir != "" and _workspace.dir != "" then
        backup = session._history_path(previous,prior)
        if fs.isFile(backup) then copied = try(fs.copyFile(backup,session._history_path(_workspace,path),false)) end if
      end if
    end for
  end if
  for each stack in [st.nav_back,st.nav_forward,st.bookmarks]
    for each loc in stack
      loc.file = root_rename.rebase(loc.file,old,dest)
    end for
  end for
  st.file_clipboard_path = root_rename.rebase(st.file_clipboard_path,old,dest)
  st.debug_file = root_rename.rebase(st.debug_file,old,dest)
  st.test_case_file = root_rename.rebase(st.test_case_file,old,dest)
  st.test_result_files = root_rename.paths(st.test_result_files,old,dest)
  st.test_failed_files = root_rename.paths(st.test_failed_files,old,dest)
  st.test_rerun_files = root_rename.paths(st.test_rerun_files,old,dest)
  st.result_files = root_rename.paths(st.result_files,old,dest)
  for each view in st.panel.views
    if typeof(view) == "struct" then view.files = root_rename.paths(view.files,old,dest) end if
  end for
  if fs.isFile(moved[1]) then
    st.project = project_model.load_project_file(moved[1])
  else
    st.project = project_model.load_project(dest)
  end if
  st = _load_build_config(st)
  next_log = try(diagnostic_log.configure(dest))
  if typeof(next_log) == "string" then st.panel.log_path = next_log end if
  terminal.reset(st)
  st.tree_paths = root_rename.paths(st.tree_paths,old,dest)
  relocated = try(prefs.relocate(st,_workspace.dir))
  st = _populate_project_tree(st)
  st = _refresh_tabs(st)
  _set_title(st)
  // Never overwrite another session's recovery drafts at the destination.
  existing = try(session.load(_workspace))
  if typeof(existing) == "array" then
    for each row in existing[0]
      if row[2] != row[3] then _workspace.last = ""; break end if
    end for
  end if
  st = _session_tick(st,true,false)
  if _workspace.warning == "" then cleared = try(session.checkpoint(previous,st,true)) end if
  st.last_w = -1
  if st.active_tab >= 0 then win.focus_control(st.editor) end if
  return _set_log(st,"Renamed project folder: "+dest)
end function

/// @internal
function _rename_root(st)
  if st.build_running or terminal.running() then
    win.message_box(st.hwnd,"Stop the active job or terminal before renaming the project folder.","Rename Project",win.MB_ICONWARNING)
    return st
  end if
  folder = _basename(st.project.root)
  dlg = desktop.dialog("Rename Project Root", 524, 196)
  if dlg is void then return st end if
  _settings_label(dlg,st.font_ui,"New folder",18,22,100,26)
  edit = _settings_edit_id(dlg,st.font_ui,folder,124,18,380,30,ID_RENAME_TEXT_EDIT)
  mode = void
  if project_model.has_ext(st.project.manifest,".mlproj") and fs.isFile(st.project.manifest) then
    _settings_label(dlg,st.font_ui,"Rename",18,65,100,26)
    mode = _settings_combo_id(dlg,st.font_ui,124,60,380,112,1534)
    win.combo_add(mode,"Folder and project name")
    win.combo_add(mode,"Folder only")
    if folder == st.project.name then win.combo_setsel(mode,0) else win.combo_setsel(mode,1) end if
  else
    _settings_label(dlg,st.font_ui,"Only the project folder will be renamed.",124,65,380,26)
  end if
  _settings_label(dlg,st.font_ui,"Open files and unsaved edits will stay open.",18,103,486,24)
  _settings_button(dlg,st.font_ui,"Rename",262,144,116,34,ID_RENAME_OK)
  _settings_button(dlg,st.font_ui,"Cancel",388,144,116,34,ID_RENAME_CANCEL)
  desktop.show(dlg)
  win.focus_control(edit)
  win.edit_select_all(edit)
  name = ""
  linked = false
  while true
    command = choices.poll(dlg,ID_RENAME_OK)
    if command == 0 or command == ID_RENAME_CANCEL then break end if
    if command != ID_RENAME_OK then continue end if
    candidate = win.get_control_text(edit)
    if root_rename.valid(candidate) then
      name = candidate
      if mode is void == false then linked = win.combo_getsel(mode) == 0 end if
      break
    end if
    win.message_box(dlg,"Enter a valid folder name without a path.","Rename Project",win.MB_ICONWARNING)
    win.focus_control(edit)
  end while
  desktop.finishDialog(dlg)
  if name == "" then return st end if
  return _relocate_project(st,name,linked)
end function

/// Return the rename tree item.
/// @param st st value consumed by this operation.
function _rename_tree_item(st)
  // Run a local message loop so the modal UI stays responsive.
  idx = _selected_tree_index(st)
  if idx < 0 or idx >= len(st.tree_paths) then return st end if
  if idx == 0 then return _rename_root(st) end if
  path = st.tree_paths[idx]
  if _has_open_path_under(st, path) then return _set_log(st, "Please close open files under this path before renaming.") end if

  dlg = desktop.dialog("Rename", 460, 170)
  if dlg is void then return st end if
  _settings_label(dlg, st.font_ui, "Name", 20, 28, 80, 24)
  name_edit = _settings_edit_id(dlg, st.font_ui, _basename(path), 104, 24, 312, 26, ID_RENAME_TEXT_EDIT)
  ok_btn = _settings_button(dlg, st.font_ui, "OK", 224, 92, 88, 30, ID_RENAME_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 322, 92, 94, 30, ID_RENAME_CANCEL)
  win.edit_select_all(name_edit)
  desktop.show(dlg)
  win.focus_control(name_edit)

  new_name = ""
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false
      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then
          done = true
          handled = true
        else if key == win.VK_RETURN then
          value = _read_rename_name(dlg, name_edit)
          if value != "" then
            new_name = value
            done = true
          end if
          handled = true
        end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_RENAME_CANCEL then
          done = true
          handled = true
        else if cid == ID_RENAME_OK then
          value = _read_rename_name(dlg, name_edit)
          if value != "" then
            new_name = value
            done = true
          end if
          handled = true
        end if
      end if
      if handled == false then
        win.dispatch_event(msg)
      end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)

  if new_name == "" then return st end if
  dest = project_model.path_join(project_model.dirname(path), new_name)
  if fs.exists(dest) then return _set_log(st, "Rename failed: target already exists.") end if
  mv = fs.moveFile(path, dest, false)
  if typeof(mv) == "error" then return _set_log(st, "Rename failed: " + mv.message) end if
  st = _reload_tree_only(st)
  return _set_log(st, "Renamed: " + dest)
end function

/// Delete tree item.
/// @param st st value consumed by this operation.
function _delete_tree_item(st)
  idx = _selected_tree_index(st)
  if idx <= 0 or idx >= len(st.tree_paths) then return _set_log(st, "The project root cannot be deleted.") end if
  path = st.tree_paths[idx]
  if _has_open_path_under(st, path) then return _set_log(st, "Please close open files under this path before deleting.") end if
  answer = win.message_box(st.hwnd, "Really delete?\n" + path, "Delete", 4)
  if answer != 6 then return st end if
  err = _delete_path_recursive(path)
  if err != "" then return _set_log(st, "Delete failed: " + err) end if
  st = _reload_tree_only(st)
  return _set_log(st, "Deleted: " + path)
end function

/// Copy tree item.
/// @param st st value consumed by this operation.
function _copy_tree_item(st)
  idx = _selected_tree_index(st)
  if idx < 0 or idx >= len(st.tree_paths) then return st end if
  if idx == 0 then return _set_log(st, "Project root cannot be copied here.") end if
  st.file_clipboard_path = st.tree_paths[idx]
  return _set_log(st, "Copied " + st.file_clipboard_path)
end function

/// Paste tree item.
/// @param st st value consumed by this operation.
function _paste_tree_item(st)
  if typeof(st.file_clipboard_path) != "string" or st.file_clipboard_path == "" then
    return _set_log(st, "Nothing to paste.")
  end if
  src = st.file_clipboard_path
  if fs.exists(src) == false then return _set_log(st, "Clipboard file no longer exists: " + src) end if
  dir = _tree_target_dir(st)
  if fs.isDir(src) and _same_or_child_path(src, dir) then
    return _set_log(st, "Cannot paste a folder into itself.")
  end if
  dest = _unique_named_path(dir, _basename(src))
  err = _copy_path_recursive(src, dest)
  if err != "" then return _set_log(st, "Paste failed: " + err) end if
  st = _reload_tree_only(st)
  if fs.isDir(dest) == false and project_model.is_source(dest) then st = _open_file(st, dest) end if
  return _set_log(st, "Pasted " + dest)
end function

/// Return the unfold all.
/// @param st st value consumed by this operation.
function _unfold_all(st)
  return st
end function

/// Return the remove fold at the requested location.
/// @param folds folds value consumed by this operation.
/// @param source_line source_line value consumed by this operation.
function _remove_fold_at(folds, source_line)
  // Walk collections defensively because project data can be partially populated.
  remaining = []
  if typeof(folds) != "array" then return remaining end if
  if len(folds) <= 0 then return remaining end if
  for i = 0 to len(folds) - 1
    f = folds[i]
    if typeof(f) == "struct" and f.start_line == source_line then continue end if
    remaining = remaining + [f]
  end for
  return remaining
end function

/// Toggle fold line.
/// @param st st value consumed by this operation.
/// @param source_line source_line value consumed by this operation.
function _toggle_fold_line(st, source_line)
  return st
end function

/// Toggle fold at the caret.
/// @param st st value consumed by this operation.
function _toggle_fold_at_caret(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return st end if
  sel = win.edit_getsel(st.editor)
  display_line = win.edit_line_from_char(st.editor, sel[0])
  source_line = _display_to_source_line(st.open_texts[st.active_tab], _active_folds(st), display_line)
  return _toggle_fold_line(st, source_line)
end function

/// Toggle fold from the y.
/// @param st st value consumed by this operation.
/// @param my my value consumed by this operation.
function _toggle_fold_from_y(st, my)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return st end if
  editor_y = st.chrome.top + workspace.TABS
  display_line = win.edit_line_from_pos(st.editor, 4, my - editor_y)
  if display_line < 0 then display_line = 0 end if
  source_line = _display_to_source_line(st.open_texts[st.active_tab], _active_folds(st), display_line)
  return _toggle_fold_line(st, source_line)
end function

/// Return the line label.
/// @param line_no line_no value consumed by this operation.
/// @param marker marker value consumed by this operation.
function _line_label(line_no, marker)
  num = "" + line_no
  while len(num) < 4
    num = " " + num
  end while
  return marker + num
end function

/// Return the simple line numbers text.
/// @param first_visible first_visible value consumed by this operation.
/// @param count Number of items or units to process.
function _simple_line_numbers_text(first_visible, count)
  if typeof(count) != "int" or count <= 0 then count = 1 end if
  if first_visible < 0 then first_visible = 0 end if
  text_out = ""
  added = 0
  line_no = first_visible + 1
  while line_no <= count and added < 300
    if added > 0 then text_out = text_out + "\r\n" end if
    text_out = text_out + _line_label(line_no, " ")
    added = added + 1
    line_no = line_no + 1
  end while
  return text_out
end function

/// Return the all line numbers text.
/// @param count Number of items or units to process.
function _all_line_numbers_text(count)
  if typeof(count) != "int" or count <= 0 then count = 1 end if
  text_out = ""
  line_no = 1
  while line_no <= count
    if line_no > 1 then text_out = text_out + "\r\n" end if
    text_out = text_out + _line_label(line_no, " ")
    line_no = line_no + 1
  end while
  return text_out
end function

/// Render source breakpoint and stopped-line markers beside editor line numbers.
/// @param st Current IDE state.
/// @param count Visible editor line count.
/// @param first Zero-based top row.
function _debug_line_numbers_text(st, first, count)
  if typeof(count) != "int" or count <= 0 then count = 1 end if
  path = s.replaceAll(_project_relative_path(st, st.current_file), "\\", "/")
  output = ""
  last = first + _visible_rows(st)
  if last >= count then last = count-1 end if
  for display_line = first to last
    source_line = display_line + 1
    marker = " "
    key = path + ":" + source_line
    if len(st.debug_breakpoints) > 0 then
      for bi = 0 to len(st.debug_breakpoints) - 1
        if st.debug_breakpoints[bi] == key then marker = "*"; break end if
      end for
    end if
    if st.debug_paused and st.debug_line == source_line and s.toLowerAscii(st.debug_file) == s.toLowerAscii(st.current_file) then marker = ">" end if
    if display_line > first then output = output + "\r\n" end if
    output = output + _line_label(source_line, marker)
  end for
  return output
end function

/// Synchronize line numbers.
/// @param st st value consumed by this operation.
/// @param first Zero-based top row.
function _sync_line_numbers(st, first)
  if _active_is_markdown(st) or st.active_tab < 0 or st.active_tab >= len(st.open_texts) then
    if st.last_line_numbers_text != "" then
      win.set_window_text(st.line_numbers, "")
      st.last_line_numbers_text = ""
      st.last_line_numbers_count = 0
    end if
    return st
  end if
  count = win.edit_line_count(st.editor)
  if typeof(count) != "int" or count <= 0 then count = 1 end if
  if count != st.last_line_numbers_count or first != st.last_first_visible_line or st.last_line_numbers_text == "" then
    nums = _debug_line_numbers_text(st, first, count)
    win.set_window_text(st.line_numbers, nums)
    win.edit_set_background(st.line_numbers, theme.gutter_bg(st))
    win.rich_set_all_color(st.line_numbers, theme.muted_fg(st))
    win.edit_setsel(st.line_numbers, 0, 0)
    win.edit_set_modified(st.line_numbers, false)
    st.last_line_numbers_text = nums
    st.last_line_numbers_count = count
  end if
  offset = win.edit_line_offset(st.editor, first)
  if win.edit_get_scroll_pos(st.line_numbers)[1] != offset then win.edit_set_scroll_pos(st.line_numbers, 0, offset) end if
  return st
end function

/// Return the caret status text.
/// @param st st value consumed by this operation.
function _caret_status_text(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_texts) then return "Line 1, Column 1" end if
  sel = win.edit_getsel(st.editor)
  pos = sel[0]
  display_line = win.edit_line_from_char(st.editor, pos)
  line_start = win.edit_line_index(st.editor, display_line)
  if line_start < 0 then line_start = 0 end if
  col = pos - line_start + 1
  if col < 1 then col = 1 end if
  source_line = display_line
  return "Line " + (source_line + 1) + ", Column " + col
end function

/// Return a key that invalidates the active-file live diagnostics cache.
/// @param st st value consumed by this operation.
function _live_diagnostics_key(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_files) then return "" end if
  text = ""
  if st.active_tab < len(st.open_texts) then text = st.open_texts[st.active_tab] end if
  dirty = "clean"
  if _active_dirty(st) then dirty = "dirty" end if
  return st.open_files[st.active_tab] + "|" + dirty + "|" + len(text) + "|" + text
end function

/// Count lightweight diagnostics for the active file.
/// @param st st value consumed by this operation.
function _active_live_diagnostics_text(st)
  if st.active_tab < 0 or st.active_tab >= len(st.open_files) then return "" end if
  if _active_is_markdown(st) then return "" end if

  current = st.open_files[st.active_tab]
  error_count = 0
  warning_count = 0
  info_count = 0

  if fs.exists(current) == false then
    error_count = error_count + 1
  else
    text = st.open_texts[st.active_tab]
    if typeof(text) != "string" then
      error_count = error_count + 1
    else
      refs = lang_index._scan_imports(st.project.root, current, sdk.source_paths(st.project), text)
      seen_aliases = []
      if typeof(refs) == "array" and len(refs) > 0 then
        for i = 0 to len(refs) - 1
          item = refs[i]
          if typeof(item) != "struct" then continue end if
          if item.resolved == false then warning_count = warning_count + 1 end if
          if typeof(item.alias) == "string" and item.alias != "" then
            alias_key = s.toLowerAscii(item.alias)
            duplicate = false
            if len(seen_aliases) > 0 then
              for ai = 0 to len(seen_aliases) - 1
                if seen_aliases[ai] == alias_key then duplicate = true end if
              end for
            end if
            if duplicate then
              warning_count = warning_count + 1
            else
              seen_aliases = seen_aliases + [alias_key]
            end if
          end if
        end for
      end if

      lines = s.split(s.replaceAll(text, "\r\n", "\n"), "\n")
      if typeof(lines) == "array" and len(lines) > 0 then
        for li = 0 to len(lines) - 1
          lower_line = s.toLowerAscii(lines[li])
          if s.indexOf(lower_line, "todo", 0) >= 0 or s.indexOf(lower_line, "fixme", 0) >= 0 then info_count = info_count + 1 end if
        end for
      end if
    end if
  end if

  if error_count <= 0 and warning_count <= 0 and info_count <= 0 then return "Live: active file clean" end if
  return "Live: " + error_count + " errors, " + warning_count + " warnings, " + info_count + " info"
end function

/// Refresh cached active-file live diagnostics after editor idle.
/// @param st st value consumed by this operation.
/// @param now now value consumed by this operation.
function _update_live_diagnostics(st, now)
  if now - st.last_edit_ms < LIVE_DIAGNOSTICS_IDLE_MS or now - st.last_live_diagnostics_ms < 500 then return st end if
  st.last_live_diagnostics_ms = now
  key = _live_diagnostics_key(st)
  if key == "" then
    st.live_diagnostics_text = ""
    st.live_diagnostics_key = ""
    return st
  end if
  if key == st.live_diagnostics_key then return st end if
  st.live_diagnostics_text = _active_live_diagnostics_text(st)
  st.live_diagnostics_key = key
  return st
end function

/// Update editor aux.
/// @param st st value consumed by this operation.
function _update_editor_aux(st)
  global _workspace
  now = win.ticks_ms()
  first = win.edit_first_visible_line(st.editor)
  workspace.updateMap(st, first)
  first_changed = first != st.last_first_visible_line
  editor_modified = win.edit_is_modified(st.editor)
  st = _sync_line_numbers(st, first)
  if first_changed then
    st.last_first_visible_line = first
    st.last_scroll_ms = now
  end if
  if not editor_modified and (st.highlight_pending or (first_changed and not _active_is_markdown(st))) then
    st = _apply_syntax_highlight(st)
    gestures.decorate(st)
  end if
  if not editor_modified and now - st.last_scroll_ms > 160 then st = _update_live_diagnostics(st, now) end if
  live_hint = hints_ui.update(st, now, editor_modified)
  if live_hint[2] then st = _hide_autocomplete(st) end if
  if typeof(live_hint[1]) == "struct" then st = _show_autocomplete_popup(st, live_hint[1].items, live_hint[1].prefix, true) end if
  status = _caret_status_text(st) + gestures.status()
  global _buildStart
  if st.build_running and _compiling(st.build_mode) then status = "Building  " + ((now-_buildStart) div 1000) + " s  |  Build Output  |  " + status end if
  if st.debug_paused and st.build_running and st.build_mode == "debug" then
    status = "Paused at " + _basename(st.debug_file) + ":" + st.debug_line + " | Shift+F9 Inspect   F10 Into   F11 Over   Ctrl+F5 Continue | " + status
  end if
  if _workspace is void == false then
    if _workspace.changed.has(st.current_file) then status = "Changed on disk - File > Reload from Disk | " + status end if
    if _workspace.warning != "" then status = _workspace.warning + " | " + status end if
  end if
  if live_hint[0] != "" then
    status = status + " | " + live_hint[0]
  else if st.live_diagnostics_text != "" then
    status = status + " | " + st.live_diagnostics_text
  end if
  if status != st.last_status_text then
    win.set_window_text(st.status, "   " + status)
    st.last_status_text = status
  end if
  return st
end function

/// Return the tab at the requested location.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _tab_at(st, mx, my)
  if typeof(st.open_files) != "array" or len(st.open_files) <= 0 then return -1 end if
  if mx < st.chrome.left or my < st.chrome.top or my >= st.chrome.top + workspace.TABS + 6 then return -1 end if
  idx = win.tab_hit_test(st.tabbar, mx - st.chrome.left, my - st.chrome.top)
  if typeof(idx) != "int" then return -1 end if
  if idx < 0 or idx >= len(st.open_files) then return -1 end if
  return idx
end function

/// Return the popup command.
/// @param st st value consumed by this operation.
/// @param menu menu value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _popup_command(st, menu, mx, my)
  cmd = win.track_popup(st.hwnd, menu, mx, my)
  win.destroy_menu(menu)
  st.last_context_ms = win.ticks_ms()
  if cmd == 0 then return st end if
  st = _perform_command(st, cmd)
  st.last_context_ms = win.ticks_ms()
  return st
end function

/// Return the popup existing command.
/// @param st st value consumed by this operation.
/// @param menu menu value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _popup_existing_command(st, menu, mx, my)
  cmd = win.track_popup(st.hwnd, menu, mx, my)
  st.last_context_ms = win.ticks_ms()
  if cmd == 0 then return st end if
  st = _perform_command(st, cmd)
  st.last_context_ms = win.ticks_ms()
  return st
end function

/// Open a native command popup from the MiniGui menu bar.
/// @param st Current IDE state.
/// @param idx Selected menu index.
function _show_top_menu(st, idx)
  menus = [st.file_menu, st.edit_menu, st.nav_menu, st.chrome.refactor, st.chrome.debugPopup, st.chrome.git, st.config_menu, st.help_menu]
  pos = desktop.menuAnchor(st.chrome.menu,idx)
  return _popup_existing_command(st, menus[idx], pos[0], pos[1])
end function

/// Show tab context.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _show_tab_context(st, mx, my)
  idx = _tab_at(st, mx, my)
  if idx < 0 then idx = st.active_tab end if
  if idx >= 0 and idx < len(st.open_files) and idx != st.active_tab then
    st = _sync_active_tab(st)
    st = _activate_tab(st, idx)
  end if
  st.context_tab = idx
  menu = win.create_popup_menu()
  win.menu_item(menu, win.MF_STRING, ID_CTX_TAB_CLOSE, "Close Tab")
  win.menu_item(menu, win.MF_STRING, ID_CTX_TAB_CLOSE_OTHERS, "Close Other Tabs")
  win.menu_item(menu, win.MF_STRING, ID_CTX_TAB_CLOSE_ALL, "Close All Tabs")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(menu, win.MF_STRING, ID_FILE_SAVE, "Save")
  return _popup_command(st, menu, mx, my)
end function

/// Select tree item at.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _select_tree_item_at(st, mx, my)
  if not workspace.inTree(st, mx, my) then return st end if
  item = win.tree_hit_test(st.tree, mx - st.chrome.treeX, my - st.chrome.top)
  if item == 0 then return st end if
  idx = _tree_handle_index(st, item)
  if idx < 0 then return st end if
  st.current_sel = idx
  win.tree_select(st.tree, item)
  return st
end function

/// Show tree context.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _show_tree_context(st, mx, my)
  st = _select_tree_item_at(st, mx, my)
  menu = win.create_popup_menu()
  win.menu_item(menu, win.MF_STRING, ID_CTX_TREE_OPEN, "Open")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(menu, win.MF_STRING, ID_CTX_TREE_NEW_FILE, "New Classic File (.ml)")
  win.menu_item(menu, win.MF_STRING, ID_NEW_MODERN_FILE, "New Modern File (.ml2)")
  win.menu_item(menu, win.MF_STRING, ID_NEW_MODERN_TEST, "New Modern Test (.ml2)")
  win.menu_item(menu, win.MF_STRING, ID_CTX_TREE_NEW_TEST, "New Test File")
  win.menu_item(menu, win.MF_STRING, ID_CTX_TREE_NEW_FOLDER, "New Folder")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  caption = "Rename"
  if _selected_tree_index(st) == 0 then caption = "Rename Project Root..." end if
  win.menu_item(menu, win.MF_STRING, ID_CTX_TREE_RENAME, caption)
  win.menu_item(menu, win.MF_STRING, ID_CTX_TREE_DELETE, "Delete")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(menu, win.MF_STRING, ID_CTX_TREE_COPY, "Copy")
  win.menu_item(menu, win.MF_STRING, ID_CTX_TREE_PASTE, "Paste")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(menu, win.MF_STRING, ID_FILE_RELOAD, "Refresh")
  return _popup_command(st, menu, mx, my)
end function

/// Show editor context.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _show_editor_context(st, mx, my)
  menu = win.create_popup_menu()
  win.menu_item(menu, win.MF_STRING, ID_EDIT_UNDO, "Undo")
  win.menu_item(menu, win.MF_STRING, ID_EDIT_REDO, "Redo")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(menu, win.MF_STRING, ID_EDIT_CUT, "Cut")
  win.menu_item(menu, win.MF_STRING, ID_EDIT_COPY, "Copy")
  win.menu_item(menu, win.MF_STRING, ID_EDIT_PASTE, "Paste")
  win.menu_item(menu, win.MF_STRING, ID_CTX_EDITOR_SELECT_ALL, "Select All")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(menu, win.MF_STRING, ID_EDIT_FIND, "Find...")
  win.menu_item(menu, win.MF_STRING, ID_EDIT_FIND_NEXT, "Find Next")
  win.menu_item(menu, win.MF_STRING, ID_NAV_GOTO_DEFINITION, "Go to Definition")
  win.menu_item(menu, win.MF_STRING, ID_EDIT_RENAME_SYMBOL, "Rename Symbol...")
  win.menu_item(menu, win.MF_STRING, ID_EXTRACT_VARIABLE, "Extract Variable...\tCtrl+Shift+E")
  win.menu_item(menu, win.MF_STRING, ID_EXTRACT_FUNCTION, "Extract Function...\tCtrl+Shift+T")
  win.menu_item(menu, win.MF_STRING, ID_ORGANIZE_IMPORTS, "Organize Imports...\tCtrl+Shift+I")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(menu, win.MF_STRING, ID_FILE_TEST_CURRENT, "Run Current Test File")
  win.menu_item(menu, win.MF_STRING, ID_FILE_TEST_RELATED, "Run Related Test File")
  win.menu_item(menu, win.MF_SEPARATOR, 0, "")
  win.menu_item(menu, win.MF_STRING, ID_FILE_SAVE, "Save")
  win.menu_item(menu, win.MF_STRING, ID_FILE_BUILD, "Build")
  return _popup_command(st, menu, mx, my)
end function

/// Show log context.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _show_log_context(st, mx, my)
  menu = win.create_popup_menu()
  win.menu_item(menu, win.MF_STRING, ID_CTX_LOG_COPY, "Copy")
  win.menu_item(menu, win.MF_STRING, ID_CTX_LOG_SELECT_ALL, "Select All")
  if st.panel.active == 0 then
    win.menu_item(menu, win.MF_SEPARATOR, 0, "")
    win.menu_item(menu, win.MF_STRING, ID_CTX_LOG_CLEAR, "Clear")
  end if
  return _popup_command(st, menu, mx, my)
end function

/// Handle context menu at the force.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
/// @param force force value consumed by this operation.
function _handle_context_menu_at_force(st, mx, my, force)
  now = win.ticks_ms()
  if force then
    if now - st.last_context_ms < CONTEXT_FORCE_DUP_MS then return st end if
  else
    if now - st.last_context_ms < CONTEXT_SUPPRESS_MS then return st end if
  end if
  st.last_context_ms = now
  if mx < 0 or my < 0 then return st end if

  log_y = st.last_h - st.chrome.bottom
  if my >= st.chrome.outputY and my < st.chrome.outputY + st.chrome.outputHeight then return _show_log_context(st, mx, my) end if
  if workspace.inTree(st, mx, my) then return _show_tree_context(st, mx, my) end if
  if mx >= st.chrome.left and my >= st.chrome.top and my < st.chrome.top + workspace.TABS + 6 then return _show_tab_context(st, mx, my) end if
  if mx >= st.chrome.left and my >= st.chrome.top + workspace.TABS and my < log_y then
    return _show_editor_context(st, mx, my)
  end if
  return st
end function

/// Handle context menu at.
/// @param st st value consumed by this operation.
/// @param mx mx value consumed by this operation.
/// @param my my value consumed by this operation.
function _handle_context_menu_at(st, mx, my)
  return _handle_context_menu_at_force(st, mx, my, false)
end function

/// Handle context menu.
/// @param st st value consumed by this operation.
function _handle_context_menu(st)
  pos = win.mouse_client(st.hwnd)
  return _handle_context_menu_at(st, pos[0], pos[1])
end function

/// Request application shutdown after checking unsaved tabs.
/// @param st st value consumed by this operation.
function _request_exit(st)
  confirm = _confirm_close(st)
  st = confirm[0]
  if confirm[1] == false then return st end if
  st.running = false
  return st
end function

/// Return the Git file selected in Changes, or the active source file.
/// @param st Current IDE state.
function _git_selected_file(st)
  if st.result_mode == "git-status" then
    selected = win.listbox_getsel(st.result_list)
    if selected >= 0 and selected < len(st.result_files) then return st.result_files[selected] end if
  end if
  if typeof(st.current_file) == "string" and _is_virtual_doc_path(st.current_file) == false then return st.current_file end if
  return ""
end function

/// Show staged, working, and untracked paths from the native MiniLang engine.
/// @param st Current IDE state.
function _git_show_status(st)
  repo = try(git_repository.open(st.project.root))
  if typeof(repo) == "error" then return _set_log(st, "Git: " + repo.message) end if
  head = try(git_repository.head(repo))
  if typeof(head) == "error" then return _set_log(st, "Git: " + head.message) end if
  changes = try(git_status.changes(repo))
  if typeof(changes) == "error" then return _set_log(st, "Git: " + changes.message) end if
  rows = []
  files = []
  lines = []
  cols = []
  if len(changes) > 0 then
    for i = 0 to len(changes) - 1
      item = changes[i]
      label = item.staged + item.working
      if item.staged == "" then label = " " + item.working end if
      if item.working == "" then label = item.staged + " " end if
      if item.untracked then label = "??" end if
      rows = rows + [label + "  " + item.path]
      files = files + [project_model.path_join(repo.root, s.replaceAll(item.path, "/", "\\"))]
      lines = lines + [1]
      cols = cols + [1]
    end for
  else
    rows = ["Working tree clean"]
    files = [""]
    lines = [0]
    cols = [0]
  end if
  return _show_result_panel(st, "git-status", "Git Changes: " + head[0], rows, files, lines, cols)
end function

/// Keep review operations separate from staging and from branch changes.
/// @param st Current IDE state.
/// @param id Selected Git command ID.
function _git_workbench(st, id)
  st = _sync_active_tab(st)
  file = _git_selected_file(st)
  if id == ID_GIT_FETCH or id == ID_GIT_PUSH or id == ID_GIT_FORCE then
    if st.build_running then return _set_log(st, "Wait for the current job to finish.") end if
    action = "fetch"
    question = "Fetch the current branch from origin? Local files will stay unchanged."
    if id == ID_GIT_PUSH then
      action = "push"
      question = "Publish local commits to origin? Unsaved or uncommitted changes stay local."
    end if
    if id == ID_GIT_FORCE then
      action = "force"
      question = "Replace the remote branch history? Commits missing from your local branch will be removed from the remote branch."
    end if
    target = workbench.query(st,["destination",action])
    if not target[0] then return _set_log(st,target[1]) end if
    if id == ID_GIT_FORCE then
      options = [["Cancel and keep the remote history","cancel"],["Replace the branch only if the remote commit is unchanged","replace"]]
      if choices.pick(st,"Force push with lease",options,"Review") != "replace" then return st end if
    end if
    if not choices.confirm(st.hwnd,"Git " + action,question + "\n\n" + target[1]) then return st end if
    name = "miniide_git"
#if TARGET_OS == "windows"
    name = name + ".exe"
#endif
    tool = project_model.path_join(project_model.dirname(process.executablePath()),name)
    args = build_service._q(st.project.root) + " " + action + " " + b64.toBase64(bytes(target[1]))
    return _start_integration_job(st,"git-" + action,tool,args)
  end if
  if id == ID_GIT_REBASE or id == ID_GIT_MERGE then
    if st.build_running then return _set_log(st, "Stop the active job before integrating branches.") end if
    guard = _guard_no_dirty(st, "integrating branches")
    st = guard[0]
    if not guard[1] then return st end if
    action = "merge"
    if id == ID_GIT_REBASE then action = "rebase" end if
    result = workbench.integrate(st,action)
    if result[0] then st = _reload_project(st) end if
    return _set_log(st,result[1])
  end if
  if id == ID_GIT_BRANCHES then
    if st.build_running then return _set_log(st, "Stop the active job before changing branches.") end if
    guard = _guard_no_dirty(st, "changing branches")
    st = guard[0]
    if not guard[1] then return st end if
    result = workbench.branches(st)
    if not result[0] then return _set_log(st, result[1]) end if
    if result[1] == "switch" then st = _reload_project(st) end if
    return _set_log(st, "Git " + result[1] + " completed: " + result[2] + " " + result[3])
  end if
  if id == ID_GIT_RESOLVED then
    index = st.active_tab
    if index < 0 or st.open_dirty[index] then return _set_log(st, "Open and save the resolved file first.") end if
    if not choices.confirm(st.hwnd, "Mark resolved", "Stage the saved resolution of " + _basename(st.current_file) + "?") then return st end if
    reply = workbench.query(st, ["resolve", st.current_file, st.open_texts[index]])
    return _set_log(st, reply[1])
  end if
  mode = "working"
  if id == ID_GIT_STAGED_VIEW then mode = "staged" end if
  if id == ID_GIT_BROWSER then mode = "commit" end if
  if id == ID_GIT_CONFLICTS then mode = "conflict" end if
  answer = workbench.compare(st, mode, file)
  if not answer[0] then return _set_log(st, answer[1]) end if
  patch = answer[1]
  if _is_generated_editor_path(patch[0]) or project_model.has_ext(patch[0], ".mlproj") then return _set_log(st, "This view is read-only.") end if
  return _stage_edits(st, [patch], "Applied Git comparison. For conflicts, save and use Git > Mark Resolved.", false)
end function

/// Open a read-only virtual tab with a native Git line diff.
/// @param st Current IDE state.
/// @param staged Whether to compare HEAD against the index.
function _git_show_diff(st, staged)
  file = _git_selected_file(st)
  if file == "" then return _set_log(st, "Select a Git change or open a project file first.") end if
  repo = try(git_repository.open(st.project.root))
  if typeof(repo) == "error" then return _set_log(st, "Git: " + repo.message) end if
  path = git_index.relativePath(repo, file)
  if path == "" then return _set_log(st, "This file is outside the Git worktree.") end if
  if staged == false then
    saved = _save_all_open(st)
    st = saved[0]
    if saved[1] == false then return _set_log(st, saved[2]) end if
  end if
  output = ""
  if staged then output = try(git_diff.staged(repo, path)) else output = try(git_diff.working(repo, path)) end if
  if typeof(output) == "error" then return _set_log(st, "Git diff: " + output.message) end if
  kind = "Working"
  if staged then kind = "Staged" end if
  return _open_virtual_tab(st, "miniide://Git " + kind + " Diff - " + path + ".diff", output)
end function

/// Stage a selected file or its removal from the worktree.
/// @param st Current IDE state.
function _git_stage_selected(st)
  file = _git_selected_file(st)
  if file == "" then return _set_log(st, "Select a Git change or open a project file first.") end if
  saved = _save_all_open(st)
  st = saved[0]
  if saved[1] == false then return _set_log(st, saved[2]) end if
  repo = try(git_repository.open(st.project.root))
  if typeof(repo) == "error" then return _set_log(st, "Git: " + repo.message) end if
  path = git_index.relativePath(repo, file)
  if path == "" then return _set_log(st, "This file is outside the Git worktree.") end if
  result = void
  if fs.isFile(file) then result = try(git_index.stage(repo, file)) else result = try(git_commit.stageDeletion(repo, path)) end if
  if typeof(result) == "error" then return _set_log(st, "Git stage: " + result.message) end if
  return _git_show_status(st)
end function

/// Restore the selected path in the index from HEAD.
/// @param st Current IDE state.
function _git_unstage_selected(st)
  file = _git_selected_file(st)
  if file == "" then return _set_log(st, "Select a Git change first.") end if
  repo = try(git_repository.open(st.project.root))
  if typeof(repo) == "error" then return _set_log(st, "Git: " + repo.message) end if
  path = git_index.relativePath(repo, file)
  if path == "" then return _set_log(st, "This file is outside the Git worktree.") end if
  result = try(git_commit.unstage(repo, path))
  if typeof(result) == "error" then return _set_log(st, "Git unstage: " + result.message) end if
  return _git_show_status(st)
end function

/// Display the first-parent local commit history.
/// @param st Current IDE state.
function _git_show_history(st)
  repo = try(git_repository.open(st.project.root))
  if typeof(repo) == "error" then return _set_log(st, "Git: " + repo.message) end if
  commits = try(git_history.recent(repo, 80))
  if typeof(commits) == "error" then return _set_log(st, "Git history: " + commits.message) end if
  rows = []
  files = []
  lines = []
  cols = []
  if len(commits) > 0 then
    for i = 0 to len(commits) - 1
      item = commits[i]
      rows = rows + [s.substr(item.oid, 0, 10) + "  " + item.subject + "  " + item.author]
      files = files + [""]
      lines = lines + [0]
      cols = cols + [0]
    end for
  else
    rows = ["No commits yet"]
    files = [""]
    lines = [0]
    cols = [0]
  end if
  return _show_result_panel(st, "git-history", "Git Commit History", rows, files, lines, cols)
end function

/// Prompt for a commit subject and write exactly the staged index.
/// @param st Current IDE state.
function _git_commit_dialog(st)
  repo = try(git_repository.open(st.project.root))
  if typeof(repo) == "error" then return _set_log(st, "Git: " + repo.message) end if
  dlg = desktop.dialog("Git Commit", 520, 195)
  if dlg is void then return st end if
  _settings_label(dlg, st.font_ui, "Commit staged changes", 20, 20, 460, 24)
  edit = _settings_edit_id(dlg, st.font_ui, "", 20, 52, 460, 28, ID_GIT_MESSAGE_EDIT)
  ok_btn = _settings_button(dlg, st.font_ui, "Commit", 278, 100, 92, 32, ID_GIT_MESSAGE_OK)
  cancel_btn = _settings_button(dlg, st.font_ui, "Cancel", 388, 100, 92, 32, ID_GIT_MESSAGE_CANCEL)
  desktop.show(dlg)
  win.focus_control(edit)
  accepted = false
  message = ""
  done = false
  while done == false and win.is_alive(dlg)
    msg = bytes(48, 0)
    while win.next_event(msg)
      code = win.msg_message(msg)
      hwnd = win.msg_hwnd(msg)
      handled = false
      if code == win.WM_QUIT then
        st.running = false
        done = true
        handled = true
      else if code == win.WM_CLOSE and hwnd == dlg then
        done = true
        handled = true
      else if code == win.WM_KEYDOWN then
        key = win.msg_wparam_u32(msg)
        if key == win.VK_ESCAPE then done = true; handled = true end if
        if key == win.VK_RETURN then message = s.trim(win.get_control_text(edit)); accepted = true; done = true; handled = true end if
      else if code == win.WM_COMMAND and hwnd == dlg then
        cid = win.msg_command_id(msg)
        if cid == ID_GIT_MESSAGE_OK then message = s.trim(win.get_control_text(edit)); accepted = true; done = true; handled = true end if
        if cid == ID_GIT_MESSAGE_CANCEL then done = true; handled = true end if
      end if
      if handled == false then win.dispatch_event(msg) end if
      if done then break end if
    end while
    if done == false then win.sleep_ms(15) end if
  end while
  desktop.finishDialog(dlg)
  if accepted == false then return st end if
  if message == "" then return _set_log(st, "Git commit message is empty.") end if
  result = try(git_commit.create(repo, message))
  if typeof(result) == "error" then return _set_log(st, "Git commit: " + result.message) end if
  st = _git_show_status(st)
  win.set_window_text(st.panel_title, "Committed " + s.substr(result, 0, 10) + " - Git Changes")
  return st
end function

/// Dispatch a menu, toolbar, or context-menu command.
/// @param st st value consumed by this operation.
/// @param id Stable identifier of the affected item.
function _perform_command(st, id)
  global _workspace
  if id == ID_PANEL_BUILD then return _panel_activate(st,7) end if
  if id == terminal.PANEL then return _panel_activate(st, 6) end if
  if id == terminal.SEND then terminal.submit(st); return st end if
  if id == terminal.STOP then terminal.reset(st); return st end if
  if id == ID_KEYS then
    prefs.shortcuts(st, _command_palette_ids(), commands.labels())
    return st
  end if
  if id == ID_LAYOUT or id == ID_MINIMAP then
    if id == ID_LAYOUT then prefs.configure(st) else prefs.toggleMap(st) end if
    st.last_w = -1
    return _layout(st)
  end if
  if id >= gestures.REPLACE and id <= gestures.PROJECT_FIND then return _editor_command(st, id) end if
  // Keep validation near the top so callers can treat invalid input as a no-op.
  if id == ID_PANEL_ASSISTANT then return _show_assistant_panel(st) end if
  if id >= ID_PANEL_CONSOLE and id < ID_PANEL_ASSISTANT then return _panel_activate(st, id - ID_PANEL_CONSOLE) end if
  if id != 0 then st = _record_event(st, "INFO", "command", "id=" + id) end if
  if id == ID_FILE_OPEN_PROJECT then return _open_project_dialog(st) end if
  if id == ID_FILE_QUICK_OPEN then return _open_quick_open_window(st) end if
  if id == ID_FILE_RECENT_FILES then return _show_recent_files(st) end if
  if id == ID_FILE_NEW_PROJECT then return _new_standard_project(st) end if
  if id == ID_DESIGNER then return _open_designer(st) end if
  if id == ID_NEW_FORM then return _design_form(st, "") end if
  if id == ID_RELOAD_DISK then return _restore_version(st, false) end if
  if id == ID_RESTORE_PREVIOUS then return _restore_version(st, true) end if
  if id == ID_FILE_SAVE then return _save_current(st) end if
  if id == ID_FILE_SAVE_ALL then return _save_all(st) end if
  if id == ID_FILE_CLEAN then return _clean_project(st) end if
  if id == ID_FILE_BUILD then return _build_project(st) end if
  if id == ID_FILE_REBUILD then return _rebuild_project(st) end if
  if id == ID_FILE_RUN then return _run_project(st) end if
  if id == ID_FILE_STOP then return _stop_build_job(st) end if
  if id == ID_FILE_TEST then return _run_tests(st) end if
  if id == ID_FILE_TEST_CURRENT then return _run_current_test_file(st) end if
  if id == ID_FILE_TEST_RELATED then return _run_related_test_file(st) end if
  if id == ID_FILE_TEST_SELECTED then return _run_selected_test_case(st) end if
  if id == ID_FILE_TEST_RERUN_FAILED then return _rerun_failed_test_case(st) end if
  if id == ID_GIT_STATUS then return _git_show_status(st) end if
  if id == ID_GIT_DIFF_WORKING then return _git_show_diff(st, false) end if
  if id == ID_GIT_DIFF_STAGED then return _git_show_diff(st, true) end if
  if id == ID_GIT_STAGE then return _git_stage_selected(st) end if
  if id == ID_GIT_UNSTAGE then return _git_unstage_selected(st) end if
  if id == ID_GIT_COMMIT then return _git_commit_dialog(st) end if
  if (id >= ID_GIT_VISUAL and id <= ID_GIT_REBASE) or id == ID_GIT_FORCE then return _git_workbench(st, id) end if
  if id == ID_GIT_HISTORY then return _git_show_history(st) end if
  if id == ID_DEBUG_START then return _debug_start(st) end if
  if id == ID_DEBUG_NATIVE then return _debug_start(st, true) end if
  if id == ID_DEBUG_NATIVE_LOCALS then return _debug_start(st, true, false, true) end if
  if id == ID_DEBUG_TOGGLE_BREAKPOINT then return _debug_toggle_breakpoint(st) end if
  if id == ID_DEBUG_CONTINUE then return _debug_resume(st, "continue") end if
  if id == ID_DEBUG_STEP then return _debug_resume(st, "step") end if
  if id == ID_DEBUG_OVER then return _debug_resume(st, "over") end if
  if id == ID_DEBUG_OUT then return _debug_resume(st, "out") end if
  if id == ID_DEBUG_INSPECT then return _debug_inspect(st) end if
  if id == ID_DEBUG_CONDITION then return _debug_condition(st) end if
  if id == ID_DEBUG_STACK then return _debug_show_stack(st) end if
  if id == ID_DEBUG_VARIABLES then return _debug_show_variables(st) end if
  if id == ID_DEBUG_BREAKPOINTS then return _debug_show_breakpoints(st) end if
  if id == ID_PIXELS_VALIDATE then return _run_pixels_command(st, "validate") end if
  if id == ID_PIXELS_PACK then return _run_pixels_command(st, "pack") end if
  if id == ID_PIXELS_BUILD then return _run_pixels_command(st, "build") end if
  if id == ID_PIXELS_RUN then return _run_pixels_command(st, "run") end if
  if id == ID_PIXELS_CATALOG then return _generate_pixels_catalog(st, false) end if
  if id == ID_PIXELS_PREVIEW then return _generate_pixels_catalog(st, true) end if
  if id == ID_FILE_RELOAD then return _reload_project(st) end if
  if id == ID_FILE_CLOSE_TAB then return _close_current_tab(st) end if
  if id == ID_EDIT_UNDO then return _edit_undo(st) end if
  if id == ID_EDIT_REDO then return _edit_redo(st) end if
  if id == ID_EDIT_CUT then return _edit_cut(st) end if
  if id == ID_EDIT_COPY then return _edit_copy(st) end if
  if id == ID_EDIT_PASTE then return _edit_paste(st) end if
  if id == ID_EDIT_FIND then return _open_find_window(st) end if
  if id == ID_EDIT_FIND_NEXT then return _find_next(st) end if
  if id == ID_EDIT_SELECT_ALL then return _edit_select_all(st) end if
  if id == ID_COMMAND_PALETTE then return _open_command_palette(st) end if
  if id == ID_EDIT_RENAME_SYMBOL then return _refactor(st, "rename") end if
  if id == ID_EXTRACT_VARIABLE then return _refactor(st, "variable") end if
  if id == ID_EXTRACT_FUNCTION then return _refactor(st, "function") end if
  if id == ID_ORGANIZE_IMPORTS then return _refactor(st, "imports") end if
  if id == hints.QUICK_FIX then return _inline_action(st, true) end if
  if id == hints.PROBLEMS then return _inline_action(st, false) end if
  if id == ID_EDIT_COMPLETE then return _autocomplete(st) end if
  if id == ID_EDIT_FORMAT then return _format_current(st) end if
  if id == ID_NAV_BACK then return _navigate_back(st) end if
  if id == ID_NAV_FORWARD then return _navigate_forward(st) end if
  if id == ID_NAV_TOGGLE_BOOKMARK then return _toggle_bookmark(st) end if
  if id == ID_NAV_BOOKMARKS then return _show_bookmarks(st) end if
  if id == ID_NAV_NEXT_BOOKMARK then return _goto_bookmark(st, 1) end if
  if id == ID_NAV_PREV_BOOKMARK then return _goto_bookmark(st, -1) end if
  if id == ID_NAV_REVEAL_ACTIVE_FILE then return _reveal_active_file(st) end if
  if id == ID_NAV_OUTLINE then return _show_outline(st) end if
  if id == ID_NAV_FILE_STRUCTURE then return _open_file_structure_window(st) end if
  if id == ID_NAV_VARIABLES then return _show_variables(st) end if
  if id == ID_NAV_WORKSPACE_HEALTH then return _show_workspace_health(st) end if
  if id == ID_NAV_TODOS then return _show_todos(st) end if
  if id == ID_NAV_TEST_EXPLORER then return _show_test_explorer(st) end if
  if id == ID_NAV_RELATED_TESTS then return _show_related_tests(st) end if
  if id == ID_NAV_IMPORT_GRAPH then return _show_import_graph(st) end if
  if id == ID_NAV_CALL_HIERARCHY then return _show_call_hierarchy(st) end if
  if id == ID_NAV_SYMBOL_INFO then return _show_symbol_info(st) end if
  if id == ID_NAV_CODE_INSPECTIONS then return _show_code_inspections(st) end if
  if id == ID_NAV_PROJECT_INDEX then return _show_project_index(st) end if
  if id == ID_NAV_PROJECT_SYMBOLS then return _show_project_symbols(st) end if
  if id == ID_NAV_GOTO_SYMBOL then return _open_goto_symbol_window(st) end if
  if id == ID_NAV_GOTO_LINE then return _open_goto_line_window(st) end if
  if id == ID_NAV_GOTO_DEFINITION then return _goto_definition(st) end if
  if id == ID_NAV_FIND_REFERENCES then return _find_references(st) end if
  if id == ID_NAV_SEARCH_WORD then return _search_current_word(st) end if
  if id == ID_NAV_PROBLEMS then return _show_problems(st) end if
  if id == ID_ASSISTANT_PANEL then return _show_assistant_panel(st) end if
  if id == ID_ASSISTANT_CONTEXT then return _assistant_show_context(st) end if
  if id == ID_CTX_EDITOR_SELECT_ALL then return _edit_select_all(st) end if
  if id == ID_CTX_TAB_CLOSE then return _close_tab(st, st.context_tab) end if
  if id == ID_CTX_TAB_CLOSE_OTHERS then return _close_other_tabs(st) end if
  if id == ID_CTX_TAB_CLOSE_ALL then return _close_all_tabs(st) end if
  if id == ID_CTX_TREE_OPEN then return _open_selected_tree_file(st) end if
  if id == ID_NEW_MODERN_FILE then return _new_tree_file(st, ".ml2") end if
  if id == ID_NEW_MODERN_TEST then return _new_tree_test_file(st, ".ml2") end if
  if id == ID_CTX_TREE_NEW_FILE then return _new_tree_file(st) end if
  if id == ID_CTX_TREE_NEW_TEST then return _new_tree_test_file(st) end if
  if id == ID_CTX_TREE_NEW_FOLDER then return _new_tree_folder(st) end if
  if id == ID_CTX_TREE_RENAME then return _rename_tree_item(st) end if
  if id == ID_CTX_TREE_DELETE then return _delete_tree_item(st) end if
  if id == ID_CTX_TREE_COPY then return _copy_tree_item(st) end if
  if id == ID_CTX_TREE_PASTE then return _paste_tree_item(st) end if
  if id == ID_CTX_LOG_COPY then return _log_copy(st) end if
  if id == ID_CTX_LOG_SELECT_ALL then return _log_select_all(st) end if
  if id == ID_CTX_LOG_CLEAR then return _log_clear(st) end if
  if id == ID_CONFIG_COMPILE_SETTINGS then return _open_compile_settings_window(st) end if
  if id == ID_CONFIG_PROFILE_DEBUG then return _select_build_profile(st, "debug") end if
  if id == ID_CONFIG_PROFILE_RELEASE then return _select_build_profile(st, "release") end if
  if id == ID_CONFIG_THEME_DARK then return _select_theme(st, "dark") end if
  if id == ID_CONFIG_THEME_LIGHT then return _select_theme(st, "light") end if
  if id == ID_CONFIG_COMPILER_SELECT then return _select_compiler(st) end if
  if id == ID_CONFIG_COMPILER_ML then return _select_workspace_compiler(st, "ml") end if
  if id == ID_CONFIG_COMPILER_RESET then return _reset_compiler(st) end if
  if id == ID_CONFIG_RELOAD then return _reload_config(st) end if
  if id == ID_CONFIG_ASSISTANT_SETTINGS then return _open_assistant_settings_window(st) end if
  if id == ID_CONFIG_TOGGLE_KEEP_GOING then return _toggle_keep_going(st) end if
  if id == ID_CONFIG_TOGGLE_MAX_ERRORS then return _toggle_max_errors(st) end if
  if id == ID_CONFIG_TOGGLE_SUBSYSTEM then return _toggle_subsystem(st) end if
  if id == ID_CONFIG_SHOW then return _show_config(st) end if
  if id == ID_HELP_WELCOME then return _show_welcome(st) end if
  if id == ID_HELP_LANGUAGE then return _open_language_help(st) end if
  if id == ID_HELP_LANGUAGE_SEARCH then return _open_language_help_search(st) end if
  if id == ID_MINIDOC_GENERATE then return _generate_minidoc(st) end if
  if id == ID_MINIDOC_VIEW then return _view_minidoc(st) end if
  if id == ID_HELP_ABOUT then return _about(st) end if
  if id == ID_FILE_EXIT then return _request_exit(st) end if
  if id == ID_WINDOW_MINIMIZE then
    win.show_window(st.hwnd, win.SW_MINIMIZE)
    return st
  end if
  if id == ID_WINDOW_MAXIMIZE then
    win.show_window(st.hwnd, win.SW_MAXIMIZE)
    st.last_w = 0
    st.last_h = 0
    return st
  end if
  if id == ID_WINDOW_RESTORE then
    win.show_window(st.hwnd, win.SW_RESTORE)
    st.last_w = 0
    st.last_h = 0
    return st
  end if
  return st
end function

/// Handle command.
/// @param st st value consumed by this operation.
/// @param msg msg value consumed by this operation.
function _handle_command(st, msg)
  id = win.msg_command_id(msg)
  if id >= workspace.MENU_FIRST and id < workspace.MENU_FIRST + 8 then return _show_top_menu(st, id - workspace.MENU_FIRST) end if
  if id == ID_PROJECT_TREE then
    st.current_sel = _tree_handle_index(st, win.tree_get_selection(st.tree))
    return st
  end if
  if id == ID_EDITOR_TABS then return _handle_tab_selection(st) end if
  if id == ID_ASSISTANT_NEW and win.msg_command_notify(msg) == 0 then return _show_assistant_panel(_assistant_reset(st)) end if
  if id == ID_ASSISTANT_SEND and win.msg_command_notify(msg) == 0 then return _assistant_send(st) end if
  if id == ID_RESULT_LIST and st.result_mode == "problems" and win.msg_command_notify(msg) == win.LBN_SELCHANGE then
    return _open_result_selection(st)
  end if
  if id == ID_RESULT_LIST and win.msg_command_notify(msg) == win.LBN_DBLCLK then
    return _open_result_selection(st)
  end if
  if id == ID_AUTOCOMPLETE_LIST and win.msg_command_notify(msg) == win.LBN_DBLCLK then
    return _accept_autocomplete(st)
  end if
  if win.msg_command_notify(msg) != 0 then return st end if
  return _perform_command(st, id)
end function

/// Update cursor for mouse.
/// @param st st value consumed by this operation.
/// @param msg msg value consumed by this operation.
function _update_cursor_for_mouse(st, msg)
  hwnd = win.msg_hwnd(msg)
  if hwnd == st.editor and hints.supports(st.current_file) and st.active_tab >= 0 then
    position = win.edit_char_from_pos(st.editor, win.msg_lparam_x(msg), win.msg_lparam_y(msg))
    hints_ui.mouse(_word_at_pos(st.open_texts[st.active_tab], position))
  else
    hints_ui.mouse("")
  end if
  if hwnd == st.tabbar or hwnd == st.chrome.menu then
    win.set_cursor_arrow()
  else if hwnd == st.log then
    if _mouse_over_log_diagnostic(st, win.msg_lparam_x(msg), win.msg_lparam_y(msg)) then
      win.set_cursor_hand()
    else
      win.set_cursor_ibeam()
    end if
  else if hwnd == st.editor and _active_is_markdown(st) then
    if typeof(markdown.link_at_editor(st, win.msg_lparam_x(msg), win.msg_lparam_y(msg))) == "struct" then
      win.set_cursor_hand()
    else
      win.set_cursor_ibeam()
    end if
  else if hwnd == st.result_list and st.result_mode == "problems" then
    win.set_cursor_hand()
  end if
  return st
end function

#if TARGET_OS == "windows"
/// Handle set cursor.
/// @param st st value consumed by this operation.
/// @param msg msg value consumed by this operation.
function _handle_set_cursor(st, msg)
  hwnd = win.msg_hwnd(msg)
  if hwnd == st.tabbar or hwnd == st.chrome.menu then
    win.set_cursor_arrow()
    return true
  end if
  if hwnd == st.log then
    pos = win.mouse_client(st.log)
    if _mouse_over_log_diagnostic(st, pos[0], pos[1]) then
      win.set_cursor_hand()
    else
      win.set_cursor_ibeam()
    end if
    return true
  end if
  if hwnd == st.editor and _active_is_markdown(st) then
    pos = win.mouse_client(st.editor)
    if typeof(markdown.link_at_editor(st, pos[0], pos[1])) == "struct" then
      win.set_cursor_hand()
    else
      win.set_cursor_ibeam()
    end if
    return true
  end if
  if hwnd == st.result_list and st.result_mode == "problems" then
    win.set_cursor_hand()
    return true
  end if
  return false
end function

/// Handle window button.
/// @param st st value consumed by this operation.
/// @param hit hit value consumed by this operation.
function _handle_window_button(st, hit)
  if hit == win.HTCLOSE then
    return _request_exit(st)
  end if
  if hit == win.HTMINBUTTON then
    win.show_window(st.hwnd, win.SW_MINIMIZE)
    return st
  end if
  if hit == win.HTMAXBUTTON then
    if win.IsZoomed(st.hwnd) then
      win.show_window(st.hwnd, win.SW_RESTORE)
    else
      win.show_window(st.hwnd, win.SW_MAXIMIZE)
    end if
    st.last_w = 0
    st.last_h = 0
    return st
  end if
  return st
end function

/// Handle syscommand.
/// @param st st value consumed by this operation.
/// @param msg msg value consumed by this operation.
function _handle_syscommand(st, msg)
  code = win.msg_wparam_u32(msg)
  cmd = code & 0xFFF0
  if cmd == win.SC_CLOSE then
    return _request_exit(st)
  end if
  if cmd == win.SC_MINIMIZE then
    win.show_window(st.hwnd, win.SW_MINIMIZE)
    return st
  end if
  if cmd == win.SC_MAXIMIZE then
    win.show_window(st.hwnd, win.SW_MAXIMIZE)
    st.last_w = 0
    st.last_h = 0
    return st
  end if
  if cmd == win.SC_RESTORE then
    win.show_window(st.hwnd, win.SW_RESTORE)
    st.last_w = 0
    st.last_h = 0
    return st
  end if
  return st
end function

#endif

/// Handle hotkeys.
/// @param st st value consumed by this operation.
function _handle_hotkeys(st)
  ctrl = _ctrl_down()
  shift = _shift_down()
  alt = _alt_down()
  if alt and shift then return st end if
  if alt and _key_pressed(st, win.VK_LEFT) then return _navigate_back(st) end if
  if alt and _key_pressed(st, win.VK_RIGHT) then return _navigate_forward(st) end if
  if alt and _key_pressed(st, win.VK_DOWN) then return _goto_bookmark(st, 1) end if
  if alt and _key_pressed(st, win.VK_UP) then return _goto_bookmark(st, -1) end if
  if alt and _key_pressed(st, win.VK_F1) then return _reveal_active_file(st) end if
  if ctrl and shift and _key_pressed(st, win.VK_F9) then return _debug_condition(st) end if
  if shift and _key_pressed(st, win.VK_F9) then return _debug_inspect(st) end if
  if shift and _key_pressed(st, win.VK_F11) then return _debug_resume(st, "out") end if
  if _key_pressed(st, win.VK_F11) then return _debug_resume(st, "over") end if
  if _key_pressed(st, win.VK_F9) then return _debug_toggle_breakpoint(st) end if
  if _key_pressed(st, win.VK_F10) then return _debug_resume(st, "step") end if
  if ctrl and shift and _key_pressed(st, win.VK_F6) then return _debug_start(st, true) end if
  if ctrl and _key_pressed(st, win.VK_F6) then return _debug_start(st) end if
  if ctrl and _key_pressed(st, win.VK_O) then return _open_project_dialog(st) end if
  if ctrl and shift and _key_pressed(st, 77) then return _open_designer(st) end if
  if ctrl and shift and _key_pressed(st, win.VK_E) then return _refactor(st, "variable") end if
  if ctrl and shift and _key_pressed(st, win.VK_T) then return _refactor(st, "function") end if
  if ctrl and shift and _key_pressed(st, 73) then return _refactor(st, "imports") end if
  if ctrl and _key_pressed(st, win.VK_E) then return _show_recent_files(st) end if
  if ctrl and shift and _key_pressed(st, win.VK_S) then return _save_all(st) end if
  if ctrl and _key_pressed(st, win.VK_S) then return _save_current(st) end if
  if shift == false and alt == false and ctrl and _key_pressed(st, win.VK_F) then return _open_find_window(st) end if
  if ctrl and _key_pressed(st, win.VK_G) then return _open_goto_line_window(st) end if
  if ctrl and shift and _key_pressed(st, win.VK_P) then return _open_command_palette(st) end if
  if ctrl and _key_pressed(st, win.VK_P) then return _open_quick_open_window(st) end if
  if ctrl and _key_pressed(st, win.VK_T) then return _open_goto_symbol_window(st) end if
  if ctrl and _key_pressed(st, hints.PERIOD) then return _inline_action(st, true) end if
  if ctrl and _key_pressed(st, win.VK_SPACE) then
    if hints_ui.accept(st) then return _accept_autocomplete(st) end if
    return _autocomplete(st)
  end if
  if ctrl and shift and _key_pressed(st, win.VK_F7) then return _run_related_test_file(st) end if
  if ctrl and _key_pressed(st, win.VK_F7) then return _run_current_test_file(st) end if
  if ctrl and _key_pressed(st, win.VK_F2) then return _toggle_bookmark(st) end if
  if ctrl and _key_pressed(st, win.VK_F12) then return _open_file_structure_window(st) end if
  if shift and _key_pressed(st, win.VK_F2) then return _show_bookmarks(st) end if
  if _key_pressed(st, win.VK_F2) then
    if win.has_focus(st.tree) then return _rename_tree_item(st) end if
    return _refactor(st, "rename")
  end if
  if _key_pressed(st, win.VK_F3) then return _find_next(st) end if
  if _key_pressed(st, win.VK_F6) then return _run_project(st) end if
  if _key_pressed(st, win.VK_F7) then return _run_tests(st) end if
  if shift and _key_pressed(st, win.VK_F12) then return _find_references(st) end if
  if _key_pressed(st, win.VK_F12) then return _goto_definition(st) end if
  return st
end function

/// Run the Win32 message loop and dispatch MiniIDE UI events.
/// @param st st value consumed by this operation.
function _pump_messages(st)
  // Run a local message loop so the modal UI stays responsive.
  msg = bytes(48, 0)
  while win.next_event(msg)
    code = win.msg_message(msg)
    handled = false

    if gestures.multiple() then
      if code == win.WM_LBUTTONDOWN or code == win.WM_COMMAND then
        st = gestures.cancel(st)
      else if code == win.WM_KEYDOWN and gestures.shortcut(msg) == 0 then
        move_key = win.msg_wparam_u32(msg)
        if move_key == win.VK_ESCAPE or (move_key >= 33 and move_key <= 40) or move_key == win.VK_DELETE or (win.key_down(win.VK_CONTROL) and move_key != win.VK_CONTROL and move_key != win.VK_SHIFT) then st = gestures.cancel(st) end if
      end if
    end if
    if code == win.WM_QUIT then
      st.running = false
      handled = true
    else if code == win.WM_CLOSE then
      if win.msg_hwnd(msg) == st.hwnd then
        st = _request_exit(st)
        handled = true
      end if
    else if code == win.WM_DESTROY or code == win.WM_NCDESTROY then
      if win.msg_hwnd(msg) == st.hwnd then
        st.running = false
        handled = true
      end if
    else if code == win.WM_COMMAND then
      st = _handle_command(st, msg)
      handled = true
#if TARGET_OS == "windows"
    else if code == win.WM_SETCURSOR then
      handled = _handle_set_cursor(st, msg)
#endif
    else if code == win.WM_LBUTTONDBLCLK then
      if win.msg_hwnd(msg) == st.result_list then
        st = _open_result_selection(st)
        handled = true
      else if win.msg_hwnd(msg) == st.autocomplete_list then
        st = _accept_autocomplete(st)
        handled = true
      else if win.msg_hwnd(msg) == st.line_numbers then
        win.focus_control(st.editor)
        handled = true
      else if win.msg_hwnd(msg) == st.log then
        st = _open_log_diagnostic_at(st, win.msg_lparam_x(msg), win.msg_lparam_y(msg))
        handled = true
      else if win.msg_hwnd(msg) == st.tree then
        mx = win.msg_lparam_x(msg) + st.chrome.treeX
        my = win.msg_lparam_y(msg) + st.chrome.top
        st = _open_tree_file_at(st, mx, my)
        handled = true
      else
        pos = win.mouse_client(st.hwnd)
        st = _open_tree_file_at(st, pos[0], pos[1])
      end if
    else if code == win.WM_LBUTTONDOWN or code == win.WM_MOUSEMOVE or code == win.WM_RBUTTONDOWN then
      if code != win.WM_RBUTTONDOWN and workspace.dividerPointer(st,msg) then continue end if
      if code == win.WM_MOUSEMOVE then
        st = _update_cursor_for_mouse(st, msg)
      end if
      if code == win.WM_RBUTTONDOWN and win.msg_hwnd(msg) == st.tree then
        mx = win.msg_lparam_x(msg) + st.chrome.treeX
        my = win.msg_lparam_y(msg) + st.chrome.top
        st = _select_tree_item_at(st, mx, my)
        handled = true
      else if win.msg_hwnd(msg) == st.line_numbers then
        win.focus_control(st.editor)
        handled = true
      end if
    else if code == win.WM_KEYDOWN and terminal.field(win.msg_hwnd(msg)) then
      if win.msg_wparam_u32(msg) == win.VK_RETURN then
        st = _perform_command(st, terminal.SEND)
        handled = true
      end if
    else if code == win.WM_KEYDOWN and win.key_down(win.VK_CONTROL) and win.key_down(win.VK_SHIFT) and prefs.lookup(win.msg_wparam_u32(msg)) > 0 then
      bound = prefs.lookup(win.msg_wparam_u32(msg))
      for each allowed in _command_palette_ids()
        if allowed == bound then st = _perform_command(st, allowed); break end if
      end for
      handled = true
    else if code == win.WM_KEYDOWN and gestures.shortcut(msg) != 0 then
      st = _editor_command(st, gestures.shortcut(msg))
      handled = true
    else if win.msg_hwnd(msg) == st.editor and gestures.accepts(msg) and st.active_tab >= 0 and _is_generated_editor_path(st.current_file) == false then
      handled = gestures.type_key(st, void, win.msg_wparam_u32(msg))
      st = _record_edit_activity(st)
    else if code == win.WM_KEYDOWN then
      key = win.msg_wparam_u32(msg)
      ctrl = win.event_modifier(win.VK_CONTROL)
      shift = win.event_modifier(win.VK_SHIFT)
      editorKey = win.msg_hwnd(msg) == st.editor or gestures.pinned(st, true) >= 0
      if key == win.VK_ESCAPE and hints_ui.showing() then
        st = _hide_autocomplete(st)
        handled = true
      // Route the whole F5 family from the actual key event. Polling global
      // state could stop a job while Shift+F5 was pressed in another app.
      else if key == win.VK_F5 and not win.event_modifier(win.VK_MENU) then
        handled = true
#if TARGET_OS == "windows"
        if (win.msg_lparam_ptr(msg) & 0x40000000) != 0 then continue end if
#endif
        if ctrl then
          st = _debug_resume(st, "continue")
        else if shift then
          if st.build_running then st = _stop_build_job(st) end if
        else
          st = _build_project(st)
        end if
      else if key == win.VK_R and ctrl and not shift and not win.event_modifier(win.VK_MENU) then
#if TARGET_OS == "windows"
        if (win.msg_lparam_ptr(msg) & 0x40000000) != 0 then continue end if
#endif
        st = _reload_project(st)
        handled = true
      else if editorKey and ctrl and (key == win.VK_Z or key == win.VK_Y) then
        if key == win.VK_Y or shift then st = _edit_redo(st) else st = _edit_undo(st) end if
        handled = true
      else if win.msg_hwnd(msg) == st.editor and not ctrl and not shift and not win.event_modifier(win.VK_MENU) and (key == win.VK_TAB or key == win.VK_RETURN or key == win.VK_UP or key == win.VK_DOWN) and hints_ui.accept(st) and s.lastIndexOf(st.autocomplete_prefix, ".") > 0 then
        if key == win.VK_TAB or key == win.VK_RETURN then
          st = _accept_autocomplete(st)
        else
          count = len(st.autocomplete_items)
          selected = win.listbox_getsel(st.autocomplete_list)
          if key == win.VK_UP then selected = selected - 1 else selected = selected + 1 end if
          win.listbox_setsel(st.autocomplete_list, (selected + count) % count)
        end if
        handled = true
      else if editorKey and not ctrl and not win.event_modifier(win.VK_MENU) and (key == win.VK_TAB or key == win.VK_RETURN) then
        target = st.active_tab
        if win.msg_hwnd(msg) != st.editor then target = gestures.pinned(st,true) end if
        if target >= 0 and not _is_generated_editor_path(st.open_files[target]) then
          path = st.open_files[target]
          if key == win.VK_TAB then
            st = _hide_autocomplete(st)
            st = gestures.cancel(st)
            st = _sync_active_tab(st)
            st.last_undo_ms = 0
            gestures.indent(win.msg_hwnd(msg),project_model.is_modern(path),shift)
            st = _sync_active_tab(st)
            st.last_undo_ms = 0
          else if target != st.active_tab then
            gestures.enterLine(win.msg_hwnd(msg),path)
          else
#if TARGET_OS == "windows"
            handled = gestures.type_key(st,void,13)
#endif
          end if
          st = _record_edit_activity(st)
        end if
        handled = true
      else if ctrl and win.msg_hwnd(msg) == st.editor and key == win.VK_X then
        st = _edit_cut(st)
        handled = true
      else if ctrl and win.msg_hwnd(msg) == st.editor and key == win.VK_C then
        st = _edit_copy(st)
        handled = true
      else if ctrl and win.msg_hwnd(msg) == st.editor and key == win.VK_V then
        st = _edit_paste(st)
        handled = true
      else if ctrl and win.msg_hwnd(msg) == st.editor and key == win.VK_A then
        st = _edit_select_all(st)
        handled = true
      else if win.msg_hwnd(msg) == st.autocomplete_list and key == win.VK_RETURN then
        st = _accept_autocomplete(st)
        handled = true
      else if win.msg_hwnd(msg) == st.autocomplete_list and key == win.VK_ESCAPE then
        st = _hide_autocomplete(st)
        win.focus_control(st.editor)
        handled = true
      else if win.msg_hwnd(msg) == st.assistant_input and key == win.VK_RETURN then
        if not st.agent.busy then st = _assistant_send(st) end if
        handled = true
      else
        if win.msg_hwnd(msg) == st.editor and (key == win.VK_BACK or key == win.VK_DELETE) then
          st = _record_edit_activity(st)
        end if
      end if
#if TARGET_OS == "linux"
      if handled == false then st = _handle_hotkeys(st) end if
#endif
    else if code == win.WM_CHAR then
      if win.msg_hwnd(msg) == st.editor then st = _record_edit_activity(st) end if
    else if code == win.WM_LBUTTONUP then
      if win.msg_hwnd(msg) == st.chrome.overview then
        st = _goto_line_number(st, workspace.mapLine(st, win.msg_lparam_y(msg)))
        handled = true
      else if win.msg_hwnd(msg) == st.editor and _active_is_markdown(st) and typeof(markdown.link_at_editor(st, win.msg_lparam_x(msg), win.msg_lparam_y(msg))) == "struct" then
        st = _follow_markdown_link(st, win.msg_lparam_x(msg), win.msg_lparam_y(msg))
        handled = true
      else if win.msg_hwnd(msg) == st.line_numbers then
        win.focus_control(st.editor)
        handled = true
      else if win.msg_hwnd(msg) == st.log and _mouse_over_log_diagnostic(st, win.msg_lparam_x(msg), win.msg_lparam_y(msg)) then
        st = _open_log_diagnostic_at(st, win.msg_lparam_x(msg), win.msg_lparam_y(msg))
        handled = true
      else if win.msg_hwnd(msg) == st.result_list and st.result_mode == "problems" then
        st = _open_result_selection(st)
        handled = true
      end if
#if TARGET_OS == "windows"
    else if code == win.WM_MOUSEWHEEL then
      if win.msg_hwnd(msg) == st.line_numbers then
        win.SendMessageW(st.editor, win.WM_MOUSEWHEEL, win.msg_wparam_u32(msg), 0)
        handled = true
      end if
#endif
    else if code == win.WM_MBUTTONUP then
      if win.msg_hwnd(msg) == st.tabbar then
        idx = _tab_at(st, win.msg_lparam_x(msg) + st.chrome.left, win.msg_lparam_y(msg) + st.chrome.top)
        st = _close_tab(st, idx)
        handled = true
      end if
    else if code == win.WM_RBUTTONUP then
      if win.msg_hwnd(msg) == st.tree then
        mx = win.msg_lparam_x(msg) + st.chrome.treeX
        my = win.msg_lparam_y(msg) + st.chrome.top
        st = _handle_context_menu_at_force(st, mx, my, true)
      else if win.msg_hwnd(msg) == st.tabbar then
        mx = win.msg_lparam_x(msg) + st.chrome.left
        my = win.msg_lparam_y(msg) + st.chrome.top
        st = _handle_context_menu_at(st, mx, my)
      else
        st = _handle_context_menu(st)
      end if
      handled = true
    else if code == win.WM_CONTEXTMENU then
      if win.msg_hwnd(msg) == st.tree then
        pos = win.mouse_client(st.hwnd)
        st = _handle_context_menu_at_force(st, pos[0], pos[1], true)
      else if win.msg_hwnd(msg) == st.tabbar then
        pos = win.mouse_client(st.hwnd)
        st = _handle_context_menu_at(st, pos[0], pos[1])
      else
        st = _handle_context_menu(st)
      end if
      handled = true
#if TARGET_OS == "windows"
    else if code == win.WM_SYSCOMMAND then
      cmd = win.msg_wparam_u32(msg) & 0xFFF0
      if win.msg_hwnd(msg) == st.hwnd and (cmd == win.SC_CLOSE or cmd == win.SC_MINIMIZE or cmd == win.SC_MAXIMIZE or cmd == win.SC_RESTORE) then
        st = _handle_syscommand(st, msg)
        handled = true
      end if
    else if code == win.WM_NCLBUTTONDOWN then
      hit = win.msg_wparam_u32(msg)
      if win.msg_hwnd(msg) == st.hwnd and (hit == win.HTCLOSE or hit == win.HTMINBUTTON or hit == win.HTMAXBUTTON) then
        st = _handle_window_button(st, hit)
        handled = true
      end if
#endif
    end if

    if handled == false then
      win.dispatch_event(msg)
    end if
  end while
  return st
end function

/// Return the default project root used at startup.
/// @param args Command-line or caller-supplied arguments.
function _default_root(args)
  if typeof(args) == "array" and len(args) > 0 and typeof(args[0]) == "string" and args[0] != "" then
    return args[0]
  end if
  if fs.exists("MiniIDE.mlproj") then return "." end if
  if fs.exists(fs.joinPath("..", "MiniIDE.mlproj")) then return ".." end if
  return "."
end function

/// Initialize MiniIDE, open the initial project, and start the message loop.
/// @param root root value consumed by this operation.
function _run(root)
  st = _create_state(root)
  if st.hwnd is void then
    win.message_box(void, "MiniIDE: failed to create window", "MiniIDE", 0)
    return 1
  end if

  while st.running
    next = try(_pump_messages(st))
    if typeof(next) == "error" then
      st = _recover_error(st, "messages", next)
      if st.panel.error_repeats >= 3 then error(1001, "Message handling failed repeatedly; see diagnostic log") end if
    else
      st = next
    end if
    if st.running == false then break end if
    if _phase_disabled(st, "layout") == false then
      next = try(_layout(st))
      if typeof(next) == "error" then st = _recover_error(st, "layout", next) else st = next end if
    end if
#if TARGET_OS == "windows"
    if _phase_disabled(st, "hotkeys") == false then
      next = try(_handle_hotkeys(st))
      if typeof(next) == "error" then st = _recover_error(st, "hotkeys", next) else st = next end if
    end if
#endif
    if _phase_disabled(st, "editor") == false then
      next = try(_check_editor_dirty(st))
      if typeof(next) == "error" then st = _recover_error(st, "editor", next) else st = next end if
    end if
    if _phase_disabled(st, "build") == false then
      next = try(_poll_build(st))
      if typeof(next) == "error" then st = _recover_error(st, "build", next) else st = next end if
    end if
    toolbar.update(st)
    if _phase_disabled(st, "editor-aux") == false then
      next = try(_update_editor_aux(st))
      if typeof(next) == "error" then st = _recover_error(st, "editor-aux", next) else st = next end if
    end if
    if st.agent.job is not void then
      next = try(_assistant_tick(st))
      if typeof(next) == "error" then
        ai_provider.stop(st.agent)
        st = _assistant_render(_assistant_append(st,"MiniLLM",next.message))
      else
        st = next
      end if
    end if
    polled = try(terminal.tick(st))
    snapshot = try(_session_tick(st, false, false))
    if typeof(snapshot) == "struct" then st = snapshot end if
#if TARGET_OS == "windows"
    win.wait_input()
#else
    win.sleep_ms(8)
#endif
  end while
  ai_provider.stop(st.agent)
  snapshot = try(_session_tick(st, true, true))
  win.destroy_menu(st.main_menu)
  return 0
end function

/// Run the program entry point.
/// @param args Command-line or caller-supplied arguments.
function main(args)
  root = try(_default_root(args))
  if typeof(root) == "error" then root = "." end if
  result = try(_run(root))
  stopped = try(terminal.shutdown())
  disposed = try(hints.dispose())
  cleanup = try(desktop.dispose())
  images = try(toolbar.dispose())
  if typeof(result) == "error" then
    log_path = try(diagnostic_log.configure(root))
    if typeof(log_path) != "string" then log_path = fs.joinPath("build", "miniide.log") end if
    details = try(diagnostic_log.errorText(result))
    if typeof(details) != "string" then details = "Unknown error" end if
    fatal_event = try(diagnostic_log.append(log_path, "ERROR", "fatal", details))
    msg = "MiniIDE could not continue.\n\n" + details + "\n\nDiagnostic log: " + log_path
    win.message_box(void, msg, "MiniIDE", 0)
    return 1
  end if
  return result
end function
