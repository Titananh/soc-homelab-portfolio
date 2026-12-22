# Troubleshooting Log ("Messy Bits")

Hiring managers value candidates who hit real lab obstacles, inspect logs, and solve them instead of pretending everything worked on the first try. Record each issue concisely here.

---

## Issue 001 — Windows 11 ARM64 + Splunk Universal Forwarder (`WinEventLog://` Limitation)

- **Environment:** Apple Silicon Mac (`arm64`), VMware Fusion, Windows 11 ARM64 guest
- **Problem:** Splunk does not ship a native Windows ARM64 Universal Forwarder installer. Running the x64 forwarder under Windows emulation does not officially support kernel-mode components or `WinEventLog://` collection and the Splunk Add-on for Microsoft Windows.
- **Decision / Workaround:**
  1. Enable **native ARM64 Sysmon** (Windows 11 Optional Feature or `Sysmon64a.exe`).
  2. Ship Security & Sysmon events as structured JSON over **Splunk HTTP Event Collector (HEC)** via `configs/windows/send-to-splunk-hec.ps1` (with SSL verification enabled or lab-only switch clearly scoped).
- **Status:** Documented design workaround *(update with verification notes once VM test runs)*.

---

## Issue Template (Copy Below for Real Errors You Hit)

```markdown
## Issue XXX — [Short Title]

- **Environment:**
- **Symptom / Error Message:**
- **Root Cause:**
- **Fix Applied:**
- **Lesson Learned:**
```
