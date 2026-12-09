# Tra cứu từ vựng (`dictionary-search`)

**Trạng thái:** Đã hoàn thành MVP tìm kiếm & chi tiết từ vựng JLPT; cần nâng cấp để đáp ứng tra cứu tự do hằng ngày  
**Cập nhật lần cuối:** 2026-12-09

> **Đánh giá tổng quan:** Kiến trúc tìm kiếm (4 tầng MySQL + tùy chọn Meilisearch + cache Caffeine/Redis) và giao diện thẻ chi tiết từ (`WordCard`) đã làm tốt ở mức đồ án/lộ trình JLPT. Tuy nhiên, nếu dùng như một từ điển tra cứu tự do hằng ngày thì còn hạn chế lớn về độ phủ dữ liệu (~1.530 mục từ seed sẵn), khả năng tách ngược thể chia phức tạp, hiển thị biến thể/furigana và cách xử lý lỗi/UX trên frontend.

---

## 1. Đã làm được

- [x] **Tìm kiếm 4 tầng trên MySQL (`MySqlDictionarySearchBackend.java`):**
  - Tầng 1: Exact match qua B-Tree trên `dictionary_forms.written_form`, `dictionary_readings.reading`, `dictionary_readings.romaji` (`DictionaryEntryRepository.findExactMatchIdsByTerms`).
  - Tầng 2: Chia ngược động từ/tính từ về thể từ điển qua `JapaneseDeinflector`.
  - Tầng 3: Prefix match (`LIKE 'query%'`) trên bảng phẳng `dictionary_search_index`.
  - Tầng 4: Fulltext `ngram` (`IN BOOLEAN MODE` với `+token` cho truy vấn $\ge 2$ ký tự) và `LIKE '%char%'` cho truy vấn 1 ký tự.
- [x] **Tìm tiếng Việt không dấu & chuẩn hóa từ loại:**
  - `VietnameseTextNormalizer.toAsciiFolded` tách dấu tiếng Việt vào cột `meanings_ascii`.
  - Lọc nhanh theo JLPT (`N5`–`N1`) và loại từ (`PosCategory` bitmask trên `dictionary_search_index`).
- [x] **Hỗ trợ dual-engine với Meilisearch (`MeilisearchDictionarySearchBackend.java`):**
  - Cấu hình `app.search.engine=meilisearch` hỗ trợ typo tolerance, `multiSearch` đồng thời cho từ gốc và các gốc de-inflect, đồng bộ nền qua `MeilisearchSyncService` / `MeilisearchSyncScheduler`, tự fallback về MySQL khi lỗi.
- [x] **Hiển thị chi tiết từ vựng (`DictionaryServiceImpl.java`, `WordCard.jsx`):**
  - Đa nghĩa (`senses` + nghĩa tiếng Anh tham khảo), Hán Việt, Tokyo Pitch Accent (`PitchAccentFormatter`), phân tích Kanji cấu thành (có fallback sang `kanjiapi.dev` qua `KanjiExternalApiService`), câu ví dụ, từ đồng nghĩa/ngữ pháp liên quan, phát âm Web Speech API (`speakJapanese`), lưu vào Flashcard (`AddToFlashcardControl`).
- [x] **Hỗ trợ nhập liệu & UX tìm kiếm (`SearchBar.jsx`, `useDictionarySearch.js`, `SearchPage.jsx`):**
  - 3 chế độ bộ gõ (`Romaji`, `かな` via `wanakana`, `漢字`), bàn phím ảo Hiragana/Katakana (`VirtualKeyboard.jsx`), autocomplete debounce 250ms, lịch sử tra cứu `localStorage`, đồng bộ URL params trên `/search`, chặn race condition bằng sequence ref trong `useDictionarySearch.js`.

---

## 2. Chưa làm / Vấn đề & Việc cần làm tiếp

### Ưu tiên P0 — Sửa lỗi UX gây hiểu nhầm & lỗi kết nối
- [x] **Không âm thầm nuốt lỗi API về 7 từ mock (`frontend/src/services/dictionaryService.js`):**
  - Đã bổ sung `timeout: 10000`, `formatDictionaryError`, và tùy chọn `{ throwOnError: true }` trên `search`, `getSuggestions`, `getWordDetail`; cập nhật `useDictionarySearch.js`, `SearchBar.jsx`, `WordCard.jsx`, `HomePage.jsx`, `SearchPage.jsx` để hiển thị trạng thái lỗi kết nối kèm nút **Thử lại** và cảnh báo `detailError` khi chỉ lấy được bản tóm tắt.
- [x] **Đồng bộ URL & hành vi giữa `HomePage` (`/`) và `SearchPage` (`/search`):**
  - Đã tạo helper `dictionarySearchParams.js` (+ unit tests), cập nhật `HomePage.jsx` điều hướng sang `/search?...` khi tìm kiếm/lọc/chọn lịch sử, và cập nhật `SearchPage.jsx` + `useDictionarySearch.js` để đồng bộ 2 chiều với `searchParams` (hỗ trợ F5, filter-only URL và Back/Forward).
- [x] **Sửa placeholder gây hiểu nhầm & ẩn nút micro chết (`frontend/src/components/dictionary/SearchBar.jsx`):**
  - Đã ẩn nút micro (`mic`), sửa placeholder phản ánh đúng phạm vi tra từ đơn, bổ sung `dictionaryQueryHelpers.js` (+ unit tests) nhận diện câu dài để hiện gợi ý chuyển sang `/translate?text=...&sl=...` trên cả `SearchBar.jsx` lẫn Empty State của `WordCard.jsx`, đồng thời hỗ trợ đọc `?text=` & `?sl=` để tự điền và dịch bên `TranslatePage.jsx` / `useTranslation.js`.

### Ưu tiên P1 — Sửa chất lượng tìm kiếm & xử lý ngôn ngữ (Backend)
- [ ] **Nâng cấp `JapaneseDeinflector.java` cho các thể chia phổ biến & chia nhiều tầng:**
  - Bổ sung tách các thể hay gặp: tiếp diễn/rút gọn (`〜ている`, `〜ていた`, `〜てる`, `〜てた`, `〜ています`, `〜ちゃう`, `〜てみる`, `〜ておく`), khả năng Godan (`読める`, `書ける`, `話せる`), bị động/sai khiến Godan (`書かれる`, `読ませる`, `待たれる`), điều kiện `〜たら` và Godan `〜ば` (`飲めば`), ý chí/mệnh lệnh Godan (`飲もう`, `飲め`).
  - Thay `applyRules` kiểu `break` 1 bước bằng vòng lặp/BFS nhiều bước để xử lý dạng chia kép (ví dụ: `食べさせられた`, `飲みたくなかった`, `話せなかった`).
- [ ] **Chuẩn hóa Katakana ↔ Hiragana khi tìm kiếm:**
  - Hiện DB và query không quy đổi Katakana/Hiragana ở tầng MySQL, dẫn đến gõ Katakana (hoặc nhập từ bàn phím ảo Katakana) cho từ lưu bằng Hiragana dễ bị trượt.
- [ ] **Sửa tìm prefix & tách nhiễu trong `DictionarySearchIndexRepository.java`:**
  - `findPrefixMatchIds` hiện chỉ check `primary_form`, `primary_reading`, `primary_romaji`, bỏ sót các dạng viết/đọc phụ trong `forms_text` và `readings_text`.
  - `findSingleCharSubstringIds` quét `LIKE '%x%'` trên 5 cột text (gồm cả `meanings_text`, `meanings_ascii`), gây chậm và kéo kết quả nhiễu khi gõ 1 ký tự. Cần tách trọng số/ưu tiên khớp form/reading trước khi fallback sang meaning.
  - Tách riêng hoặc đánh trọng số cao hơn cho gloss tiếng Việt (`vi`) so với tiếng Anh (`en`) trong `meanings_text` / `meanings_ascii` để tránh nhiễu khi tìm bằng `ngram` (`VietnameseTextNormalizer.toBooleanFulltextQuery` hiện bỏ token 1 ký tự và dùng `+` cho từ $\ge 2$ ký tự).
- [ ] **Hỗ trợ phân trang cho `/dictionary/search` (`DictionaryController.java`, `DictionaryServiceImpl.java`):**
  - Hiện giới hạn cứng `DEFAULT_SEARCH_LIMIT = 20` và không có `page`/`size`. Khi lọc theo `JLPT` hoặc `Loại từ` (không nhập từ khóa), người dùng chỉ xem được tối đa 20 từ đầu tiên.
- [ ] **Đồng bộ `frequency_rank` cho các từ nền ở `V2` & `V10`:**
  - Các từ cơ bản trong `V2` và `V10` đang có `frequency_rank = NULL` (rơi về `999999`), nên bị xếp sau các từ ở `V18`–`V22` có `freq_rank` cụ thể khi sort theo độ phổ biến.
- [ ] **Mở rộng kho từ vựng từ nguồn từ điển chuẩn (JMdict):**
  - Hiện toàn bộ migration (`V2`, `V3`, `V10`, `V18`–`V22`) chỉ có khoảng ~1.530 từ. Cần chạy/mở rộng pipeline import (`scripts/import_vocab_supplement.py`) để tăng độ phủ cho tra cứu tự do.

### Ưu tiên P2 — Hoàn thiện dữ liệu chi tiết từ & trải nghiệm học tập
- [ ] **Hiển thị đầy đủ các cách viết & cách đọc phụ trong `WordDetailDto`:**
  - Hiện `WordDetailDto` chỉ trả về 1 `kanji`, 1 `hiragana`, 1 `romaji`, 1 `pitchAccent` (primary), làm mất các cách đọc/chữ viết thay thế đã có trong `dictionary_forms` và `dictionary_readings`.
- [ ] **Cải thiện `buildFuriganaSegments` trong `DictionaryServiceImpl.java`:**
  - Thuật toán hiện tại chỉ cắt hậu tố chung nên với từ ghép có kana ở giữa/đầu như `食べ物` (`たべもの`) hoặc `お父さん` (`おとうさん`) bị gộp sai `<ruby>` lên cả cụm hoặc lên cả chữ kana.
- [ ] **Tránh block request khi gặp Kanji lạ (`DictionaryServiceImpl.java`, `KanjiExternalApiService.java`):**
  - `getWordDetail` đang gọi đồng bộ `kanjiapi.dev` (timeout 3s + 3s cho *mỗi* Kanji chưa có trong DB) và lưu `hanViet` giả dạng `"HÁN TỰ (字)"`, `meaning` tiếng Anh. Cần đặt giới hạn timeout tổng/bất đồng bộ hoặc tách sang endpoint riêng trên client để không làm treo trang chi tiết từ.
- [ ] **Bỏ hardcode metadata câu ví dụ (`DictionaryServiceImpl.mapExamples`):**
  - Hiện gán cứng `context("Đời sống thường nhật")` và `level("Chuẩn JLPT")` cho mọi câu ví dụ.
- [ ] **Đồng bộ `primaryMeaning` khi lọc theo loại từ (`PosCategory`):**
  - Ở `mapToWordSummary`, khi lọc `type=verb`, `partOfSpeech` đã lấy theo sense khớp nhưng `primaryMeaning` vẫn lấy `senses.get(0)`.
- [ ] **Hoàn thiện UX tương tác trên `WordCard.jsx`, `SearchBar.jsx`, `SidebarWidgets.jsx`:**
  - Cho phép bấm vào từ đồng nghĩa/liên quan (`synonyms`) trong `WordCard.jsx` để tra trực tiếp thay vì chỉ render tĩnh.
  - Bổ sung bảng chia thể động từ/tính từ trên `WordCard.jsx` và đánh dấu furigana trực tiếp trên câu ví dụ.
  - Bổ sung sequence guard + điều hướng phím (`ArrowUp` / `ArrowDown` / `Enter` / `Esc`) cho dropdown gợi ý ở `SearchBar.jsx`, và xử lý thông minh hơn khi gõ tiếng Việt lúc đang bật mode `かな`.
  - Khi bấm vào chữ Hán ở mục *"Chữ Hán thịnh hành hôm nay"* (`SidebarWidgets.jsx`), nên điều hướng sang `/kanji?char=...` hoặc hiển thị thẻ Kanji tương ứng thay vì tìm từ vựng 1 ký tự.

---

## 3. Ghi chú kỹ thuật & Lệnh kiểm tra

- **Các file chính liên quan:**
  - Backend:
    - `backend/src/main/java/com/jpdictionary/dictionary/controller/DictionaryController.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/service/impl/DictionaryServiceImpl.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/service/search/MySqlDictionarySearchBackend.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/service/search/MeilisearchDictionarySearchBackend.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/repository/DictionarySearchIndexRepository.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/repository/DictionaryEntryRepository.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/service/deinflect/JapaneseDeinflector.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/service/util/VietnameseTextNormalizer.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/service/external/KanjiExternalApiService.java`
  - Frontend:
    - `frontend/src/pages/HomePage.jsx` & `frontend/src/pages/SearchPage.jsx`
    - `frontend/src/hooks/useDictionarySearch.js`
    - `frontend/src/services/dictionaryService.js`
    - `frontend/src/components/dictionary/SearchBar.jsx`
    - `frontend/src/components/dictionary/SearchResultsList.jsx`
    - `frontend/src/components/dictionary/WordCard.jsx`
    - `frontend/src/components/dictionary/SidebarWidgets.jsx`
- **Database / Migration mới nhất liên quan tìm kiếm:** `V11__add_search_indexes.sql`, `V12__create_dictionary_search_index.sql`, `V13__add_meilisearch_sync_tracking.sql`, `V23__fix_jlpt_n5_vocab_part_of_speech.sql`.
- **Lệnh kiểm tra nhanh:**
  - Backend: `cd backend; .\mvnw.cmd checkstyle:check test`
  - Frontend: `cd frontend; npm test; npm run lint; npm run build`

