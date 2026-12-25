# Creates timestamped backups and verifies copied file count.
[CmdletBinding()]
param(
    [Parameter(Mandatory=$true)][string]$Source,
    [Parameter(Mandatory=$true)][string]$Destination
)
$ErrorActionPreference = "Stop"
if (-not (Test-Path -LiteralPath $Source -PathType Container)) { throw "Source directory does not exist." }
$sourcePath = (Resolve-Path -LiteralPath $Source).Path
New-Item -ItemType Directory -Force -Path $Destination | Out-Null
$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$target = Join-Path (Resolve-Path -LiteralPath $Destination).Path "backup-$stamp"
New-Item -ItemType Directory -Path $target | Out-Null
$sourceFiles = @(Get-ChildItem -LiteralPath $sourcePath -File -Recurse)
Copy-Item -LiteralPath (Join-Path $sourcePath '*') -Destination $target -Recurse -Force
$backupFiles = @(Get-ChildItem -LiteralPath $target -File -Recurse)
if ($sourceFiles.Count -ne $backupFiles.Count) { throw "Verification failed: source=$($sourceFiles.Count), backup=$($backupFiles.Count)" }
[pscustomobject]@{Source=$sourcePath; Backup=$target; FilesCopied=$backupFiles.Count; Created=(Get-Date).ToString("o")} |
    ConvertTo-Json | Set-Content -LiteralPath (Join-Path $target "backup-manifest.json") -Encoding UTF8
Write-Host "Backup completed and file count verified: $target" -ForegroundColor Green
