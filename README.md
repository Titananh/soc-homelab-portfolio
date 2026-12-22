# SOC home lab

My personal Blue Team and SOC lab repository. I built it on an Apple Silicon Mac to practice Splunk SPL, Sigma rules, and Microsoft Sentinel KQL while preparing for `SC-200` and a SOC internship.

Right now the repository holds the lab plan, sanitized starter configs, cheatsheets, and report templates. I am starting with Splunk Education's free modules and will add verified screenshots, tuned queries, and incident write-ups here as I finish each lab.

## Architecture

<p align="center">
  <img src="./architecture/soc-homelab-architecture.svg" alt="SOC home lab architecture on Apple Silicon Mac" width="100%">
</p>

Solid arrows show the setup I run first on a lean SSD (~40 GiB free): public attack datasets ingested into native ARM macOS Splunk Enterprise `10.9.x`, turned into SPL/Sigma/KQL detections and write-ups, then validated inside Microsoft Learn sandboxes and a short-lived Azure Sentinel workspace. The dashed path covers adding a Windows 11 ARM64 VM in VMware Fusion once I free more disk space. Because Splunk Universal Forwarder has no native Windows ARM64 installer and x64 emulation does not officially support `WinEventLog://`, that path ships selected Security and Sysmon logs as JSON through Splunk HEC (see [docs/troubleshooting.md](./docs/troubleshooting.md)).

## Study track

I am working through Splunk Education's eight free modules first (taking `SPLK-1001` later if budget allows), then moving straight to Microsoft `SC-200` using Microsoft Learn and KQL practice environments. Weekly steps and planned commits live in [ROADMAP.md](./ROADMAP.md).

## What is inside

```text
soc-homelab-portfolio/
├── architecture/              # Lab architecture SVG diagram
├── configs/
│   ├── splunk/                # inputs.conf and optional docker-compose.yml
│   ├── windows/               # PowerShell script shipping Win11 ARM64 logs to HEC
│   └── linux/                 # Notes for Ubuntu ARM64 auth.log and auditd
├── docs/
│   ├── lab-setup.md           # macOS ARM64 setup (lean dataset and VM options)
│   ├── sentinel-lab.md        # Azure free-credit Sentinel checklist and cleanup
│   └── troubleshooting.md     # Issues hit during setup and their fixes
├── incident-reports/
│   ├── README.md              # Status index for IR-001 through IR-004
│   └── TEMPLATE.md            # Report template for future investigations
├── queries/
│   ├── spl/                   # SPL cheatsheet and starter detections
│   └── kql/                   # KQL cheatsheet, detections, and hunting queries
├── rules/sigma/               # Vendor-neutral Sigma rules
├── screenshots/               # Redacted SIEM and dashboard captures
└── ROADMAP.md                 # 12-week personal study plan (Vietnamese)
```

## Reports

See [incident-reports/README.md](./incident-reports/README.md). Reports `IR-001` through `IR-004` are planned and have not been run yet.

## Lab safety

Any attack simulations run strictly inside local virtual machines or public replay datasets. Raw `.evtx`, `.pcap`, `.log`, disk images, credentials, and real tokens stay out of Git via `.gitignore`.
