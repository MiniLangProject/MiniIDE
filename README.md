# MiniIDE

[![License: Apache-2.0](https://img.shields.io/badge/License-Apache--2.0-blue.svg)](LICENSE)
[![Language: MiniLang](https://img.shields.io/badge/written%20in-MiniLang-5b5bd6.svg)](.)

MiniIDE is a native MiniLang IDE built with [MiniGui](https://github.com/MiniLangProject/MiniGui).
It uses the MiniGui application, window, control and event APIs directly from
MiniLang. MiniGui's dock layout places the project tree, editor, document tabs
and output panels as the window changes size.

## API documentation

The committed [MiniDoc API reference](docs/api/markdown/README.md) documents
the editor, project and build services, native debugger and Git integration,
MiniPixels catalog, Markdown renderer, and assistant provider. A searchable
offline copy is available at `docs/api/html/index.html`.

```powershell
pwsh .\tools\generate_minidoc.ps1
pwsh .\tools\generate_minidoc.ps1 -Check
```

Regenerating the committed reference requires MiniDoc 0.5.0 or newer for mixed .ml and .ml2 imports. The
script uses `MINIDOC_EXE` or a sibling `MiniDoc\build\minidoc.exe`; pass
`-MiniDoc` to select another executable.

MiniIDE uses `//!` file comments and `///` declaration comments with structured
contracts. Its strict [`minidoc.toml`](minidoc.toml) configuration fails on
missing or malformed documentation.

MiniIDE, its language services, the debugger and the integration tests use
the self-hosted MiniLang compiler. Building and running the IDE requires
neither Python nor an installed Git client. The optional Git interoperability
test explicitly compares native operations with a separate Git installation.

## Current Status

MiniIDE has native Windows x64 and Linux x64 builds. It can open and
create MiniLang projects, edit source files, compile and run programs, run test
entries, display compiler diagnostics, navigate symbols, render local Markdown
help, and switch between dark and light themes.

MiniGui owns the workspace and custom dialogs. The editor uses a MiniGui
RichTextBox with a separate folding and breakpoint margin. GTK 3 and RichEdit
provide native text operations on Linux and Windows respectively. On Linux,
Open Externally launches the desktop media player for audio and video.

## Classic and Modern MiniLang

Open [Mixed.mlproj](examples/mixed/Mixed.mlproj) to try a Modern `.ml2` entry
point, a Classic `.ml` module and a Modern test. **Run** prints `12000`.
**Run Tests** checks the conversion. Place the caret on `toMeters` and press
`F12` to navigate across dialects.

MiniIDE selects syntax per file. New Project offers console and library
templates for both dialects. The project tree can also create individual
Modern files and tests. Set `entry` and `testEntry` in the project file to
the actual filenames, including the suffix. Dotted source imports search
for both suffixes. Use a quoted relative path such as
`import "../src/distance.ml" as distance;` to identify a specific module
when multiple sources match. The self-hosted MiniLang 1.3.37 compiler supports
both dialects in the same project.

To rename the project folder, select the root in the project tree and press
`F2`, or right-click it and choose **Rename Project Root**. Stop active builds
and terminal sessions first. **Folder only** preserves the configured name.
**Folder and project name** also updates the name in the active `.mlproj`,
renames a matching project file and updates the default build output.
Open documents, unsaved edits, breakpoints and expanded folders follow the
new path. Custom executable names stay unchanged.

## Editing and recovery

| Shortcut | Action |
| --- | --- |
| `Tab` / `Shift+Tab` | Indent or outdent the current line or selected lines |
| `Enter` | Continue the current indentation, one level deeper after a block opener |
| `Ctrl+/` | Toggle line comments |
| `Ctrl+D` | Select the next occurrence for simultaneous editing |
| `Alt+Shift+Arrows` | Extend a rectangular selection |
| `Esc` | Leave simultaneous editing or dismiss suggestions |
| `Ctrl+\\` | Pin or close a second editor beside the current tab |
| `Ctrl+H` | Replace in the current document |
| `Ctrl+Shift+F` / `Ctrl+Shift+H` | Find or replace across project sources |
| `Ctrl+Alt+F` | Format the current buffer with `mlfmt` |
| `Ctrl+.` | Review a compiler-assisted quick fix |

The editor pairs delimiters and quotes and indents new lines according to
the source dialect. The default step is two spaces in Classic and four in
Modern. Tab-indented lines keep their tabs. Simultaneous input currently supports ASCII characters.
The search dialog supports regular expressions and case-sensitive matching.
Project replacements require confirmation and appear as unsaved tabs. Review
the changes and use **Save All** when ready. Each affected file needs a tab
within the 32-tab limit.

MiniIDE periodically stores open project tabs, carets, breakpoints and
unsaved text in a per-project directory under `%LOCALAPPDATA%\\MiniIDE` on
Windows or `~/.miniide` on Linux. Set `MINIIDE_STATE_DIR` to choose another
private location. Drafts and one previous file version are plain text.
Reopening a project after a crash restores available drafts to the editor.
Closing a modified tab, switching or reloading a project, and quitting
MiniIDE offer **Save**, **Discard** and **Cancel** for each affected file.
Escape and the dialog's close button cancel the operation. MiniIDE collects
all choices before saving. If a save fails, all tabs stay open. Any files
already saved remain on disk. Discarded edits are removed from recovery
when the tabs close.

A save checks for external changes first. **File > Reload from Disk** reads
the external version. **File > Restore Previous Save** loads the backup for
review in the editor.

The native search engine supports literals, multiline anchors, word boundaries,
character classes, alternation, capturing groups, greedy and lazy repetitions,
and numbered backreferences in search and replacement (`\1` to `\9`).
Use `(?=...)` and `(?!...)` for lookahead or `(?<=...)` and `(?<!...)` for
variable-length lookbehind. For example, `(?<=let\s+)\w+(?=\s*=)` selects
the name after one or more spaces in `let   total = 42`. Lookbehind supports
alternatives of different lengths, greedy and lazy repetitions, nested
assertions and captures. Case folding covers ASCII. The editor limits
the cost of backtracking and previews up to 500 matches.

## Code assistance

The native minilang_lsp worker parses the active buffer with the MiniLang frontend.
Type a dot after a known variable or import alias and pause briefly.
Use the arrow keys to select a member, Tab or Enter to insert it and Escape
to dismiss the list. MiniIDE can also suggest members in unfinished functions
when it can infer the type from a declaration or constructor. `Ctrl+Space`
opens completion manually. The status bar shows signatures, the current argument and hover
documentation. **Edit > Live Compiler Problems** lists parser errors.
Quick fixes can insert a missing Modern semicolon or suggest an unambiguous
import. Run a build for full compiler diagnostics. The same analysis is
available to external clients through the [stdio language server](tools/LSP.md).

## MiniGui projects and designer

Try [Counter.mlproj](examples/counter/Counter.mlproj) or select **File > New
Project > MiniGui (.mson + .ml2)**. The project entry is an MSON form.
MiniIDE opens its code-behind module for editing. `Ctrl+Shift+M` opens the
startup form and **File > New MiniGui Form** adds another form. To use a
form in an existing project, set `entry` in the project file to its MSON path.

Press `F5` to validate the form, generate the wrapper under the output
directory and build the application. `F6` builds when needed and runs the
application. `F7` runs the configured test entry. For the Counter example,
try putting a breakpoint on the line that calls `basket.adjust`. Start
debugging and click **Add** in the application. Continue to the breakpoint
and inspect `current + delta`. Each click invokes the real handler.

The MiniIDE build scripts compile the MiniGui generator next to the IDE.
Keep it with the executable. Set `MINIGUI_ROOT` to the MiniGui SDK directory
when it is outside the usual sibling checkout. The build copies the host
runtime alongside the application. Generated files may be replaced during
a build. Keep application logic in the code-behind file.

The toolbox contains 47 control types and six layouts. Use **Back** and
**Next** for the toolbox pages, **Edit inside** and **Up** to work in nested
containers, and **Align** to place a selection on a Canvas. The designer
supports Canvas, VerticalStack, HorizontalStack, Grid, DockPanel and WrapPanel.
Select a control, choose an event, enter a handler name or generate one,
apply the properties and save. An open code-behind file receives proposed
stubs as unsaved edits after confirmation. For a closed file beside the
form, the designer asks before appending missing handlers.

**Try controls** previews without executing project code. External content,
system dialogs, tray and menu controls use stand-ins. Layouts are approximate.
The designer handles one window with a client area up to 4096 by 4096,
16 levels of nesting and 128 siblings per container. Unsupported forms open
as source.

## Refactor

| Shortcut | Operation |
| --- | --- |
| `F2` | Rename a symbol at the caret across Classic and Modern files |
| `Ctrl+Shift+E` | Extract a selected expression into a variable |
| `Ctrl+Shift+T` | Extract an expression or linear statements into a function or method |
| `Ctrl+Shift+I` | Sort import groups and remove exact duplicates |

Review the diff, choose **Apply to tabs** and save the changes when ready.
The preview uses unsaved buffers and checks them again before applying.
Renaming follows project functions, constants, locals, parameters, named
arguments and methods with a clear receiver. It also updates direct MSON
event bindings for the matching code-behind module. Ambiguous references,
type renames, inherited methods and extractions with multiple outputs are
outside this scope. Organize Imports preserves comments and leaves unused
imports in place.

## Linux build and run

Place MiniIDE, MiniGui 0.4.0, MiniLLM 1.0 and MiniLangCompilerML side by side. The Linux
build uses MiniGui's GTK backend and `MiniLangCompilerML/build/mlc_linux_x64`.
For other checkout locations, set `MINIGUI_ROOT`, `MINILLM_ROOT` and `MINILANG_ROOT` to
absolute paths. On Ubuntu 24.04 x86-64, run these commands from MiniIDE.

```bash
sudo apt install build-essential pkg-config libgtk-3-dev \
  libgtksourceview-4-dev libayatana-appindicator3-dev libwebkit2gtk-4.1-dev libsoup-3.0-dev
bash tools/build_linux.sh
./build/linux/miniide ./examples/hello
```

Keep `miniide`, `minigui`, `mlfmt`, `minilang_lsp`, `miniide_debug`, `miniide_git`,
`miniide_agent`, `miniide_agent_vulkan`, `minillm_plugin_abi.so`, `model-plugins/`,
`libminiide.so` and the matching `libminigui_gtk.so` together. Set
`MINIIDE_AGENT_BUILD=cpu` to skip the Vulkan helper or `MINIIDE_AGENT_BUILD=vulkan`
to build only the GPU helper.
The build compiles MiniIDE's editor extensions into the MiniGui backend.
Use `bash tools/build_linux.sh --native-only` to rebuild both libraries.
Projects can set `compiler=/absolute/path/to/MiniLangCompilerML/build/mlc_linux_x64`
in `.miniide.cfg`. A shared project output such as `build/app.exe` becomes
`build/linux/app` on Linux. Clean, Run and Tests use the corresponding Linux
paths. MiniIDE accepts both slash styles in project files.

For Linux tests, install the following additional packages. The UI test
starts its own Xvfb display and uses a temporary project. The integration
tests exercise both built-in debuggers, selected tests and Git. If GDB is
available, the test runner also checks the optional GDB backend.

```bash
sudo apt install xvfb xauth xdotool
bash tests/run_linux.sh
```

The GTK tests can also run individually via `bash tests/linux_smoke.sh`,
`bash tests/editor_linux.sh`, `bash tests/designer_linux.sh`,
`bash tests/session_linux.sh`, `bash tests/debugger_linux.sh`,
`bash tests/refactor_linux.sh` and `bash tests/workspace_linux.sh`. The workspace
test uses the `git_workbench_test` fixture built by `bash tests/run_linux.sh --core`.
Set `MINIIDE_OUT` to use an alternate build directory.

## Features

- Native MiniGui application written in MiniLang.
- MiniGui TreeView with project icons and context menus. Each project starts
  collapsed and remembers its expanded folders across reloads and restarts.
- MiniGui TabControl for open documents.
- Native source editor with dirty-file tracking and draft recovery.
- MiniLang syntax highlighting with cached block comments and a line-number
  gutter that renders only the current viewport.
- Build, rebuild, clean, stop, run, and run-tests commands.
- Built-in x64 debugging with compiler-emitted source symbols, breakpoints,
  stepping and navigable call stacks. The probe debugger provides runtime values,
  expandable objects, conditional breakpoints and watches.
- Individual zero-argument test functions with a running result list and a
  command to rerun all cases still failing.
- Background compiler and process execution without `cmd.exe`.
- Live compiler messages in Build Output and program and test output in Console.
- Automatic compile-before-run when the target executable is missing or stale.
- Captured stdout/stderr in Console, with a separate persistent diagnostic Log.
- Compiler diagnostics, project diagnostics, and code inspections parsed into a
  clickable Problems/results panel.
- Lightweight active-file live diagnostics summary in the status bar after
  editor idle.
- MiniLLM chat with project tools, local GGUF or remote models, reviewed
  edits, and build and test feedback.
- Project-wide symbol outline and search, including classes, interfaces,
  methods, fields, and top-level variables. Open source buffers are indexed
  before they are saved; typed receivers and `this` support member completion
  and go-to-definition for indexed project types.
- Active-file **Variables & Attributes** view for fields, parameters, and
  assignment expressions. These are source previews, not runtime values.
- Go to line and go to definition.
- Find, find-next, and completion. Project member chains and member navigation
  use the self-hosted MiniLang parser. Rename previews exclude comments and
  strings and reject ambiguous declarations.
- Standard project wizard with console/library project type selection.
- Tree context actions for creating test files, renaming, and deleting items.
- Debug/release build profiles.
- Project-local compiler and build settings.
- Dark and light theme support.
- Rendered Markdown tabs for local help and language-reference content.
- MiniPixels manifest projects with validation, asset packing, build and run
  through the native MiniPixels adapter.
- MiniPixels asset catalog in an IDE tab and native image, sprite-frame, text,
  audio, and video preview window. The catalog decodes unprotected MPX1 pack
  payloads and shows packed image frames. Sprite frames can play in the gallery.
  Protected-pack build metadata is shown without decrypting its contents.
- MiniDoc generation and project documentation in a Markdown tab, refreshed
  when project sources or configuration change.
- Native MiniLang Git menu for changes, stage/unstage, local commits, diffs,
  and first-parent history. It reads loose and packed Git objects without
  invoking Git or Python at runtime.

## Workspace and terminal

Use **Configuration > Workspace Layout** to place the tree on either side
and the tool panel above or below the editor. Drag a blue divider grip to
the opposite edge to move a panel. Releasing it snaps to the nearest size.
Choose **Reset** then **Apply** to restore automatic sizing. **Toggle Minimap**
shows a sampled source overview when there is room. Click a line to jump there.

Press `Ctrl+\` on a `.ml` or `.ml2` file, then open a different document
on the left. Edit the pinned source on the right, use `Ctrl+S` to save the
focused source or `Ctrl+Shift+S` to save all. The pinned view is read-only
when both panes display the same file or the pinned file is another type.
The split hides temporarily when less than 480 pixels are available.
Language tools and refactoring use the active tab on the left.

**Configuration > Keyboard Shortcuts** assigns command palette actions
to `Ctrl+Shift` plus B, J, K, L, N, Q, R or W. Select **Unassigned** to
clear a binding. The layout and shortcuts are stored in the user's
per-project session directory.

**Terminal** starts a persistent `cmd.exe` on Windows or `/bin/sh` on Linux
in the project directory on the first submitted command. Use Enter or **Run**
to submit a line. **Stop** ends the shell independently of any running build.
The shell uses a pair of pipes on Windows and a Unix socket on Linux.
MiniIDE keeps the most recent 128 Ki characters in memory. Full-screen programs and interactive TTY prompts need
an external terminal. Closing the workspace ends the managed shell.

## Panels and diagnostics

Use **Build** (F5) to open **Build Output**. The tab shows the compiler
command, log path, phase timings, diagnostics and final status. You can switch
tabs during a build and return to the transcript after running the program.
Set `compilerTimings=false` in the project’s `.miniide.cfg` to omit the
additional `--profile-compiler` flag. While a job runs, **Stop** is enabled
and the toolbar disables Project, Build, Run, Tests and Reload. Editing and
saving remain available. Hover over a toolbar icon for its description and
keyboard shortcut. Press `Shift+F5` to stop the active job or `Ctrl+R` to
reload the project from disk. Reload prompts you about unsaved files.

Console, Build Output, Log and Terminal highlight errors in red and warnings
in amber. New output scrolls to the end unless you have selected text to copy.

**Console** shows program and test output. **Log** shows timestamped IDE
events and caught errors. **Problems**, **Git** and **Results** retain their
latest list when you switch tabs. All eight tabs, including **Assistant**
and **Terminal**, are available in the command palette.

The diagnostic log is stored at `<project>/build/miniide.log`, with one rotated
backup at `miniide.log.1` after the active file exceeds 2 MiB. The Log tab
shows its newest 100,000 characters. Errors include the MiniLang error code,
message, source file, line, and function when available. Startup and main-loop
operations are caught and recorded; a repeatedly failing background phase is
disabled after three identical errors so the other panels remain usable. A
fatal startup error reports the log location in its dialog. The IDE records
operation names and error messages without deliberately logging editor text
or assistant keys.

## Git workbench

MiniIDE reads objects, index entries, local refs and working files directly
through its MiniLang repository modules. Comparisons support UTF-8 text up to
1 MiB, 30,000 lines and 500 changes.

- **Visual Diff** compares the index to the working file including unsaved edits.
  Review individual changes side by side, select either version or edit the
  result. **Apply to editor** creates an undoable edit. Save separately.
- **Visual Staged Diff** compares HEAD and the index. **Commit Browser**
  opens the latest 100 commits, their changed files and first-parent diffs.
- **Local Branches** creates, renames, switches or deletes merged local branches.
  Save edits first. Switching requires a clean index and clean tracked files.
- **Fetch Current Branch from Origin** updates `origin/<current branch>` in
  the background. Your working tree and index stay untouched. To bring those
  changes into the editor, choose **Merge Branch** or **Rebase Current Branch**.
- **Push Current Branch to Origin** asks you to review the branch, commit and
  destination before publishing committed changes. It creates a new branch or
  fast-forwards the existing branch. MiniIDE refuses to overwrite divergent history.
- **Force Push with Lease** publishes a rewritten branch after an explicit review.
  Fetch first and check the remote commits before replacing them. The dialog
  shows both commit IDs. A changed local tip, changed tracking ref, changed
  destination or mismatched server tip cancels the update. The server checks
  the old tip when applying the update. Unconditional force push is unavailable.
- **Merge Branch** integrates a selected local or origin branch. A fast-forward
  advances the current branch. Divergent histories produce a two-parent commit.
- **Rebase Current Branch** replays up to 500 unsigned, linear local commits on
  the selected tip. Review the destination carefully before rewriting history.
  Both operations require a clean checkout and a unique merge base. Disjoint
  text edits can be combined. If changes conflict, the branch, index and files
  remain unchanged. After a successful update `ORIG_HEAD` records the prior tip.
- **Resolve Conflicts** lists unmerged files. Choose current, incoming, both
  or a manual result for every marked region. Apply and save the result,
  then confirm **Mark Resolved** on that tab to stage it. Use **Commit Staged Changes**
  to finish an existing merge. Resolve binary conflicts separately.

## Native Git

Open a project inside a Git worktree and use **Git > Changes** to inspect
staged, working, and untracked files. Select a row to stage or unstage that
file, view its working or staged line diff, or open it in the editor. **Git >
Commit Staged Changes** commits the current index using the repository's
`user.name` and `user.email`. **Git > Commit History** shows recent local
first-parent commits. These commands are also in the command palette.

The engine in `src/git/` is written in MiniLang. It understands SHA-1 and
SHA-256 object IDs, loose objects, version-two pack indexes with Git deltas,
Git index versions 2 and 3, local refs, and basic `.gitignore` rules. It writes
blobs, trees, commits, the index, and branch refs. Branch
checkout handles ordinary files, checks for local edits and collisions,
and restores its backups if the update fails. Filters, hooks, reflogs, checkout
of symlinks or submodules, and index version 4 are outside this implementation.

The worker `miniide_git` supports an existing `origin` in the repository
configuration. Use a local directory, a local `file:///` URL, the final
Smart HTTPS URL or an SSH remote. Local pushes require a bare repository.
URL redirects and embedded passwords are unsupported. Transfers are limited
to 100,000 objects and 128 MiB of unpacked data.

SSH remotes such as `git@github.com:team/project.git` or
`ssh://git@example.org:2222/srv/project.git` use the system OpenSSH client.
Verify the host key and provision it in your known hosts before connecting.
Use a default identity or a key loaded into your SSH agent. MiniIDE requires
public-key authentication, disables interactive prompts and forwarding, and
ignores SSH configuration files. Specify the actual host, user and port.
Repository paths must use portable ASCII names without shell syntax.

Public fetches need no credentials. For HTTPS Basic authentication, set
`MINIIDE_GIT_URL` to the exact origin URL without a trailing slash,
`MINIIDE_GIT_USERNAME` to your user name and `MINIIDE_GIT_TOKEN` to a token
before launching MiniIDE. Child processes can inherit environment variables.
Use scoped tokens only in trusted workspaces and keep secrets out of project files.

## MiniPixels and MiniDoc

Open a folder containing `minipixels.json`, or select that manifest with
**File > Open Project**. MiniIDE reads the project name and main source from the
manifest and shows source, manifest, and asset files in the tree. **Build**,
**Rebuild**, and **Run** use the native miniide_pixels adapter for these projects.
**File > MiniPixels** also offers **Validate**, **Pack Assets**, **Asset Catalog**,
and **Visual Preview**. The catalog is generated in `build/miniide-assets/`;
its Markdown view and native visual gallery open in MiniIDE. The gallery shows
source images, generated procedural sprites, individual sprite-sheet frames,
text or JSON snippets, and native audio/video controls. Double-clicking an
image, audio, or video file in the project tree opens the same native preview.
The Open Externally button is available when Windows' embedded media control
cannot decode a format. Sprite-frame extraction uses the MiniPixels PNG decoder.
**Play Frames** cycles source or packed sprite frames. For
MPX1 packs, the catalog validates the index and decodes raw, Deflate, RLE, and
LZ4 payloads into previews. Packed MPT1 translations appear as JSON. For
protected packs the preview uses source files and available build reports.

To enable this adapter install MiniPixels with its native audio runtime in
a sibling `MiniPixels` directory or set `MINIPIXELS_ROOT` before building.
Include the GPU runtime on Linux when building games. The adapter writes MPX1
by default. Set `assetProtection.enabled` to `true` for encrypted and signed
MPX3 v6 output. Provide a MiniPixels P-256 PKCS#8 signing key with its public
point using `MINIPIXELS_ASSET_SIGNING_KEY_FILE` or `assetProtection.signingKey`
(default `.minipixels/asset-signing-key.pem`). The inline
`MINIPIXELS_ASSET_SIGNING_KEY` environment variable takes precedence.
Keep the private signing key out of source control. The generated game carries
the public key and its per-build AES key. Always distribute the game and pack
from the same build. The writer verifies the signed index with the SDK before
publishing it. Streaming media uses independently authenticated 256 KiB chunks.
Compiled constants, Steam packaging and automatic media runtime installation
are unavailable through this adapter.

## Debugging and individual tests

The **Debug** build profile passes MiniLang 1.3.17's `--debug-info` flag to
normal program and test builds. This embeds DWARF function, source-line, and
stack-frame records in the executable. Release builds omit the flag. Set
`debug.pdb=true` in `.miniide.cfg` to also request a matching Windows PDB;
this requires the MSVC x64 `link.exe`. Keep the PDB with its EXE. Symbol builds
are larger and slower to compile, and the compiler disables selected inlining.
The flag requires an unpacked build.

**Debug > Start Debugging** (`Ctrl+F6`) builds an instrumented copy of
the project. **Debug > Start Native Debugging** (`Ctrl+Shift+F6`) compiles
with `--debug-info` and reads DWARF source lines directly from the x64 binary.
The debugger follows the initial thread and worker threads. A breakpoint
covers every address mapped to the selected line, including unrolled loops.
Above four locations the debugger switches to instruction tracing, which
can slow execution. Running threads apply breakpoint changes at the next stop.

**Debug > Start Native Debugging with Locals** also captures local values for
watches and conditions. The compiler currently omits local-variable locations
from DWARF. This mode compiles a private source copy with snapshot calls and
uses the native debugger to stop the corresponding thread. The original source
files stay unchanged. Choose ordinary native debugging for an uninstrumented build.
All modes support generated MiniGui entry points and use `build/miniide-debug/`
for the debug executable, control files and inspection snapshots.
The runner retains an optional `gdb` command for compatibility.

| Shortcut | Action |
| --- | --- |
| `F9` | Toggle a source breakpoint |
| `Ctrl+Shift+F9` | Create or edit a breakpoint condition |
| `Ctrl+F5` | Continue to the next matching breakpoint |
| `F10` | Step into a call |
| `F11` | Step over a call |
| `Shift+F11` | Step out to the caller |
| `Shift+F9` | Inspect the paused frame and manage watches |

Try `items[0].name`, `len(items)` or `count + 1` in the inspector. Expressions
read captured values and support arithmetic, comparisons, logic, indexing,
field access, `len` and `typeof`. False conditions skip a stop on Continue.
An unreadable condition pauses with a warning. Stepping always stops at
its target. The probe caps snapshots at 32 names, four levels, 48 array
items and 512 characters per string. Watch and condition settings are saved
per user and project alongside the session when available.

**File > Run Selected Test Case** runs the selected `test*` function or a test
function containing the caret in an isolated project copy. It expects no
parameters and treats a false result, nonzero integer result, or process error
as a failure. Results accumulate in a clickable list for the current project
session. **Rerun Failed Test Cases** repeats all cases still failing. The
native `miniide_debug` runner handles both test selection and debugging.
Instrumentation operates at line granularity.

**Configuration > Select Compiler** saves the path to the native compiler in
`.miniide.cfg`. With no override, discovery checks `MINILANG_ROOT`, versioned
`release_*_ml` directories and the sibling `MiniLangCompilerML` checkout.
Old script paths are ignored when opening a project.

**Help > Generate Project MiniDoc** generates Markdown and HTML documentation
under `build/minidoc/`; **View Project MiniDoc** opens its Markdown index in
MiniIDE. Links between generated Markdown pages and anchors open inside the
IDE. MiniPixels projects first generate missing `generated.assets` modules
so MiniDoc can resolve their imports. This requires a sibling
`MiniDoc/build/minidoc` on Linux or `MiniDoc/build/minidoc.exe` on Windows.
View Project MiniDoc regenerates documentation when source files,
the project manifest, or MiniDoc configuration are newer than the generated
Markdown; already open Markdown tabs reload changed output. MiniDoc uses the
selected compiler's standard library when the project config does not specify
one. If strict documentation warnings produce output with a nonzero exit code,
the generated pages still open and the warnings remain in the build log.

## Repository Layout

```text
src/
  ai/             MiniLLM client, project context and IPC.
  build/          Background build, run, clean, and process-control services.
  editor/         Editor buffer helpers.
  help/           Language-reference lookup and search helpers.
  lang/           MiniLang syntax and symbol helpers.
  platform/       GTK and Windows adapters for native editor operations.
  project/        Project files, .miniide.cfg parsing, and project templates.
  ui/desktop.ml   MiniGui control creation, events and dialog lifetime.
  ui/workspace.ml MiniGui dock layout, command row and panel colors.
  ui/             Theme, Markdown rendering, gallery and command palette helpers.
  main.ml         Application state, command dispatch, editor logic and startup.

native/linux/     GTK editor extensions and POSIX, GLib and libsoup services.

tests/
  run_linux.sh    Linux integration tests and isolated GTK smoke test.
  run_tests.ps1   Windows test runner and UI smoke test.
  *_test.ml       Focused MiniLang regression tests.

examples/
  hello/          Small sample project.

projects/
  MiniLangProject/
  MiniLangProject2/
                  Generated-project examples.

MiniIDE.mlproj    MiniIDE project file.
```

Generated output belongs in `build/` folders and is ignored by Git.

## External Compiler Dependency

MiniIDE builds projects with the self-hosted MiniLang compiler. The native
language and debug helpers link its parser at build time. Keep the standard
library sources available for resolving imports.

The repository deliberately does not vendor the compiler sources or compiler
build output. For local development, use one of these layouts:

```text
MiniIDE/
  MiniLangCompilerML/
    build/
      mlc_win64.exe
```

or keep the compiler elsewhere and point `.miniide.cfg` at it:

```ini
compiler=C:\path\to\mlc_win64.exe
```

The checked-in `.miniide.cfg.example` can be copied to `.miniide.cfg` for local
configuration. `.miniide.cfg` itself is ignored because it usually contains
machine-specific paths.

## Windows requirements

- Windows x64.
- PowerShell.
- MiniLangCompilerML, including its compiler sources, standard library
  and `build/mlc_win64.exe` (tested with 1.3.37).
- MiniGui 0.4.0 including its Windows x64 native extension.
- MSVC x64 `link.exe` only
  when Windows PDB generation is enabled.
- RichEdit/MSFTEDIT support, available on normal Windows installations.

## Windows build

Place MiniIDE, MiniGui, MiniLLM 1.0 and MiniLangCompilerML side by side. From MiniIDE run

```powershell
pwsh .\tools\build.ps1
```

The build imports MiniGuiLib from the sibling MiniGui directory and places
`minigui_extra.dll` next to `build\MiniIDE.exe`. Keep them together with
`minigui.exe`, `mlfmt.exe`, `miniide_debug.exe`, `miniide_git.exe`, `minilang_lsp.exe`,
`miniide_agent.exe`, `miniide_agent_vulkan.exe`, `minillm_plugin_abi.dll` and `model-plugins/`
when distributing or moving MiniIDE. For MiniPixels projects, also include
`miniide_pixels.exe` and `minipixels_audio.dll`. If the MiniGui DLL is missing, the script runs
MiniGui's `native\windows\build.ps1`, which needs Visual Studio C++ x64 build
tools and may download the WebView2 SDK. A MiniGui release containing the
DLL avoids that build step.

Set `MINILLM_ROOT` to use another MiniLLM checkout. The build stages the standard
library in `build/agent-imports` and leaves the checkout unchanged. This directory
is only needed at build time. The default build produces both helpers.
`-AgentBackend CPU` builds only the CPU and remote helper. Use
`-AgentBackend Vulkan` to rebuild only the GPU helper.

Pass `-MiniGuiRoot` and `-Compiler` to select other paths for MiniGui and
`mlc_win64.exe`. Use `-Name MiniIDE_dev.exe` to build while MiniIDE is running.

The IDE project file uses `build\MiniIDE_dev.exe` as its normal development
output so that a running `build\MiniIDE.exe` is not overwritten from inside the
IDE.

## Run

Start MiniIDE:

```powershell
.\build\MiniIDE.exe
```

Open a specific project root:

```powershell
.\build\MiniIDE.exe .\examples\hello
```

Inside MiniIDE, use `File > Run` or the Run toolbar button to run the active
project executable. MiniIDE checks whether the executable is missing or older
than the project sources/configuration; if needed, it compiles first and starts
the program after a successful build.

Program output is captured in the bottom log view and written to:

```text
build\last_run.log
```

## Tests

Run the full test suite:

```powershell
.\tests\run_tests.ps1
```

The full test runner:

- performs static source wiring checks;
- compiles and runs focused command palette metadata/search tests;
- compiles and runs focused Markdown renderer tests;
- exercises packed MiniPixels decoding, compiler AST queries, individual test
  execution, and the native debugger control protocol;
- compiles and runs project-loader tests;
- compiles MiniIDE to an isolated temporary executable;
- opens a hidden MiniGui workspace and exercises native control events;
- verifies background compilation;
- verifies auto-compile-before-run;
- verifies test build/run behavior;
- exercises build profiles, clean/rebuild/stop, theme switching, and language
  help commands.

For a faster non-UI check:

```powershell
.\tests\run_tests.ps1 -SkipUi
```

Use `-KeepArtifacts` when investigating temporary test outputs:

```powershell
.\tests\run_tests.ps1 -KeepArtifacts
```

## Project Files

MiniIDE reads simple `.mlproj` files:

```ini
name=MiniIDE
type=console
entry=src\main.ml
output=build\MiniIDE_dev.exe
testEntry=tests\main_test.ml
runArgs=
workingDir=.
importPath=src
importPath=..\MiniGui
importPath=..\MiniLangCompilerML
```

Common keys:

- `name`: project display/build name.
- `type`: usually `console` or `library`.
- `entry`: main source file.
- `output`: executable or library output path.
- `testEntry`: optional test entry file used by `File > Run Tests`.
- `runArgs`: arguments passed when running the project.
- `workingDir`: process working directory for run/test commands.
- `importPath`: additional MiniLang import roots.

## Standard Project Structure

New projects created by MiniIDE use this layout:

```text
src\main.ml
src\app\
src\lib\
lib\
tests\main_test.ml
assets\data\
assets\icons\
build\
.miniide.cfg
<name>.mlproj
README.md
```

## Configuration

Use `Configuration > Compile Settings...` to choose:

- main file;
- output file;
- compiler executable;
- maximum compiler errors;
- subsystem;
- keep-going mode;
- extra compiler arguments.

`Configuration: Toggle Keep-going`, `Configuration: Toggle Max Errors`, and
`Configuration: Toggle Subsystem` are available from the command palette for
quickly switching compiler behavior while working.

Use `Configuration > Select Compiler...` to choose a project-specific compiler
executable. MiniIDE stores local build settings in `.miniide.cfg`:

```ini
compiler=C:\path\to\mlc_win64.exe
profile=debug
keepGoing=true
maxErrors=20
subsystem=windows
extraArgs=
```

`Configuration > Reset Compiler to Default` resets builds to the default
compiler path. `Configuration > Build Profile: Debug/Release` switches the
active build profile. Optional profile overrides use keys such as:

```ini
debug.maxErrors=160
release.keepGoing=false
release.extraArgs=--trace-calls
```

`Configuration > Show Configuration` displays the effective compiler, entry
file, output file, import paths, and build options. `extraArgs` is appended to
the compiler command for advanced flags such as heap or tracing options.

### MiniLLM coding assistant

Open **Configuration > AI Assistant Settings**. The assistant starts disabled.
Choose **MiniLLM local (GPU - Vulkan)** or **MiniLLM local (CPU)** and enter
the absolute file path of a tool-capable GGUF chat model in **Model / GGUF path**.
Enable the assistant and open the **Assistant** tab. Both modes run locally.
Models are supplied separately. A Vulkan project configuration looks like this

```ini
ai.enabled=true
ai.provider=minillm-vulkan
ai.model=C:\Models\coding-instruct.gguf
ai.toolMode=read-only
ai.includeOpenTabs=true
ai.includeProjectFiles=true
ai.includeMiniLangHelp=true
```

Vulkan requests all model layers on the GPU. Use a current graphics driver
with the Vulkan and OpenCL loaders. MiniLLM prefers a discrete GPU. To choose
a device, set `MINILLM_GPU_DEVICE` to its zero-based index before starting
MiniIDE. The first message shows the device and execution path, such as
`vulkan-graph` or `vulkan-layerwise`. Speed depends on the model architecture.
If the driver is missing or the model exceeds available GPU memory, select
a smaller model or switch to **MiniLLM local (CPU)**. Existing
`ai.provider=minillm` settings retain CPU mode. CPU inference can take several
minutes. The separate CPU and remote helper needs no GPU driver.

For remote inference, choose **openai** or **openai-compatible**, enter a
model name and the API base URL (for example `https://api.openai.com/v1`).
MiniLLM uses streaming Chat Completions on Windows. The Linux transport uses
libsoup with non-streaming Chat Completions. Use a trusted certificate for
HTTPS. The old `ai.allowInsecureTls` bypass is no longer supported.
Environment mode reads `ai.apiKeyEnv` (default `OPENAI_API_KEY`). Clear the
variable name for an endpoint without authentication. Direct mode saves
`ai.apiKey` in plaintext in the project's `.miniide.cfg`. Keep that file private.

Before the first remote message, review the destination and key source.
Only approve trusted endpoints. Prompts can include editor excerpts, selected
code, tab names, project paths and language help. The context toggles control
the initial excerpts. The model can also request project data through tools.
**Navigation > Assistant Tool Context** shows the current prompt context.

- In **read-only** mode, ask about code, diagnostics, declarations, references,
  selections, build logs and MiniLang syntax. File reads prefer unsaved buffers
  and support a starting line. File tools reject hidden files, links, traversal
  and paths outside the project.
- In **write** mode, the agent can propose a new file, a complete rewrite or
  an exact replacement. Review the before and after text before saving.
  An ambiguous replacement or an unsaved target tab blocks the change.
  Builds and tests require separate approval and saved tabs. Tests execute
  project code. Results return to the same conversation for further work.
- Each turn permits up to twelve tool calls. The helper keeps the model and
  conversation in memory between turns. **Stop** cancels the helper and any
  build or test it started. Previously saved changes remain on disk.
  **New chat** clears the transcript and starts fresh. The helper exits after
  30 minutes idle. Project and assistant settings reloads also clear the chat.
  Temporary messages use the per-user session directory.

Run `pwsh tests/run_tests.ps1 -AgentOnly -BuiltIDE build/MiniIDE.exe` to test
the chat against a loopback server and a disposable project on Windows.
Add `-VulkanModel C:\Models\coding-instruct.gguf` to exercise local inference
through the settings dialog and verify the reported backend and reply instead.

## Main Commands

The command palette filters results as you type and supports label, alias,
shortcut, acronym, and fuzzy subsequence searches such as `qof` or `qopen` for
`Quick Open File`. Filtered results are ordered by match strength, so direct
label and alias hits stay ahead of acronym and fuzzy matches. Use the arrow
keys, Page Up/Down, Home, and End to move through filtered results.

File menu:

- `New Project...`: create a standard MiniLang project.
- `Open Project...`: open a `.mlproj` file or project directory.
- `Quick Open File...` / `Ctrl+P`: find project files with ranked matches; a
  single filtered match opens directly, while multiple matches stay selectable
  in the results panel.
- `Recent Files` / `Ctrl+E`: list open editor tabs with open-file count and the
  active file in the panel title.
- `Close Tab`: close the active editor tab.
- `Save`: save the active editor tab.
- `Save All` / `Ctrl+Shift+S`: save all dirty editable tabs.
- `Build`: compile the current project.
- `Run`: compile if needed, then run the project executable.
- `Run Tests`: build and run the configured `testEntry`.
- `Clean`: remove known build outputs and logs.
- `Rebuild`: clean and force a fresh build.
- `Stop`: terminate the active background build/run process.

Edit menu:

- `Find...` / `Ctrl+F`: search within the active editor tab.
- `Find Next` / `F3`: repeat the last search.
- `Select All` / `Ctrl+A`: select all text in the active editor tab.
- `Ctrl+Z` undoes the last edit. `Ctrl+Y` or `Ctrl+Shift+Z` redoes it.
- `Undo`, `Redo`, `Cut`, `Copy`, and `Paste` are available from the menu,
  editor context menu, and command palette.
- `Complete` / `Ctrl+Space`: show MiniLang keyword and project-symbol
  completions with symbol-kind and source-location labels plus prefix,
  substring, and fuzzy matches.
- `Format Document` / `Ctrl+Alt+F` formats the current source with `mlfmt`.
- `Window: Close Other Tabs` and `Window: Close All Tabs` are available from
  the command palette and tab context menu.
- `Output: Copy`, `Output: Select All`, and `Output: Clear` are available
  from the command palette and bottom log context menu.

Navigation menu:

- `Navigate Back` / `Alt+Left` and `Navigate Forward` / `Alt+Right`: move
  through explicit jump history.
- `Toggle Bookmark` / `Ctrl+F2`: add or remove a session bookmark on the
  current line.
- `Bookmarks` / `Shift+F2`: show session bookmarks in the results panel.
- `Next Bookmark` / `Alt+Down` and `Previous Bookmark` / `Alt+Up`: cycle
  through bookmarked locations.
- `Reveal Active File` / `Alt+F1`: select the active editor file in the
  project tree.
- `Outline`: show package/function/struct/const symbols for the active file,
  with function, type, constant, and scope totals in the panel title.
- `File Structure` / `Ctrl+F12`: show symbols in the active file.
- `Workspace Health`: summarize indexed files, symbols, imports, tests,
  inspections, diagnostics, severity totals, and an overall status.
- `TODOs`: list TODO/FIXME comments across project source files, with TODO and
  FIXME totals in the panel title.
- `Test Explorer`: list the configured test entry and discovered test-like
  functions, with configured, discovered, and missing totals in the panel title.
- `Project Symbols` and `Go to Symbol...` / `Ctrl+T`: browse or ranked-filter
  symbols across the project with prefix, substring, and fuzzy matches.
- `Go to Line...` / `Ctrl+G`: jump to a line in the active editor tab.
- `Go to Definition` / `F12`: jump to a matching project symbol.
- `Find References` / `Shift+F12`: list project references for the current
  symbol, with match totals in the panel title.
- `Related Tests`: find tests that import the active source file or match the
  `foo.ml` to `foo_test.ml` / `test_foo.ml` naming convention, with related
  file and symbol totals in the panel title.
- `Import Graph`: list project imports with resolved and unresolved totals in
  the panel title.
- `Call Hierarchy`: list definitions and references for the current symbol,
  with definition and reference totals in the panel title.
- `Code Inspections`: list lightweight project findings such as duplicate
  declarations, unused import aliases, and possibly unused symbols, with
  severity totals in the panel title.
- `Search Word in Project`: search the current word across project `.ml` and `.ml2` files.
- `Problems`: show diagnostics from project analysis, code inspections, missing
  configured entry files, missing working directories, missing import paths,
  duplicate import aliases, and the last build log, with severity totals in the
  panel title.

Help menu:

- `Home`: open local project layout and shortcuts.
- `MiniLang Language Reference`: open the compiler README as rendered Markdown.
- `Search MiniLang Help...`: search the language reference and open rendered
  search results.

## Diagnostics And Results

Build diagnostics, symbol outline entries, project search results, and help
search results are displayed in the bottom results panel.

Problems open on selection. Compiler-log diagnostics open on click. Other
result lists open with a double-click.

The status bar refreshes lightweight active-file diagnostics after editor idle.
It checks the current editor text for missing imports, duplicate import aliases,
and TODO/FIXME hints. Open editor buffers are included in project navigation,
inspections, and TODOs. Build and MiniDoc generation save edited source files
before running their external tools.

Quick Open and project symbol search rank exact/prefix matches ahead of
substring and compact fuzzy matches, so short queries such as `mtest` can find
`tests\main_test.ml` without typing the full path.

## Markdown Help

MiniIDE renders Markdown help files into read-only editor tabs. The renderer
supports headings, inline emphasis, links, code spans, fenced MiniLang code
blocks, nested inline formatting, and theme-aware styling.

The language reference follows the selected compiler checkout. With automatic
selection it opens the newest available release in the workspace, for example:

```text
release_1_3_16_ml\README.md
```

If the compiler checkout is not present in the expected location, configure the
compiler path or place the compiler repository next to MiniIDE as described
above.

## License

MiniIDE is licensed under the Apache License, Version 2.0. See `LICENSE`.
