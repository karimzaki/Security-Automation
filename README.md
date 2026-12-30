# Security Automation

Private Microsoft security engineering knowledge repository for reusable, sanitized resources.

## Repository structure

| Directory | Purpose |
|---|---|
| [graph-api/](graph-api/) | Microsoft Graph integration examples |
| [powershell/](powershell/) | Reusable PowerShell automation |
| [power-automate/](power-automate/) | Sanitized workflow designs and connector examples |
| [integrations/](integrations/) | Integration patterns and validation templates |

## Contribution and security standards

- Never commit credentials, secrets, personal data, customer names or live tenant identifiers.
- Use sanitized samples and document prerequisites, permissions, supported versions and expected results.
- Test changes in a non-production environment; document validation, exceptions and rollback where applicable.
- Review changes and verify product guidance against [Microsoft Learn](https://learn.microsoft.com/graph/).
- Treat examples as draft until tested and approved for deployment.
