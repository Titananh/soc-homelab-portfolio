# Microsoft Sentinel lab notes (`SC-200`)

Set an Azure Budget Alert (for example $5 and $20) right after activating the Azure Free Account ($200 credit for 30 days). Delete the resource group once testing and screenshots are finished so idle ingestion never eats the credit.

## Checklist

1. Create a dedicated resource group named `rg-sc200-lab`.
2. Deploy a Log Analytics Workspace and attach Microsoft Sentinel.
3. Turn on one lightweight connector or upload a small sample of JSON/CSV logs.
4. Rebuild two Analytics Rules from `../queries/kql/detections.kql` and map their MITRE ATT&CK tactics and techniques.
5. Add one Automation Rule linked to a simple Logic App playbook (for instance tagging an incident).
6. Test and review the least-privilege RBAC roles covered in `SC-200`: `Microsoft Sentinel Reader`, `Microsoft Sentinel Responder`, `Microsoft Sentinel Contributor`, `Logic App Contributor`, `Security Reader`, and `Security Administrator`.
7. Save redacted screenshots to `../screenshots/` and delete `rg-sc200-lab`.

## Progress

- [ ] Budget alert created before deploying Sentinel
- [ ] Workspace and Sentinel deployed
- [ ] Two KQL Analytics Rules tested
- [ ] One Automation Rule and Logic App playbook tested
- [ ] `rg-sc200-lab` deleted after testing
