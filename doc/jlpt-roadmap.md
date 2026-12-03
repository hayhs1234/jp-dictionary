# Lộ Trình JLPT (`jlpt-roadmap`)

**Trạng thái:** Hoàn thành Phase 1 (Mốc N5 + Khung tổng quan N5–N1) • Chưa triển khai dữ liệu N4–N1  
**Cập nhật lần cuối:** 2026-12-03

---

## 1. Những Gì Đã Làm Được

### A. Cơ sở dữ liệu & Dữ liệu mẫu (Flyway)
- [x] **Schema tổng quát N5–N1** tại `backend/src/main/resources/db/migration/V17__create_jlpt_roadmap_tables.sql`:
  - `jlpt_topics`: Chủ đề/nhóm theo cấp độ (`N5`–`N1`) và loại kiến thức (`VOCAB`, `KANJI`, `GRAMMAR`), có `display_order` và `estimated_minutes`.
  - `jlpt_topic_vocab_items`: Ánh xạ chủ đề từ vựng tới `dictionary_entries`, kèm `core_meaning_vi` (nghĩa cốt lõi đúng cấp độ) và `usage_note`.
  - `jlpt_topic_kanji_items`: Ánh xạ nhóm Hán tự tới `kanji_entries`, kèm `mnemonic_note` (mẹo nhớ) và `sample_words`.
  - `jlpt_grammar_points` & `jlpt_grammar_examples`: Lưu mẫu ngữ pháp, cấu trúc, ý nghĩa, giải thích, lưu ý lỗi hay nhầm (`common_mistakes`) và câu ví dụ.
  - `jlpt_quiz_questions`: Lưu câu hỏi trắc nghiệm biên soạn cho ngữ pháp kèm giải thích đáp án.
  - `user_jlpt_item_progress` & `user_jlpt_topic_quiz_results`: Lưu tiến độ đã học theo từng mục và điểm Mini-quiz tốt nhất của từng user.
- [x] **Dữ liệu chuẩn mốc N5** tại `backend/src/main/resources/db/migration/V18__seed_jlpt_n5_roadmap.sql`:
  - **Từ vựng N5 (165 từ / 8 chủ đề):** Kế thừa 65 từ N5 có sẵn (`V2`, `V10`) và bổ sung 100 từ N5 thiết yếu (chèn qua bảng tạm `tmp_n5_vocab_seed` + lookup theo `source_entry_id`, không hardcode `id`).
  - **Hán tự N5 (107 chữ Hán / 7 nhóm):** Kế thừa 76 chữ N5 có sẵn (`V4`, `V10`) và bổ sung các chữ N5 còn thiếu qua `INSERT IGNORE`, chia nhóm theo số đếm, thời gian, thiên nhiên, con người, phương hướng, trường học, đời sống.
  - **Ngữ pháp N5 (42 mẫu / 6 nhóm chức năng):** Kèm 84 câu ví dụ (có cách đọc + nghĩa tiếng Việt) và 30 câu hỏi trắc nghiệm ngữ pháp (5 câu/nhóm).
  - Đã kiểm chứng migration chạy thành công trên MySQL thật (`japanese_learning_db`), `hibernate.ddl-auto: validate` pass, và `DictionarySearchIndexInitializer` tự động index 100 từ vựng mới vào bảng tìm kiếm từ điển.

### B. Backend (`com.jpdictionary.jlpt`)
- [x] **Enums, Entities & Repositories:** Đầy đủ cho 8 bảng mới, tối ưu truy vấn tránh N+1.
- [x] **Service nghiệp vụ (`JlptRoadmapServiceImpl`, `JlptEntryMapper`, `JlptQuizBuilder`):**
  - Trả danh sách 5 mốc N5–N1 (`/jlpt/roadmap`), chi tiết mốc (`/jlpt/levels/{level}`), chi tiết chủ đề (`/jlpt/topics/{topicId}`).
  - Gợi ý chủ đề nên học tiếp theo (`recommendedNextTopic`) ưu tiên theo thứ tự Từ vựng → Hán tự → Ngữ pháp.
  - Tạo Mini-quiz động tối đa 8 câu (4 lựa chọn không trùng) cho Từ vựng & Hán tự; dùng câu hỏi biên soạn cho Ngữ pháp; chấm điểm trên server và cấp trạng thái đạt khi `>= 70%`.
  - Cập nhật tiến độ học từng mục (`PUT /jlpt/progress/items` với `LEARNING` / `LEARNED` / `RESET`).
  - Đồng bộ 1-click cả chủ đề Từ vựng vào bộ Flashcard (`POST /jlpt/topics/{topicId}/flashcard-deck`): tạo bộ thẻ mới hoặc thêm vào bộ có sẵn, tự động bỏ qua từ đã tồn tại.
- [x] **Bảo mật (`SecurityConfig.java`):** Cho phép khách truy cập các endpoint đọc (`GET /jlpt/**`) và nộp quiz (`POST /jlpt/topics/*/quiz/submit`); yêu cầu đăng nhập JWT cho lưu tiến độ DB và đồng bộ Flashcard Deck.
- [x] **Kiểm thử & Chuẩn code:**
  - `JlptRoadmapServiceImplTest` và `JlptRoadmapSecurityIntegrationTest`.
  - Cập nhật `@MockitoBean` trên 6 file `@SpringBootTest` cũ (`JpDictionaryApplicationTests`, `AuthSecurityIntegrationTest`, `DictionaryCachingIntegrationTest`, `MeilisearchContextWiringTest`, `DeckSecurityIntegrationTest`, `PublicDeckSecurityIntegrationTest`).
  - `.\mvnw.cmd checkstyle:check test`: **0 lỗi Checkstyle**, **131/131 tests pass**.

### C. Frontend (`frontend/src`)
- [x] **Service & Lưu tiến độ khách:** `jlptService.js` + `jlptProgressStorage.js` (lưu tạm tiến độ và kết quả quiz vào `localStorage` khi chưa đăng nhập) + unit tests (`42/42` pass).
- [x] **Điều hướng & Routing:** Gắn `/jlpt-roadmap` và `/jlpt-roadmap/:level` vào `AppRouter.jsx`; thay link `#` trên `Header.jsx` (cả desktop và mobile navigation).
- [x] **Trang tổng quan (`JlptRoadmapOverviewPage.jsx`):**
  - Bước 0 dẫn sang `/kana` (Hiragana & Katakana) cho người mới bắt đầu.
  - 5 card mốc N5–N1: N5 hiển thị % tiến độ, 3 chỉ số Từ vựng/Hán tự/Ngữ pháp, nút *"Tiếp tục học"* (hoặc *"Bắt đầu học N5"*); N4–N1 hiển thị thẻ định hướng kèm nhãn *"Sắp ra mắt"*.
- [x] **Trang chi tiết cấp độ (`JlptLevelDetailPage.jsx`) & Components:**
  - Giao diện 3 tab tách biệt: **Từ vựng (theo chủ đề)**, **Hán tự (theo nhóm)**, **Ngữ pháp (theo chức năng)**; đồng bộ trạng thái qua URL query `?tab=...&topicId=...`.
  - Danh sách chủ đề đánh số thứ tự `01`, `02`..., thanh tiến độ %, huy hiệu *"Gợi ý tiếp theo"* và *"Quiz"*.
  - Chi tiết Từ vựng (`JlptVocabTopicDetail.jsx`): lọc *Tất cả / Chưa thuộc / Đã thuộc*, phát âm TTS, nút **"Chi tiết"** mở Modal tra cứu `WordCard`, nút thêm từng từ (`AddToFlashcardControl`), nút **"Lưu cả chủ đề vào Flashcard"** (`JlptBatchFlashcardModal`), nút đánh dấu **"Đã thuộc"**.
  - Chi tiết Hán tự (`JlptKanjiGroupDetail.jsx`): thẻ Kanji với ô lưới, số nét, bộ thủ, Hán Việt, On/Kun, mẹo nhớ, từ mẫu, phát âm và đánh dấu **"Đã thuộc"**.
  - Chi tiết Ngữ pháp (`JlptGrammarGroupDetail.jsx`): cấu trúc, giải thích, hộp cảnh báo *"Lưu ý & lỗi hay nhầm"*, ví dụ kèm phát âm, đánh dấu **"Đã nắm vững"**.
  - Mini-quiz Modal (`JlptTopicQuizModal.jsx`): làm trắc nghiệm ngay trong bài, xem điểm, đáp án đúng/sai và giải thích từng câu.
  - `npm test` (**42/42 pass**), `npm run lint` (**0 lỗi**), `npm run build` (**thành công**).

---

## 2. Những Gì Chưa Làm / Cần Làm Tiếp

### A. Dữ liệu cho các mốc JLPT còn lại
- [ ] **Mốc N4 (`V19__seed_jlpt_n4_roadmap.sql`):** Biên soạn và nạp chủ đề Từ vựng N4, nhóm Hán tự N4, nhóm Ngữ pháp N4 + câu hỏi Quiz ngữ pháp (khi `jlpt_topics` có dữ liệu N4, trang overview và `/jlpt-roadmap/N4` sẽ tự động mở khóa).
- [ ] **Mốc N3:** Biên soạn và nạp Từ vựng, Hán tự (ưu tiên nhóm theo bộ thủ/từ ghép), Ngữ pháp N3 + Quiz.
- [ ] **Mốc N2:** Biên soạn và nạp Từ vựng, Hán tự, Ngữ pháp N2 + Quiz.
- [ ] **Mốc N1:** Biên soạn và nạp Từ vựng, Hán tự, Ngữ pháp N1 + Quiz.

### B. Tính năng mở rộng & Trải nghiệm học tập
- [ ] **Kiểm thử giao diện trực tiếp trên trình duyệt (Chrome):** Tự chạy backend + frontend và test click thực tế toàn bộ luồng (vì bước browser subagent trước đó không kết nối được do Chrome chưa bật remote debugging).
- [ ] **Đồng bộ tiến độ khách lên tài khoản khi đăng nhập:** Hiện nếu học ở chế độ khách (`localStorage`) rồi mới đăng nhập, tiến độ tạm chưa tự động đẩy lên MySQL.
- [ ] **Ôn tập SRS cho Hán tự & Ngữ pháp:** Module `flashcard` hiện tại (`Flashcard` entity) chỉ gắn với `dictionary_entries` (Từ vựng), nên Hán tự và Ngữ pháp chưa có nút lưu sang Flashcard SRS riêng (chỉ mới có tick *Đã thuộc* và *Mini-quiz*).
- [ ] **Liên kết luyện viết nét Kanji:** Kết nối từ thẻ Kanji trong Lộ trình JLPT sang trang luyện viết chữ Hán (khi hoàn thiện `KanjiPage.jsx`, hiện `KanjiPage.jsx` vẫn là trang khung).
- [ ] **Tối ưu cache & Admin CMS (khi dữ liệu N4–N1 phình to):** Tách cache cho phần khung kiến thức tĩnh trong `CacheConfig.java` (tránh cache lẫn tiến độ cá nhân) và cân nhắc trang Admin CRUD chủ đề/ngữ pháp thay cho viết tay SQL migration.

---

## 3. Ghi Chú Kỹ Thuật Nhanh
* `V18` dùng bảng tạm `tmp_n5_vocab_seed` + lookup theo `(source_code = 'CURATED', source_entry_id)` nên **không hardcode `id` của `dictionary_entries`** — khi làm tiếp N4–N1 cần dùng đúng cách này để không trùng ID đang có trong DB.
* Khi thêm Repository JPA mới ở backend, nhớ thêm `@MockitoBean` vào 6 file test `@SpringBootTest` vì profile `test` tắt DataSource/Hibernate.
* Lệnh kiểm tra nhanh:
  * Backend: `cd backend; .\mvnw.cmd checkstyle:check test`
  * Frontend: `cd frontend; npm test; npm run lint; npm run build`
