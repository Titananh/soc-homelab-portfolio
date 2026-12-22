# Microsoft KQL Cheatsheet (`SC-200`)

Quick reference for Kusto Query Language used in **Microsoft Sentinel** and **Microsoft Defender XDR Advanced Hunting**.

## 1. Core Operators

| Operator | Purpose | SPL Mental Equivalent |
| :--- | :--- | :--- |
| `where` | Filter rows | Search terms / `where` |
| `project` | Keep/rename specific columns | `table` / `rename` |
| `extend` | Create calculated column | `eval` |
| `summarize` | Aggregate (`count()`, `dcount()`, `make_set()`) | `stats` |
| `sort by` / `order by` | Sort ascending/descending (`desc`) | `sort` |
| `top N by` | Return top N rows | `top` / `sort + head` |
| `distinct` | Unique values | `dedup` |
| `join` | Correlate two tables (`inner`, `leftouter`, `leftanti`) | `join` / `lookup` |
| `mv-expand` | Expand array/JSON element into rows | `mvexpand` |
| `bin(TimeGenerated, 5m)` | Bucket timestamps into intervals | `bin _time span=5m` |

## 2. Common Tables in `SC-200`

- **Sentinel (Log Analytics):** `SecurityEvent`, `SigninLogs`, `AuditLogs`, `AzureActivity`, `Syslog`, `CommonSecurityLog`, `SecurityAlert`, `SecurityIncident`, `BehaviorAnalytics`, `IdentityInfo`
- **Defender XDR (Advanced Hunting):** `DeviceProcessEvents`, `DeviceNetworkEvents`, `DeviceFileEvents`, `DeviceLogonEvents`, `DeviceRegistryEvents`, `EmailEvents`, `IdentityLogonEvents`

## 3. Exam Tip

During `SC-200`, Microsoft Learn is accessible live inside the exam interface. Practice fast keyword lookups for exact table schemas, RBAC roles, and connector requirements rather than memorizing every column name.

## 4. Files in This Folder

- [detections.kql](./detections.kql) — Scheduled/automated Analytics Rule equivalents of `queries/spl/detections.spl`.
- [hunting.kql](./hunting.kql) — Proactive Threat Hunting queries (run manually to spot anomalies & rare patterns).
