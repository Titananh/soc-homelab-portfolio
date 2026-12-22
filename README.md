# SOC Home Lab Portfolio

Hands-on **Blue Team / Security Operations (SOC)** lab, detection queries, and incident reports built while preparing for:

- **Splunk Core Certified User (`SPLK-1001`)** — *In Progress*
- **Microsoft Security Operations Analyst Associate (`SC-200`)** — *Planned*

> **Status:** Active build (no fabricated metrics or placeholder results). Lab artifacts, detection rules, screenshots, and incident reports will be added progressively as each lab is executed and verified.

## Repository Structure

```text
soc-homelab-portfolio/
├── README.md                  # Portfolio overview
├── ROADMAP.md                 # 12-week study & lab execution checklist (VI)
├── docs/
│   └── lab-setup.md           # Local SOC lab architecture & setup steps
├── queries/
│   ├── spl/                   # Splunk SPL cheatsheet & starter detections
│   └── kql/                   # Microsoft KQL cheatsheet & matching detections
├── incident-reports/
│   ├── README.md              # Index of verified incident reports
│   └── TEMPLATE.md            # Reusable SOC investigation report template
└── screenshots/               # Dashboard, alert & triage evidence (sanitized)
```

## Planned Lab Architecture

```text
[Windows Endpoint VM]  ── Sysmon + Splunk Universal Forwarder ──┐
                                                                ├──► [Splunk Enterprise (Free/Trial)]
[Linux Endpoint VM]    ── auditd / auth.log + Forwarder ────────┘         │
                                                                          ▼
[Atomic Red Team]      ── Controlled MITRE ATT&CK Tests ──────► Alerts / Dashboards / Incident Reports
                                                                          │
                                                                          ▼
                                                  [SPL → KQL Translations (Microsoft Sentinel / Defender XDR)]
```

## Focus Areas

- **SIEM Search & Detection Engineering:** Writing clean SPL and KQL queries mapped to MITRE ATT&CK techniques.
- **Alert Triage & Investigation:** Separating True Positives from False Positives, timeline reconstruction, and IOC enrichment.
- **Incident Reporting:** Structured, concise reports covering root cause, scope, containment, and hardening recommendations.

## Progress Snapshot

- [ ] Week 1–4: `SPLK-1001` modules + Splunk Home Lab + 2–3 Incident Reports
- [ ] Week 5–12: `SC-200` modules (KQL, Defender XDR, Sentinel, Threat Hunting) + KQL equivalents
- [ ] Final CV polish & mock SOC technical interview prep

## Safety & Ethics

All simulations are executed strictly inside an isolated, host-only/NAT virtual lab owned by the author. Raw logs containing sensitive identifiers are excluded via `.gitignore`.
