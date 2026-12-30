# Microsoft Graph for security work

> Find the programs that have administrator-level power in Microsoft 365.

## In plain words

Microsoft Graph is the interface that programs use to read and change Microsoft 365. Some programs hold permissions as strong as an administrator, and nobody remembers why. The first script here finds them. The second reads long lists correctly.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Managed identity | An Azure account for a program. No password to store |
| RBAC | Role-based access control: rights given through roles |

</details>

| Script | Purpose |
|---|---|
| [Get-GraphAppPermissionAudit.ps1](Get-GraphAppPermissionAudit.ps1) | Finds apps that can become administrators |
| [Invoke-GraphPagedRequest.ps1](Invoke-GraphPagedRequest.ps1) | Reads all pages and waits when told to |

## What to do with the audit

| Finding | Action |
|---|---|
| Permission can grant itself more | Treat the app as tier 0: owners, credentials and sign-ins reviewed |
| No owner | Find one in two weeks, then disable, then remove |
| Mail permission for one mailbox | Scope it with [RBAC for Applications](https://github.com/karimzaki/exchangeonline/blob/main/security/application-mail-access.md) |
| Unknown publisher tenant | Start an app consent investigation |
| Secret | Replace with managed identity or certificate |

## Three habits

1. Use `$select`. Smaller responses are faster and expose less personal data.
2. Follow `@odata.nextLink` until it ends. The first page is not the answer.
3. Respect `Retry-After`. A loop that retries at once makes throttling worse.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Security SE:05 and SE:09; Performance Efficiency |
| Cloud Adoption Framework | Secure and Govern |
| Zero Trust | Least privilege; assume breach |
| Microsoft cloud security benchmark | Identity Management (IM), Privileged Access (PA) |
| ISO/IEC 27001:2022 Annex A | A.5.15, A.8.2 |

## References

- [Graph throttling](https://learn.microsoft.com/graph/throttling)
- [Graph paging](https://learn.microsoft.com/graph/paging)
- [Graph permissions](https://learn.microsoft.com/graph/permissions-reference)

[Repository home](../README.md)
