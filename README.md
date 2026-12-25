# SOC home lab

My personal Blue Team and SOC lab repository. I built it on an Apple Silicon Mac to practice Splunk SPL, Sigma rules, and Microsoft Sentinel KQL while preparing for `SC-200` and a SOC internship.

Right now Splunk Enterprise `10.9.0.3` is installed natively on macOS ARM64 with the `windows`, `sysmon`, and `linux` indexes created and the KV Store issue fixed (see [docs/troubleshooting.md](./docs/troubleshooting.md)). I am completing two weeks of networking, Linux, Windows, and SOC triage foundations before ingesting public attack datasets and writing incident reports here.

## Architecture

<p align="center">
  <img src="./architecture/soc-homelab-architecture.svg" alt="SOC home lab architecture on Apple Silicon Mac" width="100%">
</p>

Solid arrows show the setup I run first: public attack datasets ingested into native ARM macOS Splunk Enterprise `10.9.x`, turned into SPL/Sigma/KQL detections and write-ups, then validated inside Microsoft Learn sandboxes and a short-lived Azure Sentinel workspace. With about 120 GiB of free SSD space, I can also follow the dashed path later to run a Windows 11 ARM64 VM in VMware Fusion. Because Splunk Universal Forwarder has no native Windows ARM64 installer and x64 emulation does not officially support `WinEventLog://`, that path ships selected Security and Sysmon logs as JSON through Splunk HEC (see [docs/troubleshooting.md](./docs/troubleshooting.md)).

## Study track

The plan spans 10 weeks: two weeks rebuilding networking, Linux, Windows, and SOC triage foundations ($0), three weeks working through Splunk Education's eight free modules plus local Splunk home lab write-ups, and five weeks preparing for Microsoft `SC-200` (updated Jan 19, 2027 blueprint). Both `SPLK-1001` and `CCNA` are deferred until after the internship. Weekly steps and planned commits live in [ROADMAP.md](./ROADMAP.md).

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
├── notes/                     # Week 1 networking and Week 2 Linux/Windows notes
├── queries/
│   ├── spl/                   # SPL cheatsheet and starter detections
│   └── kql/                   # KQL cheatsheet, detections, and hunting queries
├── rules/sigma/               # Vendor-neutral Sigma rules
├── screenshots/
│   ├── setup/                 # Splunk install, index, and first search captures
│   └── fundamentals/          # Week 1-2 networking and OS practice captures
└── ROADMAP.md                 # 10-week personal study plan (Vietnamese)
```

## Reports

See [incident-reports/README.md](./incident-reports/README.md). Reports `IR-001` through `IR-004` are planned and have not been run yet.

## Lab safety

Any attack simulations run strictly inside local virtual machines or public replay datasets. Raw `.evtx`, `.pcap`, `.log`, disk images, credentials, and real tokens stay out of Git via `.gitignore`.
