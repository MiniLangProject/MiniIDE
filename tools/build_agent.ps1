# SPDX-License-Identifier: Apache-2.0
param([string]$Compiler, [string]$Output, [string]$RepositoryRoot = $env:MINILLM_ROOT,
      [ValidateSet('All','CPU','Vulkan')][string]$Backend = 'All')
$ErrorActionPreference = 'Stop'
if (!$RepositoryRoot) { $RepositoryRoot = "$PSScriptRoot\..\..\MiniLLM" }
$RepositoryRoot = (Resolve-Path -LiteralPath $RepositoryRoot).Path
$Compiler = (Resolve-Path -LiteralPath $Compiler).Path
$CompilerRoot = Split-Path -Parent (Split-Path -Parent $Compiler)
$Output = (Resolve-Path -LiteralPath $Output).Path
$importRoot = Join-Path $Output 'agent-imports'
$standard = Join-Path $importRoot 'std'
New-Item -ItemType Directory -Force -Path $standard | Out-Null
Copy-Item -Path (Join-Path $CompilerRoot 'std/*') -Destination $standard -Recurse -Force
Copy-Item -Path (Join-Path $RepositoryRoot 'std/*.ml') -Destination $standard -Force
# MiniLLM 1.0 uses an FFI wstr for the full JSON payload. MiniLang 1.3.37
# truncates that buffer at 4048 characters. Use the runtime UTF-8 bytes with
# the same trailing NUL expected by postJson. Only adapt the staged copy.
$transport = Join-Path $standard 'llm_remote.ml'
$source = [IO.File]::ReadAllText($transport)
$legacy = 'data = try(_utf8(payload, MAX_RESPONSE_BYTES))'
if ($source.Contains($legacy)) {
    $utf8 = @'
data = raw.concat(bytes(payload), bytes(1,0))
    if len(data) > MAX_RESPONSE_BYTES then return this._fail("Request too large.") end if
'@
    [IO.File]::WriteAllText($transport, $source.Replace($legacy, $utf8))
}
$source = [IO.File]::ReadAllText((Join-Path $RepositoryRoot 'kernels/generation.cl'))
$literal = ConvertTo-Json -InputObject $source -Compress
[IO.File]::WriteAllText((Join-Path $standard 'llm_generation_source.ml'), "package std.llm_generation_source`nfunction source() return $literal end function`n")
$assets = @('generators.csv', 'nemotron-assets.csv') | ForEach-Object {
  [IO.File]::ReadAllText((Join-Path $RepositoryRoot "scripts/$_")).Replace("`r`n", "`n").TrimEnd()
}
$assets = $assets -join "`n"
$literal = ConvertTo-Json -InputObject $assets -Compress
[IO.File]::WriteAllText((Join-Path $standard 'llm_generator_assets.ml'), "package std.llm_generator_assets`nfunction csv() return $literal end function`n")

& "$RepositoryRoot/scripts/windows/build-model-plugins.ps1" -Compiler $Compiler -Imports $importRoot -Output $Output
$options = @('-I', "$PSScriptRoot/../src", '-I', $importRoot, '--no-object-pipeline', '--gc-concurrent', '--gc-limit', '256m', '--heap-reserve', '80g')
if ($Backend -ne 'CPU') {
    & $Compiler "$PSScriptRoot/miniide_agent.ml" "$Output/miniide_agent_vulkan.exe" @options '-DMLLM_MINILANG_VULKAN=1'
    if ($LASTEXITCODE) { throw 'MiniLLM Vulkan agent compilation failed.' }
}
if ($Backend -ne 'Vulkan') {
    & $Compiler "$PSScriptRoot/miniide_agent.ml" "$Output/miniide_agent.exe" @options
    if ($LASTEXITCODE) { throw 'MiniLLM CPU agent compilation failed.' }
}
