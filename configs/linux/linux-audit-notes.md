# Ubuntu ARM64 Logging Notes (Optional)

Keep the Mac SSD lean by running Ubuntu Server ARM64 only when testing Linux detections (`T1110.001` SSH brute-force, `auditd` privilege changes), then snapshot/remove if space is tight.

## Key Log Files

- `/var/log/auth.log` — SSH logins, `sudo` usage, failed passwords
- `/var/log/syslog` — System events & service errors
- `/var/log/audit/audit.log` — Detailed syscall / file integrity / command execution (requires `auditd`)

## Minimal `auditd` Setup

```bash
sudo apt update && sudo apt install -y auditd
sudo systemctl enable --now auditd
```

## Forwarding Options

1. Ship `/var/log/auth.log` lines as JSON to Splunk HEC (`:8088`) using a short Python/curl script (works on ARM64 with zero x64 emulation).
2. Or export sanitized sample excerpts for replay inside Splunk (`index=linux`, `sourcetype=linux_secure`).
