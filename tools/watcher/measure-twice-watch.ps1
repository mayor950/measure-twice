# Measure Twice watcher for Windows PowerShell 5.1+ (no Python needed).
# Runs whitelisted verification commands when an agent drops .measure-twice\requests\run.request.
# Usage (from the project root):  powershell -NoProfile -ExecutionPolicy Bypass -File tools\watcher\measure-twice-watch.ps1
# Same protocol as measure_twice_watch.py; see tools/watcher/README.md. The request content is never executed.
param([string]$Root = (Get-Location).Path)
$ErrorActionPreference = 'Stop'
[Console]::OutputEncoding = [Text.Encoding]::UTF8
$Root   = (Resolve-Path -LiteralPath $Root).Path
$Base   = Join-Path $Root '.measure-twice'
$ReqDir = Join-Path $Base 'requests'
$LogDir = Join-Path $Base 'logs'
$Cfg    = Get-Content -LiteralPath (Join-Path $Base 'watch.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$Kinds  = @{}; $Cfg.kinds.PSObject.Properties | ForEach-Object { $Kinds[$_.Name] = @($_.Value) }
$Poll   = if ($Cfg.pollSeconds) { [double]$Cfg.pollSeconds } else { 2 }
$StopOnFailure = if ($null -ne $Cfg.stopOnFailure) { [bool]$Cfg.stopOnFailure } else { $true }
$DefaultKind   = if ($Cfg.defaultKind) { [string]$Cfg.defaultKind } else { 'check' }
foreach ($d in @($ReqDir, $LogDir)) { New-Item -ItemType Directory -Force -Path $d | Out-Null }
$Request = Join-Path $ReqDir 'run.request'
$Status  = Join-Path $ReqDir 'status.json'
$NameRe  = '^[A-Za-z0-9_-]{1,40}$'
function Now { (Get-Date).ToString('yyyy-MM-ddTHH:mm:sszzz') }
function Save-Status($obj) {
  $tmp = "$Status.tmp"
  [IO.File]::WriteAllText($tmp, ($obj | ConvertTo-Json -Compress -Depth 5), (New-Object Text.UTF8Encoding $false))
  Move-Item -LiteralPath $tmp -Destination $Status -Force
}
function Invoke-Kind([string]$id, [string]$kind) {
  $log = Join-Path $LogDir "$id.log"; $rel = ".measure-twice/logs/$id.log"; $started = Now; $steps = @()
  Save-Status ([ordered]@{ id = $id; kind = $kind; state = 'running'; startedAt = $started; log = $rel })
  Set-Content -LiteralPath $log -Value '' -Encoding UTF8
  foreach ($cmd in $Kinds[$kind]) {
    Add-Content -LiteralPath $log -Value "`$ $cmd" -Encoding UTF8
    Push-Location -LiteralPath $Root
    try { & cmd.exe /c "$cmd 2>&1" | ForEach-Object { Add-Content -LiteralPath $log -Value $_ -Encoding UTF8 }; $code = $LASTEXITCODE }
    finally { Pop-Location }
    Add-Content -LiteralPath $log -Value "[measure-twice] exit $code" -Encoding UTF8
    $steps += [ordered]@{ cmd = $cmd; exit = $code }
    if ($code -ne 0 -and $StopOnFailure) { break }
  }
  $ok = ($steps.Count -eq $Kinds[$kind].Count) -and -not ($steps | Where-Object { $_.exit -ne 0 })
  $state = if ($ok) { 'done' } else { 'failed' }
  Save-Status ([ordered]@{ id = $id; kind = $kind; state = $state; startedAt = $started; finishedAt = (Now); steps = $steps; log = $rel })
  return $state
}
Write-Host "Measure Twice watcher on $Root" -ForegroundColor Green
Write-Host ("Kinds: " + ($Kinds.Keys -join ', ')); Write-Host 'Leave this window open. Ctrl+C to stop.'
while ($true) {
  Set-Content -LiteralPath (Join-Path $ReqDir 'heartbeat.txt') -Value (Now) -Encoding ASCII
  if (Test-Path -LiteralPath $Request) {
    $line = ((Get-Content -LiteralPath $Request -Raw -Encoding UTF8) -replace '^\uFEFF', '').Trim()
    Remove-Item -LiteralPath $Request -Force
    $parts = @($line -split '\s+' | Where-Object { $_ })
    $id = if ($parts.Count -gt 0) { $parts[0] } else { '' }
    $kind = if ($parts.Count -gt 1) { $parts[1] } else { $DefaultKind }
    if (($id -notmatch $NameRe) -or ($kind -notmatch $NameRe) -or -not $Kinds.ContainsKey($kind)) {
      Save-Status ([ordered]@{ id = $id.Substring(0, [Math]::Min(40, $id.Length)); kind = $kind; state = 'rejected'; finishedAt = (Now); reason = 'invalid id or unknown kind' })
      Write-Host "rejected: $line" -ForegroundColor Yellow
    } else {
      Write-Host "[$(Now)] $id $kind ..." -ForegroundColor Cyan
      $s = Invoke-Kind $id $kind
      Write-Host "[$(Now)] $id -> $s" -ForegroundColor $(if ($s -eq 'done') { 'Green' } else { 'Yellow' })
    }
  }
  Start-Sleep -Seconds $Poll
}
