# Security Automation: scripts that ask before they act

> PowerShell scripts for security work that show the plan before they change anything.

This repository has scripts and design rules for automating security tasks in Microsoft 365. The scripts show you what they would do first. A script that changes something does so only when you add `-Apply`.

## Start here

1. Read the [safety standard](powershell/README.md).
2. Copy the [script template](powershell/New-SafeScriptTemplate.ps1).
3. Collect exposure data with the [vulnerability collector](integrations/Export-DefenderVulnerabilities.ps1).
4. Review risky apps with the [permission audit](graph-api/Get-GraphAppPermissionAudit.ps1).

## What is inside

| Area | What you get |
|---|---|
| [PowerShell standard and template](powershell/README.md) | Plan, confirm, log, undo |
| [Graph API](graph-api/README.md) | Paging, throttling and a permission audit |
| [Integrations](integrations/README.md) | Defender vulnerability export |
| [Power Automate and Logic Apps](power-automate/README.md) | Flow design that does not repeat itself |
| [Automation catalog](docs/automation-catalog.md) | Every script in the suite in one table |

## How the content is built

1. **Problem first.** Each guide starts from a situation met in real delivery work, with every identifying detail removed.
2. **Decision, then configuration.** The reason for a control comes before the setting.
3. **Safe rollout.** Report-only or audit mode, a pilot, a success test and a way back.
4. **Framework check.** Designs are reviewed against the Well-Architected Framework (WAF), Cloud Adoption Framework (CAF), Zero Trust and the Microsoft cloud security benchmark. The method is in [Security-Architecture](https://github.com/karimzaki/Security-Architecture).

**Validation status (December 2026):** KQL passes the Kusto parser against columns published on Microsoft Learn, and PowerShell passes the PowerShell 7 parser. Nothing here has been run against your tenant. Test it before production.

**Privacy:** no customer names, users, devices, addresses, tenant IDs or evidence. Values in `<ANGLE_BRACKETS>` are placeholders.

## Related repositories

| Repository | Focus |
|---|---|
| [isoc](https://github.com/karimzaki/isoc) | SOC runbooks, hunting and anonymized cases |
| [Microsoft-Entra-ID](https://github.com/karimzaki/Microsoft-Entra-ID) | Identity, Conditional Access and privileged roles |
| [Microsoft-Intune](https://github.com/karimzaki/Microsoft-Intune) | Device hardening, remediations and BYOD |
| [Active-Directory](https://github.com/karimzaki/Active-Directory) | AD hardening and domain controller modernization |
| [Microsoft-Sentinel](https://github.com/karimzaki/Microsoft-Sentinel) | Analytics rules, cost and coverage |
| [Microsoft-Defender-XDR](https://github.com/karimzaki/Microsoft-Defender-XDR) | Exposure, custom detections and XDR operations |
| [Microsoft-Purview](https://github.com/karimzaki/Microsoft-Purview) | Labels, DLP and Endpoint DLP |
| [exchangeonline](https://github.com/karimzaki/exchangeonline) | Mail security and migrations |
| [Security-Architecture](https://github.com/karimzaki/Security-Architecture) | Framework model, decisions and field lessons |

## Author

**Karim Zaki**, Microsoft security architect. I design and run Microsoft security for hybrid environments. These are my working notes, written so another engineer can use them.

Views are my own. Microsoft product names belong to Microsoft.
