# SPDX-License-Identifier: Apache-2.0
# Exercise native MiniLang Git code in an isolated repository. Git CLI is an oracle only.
param(
  [Parameter(Mandatory = $true)][string]$Compiler,
  [Parameter(Mandatory = $true)][string]$CompilerInclude
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$fixture = Join-Path $env:TEMP ('miniide-git-' + [guid]::NewGuid().ToString('N'))
$baseFixture = $fixture
$shaFixture = Join-Path $env:TEMP ('miniide-git-sha256-' + [guid]::NewGuid().ToString('N'))
$exe = Join-Path $root 'build\git_native_test.exe'
$deflateExe = Join-Path $root 'build\git_deflate_test.exe'
$hashExe = Join-Path $root 'build\git_hash_test.exe'
$gitExe = (Get-Command git -ErrorAction Stop).Source

function Invoke-Native([string[]]$arguments) {
  $result = @(& $exe $fixture @arguments)
  if ($LASTEXITCODE -ne 0) { throw "Native Git $($arguments -join ' ') failed: $($result -join '; ')" }
  return $result
}

function Assert-Status {
  $native = @(Invoke-Native @('status'))
  $canonical = @(& $gitExe -C $fixture status --porcelain=v1 -uall)
  if ($LASTEXITCODE -ne 0) { throw 'Git status oracle failed.' }
  if (($native -join "`n") -cne ($canonical -join "`n")) {
    throw "Status mismatch. Native: $($native -join '; ') / Git: $($canonical -join '; ')"
  }
}

try {
  & $Compiler (Join-Path $root 'tests\git_hash_test.ml') $hashExe -I (Join-Path $root 'src') -I $CompilerInclude --subsystem console | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Native Git hash test did not compile.' }
  & $hashExe | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Native Git hash test failed.' }
  & $Compiler (Join-Path $root 'tests\git_deflate_test.ml') $deflateExe -I (Join-Path $root 'src') -I $CompilerInclude --subsystem console | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Native Git Deflate test did not compile.' }
  & $deflateExe | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Native Git Deflate test failed.' }
  & $Compiler (Join-Path $root 'tests\git_native_test.ml') $exe -I (Join-Path $root 'src') -I $CompilerInclude --subsystem console | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Native Git test driver did not compile.' }
  New-Item -ItemType Directory -Force -Path $fixture | Out-Null
  & $gitExe init -b main $fixture | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Git fixture initialization failed.' }
  & $gitExe -C $fixture config user.name 'MiniIDE Test'
  & $gitExe -C $fixture config user.email 'miniide@example.invalid'
  [IO.File]::WriteAllText((Join-Path $fixture 'hello.txt'), "old`n")
  & $gitExe -C $fixture add hello.txt
  & $gitExe -C $fixture commit -m initial | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Initial Git fixture commit failed.' }

  [IO.File]::WriteAllText((Join-Path $fixture 'hello.txt'), "new`n")
  [IO.File]::WriteAllText((Join-Path $fixture 'added.txt'), "native`n")
  Assert-Status
  Invoke-Native @('stage', (Join-Path $fixture 'hello.txt')) | Out-Null
  Invoke-Native @('stage', (Join-Path $fixture 'added.txt')) | Out-Null
  Assert-Status
  Invoke-Native @('unstage', 'hello.txt') | Out-Null
  Assert-Status
  Invoke-Native @('stage', (Join-Path $fixture 'hello.txt')) | Out-Null
  $nativeCommit = @(Invoke-Native @('commit'))[0]
  $gitHead = @(& $gitExe -C $fixture rev-parse HEAD)[0]
  if ($nativeCommit -cne $gitHead) { throw 'Git could not resolve the native commit.' }
  & $gitExe -C $fixture fsck --no-reflogs --no-progress | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Git rejected native objects.' }
  Assert-Status

  [IO.File]::WriteAllText((Join-Path $fixture 'hello.txt'), "latest`n")
  $diff = @(Invoke-Native @('diff', 'hello.txt')) -join "`n"
  if (-not $diff.Contains('+latest')) { throw 'Native working diff did not show the edit.' }
  $history = @(Invoke-Native @('history'))[0]
  if (-not $history.StartsWith($nativeCommit + ' Native MiniLang commit')) { throw 'Native history did not read the commit.' }
  Assert-Status

  New-Item -ItemType Directory -Force -Path (Join-Path $fixture 'nested') | Out-Null
  [IO.File]::WriteAllBytes((Join-Path $fixture 'nested\empty.dat'), [byte[]]@())
  Invoke-Native @('stage', (Join-Path $fixture 'nested\empty.dat')) | Out-Null
  Assert-Status
  Invoke-Native @('commit') | Out-Null
  Assert-Status

  Remove-Item -LiteralPath (Join-Path $fixture 'added.txt')
  Invoke-Native @('delete', 'added.txt') | Out-Null
  Assert-Status
  Invoke-Native @('commit') | Out-Null
  Assert-Status

  & $gitExe -C $fixture gc --prune=now | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Git pack fixture failed.' }
  Assert-Status
  $packedHistory = @(Invoke-Native @('history'))[0]
  $packedHead = @(& $gitExe -C $fixture rev-parse HEAD)[0]
  if (-not $packedHistory.StartsWith($packedHead + ' Native MiniLang commit')) { throw 'Native history could not read packed commits.' }
  Invoke-Native @('stage', (Join-Path $fixture 'hello.txt')) | Out-Null
  Assert-Status
  & $gitExe -C $fixture fsck --no-reflogs --no-progress | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Git rejected native objects after pack reading.' }

  $fixture = $shaFixture
  New-Item -ItemType Directory -Force -Path $fixture | Out-Null
  & $gitExe init --object-format=sha256 -b main $fixture | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'SHA-256 Git fixture initialization failed.' }
  & $gitExe -C $fixture config user.name 'MiniIDE Test'
  & $gitExe -C $fixture config user.email 'miniide@example.invalid'
  [IO.File]::WriteAllText((Join-Path $fixture 'sha.txt'), "sha256`n")
  $shaBlob = @(Invoke-Native @('stage', (Join-Path $fixture 'sha.txt')))[0]
  if ($shaBlob.Length -ne 64) { throw 'Native SHA-256 blob ID has wrong length.' }
  Assert-Status
  $shaCommit = @(Invoke-Native @('commit'))[0]
  $shaHead = @(& $gitExe -C $fixture rev-parse HEAD)[0]
  if ($shaCommit -cne $shaHead) { throw 'Git could not resolve native SHA-256 commit.' }
  & $gitExe -C $fixture fsck --no-reflogs --no-progress | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'Git rejected native SHA-256 objects.' }
  Assert-Status
  & $gitExe -C $fixture gc --prune=now | Out-Null
  if ($LASTEXITCODE -ne 0) { throw 'SHA-256 pack fixture failed.' }
  Assert-Status
  $shaHistory = @(Invoke-Native @('history'))[0]
  if (-not $shaHistory.StartsWith($shaCommit + ' Native MiniLang commit')) { throw 'Native history could not read packed SHA-256 commit.' }
  [IO.File]::WriteAllText((Join-Path $fixture 'concurrent.txt'), "preserved`n")
  $stale = @(Invoke-Native @('stale-save', (Join-Path $fixture 'concurrent.txt')))[0]
  if ($stale -cne 'stale update rejected') { throw 'Concurrent Git index update was not detected.' }
  Assert-Status
  $stagedNames = @(& $gitExe -C $fixture diff --cached --name-only)
  if ($stagedNames -cnotcontains 'concurrent.txt') { throw 'The newer Git index change was lost.' }
  Write-Host '[git] native stage, unstage, delete, commit, status, diff, history, and SHA-1/SHA-256 pack reads OK'
}
finally {
  foreach ($target in @($baseFixture, $shaFixture)) {
    if (Test-Path -LiteralPath $target) {
      $resolved = (Resolve-Path -LiteralPath $target).Path
      if (-not $resolved.StartsWith($env:TEMP, [StringComparison]::OrdinalIgnoreCase)) { throw "Refusing to delete $resolved" }
      Remove-Item -LiteralPath $resolved -Recurse -Force
    }
  }
}
