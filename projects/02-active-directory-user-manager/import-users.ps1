# Preview-first AD user import. Requires RSAT ActiveDirectory module.
[CmdletBinding(SupportsShouldProcess=$true, ConfirmImpact="High")]
param(
    [Parameter(Mandatory=$true)][string]$CsvPath,
    [Parameter(Mandatory=$true)][string]$TargetOu,
    [switch]$Apply
)
$ErrorActionPreference = "Stop"
Import-Module ActiveDirectory
if (-not (Test-Path -LiteralPath $CsvPath)) { throw "CSV not found: $CsvPath" }
$users = Import-Csv -LiteralPath $CsvPath
$required = @("GivenName","Surname","SamAccountName","UserPrincipalName")
foreach ($column in $required) {
    if ($column -notin $users[0].PSObject.Properties.Name) { throw "Missing CSV column: $column" }
}
foreach ($u in $users) {
    if ([string]::IsNullOrWhiteSpace($u.SamAccountName) -or [string]::IsNullOrWhiteSpace($u.UserPrincipalName)) {
        Write-Warning "Skipping row with missing account name."
        continue
    }
    $existing = Get-ADUser -Filter "SamAccountName -eq '$($u.SamAccountName.Replace("'","''"))'" -ErrorAction SilentlyContinue
    if ($existing) { Write-Warning "Already exists: $($u.SamAccountName)"; continue }
    $params = @{
        Name = "$($u.GivenName) $($u.Surname)"
        GivenName = $u.GivenName; Surname = $u.Surname
        SamAccountName = $u.SamAccountName
        UserPrincipalName = $u.UserPrincipalName
        Path = $TargetOu; Enabled = $false
        Description = "Created by FISI portfolio lab - enable after review"
    }
    if ($Apply) {
        if ($PSCmdlet.ShouldProcess($u.SamAccountName, "Create disabled AD user")) {
            New-ADUser @params
        }
    } else {
        [pscustomobject]@{Action="WouldCreate"; SamAccountName=$u.SamAccountName; OU=$TargetOu}
    }
}
Write-Host $(if ($Apply) {"Import run completed."} else {"PREVIEW ONLY. Re-run with -Apply after reviewing the plan."})
