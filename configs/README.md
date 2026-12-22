# Sanitized configs

Templates stored here contain placeholders only. Keep real passwords, HEC tokens, private keys, and personal IP addresses out of Git.

- `splunk/inputs.conf`: reference receiver port (`9997`) and optional local file monitor for Splunk Enterprise.
- `splunk/docker-compose.yml`: optional `linux/amd64` Docker Compose setup for Apple Silicon Macs if Docker Desktop or OrbStack is installed.
- `windows/send-to-splunk-hec.ps1`: PowerShell shipper that sends Windows 11 ARM64 Security and Sysmon events to Splunk HEC as JSON.
- `linux/linux-audit-notes.md`: notes for Ubuntu ARM64 `auth.log` and `auditd` collection.
