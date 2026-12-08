# Lộ Trình JLPT (`jlpt-roadmap`)

**Trạng thái:** Hoàn thành cả 5 Phase: Khung tổng quan N5–N1, Mốc N5 (Phase 1), Mốc N4 (Phase 2), Mốc N3 (Phase 3), Mốc N2 (Phase 4) & Mốc N1 (Phase 5)  
**Cập nhật lần cuối:** 2026-12-06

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
- [x] **Dữ liệu chuẩn mốc N4** tại `backend/src/main/resources/db/migration/V19__seed_jlpt_n4_roadmap.sql`:
  - **Từ vựng N4 (180 từ / 8 chủ đề):** Kế thừa 35 từ N4 có sẵn (`V2`, `V10`) và bổ sung 145 từ N4 thiết yếu qua bảng tạm `tmp_n4_vocab_seed` + lookup theo `(source_code = 'CURATED', source_entry_id = 'N4-101'..'N4-245')`.
  - **Hán tự N4 (132 chữ Hán / 8 nhóm):** Đảm bảo 0 trùng lặp với 107 chữ Hán đã học ở mốc N5 (`V18`), kèm `INSERT IGNORE INTO kanji_entries` (`frequency_rank` 323–398) để tương thích cả DB mới và DB đã có dữ liệu mở rộng.
  - **Ngữ pháp N4 (48 mẫu / 7 nhóm chức năng):** Kèm 96 câu ví dụ, ghi chú phân biệt lỗi hay nhầm (`common_mistakes`) và 35 câu hỏi trắc nghiệm ngữ pháp (5 câu/nhóm).
  - Đã kiểm chứng `V19` chạy thành công trên MySQL (`japanese_learning_db`), `hibernate.ddl-auto: validate` pass, và từ vựng mới tìm kiếm/tra cứu được ngay qua `/api/dictionary/search` và `/api/dictionary/words/{id}`.
- [x] **Dữ liệu chuẩn mốc N3** tại `backend/src/main/resources/db/migration/V20__seed_jlpt_n3_roadmap.sql`:
  - **Từ vựng N3 (330 từ / 12 chủ đề):** Kế thừa 30 từ N3 có sẵn trong `V10` (`N3-001..N3-030`, id `156..180, 238..242`) và bổ sung 300 từ N3 cốt lõi (`N3-101..N3-400`) qua bảng tạm `tmp_n3_vocab_seed`, hỗ trợ đầy đủ cả 6 nhóm loại từ (`NOUN, VERB, ADJECTIVE, ADVERB, IDIOM, OTHER`).
  - **Hán tự N3 (365 chữ Hán / 15 nhóm theo chủ đề + bộ thủ/từ ghép):** Đảm bảo 0 trùng lặp với 107 Kanji N5 (`V18`) và 132 Kanji N4 (`V19`), chèn qua `INSERT IGNORE INTO kanji_entries` (`frequency_rank` 399–686) và bổ sung nghĩa tiếng Việt cho 14 Kanji N3 đang chỉ có tiếng Anh trong DB.
  - **Ngữ pháp N3 (70 mẫu / 10 nhóm chức năng):** Kèm 140 câu ví dụ, ghi chú đối chiếu cặp dễ nhầm (`common_mistakes`) và 50 câu hỏi trắc nghiệm ngữ pháp (5 câu/nhóm).
  - Đã kiểm chứng `V20` chạy thành công trên MySQL (`japanese_learning_db`), `hibernate.ddl-auto: validate` pass, và từ mới được đồng bộ vào `dictionary_search_index`.
- [x] **Dữ liệu chuẩn mốc N2** tại `backend/src/main/resources/db/migration/V21__seed_jlpt_n2_roadmap.sql`:
  - **Từ vựng N2 (400 từ / 15 chủ đề):** Kế thừa 22 từ N2 có sẵn trong `V2`/`V10` (`25`, `181..198`, `243..245`; loại trừ `24` `克服` do đã nằm ở `N3-113` trong `V20`) và bổ sung 378 từ N2 thiết yếu (`N2-101..N2-478`, `frequency_rank` 646–1023) qua bảng tạm `tmp_n2_vocab_seed`, 0 trùng lặp với từ vựng `V2..V20`.
  - **Hán tự N2 (380 chữ Hán / 16 nhóm):** Đảm bảo 0 trùng lặp với 604 Kanji N5–N3 (`V18..V20`), chèn và làm giàu dữ liệu qua bảng tạm `tmp_n2_kanji_seed` (`frequency_rank` 687–1066), đồng bộ lại `jlpt_level = 'N2'` cho 33 Kanji N2 từng gắn nhãn `N1` trong `V10`/`V4` và tự động điền nghĩa tiếng Việt cho các bản ghi tiếng Anh hoặc cache tự động (`HÁN TỰ (%`).
  - **Ngữ pháp N2 (98 mẫu / 14 nhóm chức năng):** Các điểm ngữ pháp `id 161..258` không trùng với `V18..V20`, kèm 196 câu ví dụ thuần kana ở trường đọc và 70 câu hỏi trắc nghiệm ngữ pháp cân bằng đáp án (5 câu/nhóm).
  - Đã kiểm chứng `V21` chạy thành công trên MySQL (`japanese_learning_db`), `hibernate.ddl-auto: validate` pass, `DictionarySearchIndexInitializer` đồng bộ 378 mục từ mới, và kiểm tra HTTP qua toàn bộ 45 chủ đề N2.
- [x] **Dữ liệu chuẩn mốc N1** tại `backend/src/main/resources/db/migration/V22__seed_jlpt_n1_roadmap.sql`:
  - **Từ vựng N1 (450 từ / 18 chủ đề, `id 181..198`):** Kế thừa 18 từ N1 có sẵn trong `V2`/`V10` (`26`, `27`, `199..212`, `246`, `247`) và bổ sung 432 từ N1 biên soạn (`N1-101..N1-532`, `frequency_rank` 1024–1455) qua bảng tạm `tmp_n1_vocab_seed`, 0 trùng lặp với 1,092 từ trong `V2..V21`.
  - **Hán tự N1 (450 chữ Hán / 18 nhóm, `id 201..218`):** Kế thừa toàn bộ 11 Kanji N1 chưa dùng từ `V4`/`V10` (`唆, 妥, 昧, 曖, 羅, 蔽, 藤, 貫, 遂, 隠, 顕`), đảm bảo 0 trùng lặp với 984 Kanji N5–N2 đã map hay 8 Kanji N5/N4 sót lại, chèn và làm giàu dữ liệu qua bảng tạm `tmp_n1_kanji_seed` (`frequency_rank` 1067–1516, 25 chữ/nhóm) với `jlpt_level = 'N1'` và bổ sung nghĩa tiếng Việt cho bản ghi tiếng Anh hoặc cache tự động (`HÁN TỰ (%`).
  - **Ngữ pháp N1 (112 mẫu / 16 nhóm chức năng, `id 221..236`):** Các điểm ngữ pháp `id 259..370` (7 mẫu/nhóm) không trùng với 258 mẫu N5–N2 trong `V18..V21`, kèm 224 câu ví dụ thuần kana ở trường đọc và 80 câu hỏi trắc nghiệm ngữ pháp cân bằng đáp án (`20/20/20/20` qua `0..3`, 5 câu/nhóm).
  - Đã kiểm chứng `V22` chạy thành công trên MySQL (`japanese_learning_db`), `hibernate.ddl-auto: validate` pass, `DictionarySearchIndexServiceImpl` đồng bộ 432 mục từ mới vào `dictionary_search_index`, và kiểm tra HTTP qua toàn bộ 52 chủ đề N1 cùng API tìm kiếm/tra cứu từ điển & Hán tự.

### B. Backend (`com.jpdictionary.jlpt`)
- [x] **Enums, Entities & Repositories:** Đầy đủ cho 8 bảng mới, tối ưu truy vấn tránh N+1.
- [x] **Service nghiệp vụ (`JlptRoadmapServiceImpl`, `JlptEntryMapper`, `JlptQuizBuilder`):**
  - Trả danh sách 5 mốc N5–N1 (`/jlpt/roadmap`), chi tiết mốc (`/jlpt/levels/{level}`), chi tiết chủ đề (`/jlpt/topics/{topicId}`).
  - Gợi ý chủ đề nên học tiếp theo (`recommendedNextTopic`) ưu tiên theo thứ tự Từ vựng → Hán tự → Ngữ pháp.
  - Tạo Mini-quiz động tối đa 8 câu (4 lựa chọn không trùng) cho Từ vựng & Hán tự; dùng câu hỏi biên soạn cho Ngữ pháp; chấm điểm trên server và cấp trạng thái đạt khi `>= 70%`. `JlptQuizBuilder.formatKanjiQuizAnswer` tự ghép `ÂM_HÁN_VIỆT (tóm tắt nghĩa)` khi thiếu phần giải thích trong ngoặc (giải quyết trùng `QUAN`, `TẾ`, `TỔ`, `CẦU`... và xử lý quốc tự `畑` có `han_viet = '-'`).
  - Cập nhật tiến độ học từng mục (`PUT /jlpt/progress/items` với `LEARNING` / `LEARNED` / `RESET`).
  - Đồng bộ 1-click cả chủ đề Từ vựng vào bộ Flashcard (`POST /jlpt/topics/{topicId}/flashcard-deck`): tạo bộ thẻ mới hoặc thêm vào bộ có sẵn, tự động bỏ qua từ đã tồn tại.
- [x] **Bảo mật (`SecurityConfig.java`):** Cho phép khách truy cập các endpoint đọc (`GET /jlpt/**`) và nộp quiz (`POST /jlpt/topics/*/quiz/submit`); yêu cầu đăng nhập JWT cho lưu tiến độ DB và đồng bộ Flashcard Deck.
- [x] **Kiểm thử & Chuẩn code:**
  - `JlptRoadmapServiceImplTest` (bao gồm unit test đa cấp độ N5–N1 cô lập tiến độ và test pool gây nhiễu riêng cho N1/N2), `JlptQuizBuilderTest` (test chống trùng đáp án Hán Việt gồm dữ liệu N1/N2 hỗn hợp cũ + mới và xử lý chữ quốc tự `畑` / ngoặc lồng), và `JlptRoadmapSecurityIntegrationTest`.
  - Cập nhật `@MockitoBean` trên 6 file `@SpringBootTest` cũ (`JpDictionaryApplicationTests`, `AuthSecurityIntegrationTest`, `DictionaryCachingIntegrationTest`, `MeilisearchContextWiringTest`, `DeckSecurityIntegrationTest`, `PublicDeckSecurityIntegrationTest`).
  - `.\mvnw.cmd checkstyle:check test` pass sạch Checkstyle (0 vi phạm) và toàn bộ 141/141 unit/integration tests.

### C. Frontend (`frontend/src`)
- [x] **Service & Lưu tiến độ khách đa cấp độ:** `jlptService.js` + `jlptProgressStorage.js` (lưu tạm tiến độ kèm `itemLevels` trong `localStorage` để tách biệt tiến độ N5/N4/N3/N2/N1, suy luận tương thích ngược topic `1..26` -> `N5`, `31..57` -> `N4`, `61..120` -> `N3`, `121..180` -> `N2`, `181..240` -> `N1`) + unit tests (`jlptProgressStorage.test.js`).
- [x] **Điều hướng & Routing:** Gắn `/jlpt-roadmap` và `/jlpt-roadmap/:level` vào `AppRouter.jsx`; thay link `#` trên `Header.jsx` (cả desktop và mobile navigation).
- [x] **Trang tổng quan (`JlptRoadmapOverviewPage.jsx`):**
  - Bước 0 dẫn sang `/kana` (Hiragana & Katakana) cho người mới bắt đầu.
  - 5 card mốc N5–N1: cả 5 mốc N5, N4, N3, N2 và N1 hiển thị % tiến độ, 3 chỉ số Từ vựng/Hán tự/Ngữ pháp, nút *"Tiếp tục học"* (hoặc *"Bắt đầu học N5/N4/N3/N2/N1"*).
- [x] **Trang chi tiết cấp độ (`JlptLevelDetailPage.jsx`) & Components:**
  - Giao diện 3 tab tách biệt: **Từ vựng (theo chủ đề)**, **Hán tự (theo nhóm)**, **Ngữ pháp (theo chức năng)**; đồng bộ trạng thái qua URL query `?tab=...&topicId=...`, tự động reset state/modal và re-mount card filter theo `topic.id` khi chuyển cấp độ hoặc chủ đề, cùng thông báo điều hướng fallback cho các mốc chính thức (`như các mốc chính thức trong lộ trình JLPT.`).
  - Nhãn cấp độ động (`topicDetail.topic.jlptLevel`) thay cho chuỗi cứng `"N5"` trên `JlptVocabTopicDetail.jsx` và `JlptKanjiGroupDetail.jsx`.
  - Danh sách chủ đề đánh số thứ tự `01`, `02`..., thanh tiến độ %, huy hiệu *"Gợi ý tiếp theo"* và *"Quiz"*.
  - Chi tiết Từ vựng (`JlptVocabTopicDetail.jsx`): lọc *Tất cả / Chưa thuộc / Đã thuộc*, phát âm TTS, nút **"Chi tiết"** mở Modal tra cứu `WordCard`, nút thêm từng từ (`AddToFlashcardControl`), nút **"Lưu cả chủ đề vào Flashcard"** (`JlptBatchFlashcardModal`), nút đánh dấu **"Đã thuộc"**.
  - Chi tiết Hán tự (`JlptKanjiGroupDetail.jsx`): thẻ Kanji với ô lưới, số nét, bộ thủ, Hán Việt, On/Kun, mẹo nhớ, từ mẫu, phát âm và đánh dấu **"Đã thuộc"**.
  - Chi tiết Ngữ pháp (`JlptGrammarGroupDetail.jsx`): cấu trúc, giải thích, hộp cảnh báo *"Lưu ý & lỗi hay nhầm"*, ví dụ kèm phát âm, đánh dấu **"Đã nắm vững"**.
  - Mini-quiz Modal (`JlptTopicQuizModal.jsx`): làm trắc nghiệm ngay trong bài, xem điểm, đáp án đúng/sai và giải thích từng câu.
  - `npm test` (46/46 test), `npm run lint` (0 cảnh báo/lỗi) và `npm run build` đều chạy sạch.

---

## 2. Những Gì Chưa Làm / Cần Làm Tiếp

### A. Dữ liệu cho các mốc JLPT còn lại
- [x] **Mốc N4 (`V19__seed_jlpt_n4_roadmap.sql`):** Hoàn thành ở Phase 2 (180 từ vựng, 132 Hán tự không giao thoa N5, 48 điểm ngữ pháp + 35 câu Quiz).
- [x] **Mốc N3 (`V20__seed_jlpt_n3_roadmap.sql`):** Hoàn thành ở Phase 3 (330 từ vựng, 365 Hán tự không giao thoa N5/N4 chia 15 nhóm theo bộ thủ/ngữ nghĩa, 70 mẫu ngữ pháp + 50 câu Quiz).
- [x] **Mốc N2 (`V21__seed_jlpt_n2_roadmap.sql`):** Hoàn thành ở Phase 4 (400 từ vựng, 380 Hán tự không giao thoa N5–N3 chia 16 nhóm, 98 mẫu ngữ pháp + 70 câu Quiz).
- [x] **Mốc N1 (`V22__seed_jlpt_n1_roadmap.sql`):** Hoàn thành ở Phase 5 (450 từ vựng, 450 Hán tự không giao thoa N5–N2 chia 18 nhóm, 112 mẫu ngữ pháp + 80 câu Quiz).

### B. Tính năng mở rộng & Trải nghiệm học tập
- [x] **Kiểm thử giao diện trực tiếp trên trình duyệt (Chrome):** Đã kiểm thử thực tế toàn bộ luồng trên `http://localhost:5173` (Tổng quan N5–N1, Chi tiết N5–N1 qua 3 tab, lọc từ, WordCard, lưu tiến độ `localStorage`, Mini-quiz Từ vựng/Hán tự/Ngữ pháp, trang `/search`, `/kana`, `/community-decks`, responsive `360px`/`390px`/`1024px`/`1280px`) và xử lý 2 lỗi nhỏ ghi nhận được (`V23__fix_jlpt_n5_vocab_part_of_speech.sql` cho `N5-101` / `N5-119`, responsive `Header.jsx`).
- [ ] **Đồng bộ tiến độ khách lên tài khoản khi đăng nhập:** Hiện nếu học ở chế độ khách (`localStorage`) rồi mới đăng nhập, tiến độ tạm chưa tự động đẩy lên MySQL.
- [ ] **Ôn tập SRS cho Hán tự & Ngữ pháp:** Đã hoàn thành phần lưu Hán tự vào Flashcard (`V24__support_kanji_in_flashcards.sql`, `FlashcardType.KANJI`, lưu lẻ từ `/kanji` / `WordCard` / JLPT Kanji và lưu cả nhóm Hán tự JLPT vào Deck). Phần Ngữ pháp (`GRAMMAR`) và giao diện ôn tập SRS lật thẻ sẽ triển khai tiếp sau.
- [x] **Liên kết luyện viết nét Kanji:** Đã hoàn thiện `KanjiPage.jsx` (tra cứu & tự lưu Kanji từ `kanjiapi.dev`, lọc theo JLPT, phát thứ tự nét KanjiVG, luyện viết Canvas) và gắn nút *"Luyện viết"* trên thẻ Kanji trong `JlptKanjiGroupDetail.jsx` cùng `KanjiCard.jsx` trỏ sang `/kanji?char=...`.
- [ ] **Tối ưu cache & Admin CMS (khi dữ liệu N4–N1 phình to):** Tách cache cho phần khung kiến thức tĩnh trong `CacheConfig.java` (tránh cache lẫn tiến độ cá nhân) và cân nhắc trang Admin CRUD chủ đề/ngữ pháp thay cho viết tay SQL migration.

---

## 3. Ghi Chú Kỹ Thuật Nhanh
* `V18` (`N5`), `V19` (`N4`), `V20` (`N3`), `V21` (`N2`) và `V22` (`N1`) dùng bảng tạm (`tmp_n5_vocab_seed` / `tmp_n4_vocab_seed` / `tmp_n3_vocab_seed` / `tmp_n2_vocab_seed` / `tmp_n1_vocab_seed` + `tmp_n2_kanji_seed` / `tmp_n1_kanji_seed`) + lookup theo `(source_code = 'CURATED', source_entry_id)` nên **không hardcode `id` của `dictionary_entries`** để tránh trùng ID hay ghi đè dữ liệu đang có trong DB.
* Khi thêm Repository JPA mới ở backend, nhớ thêm `@MockitoBean` vào 6 file test `@SpringBootTest` vì profile `test` tắt DataSource/Hibernate.
* Lệnh kiểm tra nhanh:
  * Backend: `cd backend; .\mvnw.cmd checkstyle:check test`
  * Frontend: `cd frontend; npm test; npm run lint; npm run build`
