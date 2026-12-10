# Tra cứu từ vựng (`dictionary-search`)

**Trạng thái:** Đã hoàn thành MVP tìm kiếm & chi tiết từ vựng JLPT; cần nâng cấp để đáp ứng tra cứu tự do hằng ngày  
**Cập nhật lần cuối:** 2026-12-10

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
- [x] **Nâng cấp `JapaneseDeinflector.java` cho các thể chia phổ biến & chia nhiều tầng:**
  - Bổ sung tách các thể hay gặp: tiếp diễn/rút gọn (`〜ている`, `〜ていた`, `〜てる`, `〜てた`, `〜ています`, `〜ちゃう`, `〜てみる`, `〜ておく`), khả năng Godan (`読める`, `書ける`, `話せる`), bị động/sai khiến Godan (`書かれる`, `読ませる`, `待たれる`), điều kiện `〜たら` và Godan `〜ば` (`飲めば`), ý chí/mệnh lệnh Godan (`飲もう`, `飲め`).
  - Thay `applyRules` kiểu `break` 1 bước bằng BFS nhiều bước có bitmask trạng thái ngữ pháp (giới hạn độ sâu 4) để xử lý dạng chia kép (ví dụ: `食べさせられた`, `飲みたくなかった`, `話せなかった`, `書かれなかった`), đồng thời giữ nguyên gốc Katakana cho từ mượn (`サボった` → `サボる`, `コピーした` → `コピーする`).
- [x] **Chuẩn hóa Katakana ↔ Hiragana khi tìm kiếm:**
  - Bổ sung `JapaneseKanaNormalizer` (dùng chung với `JapaneseTextAnalyzer`) và mở rộng biến thể Kana ở tầng truy vấn trên cả `MySqlDictionarySearchBackend` (Tier 1–4 & `getSuggestions`), `MeilisearchDictionarySearchBackend`, và `JapaneseDeinflector` (giữ ưu tiên khớp chính xác chuỗi gốc lên trước).
- [x] **Sửa tìm prefix & tách nhiễu trong `DictionarySearchIndexRepository.java`:**
  - Nâng cấp `findPrefixMatchIds` và `findSuggestionRowsPrefix` truy vấn trực tiếp qua `dictionary_forms` và `dictionary_readings` (tận dụng B-Tree index sẵn có) để bao phủ cả dạng viết/đọc phụ, vẫn ưu tiên `is_primary DESC`.
  - Tách truy vấn 1 ký tự theo loại ký tự (`findSingleCharRomajiIds` chỉ quét `romaji`, `findSingleCharJpIds` ưu tiên `forms`/`readings`/`kana_norm` trước khi fallback sang `findSingleCharMeaningIds` trên `vi`).
  - Nâng cấp `dictionary_search_index` (`V25`) tách riêng `meanings_vi_text`, `meanings_vi_ascii`, `meanings_en_text` và `forms_kana_norm`, `readings_kana_norm`; đánh trọng số `vi` có dấu (`* 1.6`) > `vi` không dấu (`* 1.1`) > `en` (`* 0.6`), giữ bộ lọc token 1 ký tự (`extractSingleCharTokens`) cho cụm như `"ô tô"` và re-compose NFC cho ký tự Nhật có dakuten trong `VietnameseTextNormalizer.toAsciiFolded`.
- [x] **Hỗ trợ phân trang cho `/dictionary/search` (`DictionaryController.java`, `DictionaryServiceImpl.java`):**
  - Đã tạo `WordPageDto` (`items`, `page`, `size`, `totalItems`, `totalPages`), cập nhật `GET /dictionary/search` hỗ trợ `page` & `size` (tối đa `50`) trên cả `MySqlDictionarySearchBackend` (`COUNT(*) + OFFSET` cho lọc thuần, cửa sổ `200` ID cho từ khóa) và `MeilisearchDictionarySearchBackend`, cập nhật `CacheConfig` (`WORD_SEARCH`) theo `page`/`size`.
  - Đồng bộ frontend (`dictionarySearchParams.js` với `?page=`, `dictionaryService.js`, `useDictionarySearch.js`, `SearchPage.jsx`, `SearchResultsList.jsx`) để điều hướng trang `Trước` / `Sau` và giữ thanh phân trang cả khi trang cuối có 1 từ.
- [x] **Đồng bộ `frequency_rank` cho các từ nền ở `V2` & `V10`:**
  - Đã tạo migration `V25__upgrade_search_index_and_sync_frequency_rank.sql` gán `frequency_rank` cho các từ `V2`, `V3`, `V10` theo đúng dải cấp độ JLPT (dịch nhẹ rank của `V20`–`V22` để không va chạm, giữ nguyên trật tự `N5 < N4 < N3 < N2 < N1`), đồng bộ sang `dictionary_search_index`, đặt `ascii_synced = FALSE, meili_synced = FALSE` để tự động đồng bộ lại, và cập nhật `scripts/import_vocab_supplement.py`.
- [x] **Mở rộng kho từ vựng từ nguồn từ điển chuẩn (JMdict):**
  - Đã xây dựng `scripts/convert_jmdict.py` (streaming XML `iterparse` cho `JMdict_e.xml`/`.gz` và parser `jmdict-simplified` JSON, tính Romaji Hepburn, suy xuất `frequency_rank >= 2001` từ `nf01`–`nf48`/`ichi1`/`spec1`, hỗ trợ `--vi-dict` & `--common-only`).
  - Đã nâng cấp `scripts/import_vocab_supplement.py` hỗ trợ đa `senses`, fallback `en`-only khi chưa có `vi`, rút gọn `part_of_speech <= 50` ký tự, dedup bảo toàn từ `CURATED`/`V2`, nạp batch (`--batch-size`, `--dry-run`, `--skip-index`), tái sinh `scripts/seed_jmdict_supplement.sql` theo schema `V25`, và thêm test tại `scripts/tests/test_jmdict_pipeline.py`. *(Khi cần nạp bộ JMdict đầy đủ ở môi trường local/prod: chạy `convert_jmdict.py` rồi `import_vocab_supplement.py --direct`, và bật `app.search.engine=meilisearch` để `MeilisearchSyncScheduler` tự đồng bộ hàng loạt).*

### Ưu tiên P2 — Hoàn thiện dữ liệu chi tiết từ & trải nghiệm học tập
- [x] **Hiển thị đầy đủ các cách viết & cách đọc phụ trong `WordDetailDto`:**
  - Đã bổ sung `WordFormDto` và `WordReadingDto` vào `WordDetailDto` (`forms`, `readings` đã sắp theo `isPrimary DESC`, loại trùng và format `pitchAccent` qua `PitchAccentFormatter` trong `DictionaryServiceImpl.mapToWordDetail`), đồng thời giữ nguyên 4 trường primary.
  - Ở frontend (`dictionaryWordVariants.js` + `WordCard.jsx`), đã hiển thị thêm các *"Cách viết khác"* và *"Cách đọc khác"* (kèm `romaji`, `pitchAccent` và nút nghe phát âm cho từng cách đọc phụ).
- [x] **Cải thiện `buildFuriganaSegments` trong `DictionaryServiceImpl.java`:**
  - Đã tách utility dùng chung `JapaneseFuriganaBuilder` (cho cả `DictionaryServiceImpl` và `JapaneseTextAnalyzer`) sử dụng bộ tách neo Kana (`KANA_RUN` / `KANJI_RUN` + backtracking có giới hạn), chuẩn hóa Kana khi so khớp (`消しゴム`), giữ ký tự lặp `々` (`人々`, `時々`) và xử lý đúng tiền tố/trung tố/hậu tố (`お父さん`, `食べ物`, `言い換える`, `可愛い`).
- [x] **Tránh block request khi gặp Kanji lạ (`DictionaryServiceImpl.java`, `KanjiExternalApiService.java`):**
  - Đã chuyển `getWordDetail` sang `@Transactional(readOnly = true)`, chỉ đọc batch từ DB và trả ngay placeholder (`pendingEnrichment = true`, `strokeCount = null`) cho Kanji chưa có; gỡ bỏ điều kiện `@Cacheable(unless)` chặn cache `WORD_DETAIL` khi thiếu số nét.
  - Ở `KanjiExternalApiService.java`, đã bỏ lưu chuỗi giả `"HÁN TỰ (字)"` (lưu `""`, gắn `externalSynced = true` trên `KanjiBreakdownDto` và chuẩn hóa dữ liệu cũ trong `normalizeHanViet`/`buildHanVietString`), bổ sung single-flight deduplication theo ký tự, negative cache cooldown 5 phút cho 404/lỗi mạng, và timeout `2s`/`2.5s`.
  - Ở frontend (`dictionaryKanjiEnrichment.js`, `useDictionarySearch.js`, `dictionaryService.js`, `KanjiCard.jsx`, `KanjiDetailPanel.jsx`, `KanjiPage.jsx`), đã lazy-fetch ngầm các Kanji thiếu qua `GET /dictionary/kanji/{char}` (timeout 5s, có `kanjiCacheRef` và sequence guard) để tự động cập nhật `KanjiCard` mà không treo trang chi tiết từ.
- [x] **Bỏ hardcode metadata câu ví dụ (`DictionaryServiceImpl.mapExamples`):**
  - Đã bỏ gán cứng `context("Đời sống thường nhật")` và `level("Chuẩn JLPT")` trong `DictionaryServiceImpl.mapExamples` (trả `null` khi DB chưa có metadata thật để `WordCard.jsx` tự ẩn thanh metadata rỗng).
- [x] **Đồng bộ `primaryMeaning` khi lọc theo loại từ (`PosCategory`):**
  - Đã hợp nhất helper `resolvePrimarySense` (+ `findMatchingSense` / `hasNonBlankMeaning`) trong `DictionaryServiceImpl.java` để đồng bộ `partOfSpeech`, `primaryMeaning` và `detailedMeaning` theo sense đầu tiên khớp `PosCategory` (có fallback an toàn nếu sense khớp rỗng nghĩa).
- [x] **Hoàn thiện UX tương tác trên `WordCard.jsx`, `SearchBar.jsx`, `SidebarWidgets.jsx`:**
  - Đã dùng `resolveSynonymSearchTarget` (`dictionaryWordVariants.js`) + `<Link to="/search?q=...">` để bấm trực tiếp vào từ đồng nghĩa (`type !== 'grammar'`) trên `WordCard.jsx` (giữ badge thông tin cho mẫu ngữ pháp `type === 'grammar'`).
  - Đã bổ sung bảng chia thể động từ/tính từ (`japaneseConjugator.js`, hỗ trợ `v1`, `v5*`, `v5k-s`, `v5r-i`, `vs`, `vk`, `adj-i`, `adj-ix`, `adj-na` kèm nút nghe từng thể) và đánh dấu Furigana trực tiếp lên câu ví dụ (tái sử dụng `JapaneseTextAnalyzer.extractSentenceFurigana` + `JapaneseFuriganaBuilder` ở `DictionaryServiceImpl.mapExamples` vào `ExampleSentenceDto.furiganaSegments`, kèm nút bật/tắt `Furigana` trên `WordCard.jsx`).
  - Đã nâng cấp `SearchBar.jsx` (`searchBarHelpers.js`): bổ sung `suppressNextSuggestRef` chặn dropdown tự mở lại sau `Enter`/chọn gợi ý/đồng bộ URL, điều hướng phím (`ArrowUp`/`ArrowDown`/`Enter`/`Escape` + `onBlur` + ARIA `combobox`/`listbox`), `isComposingRef` cho IME/Unikey, và bỏ qua chuyển đổi `wanakana` kèm nút chuyển nhanh sang `Romaji` khi phát hiện gõ tiếng Việt lúc bật mode `かな`.
  - Khi bấm vào chữ Hán ở mục *"Chữ Hán thịnh hành hôm nay"* (`SidebarWidgets.jsx`), đã dùng `buildKanjiDetailPath` (`dictionaryQueryHelpers.js`) + `<Link>` điều hướng thẳng sang `/kanji?char=...`.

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
    - `backend/src/main/java/com/jpdictionary/dictionary/service/util/JapaneseKanaNormalizer.java`
    - `backend/src/main/java/com/jpdictionary/dictionary/service/external/KanjiExternalApiService.java`
  - Frontend:
    - `frontend/src/pages/HomePage.jsx` & `frontend/src/pages/SearchPage.jsx`
    - `frontend/src/hooks/useDictionarySearch.js`
    - `frontend/src/services/dictionaryService.js`
    - `frontend/src/components/dictionary/SearchBar.jsx`
    - `frontend/src/components/dictionary/SearchResultsList.jsx`
    - `frontend/src/components/dictionary/WordCard.jsx`
    - `frontend/src/components/dictionary/SidebarWidgets.jsx`
- **Database / Migration mới nhất liên quan tìm kiếm:** `V11__add_search_indexes.sql`, `V12__create_dictionary_search_index.sql`, `V13__add_meilisearch_sync_tracking.sql`, `V23__fix_jlpt_n5_vocab_part_of_speech.sql`, `V25__upgrade_search_index_and_sync_frequency_rank.sql`.
- **Lệnh kiểm tra nhanh:**
  - Backend: `cd backend; .\mvnw.cmd checkstyle:check test`
  - Frontend: `cd frontend; npm test; npm run lint; npm run build`
  - Scripts (JMdict pipeline): `python -m unittest discover -s scripts/tests -p "test_*.py" -v`

