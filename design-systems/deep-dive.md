# 🔬 Deep-dive từng chủ đề + Mapping công nghệ thực tế

> Dùng file này SAU KHI đã học xong chủ đề tương ứng trong [plan.md](./plan.md) — để đào sâu, tránh lỗi hiểu sai, và gắn lý thuyết vào công nghệ thật.

## 🗺️ Bảng mapping: khái niệm → công nghệ thực tế

| Khối trong diagram | Công nghệ tự vận hành | Bản managed trên cloud |
|---|---|---|
| Load balancer | Nginx, HAProxy, Envoy | AWS ALB/NLB, GCP Load Balancing |
| Cache | **Redis**, Memcached | ElastiCache, Memorystore |
| RDBMS | **PostgreSQL**, MySQL | RDS, Aurora, Cloud SQL |
| NoSQL key-value / wide-column | Cassandra, ScyllaDB | DynamoDB, Bigtable |
| NoSQL document | MongoDB | MongoDB Atlas, DocumentDB |
| Search engine | Elasticsearch, OpenSearch | AWS OpenSearch, Algolia |
| Message queue / streaming | **Kafka**, RabbitMQ, NATS | AWS SQS/SNS, MSK, GCP Pub/Sub |
| Object storage (ảnh, video, file) | MinIO | **S3**, GCS |
| CDN | — (thường dùng dịch vụ) | CloudFront, Cloudflare, Fastly |
| API Gateway | Kong, Envoy, Traefik | AWS API Gateway |
| Service discovery / coordination | Consul, etcd, ZooKeeper | (tích hợp trong Kubernetes) |
| Monitoring / observability | Prometheus + Grafana, ELK stack | CloudWatch, Datadog |

> 💡 Mẹo phỏng vấn: khi vẽ diagram, gọi tên khối chung ("cache") rồi chua thêm ví dụ ("ví dụ Redis") — thể hiện vừa hiểu khái niệm vừa biết thực tế.

---

## 1. Load Balancing & Traffic

**Bản chất 1 câu**: phân phối request ra nhiều server để không server nào quá tải và hệ vẫn sống khi 1 server chết.

**Khái niệm con cần nắm**:
- Thuật toán: round-robin (đơn giản, mặc định), weighted round-robin (server mạnh nhận nhiều hơn), least-connections (tốt khi request có độ dài khác nhau), IP-hash (cùng client về cùng server)
- **L4 vs L7**: L4 route theo IP:port (nhanh, không hiểu nội dung); L7 hiểu HTTP → route theo path/header/cookie (linh hoạt, chậm hơn chút)
- Health check: active (LB chủ động ping) vs passive (đánh dấu server lỗi khi request fail)
- Sticky session: gắn user vào 1 server — tiện nhưng phá stateless, nên tránh; lưu session vào Redis thay thế

**Lỗi hiểu sai phổ biến**:
- ❌ "Có LB là hết SPOF" — bản thân LB cũng là SPOF, cần cặp active-passive (keepalived/VIP) hoặc DNS round-robin nhiều LB
- ❌ Nhầm reverse proxy với forward proxy: reverse proxy đứng **trước server** (che server), forward proxy đứng **trước client** (che client)
- ❌ Nghĩ CDN chỉ dành cho ảnh/video — CDN còn cache cả API response, HTML tĩnh, và chống DDoS

**Câu hỏi phỏng vấn hay gặp**: "L4 vs L7 chọn cái nào cho hệ của bạn?" · "LB chết thì sao?" · "Làm sao để user luôn thấy giỏ hàng của mình nếu không dùng sticky session?"

## 2. Caching

**Bản chất 1 câu**: đánh đổi độ tươi của dữ liệu (staleness) lấy tốc độ đọc — nhanh gấp ~100 lần so với đọc DB.

**Khái niệm con cần nắm**:
- **Cache-aside** (phổ biến nhất): app tự quản — đọc cache → miss → đọc DB → ghi lại cache. Khi ghi: update DB + **xóa** (không phải update) cache key
- Write-through: ghi cache + DB cùng lúc (đọc luôn tươi, ghi chậm hơn); Write-behind: ghi cache trước, DB sau bất đồng bộ (ghi nhanh, rủi ro mất dữ liệu)
- Eviction: LRU (bỏ cái lâu không dùng — mặc định tốt), LFU (bỏ cái ít dùng), TTL (hết hạn tự xóa)
- **Cache stampede**: key hot hết hạn → hàng nghìn request cùng dồn xuống DB. Chống: lock/single-flight (chỉ 1 request đi rebuild), TTL lệch nhau ngẫu nhiên, refresh trước khi hết hạn
- Hot key: 1 key được đọc quá nhiều dồn vào 1 node Redis → nhân bản key ra nhiều node hoặc cache thêm ở local app

**Lỗi hiểu sai phổ biến**:
- ❌ "Cứ thêm cache là nhanh" — cache hit ratio thấp thì chỉ thêm phức tạp; đo hit ratio trước
- ❌ Update cache thay vì xóa khi ghi DB — dễ gây race condition ghi đè dữ liệu cũ lên mới
- ❌ Quên hỏi "dữ liệu này chịu được cũ bao lâu?" — TTL phải xuất phát từ nghiệp vụ, không phải con số ngẫu nhiên

**Câu hỏi phỏng vấn hay gặp**: "Vẽ flow cache-aside khi ghi" · "Cache và DB lệch nhau xử lý sao?" · "Redis vs Memcached?" (Redis: nhiều cấu trúc dữ liệu, persistence, replication; Memcached: đơn giản, multi-thread)

## 3. Database

**Bản chất 1 câu**: mọi bài system design cuối cùng đều quy về "dữ liệu để đâu, đọc/ghi thế nào cho nhanh và không mất".

**Khái niệm con cần nắm**:
- Chọn DB: cần transaction/join phức tạp → SQL; cần scale ghi cực lớn, schema linh hoạt → NoSQL. **Nói được lý do, đừng chọn theo trend**
- Index: B-tree cho range query; đánh index cột hay lọc/sort; trade-off = ghi chậm hơn + tốn dung lượng
- Replication: master-slave (tách đọc/ghi — phổ biến nhất), sync (an toàn, chậm) vs async (nhanh, có lag). **Replication lag** → user vừa ghi xong đọc lại thấy dữ liệu cũ → fix bằng read-your-writes (đọc từ master cho chính user đó trong ít giây)
- Sharding: shard key tốt = phân bố đều + query thường chỉ chạm 1 shard. Shard key xấu điển hình: timestamp (hotspot vào shard mới nhất). Cross-shard join/transaction rất đắt
- **Consistent hashing**: `hash % n` fail vì thêm/bớt node phải di chuyển gần hết key; ring + virtual node chỉ di chuyển ~1/n số key
- Quorum: N bản sao, ghi thành công W bản, đọc từ R bản; **W + R > N** ⇒ đọc luôn thấy bản ghi mới nhất

**Lỗi hiểu sai phổ biến**:
- ❌ Phát biểu CAP sai: không phải "chọn 2 trong 3" tùy ý — partition (P) là thứ BẮT BUỘC phải chịu, nên thực chất là **khi có partition, chọn C hay A**
- ❌ "NoSQL nhanh hơn SQL" — sai chung chung; Postgres xử lý tốt tới hàng TB nếu index + schema tốt. Sharding là bước CUỐI, không phải đầu
- ❌ Nhảy vào sharding khi chưa thử: index → read replica → cache → vertical scaling

**Câu hỏi phỏng vấn hay gặp**: "Chọn shard key cho bảng orders thế nào?" · "Replication lag gây bug gì, fix sao?" · "Ví dụ hệ CP và hệ AP thực tế?" (CP: hệ thanh toán, config store như ZooKeeper/etcd; AP: news feed, giỏ hàng Dynamo)

## 4. Message Queue & Async

**Bản chất 1 câu**: tách "nhận việc" khỏi "làm việc" — service nhận trả lời ngay, việc nặng xử lý sau, chịu được tải đột biến.

**Khái niệm con cần nắm**:
- Queue (1 message → 1 consumer xử lý) vs Pub/Sub (1 message → nhiều subscriber cùng nhận)
- Kafka: topic chia thành **partition** (đơn vị song song), consumer group (mỗi partition chỉ 1 consumer trong group đọc), offset (vị trí đã đọc — consumer tự quản), message được giữ lại theo retention (đọc lại được)
- Delivery semantics: **at-least-once** (mặc định thực tế — có thể nhận trùng) vs at-most-once (có thể mất) vs exactly-once (rất khó, thường = at-least-once + consumer idempotent)
- Dead letter queue (DLQ): message xử lý fail nhiều lần được đẩy sang queue riêng để người xử lý sau — tránh kẹt queue chính
- Backpressure: consumer chậm hơn producer → queue phình → cần giới hạn, scale consumer, hoặc drop có chủ đích

**Lỗi hiểu sai phổ biến**:
- ❌ Cái gì cũng nhét qua MQ — luồng cần kết quả ngay (đăng nhập, thanh toán xác nhận) phải gọi đồng bộ
- ❌ Giả định message đến đúng 1 lần và đúng thứ tự — thiết kế consumer phải **idempotent** và (với Kafka) chỉ có thứ tự trong 1 partition
- ❌ Quên kịch bản consumer chết giữa chừng khi xử lý message

**Câu hỏi phỏng vấn hay gặp**: "Khi nào dùng MQ thay vì gọi REST trực tiếp?" · "Xử lý message trùng lặp thế nào?" · "Kafka vs RabbitMQ?" (Kafka: throughput cực lớn, replay, streaming; RabbitMQ: routing linh hoạt, task queue truyền thống)

## 5. Realtime communication

**Bản chất 1 câu**: HTTP là client hỏi - server trả lời; realtime cần server chủ động đẩy — có 3 cách với chi phí khác nhau.

**Khái niệm con cần nắm**:
- **Long-polling**: client hỏi, server "ngâm" request đến khi có dữ liệu → trả về → client hỏi lại ngay. Dễ làm, tốn kết nối
- **SSE** (Server-Sent Events): 1 chiều server → client trên HTTP thường. Hợp cho notification, feed cập nhật, giá cổ phiếu
- **WebSocket**: 2 chiều full-duplex trên 1 kết nối TCP. Bắt buộc cho chat, game, collab editing
- Vấn đề scale WebSocket: kết nối là **stateful** → cần service registry biết "user X đang nối vào server nào" để đẩy message đúng chỗ (bài Chat System của Alex Xu Ch.12 giải đúng bài toán này)

**Câu hỏi phỏng vấn hay gặp**: "Design notification realtime — chọn SSE hay WebSocket, vì sao?" · "1 triệu kết nối WebSocket thì kiến trúc thế nào?"

## 6. Reliability patterns

**Bản chất 1 câu**: hệ phân tán LUÔN có thứ đang hỏng — thiết kế để hỏng một phần mà không sập cả hệ (graceful degradation).

**Khái niệm con cần nắm**:
- Rate limiting: **token bucket** (cho phép burst ngắn — phổ biến nhất), leaky bucket (đầu ra đều), fixed window (đơn giản, lỗi ở biên cửa sổ), sliding window (chính xác nhất). Phân tán: đếm bằng Redis
- **Circuit breaker**: Closed (bình thường) → lỗi vượt ngưỡng → Open (chặn luôn, fail fast) → sau timeout → Half-open (thả vài request thăm dò). Tránh việc 1 service chết kéo sập cả chuỗi gọi
- **Idempotency**: client gửi kèm idempotency key; server lưu key + kết quả; retry cùng key trả kết quả cũ, không thực hiện lại. Bắt buộc cho payment
- Retry đúng cách: exponential backoff + jitter; retry không giới hạn = tự DDoS chính mình
- Timeout: mọi lời gọi ra ngoài PHẢI có timeout; không timeout = thread/connection bị giữ vô hạn

**Lỗi hiểu sai phổ biến**:
- ❌ Retry ngay lập tức và liên tục khi lỗi — làm downstream chết hẳn (retry storm)
- ❌ Nghĩ idempotency chỉ cần cho payment — mọi consumer của MQ đều cần vì at-least-once delivery

**Câu hỏi phỏng vấn hay gặp**: "Service B chậm làm service A treo — xử lý thế nào?" (timeout + circuit breaker + fallback) · "Design rate limiter cho 10 server API" (Redis + token bucket)

## 7. Kiến trúc tổng thể

**Khái niệm con cần nắm**:
- Monolith trước, microservices sau khi ĐAU THẬT (team lớn, deploy dẫm chân nhau). Nhược điểm thật của microservices: network call thay function call, distributed transaction, debug khó, cần đầu tư observability
- API Gateway: cổng vào duy nhất — routing, auth, rate limit, transform. Khác reverse proxy: gateway hiểu "API" (version, quota per user), proxy chỉ chuyển tiếp
- SPOF (single point of failure): kỹ năng phỏng vấn quan trọng — nhìn diagram chỉ ra được "chết chỗ này thì sao?" cho TỪNG khối
- Observability 3 trụ: logs (chuyện gì đã xảy ra), metrics (con số theo thời gian), traces (1 request đi qua những service nào)

**Câu hỏi phỏng vấn hay gặp**: "Khi nào KHÔNG nên dùng microservices?" · "Chỉ ra SPOF trong diagram của bạn" · "Feature X lỗi ở production, bạn debug thế nào?"
