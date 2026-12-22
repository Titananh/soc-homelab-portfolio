# Lộ trình 12 tuần trên Mac Apple Silicon: Splunk Free → Home Lab GitHub → `SC-200`

> **Tối ưu chi phí SV:** Học hết 8 module miễn phí trên Splunk Education + dựng Home Lab thật bằng **Splunk Free ($0)** *(không bắt buộc tốn $130 thi `SPLK-1001` ngay)*, dồn ngân sách thi **1 chứng chỉ duy nhất: `Microsoft SC-200`** (giá SV Việt Nam).
>
> **Cấu hình máy tham chiếu:** Mac Apple Silicon (`arm64`), **16 GB RAM**, ~**40 GiB ổ cứng trống**, đã có sẵn **`VMware Fusion.app`**. Nhịp học: **2–2,5 giờ/ngày** (cuối tuần 4 giờ).

---

## Chặng 1 — Tuần 1 đến Tuần 4: Splunk Free + Home Lab SOC (đủ nộp CV sớm nếu gấp)

| Tuần | Học gì (Kiến thức) | Thực hành Lab (Mac ARM64) | File cần commit lên GitHub |
| :---: | :--- | :--- | :--- |
| **1** | • `education.splunk.com` (free): **`Intro to Splunk`**, **`Working with Time`**<br>• Ôn nhanh TCP/IP, DNS, HTTP, SMB | Cài **Splunk Enterprise native ARM macOS `.dmg`** (bản `10.9.x`, nhẹ ổ cứng nhất) theo [docs/lab-setup.md](./docs/lab-setup.md); bật HEC `:8088`; nạp thử log mẫu luyện `earliest=`, `AND/OR/NOT`, wildcard `*` | • Cập nhật bảng tiến độ trong `README.md`<br>• Ghi chú lệnh hay dùng vào `queries/spl/README.md`<br>• 1 ảnh Splunk UI hoạt động (đã ẩn thông tin riêng) vào `screenshots/` |
| **2** | • **`Using Fields`**, **`Statistical Processing`**, **`Search Optimization`**<br>• Windows Event IDs (`4624/4625/4688/4698/4720/7045`) + Sysmon (`1/3/10/11/22`) | Chọn **Phương án A** (VM Windows 11 ARM64 trên VMware Fusion + Sysmon native + [send-to-splunk-hec.ps1](./configs/windows/send-to-splunk-hec.ps1)) **hoặc Phương án B** (nạp dataset JSON/EVTX chuẩn để tiết kiệm ổ cứng) | • Cập nhật `configs/splunk/inputs.conf` (đã làm sạch)<br>• Ghi thêm ít nhất 1–2 lỗi thật + cách sửa vào [docs/troubleshooting.md](./docs/troubleshooting.md)<br>• Ảnh bằng chứng telemetry đổ về Splunk trong `screenshots/` |
| **3** | • **`Visualizations`**, **`Leveraging Lookups and Subsearches`**, **`Scheduling Reports and Alerts`**<br>• Lướt **TryHackMe** rooms free (*Windows Event Logs / Wireshark*) | Mô phỏng an toàn **Atomic Red Team** kịch bản **`T1059.001`** (Encoded PowerShell) & **`T1053.005`** (Scheduled Task); dựng **1 Dashboard**, **2 Alert**, **1 CSV Lookup** | • Tạo `incident-reports/IR-001-encoded-powershell.md` (theo `TEMPLATE.md`, đủ *Hypothesis → Pivot → False Positive Tuning*)<br>• Commit 1 ảnh Dashboard/Alert + cập nhật `rules/sigma/` |
| **4** | • Đọc header email phishing (`SPF/DKIM/DMARC`) + Wireshark PCAP cơ bản<br>• Mở tài khoản **Microsoft Learn (email cá nhân)** & gửi xác minh **`Student - Verified`** | Mô phỏng **`T1110.001`** (Brute-force trong lab cô lập / log SSH mẫu); ghi lại hành vi admin hợp lệ nào gây **False Positive** và cách lọc | • Tạo `IR-002` (`T1053.005`) & `IR-003` (`T1110.001`)<br>• Hoàn thiện header comment + mục tuning trong `queries/spl/detections.spl`<br>• Cập nhật trạng thái bảng [incident-reports/README.md](./incident-reports/README.md) |

*(Ghi chú: Đến cuối Tuần 4, nếu gấp hạn OJT bạn đã có thể nộp CV kèm link repo + ghi `Microsoft SC-200 (In Progress)`.)*

---

## Chặng 2 — Tuần 5 đến Tuần 12: `Microsoft SC-200`

| Tuần | Học gì (SC-200 & DFIR) | Thực hành Lab | File cần commit lên GitHub |
| :---: | :--- | :--- | :--- |
| **5** | • Luyện **KQL** mỗi ngày trên **Kusto Playground** & game **KC7 Cyber** (`where, project, extend, summarize, join, bin, mv-expand`) | Dịch toàn bộ 3 kịch bản từ `SPL` sang `KQL` (`SecurityEvent`, `DeviceProcessEvents`, `Syslog`) | • Hoàn thiện comment so sánh SPL ↔ KQL trong `queries/kql/detections.kql` |
| **6–7** | • MS Learn `SC-200` — **Respond to security incidents (35–40%)**: Defender XDR (Endpoint, Identity, O365, Cloud Apps, Security Copilot) | Làm hết sandbox miễn phí tích hợp trong MS Learn + 2 lab **CyberDefenders** free (PCAP / Volatility) | • Tạo `IR-004` (triage PCAP hoặc Defender scenario) |
| **8–9** | • MS Learn `SC-200` — **Manage a SOC environment (40–45% — nặng nhất)**: Sentinel, Data Connectors, Analytics Rules, RBAC, Logic Apps | Theo [docs/sentinel-lab.md](./docs/sentinel-lab.md): mở **Azure Free Account ($200 credit/30 ngày)**, **đặt Budget Alert ngay**, dựng thử Sentinel + 2 rule + 1 playbook *(xoá resource sau khi chụp ảnh)* | • Cập nhật kết quả thực hành vào `docs/sentinel-lab.md` + ảnh chụp Analytics Rule/Playbook |
| **10** | • MS Learn `SC-200` — **Threat Hunting (20–25%)**: Advanced Hunting, Sentinel Graph, hunting notebooks, KQL data lake jobs; học chắc bảng **RBAC** | Viết thêm 2–3 hunting query (tìm *persistence / credential dumping*) | • Hoàn thiện `queries/kql/hunting.kql` |
| **11** | • Luyện đề tình huống (**Tutorials Dojo / MeasureUp**)<br>• Luyện **tra cứu nhanh Microsoft Learn** *(đề mở sách nhưng 120 phút / 40–60 câu)* | Làm full mock test, note các câu sai để vá lỗ hổng | • Rà soát toàn bộ repo: sửa chính tả, kiểm tra không lộ token/IP riêng/file `.log`/`.evtx` |
| **12** | • Kiểm tra **`Student - Verified`** trên Microsoft Learn → **đặt & thi `SC-200` (≥ 700/1000)** | Chuẩn bị **bài nói 90 giây** về lab: *kiến trúc → 1 vụ tấn công → query bắt lỗi → lọc False Positive → kết quả* | • Cập nhật badge `SC-200` vào `README.md`, **Pin repo** trên trang GitHub `Titananh` & gắn link vào **CV tiếng Anh 1 trang A4** |
