# SPDX-License-Identifier: Apache-2.0
[CmdletBinding()]
param(
    [string]$MiniGuiRoot = "$PSScriptRoot\..\..\MiniGui",
    [string]$Compiler,
    [string]$MiniPixelsRoot = $env:MINIPIXELS_ROOT,
    [ValidateSet('All','CPU','Vulkan')][string]$AgentBackend = 'All',
    [ValidatePattern('^[a-zA-Z0-9_-]+\.exe$')][string]$Name = 'MiniIDE.exe',
    [switch]$ToolsOnly
)
$ErrorActionPreference = 'Stop'
if (!$Compiler) {
    $lib = $env:MINILANG_ROOT
    if (!$lib) { $lib = "$PSScriptRoot\..\..\MiniLangCompilerML" }
    $Compiler = Join-Path $lib 'build\mlc_win64.exe'
}
$Compiler = (Resolve-Path -LiteralPath $Compiler).Path
$lib = Split-Path -Parent (Split-Path -Parent $Compiler)
$MiniGuiRoot = (Resolve-Path -LiteralPath $MiniGuiRoot).Path
if (!$MiniPixelsRoot) { $MiniPixelsRoot = "$PSScriptRoot\..\..\MiniPixels" }
& "$PSScriptRoot\prepare_minigui.ps1" -MiniGuiRoot $MiniGuiRoot
function Build-MiniIdeProgram([string]$Source, [string]$Target, [string[]]$Options = @()) {
    $pipeline = if ($Source -eq "src/main.ml") { "--object-pipeline" } else { "--no-object-pipeline" }
    & $Compiler $Source "build/$Target" -I src -I $MiniGuiRoot -I $lib $pipeline @Options
    if ($LASTEXITCODE -ne 0) { throw "$Target build failed ($LASTEXITCODE)." }
}
Push-Location "$PSScriptRoot\.."
try {
    Build-MiniIdeProgram (Join-Path $lib 'tools/mlfmt.ml') 'mlfmt.exe'
    Build-MiniIdeProgram (Join-Path $MiniGuiRoot 'tools/minigui.ml') 'minigui.exe'
    Build-MiniIdeProgram 'tools/minilang_lsp.ml' 'minilang_lsp.exe'
    Build-MiniIdeProgram 'tools/miniide_debug.ml' 'miniide_debug.exe'
    Build-MiniIdeProgram 'tools/miniide_git.ml' 'miniide_git.exe'
    & "$PSScriptRoot/build_agent.ps1" -Compiler $Compiler -Output build -Backend $AgentBackend
    $audio = Join-Path $MiniPixelsRoot 'build/native-audio/windows-x64/minipixels_audio.dll'
    if ((Test-Path -LiteralPath $audio) -and (Test-Path -LiteralPath (Join-Path $MiniPixelsRoot 'src/minipixels/tools/generator.ml'))) {
        Copy-Item -LiteralPath $audio -Destination 'build/minipixels_audio.dll' -Force
        Build-MiniIdeProgram 'tools/miniide_pixels.ml' 'miniide_pixels.exe' @('-I', (Join-Path $MiniPixelsRoot 'src'))
    } else {
        Write-Warning 'Optional MiniPixels SDK or native audio runtime missing. Skipping MiniPixels adapter.'
    }
    if (!$ToolsOnly) {
        Build-MiniIdeProgram 'src/main.ml' $Name @('--keep-going','--max-errors','160','--subsystem','windows')
    }
}
finally { Pop-Location }
