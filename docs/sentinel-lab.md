# Microsoft Sentinel Lab Guide (`SC-200` Weeks 8–9)

> **Cost safety:** Always create an Azure **Budget Alert** (e.g., `$5` / `$20` threshold) immediately after activating your Azure Free Account (`$200` credit / 30 days). Delete the resource group once you finish capturing screenshots and verifying rules.

## Scope to Practice

1. Create a dedicated **Resource Group** (e.g., `rg-sc200-lab`).
2. Create a **Log Analytics Workspace** and onboard **Microsoft Sentinel**.
3. Enable a lightweight connector or upload sample JSON/CSV security logs (keep ingestion minimal).
4. Recreate **2 Analytics Rules** from `../queries/kql/detections.kql` and map their **MITRE ATT&CK** tactics/techniques.
5. Configure **1 basic Automation Rule + Logic App Playbook** (e.g., tag incident or send summary).
6. Review **RBAC least-privilege roles** heavily tested in `SC-200`:
   - `Microsoft Sentinel Reader`
   - `Microsoft Sentinel Responder`
   - `Microsoft Sentinel Contributor`
   - `Logic App Contributor`
   - `Security Reader` / `Security Administrator`
7. Save sanitized screenshots into `../screenshots/`, then **delete `rg-sc200-lab`** when done.

## Verification Status

- [ ] Budget alert configured before Sentinel deployment
- [ ] Workspace & Sentinel onboarded
- [ ] 2 KQL Analytics Rules validated
- [ ] 1 Automation Rule / Playbook tested
- [ ] Resource group cleaned up (`rg-sc200-lab` deleted)
