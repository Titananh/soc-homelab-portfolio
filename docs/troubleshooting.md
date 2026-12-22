# Troubleshooting log

Short notes on setup problems hit during the lab, what caused them, and how they were fixed.

## Issue 001: Splunk Universal Forwarder on Windows 11 ARM64

Environment: Apple Silicon Mac (`arm64`), VMware Fusion, Windows 11 ARM64 guest.

Problem: Splunk does not provide a native Windows ARM64 Universal Forwarder installer. Under x64 emulation, kernel-mode drivers, `WinEventLog://` inputs, and the Splunk Add-on for Microsoft Windows are not officially supported.

Workaround: Enable native ARM64 Sysmon (built-in Windows 11 optional feature or `Sysmon64a.exe`), then push selected Security and Sysmon events as JSON to Splunk HEC using `configs/windows/send-to-splunk-hec.ps1`. Keep TLS on where possible, or use `-UseHttp` only inside an isolated host-only lab network.

Status: Documented ahead of VM testing; update with real test output once Option A runs.

## Blank entry template

```markdown
## Issue XXX: Short title

Environment:
Error or symptom:
Root cause:
Fix:
Takeaway:
```
