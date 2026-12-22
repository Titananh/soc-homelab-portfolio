# Sanitized Lab Configs

Only store **sanitized** configuration templates here. Never commit real passwords, HEC tokens, private keys, or personal IP addresses.

- `splunk/inputs.conf` — Reference receiver & index inputs for Splunk Enterprise.
- `splunk/docker-compose.yml` — Optional `linux/amd64` Docker Compose for Apple Silicon Macs (if using Docker Desktop/OrbStack).
- `windows/send-to-splunk-hec.ps1` — PowerShell script to ship Windows 11 ARM64 Security & Sysmon events to Splunk HEC as JSON (workaround for lack of native ARM64 Splunk Universal Forwarder).
- `linux/linux-audit-notes.md` — Notes for Ubuntu ARM64 `auth.log` / `auditd` forwarding.
