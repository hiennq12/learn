# 📚 Lộ trình học System Design cho người mới bắt đầu

> **Mục tiêu kép**: (1) Áp dụng được vào công việc thực tế — đọc hiểu kiến trúc, tham gia thiết kế, viết design doc; (2) Tự tin vượt qua vòng phỏng vấn System Design.
>
> **Thời gian đề xuất**: ~12 tuần, mỗi ngày 1–1.5 giờ (có thể co giãn). File theo dõi tiến độ chi tiết: [TRACKING.md](./TRACKING.md)

---

## 1. Tổng quan resource — dùng cái nào vào việc gì

| Resource | Vai trò | Cách dùng |
|---|---|---|
| [ByteByteGo — system-design-101](https://github.com/ByteByteGoHq/system-design-101) | **Bản đồ trực quan**. Giải thích khái niệm bằng hình vẽ, rất dễ vào đầu | Đọc lướt ĐẦU TIÊN để có cái nhìn tổng thể; sau đó quay lại xem hình mỗi khi học khái niệm mới |
| [karanpratapsingh/system-design](https://github.com/karanpratapsingh/system-design) | **Giáo trình chính**. Cấu trúc như một khóa học: Chương I → V, từ network cơ bản đến case study | Học tuần tự theo chương — đây là "xương sống" của lộ trình |
| [donnemartin/system-design-primer](https://github.com/donnemartin/system-design-primer) | **Sách tham khảo + luyện phỏng vấn**. Sâu về trade-off, có Anki flashcards, bộ câu hỏi kèm lời giải | Đọc đối chiếu sau mỗi chủ đề; dùng phần Study Guide + câu hỏi mẫu ở Giai đoạn 4 |
| [Sách System Design Interview — Alex Xu (Vol 1)](https://github.com/aasthas2022/SDE-Interview-and-Prep-Roadmap/blob/main/System%20Design/Resources/System%20Design%20Interview%20by%20Alex%20Xu.pdf) | **Vũ khí phỏng vấn**. Framework 4 bước + 13 case study kinh điển | Đọc từ Giai đoạn 4; mỗi chương = 1 buổi luyện tập như phỏng vấn thật |

**Nguyên tắc**: KHÔNG đọc song song cả 4 nguồn từ đầu đến cuối. Mỗi chủ đề học theo thứ tự: *hình ByteByteGo → bài trong karanpratapsingh → mục tương ứng trong primer → (về sau) chương Alex Xu*.

---

## 2. Lộ trình 6 giai đoạn

### 🎯 Giai đoạn 0 — Định hướng (2–3 ngày)

**Mục tiêu**: Hiểu system design là gì, vì sao quan trọng, và nhìn thấy "bức tranh lớn" trước khi đi vào chi tiết.

**Cần hiểu được**:
- System design là gì? Khác gì với coding/algorithm?
- Một hệ thống web điển hình gồm những tầng nào (client → DNS → LB → web server → cache → DB)?
- Buổi phỏng vấn system design diễn ra như thế nào, người ta chấm gì?

**Học ở đâu**:
- [karanpratapsingh — What is system design?](https://github.com/karanpratapsingh/system-design#what-is-system-design)
- Đọc **lướt toàn bộ** [system-design-101](https://github.com/ByteByteGoHq/system-design-101) (chỉ xem hình, không cần hiểu hết — mục đích là gieo "từ khóa" vào đầu)
- Alex Xu — Chương 1: *Scale From Zero To Millions Of Users* (chương này là bản tóm tắt tuyệt vời của cả cuốn sách)

---

### 🌐 Giai đoạn 1 — Nền tảng Network & Web (Tuần 1–2)

**Mục tiêu**: Nắm chắc cách dữ liệu đi từ trình duyệt đến server. Đây là nền móng — thiếu nó mọi thứ phía sau đều mơ hồ.

| Chủ đề | Cần hiểu được | Link |
|---|---|---|
| IP & OSI Model | Địa chỉ IP là gì, 7 tầng OSI (chỉ cần nhớ vai trò tầng 4 & 7) | [IP](https://github.com/karanpratapsingh/system-design#ip) · [OSI](https://github.com/karanpratapsingh/system-design#osi-model) |
| TCP vs UDP | Khác nhau ở đâu, khi nào dùng cái nào (chat? video call? HTTP?) | [TCP & UDP](https://github.com/karanpratapsingh/system-design#tcp-and-udp) |
| DNS | Quá trình phân giải tên miền, các loại record (A, CNAME), DNS caching | [DNS](https://github.com/karanpratapsingh/system-design#domain-name-system-dns) · [primer](https://github.com/donnemartin/system-design-primer#domain-name-system) |
| HTTP/HTTPS | Request/response, status code, HTTP/1.1 vs HTTP/2, TLS handshake ở mức khái niệm | system-design-101 mục *Communication protocols* |
| REST vs GraphQL vs gRPC | Ưu nhược điểm từng loại, khi nào chọn cái nào | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#rest-graphql-grpc) |
| Long-polling, WebSocket, SSE | 3 cách server "đẩy" dữ liệu về client — bắt buộc phải hiểu để design chat/notification | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#long-polling-websockets-server-sent-events-sse) |
| Performance vs Scalability, Latency vs Throughput | Phân biệt được các cặp khái niệm hay bị hỏi này | [primer](https://github.com/donnemartin/system-design-primer#performance-vs-scalability) |

**Checkpoint tự kiểm tra**: Vẽ được (bằng tay) điều gì xảy ra khi gõ `google.com` vào trình duyệt và Enter — từ DNS đến render.

---

### 🏗️ Giai đoạn 2 — Các khối xây dựng cốt lõi (Tuần 3–5)

**Mục tiêu**: Nắm các "viên gạch" xuất hiện trong MỌI bài system design: load balancer, cache, CDN, database. Đây là giai đoạn quan trọng nhất.

#### 2a. Scaling & Traffic (tuần 3)

| Chủ đề | Cần hiểu được | Link |
|---|---|---|
| Vertical vs Horizontal scaling | Scale up vs scale out, vì sao horizontal là mặc định của hệ thống lớn | [Scalability](https://github.com/karanpratapsingh/system-design#scalability) |
| Load Balancing | Thuật toán (round-robin, least connections, IP hash), L4 vs L7, health check, LB chết thì sao (redundancy) | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#load-balancing) · [primer](https://github.com/donnemartin/system-design-primer#load-balancer) |
| Proxy & Reverse Proxy | Forward vs reverse proxy khác nhau thế nào, Nginx đóng vai trò gì | [Proxy](https://github.com/karanpratapsingh/system-design#proxy) |
| CDN | Push vs Pull CDN, CDN giải quyết vấn đề gì, cache static asset ở đâu | [CDN](https://github.com/karanpratapsingh/system-design#content-delivery-network-cdn) · [primer](https://github.com/donnemartin/system-design-primer#content-delivery-network) |
| Stateless vs Stateful | Vì sao web tier nên stateless, session lưu ở đâu | Alex Xu Ch.1 (mục Stateless web tier) |

#### 2b. Caching (tuần 3–4)

| Chủ đề | Cần hiểu được | Link |
|---|---|---|
| Cache các tầng | Client, CDN, web server, database, application cache | [primer — Cache](https://github.com/donnemartin/system-design-primer#cache) |
| Chiến lược cache | Cache-aside, write-through, write-behind, refresh-ahead — vẽ được flow từng loại | [primer](https://github.com/donnemartin/system-design-primer#when-to-update-the-cache) · system-design-101 mục *Cache* |
| Eviction policy | LRU, LFU, FIFO — khi cache đầy thì bỏ cái gì | [karanpratapsingh — Caching](https://github.com/karanpratapsingh/system-design#caching) |
| Vấn đề thực tế | Cache stampede/thundering herd, cache penetration, consistency giữa cache và DB | system-design-101 mục *Cache* |

#### 2c. Database (tuần 4–5) — nặng nhất, quan trọng nhất

| Chủ đề | Cần hiểu được | Link |
|---|---|---|
| SQL vs NoSQL | RDBMS vs key-value/document/wide-column/graph; tiêu chí chọn | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#sql-vs-nosql-databases) · [primer](https://github.com/donnemartin/system-design-primer#sql-or-nosql) |
| Index | Index hoạt động thế nào (B-tree ở mức khái niệm), trade-off đọc nhanh/ghi chậm | [Indexes](https://github.com/karanpratapsingh/system-design#indexes) |
| Replication | Master-slave, master-master, sync vs async, replication lag | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#database-replication) |
| Sharding/Partitioning | Horizontal vs vertical partitioning, chọn shard key, vấn đề hotspot & resharding | [Sharding](https://github.com/karanpratapsingh/system-design#sharding) |
| Consistent Hashing | Vì sao hash % n không ổn, ring hash + virtual node hoạt động ra sao | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#consistent-hashing) · Alex Xu Ch.5 |
| CAP & PACELC | Phát biểu được CAP đúng cách (chọn 2 khi có partition), CP vs AP với ví dụ thật | [CAP](https://github.com/karanpratapsingh/system-design#cap-theorem) · [PACELC](https://github.com/karanpratapsingh/system-design#pacelc-theorem) |
| ACID vs BASE | 4 tính chất ACID, vì sao NoSQL chọn BASE | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#acid-and-base-consistency-models) |
| Normalization vs Denormalization | Khi nào cố tình lưu dư thừa dữ liệu để đọc nhanh | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#normalization-and-denormalization) |

**Checkpoint tự kiểm tra**: Giải thích được cho người khác nghe: "Hệ thống của tôi có 10 triệu user, 1 DB không chịu nổi — tôi sẽ scale database theo từng bước nào?" (index → read replica → cache → vertical → sharding).

---

### ⚙️ Giai đoạn 3 — Distributed Systems & Kiến trúc (Tuần 6–7)

**Mục tiêu**: Hiểu các pattern giao tiếp bất đồng bộ và các khái niệm distributed — thứ phân biệt câu trả lời "junior" và "senior".

| Chủ đề | Cần hiểu được | Link |
|---|---|---|
| Message Queue & Pub/Sub | Queue vs pub-sub khác gì nhau, tại sao MQ giúp decouple + chịu tải đột biến; Kafka/RabbitMQ ở mức khái niệm | [MQ](https://github.com/karanpratapsingh/system-design#message-queues) · [Pub/Sub](https://github.com/karanpratapsingh/system-design#publish-subscribe) · [primer — Asynchronism](https://github.com/donnemartin/system-design-primer#asynchronism) |
| Monolith vs Microservices | Ưu nhược điểm THẬT của microservices (đừng chỉ nói ưu điểm), khi nào KHÔNG nên dùng | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#monoliths-and-microservices) |
| API Gateway | Làm gì (routing, auth, rate limit), khác reverse proxy chỗ nào | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#api-gateway) |
| Event-Driven, Event Sourcing, CQRS | Nhận diện được pattern, hiểu ở mức khái niệm (chưa cần sâu) | [EDA](https://github.com/karanpratapsingh/system-design#event-driven-architecture-eda) |
| Availability patterns | Failover (active-passive, active-active), số 9 của availability (99.9% = downtime bao nhiêu?) | [Availability](https://github.com/karanpratapsingh/system-design#availability) · [primer](https://github.com/donnemartin/system-design-primer#availability-patterns) |
| Consistency patterns | Weak, eventual, strong consistency — ví dụ thực tế từng loại | [primer](https://github.com/donnemartin/system-design-primer#consistency-patterns) |
| Rate Limiting | Các thuật toán: token bucket, leaky bucket, sliding window | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#rate-limiting) · Alex Xu Ch.4 |
| Circuit Breaker | Vì sao cần "cầu dao" khi gọi service khác, 3 trạng thái | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#circuit-breaker) |
| Idempotency | Vì sao API thanh toán phải idempotent, làm thế nào (idempotency key) | system-design-101 mục *Payment systems* |
| Service Discovery, SLA/SLO/SLI | Khái niệm cơ bản | [karanpratapsingh](https://github.com/karanpratapsingh/system-design#service-discovery) |
| **Back-of-envelope estimation** | Latency numbers cần nhớ, lũy thừa 2, ước lượng QPS/storage/bandwidth | [primer — Appendix](https://github.com/donnemartin/system-design-primer#appendix) · Alex Xu Ch.2 |

**Checkpoint tự kiểm tra**: Ước lượng được trong 5 phút: "Twitter có 300M user active/tháng, mỗi người tweet 2 lần/ngày → cần bao nhiêu QPS và storage/năm?"

---

### 🎤 Giai đoạn 4 — Framework phỏng vấn + Case Studies (Tuần 8–11)

**Mục tiêu**: Chuyển từ "biết khái niệm" sang "giải được bài". Đây là giai đoạn dùng sách Alex Xu làm chủ đạo.

**Bước 1 — Học framework 4 bước (Alex Xu Ch.3)**:
1. **Understand & scope** (3–10 ph): hỏi để làm rõ yêu cầu, chốt functional & non-functional requirements
2. **High-level design** (10–15 ph): vẽ sơ đồ khối, thống nhất với interviewer
3. **Deep dive** (10–25 ph): đào sâu 2–3 thành phần quan trọng nhất
4. **Wrap up** (3–5 ph): bottleneck, cải tiến, failure scenarios

Đọc thêm: [primer — How to approach a system design interview question](https://github.com/donnemartin/system-design-primer#how-to-approach-a-system-design-interview-question)

**Bước 2 — Luyện case study theo độ khó tăng dần** (mỗi bài: tự giải 45 phút trước → rồi mới đọc lời giải):

| # | Bài | Học được gì | Nguồn |
|---|---|---|---|
| 1 | URL Shortener | Hash/encode, DB schema, redirect 301 vs 302, cache | Alex Xu Ch.8 · [karanpratapsingh](https://github.com/karanpratapsingh/system-design#url-shortener) |
| 2 | Rate Limiter | Token bucket, sliding window, Redis, phân tán | Alex Xu Ch.4 |
| 3 | Unique ID Generator | Snowflake ID, vì sao không dùng auto-increment/UUID | Alex Xu Ch.7 |
| 4 | Key-Value Store | Consistent hashing, quorum (N,W,R), vector clock, gossip — bài "distributed" nhất | Alex Xu Ch.6 |
| 5 | Notification System | Fan-out, MQ, retry, dedup, third-party (APNS/FCM) | Alex Xu Ch.10 |
| 6 | News Feed | Fan-out on write vs on read, hybrid cho celebrity | Alex Xu Ch.11 · so sánh [Twitter](https://github.com/karanpratapsingh/system-design#twitter) |
| 7 | Chat System (WhatsApp) | WebSocket, message sync, online presence, 1-1 vs group | Alex Xu Ch.12 · [WhatsApp](https://github.com/karanpratapsingh/system-design#whatsapp) |
| 8 | Search Autocomplete | Trie, data gathering pipeline | Alex Xu Ch.13 |
| 9 | Web Crawler | BFS, politeness, dedup URL, trap | Alex Xu Ch.9 |
| 10 | YouTube / Netflix | Video upload pipeline, transcoding, CDN streaming | Alex Xu Ch.14 · [Netflix](https://github.com/karanpratapsingh/system-design#netflix) |
| 11 | Google Drive | File sync, block storage, delta sync, conflict | Alex Xu Ch.15 |
| 12 | Uber (nâng cao) | Geohashing/Quadtree, matching, location update | [Uber](https://github.com/karanpratapsingh/system-design#uber) · [Geohashing](https://github.com/karanpratapsingh/system-design#geohashing-and-quadtrees) |

**Cách luyện đúng**: nói to thành lời (như đang phỏng vấn thật), vẽ diagram ra giấy/[excalidraw](https://excalidraw.com), bấm giờ 45 phút. Sau mỗi bài ghi lại vào TRACKING.md: mình thiếu gì so với lời giải.

---

### 💼 Giai đoạn 5 — Áp dụng vào công việc + Duy trì (Tuần 12+)

**Mục tiêu**: Biến kiến thức thành kỹ năng làm việc thực tế.

- **Vẽ lại kiến trúc hệ thống ở công ty** bạn đang làm: các service, DB, cache, MQ — rồi tự hỏi "vì sao lại thiết kế thế, có trade-off gì?"
- **Đọc design doc / viết thử design doc** cho 1 feature nhỏ theo format: context → requirements → high-level design → alternatives considered → trade-offs
- **Đọc kiến trúc thực tế**: [primer — Real world architectures](https://github.com/donnemartin/system-design-primer#real-world-architectures), engineering blog (Uber, Netflix, Discord, Cloudflare)
- **Ôn tập lặp lại**: [Anki flashcards của primer](https://github.com/donnemartin/system-design-primer#anki-flashcards); mỗi tuần giải lại 1 case study cũ không nhìn lời giải
- (Nâng cao, tùy chọn) Alex Xu Vol 2, sách *Designing Data-Intensive Applications* (DDIA)

---

## 3. Chuẩn bị phỏng vấn — checklist nhanh

- [ ] Thuộc framework 4 bước, KHÔNG nhảy thẳng vào giải pháp khi chưa hỏi requirements
- [ ] Thuộc bảng latency numbers + làm estimation trong ~5 phút
- [ ] Với mỗi lựa chọn đều nêu được **trade-off** (SQL vs NoSQL, fan-out write vs read...) — interviewer chấm cách suy nghĩ, không chấm đáp án
- [ ] Giải trơn tru tối thiểu 6/12 case study trong 45 phút
- [ ] Luyện ít nhất 2–3 buổi mock interview (với bạn bè hoặc tự nói + ghi âm)
- [ ] Chuẩn bị kể được kiến trúc hệ thống mình từng làm (câu hỏi rất hay gặp: "describe a system you built")

## 4. Nguyên tắc học cho người mới

1. **Hiểu > thuộc**: mỗi khái niệm phải trả lời được "giải quyết vấn đề gì? trade-off là gì? khi nào KHÔNG dùng?"
2. **Vẽ mọi thứ**: học xong chủ đề nào vẽ lại diagram chủ đề đó bằng tay
3. **Feynman technique**: giải thích lại bằng lời của mình như dạy người khác — bí chỗ nào là chưa hiểu chỗ đó
4. **Đừng sa đà**: gặp chủ đề quá sâu (Paxos, vector clock chi tiết...) → ghi chú lại, học tiếp, quay lại sau
5. **Nhất quán > cường độ**: 1 giờ/ngày đều đặn tốt hơn 8 giờ ngày Chủ nhật

## 5. Rủi ro thường gặp khi tự học & cách xử lý

| Rủi ro | Dấu hiệu nhận biết | Cách xử lý |
|---|---|---|
| **Quá tải lý thuyết** | Đọc 3 nguồn cùng lúc về 1 chủ đề, càng đọc càng rối | Quay về đúng thứ tự: hình ByteByteGo → 1 bài karanpratapsingh → dừng. Primer chỉ đọc đối chiếu khi đã hiểu cơ bản |
| **Tutorial hell** (đọc mãi không luyện) | Sang tuần 6 rồi mà chưa tự vẽ diagram nào, chưa tự giải bài nào | Ép kỷ luật: mỗi buổi học PHẢI kết thúc bằng 10' vẽ lại từ trí nhớ; làm [labs](./labs.md) đúng lịch |
| **Mất động lực tuần 3–4** | Bắt đầu bỏ ngày, thấy "nhiều quá học bao giờ mới xong" | Đây là điểm rơi kinh điển — thu nhỏ mục tiêu còn 20'/ngày trong 1 tuần, tick TRACKING để thấy tiến độ; áp dụng quy tắc "không bỏ 2 ngày liên tiếp" |
| **Sa đà chủ đề khó** | Kẹt 3 ngày ở Paxos/vector clock/CRDT | Mức phỏng vấn không cần chứng minh thuật toán — ghi vào mục "câu hỏi treo" trong TRACKING, đi tiếp, quay lại cuối giai đoạn |
| **Học vẹt thuật ngữ** | Nói được "dùng consistent hashing" nhưng không giải thích được vì sao | Tự kiểm bằng [quiz](./interview-prep.md): câu nào chỉ nhớ tên mà không giải thích được cơ chế → học lại bằng lab hoặc vẽ tay |
| **Không có ai mock cùng** | Đến tuần 10 chưa từng "nói" một bài design nào thành lời | Tự ghi âm 45' + nghe lại tự chấm theo [rubric](./interview-prep.md#rubric) — hiệu quả hơn tưởng tượng; hoặc dùng Pramp ([resources](./resources.md)) |
| **Đứt quãng vì công việc bận** | Bỏ 1 tuần, quên mất đang học đến đâu | TRACKING.md chính là "save game" — mở ra xem mục 🟨 gần nhất, học lại bằng 1 buổi ôn trước khi tiếp tục. Lộ trình 12 tuần thành 16 tuần cũng không sao |

## 6. Bộ tài liệu trong thư mục này

| File | Nội dung | Dùng khi nào |
|---|---|---|
| [plan.md](./plan.md) | Lộ trình tổng — bản đồ toàn bộ | Đọc đầu tiên, xem lại đầu mỗi giai đoạn |
| [TRACKING.md](./TRACKING.md) | Theo dõi tiến độ + nhật ký ôn tập | Tick MỖI buổi học |
| [schedule.md](./schedule.md) | Lịch học chia từng ngày, 12 tuần | Mở mỗi sáng — "hôm nay học gì" |
| [deep-dive.md](./deep-dive.md) | Đào sâu 7 chủ đề lớn + lỗi hiểu sai + mapping công nghệ thực tế | Sau khi học xong chủ đề tương ứng |
| [interview-prep.md](./interview-prep.md) | Rubric, 40 câu quiz, cheat sheet estimation | Quiz cuối mỗi giai đoạn; cheat sheet trước phỏng vấn |
| [templates.md](./templates.md) | Khung giải case study 45' + design doc + gap log | Mỗi lần luyện case (tuần 8+) |
| [labs.md](./labs.md) | 8 bài thực hành Docker + Go | Theo lịch trong schedule.md |
| [glossary.md](./glossary.md) | Từ điển ~90 thuật ngữ Anh–Việt | Tra khi đọc tài liệu gốc |
| [resources.md](./resources.md) | Tài nguyên bổ sung: video, sách, blog, mock platform | Khi cần thêm góc nhìn cho chủ đề đang học |

---

*Bắt đầu học: mở [schedule.md](./schedule.md) xem hôm nay học gì, học xong tick vào [TRACKING.md](./TRACKING.md). Chúc bạn học tốt! 🚀*
