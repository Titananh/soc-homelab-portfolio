# Tuần 1: Mạng tối thiểu cho SOC

Trạng thái: Đang thực hiện

## Nguồn học

Ôn lại các bài chọn lọc trong `CCNA: Introduction to Networks` (Cisco NetAcad, Module `3, 8, 10, 11, 13, 14, 15`), kết hợp video tóm tắt và quiz trong NotebookLM. Nạp thêm cẩm nang SOC vào NotebookLM để bổ sung góc nhìn đọc log HTTP, NAT, DHCP, Proxy và IDS/IPS vốn ít được nhấn mạnh trong khóa mạng thuần.

## Thực hành trên Mac

- [ ] `dig example.com +short`
- [ ] `curl -sI https://example.com`
- [ ] `sudo tcpdump -i en0 -n -c 15 'port 53 or port 443'`
- [ ] `nc -zv example.com 443`

## Ghi chú ngắn để tự điền

### Đối chiếu OSI, TCP/IP và dấu vết log SOC

| Tầng OSI | Tầng TCP/IP | Giao thức chính | SOC hay soi gì trong log |
| :---: | :--- | :--- | :--- |
| L7 đến L5 | Application | HTTP/HTTPS, DNS, SMTP, SMB, RDP | (tự điền) |
| L4 | Transport | TCP, UDP, port | (tự điền) |
| L3 | Internet | IPv4, IPv6, ICMP, NAT | (tự điền) |
| L2 đến L1 | Network Access | Ethernet, MAC, ARP, VLAN | (tự điền) |

### Private IP (RFC 1918) và CIDR hay gặp

Ghi lại 3 dải Private IP (`10.0.0.0/8`, `172.16.0.0/12`, `192.168.0.0/16`), lưu ý bẫy `172.32.x.x` là địa chỉ Public, `169.254.169.254` là cloud metadata, và ý nghĩa `/24`, `/25`, `/26`, `/30`, `/32`.

(tự điền sau khi làm xong quiz)

### Cờ TCP trong `tcpdump`

| Cờ | Ý nghĩa ngắn | Dấu hiệu đáng nghi |
| :---: | :--- | :--- |
| `[S]` | (tự điền) | (tự điền) |
| `[S.]` | (tự điền) | (tự điền) |
| `[.]` | (tự điền) | (tự điền) |
| `[F]` | (tự điền) | (tự điền) |
| `[R]` | (tự điền) | (tự điền) |

### 8 cổng dịch vụ hay gặp nhất

Tự tóm tắt mục đích và rủi ro của các cổng `21`, `22`, `25/587`, `53`, `80/443`, `445`, `3389`, `4444`.

(tự điền)

## Ảnh chụp dự kiến

Chưa chụp. Khi hoàn thành thực hành, cắt bỏ thanh bookmark, URL cá nhân, cửa sổ chat và che IP thật trước khi lưu vào `screenshots/fundamentals/`:

- `screenshots/fundamentals/01-dns-http-check.png`
- `screenshots/fundamentals/02-tcpdump-handshake.png`
- `screenshots/fundamentals/03-nc-port-check.png`
