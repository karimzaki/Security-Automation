# Safety standard for security scripts

> Ten rules that stop a script from causing the next incident.

## In plain words

A script can repair a thousand accounts in one minute. It can also damage a thousand accounts in one minute. These ten rules make scripts safer: show the plan first, change only when asked, stop if the number is too high, and save the old values.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Managed identity | An Azure account for a program. No password to store |

</details>

## Ten rules

1. **Plan is the default.** Changes need `-Apply`.
2. Support `-WhatIf` and `-Confirm` with `SupportsShouldProcess`.
3. Stop on the first unexpected error with `$ErrorActionPreference = 'Stop'`.
4. Ask for the smallest permission, and write it in the help.
5. No secrets in code, parameters or logs. Prefer managed identity, then certificate.
6. Save the state **before** the change. That file is the way back.
7. Set a change limit. Stop when the plan is larger than expected.
8. Write one result line per object: planned, changed, skipped or failed.
9. Running twice gives the same result as running once.
10. Output can hold personal data. Keep it out of source control.

## Template

[New-SafeScriptTemplate.ps1](New-SafeScriptTemplate.ps1) applies all ten to a simple example: turning off accounts that have not signed in. Replace the three marked blocks with your own logic.

## Review questions

| Question | Good answer |
|---|---|
| What happens if the input file is empty? | Nothing changes and the script says so |
| What if the query returns everyone? | The change limit stops it |
| What if it dies halfway? | The log shows what changed; a second run continues |
| Who can run it? | A named role, activated for the task |

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Operational Excellence; Security SE:02, SE:05 and SE:09 |
| Cloud Adoption Framework | Manage and Govern |
| Zero Trust | Least privilege; assume breach |
| Microsoft cloud security benchmark | DevOps Security (DS), Privileged Access (PA) |
| ISO/IEC 27001:2022 Annex A | A.8.2, A.8.28, A.8.32 |

## References

- [ShouldProcess](https://learn.microsoft.com/powershell/scripting/learn/deep-dives/everything-about-shouldprocess)
- [Managed identities](https://learn.microsoft.com/entra/identity/managed-identities-azure-resources/overview)

[Repository home](../README.md)
