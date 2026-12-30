# Automation catalog

> One table, so nobody writes the same script twice.

| Script | Purpose | Changes anything? |
|---|---|---|
| [New-ConditionalAccessBaseline.ps1](https://github.com/karimzaki/Microsoft-Entra-ID/blob/main/scripts/New-ConditionalAccessBaseline.ps1) | Import report-only access policies | With `-Apply` |
| [Get-EntraRoleAudit.ps1](https://github.com/karimzaki/Microsoft-Entra-ID/blob/main/scripts/Get-EntraRoleAudit.ps1) | Role assignments with risk flags | No |
| [Test-HybridPasswordSync.ps1](https://github.com/karimzaki/Microsoft-Entra-ID/blob/main/scripts/Test-HybridPasswordSync.ps1) | Prove a reset reached the cloud | No |
| [Get-ADHardeningBaseline.ps1](https://github.com/karimzaki/Active-Directory/blob/main/powershell/Get-ADHardeningBaseline.ps1) | Hardening evidence | No |
| [Test-DomainControllerCutover.ps1](https://github.com/karimzaki/Active-Directory/blob/main/powershell/Test-DomainControllerCutover.ps1) | Role move checks | No |
| [New-DlpPilotPolicy.ps1](https://github.com/karimzaki/Microsoft-Purview/blob/main/dlp/New-DlpPilotPolicy.ps1) | Simulation DLP policy | With `-Apply` |
| [Test-MailDomainAuthentication.ps1](https://github.com/karimzaki/exchangeonline/blob/main/scripts/Test-MailDomainAuthentication.ps1) | SPF, DKIM, DMARC findings | No |
| [Get-ExchangeOnlinePosture.ps1](https://github.com/karimzaki/exchangeonline/blob/main/scripts/Get-ExchangeOnlinePosture.ps1) | Mail security settings | No |
| [Export-DefenderVulnerabilities.ps1](../integrations/Export-DefenderVulnerabilities.ps1) | Exposure work list | No |
| [Get-GraphAppPermissionAudit.ps1](../graph-api/Get-GraphAppPermissionAudit.ps1) | High-impact app permissions | No |
| [New-SafeScriptTemplate.ps1](../powershell/New-SafeScriptTemplate.ps1) | Template; example disables inactive accounts | With `-Apply` |

Intune detection and remediation pairs are in [Microsoft-Intune](https://github.com/karimzaki/Microsoft-Intune/blob/main/remediations/README.md). Remediation scripts change the device when Intune runs them.

[Repository home](../README.md)
