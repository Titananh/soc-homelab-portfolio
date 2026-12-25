# Lab setup on Apple Silicon Mac

Notes for running this lab on an `arm64` Mac with 16 GB RAM, about 120 GiB of free SSD space, and VMware Fusion installed.

Two constraints shaped the setup:

1. Splunk Enterprise `10.9.0.3` provides a native ARM macOS installer (`.dmg` and `.tgz`), which uses far less disk than a Linux VM. The official `splunk/splunk` Docker image is still `linux/amd64` only.
2. Splunk Universal Forwarder does not ship a native Windows ARM64 installer, and x64 emulation does not officially support `WinEventLog://` collection. When running a Windows 11 ARM64 VM, use [send-to-splunk-hec.ps1](../configs/windows/send-to-splunk-hec.ps1) to forward selected events as JSON over HEC instead.

Even with about 120 GiB of free disk space, start with Option B below for speed and simplicity, and move to Option A once you want live Windows 11 ARM64 VM telemetry.

## Option B: native Splunk and public datasets (default)

1. Download the ARM macOS `.dmg` installer for Splunk Enterprise Free/Trial (`10.9.x`, 500 MB/day trial that converts to the perpetual Free license after 60 days). The current trial started on Dec 23, 2026 and converts around Feb 21, 2027 (scheduled alerts stop working in Free mode), so capture any alert screenshots before mid-February.
2. Start Splunk from a clean regular user Terminal session (no `sudo` needed for the user-owned macOS `.dmg` install; restarting from Terminal also avoids the `PKInstallSandbox` `TMPDIR` issue documented in [troubleshooting.md](./troubleshooting.md)):
   ```bash
   /Applications/Splunk/bin/splunk start --accept-license
   ```
3. Open `http://localhost:8000` and create separate indexes named `windows`, `sysmon`, and `linux`.
4. Download public attack logs to practice queries without running extra VMs, for example Splunk Boss of the SOC (BOTS v3), OTRF Security Datasets, or EVTX-ATTACK-SAMPLES converted to JSON.
5. Note in each incident report whether the events came from a public replay dataset or a live VM.

## Option A: native Splunk and one Windows 11 ARM64 VM (later)

Use this option when you are ready to run live Windows telemetry alongside the datasets above.

1. Keep Splunk Enterprise running natively on macOS (same steps as above). Enable HTTP Event Collector under Settings, Data Inputs, HTTP Event Collector, Global Settings, All Tokens Enabled (port `8088`). Create a token scoped to `windows` and `sysmon`, and keep the token out of Git.
2. Create a Windows 11 ARM64 VM in VMware Fusion (4 GB RAM, Host-Only or NAT network, around 20 to 25 GB disk).
3. Enable Sysmon natively in an elevated PowerShell prompt:
   ```powershell
   Enable-WindowsOptionalFeature -Online -FeatureName Sysmon
   # Restart if prompted, then apply a SwiftOnSecurity XML config:
   sysmon -c C:\Tools\sysmonconfig-export.xml
   ```
   On older builds that need standalone Sysinternals, download `Sysmon64a.exe` (ARM64) rather than `Sysmon64.exe` (x64).
4. Take a clean VM snapshot before running any Atomic Red Team tests.
5. Run [configs/windows/send-to-splunk-hec.ps1](../configs/windows/send-to-splunk-hec.ps1) with your Mac host-only IP and local HEC token to send recent Security (`4624`, `4625`, `4698`, `4720`) and Sysmon (`1`, `3`, `10`, `11`, `22`) events into Splunk.
6. For Linux `auth.log` or `auditd` testing, either inspect sample log files or run a small temporary Ubuntu Server ARM64 VM (~5 GB) after finishing the Windows tests.

## Optional: Docker (`linux/amd64`)

If Docker Desktop or OrbStack is installed later with spare disk space, [configs/splunk/docker-compose.yml](../configs/splunk/docker-compose.yml) sets `platform: linux/amd64` and `SPLUNK_GENERAL_TERMS`. Expect first boot to take 5 to 10 minutes under emulation.

## Setup checks

- [x] Splunk Enterprise `10.9.0.3` running natively with healthy KV Store (see Issue 002 in [troubleshooting.md](./troubleshooting.md))
- [x] Separate indexes `windows`, `sysmon`, and `linux` created, and [01-splunk-running.png](../screenshots/setup/01-splunk-running.png) saved
- [ ] Setup captures `02-indexes-setup.png` and `03-first-spl-search.png` added under `screenshots/setup/`
- [ ] Public attack logs ingested into `index=windows`, `index=sysmon`, and `index=linux`
- [ ] `git status` contains no `.evtx`, `.log`, `.pcap`, tokens, or passwords
