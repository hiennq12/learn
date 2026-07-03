# 📖 Glossary — Từ điển thuật ngữ System Design (Anh → Việt)

> Tra nhanh khi đọc tài liệu tiếng Anh. Nhóm theo chủ đề. Thuật ngữ in đậm là loại xuất hiện dày đặc trong phỏng vấn.

## Đo lường & Yêu cầu

| Thuật ngữ | Nghĩa |
|---|---|
| **Latency** | Độ trễ — thời gian xử lý 1 request (thường quan tâm p50/p95/**p99**, không phải trung bình) |
| **Throughput** | Thông lượng — số việc xử lý được mỗi giây |
| **QPS / RPS** | Queries/Requests per second — số request mỗi giây |
| **DAU / MAU** | Daily/Monthly Active Users — người dùng hoạt động ngày/tháng |
| **Availability** | Tính sẵn sàng — % thời gian hệ sống (đo bằng "số 9": 99.9%, 99.99%...) |
| SLA / SLO / SLI | Cam kết với khách / mục tiêu nội bộ / chỉ số đo thực tế |
| Percentile (p99) | 99% request nhanh hơn con số này — cách đo latency chuẩn |
| Back-of-envelope | Ước lượng nhanh trên giấy (QPS, storage) để định cỡ hệ thống |
| **Bottleneck** | Nút cổ chai — thành phần giới hạn hiệu năng cả hệ |
| **SPOF** (single point of failure) | Điểm chết đơn — thành phần mà nó chết là cả hệ chết |
| **Trade-off** | Sự đánh đổi — được cái này mất cái kia; linh hồn của system design |

## Scaling & Traffic

| Thuật ngữ | Nghĩa |
|---|---|
| **Vertical scaling** (scale up) | Nâng cấp 1 máy to hơn (thêm CPU/RAM) — có trần |
| **Horizontal scaling** (scale out) | Thêm nhiều máy — không trần nhưng phức tạp hơn |
| **Load balancer (LB)** | Bộ phân phối request ra nhiều server |
| Round-robin / Least-connections | Thuật toán LB: xoay vòng đều / dồn về server ít kết nối nhất |
| L4 / L7 | LB tầng transport (IP:port) / tầng application (hiểu HTTP) |
| **Reverse proxy** | Proxy đứng trước server, che server khỏi client (Nginx) |
| Health check | Kiểm tra định kỳ server còn sống để LB loại node chết |
| Sticky session | Ghim user vào 1 server — nên tránh, phá stateless |
| **Stateless** | Server không giữ trạng thái riêng → request nào vào đâu cũng được |
| **CDN** | Mạng máy chủ rìa (edge) cache nội dung gần user |
| Edge / Origin | Máy chủ CDN gần user / máy chủ gốc chứa bản chính |
| **Redundancy** | Dự phòng — chạy nhiều bản để 1 cái chết vẫn còn cái khác |
| **Failover** | Tự động chuyển sang bản dự phòng khi bản chính chết |
| Active-passive / Active-active | Dự phòng ngồi chờ / cả hai cùng phục vụ |

## Caching

| Thuật ngữ | Nghĩa |
|---|---|
| **Cache hit / miss** | Tìm thấy / không tìm thấy trong cache |
| Hit ratio | Tỉ lệ hit — thước đo cache có đáng tiền không |
| **Cache-aside** | App tự quản: miss thì đọc DB rồi nạp lại cache — pattern phổ biến nhất |
| Write-through / Write-behind | Ghi xuyên qua cache xuống DB ngay / ghi cache trước DB sau (async) |
| **TTL** (time-to-live) | Thời gian sống của 1 key trước khi tự hết hạn |
| **Eviction** | Đuổi key ra khi cache đầy (LRU: lâu không dùng, LFU: ít dùng) |
| **Cache invalidation** | Làm mất hiệu lực cache khi dữ liệu gốc thay đổi — bài toán khó |
| **Cache stampede / Thundering herd** | Key hot hết hạn → cả đàn request dồn xuống DB cùng lúc |
| Hot key | Key bị đọc quá tập trung, dồn tải vào 1 node |

## Database

| Thuật ngữ | Nghĩa |
|---|---|
| **Index** | Cấu trúc phụ (B-tree) giúp tìm nhanh — đổi bằng ghi chậm hơn |
| **Replication** | Nhân bản dữ liệu ra nhiều node (master-slave / master-master) |
| **Replication lag** | Độ trễ giữa bản chính và bản sao |
| Read replica | Bản sao chỉ phục vụ đọc — cách tách tải đọc/ghi |
| **Sharding / Partitioning** | Chia dữ liệu ra nhiều DB theo shard key |
| **Shard key / Partition key** | Cột quyết định bản ghi nằm ở shard nào |
| **Hotspot** | 1 shard/node nhận tải lệch hẳn so với phần còn lại |
| **Consistent hashing** | Cách chia key lên ring sao cho thêm/bớt node chỉ xáo trộn ~1/n key |
| Virtual node | 1 node thật đứng nhiều điểm trên ring để phân bố đều |
| **ACID** | Atomicity, Consistency, Isolation, Durability — cam kết của transaction SQL |
| BASE | Basically Available, Soft state, Eventually consistent — triết lý NoSQL |
| **CAP theorem** | Khi có partition, buộc chọn Consistency hoặc Availability |
| **Eventual consistency** | Rồi sẽ nhất quán — các bản sao sẽ khớp nhau sau một khoảng thời gian |
| **Strong consistency** | Đọc luôn thấy bản ghi mới nhất |
| **Quorum (N, W, R)** | Ghi đủ W bản, đọc từ R bản trong N bản sao; W+R>N ⇒ đọc thấy bản mới |
| Denormalization | Cố tình lưu dư thừa để đọc nhanh, đổi bằng ghi phức tạp |
| N+1 query | Anti-pattern: 1 query lấy danh sách + N query lấy chi tiết từng dòng |
| Connection pool | Bể kết nối DB tái sử dụng — tránh chi phí mở kết nối mỗi request |
| OLTP / OLAP | DB giao dịch (nhiều ghi nhỏ) / DB phân tích (đọc quét lớn) |
| Object storage / Blob | Kho lưu file lớn (ảnh, video) — S3, GCS; không phải DB |

## Async & Messaging

| Thuật ngữ | Nghĩa |
|---|---|
| **Message queue (MQ)** | Hàng đợi message giữa producer và consumer — decouple + buffer |
| **Pub/Sub** | 1 message phát cho nhiều subscriber cùng nhận |
| Broker | Máy chủ trung gian giữ message (Kafka, RabbitMQ) |
| Topic / Partition | Kênh message / phần chia song song của topic (Kafka) |
| Consumer group | Nhóm consumer chia nhau partition — scale ngang việc đọc |
| Offset | Con trỏ vị trí đã đọc đến đâu trong partition |
| **At-least-once / Exactly-once** | Đảm bảo giao ít nhất 1 lần (có thể trùng) / đúng 1 lần (rất khó) |
| **Dead letter queue (DLQ)** | Queue riêng chứa message xử lý fail nhiều lần |
| **Backpressure** | Áp lực ngược khi consumer chậm hơn producer |
| **Fan-out** | 1 sự kiện tỏa ra N đích (1 tweet → feed của N follower) |
| Webhook | Server gọi ngược HTTP đến URL bạn đăng ký khi có sự kiện |

## Realtime & API

| Thuật ngữ | Nghĩa |
|---|---|
| Long-polling | Client hỏi, server ngâm request tới khi có dữ liệu |
| **WebSocket** | Kênh 2 chiều bền trên 1 kết nối — chat, game |
| SSE | Server-Sent Events — server đẩy 1 chiều qua HTTP |
| **gRPC / Protobuf** | RPC hiệu năng cao trên HTTP/2 / định dạng nhị phân của nó |
| **API Gateway** | Cổng vào duy nhất: routing, auth, rate limit |
| Pagination / Cursor | Chia trang kết quả / con trỏ vị trí thay vì offset số trang |

## Reliability & Vận hành

| Thuật ngữ | Nghĩa |
|---|---|
| **Rate limiting / Throttling** | Giới hạn số request mỗi user/IP trong khoảng thời gian |
| **Token bucket / Leaky bucket** | 2 thuật toán rate limit: cho burst / đầu ra đều |
| **Circuit breaker** | "Cầu dao" ngắt gọi sang service đang chết để fail nhanh |
| **Idempotency** | Gọi N lần kết quả như gọi 1 lần — bắt buộc cho retry an toàn |
| Exponential backoff + jitter | Retry giãn dần theo cấp số nhân + ngẫu nhiên hóa để tránh dồn cục |
| **Graceful degradation** | Hỏng một phần vẫn phục vụ được phần còn lại |
| **Observability** | Khả năng nhìn vào hệ: logs + metrics + traces |
| Leader election | Bầu 1 node làm trưởng trong cụm (dùng ZooKeeper/etcd) |
| Consensus (Raft/Paxos) | Thuật toán để cụm node thống nhất 1 giá trị dù có node chết |
| Gossip protocol | Node lan truyền trạng thái cho nhau kiểu tin đồn |
| Heartbeat | Tín hiệu "tôi còn sống" gửi định kỳ giữa các node |
| Checksum | Giá trị băm kiểm tra dữ liệu không bị hỏng khi truyền/lưu |

## Kiến trúc

| Thuật ngữ | Nghĩa |
|---|---|
| **Monolith / Microservices** | 1 khối deploy chung / nhiều service nhỏ độc lập |
| Service discovery | Cơ chế service tự tìm địa chỉ của nhau (Consul, etcd) |
| Event-driven architecture | Các service giao tiếp qua sự kiện thay vì gọi trực tiếp |
| Event sourcing | Lưu chuỗi sự kiện thay vì trạng thái cuối |
| CQRS | Tách model ghi và model đọc riêng |
| Saga | Chuỗi transaction cục bộ + hành động bù trừ thay cho distributed transaction |
| Batch / Stream processing | Xử lý theo lô định kỳ / xử lý liên tục theo dòng sự kiện |
| **Geohashing / Quadtree** | Cách đánh chỉ mục dữ liệu vị trí (bài Uber/proximity) |
| Bloom filter | Cấu trúc trả lời "chắc chắn không có / có thể có" siêu tiết kiệm bộ nhớ |
| Trie | Cây tiền tố — xương sống của autocomplete |
| Snowflake ID | ID 64-bit phân tán, sort được theo thời gian (timestamp + machine + sequence) |
