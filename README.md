# SOC Home Lab Portfolio

Hands-on **Blue Team / Security Operations (SOC)** home lab, detection rules (`SPL`, `KQL`, `Sigma`), and structured incident reports built on **Apple Silicon macOS** to support SOC internship readiness and **Microsoft `SC-200`** preparation.

> **Status:** Active build (*template & lab setup phase*). No fabricated alerts, fake metrics, or placeholder screenshots are published here — every report, rule test, and screenshot is added only after it is executed and verified in the lab.

## Study Track (Budget-Focused)

- **Splunk Free Learning Path + Home Lab (`SPL`):** *In Progress* (8 free modules on Splunk Education; `SPLK-1001` exam optional)
- **Microsoft Security Operations Analyst Associate (`SC-200`):** *Planned* (KQL, Microsoft Defender XDR, Sentinel, Threat Hunting)

## Lab Architecture (Apple Silicon Mac · 16 GB RAM)

Designed to stay lean on a **40 GiB free SSD** budget (**native ARM macOS Splunk Enterprise `.dmg`**, or optional `linux/amd64` Docker container, paired with **VMware Fusion** for ARM64 guest VMs):

```mermaid
flowchart LR
    subgraph Guest["VMware Fusion (Host-Only / NAT Lab)"]
        WIN["Windows 11 ARM64\nSysmon (native / Sysmon64a)"]
        LNX["Ubuntu ARM64 (optional)\nauth.log / auditd"]
        ART["Atomic Red Team\n(Controlled MITRE Tests)"]
        ART --> WIN
        ART --> LNX
    end

    subgraph Host["macOS Apple Silicon Host"]
        SIEM["Splunk Enterprise (Free / Trial)\nWeb UI :8000 | HEC :8088"]
        SIGMA["Detection Logic\nSPL + Sigma + KQL"]
    end

    subgraph Cloud["SC-200 Lab (Weeks 5-10)"]
        SENT["Microsoft Sentinel\n(Azure Free Credit + Budget Alert)"]
        DEF["Defender XDR Sandboxes\n(Microsoft Learn)"]
    end

    WIN -- "PowerShell -> Splunk HEC (JSON)" --> SIEM
    LNX -- "Universal Forwarder / HEC" --> SIEM
    SIEM --> SIGMA
    SIGMA -- "Translate & Validate" --> SENT
    DEF --> SENT
```

> **Why Splunk HEC for Windows 11 ARM64?** As of 2026, Splunk Universal Forwarder has no native Windows ARM64 installer, and x64 emulation does not officially support `WinEventLog://` collection. Shipping selected events over HEC via PowerShell (or loading public JSON/EVTX datasets) avoids broken kernel-mode emulation. Details in [docs/troubleshooting.md](./docs/troubleshooting.md).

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
