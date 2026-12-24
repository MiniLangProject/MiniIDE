# SPDX-License-Identifier: Apache-2.0
# Both fixtures operate on the disposable project created by Test-UiBuildSmoke.
function Test-VulkanChat($hwnd,$p,$projectRoot,$model) {
  [MiniIdeUiSmoke]::PostMessage($hwnd,273,1080,0) | Out-Null
  for ($i=0; $i -lt 100; $i++) {
    $dlg = [MiniIdeUiSmoke]::TopWindowsForPid($p.Id) | Where-Object {
      [MiniIdeUiSmoke]::Text($_) -eq 'AI Assistant Settings'
    } | Select-Object -First 1
    if ($dlg -and [MiniIdeUiSmoke]::GetDlgItem($dlg,1600) -ne 0) { break }
    Start-Sleep -Milliseconds 50
  }
  Assert-True ($i -lt 100) 'Missing assistant settings dialog.'
  $combo = [MiniIdeUiSmoke]::GetDlgItem($dlg,1591)
  Assert-True ([MiniIdeUiSmoke]::SendMessage($combo,334,3,0).ToInt64() -eq 3) 'Vulkan option missing.'
  [MiniIdeUiSmoke]::SendMessageText([MiniIdeUiSmoke]::GetDlgItem($dlg,1594),12,0,[Text.StringBuilder]::new($model)) | Out-Null
  [MiniIdeUiSmoke]::PostMessage($dlg,273,1596,0) | Out-Null
  [MiniIdeUiSmoke]::PostMessage($dlg,273,1600,0) | Out-Null
  for ($i=0; $i -lt 100; $i++) {
    Start-Sleep -Milliseconds 50
    $cfg = Get-Content -LiteralPath (Join-Path $projectRoot '.miniide.cfg') -Raw
    if ($cfg -and $cfg.Contains('ai.provider=minillm-vulkan') -and $cfg.Contains("ai.model=$model") -and $cfg.Contains('ai.enabled=true')) { break }
  }
  Assert-True ($i -lt 100) 'Failed to save the Vulkan model.'
  [MiniIdeUiSmoke]::PostMessage($hwnd,273,1135,0) | Out-Null
  $prompt = 'What is two plus two? Reply only with the number. Do not call tools.'
  [MiniIdeUiSmoke]::SendMessageText([MiniIdeUiSmoke]::GetDlgItem($hwnd,1077),12,0,[Text.StringBuilder]::new($prompt)) | Out-Null
  $timer = [Diagnostics.Stopwatch]::StartNew()
  [MiniIdeUiSmoke]::PostMessage($hwnd,273,1078,0) | Out-Null
  $first = 0
  $send = [MiniIdeUiSmoke]::GetDlgItem($hwnd,1078)
  while ($timer.Elapsed.TotalSeconds -lt 150 -and !$p.HasExited) {
    Start-Sleep -Milliseconds 80
    $text = ''
    foreach ($child in [MiniIdeUiSmoke]::Children($hwnd)) {
      if ([MiniIdeUiSmoke]::ClassName($child) -notlike 'RICHEDIT*') {continue}
      $buf = [Text.StringBuilder]::new(8192)
      [MiniIdeUiSmoke]::SendMessageText($child,13,8192,$buf) | Out-Null
      if ($buf.ToString().Contains($prompt) -or $buf.ToString().Contains('MiniLLM:')) { $text = $buf.ToString(); break }
    }
    if (!$first -and $text -match 'MiniLLM:\s+\S' -and $text.Contains('Inference:')) { $first = $timer.ElapsedMilliseconds }
    if ($text -and [MiniIdeUiSmoke]::Text($send) -eq 'Send') { break }
  }
  Write-Host "[agent] First visible reply after $first ms. $text"
  Assert-True ($text -match 'Inference:\s+Vulkan.+\(vulkan-' -and $first -gt 0) 'No Vulkan inference result.'
  Assert-True ($text -match 'MiniLLM:\s+4\b') 'Unexpected model answer to the arithmetic prompt.'
}

function Start-AgentFixture($projectRoot) {
  $server = [Net.Sockets.TcpListener]::new([Net.IPAddress]::Loopback,0)
  $server.Start()
  @"
ai.enabled=true
ai.provider=openai-compatible
ai.baseUrl=http://127.0.0.1:$($server.LocalEndpoint.Port)/v1
ai.apiKeyMode=direct
ai.apiKey=fixture-only
ai.model=fixture
ai.toolMode=write
ai.includeMiniLangHelp=false
"@ | Add-Content -LiteralPath (Join-Path $projectRoot '.miniide.cfg') -Encoding ascii
  return $server
}

function Test-AgentChat($listener,$hwnd,$p,$projectRoot) {
  $inputBox = [MiniIdeUiSmoke]::GetDlgItem($hwnd,1077)
  $send = [MiniIdeUiSmoke]::GetDlgItem($hwnd,1078)
  function Read-Transcript {
    foreach ($child in [MiniIdeUiSmoke]::Children($hwnd)) {
      if ([MiniIdeUiSmoke]::ClassName($child) -notlike 'RICHEDIT*') {continue}
      $buf = [Text.StringBuilder]::new(8192)
      [MiniIdeUiSmoke]::SendMessageText($child,13,8192,$buf) | Out-Null
      if ($buf.ToString() -match 'MiniLLM|You:') {return $buf.ToString()}
    }
  }
  function Send-Prompt($prompt) {
    [MiniIdeUiSmoke]::SendMessageText($inputBox,12,0,[Text.StringBuilder]::new($prompt)) | Out-Null
    [MiniIdeUiSmoke]::PostMessage($hwnd,273,1078,0) | Out-Null
  }
  function Approve-FixtureDialog($caption,$button) {
    for ($i=0; $i -lt 180; $i++) {
      foreach ($window in [MiniIdeUiSmoke]::TopWindowsForPid($p.Id)) {
        if ([MiniIdeUiSmoke]::Text($window) -ne $caption) {continue}
        $btn = [MiniIdeUiSmoke]::GetDlgItem($window,$button)
        if ($btn -eq 0) {continue}
        [MiniIdeUiSmoke]::PostMessage($btn,245,0,0) | Out-Null
        return
      }
      Start-Sleep -Milliseconds 60
    }
    throw "No $caption dialog. $(Read-Transcript)"
  }
  function Respond($number,$name,$arguments,$expected) {
    for ($i=0; $i -lt 300 -and !$listener.Pending(); $i++) {Start-Sleep -Milliseconds 50}
    if (!$listener.Pending()) {throw "Missing request $number. $(Read-Transcript)"}
    $socket = $listener.AcceptTcpClient()
    try {
      $socket.ReceiveTimeout = 5000
      $stream = $socket.GetStream()
      $headers = ''
      while (!$headers.EndsWith("`r`n`r`n")) {
        $ch = $stream.ReadByte()
        if ($ch -lt 0 -or $headers.Length -gt 16384) {throw 'Bad HTTP headers'}
        $headers += [char]$ch
      }
      Assert-True ($headers -match 'Authorization: Bearer fixture-only') 'Missing fixture key.'
      Assert-True ($headers -match 'Content-Length: (\d+)') 'No request length.'
      $body = [byte[]]::new([int]$Matches[1])
      $pos = 0
      while ($pos -lt $body.Length) {
        $read = $stream.Read($body,$pos,$body.Length-$pos)
        if (!$read) {throw 'Truncated request'}
        $pos += $read
      }
      $json = [Text.Encoding]::UTF8.GetString($body)
      Write-Verbose "Request bytes $($body.Length)"
      try { $request = $json | ConvertFrom-Json -ErrorAction Stop }
      catch { throw "Invalid request ($($body.Length) bytes) ...$($json.Substring([Math]::Max(0,$json.Length-120)))" }
      $tail = $request.messages[-1]
      Assert-True ($tail.content -match $expected) "Unexpected request $number. $($tail.content)"
      if ($number -eq 1) {
        Assert-True ($body.Length -gt 4096 -and $tail.content.EndsWith('Grüße')) 'Large UTF-8 prompt truncated.'
      }
      if ($number -eq 9) {Assert-True ($request.messages.content -contains 'verified') 'Previous answer missing.'}
      if ($name) {
        Assert-True ($request.tools.function.name -contains $name) "Tool missing: $name"
        $delta = @{tool_calls=@(@{index=0;id="call_$number";type='function';function=@{name=$name;arguments=($arguments | ConvertTo-Json -Compress)}})}
        $reason = 'tool_calls'
      } else {
        $delta = @{content='verified'}
        $reason = 'stop'
      }
      $frame = @{choices=@(@{index=0;delta=$delta;finish_reason=$reason})} | ConvertTo-Json -Compress -Depth 10
      $bytes = [Text.Encoding]::UTF8.GetBytes("data: $frame`n`ndata: [DONE]`n`n")
      $header = [Text.Encoding]::ASCII.GetBytes("HTTP/1.1 200 OK`r`nContent-Type: text/event-stream`r`nContent-Length: $($bytes.Length)`r`nConnection: close`r`n`r`n")
      $stream.Write($header,0,$header.Length)
      $stream.Write($bytes,0,$bytes.Length)
      Write-Host "[agent] round $number $name"
    } finally { $socket.Dispose() }
  }
  function Wait-Answer {
    for ($i=0; $i -lt 150; $i++) {
      Start-Sleep -Milliseconds 60
      if ([MiniIdeUiSmoke]::Text($send) -eq 'Send' -and (Read-Transcript) -match 'verified') {return}
    }
    throw "Missing agent reply. $(Read-Transcript)"
  }
  Send-Prompt ('Verify the sample project ' + ('x' * 1600) + ' Grüße')
  Approve-FixtureDialog 'MiniLLM - Remote chat' 6
  Respond 1 miniide_read_project_file @{path='../outside.ml'} 'Verify the sample'
  Respond 2 miniide_read_project_file @{path='.miniide.cfg'} 'Denied'
  Respond 3 miniide_write_project_file @{path='src/rejected.ml';content='must not exist'} 'Denied'
  Approve-FixtureDialog 'MiniLLM - Review change' 2310
  Respond 4 miniide_read_project_file @{path='src/main.ml'} 'User rejected'
  Assert-True (!(Test-Path -LiteralPath "$projectRoot/src/rejected.ml")) 'Declined edit was written.'
  Respond 5 miniide_replace_in_project_file @{path='src/main.ml';old_text='hello from MiniIDE test';new_text='fixture update'} 'hello from MiniIDE test'
  Approve-FixtureDialog 'MiniLLM - Review change' 2311
  Respond 6 miniide_build @{} 'Saved'
  Approve-FixtureDialog 'MiniLLM' 6
  Respond 7 miniide_run_tests @{} 'Build finished: OK'
  Approve-FixtureDialog 'MiniLLM' 6
  Respond 8 '' @{} 'hello from MiniIDE tests'
  Wait-Answer
  Assert-True ((Get-Content -Raw -LiteralPath "$projectRoot/src/main.ml") -match 'fixture update') 'Approved edit missing.'
  Send-Prompt 'Follow-up'
  Respond 9 '' @{} 'Follow-up'
  Wait-Answer
  $editor = [MiniIdeUiSmoke]::Children($hwnd) | Where-Object {
    if ([MiniIdeUiSmoke]::ClassName($_) -notlike 'RICHEDIT*') { return $false }
    $buf = [Text.StringBuilder]::new(8192)
    [MiniIdeUiSmoke]::SendMessageText($_,13,8192,$buf) | Out-Null
    $buf.ToString().StartsWith('function main(args)') -and $buf.ToString().Contains('fixture update')
  } | Select-Object -First 1
  Assert-True ($null -ne $editor) 'The editor did not reflect the approved change.'
  [MiniIdeUiSmoke]::SendMessage($editor,177,0,0) | Out-Null
  [MiniIdeUiSmoke]::SendMessageText($editor,194,1,[Text.StringBuilder]::new("// unsaved draft`n")) | Out-Null
  Start-Sleep -Milliseconds 300
  Send-Prompt 'Check my draft'
  Respond 10 miniide_read_project_file @{path='src/main.ml'} 'Check my draft'
  Respond 11 miniide_write_project_file @{path='src/main.ml';content='must not overwrite'} 'unsaved draft'
  Respond 12 miniide_run_tests @{} 'Blocked: unsaved'
  Respond 13 '' @{} 'Blocked: ask the user to save'
  Wait-Answer
  Assert-True ((Get-Content -Raw -LiteralPath "$projectRoot/src/main.ml") -notmatch 'unsaved draft|must not overwrite') 'Dirty tab was saved.'
  Send-Prompt 'Cancel me'
  for ($i=0; $i -lt 100 -and !$listener.Pending(); $i++) {Start-Sleep -Milliseconds 50}
  Assert-True ($listener.Pending() -and [MiniIdeUiSmoke]::Text($send) -eq 'Stop') 'Missing Stop action.'
  [MiniIdeUiSmoke]::PostMessage($hwnd,273,1078,0) | Out-Null
  Start-Sleep -Milliseconds 800
  Assert-True ((Read-Transcript) -match 'Stopped') 'Cancellation failed.'
  [MiniIdeUiSmoke]::PostMessage($hwnd,273,1784,0) | Out-Null
  Start-Sleep -Milliseconds 250
  Assert-True ((Read-Transcript) -notmatch 'verified') 'New chat kept prior transcript.'
}
