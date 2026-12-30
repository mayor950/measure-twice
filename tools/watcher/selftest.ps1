# Self-test for the Measure Twice watchers. Starts a watcher on a throw-away project, sends four requests, checks the results.
# Usage: powershell -NoProfile -ExecutionPolicy Bypass -File tools\watcher\selftest.ps1          (PowerShell watcher)
#        powershell -NoProfile -ExecutionPolicy Bypass -File tools\watcher\selftest.ps1 -Python  (Python watcher)
param([switch]$Python)
$ErrorActionPreference = 'Stop'
$here = $PSScriptRoot
$proj = Join-Path ([IO.Path]::GetTempPath()) ('measure-twice-selftest-' + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Force -Path (Join-Path $proj '.measure-twice') | Out-Null
[IO.File]::WriteAllText((Join-Path $proj '.measure-twice\watch.json'), '{"kinds":{"check":["echo lint-ok","echo tests-pass"],"bad":["exit 3","echo never"]},"pollSeconds":0.3}')
if ($Python) { $p = Start-Process python -ArgumentList @("`"$here\measure_twice_watch.py`"", "`"$proj`"") -PassThru -WindowStyle Hidden }
else { $p = Start-Process powershell -ArgumentList @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', "`"$here\measure-twice-watch.ps1`"", '-Root', "`"$proj`"") -PassThru -WindowStyle Hidden }
$req = Join-Path $proj '.measure-twice\requests\run.request'
$st = Join-Path $proj '.measure-twice\requests\status.json'
$hb = Join-Path $proj '.measure-twice\requests\heartbeat.txt'
function Ask([string]$line, [string]$id) {
  [IO.File]::WriteAllText($req, $line)
  for ($i = 0; $i -lt 120; $i++) {
    Start-Sleep -Milliseconds 250
    if (Test-Path -LiteralPath $st) {
      try { $s = Get-Content -LiteralPath $st -Raw | ConvertFrom-Json } catch { continue }
      if ($s.id -eq $id -and $s.state -ne 'running') { return $s }
    }
  }
  return $null
}
$results = @()
try {
  for ($i = 0; $i -lt 60 -and -not (Test-Path -LiteralPath $hb); $i++) { Start-Sleep -Milliseconds 250 }
  if (-not (Test-Path -LiteralPath $hb)) { throw 'watcher did not start (no heartbeat after 15 s)' }
  $r = Ask 't01-1 check' 't01-1';   $results += ,@('whitelisted kind runs',        ($r -and $r.state -eq 'done' -and @($r.steps).Count -eq 2))
  $r = Ask 't02-1 bad' 't02-1';     $results += ,@('failing step stops the run',   ($r -and $r.state -eq 'failed' -and @($r.steps).Count -eq 1))
  $r = Ask 'x&del check' 'x&del';   $results += ,@('bad id is rejected',           ($r -and $r.state -eq 'rejected'))
  $r = Ask 't04-1 deploy' 't04-1';  $results += ,@('unknown kind is rejected',     ($r -and $r.state -eq 'rejected'))
} finally {
  try { Stop-Process -Id $p.Id -Force } catch { }
  Start-Sleep -Milliseconds 500
  Remove-Item -LiteralPath $proj -Recurse -Force -ErrorAction SilentlyContinue
}
$fail = 0
foreach ($x in $results) { if ($x[1]) { Write-Host ('PASS  ' + $x[0]) -ForegroundColor Green } else { Write-Host ('FAIL  ' + $x[0]) -ForegroundColor Red; $fail++ } }
if ($results.Count -lt 4) { $fail++ }
Write-Host ''
if ($fail -eq 0) { Write-Host 'All watcher checks passed.' -ForegroundColor Green; exit 0 } else { Write-Host "$fail check(s) failed." -ForegroundColor Red; exit 1 }
