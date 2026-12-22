# Microsoft KQL cheatsheet

Working notes for Kusto Query Language in Microsoft Sentinel and Microsoft Defender XDR Advanced Hunting (`SC-200`).

## Operators and SPL equivalents

| KQL operator | What it does | Closest SPL command |
| :--- | :--- | :--- |
| `where` | Filters rows | Search terms or `where` |
| `project` | Keeps or renames columns | `table` / `rename` |
| `extend` | Adds a calculated column | `eval` |
| `summarize` | Aggregates (`count()`, `dcount()`, `make_set()`) | `stats` |
| `sort by` / `order by` | Sorts ascending or descending (`desc`) | `sort` |
| `top N by` | Returns the top N rows | `top` / `sort` with `head` |
| `distinct` | Keeps unique values | `dedup` |
| `join` | Combines two tables (`inner`, `leftouter`, `leftanti`) | `join` / `lookup` |
| `mv-expand` | Splits an array or JSON list into rows | `mvexpand` |
| `bin(TimeGenerated, 5m)` | Groups timestamps into fixed windows | `bin _time span=5m` |

## Tables that come up often in `SC-200`

Sentinel (Log Analytics): `SecurityEvent`, `SigninLogs`, `AuditLogs`, `AzureActivity`, `Syslog`, `CommonSecurityLog`, `SecurityAlert`, `SecurityIncident`, `BehaviorAnalytics`, `IdentityInfo`.

Defender XDR (Advanced Hunting): `DeviceProcessEvents`, `DeviceNetworkEvents`, `DeviceFileEvents`, `DeviceLogonEvents`, `DeviceRegistryEvents`, `EmailEvents`, `IdentityLogonEvents`.

## Exam note

Microsoft Learn stays open inside the `SC-200` exam interface. Practice looking up table schemas, RBAC roles, and connector requirements quickly rather than memorizing every column name.

## Queries

- [detections.kql](./detections.kql): scheduled Analytics Rule equivalents of `queries/spl/detections.spl`.
- [hunting.kql](./hunting.kql): manual threat hunting queries kept separate from alerting rules.
