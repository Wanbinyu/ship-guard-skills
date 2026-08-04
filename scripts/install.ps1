param([switch]$Project, [switch]$Claude, [switch]$All)
$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Src = Join-Path $Root "skills"
function Copy-Skills([string]$Dest) {
  New-Item -ItemType Directory -Force -Path $Dest | Out-Null
  Get-ChildItem -Directory $Src | ForEach-Object {
    $t = Join-Path $Dest $_.Name
    if (Test-Path $t) { Remove-Item -Recurse -Force $t }
    Copy-Item -Recurse $_.FullName $t
    Write-Host "  + $($_.Name)"
  }
}
if (-not $Project -and -not $Claude -and -not $All) { $Claude = $true }
Write-Host "ship-guard-skills installer"
if ($Claude -or $All) { Copy-Skills (Join-Path $env:USERPROFILE ".claude\skills") }
if ($All) {
  Copy-Skills (Join-Path $env:USERPROFILE ".agents\skills")
  Copy-Skills (Join-Path $env:USERPROFILE ".cursor\skills")
}
if ($Project) {
  foreach ($r in @(".claude\skills",".agents\skills",".cursor\skills")) {
    Copy-Skills (Join-Path (Get-Location).Path $r)
  }
}
Write-Host "Done. Restart Claude Code."
