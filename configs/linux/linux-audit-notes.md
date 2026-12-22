# Ubuntu ARM64 logging notes

Only run an Ubuntu Server ARM64 VM when testing Linux detections such as `T1110.001` (SSH brute-force) or `auditd` rule changes, then snapshot or remove it if disk space is tight.

## Common log files

- `/var/log/auth.log`: SSH logins, `sudo` commands, and failed passwords
- `/var/log/syslog`: general system and service events
- `/var/log/audit/audit.log`: syscall, file, and command audit records (after installing `auditd`)

## Enable `auditd`

```bash
sudo apt update && sudo apt install -y auditd
sudo systemctl enable --now auditd
```

## Getting logs into Splunk

Send lines from `/var/log/auth.log` as JSON to Splunk HEC (`:8088`) with a small Python or `curl` script (avoids x64 emulation), or copy sanitized excerpts for replay under `index=linux` and `sourcetype=linux_secure`.
