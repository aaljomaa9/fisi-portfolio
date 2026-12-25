# Windows System Health Checker
[CmdletBinding()]
param([string]$OutputPath = ".\system-health-report.json")

$ErrorActionPreference = "Stop"
$os = Get-CimInstance Win32_OperatingSystem
$computer = Get-CimInstance Win32_ComputerSystem
$disk = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID, VolumeName,
        @{Name="SizeGB";Expression={[math]::Round($_.Size / 1GB, 2)}},
        @{Name="FreeGB";Expression={[math]::Round($_.FreeSpace / 1GB, 2)}},
        @{Name="FreePercent";Expression={if ($_.Size) {[math]::Round(100 * $_.FreeSpace / $_.Size, 1)} else {0}}}
$report = [ordered]@{
    ComputerName = $env:COMPUTERNAME
    TimestampUtc = (Get-Date).ToUniversalTime().ToString("o")
    Manufacturer = $computer.Manufacturer
    Model = $computer.Model
    User = $env:USERNAME
    OperatingSystem = $os.Caption
    Version = $os.Version
    LastBoot = $os.LastBootUpTime
    TotalMemoryGB = [math]::Round($computer.TotalPhysicalMemory / 1GB, 2)
    UptimeDays = [math]::Round(((Get-Date) - $os.LastBootUpTime).TotalDays, 2)
    Disks = @($disk)
    TopProcesses = @(Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 Name, Id, @{N="MemoryMB";E={[math]::Round($_.WorkingSet64 / 1MB, 1)}})
}
$json = $report | ConvertTo-Json -Depth 5
$json | Set-Content -Path $OutputPath -Encoding utf8
$report.GetEnumerator() | ForEach-Object { "{0}: {1}" -f $_.Key, ($_.Value | Out-String).Trim() }
Write-Host "Report saved to $OutputPath" -ForegroundColor Green
