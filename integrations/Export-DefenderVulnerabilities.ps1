<#
.SYNOPSIS
  Exports software vulnerabilities by device from Defender for Endpoint and builds a work list by product. Read-only.
.DESCRIPTION
  Uses the managed identity in Azure Automation, or a token from the signed-in Az session.
  Never pass a client secret on the command line.
.EXAMPLE
  ./Export-DefenderVulnerabilities.ps1 -Severity Critical, High -OutputFolder ./output
.EXAMPLE
  ./Export-DefenderVulnerabilities.ps1 -UseManagedIdentity
.NOTES
  Application permission: Vulnerability.Read.All. Delegated permission: Vulnerability.Read.
  Module: Az.Accounts. API limits: 30 calls per minute, 1,000 per hour.
#>
#Requires -Version 7.0
[CmdletBinding()]
param(
    [ValidateSet('Critical', 'High', 'Medium', 'Low')][string[]]$Severity = @('Critical', 'High'),
    [ValidateRange(100, 200000)][int]$PageSize = 50000,
    [string]$OutputFolder = './output',
    [switch]$UseManagedIdentity
)
$ErrorActionPreference = 'Stop'
$null = New-Item -ItemType Directory -Path $OutputFolder -Force

# Managed identity in Azure Automation, or your own sign-in on a workstation.
if ($UseManagedIdentity) { $null = Connect-AzAccount -Identity }
elseif (-not (Get-AzContext)) { $null = Connect-AzAccount }
$token = (Get-AzAccessToken -ResourceUrl 'https://api.securitycenter.microsoft.com' -AsSecureString).Token

# Read page by page. nextLink is empty on the last page.
$uri = "https://api.security.microsoft.com/api/machines/SoftwareVulnerabilitiesByMachine?pageSize=$PageSize"
$rows = [System.Collections.Generic.List[object]]::new()
do {
    $page = Invoke-RestMethod -Uri $uri -Authentication Bearer -Token $token -MaximumRetryCount 5 -RetryIntervalSec 30
    foreach ($item in $page.value) { if ($item.vulnerabilitySeverityLevel -in $Severity) { $rows.Add($item) } }
    $uri = $page.'@odata.nextLink'
    if ($uri) { Start-Sleep -Seconds 2 }
} while ($uri)

$stamp = Get-Date -Format 'yyyyMMdd'
$rows | Select-Object deviceId, deviceName, osPlatform, softwareVendor, softwareName, softwareVersion, cveId, vulnerabilitySeverityLevel, cvssScore, exploitabilityLevel, recommendedSecurityUpdate |
    Export-Csv "$OutputFolder/$stamp-vulnerabilities.csv" -NoTypeInformation

# One row per product. Owner and DueDate stay empty for the weekly review.
$work = $rows | Group-Object softwareVendor, softwareName | ForEach-Object {
    [pscustomobject]@{
        Product  = $_.Name
        Devices  = @($_.Group.deviceId | Sort-Object -Unique).Count
        Cves     = @($_.Group.cveId | Sort-Object -Unique).Count
        MaxCvss  = ($_.Group.cvssScore | Measure-Object -Maximum).Maximum
        Critical = @($_.Group | Where-Object vulnerabilitySeverityLevel -EQ 'Critical').Count
        Owner    = ''
        DueDate  = ''
    }
} | Sort-Object Critical, Devices -Descending
$work | Export-Csv "$OutputFolder/$stamp-worklist.csv" -NoTypeInformation
$work | Select-Object -First 10 | Format-Table -AutoSize
Write-Host "Records: $($rows.Count). Files are in $OutputFolder."
