# Sigma Rules

Vendor-neutral detection rules written in **Sigma YAML** so the same logic translates cleanly into **Splunk SPL**, **Microsoft Sentinel / Defender KQL**, **Wazuh**, or **Elastic**.

Every rule stays `status: experimental` until tested against live/replayed telemetry in this lab (with false positives documented).

| File | MITRE ATT&CK | Status |
| :--- | :--- | :--- |
| [encoded-powershell.yml](./encoded-powershell.yml) | `T1059.001` | Experimental (untested) |
