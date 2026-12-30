<#
.SYNOPSIS
  Reads every page of a Microsoft Graph collection and respects throttling.
.EXAMPLE
  . ./Invoke-GraphPagedRequest.ps1
  Invoke-GraphPagedRequest -Uri 'v1.0/users?$select=id,userPrincipalName&$top=999'
.NOTES
  Connect with Connect-MgGraph first. GET only, by design.
#>
function Invoke-GraphPagedRequest {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][string]$Uri,
        [ValidateRange(1, 10)][int]$MaximumRetries = 5
    )
    $next = $Uri
    while ($next) {
        $attempt = 0
        $page = $null
        while ($null -eq $page) {
            try { $page = Invoke-MgGraphRequest -Method GET -Uri $next -OutputType PSObject }
            catch {
                $status = [int]$_.Exception.Response.StatusCode
                $attempt++
                if ($status -notin 429, 503, 504 -or $attempt -gt $MaximumRetries) { throw }
                $wait = $_.Exception.Response.Headers.RetryAfter.Delta.TotalSeconds
                if (-not $wait) { $wait = [math]::Pow(2, $attempt) }
                Write-Verbose "Status $status. Waiting $wait seconds."
                Start-Sleep -Seconds $wait
            }
        }
        $page.value
        $next = $page.'@odata.nextLink'
    }
}
