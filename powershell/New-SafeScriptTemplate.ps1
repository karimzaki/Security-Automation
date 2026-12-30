<#
.SYNOPSIS
  Template for a security change script. Example: disable accounts with no recent sign-in.
.DESCRIPTION
  Without -Apply it writes a plan only. With -Apply it saves the previous state, checks the change limit,
  asks for confirmation and records one result per object.
.EXAMPLE
  ./New-SafeScriptTemplate.ps1 -InactiveDays 120
.EXAMPLE
  ./New-SafeScriptTemplate.ps1 -InactiveDays 120 -MaximumChanges 25 -Apply
.NOTES
  Plan scopes: User.Read.All, AuditLog.Read.All. Apply scope: User.EnableDisableAccount.All.
  Sign-in activity needs Entra ID P1. Review service, shared and emergency accounts before applying.
#>
[CmdletBinding(SupportsShouldProcess, ConfirmImpact = 'High')]
param(
    [ValidateRange(30, 1000)][int]$InactiveDays = 120,
    [ValidateRange(1, 1000)][int]$MaximumChanges = 25,
    [string[]]$ExcludeUserId = @(),
    [string]$OutputFolder = './output',
    [switch]$Apply
)
$ErrorActionPreference = 'Stop'
$run = Get-Date -Format 'yyyyMMdd-HHmmss'
$null = New-Item -ItemType Directory -Path $OutputFolder -Force

# --- Block 1: read -----------------------------------------------------------
$scopes = @('User.Read.All', 'AuditLog.Read.All')
if ($Apply) { $scopes += 'User.EnableDisableAccount.All' }
Connect-MgGraph -Scopes $scopes -NoWelcome
$limit = (Get-Date).ToUniversalTime().AddDays(-$InactiveDays)
$users = Get-MgUser -All -Filter "accountEnabled eq true and userType eq 'Member'" -Property Id, UserPrincipalName, CreatedDateTime, AccountEnabled, SignInActivity

# --- Block 2: plan -----------------------------------------------------------
$plan = @($users | Where-Object {
    $last = @($_.SignInActivity.LastSignInDateTime, $_.SignInActivity.LastNonInteractiveSignInDateTime | Where-Object { $_ }) | Sort-Object | Select-Object -Last 1
    $reference = if ($last) { $last } else { $_.CreatedDateTime }
    $_.Id -notin $ExcludeUserId -and $reference -and $reference -lt $limit
} | Select-Object Id, UserPrincipalName, CreatedDateTime, AccountEnabled, @{ n = 'LastSignIn'; e = { $_.SignInActivity.LastSignInDateTime } })

$plan | Export-Csv "$OutputFolder/$run-before.csv" -NoTypeInformation
Write-Host "Planned changes: $($plan.Count) of $(@($users).Count) enabled member accounts"
if (-not $Apply) { Write-Host "Plan only. Review $OutputFolder/$run-before.csv, then use -Apply."; return }
if ($plan.Count -eq 0) { return }
if ($plan.Count -gt $MaximumChanges) { throw "Plan has $($plan.Count) changes. The limit is $MaximumChanges. Nothing was changed." }

# --- Block 3: change ---------------------------------------------------------
$results = foreach ($item in $plan) {
    $state = 'Skipped'
    $message = ''
    if ($PSCmdlet.ShouldProcess($item.UserPrincipalName, 'Disable account')) {
        try { Update-MgUser -UserId $item.Id -AccountEnabled:$false; $state = 'Changed' }
        catch { $state = 'Failed'; $message = $_.Exception.Message }
    }
    [pscustomobject]@{ Id = $item.Id; UserPrincipalName = $item.UserPrincipalName; Result = $state; Message = $message; TimeUtc = (Get-Date).ToUniversalTime() }
}
$results | Export-Csv "$OutputFolder/$run-results.csv" -NoTypeInformation
$results | Group-Object Result | Select-Object Count, Name
