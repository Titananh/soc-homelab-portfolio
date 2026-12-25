# Tuần 2: Linux, Windows, Sysmon và SOC L1

Trạng thái: Đang thực hiện

## Nguồn học

Hoàn thành TryHackMe `Linux Fundamentals Part 1`, OverTheWire Bandit từ level `0` đến `10`, TryHackMe `Windows Fundamentals Part 1` và đọc lại phần nền tảng hệ điều hành, triage cảnh báo trong `CyberOps Associate` (NetAcad). Bổ sung bảng Event ID Windows, Sysmon và khung phân loại `TP/BTP/FP/FN` từ cẩm nang SOC vào NotebookLM.

## Thực hành

- [ ] OverTheWire Bandit level `0` đến `10` (không đăng mật khẩu qua màn lên GitHub)
- [ ] Thực hành lọc dòng lỗi trong file mẫu giống `/var/log/auth.log` bằng `grep -iE`, `awk`, `wc -l`
- [ ] Tự giải mã một chuỗi PowerShell `-enc` định dạng UTF-16LE Base64
- [ ] Tự làm bài kiểm tra 10 câu kiến thức nền đạt từ `8/10` trước khi sang tuần 3

## Ghi chú ngắn để tự điền

### 7 thư mục Linux hay kiểm tra

Ghi lại vai trò và lý do SOC theo dõi `/etc`, `/var/log`, `/tmp`, `/dev/shm`, `/home`, `/root`, `/proc`.

(tự điền)

### Quyền `rwx`, SUID và lệnh lọc `/var/log/auth.log`

Tóm tắt cách tính `4-2-1`, rủi ro `chmod 777`, cờ SUID (`-rwsr-xr-x`, lệnh tìm `find / -perm -4000 2>/dev/null`), và câu lệnh đếm đăng nhập sai trên SSH.

(tự điền)

### Windows: 4 vị trí persistence, Event ID và Sysmon

- 4 vị trí bám trụ thường gặp (Registry Run Keys, Scheduled Tasks, Windows Services, Startup Folder hoặc WMI)
- Windows Event ID cốt lõi: `4624`, `4625`, `4688`, `4698`, `4720`, `4732`, `1102` (kèm Logon Type `2`, `3`, `10`)
- Sysmon Event ID cốt lõi: `1`, `3`, `10`, `11`, `12/13`, `22`

(tự điền nghĩa và trường quan trọng của từng mã)

### Phân loại cảnh báo SOC L1

| Loại | Giải thích bằng lời của mình | Ví dụ ngắn |
| :--- | :--- | :--- |
| True Positive (`TP`) | (tự điền) | (tự điền) |
| Benign True Positive (`BTP`) | (tự điền) | (tự điền) |
| False Positive (`FP`) | (tự điền) | (tự điền) |
| False Negative (`FN`) | (tự điền) | (tự điền) |

## Ảnh chụp dự kiến

Chưa chụp. Khi hoàn thành, che mật khẩu level tiếp theo của Bandit và mọi thông tin riêng tư trước khi lưu vào `screenshots/fundamentals/`:

- `screenshots/fundamentals/04-linux-bandit-cli.png`
- `screenshots/fundamentals/05-splunk-log-anatomy.png`
