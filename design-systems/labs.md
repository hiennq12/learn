# 🧪 Hands-on Labs — Thực hành để "sờ" được lý thuyết

> Mỗi lab 60–120 phút, dùng Docker + Go (bạn đang làm Go nên tận dụng luôn). Mục tiêu KHÔNG phải code đẹp — mà là **quan sát được hành vi** của hệ thống mà lý thuyết mô tả. Sau mỗi lab, ghi 3 điều rút ra vào TRACKING.md.
>
> Chuẩn bị chung: `docker`, `docker compose`, Go, và tool bắn tải [`hey`](https://github.com/rakyll/hey) (`go install github.com/rakyll/hey@latest`) hoặc `wrk`.

## Lab 1 — HTTP & DNS bằng tay *(Tuần 1)*

**Gắn với**: DNS, HTTP, TCP.

1. Viết HTTP server Go tối giản (net/http) trả về hostname + thời gian
2. Quan sát DNS: `dig google.com`, `dig +trace google.com` — nhìn từng bước phân giải; để ý TTL
3. Quan sát HTTP: `curl -v https://google.com` — nhìn TLS handshake, header, status code, redirect 301

**Cần rút ra**: DNS phân giải qua mấy tầng? TTL để làm gì? Request HTTP thực sự gồm những gì?

## Lab 2 — Load Balancer với Nginx *(Tuần 3)*

**Gắn với**: load balancing, health check, stateless.

1. Build image từ server Go của Lab 1; chạy 3 container backend
2. Nginx làm LB phía trước:

```nginx
upstream backend {
    server app1:8080;
    server app2:8080;
    server app3:8080;
}
server {
    listen 80;
    location / { proxy_pass http://backend; }
}
```

3. `curl` liên tục → thấy hostname xoay vòng (round-robin)
4. Đổi sang `least_conn;` và thêm `weight=2` cho 1 server — quan sát khác biệt
5. **Kill 1 backend** (`docker stop app2`) → curl tiếp → Nginx tự loại node chết
6. Bắn tải: `hey -n 10000 -c 100 http://localhost` — xem phân phối

**Cần rút ra**: LB phát hiện node chết thế nào? Vì sao backend phải stateless thì trò này mới chạy được?

## Lab 3 — Redis caching *(Tuần 4)*

**Gắn với**: cache-aside, TTL, eviction, đo tốc độ.

1. Chạy `docker run -p 6379:6379 redis` + Postgres chứa 1 bảng ~1 triệu dòng (generate bằng script Go hoặc `generate_series` của Postgres)
2. Viết API Go `GET /user/:id` bản 1: đọc thẳng DB. Đo bằng `hey`
3. Bản 2: **cache-aside** — đọc Redis → miss → DB → `SET key EX 60`. Đo lại, so p99
4. Nghịch eviction: `CONFIG SET maxmemory 10mb`, `CONFIG SET maxmemory-policy allkeys-lru` → nhét thật nhiều key → xem key cũ bị đuổi (`INFO stats`, để ý `evicted_keys`)
5. Mô phỏng stampede: xóa 1 key hot rồi bắn 100 request đồng thời — đếm số query xuống DB (log). Sửa bằng `singleflight` (package `golang.org/x/sync/singleflight`) — đếm lại

**Cần rút ra**: cache nhanh hơn DB bao nhiêu lần trên máy bạn? Singleflight giảm bao nhiêu query khi stampede?

## Lab 4 — Postgres: Index & Replication *(Tuần 5)*

**Gắn với**: index, replication, replication lag.

1. Trên bảng 1 triệu dòng của Lab 3: `EXPLAIN ANALYZE SELECT ... WHERE email = '...'` → thấy **Seq Scan** + thời gian
2. `CREATE INDEX ... ON users(email)` → chạy lại → **Index Scan**, so thời gian (thường nhanh hơn hàng trăm lần)
3. Thử query mà index không giúp được (`WHERE lower(email) = ...`) — hiểu vì sao
4. Replication: dựng primary + replica bằng docker compose (image `bitnami/postgresql` có sẵn biến môi trường `POSTGRESQL_REPLICATION_MODE=master/slave`)
5. Ghi vào primary, đọc từ replica ngay lập tức — thử bắt được khoảnh khắc dữ liệu chưa kịp sang (replication lag); xem `SELECT * FROM pg_stat_replication;`

**Cần rút ra**: index đổi Seq Scan thành gì? Lag thật trên máy bạn là bao nhiêu ms và điều đó nghĩa là gì với "read your writes"?

## Lab 5 — Kafka producer/consumer *(Tuần 6)*

**Gắn với**: MQ, partition, consumer group, at-least-once.

1. Chạy Kafka 1 node (image `bitnami/kafka` hoặc dùng **Redpanda** — 1 container, tương thích Kafka API, nhẹ hơn)
2. Viết producer Go (package `segmentio/kafka-go`) bắn 10.000 message vào topic 3 partition
3. Chạy **1 consumer** trong group → nhận hết. Chạy thêm consumer thứ 2, thứ 3 **cùng group** → thấy partition tự chia lại (rebalance)
4. Chạy consumer thứ 4 → ngồi không (3 partition chỉ nuôi được 3 consumer) — hiểu vì sao partition = giới hạn song song
5. Kill 1 consumer giữa chừng khi đang xử lý → restart → thấy message được xử lý LẠI (at-least-once) → in ra để thấy duplicate

**Cần rút ra**: thứ tự message được đảm bảo ở phạm vi nào? Vì sao consumer bắt buộc phải idempotent?

## Lab 6 — Rate limiter bằng Go + Redis *(Tuần 7)*

**Gắn với**: token bucket, Alex Xu Ch.4 — lab này chính là "làm trước bài học".

1. Viết middleware Go: token bucket in-memory cho 1 server (cho phép 10 req/s, burst 20) — test bằng `hey`
2. Chuyển state sang Redis (INCR + EXPIRE, hoặc Lua script) để 2 instance server **chia sẻ chung** limit
3. Chạy 2 instance sau Nginx của Lab 2 → bắn tải → tổng qua cả 2 server vẫn bị chặn đúng ngưỡng
4. Trả về header `X-RateLimit-Remaining` + status `429`

**Cần rút ra**: vì sao in-memory limiter fail khi có nhiều server? Race condition ở đâu nếu không dùng Lua/atomic?

## Lab 7 — Tự code Consistent Hashing *(Tuần 9)*

**Gắn với**: consistent hashing, Alex Xu Ch.5–6.

1. Viết bằng Go: hash ring (map sorted bằng slice + `sort.Search`), thêm/xóa node, hàm `GetNode(key)`
2. Nhét 100.000 key vào 5 node → in phân bố (đếm key/node)
3. Xóa 1 node → đếm bao nhiêu key phải DI CHUYỂN (kỳ vọng ~1/5) — so với `hash % n` (di chuyển ~80%)
4. Thêm **virtual nodes** (mỗi node thật = 100 điểm trên ring) → phân bố đều hẳn lên

**Cần rút ra**: con số thực tế % key di chuyển của 2 cách — đây là câu trả lời phỏng vấn bằng TRẢI NGHIỆM, không phải học thuộc.

## Lab 8 — Mini project tổng hợp: URL Shortener *(Tuần 12, tùy chọn nhưng rất nên làm)*

**Gắn với**: toàn bộ lộ trình — bài final.

1. Go API: `POST /shorten` (counter + base62) và `GET /:code` (redirect 302)
2. Postgres lưu mapping, Redis cache-aside cho GET, tất cả trong docker-compose
3. Bắn tải bằng `hey` 10K request → đo p99 có/không cache
4. Nâng cấp tùy hứng: rate limit (Lab 6), 2 instance + Nginx (Lab 2), đếm click qua Kafka (Lab 5)
5. Viết README mô tả kiến trúc như 1 design doc mini ([template](./templates.md#template-design-doc))

**Cần rút ra**: bạn vừa XÂY thứ mà tuần 8 bạn chỉ VẼ. Đem project này đi kể trong phỏng vấn được luôn ("em từng build và load test...").

---

## Tracking labs

| Lab | Trạng thái | Ngày | 3 điều rút ra |
|---|---|---|---|
| 1. HTTP & DNS | ⬜ | | |
| 2. Nginx LB | ⬜ | | |
| 3. Redis cache | ⬜ | | |
| 4. Postgres index + replication | ⬜ | | |
| 5. Kafka | ⬜ | | |
| 6. Rate limiter | ⬜ | | |
| 7. Consistent hashing | ⬜ | | |
| 8. URL shortener tổng hợp | ⬜ | | |
