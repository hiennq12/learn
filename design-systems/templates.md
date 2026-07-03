# 📋 Templates — Khung giải case study & Design doc

## Template giải case study 45 phút

> Copy khung này ra giấy/Excalidraw mỗi lần luyện. Bấm giờ THẬT. Nói to thành lời như có interviewer trước mặt.

### Bước 1 — Requirements & Scope (5–8')

```text
FUNCTIONAL (chốt 3–5 tính năng cốt lõi, gạch bỏ phần ngoài phạm vi):
- [ ] ...
- [ ] ...
- Ngoài phạm vi hôm nay: ...

NON-FUNCTIONAL (chốt bằng số):
- Số user / DAU:            ...
- Đọc:ghi:                  ...
- Latency mục tiêu:         ... (ví dụ p99 < 200ms)
- Consistency vs Availability: nghiệp vụ này ưu tiên gì? vì sao?
- Realtime? Multi-region?
```

### Bước 2 — Estimation (3–5')

```text
QPS ghi  = DAU × hành động/ngày ÷ 10^5 = ...   → peak ×2–3 = ...
QPS đọc  = QPS ghi × tỉ lệ đọc/ghi           = ...
Storage  = bản ghi/ngày × size × ngày lưu     = ...
KẾT LUẬN từ con số (quan trọng nhất): 1 DB đủ không? Cần cache/shard/MQ không?
```

### Bước 3 — API design (3')

```text
POST /v1/...   body: {...}  → 201 {...}
GET  /v1/...?  → 200 {...}
(chỉ 2–4 API cốt lõi, đủ dùng cho diagram)
```

### Bước 4 — Data model (3')

```text
Bảng/collection chính + các cột quan trọng + kiểu DB chọn (SQL/NoSQL) + VÌ SAO
Shard key (nếu cần): ...
```

### Bước 5 — High-level design (10')

Vẽ diagram: client → (CDN) → LB → service → cache → DB, thêm MQ/worker nếu có việc nền.
**Dừng lại hỏi interviewer**: "Sơ đồ tổng thể như này, anh/chị muốn em đào sâu phần nào?"

### Bước 6 — Deep dive (10–15')

Chọn 1–2 điểm khó nhất của bài (thường là chỗ scale khó hoặc thuật toán đặc trưng):

```text
Vấn đề:        ...
Phương án A:   ... (ưu / nhược)
Phương án B:   ... (ưu / nhược)
Chọn:          ... VÌ ... (gắn với con số ở bước 2)
```

### Bước 7 — Wrap up (3–5')

```text
- Bottleneck còn lại:       ...
- SPOF nào, xử lý sao:      ...
- Nếu traffic ×10:          vỡ ở đâu trước, nâng cấp gì
- Monitoring:               đo metric gì để biết hệ khỏe (QPS, p99 latency, error rate, queue depth)
```

---

## Checklist tự chấm sau mỗi lần giải (theo rubric)

- [ ] Có hỏi requirements trước khi vẽ không?
- [ ] Estimation có làm và CÓ DÙNG kết quả để ra quyết định không?
- [ ] Mỗi lựa chọn có nêu ≥1 phương án thay thế + trade-off không?
- [ ] Có nói to suy nghĩ liên tục không (nghe lại ghi âm)?
- [ ] Có tự chỉ ra SPOF/bottleneck mà không cần nhắc không?
- [ ] Đúng giờ từng bước không? (hay sa lầy ở 1 bước)

---

## Template Design Doc

> Dùng cho công việc thực tế (tuần 12+). Viết ngắn thôi — design doc tốt là doc người khác ĐỌC HẾT được.

```markdown
# Design Doc: <Tên feature>

**Tác giả**: ...    **Ngày**: ...    **Trạng thái**: Draft / In review / Approved

## 1. Bối cảnh & Vấn đề
Vấn đề gì? Vì sao phải giải quyết bây giờ? (2–4 câu)

## 2. Mục tiêu / Không phải mục tiêu
- Goals: ...
- Non-goals: ... (quan trọng không kém — chặn scope creep)

## 3. Yêu cầu
- Functional: ...
- Non-functional: traffic dự kiến, latency, độ tin cậy...

## 4. Thiết kế đề xuất
Diagram + mô tả flow chính + API/schema thay đổi.

## 5. Các phương án đã cân nhắc
| Phương án | Ưu | Nhược | Vì sao không chọn |
|---|---|---|---|

## 6. Trade-off & Rủi ro
Điểm yếu của thiết kế được chọn + rủi ro + cách giảm thiểu.

## 7. Kế hoạch triển khai
Rollout từng bước? Feature flag? Migration dữ liệu? Rollback thế nào?

## 8. Monitoring & Alert
Metric nào chứng minh feature chạy đúng? Alert khi nào?

## 9. Câu hỏi mở
Những gì chưa quyết, cần input từ reviewer.
```

---

## Template ghi chú sau mỗi case study (gap log)

> Điền vào TRACKING.md cột "Điều mình thiếu", hoặc ghi chi tiết ở đây.

```text
Case:               ...
Ngày:               ...
Tự giải trong:      ...phút
So với lời giải, mình THIẾU:
  1. ...
  2. ...
Khái niệm phải học lại:  ...
Điều làm TỐT (giữ lại):  ...
Lần sau giải lại vào:    (ngày +7)
```
