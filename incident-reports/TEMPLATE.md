# Incident report: IR-XXX (short title)

| Field | Value |
| :--- | :--- |
| Report ID | `IR-XXX` |
| Date (UTC+7) | `YYYY-MM-DD` |
| Data source | Public replay dataset / isolated Win11 ARM64 VM via HEC |
| Severity | Low / Medium / High / Critical |
| Verdict | True Positive (simulated) / Benign True Positive / False Positive |
| MITRE ATT&CK | e.g. `T1059.001` |

## Summary

What happened, how it surfaced, what was affected, and how the alert was closed.

## Hypothesis

What behavior were you checking for, and which log sources should capture it?

## Timeline and triage pivots

| Timestamp | Host | Observation or pivot query | Log source / Event ID |
| :--- | :--- | :--- | :--- |
| `HH:MM:SS` | | Initial alert or trigger | e.g. `Sysmon Event ID 1` |
| `HH:MM:SS` | | Follow-up pivot (parent process, network, persistence) | |
| `HH:MM:SS` | | Root cause confirmed | |

## Detection logic

Splunk (SPL):

```spl
-- verified SPL query --
```

Microsoft Sentinel or Defender (KQL):

```kql
-- matching KQL query --
```

Sigma rule: link the matching file under `../rules/sigma/` if present.

## Indicators of compromise

| Type | Value (defang external URLs/IPs) | Context |
| :--- | :--- | :--- |
| IP / Domain | e.g. `198.51.100[.]10` | |
| Hash (SHA-256) | | |
| Process / Command | | |

## Evidence

Link redacted screenshots saved under `../screenshots/`.

## False positives and tuning

Note what benign activity triggered (or could trigger) the rule, and the exact filter or threshold adjustment that reduces noise without hiding real abuse.

## Containment and hardening

Immediate containment steps (isolate host, revoke sessions, disable account, block IP) and longer-term hardening (PowerShell Script Block Logging, Constrained Language Mode, MFA, least privilege).

## Issues hit and lessons learned

Record any parsing quirks, missing fields, or query mistakes from this run and how they were resolved.
