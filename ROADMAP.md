# Kế hoạch 12 tuần (Mac Apple Silicon, `SC-200`)

Ghi chép cá nhân cho 12 tuần tự học SOC theo hướng tiết kiệm: học hết 8 module miễn phí trên Splunk Education và làm lab bằng Splunk Free, sau đó dồn lệ phí thi chứng chỉ `Microsoft SC-200` (giá sinh viên). Nếu dư ngân sách sau này mới thi thêm `SPLK-1001`.

Máy đang dùng: Mac Apple Silicon (`arm64`), 16 GB RAM, khoảng 40 GiB ổ cứng trống, có sẵn `VMware Fusion.app`. Nhịp học dự kiến 2 đến 2,5 giờ mỗi ngày thường, cuối tuần 4 giờ.

## Tuần 1 đến tuần 4 (Splunk Free và home lab)

| Tuần | Nội dung học | Thực hành trên Mac | Cập nhật GitHub |
| :---: | :--- | :--- | :--- |
| 1 | Module free trên `education.splunk.com`: `Intro to Splunk`, `Working with Time`. Ôn TCP/IP, DNS, HTTP, SMB. | Cài Splunk Enterprise native ARM macOS `.dmg` bản `10.9.x` theo [docs/lab-setup.md](./docs/lab-setup.md). Bật HEC `:8088`, nạp log mẫu tập `earliest=`, `AND/OR/NOT`, wildcard `*`. | Cập nhật tiến độ ở `README.md`, thêm ghi chú vào `queries/spl/README.md`, lưu 1 ảnh giao diện Splunk vào `screenshots/`. |
| 2 | `Using Fields`, `Statistical Processing`, `Search Optimization`. Ôn Windows Event ID (`4624/4625/4688/4698/4720/7045`) và Sysmon (`1/3/10/11/22`). | Theo Phương án B (nạp dataset JSON/EVTX công khai cho nhẹ ổ cứng), hoặc Phương án A nếu đã dọn thêm SSD để chạy VM Win 11 ARM64 với [send-to-splunk-hec.ps1](./configs/windows/send-to-splunk-hec.ps1). | Cập nhật `configs/splunk/inputs.conf`, ghi lỗi thực tế và cách sửa vào [docs/troubleshooting.md](./docs/troubleshooting.md), chụp ảnh log đổ vào index. |
| 3 | `Visualizations`, `Leveraging Lookups and Subsearches`, `Scheduling Reports and Alerts`. Xem thêm room free về Windows Event Logs và Wireshark trên TryHackMe. | Chạy hoặc phân tích kịch bản `T1059.001` (Encoded PowerShell) và `T1053.005` (Scheduled Task). Dựng 1 dashboard, 2 alert, 1 CSV lookup. | Viết `incident-reports/IR-001-encoded-powershell.md` theo `TEMPLATE.md`, lưu ảnh dashboard/alert (đã che thông tin riêng), kiểm thử rule trong `rules/sigma/`. |
| 4 | Đọc email header phishing (`SPF/DKIM/DMARC`) và PCAP cơ bản bằng Wireshark. Mở tài khoản Microsoft Learn bằng email cá nhân và xác minh `Student - Verified`. | Phân tích kịch bản `T1110.001` (brute-force SSH hoặc Windows). Tìm xem hành vi hợp lệ nào gây false positive và thử lọc nhiễu. | Viết `IR-002` (`T1053.005`) và `IR-003` (`T1110.001`), chỉnh phần tuning trong `queries/spl/detections.spl`, cập nhật bảng [incident-reports/README.md](./incident-reports/README.md). |

Nếu hạn nộp CV OJT gấp, hết tuần 4 đã có thể gửi hồ sơ kèm link repo này và ghi `Microsoft SC-200 (In Progress)`.

## Tuần 5 đến tuần 12 (`Microsoft SC-200`)

| Tuần | Nội dung học | Thực hành | Cập nhật GitHub |
| :---: | :--- | :--- | :--- |
| 5 | Luyện KQL mỗi ngày trên Kusto Playground và KC7 Cyber (`where`, `project`, `extend`, `summarize`, `join`, `bin`, `mv-expand`). | Dịch 3 kịch bản từ SPL sang KQL (`SecurityEvent`, `DeviceProcessEvents`, `Syslog`). | Bổ sung ghi chú đối chiếu SPL với KQL trong `queries/kql/detections.kql`. |
| 6 đến 7 | MS Learn `SC-200`, phần Respond to security incidents (35% đến 40%): Defender XDR (Endpoint, Identity, O365, Cloud Apps, Security Copilot). | Hoàn thành sandbox có sẵn trên MS Learn và 2 lab PCAP hoặc Volatility miễn phí trên CyberDefenders. | Viết `IR-004` cho bài triage PCAP hoặc Defender. |
| 8 đến 9 | MS Learn `SC-200`, phần Manage a security operations environment (40% đến 45%): Sentinel, Data Connectors, Analytics Rules, RBAC, Logic Apps. | Theo [docs/sentinel-lab.md](./docs/sentinel-lab.md): mở Azure Free Account ($200 credit/30 ngày), đặt Budget Alert trước, thử tạo Sentinel, 2 rule và 1 playbook, xong xóa resource group. | Ghi kết quả test vào `docs/sentinel-lab.md`, thêm ảnh đã che subscription/email vào `screenshots/`. |
| 10 | MS Learn `SC-200`, phần Perform threat hunting (20% đến 25%): Advanced Hunting, Sentinel Graph, hunting notebooks, KQL data lake jobs, bảng phân quyền RBAC. | Tự viết thêm 2 đến 3 hunting query về persistence hoặc credential dumping. | Cập nhật `queries/kql/hunting.kql`. |
| 11 | Làm đề tình huống (Tutorials Dojo hoặc MeasureUp) và tập tra cứu nhanh Microsoft Learn (thi mở sách nhưng chỉ có 120 phút cho 40 đến 60 câu). | Chữa kỹ các câu làm sai, ghi chú lại bảng log và vai trò RBAC hay nhầm. | Soát lại toàn bộ repo, kiểm tra chính tả và chắc chắn không lọt token, IP riêng hay file `.log`/`.evtx`. |
| 12 | Kiểm tra trạng thái `Student - Verified` trên Microsoft Learn rồi đăng ký thi `SC-200` (cần đạt từ 700/1000). | Tập kể lại trong 90 giây về kiến trúc lab, 1 kịch bản điều tra, câu query phát hiện và cách giảm false positive. | Cập nhật kết quả `SC-200` ở `README.md`, pin repo trên trang cá nhân GitHub và gắn link vào CV tiếng Anh 1 trang. |
