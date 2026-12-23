# SPDX-License-Identifier: Apache-2.0
[CmdletBinding()]
param(
    [string]$MiniGuiRoot = "$PSScriptRoot\..\..\MiniGui",
    [string]$Compiler = "$PSScriptRoot\..\..\MiniLangCompilerPy\mlc_win64.py",
    [ValidatePattern('^[a-zA-Z0-9_-]+\.exe$')][string]$Name = 'MiniIDE.exe'
)
$ErrorActionPreference = 'Stop'
$Compiler = (Resolve-Path -LiteralPath $Compiler).Path
$MiniGuiRoot = (Resolve-Path -LiteralPath $MiniGuiRoot).Path
& "$PSScriptRoot\prepare_minigui.ps1" -MiniGuiRoot $MiniGuiRoot
Push-Location "$PSScriptRoot\.."
try {
    $lib = Split-Path -Parent $Compiler
    & python $Compiler (Join-Path $lib 'tools/mlfmt.ml') 'build/mlfmt.exe' -I $lib --subsystem console
    if ($LASTEXITCODE -ne 0) { throw "MiniLang formatter build failed ($LASTEXITCODE)." }
    & python $Compiler (Join-Path $MiniGuiRoot 'tools/minigui.ml') 'build/minigui.exe' -I $MiniGuiRoot -I $lib --subsystem console
    if ($LASTEXITCODE -ne 0) { throw "MiniGui generator build failed ($LASTEXITCODE)." }
    & python $Compiler src/main.ml "build/$Name" -I src -I $MiniGuiRoot -I (Split-Path -Parent $Compiler) --keep-going --max-errors 160 --subsystem windows
    if ($LASTEXITCODE -ne 0) { throw "MiniIDE build failed ($LASTEXITCODE)." }
}
finally { Pop-Location }
