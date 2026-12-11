# Thư Mục Theo Dõi Tiến Độ Chức Năng (`doc/`)

Thư mục này dùng để lưu các file `.md` ghi lại trạng thái của từng chức năng đang phát triển dở trong dự án, giúp bạn nhanh chóng biết **đã làm được gì**, **còn thiếu gì**, và **bước tiếp theo cần làm** khi quay lại code.

## Quy ước đặt tên file
* Đặt tên theo tên chức năng, viết thường và nối bằng dấu gạch ngang:
  * Ví dụ: `doc/jlpt-roadmap.md`, `doc/kanji-page.md`, `doc/srs-review.md`

## Mẫu file ghi chú nhanh (Copy khi tạo chức năng mới)

```markdown
# [Tên chức năng]

**Trạng thái:** Đang làm dở / Tạm dừng ở Phase X  
**Cập nhật lần cuối:** YYYY-MM-DD

## 1. Đã làm được
- [x] Hạng mục đã hoàn thành...
- [x] File chính liên quan: `path/to/file`

## 2. Chưa làm / Việc cần làm tiếp
- [ ] Hạng mục còn thiếu...
- [ ] Cải tiến hoặc bug cần xử lý...

## 3. Ghi chú kỹ thuật & Lệnh kiểm tra
- Database / Migration mới nhất: `V...`
- Lệnh test nhanh:
  - Backend: `cd backend && .\mvnw.cmd checkstyle:check test`
  - Frontend: `cd frontend && npm test && npm run lint && npm run build`
```

## Danh sách file theo dõi hiện có
* [dictionary-search.md](./dictionary-search.md) — Tra cứu từ vựng (đánh giá hiện trạng & danh sách nâng cấp P0–P2).
* [jlpt-roadmap.md](./jlpt-roadmap.md) — Lộ trình JLPT (đã hoàn thành cả 5 mốc N5–N1).
* [srs-review.md](./srs-review.md) — Hệ thống ôn tập Flashcard SRS (SM-2 + giao diện lật thẻ kiểu Quizlet).
* [security-hardening.md](./security-hardening.md) — Kế hoạch vá lỗi & tăng cường bảo mật (ưu tiên P0–P3).

