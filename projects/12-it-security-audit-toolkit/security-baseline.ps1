# Read-only local security baseline. Does not change system settings.
[CmdletBinding()]
param([string]$OutputPath = ".\security-baseline.json")
$ErrorActionPreference = "Continue"
$checks = @()
function Add-Check($Name, $Result, $Details) {
    $script:checks += [pscustomobject]@{Name=$Name; Result=$Result; Details=[string]$Details}
}
try {
    $fw = Get-NetFirewallProfile
    Add-Check "Windows Firewall" ($(if (($fw | Where-Object Enabled -eq $false).Count -eq 0) {"PASS"} else {"REVIEW"})) (($fw | ForEach-Object {"$($_.Name)=$($_.Enabled)"}) -join "; ")
} catch { Add-Check "Windows Firewall" "ERROR" $_.Exception.Message }
try {
    $def = Get-MpComputerStatus
    Add-Check "Defender Antivirus" ($(if ($def.AntivirusEnabled -and $def.RealTimeProtectionEnabled) {"PASS"} else {"REVIEW"})) "Antivirus=$($def.AntivirusEnabled); Realtime=$($def.RealTimeProtectionEnabled)"
} catch { Add-Check "Defender Antivirus" "INFO" "Defender status unavailable (edition/permissions)."}
try {
    $updates = Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 1
    Add-Check "Latest installed hotfix" "INFO" "ID=$($updates.HotFixID); Date=$($updates.InstalledOn)"
} catch { Add-Check "Latest installed hotfix" "ERROR" $_.Exception.Message }
$result = [ordered]@{Computer=$env:COMPUTERNAME; CollectedUtc=(Get-Date).ToUniversalTime().ToString("o"); Checks=@($checks)}
$result | ConvertTo-Json -Depth 4 | Set-Content -LiteralPath $OutputPath -Encoding UTF8
$checks | Format-Table -AutoSize
Write-Host "Read-only report saved to $OutputPath"
