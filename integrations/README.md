# Integrations

> Collect with a robot. Decide with a person.

## Defender vulnerability collector

[Export-DefenderVulnerabilities.ps1](Export-DefenderVulnerabilities.ps1) reads the export API and writes two files: raw records and a work list by product, with empty owner and date columns for people to fill.

```mermaid
flowchart LR
  A[Managed identity: read only] --> B[Export API] --> C[CSV in private storage] --> D[Weekly review]
  D --> E[Named admin with PIM] --> F[Intune deployment] --> G[KQL verification] --> D
```

The collector **cannot** deploy anything. That separation is the design. The full process is in [Microsoft-Defender-XDR](https://github.com/karimzaki/Microsoft-Defender-XDR/blob/main/endpoint-security/README.md).

## Run it on a schedule

| Item | Choice |
|---|---|
| Host | Azure Automation with a system-assigned managed identity |
| Permission | `Vulnerability.Read.All` only |
| Storage | Private container, short retention, no public access |
| Failure | Alert when no new file appears in eight days |

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:05 and SE:08; Operational Excellence |
| Cloud Adoption Framework | Manage |
| Zero Trust | Least privilege |
| Microsoft cloud security benchmark | Posture and Vulnerability Management (PV) |
| ISO/IEC 27001:2022 Annex A | A.8.8 |

## References

- [Vulnerability export API](https://learn.microsoft.com/defender-endpoint/api/get-assessment-software-vulnerabilities)
- [Azure Automation managed identity](https://learn.microsoft.com/azure/automation/enable-managed-identity-for-automation)

[Repository home](../README.md)
