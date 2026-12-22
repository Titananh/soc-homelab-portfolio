# SOC Home Lab Setup Guide (Apple Silicon Mac)

Tailored for an **Apple Silicon (`arm64`) Mac** with **16 GB RAM**, **~40 GiB free SSD**, and **VMware Fusion** already installed.

> **Important hardware constraints (checked 2026):**
> 1. **Splunk Enterprise** ships a **native ARM macOS `.dmg`/`.tgz` installer** (seen in `10.9.0.3`, lightest disk footprint — preferred). The official Docker image (`splunk/splunk`) remains `linux/amd64` only.
> 2. **Splunk Universal Forwarder** has no native Windows ARM64 installer, and x64 emulation does not officially support `WinEventLog://` collection. Use the **PowerShell → Splunk HEC** shipper in `configs/windows/send-to-splunk-hec.ps1` (or public datasets).
> 3. With **~40 GiB free disk**, avoid running 3 heavy VMs at once — pick **Option A** or **Option B** below.

---

## Option A — Native Splunk on Mac + 1 Windows 11 ARM64 VM *(Best if you clear ~10–15 GB more)*

1. **Splunk Enterprise (native ARM macOS `.dmg`, ~2–3 GB disk):**
   - Download the **ARM macOS `.dmg`** from Splunk Enterprise Free/Trial (`10.9.x` — 500 MB/day trial, convertible to perpetual Free license after 60 days).
   - Start Splunk:
     ```bash
     sudo /Applications/Splunk/bin/splunk start --accept-license
     ```
   - Open `http://localhost:8000`
   - Create indexes: `windows`, `sysmon`, `linux`
   - Enable **HTTP Event Collector (HEC)**: *Settings → Data Inputs → HTTP Event Collector → Global Settings → All Tokens: Enabled* (note port `8088`). Create a token scoped to `windows` & `sysmon` (never commit the real token to GitHub!).
2. **Windows 11 ARM64 VM (VMware Fusion, 4 GB RAM, Host-Only/NAT, ~20–25 GB disk):**
   - Install **Sysmon natively** (preferred on Windows 11):
     ```powershell
     Enable-WindowsOptionalFeature -Online -FeatureName Sysmon
     # Restart VM if prompted, then apply SwiftOnSecurity XML config:
     sysmon -c C:\Tools\sysmonconfig-export.xml
     ```
     *(If using standalone Sysinternals on an older build, download the native ARM64 binary **`Sysmon64a.exe`**, not x64 `Sysmon64.exe`.)*
   - Run [configs/windows/send-to-splunk-hec.ps1](../configs/windows/send-to-splunk-hec.ps1) with your Mac host-only IP and local HEC token to forward recent Security (`4625`, `4698`) and Sysmon (`1`, `3`, `11`, `22`) events as JSON.
   - *(Tip: Take a VM snapshot **before** running Atomic Red Team tests so you can revert cleanly.)*
3. **Optional Linux telemetry:** Generate or inspect Linux `auth.log` samples directly, or run a tiny temporary Ubuntu Server ARM64 VM (~5 GB) only after finishing Windows tests.

---

## Option B — Ultra-Lean Lab *(Zero VM bloat if disk stays ~40 GiB free)*

1. Install **Splunk Enterprise native macOS** (same step 1 above, ~2–3 GB).
2. Ingest **real public attack datasets** instead of keeping a 25 GB Windows VM:
   - **Splunk Boss of the SOC (BOTS v3)** sample logs
   - **OTRF Security Datasets** / **EVTX-ATTACK-SAMPLES** (converted to JSON)
3. Still write your own **SPL → Sigma → KQL** detections, test **False Positive tuning**, and document full investigations in `incident-reports/`. *(Be transparent in the report: state clearly whether logs came from your live VM or a public replay dataset.)*

---

## Optional: Splunk via Docker (`linux/amd64` + Rosetta 2)

If you later install **Docker Desktop** or **OrbStack** and have extra disk space, use [configs/splunk/docker-compose.yml](../configs/splunk/docker-compose.yml). Expect slower first-time startup (~5–10 min) under `linux/amd64` emulation.

---

## Verification Checklist

- [ ] Events appear under `index=windows` / `index=sysmon` / `index=linux`
- [ ] Capture sanitized screenshot of telemetry arriving in Splunk (`screenshots/`)
- [ ] Log any setup bugs & fixes in [troubleshooting.md](./troubleshooting.md)
- [ ] Confirm `git status` shows **no** `.evtx`, `.log`, `.pcap`, tokens, or real passwords
