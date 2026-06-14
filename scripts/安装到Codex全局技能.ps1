[CmdletBinding()]
param(
  [switch]$Force
)

$ErrorActionPreference = 'Stop'

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$repoRoot = Split-Path -Parent $scriptDir
$sourceRoot = Join-Path $repoRoot 'skills'

if (-not (Test-Path -LiteralPath $sourceRoot)) {
  throw "Missing skills directory: $sourceRoot"
}

$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME '.codex' }
$targetRoot = Join-Path $codexHome 'skills'
New-Item -ItemType Directory -Force -Path $targetRoot | Out-Null

$resolvedTargetRoot = (Resolve-Path -LiteralPath $targetRoot).Path

Get-ChildItem -LiteralPath $sourceRoot -Directory | ForEach-Object {
  $skillName = $_.Name
  $target = Join-Path $resolvedTargetRoot $skillName

  if (-not ($target.StartsWith($resolvedTargetRoot, [System.StringComparison]::OrdinalIgnoreCase))) {
    throw "Unexpected target path, aborting: $target"
  }

  if (Test-Path -LiteralPath $target) {
    if (-not $Force) {
      throw "Target skill already exists: $target. Use -Force to overwrite."
    }
    Remove-Item -LiteralPath $target -Recurse -Force
  }

  Copy-Item -LiteralPath $_.FullName -Destination $resolvedTargetRoot -Recurse -Force
  Write-Host "Installed: $skillName"
}

Write-Host "Install complete: $resolvedTargetRoot"
