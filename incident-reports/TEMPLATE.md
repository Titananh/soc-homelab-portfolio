# Incident Report: IR-XXX — [Short Title]

| Field | Value |
| :--- | :--- |
| **Report ID** | `IR-XXX` |
| **Date (UTC+7)** | `YYYY-MM-DD` |
| **Environment / Data Source** | Live Isolated Lab (`Win11 ARM64 → Splunk HEC`) / Public Replay Dataset *(specify honestly)* |
| **Severity** | Low / Medium / High / Critical |
| **Verdict** | True Positive (Simulated) / Benign True Positive / False Positive |
| **MITRE ATT&CK** | e.g., `T1059.001` (PowerShell) |

## 1. Executive Summary

2–3 sentences: what threat was simulated/observed, how it was detected, scope of impact, and final disposition.

## 2. Investigation Hypothesis

What adversary behavior or anomaly were you testing for, and which telemetry sources should expose it?

## 3. Timeline & Pivot Walkthrough

| Timestamp | Host | Observation / Analyst Pivot | Log Source / Event ID |
| :--- | :--- | :--- | :--- |
| `HH:MM:SS` | | Initial alert or trigger | e.g., `Sysmon Event ID 1` |
| `HH:MM:SS` | | Pivot query executed (parent process / network / persistence) | |
| `HH:MM:SS` | | Root cause confirmed / alert closed or escalated | |

## 4. Detection Logic

### Splunk (SPL)
```spl
-- Paste the exact SPL query verified in your lab --
```

### Microsoft Sentinel / Defender (KQL equivalent)
```kql
-- Paste the matching KQL query --
```

### Sigma Rule Reference
Link to rule file under `../rules/sigma/` (if created).

## 5. Indicators of Compromise (IOCs)

| Type | Value (defanged if external) | Context |
| :--- | :--- | :--- |
| IP / Domain | e.g., `198.51.100[.]10` | |
| Hash (SHA-256) | | |
| Process / Command | | |

## 6. Evidence Screenshots

*(Link sanitized screenshots saved under `../screenshots/` — annotate key fields.)*

## 7. False Positives & Tuning

- **What legitimate activity triggered (or could trigger) this alert?**
- **Exact filter/threshold change made to reduce noise without blinding the rule:**

## 8. Containment, Eradication & Hardening

- **Immediate Containment:** (isolate endpoint, revoke sessions, disable account, block IP)
- **Long-Term Hardening:** (PowerShell Script Block Logging, Constrained Language Mode, MFA, least privilege)

## 9. Troubleshooting / Lessons Learned

Briefly note any parsing, forwarding, or query mistakes encountered and how you fixed them.
