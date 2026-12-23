# SPDX-License-Identifier: Apache-2.0
[CmdletBinding()]
param([string]$MiniGuiRoot = "$PSScriptRoot\..\..\MiniGui")
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $MiniGuiRoot).Path
if (!(Test-Path -LiteralPath (Join-Path $root 'MiniGuiLib\presentation.ml2'))) {
    throw "Expected a MiniGui 0.4.0 checkout or release at $root."
}
$source = Join-Path $root 'build\native\windows-x64\minigui_extra.dll'
if (!(Test-Path -LiteralPath $source)) {
    & (Join-Path $root 'native\windows\build.ps1')
}
$build = Join-Path $PSScriptRoot '..\build'
New-Item -ItemType Directory -Force -Path $build | Out-Null
$target = Join-Path $build 'minigui_extra.dll'
if (!(Test-Path -LiteralPath $target) -or (Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
    Copy-Item -LiteralPath $source -Destination $target -Force
}
