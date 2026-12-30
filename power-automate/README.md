# Flows and playbooks that do not repeat themselves

> Design automatic flows that do not repeat themselves or fail in silence.

## In plain words

An automatic flow can send a message, ask for approval or disable an account. The usual problem is that it runs twice, or fails without telling anybody. This page shows a flow design that prevents both.

<details>
<summary><b>Words used on this page</b></summary>

| Word | Meaning |
|---|---|
| Managed identity | An Azure account for a program. No password to store |

</details>

## Pattern

```mermaid
flowchart LR
  A[Trigger] --> B[Validate input] --> C{Already handled?}
  C -- Yes --> D[Stop]
  C -- No --> E{High impact?}
  E -- Yes --> F[Ask for approval] --> G[Act]
  E -- No --> G
  G --> H[Write marker] --> I[Record result]
```

## Rules

| Rule | Reason |
|---|---|
| Write a marker comment after acting | Stops duplicates when the trigger fires again |
| Approve before disabling, isolating or deleting | The alert may be wrong |
| Normalize user names to lower case | `User@` and `user@` are otherwise two people |
| Handle one item and many items | Some APIs return a string for one and an array for many |
| Put a time limit on approval | No answer needs a safe default |
| Use managed identity connections | A flow owned by a person stops when that person leaves |
| Alert when the flow fails | A silent playbook is worse than none |

## First three worth building

| Flow | Trigger | Action |
|---|---|---|
| Case task notification | New assignee | Email from one shared mailbox. [Design](https://github.com/karimzaki/Microsoft-Defender-XDR/blob/main/docs/case-task-notifications.md) |
| Compromised user containment | Analyst starts it | Approval, disable, revoke sessions, record |
| Exclusion expiry | Weekly | List access exclusions past their end date |

For a hybrid user, disabling only the cloud account is undone by the next sync. Containment must include Active Directory. Read [hybrid identity](https://github.com/karimzaki/Microsoft-Entra-ID/blob/main/hybrid-identity/README.md) first.

## Framework alignment

| Framework | Mapping |
|---|---|
| Well-Architected Framework | Operational Excellence; Security SE:12; Reliability |
| Cloud Adoption Framework | Manage |
| Zero Trust | Assume breach |
| Microsoft cloud security benchmark | Incident Response (IR) |
| ISO/IEC 27001:2022 Annex A | A.5.26 |

## References

- [Sentinel playbooks](https://learn.microsoft.com/azure/sentinel/automation/automate-responses-with-playbooks)
- [Revoke user access](https://learn.microsoft.com/entra/identity/users/users-revoke-access)

[Repository home](../README.md)
