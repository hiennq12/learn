# 🎤 Interview Prep — Rubric, Ngân hàng câu hỏi, Cheat sheet Estimation

## Rubric

### Interviewer chấm gì? (4 trục)

| Trục | Họ quan sát điều gì | Cách thể hiện tốt |
|---|---|---|
| 1. Dẫn dắt bài toán | Có hỏi requirements trước khi giải không? Có tự đi tiếp không hay chờ nhắc? | Mở đầu bằng câu hỏi scope; chốt functional + non-functional requirements thành lời trước khi vẽ |
| 2. Kiến thức rộng & sâu | Biết đủ khối cơ bản? Đào sâu được 1–2 chỗ? | High-level đủ khối chuẩn; chủ động đề nghị "tôi sẽ deep-dive vào phần X vì nó là bottleneck" |
| 3. Tư duy định lượng | Có ước lượng số không hay chỉ nói cảm tính? | Estimation QPS/storage ngay sau requirements; dùng số để biện minh quyết định ("500 QPS thì 1 Postgres đủ, chưa cần shard") |
| 4. Giao tiếp & trade-off | Có nói to suy nghĩ không? Mỗi lựa chọn có nêu đánh đổi không? | Luôn nêu ≥2 phương án + lý do chọn; chủ động nói điểm yếu của thiết kế của chính mình |

### Kỳ vọng theo level

| Level | Kỳ vọng |
|---|---|
| Junior / Fresher | Nắm khối cơ bản (LB, cache, DB, MQ), vẽ được high-level hợp lý, hiểu trade-off lớn (SQL vs NoSQL). Được phép cần gợi ý ở deep-dive |
| Middle | Tự dẫn dắt cả buổi, estimation thành thạo, deep-dive được 2–3 thành phần, xử lý được follow-up "10x traffic thì sao?" |
| Senior | Như middle + chủ động nêu failure mode, chiến lược migration/rollout, chi phí vận hành, và nói được "ở scale này chưa cần X" |

### 🚩 Red flags cần tránh

1. **Nhảy thẳng vào giải pháp** khi chưa hỏi requirements — red flag lớn nhất
2. Chỉ có 1 phương án, không nêu trade-off ("dùng Kafka" — vì sao? so với gì?)
3. Nhồi buzzword không giải thích được khi bị hỏi lại ("dùng blockchain/microservices cho chắc")
4. Im lặng quá lâu — interviewer không chấm được suy nghĩ trong đầu bạn
5. Over-engineering: shard DB + 5 loại cache cho hệ 100 user
6. Bỏ qua con số: không estimation hoặc estimation xong vứt đó không dùng
7. Cãi/phòng thủ khi được góp ý — hãy nói "đúng, cách đó tốt hơn vì..."

### Câu hỏi scope nên hỏi ở bước 1 (in ra học thuộc)

- Tính năng nào là **cốt lõi** cần design hôm nay? Tính năng nào bỏ qua?
- Bao nhiêu user? DAU? Tỉ lệ đọc/ghi?
- Dữ liệu lớn cỡ nào, tăng trưởng ra sao?
- Yêu cầu latency? Consistency hay availability quan trọng hơn (với nghiệp vụ này)?
- Có cần realtime không? Mobile hay web?
- Phạm vi: 1 region hay toàn cầu?

### Follow-up interviewer rất hay hỏi (chuẩn bị trước)

- "Traffic tăng 10 lần thì thiết kế này vỡ ở đâu trước?"
- "Nếu \<component X\> chết thì chuyện gì xảy ra?"
- "Chỗ nào trong hệ này bạn lo nhất?"
- "Làm sao biết hệ đang khỏe?" (monitoring/alerting)
- "Nếu chỉ có 2 tuần để làm MVP thì cắt gì?"

---

## Ngân hàng câu hỏi lý thuyết (tự quiz sau mỗi giai đoạn)

> Cách dùng: che phần *gợi ý*, tự trả lời TO THÀNH LỜI, rồi đối chiếu. Trả lời được ≥80% mới chuyển giai đoạn.

### Network (sau tuần 2)

1. Điều gì xảy ra khi gõ URL và nhấn Enter? — *DNS → TCP handshake → TLS → HTTP request → LB → server → response → render*
2. TCP khác UDP thế nào? Khi nào chọn UDP? — *TCP: đảm bảo thứ tự + tin cậy, chậm hơn; UDP: nhanh, chấp nhận mất gói — video call, game, DNS*
3. WebSocket khác long-polling? Khi nào SSE là đủ? — *WS: 2 chiều, 1 kết nối bền; SSE đủ khi chỉ cần server→client (notification, feed)*
4. REST vs gRPC — khi nào chọn gì? — *gRPC: nội bộ service-to-service, hiệu năng cao, protobuf; REST: public API, dễ debug*
5. Status code 301 vs 302 khác gì và ảnh hưởng gì tới URL shortener? — *301 permanent (browser cache, giảm tải server, mất analytics), 302 temporary (mọi click đều qua server, đo được)*

### Scaling & LB (sau tuần 3)

6. L4 vs L7 load balancer? — *L4: route theo IP:port, nhanh; L7: hiểu HTTP, route theo path/header*
7. LB chết thì sao? — *Cặp LB active-passive với VIP/keepalived, hoặc DNS trỏ nhiều LB*
8. Sticky session là gì, vì sao nên tránh, thay bằng gì? — *Phá stateless, khó scale; thay bằng session lưu Redis*
9. CDN pull vs push? — *Pull: CDN tự lấy khi có request đầu (dễ, có miss đầu tiên); Push: chủ động đẩy lên trước (chủ động, tốn công quản lý)*
10. Stateless web tier nghĩa là gì và vì sao quan trọng? — *Server không giữ state riêng → request nào vào server nào cũng được → scale ngang tự do*

### Caching (sau tuần 4)

11. Vẽ flow cache-aside khi đọc và khi ghi. — *Đọc: cache → miss → DB → set cache. Ghi: update DB → DELETE cache key*
12. Vì sao khi ghi nên xóa cache thay vì update cache? — *Update dễ race condition (2 writer ghi đè lộn thứ tự); xóa để lần đọc sau tự nạp bản mới*
13. Cache stampede là gì, 2 cách chống? — *Key hot hết hạn → ngàn request dồn DB; chống: lock/single-flight, TTL jitter, refresh-ahead*
14. Redis vs Memcached? — *Redis: cấu trúc dữ liệu phong phú, persistence, replication, pub/sub; Memcached: đơn giản, multi-thread, chỉ key-value*
15. Cache hit ratio thấp thì nên làm gì? — *Xem lại key design/TTL/dữ liệu có đáng cache không — đừng vội thêm cache node*

### Database (sau tuần 5)

16. Khi nào chọn NoSQL thay vì SQL? — *Cần scale ghi rất lớn, schema linh hoạt, không cần join/transaction đa bảng; còn lại mặc định SQL*
17. Index đánh đổi gì? — *Đọc nhanh hơn; ghi chậm hơn + tốn dung lượng + phải maintain*
18. Replication lag gây bug gì? Fix "read your writes" thế nào? — *User vừa ghi, đọc lại từ replica thấy dữ liệu cũ; fix: đọc từ master cho user vừa ghi trong N giây*
19. Shard key tốt cần tính chất gì? Ví dụ shard key tồi? — *Phân bố đều + query chạm ít shard; tồi: timestamp (hotspot shard mới nhất)*
20. Consistent hashing giải quyết vấn đề gì? Virtual node để làm gì? — *Thêm/bớt node chỉ di chuyển ~1/n key; virtual node giúp phân bố đều hơn*
21. Phát biểu CAP cho đúng. — *Khi network partition xảy ra, buộc chọn Consistency (từ chối trả lời) hoặc Availability (trả lời, có thể dữ liệu cũ)*
22. Ví dụ hệ CP và AP thực tế? — *CP: ZooKeeper/etcd, hệ thanh toán; AP: Cassandra/DynamoDB (giỏ hàng, feed)*
23. Quorum W+R>N nghĩa là gì? — *Tập đọc và tập ghi luôn giao nhau ≥1 node → đọc luôn gặp bản mới nhất*

### Async & Kiến trúc (sau tuần 6)

24. MQ giải quyết vấn đề gì? Khi nào KHÔNG dùng MQ? — *Decouple, buffer tải đột biến, xử lý nền; không dùng khi cần kết quả ngay trong request*
25. At-least-once vs exactly-once? — *At-least-once: có thể trùng → consumer phải idempotent; exactly-once gần như = at-least-once + dedup*
26. Kafka partition và consumer group hoạt động thế nào? — *Partition = đơn vị song song + thứ tự; mỗi partition chỉ 1 consumer trong group đọc*
27. Dead letter queue để làm gì? — *Chứa message fail nhiều lần, tránh kẹt queue chính, xử lý tay sau*
28. Khi nào KHÔNG nên microservices? — *Team nhỏ, domain chưa rõ, chưa có CI/CD + observability tốt — monolith module hóa tốt hơn*
29. API Gateway khác reverse proxy? — *Gateway = reverse proxy + hiểu API: auth, rate limit per user, version, transform*

### Reliability & Estimation (sau tuần 7)

30. Token bucket vs sliding window? — *Token bucket cho phép burst ngắn, đơn giản; sliding window chính xác, tốn tính toán hơn*
31. Circuit breaker 3 trạng thái? — *Closed → (lỗi vượt ngưỡng) Open (fail fast) → (hết timeout) Half-open (thăm dò) → Closed/Open*
32. Idempotency key hoạt động thế nào trong payment? — *Client gửi key duy nhất; server lưu key+kết quả; retry cùng key → trả kết quả cũ, không trừ tiền lần 2*
33. 99.9% vs 99.99% availability chênh nhau bao nhiêu? — *8.77 giờ/năm vs 52.6 phút/năm — mỗi số 9 thêm là chi phí tăng vọt*
34. SPOF là gì? Tìm thế nào? — *Thành phần mà chết là cả hệ chết; đi qua từng khối trong diagram hỏi "nó chết thì sao?"*
35. Retry thế nào cho đúng? — *Exponential backoff + jitter + giới hạn số lần + chỉ retry lỗi tạm thời + đảm bảo idempotent*

### Case study (sau tuần 8–11)

36. Fan-out on write vs on read trong news feed? Celebrity problem xử lý sao? — *Write: đẩy sẵn vào feed follower (đọc nhanh, tốn khi nhiều follower); Read: gom lúc đọc; hybrid — celebrity dùng read*
37. Vì sao dùng Snowflake ID thay UUID hay auto-increment? — *64-bit, sortable theo thời gian, sinh phân tán không cần hỏi DB; UUID 128-bit không sort được; auto-increment là SPOF*
38. Chat system: làm sao đẩy message đến đúng user khi có nhiều chat server? — *Service discovery/registry lưu "user → server nào đang giữ WebSocket", qua MQ định tuyến*
39. URL shortener: hash hay counter + base62? — *Hash: đơn giản, có collision phải xử lý; counter+base62: không collision nhưng cần bộ phát ID phân tán*
40. Google Drive sync: gửi cả file hay delta? — *Delta sync theo block, tiết kiệm băng thông; conflict → giữ cả 2 bản cho user chọn*

---

## Cheat sheet Estimation

### Latency numbers cần thuộc (làm tròn cho dễ nhớ)

| Thao tác | Thời gian | Ghi nhớ |
|---|---|---|
| L1 cache | 0.5 ns | — |
| Main memory (RAM) | 100 ns | RAM = nanosecond |
| Nén 1KB (snappy) | 10 µs | nén rẻ hơn gửi qua mạng |
| Gửi 1KB qua mạng 1 Gbps | 10 µs | — |
| Đọc 4KB ngẫu nhiên từ SSD | 150 µs | SSD = trăm micro |
| Đọc 1MB tuần tự từ RAM | 250 µs | — |
| Round trip trong 1 datacenter | 500 µs | nội bộ DC = nửa mili |
| Đọc 1MB tuần tự từ SSD | 1 ms | — |
| HDD seek | 10 ms | disk = chục mili |
| Đọc 1MB tuần tự từ HDD | 20–30 ms | — |
| Round trip xuyên lục địa (CA↔EU) | 150 ms | vì sao cần CDN/multi-region |

**Rút ra**: RAM nhanh hơn disk ~100.000 lần với random access → cache là vua · Đọc tuần tự luôn rẻ hơn ngẫu nhiên → log-based storage (Kafka) nhanh · 150ms xuyên lục địa → user toàn cầu bắt buộc cần CDN/edge.

### Lũy thừa 2 & đơn vị

| Lũy thừa | ≈ | Đơn vị |
|---|---|---|
| 2^10 | 1 nghìn | 1 KB |
| 2^20 | 1 triệu | 1 MB |
| 2^30 | 1 tỷ | 1 GB |
| 2^40 | 1 nghìn tỷ | 1 TB |

Kích thước tham khảo: char 1–2 byte · int/long 4–8 byte · UUID 16 byte · 1 tweet text ~ vài trăm byte · 1 ảnh ~ 300KB · 1 phút video 720p ~ 30–50MB.

### Bảng số 9 (availability)

| SLA | Downtime/năm | Downtime/tháng |
|---|---|---|
| 99% | 3.65 ngày | 7.3 giờ |
| 99.9% | 8.77 giờ | 43.8 phút |
| 99.99% | 52.6 phút | 4.4 phút |
| 99.999% | 5.26 phút | 26 giây |

### Công thức nhanh

- **1 ngày ≈ 86.400 giây** → làm tròn **100.000 (10^5)** cho tính nhẩm
- QPS trung bình = (DAU × số hành động/ngày) ÷ 10^5
- **Peak QPS ≈ 2–3× trung bình** (luôn nói rõ giả định này)
- Storage/ngày = số bản ghi/ngày × kích thước bản ghi; nhân 365 × số năm lưu trữ
- Bandwidth = QPS × kích thước request/response
- Số server ≈ peak QPS ÷ QPS 1 server chịu được (giả định 1 server ~ vài nghìn QPS đơn giản)

### 3 bài mẫu có lời giải

**Bài 1 — Twitter** (300M MAU, 50% dùng hàng ngày, mỗi người 2 tweet/ngày, 10% tweet có ảnh 1MB, lưu 5 năm):
- DAU = 150M → tweet/ngày = 300M → **QPS ghi ≈ 300M ÷ 10^5 = 3.500**, peak ≈ 7.000
- Đọc/ghi giả định 100:1 → QPS đọc ≈ 350K → bắt buộc cache + fan-out
- Storage media/ngày = 300M × 10% × 1MB = **30TB/ngày** → ~55PB/5 năm → object storage + CDN

**Bài 2 — URL shortener** (100M URL mới/tháng, đọc:ghi = 10:1, lưu 10 năm, mỗi record ~100 byte):
- Ghi = 100M ÷ 30 ÷ 10^5 ≈ **40 QPS ghi**, đọc ≈ 400 QPS → 1 DB + cache là đủ, ĐỪNG shard
- Tổng URL 10 năm = 100M × 120 = 12 tỷ → cần ID ≥ 12 tỷ giá trị → base62 với 7 ký tự (62^7 ≈ 3.5 nghìn tỷ) thừa sức
- Storage = 12 tỷ × 100B = **1.2TB** — nhỏ bất ngờ, nói ra điều này là điểm cộng

**Bài 3 — Chat app** (50M DAU, mỗi người gửi 40 message/ngày, message ~100 byte, lưu 5 năm):
- Message/ngày = 2 tỷ → **QPS ghi ≈ 20K**, peak ≈ 60K → cần MQ + nhiều chat server
- Storage = 2 tỷ × 100B = 200GB/ngày → ~365TB/5 năm → NoSQL wide-column (HBase/Cassandra) hợp lý
- Kết nối WebSocket đồng thời ≈ hàng chục triệu → nhiều chat server + service registry

> 🖨️ Nên in phần Cheat sheet này ra ôn 10 phút trước mỗi buổi phỏng vấn.
