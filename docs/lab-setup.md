# SOC Home Lab Setup Guide

> **Safety notice:** Isolate lab VMs on a Host-Only or Internal virtual network (disable shared folders / clipboard if testing untrusted samples). Only run safe, controlled emulations like **Atomic Red Team**.

## 1. Minimum Specs

- **RAM:** 16 GB recommended (8 GB minimum if running Splunk + 1 endpoint at a time)
- **Disk:** ~60–80 GB free
- **Hypervisor:** VirtualBox, VMware Fusion/Workstation, UTM (Apple Silicon), or Proxmox

## 2. Virtual Machines

1. **SIEM Server (`ubuntu-siem`)** — Ubuntu Server 22.04/24.04 LTS, 4 GB RAM
   - Install **Splunk Enterprise (Free / 60-day Trial)**
   - Enable receiving port `9997` (*Settings → Forwarding and receiving → Receive data*)
   - Create separate indexes: `windows`, `sysmon`, `linux`
2. **Windows Endpoint (`win-victim`)** — Windows 10/11 Evaluation (or Windows Server), 4 GB RAM
   - Install **Sysmon** using the `SwiftOnSecurity/sysmon-config` baseline XML
   - Install **Splunk Universal Forwarder** pointing to `<ubuntu-siem-ip>:9997`
   - Configure `inputs.conf` to forward `WinEventLog://Security`, `WinEventLog://System`, and `WinEventLog://Microsoft-Windows-Sysmon/Operational`
3. **Linux Endpoint (`ubuntu-endpoint`)** — Ubuntu 22.04/24.04 LTS, 2 GB RAM
   - Enable `auditd` (optional) and collect `/var/log/auth.log` + `/var/log/syslog`
   - Install **Splunk Universal Forwarder** forwarding to `<ubuntu-siem-ip>:9997`

## 3. Controlled Attack Emulation Ideas (Atomic Red Team)

Execute 1 technique at a time, note the exact timestamp, then hunt for it in Splunk:

1. **Encoded PowerShell** — MITRE `T1059.001` (PowerShell)
2. **Scheduled Task Persistence** — MITRE `T1053.005` (Scheduled Task)
3. **SSH Brute-Force** — MITRE `T1110.001` (Password Guessing, inside isolated lab)

## 4. Verification Checklist

- [ ] Confirm events arrive in `index=windows`, `index=sysmon`, and `index=linux`
- [ ] Save 1 screenshot of a working Splunk Dashboard (redact sensitive host/IP details if needed)
- [ ] Document each test in `incident-reports/` using `TEMPLATE.md`
- [ ] Do **not** commit raw `.evtx`, `.pcap`, `.log`, or VM disk files
