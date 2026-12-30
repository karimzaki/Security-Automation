# Automation catalog

> Every script in one table.

## In plain words

All scripts from all my repositories, in one table. The last column tells you whether a script can change anything.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Report-only | The rule records what it would do, but does not block |
| DLP | Data loss prevention: rules that stop sensitive data from leaving |
| DKIM | A digital signature on outgoing mail |
| DMARC | Tells other mail systems what to do with mail that fails the checks |
| SPF | The list of servers that may send mail for your domain |

</details>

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
