# Read-only GPO inventory for a lab domain. Requires RSAT ActiveDirectory and GroupPolicy modules.
[CmdletBinding()]
param([string]$OutputPath = '.\\gpo-inventory.csv')
$ErrorActionPreference = 'Stop'
Import-Module ActiveDirectory
Import-Module GroupPolicy
$domain = Get-ADDomain
$report = foreach ($gpo in Get-GPO -All | Sort-Object DisplayName) {
    [pscustomobject]@{
        Domain = $domain.DNSRoot
        DisplayName = $gpo.DisplayName
        Id = $gpo.Id
        Status = $gpo.GpoStatus
        Created = $gpo.CreationTime
        Modified = $gpo.ModificationTime
        Owner = $gpo.Owner
        ComputerVersion = $gpo.Computer.DSVersion
        UserVersion = $gpo.User.DSVersion
    }
}
$report | Export-Csv -NoTypeInformation -Encoding UTF8 -Path $OutputPath
Write-Host "Exported $($report.Count) GPOs to $OutputPath"
