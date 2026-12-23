# SPDX-License-Identifier: Apache-2.0
param([Parameter(Mandatory)][string]$Server, [Parameter(Mandatory)][string]$CompilerRoot)
$ErrorActionPreference = 'Stop'
$start = [Diagnostics.ProcessStartInfo]::new()
$start.FileName = $Server
$start.Arguments = '--compiler-root "' + $CompilerRoot + '"'
$start.UseShellExecute = $false
$start.CreateNoWindow = $true
$start.RedirectStandardInput = $true
$start.RedirectStandardOutput = $true
$start.StandardOutputEncoding = [Text.UTF8Encoding]::new($false)
$proc = [Diagnostics.Process]::Start($start)
try {
  $reader = $proc.StandardOutput.ReadToEndAsync()
  foreach ($line in Get-Content -LiteralPath (Join-Path $PSScriptRoot 'lsp_requests.jsonl') -Encoding utf8) {
    $payload = [Text.Encoding]::UTF8.GetBytes($line)
    $prefix = [Text.Encoding]::ASCII.GetBytes("Content-Length: " + $payload.Length + [Environment]::NewLine + [Environment]::NewLine)
    $proc.StandardInput.BaseStream.Write($prefix,0,$prefix.Length)
    $proc.StandardInput.BaseStream.Write($payload,0,$payload.Length)
  }
  $proc.StandardInput.Close()
  if (-not $proc.WaitForExit(15000)) { $proc.Kill(); throw 'Language server timed out' }
  $text = $reader.GetAwaiter().GetResult()
  if ($proc.ExitCode -ne 0) { throw "Language server failed ($($proc.ExitCode)) $text" }
  $responses = @{}
  $diagnostics = @()
  foreach ($part in ($text -split 'Content-Length: ') | Where-Object { $_ }) {
    $fields = $part -split '\r\n\r\n',2
    if ([Text.Encoding]::UTF8.GetByteCount($fields[1]) -ne [int]$fields[0]) { throw "Incorrect frame length $part" }
    $message = $fields[1] | ConvertFrom-Json
    if ($message.id) { $responses[[int]$message.id] = $message } else { $diagnostics += $message.params }
  }
  if ($responses[1].result.capabilities.textDocumentSync.change -ne 1 -or
      $responses[2].result.contents.value -notlike '*Summe zweier Zahlen*' -or
      $responses[3].result.activeParameter -ne 1 -or
      $responses[4].result.items[0].label -ne 'trim' -or
      $responses[4].result.items[0].textEdit.range.start.character -ne 29 -or
      $responses[4].result.items[0].textEdit.range.end.character -ne 31 -or
      $responses[5].error.code -ne -32601 -or -not $responses.ContainsKey(6) -or
      $diagnostics.Count -ne 5 -or $diagnostics[1].version -ne 3 -or
      $diagnostics[3].diagnostics[0].range.start.character -ne 9) { throw "Unexpected LSP response $text" }
  Write-Host "Native LSP stdio tests OK"
}
finally { $proc.Dispose() }
