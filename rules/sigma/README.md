# Sigma rules

Vendor-neutral rules in Sigma YAML format so one detection idea translates cleanly into Splunk SPL, Microsoft Sentinel or Defender KQL, Wazuh, and Elastic.

Rules stay at `status: experimental` until tested against real or replayed logs here with false positives recorded.

| File | MITRE ATT&CK | Status |
| :--- | :--- | :--- |
| [encoded-powershell.yml](./encoded-powershell.yml) | `T1059.001` | Experimental (untested) |
