# Incident Report: IR-XXX — [Short Title]

| Field | Value |
| :--- | :--- |
| **Report ID** | `IR-XXX` |
| **Date (UTC+7)** | `YYYY-MM-DD` |
| **Environment** | Isolated Home Lab (`win-victim` / `ubuntu-endpoint` → `ubuntu-siem`) |
| **Severity** | Low / Medium / High / Critical |
| **Verdict** | True Positive (Simulated) / False Positive / Benign True Positive |
| **MITRE ATT&CK** | e.g., `T1059.001` (PowerShell) |

## 1. Executive Summary

2–3 sentences describing what happened, how it was detected, the scope of impact, and whether containment succeeded.

## 2. Timeline of Events

| Timestamp | Host | Event / Observation | Source Log / Event ID |
| :--- | :--- | :--- | :--- |
| `HH:MM:SS` | | Initial trigger / execution | e.g., `Sysmon Event ID 1` |
| `HH:MM:SS` | | Follow-on activity (network / persistence) | |
| `HH:MM:SS` | | Alert fired in SIEM | |

## 3. Detection Queries

### Splunk (SPL)
```spl
-- Paste the exact SPL query used to detect/investigate --
```

### Microsoft Sentinel / Defender (KQL equivalent)
```kql
-- Paste the matching KQL query --
```

## 4. Indicators of Compromise (IOCs)

| Type | Value (defanged if external) | Context |
| :--- | :--- | :--- |
| IP / Domain | e.g., `198.51.100[.]10` | |
| File / Hash | SHA-256 | |
| Process / Command | | |

## 5. Evidence Screenshots

*(Store sanitized screenshots under `../screenshots/` and link them here.)*

## 6. Root Cause & Containment / Remediation

- **Root Cause:**
- **Immediate Containment:** (e.g., isolate endpoint, disable account, block IP)
- **Long-Term Hardening:** (e.g., PowerShell Script Block Logging, Constrained Language Mode, MFA, alert tuning)

## 7. Lessons Learned / False Positive Notes

What noise appeared during detection, and how would you tune the rule in production?
