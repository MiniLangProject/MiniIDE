# SPDX-License-Identifier: Apache-2.0
# Exercise native MiniLang Git code in an isolated repository. Pass -CheckGitInterop to compare with a separately installed Git.
param(
  [Parameter(Mandatory = $true)][string]$Compiler,
  [Parameter(Mandatory = $true)][string]$CompilerInclude,
  [switch]$CheckGitInterop
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
$fixture = Join-Path $env:TEMP ('miniide-git-' + [guid]::NewGuid().ToString('N'))
$baseFixture = $fixture
$shaFixture = Join-Path $env:TEMP ('miniide-git-sha256-' + [guid]::NewGuid().ToString('N'))
$executables = $fixture + '-bin'
$exe = Join-Path $executables 'git_native_test.exe'
$deflateExe = Join-Path $executables 'git_deflate_test.exe'
$hashExe = Join-Path $executables 'git_hash_test.exe'
if ($CheckGitInterop) { $gitExe = (Get-Command git -ErrorAction Stop).Source }

function Invoke-Native([string[]]$arguments) {
  $result = @(& $exe $fixture @arguments)
  if ($LASTEXITCODE -ne 0) { throw "Native Git $($arguments -join ' ') failed: $($result -join '; ')" }
  return $result
}

function Assert-Status([string[]]$expected = @()) {
  $native = @(Invoke-Native @('status'))
  if (($native -join "`n") -cne ($expected -join "`n")) {
    throw "Status mismatch. Actual: $($native -join '; ') / Expected: $($expected -join '; ')"
  }
  if ($CheckGitInterop) {
    $canonical = @(& $gitExe -C $fixture status --porcelain=v1 -uall)
    if ($LASTEXITCODE -ne 0 -or ($native -join "`n") -cne ($canonical -join "`n")) {
      throw 'Native status differs from the external Git implementation.'
    }
  }
}

function Assert-Objects {
  if ($CheckGitInterop) {
    & $gitExe -C $fixture fsck --no-reflogs --no-progress | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'Git rejected native objects.' }
  }
}

function Invoke-OptionalPack {
  if ($CheckGitInterop) {
    & $gitExe -C $fixture gc --prune=now | Out-Null
    if ($LASTEXITCODE -ne 0) { throw 'Git pack fixture failed.' }
  }
}

function Get-TestHead {
  return [IO.File]::ReadAllText((Join-Path $fixture '.git\refs\heads\main')).Trim()
}

try {
  New-Item -ItemType Directory -Path $executables | Out-Null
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
  Invoke-Native @('init') | Out-Null
  [IO.File]::WriteAllText((Join-Path $fixture 'hello.txt'), "old`n")
  Invoke-Native @('stage', (Join-Path $fixture 'hello.txt')) | Out-Null
  Invoke-Native @('commit') | Out-Null

  [IO.File]::WriteAllText((Join-Path $fixture 'hello.txt'), "new`n")
  [IO.File]::WriteAllText((Join-Path $fixture 'added.txt'), "native`n")
  Assert-Status @(' M hello.txt', '?? added.txt')
  Invoke-Native @('stage', (Join-Path $fixture 'hello.txt')) | Out-Null
  Invoke-Native @('stage', (Join-Path $fixture 'added.txt')) | Out-Null
  Assert-Status @('A  added.txt', 'M  hello.txt')
  Invoke-Native @('unstage', 'hello.txt') | Out-Null
  Assert-Status @('A  added.txt', ' M hello.txt')
  Invoke-Native @('stage', (Join-Path $fixture 'hello.txt')) | Out-Null
  $nativeCommit = @(Invoke-Native @('commit'))[0]
  $gitHead = Get-TestHead
  if ($nativeCommit -cne $gitHead) { throw 'Git could not resolve the native commit.' }
  Assert-Objects
  Assert-Status

  [IO.File]::WriteAllText((Join-Path $fixture 'hello.txt'), "latest`n")
  $diff = @(Invoke-Native @('diff', 'hello.txt')) -join "`n"
  if (-not $diff.Contains('+latest')) { throw 'Native working diff did not show the edit.' }
  $history = @(Invoke-Native @('history'))[0]
  if (-not $history.StartsWith($nativeCommit + ' Native MiniLang commit')) { throw 'Native history did not read the commit.' }
  Assert-Status @(' M hello.txt')

  New-Item -ItemType Directory -Force -Path (Join-Path $fixture 'nested') | Out-Null
  [IO.File]::WriteAllBytes((Join-Path $fixture 'nested\empty.dat'), [byte[]]@())
  Invoke-Native @('stage', (Join-Path $fixture 'nested\empty.dat')) | Out-Null
  Assert-Status @(' M hello.txt', 'A  nested/empty.dat')
  Invoke-Native @('commit') | Out-Null
  Assert-Status @(' M hello.txt')

  Remove-Item -LiteralPath (Join-Path $fixture 'added.txt')
  Invoke-Native @('delete', 'added.txt') | Out-Null
  Assert-Status @('D  added.txt', ' M hello.txt')
  Invoke-Native @('commit') | Out-Null
  Assert-Status @(' M hello.txt')

  $packedHead = Get-TestHead
  Invoke-OptionalPack
  Assert-Status @(' M hello.txt')
  $packedHistory = @(Invoke-Native @('history'))[0]
  if (-not $packedHistory.StartsWith($packedHead + ' Native MiniLang commit')) { throw 'Native history could not read packed commits.' }
  Invoke-Native @('stage', (Join-Path $fixture 'hello.txt')) | Out-Null
  Assert-Status @('M  hello.txt')
  Assert-Objects

  $fixture = $shaFixture
  New-Item -ItemType Directory -Force -Path $fixture | Out-Null
  Invoke-Native @('init') | Out-Null
  $config = Join-Path $fixture '.git\config'
  $source = [IO.File]::ReadAllText($config).Replace('repositoryformatversion = 0','repositoryformatversion = 1')
  [IO.File]::WriteAllText($config, $source + "[extensions]`n`tobjectformat = sha256`n")
  [IO.File]::WriteAllText((Join-Path $fixture 'sha.txt'), "sha256`n")
  $shaBlob = @(Invoke-Native @('stage', (Join-Path $fixture 'sha.txt')))[0]
  if ($shaBlob.Length -ne 64) { throw 'Native SHA-256 blob ID has wrong length.' }
  Assert-Status @('A  sha.txt')
  $shaCommit = @(Invoke-Native @('commit'))[0]
  $shaHead = Get-TestHead
  if ($shaCommit -cne $shaHead) { throw 'Git could not resolve native SHA-256 commit.' }
  Assert-Objects
  Assert-Status
  Invoke-OptionalPack
  Assert-Status
  $shaHistory = @(Invoke-Native @('history'))[0]
  if (-not $shaHistory.StartsWith($shaCommit + ' Native MiniLang commit')) { throw 'Native history could not read packed SHA-256 commit.' }
  [IO.File]::WriteAllText((Join-Path $fixture 'concurrent.txt'), "preserved`n")
  $stale = @(Invoke-Native @('stale-save', (Join-Path $fixture 'concurrent.txt')))[0]
  if ($stale -cne 'stale update rejected') { throw 'Concurrent Git index update was not detected.' }
  Assert-Status @('A  concurrent.txt')
  Write-Host '[git] native stage, unstage, delete, commit, status, diff, history and SHA-1/SHA-256 object reads OK'
  if ($CheckGitInterop) { Write-Host '[git] interoperability and pack reads OK' }
}
finally {
  foreach ($target in @($baseFixture, $shaFixture, $executables)) {
    if (Test-Path -LiteralPath $target) {
      $resolved = (Resolve-Path -LiteralPath $target).Path
      if (-not $resolved.StartsWith($env:TEMP, [StringComparison]::OrdinalIgnoreCase)) { throw "Refusing to delete $resolved" }
      Remove-Item -LiteralPath $resolved -Recurse -Force
    }
  }
}
