# ✅ TRACKING — Theo dõi tiến độ học System Design

> Cách dùng: mỗi mục học xong thì đổi `[ ]` thành `[x]`, điền ngày và ghi chú ngắn (1 dòng: điều tâm đắc nhất / điều còn lấn cấn).
> Trạng thái giai đoạn: ⬜ Chưa bắt đầu · 🟨 Đang học · ✅ Hoàn thành · 🔁 Cần ôn lại
> Lộ trình + link học: [plan.md](./plan.md) · Hôm nay học gì: [schedule.md](./schedule.md) · Quiz tự kiểm tra: [interview-prep.md](./interview-prep.md)

## 📊 Tổng quan tiến độ

| Giai đoạn | Nội dung | Thời gian dự kiến | Trạng thái | Ngày bắt đầu | Ngày xong |
|---|---|---|---|---|---|
| 0 | Định hướng | 2–3 ngày | ⬜ | | |
| 1 | Network & Web cơ bản | Tuần 1–2 | ⬜ | | |
| 2 | Khối xây dựng cốt lõi (LB, Cache, DB) | Tuần 3–5 | ⬜ | | |
| 3 | Distributed Systems & Kiến trúc | Tuần 6–7 | ⬜ | | |
| 4 | Framework phỏng vấn + Case Studies | Tuần 8–11 | ⬜ | | |
| 5 | Áp dụng công việc + Duy trì | Tuần 12+ | ⬜ | | |

---

## Giai đoạn 0 — Định hướng ⬜

- [ ] Đọc *What is system design?* (karanpratapsingh) — Ngày: ____ — Ghi chú: ____
- [ ] Đọc lướt toàn bộ hình vẽ trong system-design-101 (chỉ để nhận diện từ khóa) — Ngày: ____
- [ ] Đọc Alex Xu **Ch.1 — Scale From Zero To Millions Of Users** — Ngày: ____
- [ ] **Tự kiểm tra**: kể tên được ≥8 thành phần của 1 hệ thống web lớn (DNS, LB, web server, cache, DB, CDN, MQ, replica...)

## Giai đoạn 1 — Network & Web cơ bản ⬜

### Kiến thức
- [ ] IP & OSI Model — hiểu vai trò tầng 4 (transport) và tầng 7 (application) — Ngày: ____
- [ ] TCP vs UDP — nêu được 3 khác biệt + ví dụ ứng dụng mỗi loại — Ngày: ____
- [ ] DNS — vẽ được flow phân giải tên miền; biết A record vs CNAME; hiểu DNS cache/TTL — Ngày: ____
- [ ] HTTP/HTTPS — status code nhóm 2xx/3xx/4xx/5xx; HTTP/1.1 vs HTTP/2; TLS handshake (khái niệm) — Ngày: ____
- [ ] REST vs GraphQL vs gRPC — trade-off và tình huống chọn mỗi loại — Ngày: ____
- [ ] Long-polling vs WebSocket vs SSE — vẽ được flow 3 cách; biết chat app dùng gì — Ngày: ____
- [ ] Performance vs Scalability · Latency vs Throughput — phân biệt được 2 cặp khái niệm — Ngày: ____

### Checkpoint giai đoạn 1
- [ ] Vẽ tay được toàn bộ hành trình "gõ google.com và Enter" (DNS → TCP/TLS → HTTP → LB → server → render)
- [ ] Giải thích được vì sao video call dùng UDP còn web dùng TCP

## Giai đoạn 2 — Khối xây dựng cốt lõi ⬜

### 2a. Scaling & Traffic
- [ ] Vertical vs Horizontal scaling — ưu nhược từng loại, vì sao hệ lớn chọn horizontal — Ngày: ____
- [ ] Load Balancer — 3 thuật toán (round-robin, least-connections, IP-hash); L4 vs L7; health check — Ngày: ____
- [ ] LB redundancy — trả lời được "LB chết thì sao?" — Ngày: ____
- [ ] Forward Proxy vs Reverse Proxy — khác nhau + vị trí trong kiến trúc — Ngày: ____
- [ ] CDN — Push vs Pull CDN; loại nội dung nào nên đặt lên CDN — Ngày: ____
- [ ] Stateless web tier — vì sao cần stateless để scale; session lưu ở đâu (Redis/DB) — Ngày: ____

### 2b. Caching
- [ ] Các tầng cache — client / CDN / web / application / database — Ngày: ____
- [ ] Cache-aside — vẽ được flow đọc & ghi (pattern phổ biến nhất) — Ngày: ____
- [ ] Write-through vs Write-behind vs Refresh-ahead — trade-off từng loại — Ngày: ____
- [ ] Eviction policy — LRU / LFU / FIFO — Ngày: ____
- [ ] TTL & cache invalidation — vì sao invalidation khó — Ngày: ____
- [ ] Cache stampede (thundering herd) — là gì + 2 cách chống — Ngày: ____
- [ ] Cache vs DB consistency — vấn đề dữ liệu lệch nhau và cách giảm thiểu — Ngày: ____

### 2c. Database
- [ ] SQL vs NoSQL — 4 loại NoSQL (key-value, document, wide-column, graph) + tiêu chí chọn — Ngày: ____
- [ ] Index — B-tree ở mức khái niệm; trade-off đọc nhanh / ghi chậm; composite index — Ngày: ____
- [ ] Replication — master-slave vs master-master; sync vs async; replication lag — Ngày: ____
- [ ] Read replica — tách đọc/ghi; vấn đề đọc phải dữ liệu cũ — Ngày: ____
- [ ] Sharding — horizontal vs vertical partitioning; cách chọn shard key; hotspot — Ngày: ____
- [ ] Consistent Hashing — vì sao `hash % n` fail khi thêm/bớt node; ring + virtual nodes — Ngày: ____
- [ ] CAP theorem — phát biểu ĐÚNG (partition xảy ra thì chọn C hay A); ví dụ hệ CP và AP — Ngày: ____
- [ ] PACELC — mở rộng của CAP khi không có partition — Ngày: ____
- [ ] ACID vs BASE — 4 tính chất ACID; vì sao NoSQL chấp nhận BASE — Ngày: ____
- [ ] Normalization vs Denormalization — khi nào cố tình lưu dư để đọc nhanh — Ngày: ____

### Checkpoint giai đoạn 2
- [ ] Trình bày miệng được lộ trình scale DB từng bước: index → read replica → cache → vertical → sharding
- [ ] Vẽ được kiến trúc web 3-tier có LB, cache, CDN, DB replication đầy đủ

## Giai đoạn 3 — Distributed Systems & Kiến trúc ⬜

### Kiến thức
- [ ] Message Queue — MQ giải quyết gì (decouple, buffer, async); producer/consumer — Ngày: ____
- [ ] Pub/Sub vs Queue — khác nhau; Kafka vs RabbitMQ ở mức khái niệm — Ngày: ____
- [ ] Monolith vs Microservices — nhược điểm THẬT của microservices; khi nào không nên dùng — Ngày: ____
- [ ] API Gateway — chức năng (routing, auth, rate-limit); khác reverse proxy chỗ nào — Ngày: ____
- [ ] Event-Driven Architecture / Event Sourcing / CQRS — nhận diện pattern (mức khái niệm) — Ngày: ____
- [ ] Availability — số 9 (99.9% = ? phút downtime/tháng); failover active-passive vs active-active — Ngày: ____
- [ ] Consistency patterns — weak / eventual / strong + ví dụ thực tế mỗi loại — Ngày: ____
- [ ] Rate Limiting — token bucket vs leaky bucket vs sliding window — Ngày: ____
- [ ] Circuit Breaker — 3 trạng thái (closed/open/half-open); vì sao cần — Ngày: ____
- [ ] Idempotency — idempotency key trong API thanh toán — Ngày: ____
- [ ] Service Discovery & SLA/SLO/SLI — khái niệm cơ bản — Ngày: ____

### Back-of-envelope estimation (bắt buộc cho phỏng vấn)
- [ ] Thuộc bảng **latency numbers** (RAM ~100ns, SSD ~100µs, disk ~10ms, RTT liên lục địa ~150ms...) — Ngày: ____
- [ ] Thuộc lũy thừa 2 (2^10 ≈ 1K, 2^20 ≈ 1M, 2^30 ≈ 1B) — Ngày: ____
- [ ] Làm được 3 bài ước lượng QPS / storage / bandwidth (Alex Xu Ch.2) — Ngày: ____

### Checkpoint giai đoạn 3
- [ ] Ước lượng bài "Twitter 300M MAU" trong ≤5 phút
- [ ] Giải thích được khi nào dùng MQ thay vì gọi API trực tiếp

## Giai đoạn 4 — Framework phỏng vấn + Case Studies ⬜

### Framework
- [ ] Học framework 4 bước (Alex Xu Ch.3) + đọc primer *How to approach* — Ngày: ____
- [ ] Viết ra "cheat sheet" cá nhân: các câu hỏi scope hay dùng ở bước 1 — Ngày: ____

### Case Studies (mỗi bài: TỰ GIẢI 45 phút trước → đọc lời giải → ghi lại điều mình thiếu)

| # | Bài | Tự giải | Đọc lời giải | Điều mình thiếu / học được | Ngày |
|---|---|---|---|---|---|
| 1 | URL Shortener (Alex Xu Ch.8) | [ ] | [ ] | | |
| 2 | Rate Limiter (Ch.4) | [ ] | [ ] | | |
| 3 | Unique ID Generator (Ch.7) | [ ] | [ ] | | |
| 4 | Key-Value Store (Ch.6) | [ ] | [ ] | | |
| 5 | Notification System (Ch.10) | [ ] | [ ] | | |
| 6 | News Feed (Ch.11) | [ ] | [ ] | | |
| 7 | Chat System / WhatsApp (Ch.12) | [ ] | [ ] | | |
| 8 | Search Autocomplete (Ch.13) | [ ] | [ ] | | |
| 9 | Web Crawler (Ch.9) | [ ] | [ ] | | |
| 10 | YouTube / Netflix (Ch.14) | [ ] | [ ] | | |
| 11 | Google Drive (Ch.15) | [ ] | [ ] | | |
| 12 | Uber + Geohashing (karanpratapsingh) | [ ] | [ ] | | |

### Luyện phỏng vấn
- [ ] Mock interview lần 1 (tự nói + ghi âm, hoặc với bạn) — Bài: ____ — Ngày: ____
- [ ] Mock interview lần 2 — Bài: ____ — Ngày: ____
- [ ] Mock interview lần 3 — Bài: ____ — Ngày: ____
- [ ] Chuẩn bị câu chuyện "hệ thống tôi từng làm" (kiến trúc + trade-off + bài học) — Ngày: ____

### Checkpoint giai đoạn 4
- [ ] Giải trơn tru ≥6 case study trong 45 phút không nhìn tài liệu
- [ ] Mỗi quyết định thiết kế đều nêu kèm được ít nhất 1 trade-off

## Giai đoạn 5 — Áp dụng công việc + Duy trì ⬜

- [ ] Vẽ lại kiến trúc hệ thống ở công ty hiện tại + ghi chú trade-off từng lựa chọn — Ngày: ____
- [ ] Viết thử 1 design doc cho feature nhỏ (context → requirements → design → alternatives → trade-offs) — Ngày: ____
- [ ] Đọc 3 bài *Real world architectures* (primer) hoặc engineering blog — Bài 1: ____ · Bài 2: ____ · Bài 3: ____
- [ ] Cài Anki + import flashcards của primer, ôn hàng ngày — Ngày: ____
- [ ] Ôn lại: mỗi tuần giải lại 1 case study cũ (không nhìn lời giải) — theo dõi ở bảng dưới

## 🧪 Labs thực hành

> Chi tiết từng lab: [labs.md](./labs.md). Học xong lab nào tick lab đó + ghi 3 điều rút ra vào labs.md.

- [ ] Lab 1 — HTTP & DNS bằng tay (tuần 1) — Ngày: ____
- [ ] Lab 2 — Nginx Load Balancer (tuần 3) — Ngày: ____
- [ ] Lab 3 — Redis caching + stampede (tuần 4) — Ngày: ____
- [ ] Lab 4 — Postgres index + replication (tuần 5) — Ngày: ____
- [ ] Lab 5 — Kafka producer/consumer (tuần 6) — Ngày: ____
- [ ] Lab 6 — Rate limiter Go + Redis (tuần 7) — Ngày: ____
- [ ] Lab 7 — Consistent hashing tự code (tuần 9) — Ngày: ____
- [ ] Lab 8 — URL Shortener tổng hợp (tuần 12, tùy chọn) — Ngày: ____

## 🔁 Lịch ôn tập spaced repetition

> Quy tắc 3 mốc cho MỖI chủ đề/case đã học — chống quên theo khoa học trí nhớ:
> **+1 ngày**: đầu buổi học hôm sau, kể lại 5' từ trí nhớ (đã nằm sẵn trong cấu trúc buổi học của [schedule.md](./schedule.md))
> **+1 tuần**: Chủ nhật — vẽ lại diagram của tuần trước từ trí nhớ, đối chiếu ghi chú
> **+1 tháng**: giải lại case / tự quiz lại chủ đề, không nhìn tài liệu. Ghi vào bảng dưới

### Nhật ký ôn tập định kỳ

| Tuần | Nội dung ôn (case/chủ đề) | Loại (+1 tuần / +1 tháng) | Kết quả (tốt / cần ôn thêm) | Ngày |
|---|---|---|---|---|
| | | | | |
| | | | | |
| | | | | |

---

## 📝 Ghi chú tự do / câu hỏi chưa có lời giải

> Gặp khái niệm khó chưa hiểu → ghi vào đây, đừng dừng lại quá lâu. Quay lại xử lý vào cuối tuần.

- ____
- ____
