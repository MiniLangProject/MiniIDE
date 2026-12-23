# Copyright 2026 MiniLang Project
# SPDX-License-Identifier: Apache-2.0

[CmdletBinding()]
param([string]$MiniDoc, [string]$CompilerRoot, [switch]$Check)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$repo = [IO.Path]::GetFullPath((Split-Path -Parent $PSScriptRoot))
$workspace = Split-Path -Parent $repo

if ([string]::IsNullOrWhiteSpace($MiniDoc)) {
    $MiniDoc = @($env:MINIDOC_EXE, (Join-Path $workspace 'MiniDoc\build\minidoc.exe')) |
        Where-Object { -not [string]::IsNullOrWhiteSpace($_) -and (Test-Path -LiteralPath $_ -PathType Leaf) } |
        Select-Object -First 1
}
if ([string]::IsNullOrWhiteSpace($MiniDoc)) { throw 'MiniDoc was not found. Pass -MiniDoc or set MINIDOC_EXE.' }
$versionText = (& $MiniDoc --version | Out-String).Trim()
if ($LASTEXITCODE -ne 0) { throw "MiniDoc could not report its version: $MiniDoc" }
$versionMatch = [regex]::Match($versionText, 'MiniDoc\s+(\d+\.\d+\.\d+)')
if (-not $versionMatch.Success -or [version]$versionMatch.Groups[1].Value -lt [version]'0.5.0') {
    throw "MiniIDE API documentation requires MiniDoc 0.5.0 or newer; found '$versionText'. Update the sibling MiniDoc build or pass -MiniDoc."
}
if ([string]::IsNullOrWhiteSpace($CompilerRoot)) {
    $releases = @(Get-ChildItem -LiteralPath $workspace -Directory -Filter 'release_*_ml' |
        Where-Object { $_.Name -match '^release_(\d+)_(\d+)_(\d+)_ml$' } |
        Sort-Object { [version]($_.Name -replace '^release_(\d+)_(\d+)_(\d+)_ml$', '$1.$2.$3') } -Descending |
        ForEach-Object { $_.FullName })
    $CompilerRoot = @($env:MINILANG_ROOT) + $releases + @((Join-Path $workspace 'MiniLangCompilerML'), (Join-Path $workspace 'MiniLangCompilerPy')) |
        Where-Object { -not [string]::IsNullOrWhiteSpace($_) -and (Test-Path -LiteralPath (Join-Path $_ 'std') -PathType Container) } |
        Select-Object -First 1
}
if ([string]::IsNullOrWhiteSpace($CompilerRoot)) { throw 'MiniLang compiler root was not found. Pass -CompilerRoot or set MINILANG_ROOT.' }

$arguments = @('--config', (Join-Path $repo 'minidoc.toml'), '-I', ([IO.Path]::GetFullPath($CompilerRoot)))
if ($Check) { $arguments += '--check' }
Push-Location $repo
try {
    & $MiniDoc @arguments
    if ($LASTEXITCODE -ne 0) { throw "MiniDoc failed with exit code $LASTEXITCODE." }
}
finally { Pop-Location }
