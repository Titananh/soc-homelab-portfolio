# Troubleshooting log

Short notes on setup problems hit during the lab, what caused them, and how they were fixed.

## Issue 001: Splunk Universal Forwarder on Windows 11 ARM64

Environment: Apple Silicon Mac (`arm64`), VMware Fusion, Windows 11 ARM64 guest.

Problem: Splunk does not provide a native Windows ARM64 Universal Forwarder installer. Under x64 emulation, kernel-mode drivers, `WinEventLog://` inputs, and the Splunk Add-on for Microsoft Windows are not officially supported.

Workaround: Enable native ARM64 Sysmon (built-in Windows 11 optional feature or `Sysmon64a.exe`), then push selected Security and Sysmon events as JSON to Splunk HEC using `configs/windows/send-to-splunk-hec.ps1`. Keep TLS on where possible, or use `-UseHttp` only inside an isolated host-only lab network.

Status: Documented ahead of VM testing; update with real test output once Option A runs.

## Issue 002: KV Store failed after fresh macOS .dmg install (Splunk 10.9.0.3)

Environment: Apple Silicon Mac (`arm64`), Splunk Enterprise `10.9.0.3` native ARM macOS `.dmg` installer.

Error or symptom: Splunk Web showed the red notification `KV Store changed status to failed. Failed to sync collection configurations.` after initial launch. `sup-pkg-kvstore-pdl.log` stayed in `awaiting_dependencies`, and `splunkd.log` logged HTTP `502 Connection refused` against the local sidecar.

Root cause: `splunkd` launched directly from the macOS installer inherited deleted installer environment variables (`TMPDIR` and `INSTALLER_TEMP` pointing to `/private/tmp/PKInstallSandbox.<id>/tmp`). Because that path was removed after installation, the embedded Postgres sidecar failed in `sup-pkg-postgres-stdout.log` when creating its temporary password file (`no such file or directory`), preventing `kvstore-pdl` from starting.

Fix: Stop and restart Splunk from a clean regular user Terminal session (no `sudo` required for the user-owned macOS `.dmg` install) so `splunkd` picks up the normal macOS `TMPDIR`:

```bash
/Applications/Splunk/bin/splunk stop && /Applications/Splunk/bin/splunk start
```

Takeaway: Always restart Splunk once from a clean Terminal after installing the macOS `.dmg` package. The companion yellow warning about an empty `allowedDomainList` in `alert_actions.conf` is safe to ignore in a local lab without SMTP, or can be cleared by adding `localhost` under Server Settings, Email Settings, Email Domains.

Status: Verified fixed on Dec 25, 2026 (`sup-pkg-kvstore-pdl.log` reported `Health check reply with response status: healthy`).

## Blank entry template

```markdown
## Issue XXX: Short title

Environment:
Error or symptom:
Root cause:
Fix:
Takeaway:
```
