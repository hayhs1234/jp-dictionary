# Ôn tập Flashcard SRS (`srs-review`)

**Trạng thái:** Đã hoàn thành MVP (SM-2 Backend + Giao diện học thẻ kiểu Quizlet)  
**Cập nhật lần cuối:** 2026-12-08

## 1. Đã làm được
- [x] **Tận dụng schema DB sẵn có (`V1__init_schema.sql`):** Sử dụng các cột SRS trên `flashcards` (`next_review_at`, `interval_days`, `ease_factor`, `repetitions`) và bảng `review_logs` (`rating` ∈ `AGAIN | HARD | GOOD | EASY`, `previous_interval_days`, `next_interval_days`, `response_time_ms`) mà không cần migration mới.
- [x] **Backend SRS Engine (`com.jpdictionary.flashcard`):**
  - `ReviewRating.java`, `ReviewLog.java`, `ReviewLogRepository.java`
  - `SrsScheduler.java` (thuật toán SM-2 + preview nhãn khoảng thời gian cho 4 mức đánh giá)
  - `FlashcardReviewService.java` & `FlashcardReviewServiceImpl.java`
  - `DeckController.java`: bổ sung `GET /decks/review-overview`, `GET /decks/{deckId}/review-session`, `POST /decks/{deckId}/flashcards/{flashcardId}/review`
  - Mở rộng `DeckSummaryDto` với `dueCount` và `newCount` từ `FlashcardRepository`.
  - Unit & Security Integration Tests: `SrsSchedulerTest`, `FlashcardReviewServiceImplTest`, `FlashcardReviewSecurityIntegrationTest` + cập nhật `@MockitoBean ReviewLogRepository` trên 7 test `@SpringBootTest`.
- [x] **Frontend Study Flow (`frontend/src`):**
  - `flashcardService.js` + `flashcardService.test.js`
  - `flashcardStudyHelpers.js` + `flashcardStudyHelpers.test.js`
  - `FlashcardFlipCard.jsx`: thẻ lật 3D hỗ trợ cả thẻ Từ vựng (`WORD`) và Hán tự (`KANJI`), đảo chiều Nhật↔Việt, phát âm TTS.
  - `FlashcardStudyPage.jsx` (`/decks/:deckId/study`): hỗ trợ 2 chế độ **Ôn tập SRS** (4 nút `Quên / Khó / Nhớ / Dễ` + lặp lại thẻ quên trong phiên) và **Học tự do (Cram)** (`Chưa thuộc / Đã biết`), trộn thẻ, phím tắt (`Space`, `1-4`, `A`), màn hình tổng kết phiên.
  - `DecksPage.jsx`: hiển thị tổng quan thẻ cần ôn, badge cần ôn từng bộ thẻ, nút **Ôn tập SRS** và **Học tự do**.

## 2. Mở rộng có thể làm tiếp (Phase sau nếu cần)
- [ ] Gắn sao thẻ khó (`is_starred`) lưu xuống DB (`V25`) để lọc ôn riêng các thẻ hay quên.
- [ ] Tích hợp thẻ Ngữ pháp (`GRAMMAR`) vào Flashcard và phiên ôn SRS.
- [ ] Biểu đồ thống kê lịch sử ôn tập theo ngày từ `review_logs` trên trang cá nhân.

## 3. Lệnh kiểm tra nhanh
- Backend: `cd backend; .\mvnw.cmd checkstyle:check test`
- Frontend: `cd frontend; npm test; npm run lint; npm run build`

