# 🗓️ Lịch học từng ngày — 12 tuần

> Quy ước: học **6 ngày/tuần, 60–90 phút/ngày**, Chủ nhật ôn tập nhẹ hoặc bù bài. Link tài liệu từng chủ đề xem tại [plan.md](./plan.md).
> **Quy tắc vàng: không bỏ 2 ngày liên tiếp.** Bận quá thì học 15 phút cũng được — giữ nhịp quan trọng hơn khối lượng.

## Cấu trúc 1 buổi học chuẩn (60–90')

| Bước | Thời gian | Làm gì |
|---|---|---|
| 1. Ôn hôm qua | 5' | Nhắm mắt kể lại nội dung hôm qua (active recall), bí chỗ nào mở ghi chú xem lại |
| 2. Học mới | 45–60' | Đọc theo thứ tự: hình ByteByteGo → bài karanpratapsingh → mục primer |
| 3. Chốt bài | 10–15' | Vẽ lại diagram bằng tay + ghi 3 gạch đầu dòng "hôm nay hiểu được gì" + tick [TRACKING.md](./TRACKING.md) |

---

## Tuần 0 — Định hướng (3 ngày)

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | Đọc *What is system design?* + lướt nửa đầu system-design-101 (chỉ xem hình) | 60' |
| 2 | Lướt nốt system-design-101 + ghi ra 10 từ khóa mình muốn hiểu nhất | 60' |
| 3 | Alex Xu **Ch.1 — Scale From Zero To Millions** + vẽ lại diagram cuối chương | 90' |

## Tuần 1 — Network cơ bản

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | IP + OSI model (chỉ cần nắm vai trò tầng 4 & 7) | 60' |
| 2 | TCP vs UDP + tự quiz: chọn protocol cho 5 tình huống (web, video call, game, DNS, chat) | 60' |
| 3 | DNS: flow phân giải, A/CNAME record, TTL. Thử lệnh `dig google.com` | 60' |
| 4 | HTTP: request/response, method, status code 2xx/3xx/4xx/5xx | 60' |
| 5 | HTTPS/TLS handshake (khái niệm) + HTTP/1.1 vs HTTP/2 | 60' |
| 6 | 🧪 [Lab 1](./labs.md#lab-1): Go HTTP server + quan sát bằng curl/dig | 60–90' |
| CN | Ôn tuần: quiz Network trong [interview-prep.md](./interview-prep.md) | 30' |

## Tuần 2 — Web & API

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | REST vs GraphQL vs gRPC — trade-off + khi nào chọn gì | 60' |
| 2 | Long-polling vs WebSocket vs SSE — vẽ flow cả 3 | 60' |
| 3 | Performance vs Scalability · Latency vs Throughput (primer) | 60' |
| 4 | Củng cố: đọc mục *Communication* trong system-design-101 + học 15 từ [glossary.md](./glossary.md) | 45' |
| 5 | ✅ **Checkpoint GĐ1**: vẽ toàn bộ flow "gõ google.com → Enter" và giải thích thành lời | 60' |
| 6 | Bù bài / đào sâu chỗ còn yếu + quiz giai đoạn 1 | 60' |
| CN | Spaced repetition: vẽ lại từ trí nhớ 3 diagram tuần 1 (DNS, TCP vs UDP, OSI) | 30' |

## Tuần 3 — Scaling & Traffic

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | Vertical vs Horizontal scaling + Stateless web tier (Alex Xu Ch.1 đọc lại mục này) | 60' |
| 2 | Load Balancing: round-robin / least-connections / IP-hash, L4 vs L7, health check | 60' |
| 3 | LB redundancy ("LB chết thì sao?") + Forward vs Reverse proxy | 60' |
| 4 | CDN: push vs pull, cái gì nên đặt lên CDN | 60' |
| 5 | 🧪 [Lab 2](./labs.md#lab-2): Nginx load balancer + 2 backend Go (docker-compose) | 90' |
| 6 | Lab 2 tiếp: kill 1 backend, quan sát health check + đọc [deep-dive.md mục LB](./deep-dive.md) | 60' |
| CN | Ôn + quiz Scaling/LB | 30' |

## Tuần 4 — Caching + nhập môn Database

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | Các tầng cache (client → CDN → app → DB) + **cache-aside** (vẽ flow đọc & ghi) | 60' |
| 2 | Write-through vs write-behind vs refresh-ahead — trade-off từng loại | 60' |
| 3 | Eviction: LRU/LFU/FIFO + TTL + vì sao invalidation khó | 60' |
| 4 | Cache stampede + consistency giữa cache và DB ([deep-dive.md mục Cache](./deep-dive.md)) | 60' |
| 5 | 🧪 [Lab 3](./labs.md#lab-3): Redis — TTL, eviction policy, cache-aside bằng Go | 90' |
| 6 | SQL vs NoSQL: 4 loại NoSQL + tiêu chí chọn | 60' |
| CN | Ôn + quiz Cache | 30' |

## Tuần 5 — Database chuyên sâu

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | Index: B-tree (khái niệm), composite index, trade-off đọc/ghi | 60' |
| 2 | Replication: master-slave vs master-master, sync vs async, replication lag | 60' |
| 3 | Sharding: chọn shard key, hotspot, resharding | 60' |
| 4 | Consistent hashing: ring + virtual nodes (đọc kỹ — sẽ gặp lại ở Alex Xu Ch.5) | 60' |
| 5 | CAP + PACELC + ACID vs BASE | 60' |
| 6 | Normalization/denormalization + 🧪 [Lab 4](./labs.md#lab-4): EXPLAIN + index trên Postgres | 90' |
| CN | ✅ **Checkpoint GĐ2**: trình bày miệng lộ trình scale DB (index → replica → cache → sharding) + vẽ kiến trúc 3-tier đầy đủ | 45' |

## Tuần 6 — Async & Kiến trúc

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | Message Queue: decouple, buffer, producer/consumer | 60' |
| 2 | Pub/Sub vs Queue + Kafka vs RabbitMQ (khái niệm) | 60' |
| 3 | Monolith vs Microservices — nhược điểm thật của microservices | 60' |
| 4 | API Gateway + Service Discovery | 60' |
| 5 | Event-Driven Architecture + Event Sourcing + CQRS (nhận diện pattern là đủ) | 60' |
| 6 | 🧪 [Lab 5](./labs.md#lab-5): Kafka producer/consumer bằng Go | 90' |
| CN | Ôn + quiz Async | 30' |

## Tuần 7 — Reliability + Estimation

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | Availability: số 9, failover active-passive vs active-active | 60' |
| 2 | Consistency patterns: weak / eventual / strong | 60' |
| 3 | Rate limiting: token bucket / leaky bucket / sliding window | 60' |
| 4 | Circuit breaker + Idempotency + SLA/SLO/SLI | 60' |
| 5 | **Estimation**: học thuộc latency numbers + lũy thừa 2 ([cheat sheet](./interview-prep.md#cheat-sheet-estimation)) + Alex Xu Ch.2 | 90' |
| 6 | Làm 3 bài estimation mẫu + 🧪 [Lab 6](./labs.md#lab-6): rate limiter Go + Redis | 90' |
| CN | ✅ **Checkpoint GĐ3**: bài "Twitter 300M MAU" trong ≤5 phút | 30' |

## Tuần 8 — Framework phỏng vấn + 2 case đầu

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | Alex Xu **Ch.3 — framework 4 bước** + primer *How to approach* | 60' |
| 2 | Đọc [templates.md](./templates.md) + tự viết cheat sheet câu hỏi scope của riêng mình | 45' |
| 3 | 🎯 **Case 1 — URL Shortener**: TỰ GIẢI 45' theo template (bấm giờ, nói to, vẽ diagram) | 60' |
| 4 | Đọc lời giải Ch.8 + ghi "điều mình thiếu" vào TRACKING.md | 60' |
| 5 | 🎯 **Case 2 — Rate Limiter**: tự giải 45' | 60' |
| 6 | Đọc lời giải Ch.4 + ghi gap | 60' |
| CN | Feynman: kể lại 2 bài thành lời không nhìn tài liệu | 30' |

## Tuần 9 — Case 3–5

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | 🎯 **Case 3 — Unique ID Generator**: tự giải + đọc Ch.7 (Snowflake) | 90' |
| 2 | 🎯 **Case 4 — Key-Value Store**: tự giải 45' | 60' |
| 3 | Đọc Ch.6 — chương khó nhất: quorum, vector clock, gossip, merkle tree | 90' |
| 4 | Đọc lại phần khó của Ch.6 + 🧪 [Lab 7](./labs.md#lab-7): tự code consistent hashing bằng Go | 90' |
| 5 | 🎯 **Case 5 — Notification System**: tự giải + đọc Ch.10 | 90' |
| 6 | Ôn: vẽ lại high-level design của 5 case từ trí nhớ | 60' |
| CN | Nghỉ / bù bài | — |

## Tuần 10 — Case 6–9

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | 🎯 **Case 6 — News Feed**: tự giải 45' | 60' |
| 2 | Đọc Ch.11 + so sánh bài Twitter (karanpratapsingh) — fan-out write vs read | 60' |
| 3 | 🎯 **Case 7 — Chat System**: tự giải 45' | 60' |
| 4 | Đọc Ch.12 + bài WhatsApp — WebSocket, message sync, presence | 60' |
| 5 | 🎯 **Case 8 — Search Autocomplete**: tự giải + đọc Ch.13 (Trie) | 90' |
| 6 | 🎯 **Case 9 — Web Crawler**: tự giải + đọc Ch.9 | 90' |
| CN | 🎤 **Mock interview #1**: tự chọn 1 case đã học, ghi âm 45', nghe lại chấm theo [rubric](./interview-prep.md#rubric) | 60' |

## Tuần 11 — Case 10–12 + Mock

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | 🎯 **Case 10 — YouTube**: tự giải 45' | 60' |
| 2 | Đọc Ch.14 + bài Netflix — transcoding pipeline, CDN streaming | 60' |
| 3 | 🎯 **Case 11 — Google Drive**: tự giải + đọc Ch.15 (delta sync) | 90' |
| 4 | 🎯 **Case 12 — Uber**: đọc bài Uber + Geohashing/Quadtree | 90' |
| 5 | 🎤 **Mock #2** (với bạn bè nếu được, không thì ghi âm) | 60' |
| 6 | Nghe lại mock: ghi 3 điểm yếu lớn nhất + kế hoạch sửa | 60' |
| CN | Nghỉ | — |

## Tuần 12 — Áp dụng công việc + Tổng ôn

| Ngày | Nội dung | Thời lượng |
|---|---|---|
| 1 | Vẽ lại kiến trúc hệ thống ở công ty mình + ghi trade-off từng lựa chọn | 90' |
| 2 | Viết design doc cho 1 feature nhỏ theo [template](./templates.md#template-design-doc) | 90' |
| 3 | Đọc 2 bài real-world architecture ([resources.md](./resources.md)) | 60' |
| 4 | Cài Anki + import flashcards của primer | 45' |
| 5 | 🎤 **Mock #3** + chuẩn bị câu chuyện "hệ thống tôi từng làm" | 90' |
| 6 | Tổng kết: rà TRACKING.md, đánh dấu 🔁 mục cần ôn, lên lịch duy trì | 60' |
| CN | 🎉 Hoàn thành lộ trình chính! | — |

## Sau tuần 12 — Chế độ duy trì

- **Hàng ngày**: Anki 10 phút
- **Hàng tuần**: giải lại 1 case study cũ không nhìn lời giải (ghi vào [TRACKING.md — Nhật ký ôn tập](./TRACKING.md#nhật-ký-ôn-tập-định-kỳ))
- **Hàng tháng**: đọc 2–3 bài engineering blog, thử "reverse-engineer" kiến trúc của 1 app mình hay dùng
- **Nâng cao**: bắt đầu DDIA hoặc Alex Xu Vol 2 (xem [resources.md](./resources.md))
