# Lộ trình 12 tuần: `SPLK-1001` → Home Lab SOC → `SC-200`

> Nhịp học đề xuất: **2–2,5 giờ/ngày** (cuối tuần 4 giờ). Học đến đâu tick `[x]` và push ghi chú/query/báo cáo lên repo này đến đó.

---

## Chặng 1 — Tuần 1 đến Tuần 4: `SPLK-1001` + Home Lab Splunk

### Tuần 1: Nền tảng Splunk & Tìm kiếm cơ bản
- [ ] Tạo tài khoản miễn phí trên [education.splunk.com](https://education.splunk.com) (email cá nhân)
- [ ] Hoàn thành module **`Intro to Splunk`**
- [ ] Hoàn thành module **`Working with Time`**
- [ ] Cài **Splunk Enterprise (Free/Trial)** trên Ubuntu VM hoặc Docker theo [docs/lab-setup.md](./docs/lab-setup.md)
- [ ] Nạp log mẫu (`/var/log/auth.log` hoặc sample data) và luyện `earliest=`, `latest=`, `AND / OR / NOT`, wildcard `*`

### Tuần 2: Fields, Pipeline SPL & Thống kê (~50% đề)
- [ ] Hoàn thành module **`Using Fields`**
- [ ] Hoàn thành module **`Statistical Processing`** (`top`, `rare`, `stats`)
- [ ] Hoàn thành module **`Search Optimization`**
- [ ] Tự viết lại 15–20 câu truy vấn SPL không nhìn tài liệu (dùng [queries/spl/README.md](./queries/spl/README.md))

### Tuần 3: Dashboard, Lookup, Alert + Dựng Home Lab thật
- [ ] Hoàn thành module **`Visualizations`**
- [ ] Hoàn thành module **`Leveraging Lookups and Subsearches`**
- [ ] Hoàn thành module **`Scheduling Reports and Alerts`**
- [ ] Dựng 1 Windows VM (Sysmon + Splunk Universal Forwarder) + 1 Linux VM gửi log về Splunk
- [ ] Chạy thử an toàn 2–3 kỹ thuật bằng **Atomic Red Team** (*Encoded PowerShell*, *Scheduled Task*, *SSH Brute-force*)
- [ ] Tạo **1 Dashboard**, **2 Alert**, **1 CSV Lookup** — chụp ảnh đã làm mờ IP/tài khoản nhạy cảm vào `screenshots/`
- [ ] Viết **2–3 báo cáo** từ [incident-reports/TEMPLATE.md](./incident-reports/TEMPLATE.md) và cập nhật [incident-reports/README.md](./incident-reports/README.md)

### Tuần 4: Ôn đề & Thi `SPLK-1001` ($130)
- [ ] Làm lại quiz của cả 8 module, rà theo official blueprint (tập trung phần 2→5 chiếm 72%)
- [ ] Đặt lịch thi **`SPLK-1001`** qua Pearson VUE (60 câu / 60 phút — thực tế 57 phút làm bài)
- [ ] **Đậu `SPLK-1001`** & cập nhật trạng thái trong `README.md`

---

## Chặng 2 — Tuần 5 đến Tuần 12: `Microsoft SC-200`

### Tuần 5: Xác minh SV & Cày KQL
- [ ] Tạo tài khoản **Microsoft Learn bằng email cá nhân** (không dùng email FPT làm tài khoản chính)
- [ ] Xác minh sinh viên tại *Profile Settings → Interest Survey → Career Paths → Student* (`Student - Verified`)
- [ ] Luyện KQL mỗi ngày trên **Kusto Playground** & **KC7 Cyber** (`where`, `project`, `extend`, `summarize`, `join`, `bin`, `mv-expand`)

### Tuần 6–7: Incident Response & Defender XDR (35–40% đề)
- [ ] Học path `SC-200` trên Microsoft Learn phần **Microsoft Defender XDR** (Endpoint, Identity, O365, Cloud Apps, Security Copilot)
- [ ] Thực hành trên sandbox miễn phí tích hợp trong Microsoft Learn
- [ ] Chuyển đổi & kiểm tra lại các query từ `queries/spl/detections.spl` sang `queries/kql/detections.kql`

### Tuần 8–9: Microsoft Sentinel & Automation (40–45% đề — nặng nhất)
- [ ] Mở **Azure Free Account ($200 credit/30 ngày)** và đặt **Budget Alert** ngay lập tức
- [ ] Triển khai Log Analytics Workspace + Microsoft Sentinel (tắt/xoá tài nguyên sau khi test xong để không tốn credit)
- [ ] Thực hành Data Connectors, Analytics Rules, RBAC (Least Privilege), Workbooks, Logic App Playbooks

### Tuần 10: Threat Hunting (20–25% đề)
- [ ] Ôn Advanced Hunting, Sentinel Graph, hunting notebooks, KQL data lake jobs
- [ ] Rà lại bảng phân quyền RBAC (*Sentinel Reader, Logic App Contributor, Security Admin...*)

### Tuần 11: Luyện đề & Kỹ năng tra sách
- [ ] Luyện bộ đề tình huống (Tutorials Dojo hoặc MeasureUp)
- [ ] Tập tra cứu nhanh trên Microsoft Learn (đề SC-200 cho phép mở Learn trực tiếp, nhưng chỉ có 120 phút / 40–60 câu)

### Tuần 12: Thi `SC-200` & Hoàn thiện CV nộp OJT
- [ ] Kiểm tra trạng thái **`Student - Verified`** trên Microsoft Learn **trước khi thanh toán Pearson VUE**
- [ ] **Đậu `SC-200`** (≥ 700/1000) & cập nhật `README.md`
- [ ] Xuất CV tiếng Anh 1 trang A4 + gắn link repo `https://github.com/Titananh/soc-homelab-portfolio`
- [ ] Tập giải thích miệng 1 kịch bản điều tra đầu-cuối (3–5 phút) để sẵn sàng phỏng vấn
