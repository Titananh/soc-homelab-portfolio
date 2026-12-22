# SOC Home Lab Portfolio

Hands-on **Blue Team / Security Operations (SOC)** home lab, detection rules (`SPL`, `KQL`, `Sigma`), and structured incident reports built on **Apple Silicon macOS** to support SOC internship readiness and **Microsoft `SC-200`** preparation.

> **Status:** Active build (*template & lab setup phase*). No fabricated alerts, fake metrics, or placeholder screenshots are published here — every report, rule test, and screenshot is added only after it is executed and verified in the lab.

## Study Track (Budget-Focused)

- **Splunk Free Learning Path + Home Lab (`SPL`):** *In Progress* (8 free modules on Splunk Education; `SPLK-1001` exam optional)
- **Microsoft Security Operations Analyst Associate (`SC-200`):** *Planned* (KQL, Microsoft Defender XDR, Sentinel, Threat Hunting)

## Lab Architecture (Apple Silicon Mac · 16 GB RAM)

Designed to stay lean on a **~40 GiB free SSD** budget (**native ARM macOS Splunk Enterprise `10.9.x` `.dmg`** + **public attack datasets first**; VMware Fusion guest VMs are optional once extra disk space is free):

```mermaid
flowchart LR
    subgraph Input["Telemetry Sources"]
        DATA["Public Attack Datasets\n(BOTS v3 / OTRF / EVTX JSON)\n[Primary - Lean]"]
        VM["VMware Fusion (Optional)\nWin 11 ARM64 + Sysmon\n[Later, when SSD free > 60 GB]"]
    end

    subgraph Host["macOS Apple Silicon Host"]
        SIEM["Splunk Enterprise 10.9.x\nNative ARM .dmg\nWeb UI :8000 | HEC :8088"]
        LOGIC["Detection Logic\nSPL + Sigma + KQL\n& Incident Reports"]
    end

    subgraph Cloud["SC-200 Cloud Lab (Weeks 5-10)"]
        DEF["Defender XDR Sandboxes\n(Microsoft Learn)"]
        SENT["Microsoft Sentinel\n(Azure Free Credit + Budget Alert)"]
    end

    DATA --> SIEM
    VM -. "PowerShell -> HEC JSON" .-> SIEM
    SIEM --> LOGIC
    LOGIC --> SENT
    DEF --> SENT
```

> **Note:** On the diagram, **solid arrows** show the lean default path (zero heavy VM required). The **dashed arrow** (`VMware Fusion · Win 11 ARM64`) is optional for later live simulations using PowerShell → Splunk HEC (since Splunk Universal Forwarder has no native Windows ARM64 installer and x64 emulation does not officially support `WinEventLog://` collection — details in [docs/troubleshooting.md](./docs/troubleshooting.md)).

## Repository Structure

```text
soc-homelab-portfolio/
├── README.md                  # Portfolio overview & architecture
├── ROADMAP.md                 # 12-week study plan + weekly GitHub commits (VI)
├── configs/
│   ├── README.md              # Sanitized config notes
│   ├── splunk/                # inputs.conf + optional ARM64 docker-compose.yml
│   ├── windows/               # Win11 ARM64 -> Splunk HEC PowerShell shipper
│   └── linux/                 # Ubuntu ARM64 logging notes
├── docs/
│   ├── lab-setup.md           # Mac Apple Silicon setup guide (2 storage options)
│   ├── troubleshooting.md     # Real issues hit & how they were resolved
│   └── sentinel-lab.md        # SC-200 Azure Free Sentinel guide & teardown
├── rules/
│   └── sigma/                 # Vendor-neutral Sigma rules (mapped to MITRE)
├── queries/
│   ├── spl/                   # Splunk SPL cheatsheet & detection queries
│   └── kql/                   # Microsoft KQL cheatsheet, detections & hunting
├── incident-reports/
│   ├── README.md              # Investigation report index
│   └── TEMPLATE.md            # Hypothesis -> Triage -> Tuning -> Remediation
└── screenshots/               # Sanitized SIEM/dashboard/alert screenshots
```

## Incident Reports & Detection Index

See [incident-reports/README.md](./incident-reports/README.md) for current report status (`IR-001`–`IR-004`, planned).

## Safety & Ethics

All simulations run strictly inside an isolated lab network owned by the author. Raw `.evtx`, `.pcap`, `.log`, VM disks, credentials, and real tokens are excluded via `.gitignore`.
