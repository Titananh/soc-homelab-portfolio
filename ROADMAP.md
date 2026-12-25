# Kế hoạch 10 tuần (Mac Apple Silicon, `SC-200`)

Ghi chép cá nhân cho 10 tuần tự học SOC theo hướng tiết kiệm: vá chắc nền tảng Mạng, Linux, Windows và SOC L1 trong 2 tuần đầu ($0), học 8 module miễn phí trên Splunk Education và làm home lab trên Splunk local, sau đó dồn lệ phí thi chứng chỉ `Microsoft SC-200` (giá sinh viên). `SPLK-1001` và `CCNA` được hoãn sang sau kỳ thực tập.

Máy đang dùng là Mac Apple Silicon (`arm64`), 16 GB RAM, khoảng 120 GiB ổ cứng trống, đã cài sẵn Splunk Enterprise `10.9.0.3` native.

## Ngày 0 (thiết lập Splunk)

Đã cài xong Splunk Enterprise `10.9.0.3`, đã sửa lỗi KV Store (`PKInstallSandbox`, xem [docs/troubleshooting.md](./docs/troubleshooting.md)), đã tạo 3 index `windows`, `sysmon`, `linux` và đã lưu [01-splunk-running.png](./screenshots/setup/01-splunk-running.png).

Còn lại là bật lại Splunk để chụp nốt 2 ảnh `screenshots/setup/02-indexes-setup.png` (bảng 3 index ở trạng thái `Active`) và `screenshots/setup/03-first-spl-search.png` (kết quả chạy `index=_internal (log_level=INFO OR log_level=WARN)`).

## Tuần 1 đến tuần 2 (vá nền tảng Mạng, Linux, Windows và SOC L1, chi phí $0)

| Tuần | Nội dung học | Thực hành trên Mac | Cập nhật GitHub |
| :---: | :--- | :--- | :--- |
| 1 | Ôn lại `CCNA ITN` trên Cisco NetAcad (Module `3, 8, 10, 11, 13, 14, 15`), kết hợp video nền tảng và quiz NotebookLM (nạp thêm cẩm nang SOC để bổ sung góc nhìn log HTTP, NAT, DHCP, Proxy, IDS/IPS). | Chạy `dig example.com +short`, `curl -sI https://example.com`, `sudo tcpdump -i en0 -n -c 15 'port 53 or port 443'`, `nc -zv example.com 443`. | Điền [notes/week-01-network.md](./notes/week-01-network.md) và lưu 3 ảnh đã cắt gọn vào `screenshots/fundamentals/` (`01-dns-http-check.png`, `02-tcpdump-handshake.png`, `03-nc-port-check.png`). |
| 2 | TryHackMe `Linux Fundamentals Part 1`, OverTheWire Bandit level `0` đến `10`, TryHackMe `Windows Fundamentals Part 1`, NetAcad `CyberOps Associate` (Event ID `4624/4625/4688/4698/4720/4732/1102`, Sysmon `1/3/10/11/12/13/22`, phân loại `TP/BTP/FP/FN`). | Luyện CLI đọc `/var/log/auth.log`, quyền `rwx`/SUID, giải mã Base64 UTF-16LE và hoàn thành bài kiểm tra 10 câu kiến thức nền đạt từ `8/10` trước khi sang tuần 3. | Điền [notes/week-02-linux-windows.md](./notes/week-02-linux-windows.md) và lưu 2 ảnh vào `screenshots/fundamentals/` (`04-linux-bandit-cli.png` đã che mật khẩu, `05-splunk-log-anatomy.png`). |

## Tuần 3 đến tuần 5 (Splunk Free và home lab)

| Tuần | Nội dung học | Thực hành trên Mac | Cập nhật GitHub |
| :---: | :--- | :--- | :--- |
| 3 | Học 8 module miễn phí trên `education.splunk.com` (ưu tiên `Intro to Splunk`, `Using Fields`, các lệnh `stats`, `top`, `rare`, `table`, `where`). | Tải dataset nhẹ từ Splunk Attack Data (Phương án B trong [docs/lab-setup.md](./docs/lab-setup.md)) và nạp vào các index `windows`, `sysmon`, `linux`. | Cập nhật `configs/splunk/inputs.conf` nếu cần, ghi chú query vào `queries/spl/README.md`, chụp ảnh log đổ vào index. |
| 4 | Thực hành phân tích tấn công trên endpoint Windows và quy tắc Sigma. | Phân tích kịch bản `T1059.001` (Encoded PowerShell) và `T1053.005` (Scheduled Task), kiểm thử rule trong `rules/sigma/`, dựng dashboard và alert. Chụp ảnh alert trước khi hết hạn bản dùng thử 60 ngày (khoảng `21/02/2027`). | Viết `IR-001` (`T1059.001`) và `IR-002` (`T1053.005`) theo `incident-reports/TEMPLATE.md`, lưu ảnh đã che thông tin riêng. |
| 5 | Đọc email header phishing (`SPF/DKIM/DMARC`) và điều tra brute-force. Mở tài khoản Microsoft Learn bằng email cá nhân và xác minh `Student - Verified`. | Phân tích kịch bản `T1110.001` (brute-force SSH hoặc RDP), ghi rõ cách loại trừ false positive và tinh chỉnh ngưỡng query. | Viết `IR-003` (`T1110.001`), cập nhật `queries/spl/detections.spl` và bảng [incident-reports/README.md](./incident-reports/README.md). |

Hết tuần 5 đã có thể nộp CV thực tập kèm link repo này và ghi `Microsoft SC-200 (In Progress)`.

## Tuần 6 đến tuần 10 (`Microsoft SC-200`, blueprint cập nhật `19/01/2027`)

| Tuần | Nội dung học | Thực hành | Cập nhật GitHub |
| :---: | :--- | :--- | :--- |
| 6 | Luyện KQL hằng ngày trên Kusto Playground và KC7 Cyber (`where`, `project`, `extend`, `summarize`, `join`, `bin`, `mv-expand`). | Dịch 3 kịch bản từ SPL sang KQL (`SecurityEvent`, `DeviceProcessEvents`, `Syslog`). | Cập nhật đối chiếu SPL với KQL trong `queries/kql/detections.kql`. |
| 7 | MS Learn `SC-200`, phần Respond to security incidents (35% đến 40%: Defender XDR, Entra ID, Purview, Security Copilot). | Hoàn thành sandbox có sẵn trên MS Learn và 1 đến 2 bài lab triage miễn phí trên CyberDefenders. | Viết `IR-004` cho bài triage Defender hoặc PCAP. |
| 8 | MS Learn `SC-200`, phần Manage a security operations environment (40% đến 45%: Sentinel, Data Connectors, Analytics Rules, Data lake tier, RBAC, Automation và Playbooks). | Thực hành theo [docs/sentinel-lab.md](./docs/sentinel-lab.md) bằng Azure Free Account ($200 credit/30 ngày), đặt Budget Alert trước, xong xóa resource group. | Ghi kết quả test vào `docs/sentinel-lab.md`, thêm ảnh đã che subscription và email. |
| 9 | MS Learn `SC-200`, phần Perform threat hunting (20% đến 25%: Advanced Hunting, Sentinel Graph, hunting jobs). | Tự viết thêm 2 đến 3 hunting query về persistence hoặc credential dumping. | Cập nhật `queries/kql/hunting.kql`. |
| 10 | Làm Practice Assessment trên AI Skills Navigator hoặc Microsoft Learn, tập tra cứu tài liệu nhanh khi thi mở sách (thi tiếng Anh có thể xin thêm 30 phút ESL). | Kiểm tra trạng thái `Student - Verified`, đăng ký thi `SC-200` (đạt từ `700/1000`), tập kể ngắn gọn về kiến trúc lab và 1 case điều tra. | Cập nhật kết quả `SC-200` ở `README.md`, pin repo trên trang cá nhân GitHub và gắn link vào CV 1 trang. |
