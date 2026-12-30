<#
.SYNOPSIS
  Lists enterprise applications that hold high-impact Microsoft Graph application permissions. Read-only.
.EXAMPLE
  ./Get-GraphAppPermissionAudit.ps1 -OutputPath ./graph-app-permissions.csv
.NOTES
  Scope: Application.Read.All. Role: Global Reader or Cloud Application Administrator.
  00000003-0000-0000-c000-000000000000 is the public application ID of Microsoft Graph.
#>
[CmdletBinding()]
param([string]$OutputPath = './graph-app-permissions.csv')
$ErrorActionPreference = 'Stop'

# Permissions that can take over the tenant or read all company data. Extend the list if you need to.
$highImpact = @{
    'RoleManagement.ReadWrite.Directory'      = 'Can grant itself any role'
    'AppRoleAssignment.ReadWrite.All'         = 'Can grant itself any permission'
    'Application.ReadWrite.All'               = 'Can add credentials to other apps'
    'Directory.ReadWrite.All'                 = 'Can change directory objects'
    'Group.ReadWrite.All'                     = 'Can add members to groups'
    'User.ReadWrite.All'                      = 'Can change users'
    'UserAuthenticationMethod.ReadWrite.All'  = 'Can register sign-in methods'
    'Policy.ReadWrite.ConditionalAccess'      = 'Can change access policies'
    'Mail.ReadWrite'                          = 'Can read and change all mail unless scoped'
    'Mail.Read'                               = 'Can read all mail unless scoped'
    'Mail.Send'                               = 'Can send as anyone unless scoped'
    'Files.ReadWrite.All'                     = 'Can read and change all files'
    'Sites.FullControl.All'                   = 'Controls all SharePoint sites'
}

Connect-MgGraph -Scopes 'Application.Read.All' -NoWelcome
# Graph stores permissions by ID. Build a table to translate them to names.
$graph = Get-MgServicePrincipal -Filter "appId eq '00000003-0000-0000-c000-000000000000'"
$names = @{}
$graph.AppRoles | ForEach-Object { $names[$_.Id] = $_.Value }

$result = foreach ($assignment in Get-MgServicePrincipalAppRoleAssignedTo -ServicePrincipalId $graph.Id -All) {
    $permission = $names[$assignment.AppRoleId]
    if (-not $highImpact.ContainsKey([string]$permission)) { continue }
    $app = Get-MgServicePrincipal -ServicePrincipalId $assignment.PrincipalId -Property DisplayName, AppId, AccountEnabled, AppOwnerOrganizationId, KeyCredentials, PasswordCredentials
    # An application without an owner is the first one to investigate.
    $owners = @(Get-MgServicePrincipalOwner -ServicePrincipalId $assignment.PrincipalId).Count
    [pscustomobject]@{
        Application    = $app.DisplayName
        AppId          = $app.AppId
        Permission     = $permission
        Impact         = $highImpact[$permission]
        Enabled        = $app.AccountEnabled
        Owners         = $owners
        SecretsOnEnterpriseApp = $app.PasswordCredentials.Count
        PublisherTenant = $app.AppOwnerOrganizationId
        Granted        = $assignment.CreatedDateTime
    }
}
$result | Sort-Object Permission, Application | Export-Csv $OutputPath -NoTypeInformation
$result | Group-Object Permission | Sort-Object Count -Descending | Select-Object Count, Name | Format-Table -AutoSize
Write-Host "Saved to $OutputPath"
