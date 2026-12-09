-- ========================================================
-- Incremental JMDict Vocabulary Supplement (Schema V25+)
-- Total entries: 180
-- Safe for existing databases (uses AUTO_INCREMENT + LAST_INSERT_ID)
-- ========================================================

SET NAMES utf8mb4;
START TRANSACTION;

-- JMDICT-SUPP-001: スマホ (スマホ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-001');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'スマホ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'スマホ', 'sumaho', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Từ rút gọn thông dụng của スマートフォン (smartphone)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'điện thoại thông minh, smartphone', 1), (@sense_id, 'en', 'smartphone', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '通勤中にスマホでニュースを読みます。', 'つうきんちゅうにスマホでニュースをよみます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đọc tin tức bằng điện thoại thông minh khi đi làm.'), (@example_id, 'en', 'I read the news on my smartphone while commuting.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'スマートフォン', 'スマートフォン', 'Điện thoại thông minh (tên đầy đủ)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'スマホ', 'スマホ', 'sumaho', 'điện thoại thông minh, smartphone', 'スマホ', 'スマホ', 'すまほ', 'すまほ', 'sumaho', 'điện thoại thông minh, smartphone', 'dien thoai thong minh, smartphone', 'smartphone', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-002: スマートフォン (スマートフォン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-002');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'スマートフォン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'スマートフォン', 'sumaatofon', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Tên gọi đầy đủ trong văn viết hoặc thông báo chính thức');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'điện thoại thông minh', 1), (@sense_id, 'en', 'smartphone', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '新しいスマートフォンに機種変更しました。', 'あたらしいスマートフォンにきしゅへんこうしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã đổi sang chiếc điện thoại thông minh mới.'), (@example_id, 'en', 'I upgraded to a new smartphone.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'スマホ', 'スマホ', 'Điện thoại thông minh (gọi tắt)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'スマートフォン', 'スマートフォン', 'sumaatofon', 'điện thoại thông minh', 'スマートフォン', 'スマートフォン', 'すまーとふぉん', 'すまーとふぉん', 'sumaatofon', 'điện thoại thông minh', 'dien thoai thong minh', 'smartphone', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-003: インターネット (インターネット)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-003');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'インターネット', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'インターネット', 'intaanetto', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thường gọi tắt là ネット trong giao tiếp hàng ngày');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mạng Internet', 1), (@sense_id, 'en', 'Internet', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'インターネットでホテルを予約しました。', 'インターネットでホテルをよやくしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã đặt khách sạn qua Internet.'), (@example_id, 'en', 'I booked a hotel on the Internet.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ネット', 'ネット', 'Mạng (gọi tắt của Internet)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'インターネット', 'インターネット', 'intaanetto', 'mạng Internet', 'インターネット', 'インターネット', 'いんたーねっと', 'いんたーねっと', 'intaanetto', 'mạng Internet', 'mang internet', 'Internet', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-004: アプリ (アプリ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-004');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'アプリ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'アプリ', 'apuri', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Viết tắt của アプリケーション (application)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'ứng dụng (trên điện thoại, máy tính)', 1), (@sense_id, 'en', 'app, application', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '日本語を勉強するためのアプリをダウンロードした。', 'にほんごをべんきょうするためのアプリをダウンロードした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã tải một ứng dụng để học tiếng Nhật.'), (@example_id, 'en', 'I downloaded an app for studying Japanese.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'アプリケーション', 'アプリケーション', 'Ứng dụng phần mềm (dạng đầy đủ)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'アプリ', 'アプリ', 'apuri', 'ứng dụng (trên điện thoại, máy tính)', 'アプリ', 'アプリ', 'あぷり', 'あぷり', 'apuri', 'ứng dụng (trên điện thoại, máy tính)', 'ung dung (tren dien thoai, may tinh)', 'app, application', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-005: プログラミング (プログラミング)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-005');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'プログラミング', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'プログラミング', 'puroguramingu', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Hoạt động viết mã lập trình phần mềm');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'lập trình, viết chương trình máy tính', 1), (@sense_id, 'en', 'programming, coding', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '大学でプログラミングの基礎を学んでいます。', 'だいがくでプログラミングのきそをまなんでいます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đang học kiến thức cơ bản về lập trình ở đại học.'), (@example_id, 'en', 'I am learning the basics of programming at university.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'コーディング', 'コーディング', 'Viết mã nguồn (coding)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'プログラミング', 'プログラミング', 'puroguramingu', 'lập trình, viết chương trình máy tính', 'プログラミング', 'プログラミング', 'ぷろぐらみんぐ', 'ぷろぐらみんぐ', 'puroguramingu', 'lập trình, viết chương trình máy tính', 'lap trinh, viet chuong trinh may tinh', 'programming, coding', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-006: ソフトウェア (ソフトウェア)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-006');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ソフトウェア', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ソフトウェア', 'sofutowea', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thường gọi tắt là ソフト');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phần mềm', 1), (@sense_id, 'en', 'software', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '最新のソフトウェアに更新してください。', 'さいしんのソフトウェアにこうしんしてください。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vui lòng cập nhật lên phần mềm mới nhất.'), (@example_id, 'en', 'Please update to the latest software.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ハードウェア', 'ハードウェア', 'Phần cứng (đối nghĩa)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ソフトウェア', 'ソフトウェア', 'sofutowea', 'phần mềm', 'ソフトウェア', 'ソフトウェア', 'そふとうぇあ', 'そふとうぇあ', 'sofutowea', 'phần mềm', 'phan mem', 'software', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-007: ハードウェア (ハードウェア)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-007');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ハードウェア', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ハードウェア', 'haadowea', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thiết bị phần cứng của hệ thống máy tính');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phần cứng', 1), (@sense_id, 'en', 'hardware', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ハードウェアの故障でシステムが停止した。', 'ハードウェアのこしょうでシステムがていしした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Hệ thống đã ngừng hoạt động do lỗi phần cứng.'), (@example_id, 'en', 'The system stopped due to a hardware failure.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ソフトウェア', 'ソフトウェア', 'Phần mềm', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ハードウェア', 'ハードウェア', 'haadowea', 'phần cứng', 'ハードウェア', 'ハードウェア', 'はーどうぇあ', 'はーどうぇあ', 'haadowea', 'phần cứng', 'phan cung', 'hardware', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-008: クラウド (クラウド)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-008');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'クラウド', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'クラウド', 'kuraudo', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Điện toán đám mây, lưu trữ đám mây');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đám mây (lưu trữ, điện toán đám mây)', 1), (@sense_id, 'en', 'cloud (computing, storage)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '大切な写真はクラウドに保存しています。', 'たいせつなしゃしんはクラウドにほぞんしています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi lưu những bức ảnh quan trọng trên đám mây.'), (@example_id, 'en', 'I save important photos in the cloud.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'オンラインストレージ', 'オンラインストレージ', 'Lưu trữ trực tuyến', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'クラウド', 'クラウド', 'kuraudo', 'đám mây (lưu trữ, điện toán đám mây)', 'クラウド', 'クラウド', 'くらうど', 'くらうど', 'kuraudo', 'đám mây (lưu trữ, điện toán đám mây)', 'dam may (luu tru, dien toan dam may)', 'cloud (computing, storage)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-009: サーバー (サーバー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-009');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'サーバー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'サーバー', 'saabaa', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Máy chủ cung cấp dịch vụ mạng hoặc dữ liệu');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'máy chủ (server)', 1), (@sense_id, 'en', 'server', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'アクセスが集中してサーバーがダウンした。', 'アクセスがしゅうちゅうしてサーバーがダウンした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Do lượng truy cập tăng đột biến nên máy chủ bị sập.'), (@example_id, 'en', 'The server went down due to concentrated traffic.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'クライアント', 'クライアント', 'Máy khách / khách hàng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'サーバー', 'サーバー', 'saabaa', 'máy chủ (server)', 'サーバー', 'サーバー', 'さーばー', 'さーばー', 'saabaa', 'máy chủ (server)', 'may chu (server)', 'server', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-010: パスワード (パスワード)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-010');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'パスワード', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'パスワード', 'pasuwaado', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Mật khẩu đăng nhập tài khoản, thiết bị');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mật khẩu', 1), (@sense_id, 'en', 'password', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '安全のためにパスワードを定期的に変更しましょう。', 'あんぜんのためにパスワードをていきてきにへんこうしましょう。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Để đảm bảo an toàn, hãy thay đổi mật khẩu định kỳ.'), (@example_id, 'en', 'Let''s change your password regularly for security.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '暗証番号 (あんしょうばんごう)', 'あんしょうばんごう', 'Mã PIN, mật mã số (ATM)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'パスワード', 'パスワード', 'pasuwaado', 'mật khẩu', 'パスワード', 'パスワード', 'ぱすわーど', 'ぱすわーど', 'pasuwaado', 'mật khẩu', 'mat khau', 'password', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-011: ログイン (ログイン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-011');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ログイン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ログイン', 'roguin', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Đăng nhập vào hệ thống hoặc tài khoản');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đăng nhập', 1), (@sense_id, 'en', 'login, log in', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'メールアドレスとパスワードでログインしてください。', 'メールアドレスとパスワードでログインしてください。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vui lòng đăng nhập bằng địa chỉ email và mật khẩu.'), (@example_id, 'en', 'Please log in with your email address and password.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ログアウト', 'ログアウト', 'Đăng xuất (trái nghĩa)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'ログイン', 'ログイン', 'roguin', 'đăng nhập', 'ログイン', 'ログイン', 'ろぐいん', 'ろぐいん', 'roguin', 'đăng nhập', 'dang nhap', 'login, log in', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-012: アカウント (アカウント)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-012');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'アカウント', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'アカウント', 'akaunto', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Tài khoản người dùng trên mạng hoặc dịch vụ');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tài khoản', 1), (@sense_id, 'en', 'account', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '新しいアカウントを作成するには登録が必要です。', 'あたらしいアカウントをさくせいするにはとうろくがひつようです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Để tạo tài khoản mới cần phải đăng ký.'), (@example_id, 'en', 'Registration is required to create a new account.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ユーザーID', 'ユーザーアイディー', 'Mã định danh người dùng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'アカウント', 'アカウント', 'akaunto', 'tài khoản', 'アカウント', 'アカウント', 'あかうんと', 'あかうんと', 'akaunto', 'tài khoản', 'tai khoan', 'account', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-013: ダウンロード (ダウンロード)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-013');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ダウンロード', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ダウンロード', 'daunroodo', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Tải dữ liệu từ máy chủ về thiết bị cá nhân');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tải xuống (download)', 1), (@sense_id, 'en', 'download', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '添付ファイルをパソコンにダウンロードしました。', 'てんぷファイルをパソコンにダウンロードしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã tải tệp đính kèm xuống máy tính.'), (@example_id, 'en', 'I downloaded the attached file to my PC.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'アップロード', 'アップロード', 'Tải lên (trái nghĩa)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'ダウンロード', 'ダウンロード', 'daunroodo', 'tải xuống (download)', 'ダウンロード', 'ダウンロード', 'だうんろーど', 'だうんろーど', 'daunroodo', 'tải xuống (download)', 'tai xuong (download)', 'download', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-014: アップロード (アップロード)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-014');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'アップロード', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'アップロード', 'appuroodo', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Đăng tải tệp tin hoặc video lên mạng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tải lên, đăng tải (upload)', 1), (@sense_id, 'en', 'upload', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '旅行の写真をSNSにアップロードした。', 'りょこうのしゃしんをエスエヌエスにアップロードした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã đăng tải ảnh du lịch lên mạng xã hội.'), (@example_id, 'en', 'I uploaded travel photos to social media.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '投稿する (とうこうする)', 'とうこうする', 'Đăng bài, gửi bài', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'アップロード', 'アップロード', 'appuroodo', 'tải lên, đăng tải (upload)', 'アップロード', 'アップロード', 'あっぷろーど', 'あっぷろーど', 'appuroodo', 'tải lên, đăng tải (upload)', 'tai len, dang tai (upload)', 'upload', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-015: インストール (インストール)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-015');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'インストール', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'インストール', 'insutooru', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Cài đặt phần mềm hoặc ứng dụng vào thiết bị');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cài đặt (phần mềm, ứng dụng)', 1), (@sense_id, 'en', 'installation, to install', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '辞書アプリをスマホにインストールした。', 'じしょアプリをスマホにインストールした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã cài đặt ứng dụng từ điển vào điện thoại.'), (@example_id, 'en', 'I installed a dictionary app on my smartphone.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'アンインストール', 'アンインストール', 'Gỡ cài đặt', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'インストール', 'インストール', 'insutooru', 'cài đặt (phần mềm, ứng dụng)', 'インストール', 'インストール', 'いんすとーる', 'いんすとーる', 'insutooru', 'cài đặt (phần mềm, ứng dụng)', 'cai dat (phan mem, ung dung)', 'installation, to install', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-016: アップデート (アップデート)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-016');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'アップデート', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'アップデート', 'appudeeto', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Cập nhật phiên bản mới cho phần mềm hoặc hệ điều hành');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cập nhật (update)', 1), (@sense_id, 'en', 'update', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'OSのアップデートには十分ほどかかります。', 'オーエスのアップデートにはじゅっぷんほどかかります。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Việc cập nhật hệ điều hành mất khoảng 10 phút.'), (@example_id, 'en', 'The OS update takes about ten minutes.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '更新 (こうしん)', 'こうしん', 'Làm mới, gia hạn, cập nhật', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'アップデート', 'アップデート', 'appudeeto', 'cập nhật (update)', 'アップデート', 'アップデート', 'あっぷでーと', 'あっぷでーと', 'appudeeto', 'cập nhật (update)', 'cap nhat (update)', 'update', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-017: バックアップ (バックアップ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-017');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'バックアップ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'バックアップ', 'bakkuappu', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Sao lưu dữ liệu phòng trường hợp mất mát hoặc hỗ trợ ai đó');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sao lưu dữ liệu; hỗ trợ phía sau', 1), (@sense_id, 'en', 'backup, backing up', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '重要なデータは毎日自動でバックアップされる。', 'じゅうようなデータはまいにちじどうでバックアップされる。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Dữ liệu quan trọng được tự động sao lưu mỗi ngày.'), (@example_id, 'en', 'Important data is automatically backed up every day.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '復元 (ふくげん)', 'ふくげん', 'Khôi phục dữ liệu', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'バックアップ', 'バックアップ', 'bakkuappu', 'sao lưu dữ liệu; hỗ trợ phía sau', 'バックアップ', 'バックアップ', 'ばっくあっぷ', 'ばっくあっぷ', 'bakkuappu', 'sao lưu dữ liệu; hỗ trợ phía sau', 'sao luu du lieu; ho tro phia sau', 'backup, backing up', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-018: セキュリティ (セキュリティ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-018');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'セキュリティ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'セキュリティ', 'sekyuriti', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'An ninh mạng, bảo mật thông tin hoặc an ninh tòa nhà');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'bảo mật, an ninh', 1), (@sense_id, 'en', 'security', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'このサイトはセキュリティ対策がしっかりしている。', 'このサイトはセキュリティたいさくがしっかりしている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Trang web này có các biện pháp bảo mật rất chắc chắn.'), (@example_id, 'en', 'This site has solid security measures.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '安全性 (あんぜんせい)', 'あんぜんせい', 'Tính an toàn', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'セキュリティ', 'セキュリティ', 'sekyuriti', 'bảo mật, an ninh', 'セキュリティ', 'セキュリティ', 'せきゅりてぃ', 'せきゅりてぃ', 'sekyuriti', 'bảo mật, an ninh', 'bao mat, an ninh', 'security', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-019: プライバシー (プライバシー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-019');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'プライバシー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'プライバシー', 'puraibashii', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Quyền riêng tư cá nhân');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'quyền riêng tư, đời tư', 1), (@sense_id, 'en', 'privacy', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'SNSでは他人のプライバシーを尊重すべきだ。', 'エスエヌエスではたにんのプライバシーをそんちょうすべきだ。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Trên mạng xã hội cần tôn trọng quyền riêng tư của người khác.'), (@example_id, 'en', 'On social media, one should respect others'' privacy.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '個人情報 (こじんじょうほう)', 'こじんじょうほう', 'Thông tin cá nhân', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'プライバシー', 'プライバシー', 'puraibashii', 'quyền riêng tư, đời tư', 'プライバシー', 'プライバシー', 'ぷらいばしー', 'ぷらいばしー', 'puraibashii', 'quyền riêng tư, đời tư', 'quyen rieng tu, doi tu', 'privacy', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-020: ネットワーク (ネットワーク)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-020');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ネットワーク', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ネットワーク', 'nettowaaku', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Mạng lưới máy tính hoặc mạng lưới quan hệ xã hội');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mạng lưới (máy tính, quan hệ)', 1), (@sense_id, 'en', 'network', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ネットワークの接続を確認してください。', 'ネットワークのせつぞくをかくにんしてください。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vui lòng kiểm tra kết nối mạng.'), (@example_id, 'en', 'Please check your network connection.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '回線 (かいせん)', 'かいせん', 'Đường truyền mạng, đường dây', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ネットワーク', 'ネットワーク', 'nettowaaku', 'mạng lưới (máy tính, quan hệ)', 'ネットワーク', 'ネットワーク', 'ねっとわーく', 'ねっとわーく', 'nettowaaku', 'mạng lưới (máy tính, quan hệ)', 'mang luoi (may tinh, quan he)', 'network', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-021: ブラウザ (ブラウザ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-021');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ブラウザ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ブラウザ', 'burauza', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Trình duyệt web như Chrome, Safari, Edge');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'trình duyệt web', 1), (@sense_id, 'en', 'web browser', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ブラウザのキャッシュを削除すると解決する場合があります。', 'ブラウザのキャッシュをさくじょするとかいけつするばあいがあります。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Xóa bộ nhớ đệm của trình duyệt đôi khi sẽ khắc phục được lỗi.'), (@example_id, 'en', 'Clearing the browser cache may resolve the issue.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ウェブブラウザ', 'ウェブブラウザ', 'Trình duyệt web', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ブラウザ', 'ブラウザ', 'burauza', 'trình duyệt web', 'ブラウザ', 'ブラウザ', 'ぶらうざ', 'ぶらうざ', 'burauza', 'trình duyệt web', 'trinh duyet web', 'web browser', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-022: リンク (リンク)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-022');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'リンク', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'リンク', 'rinku', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Siêu liên kết (URL) hoặc sự kết nối liên kết');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đường dẫn, liên kết (link)', 1), (@sense_id, 'en', 'link, hyperlink', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '詳細はこちらのリンクから確認できます。', 'しょうさいはこちらのリンクからかくにんできます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Bạn có thể kiểm tra chi tiết từ đường dẫn này.'), (@example_id, 'en', 'You can check the details from this link.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'URL', 'ユーアールエル', 'Địa chỉ trang web', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'リンク', 'リンク', 'rinku', 'đường dẫn, liên kết (link)', 'リンク', 'リンク', 'りんく', 'りんく', 'rinku', 'đường dẫn, liên kết (link)', 'duong dan, lien ket (link)', 'link, hyperlink', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-023: クリック (クリック)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-023');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'クリック', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'クリック', 'kurikku', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Nhấp chuột máy tính');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nhấp chuột, click chuột', 1), (@sense_id, 'en', 'click (mouse)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'このボタンをクリックして次へ進みます。', 'このボタンをクリックしてつぎへすすみます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nhấp vào nút này để chuyển sang bước tiếp theo.'), (@example_id, 'en', 'Click this button to proceed to the next step.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'タップ', 'タップ', 'Chạm vào màn hình cảm ứng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'クリック', 'クリック', 'kurikku', 'nhấp chuột, click chuột', 'クリック', 'クリック', 'くりっく', 'くりっく', 'kurikku', 'nhấp chuột, click chuột', 'nhap chuot, click chuot', 'click (mouse)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-024: スクロール (スクロール)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-024');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'スクロール', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'スクロール', 'sukurooru', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Cuộn màn hình lên xuống trên điện thoại hoặc máy tính');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cuộn trang, lướt màn hình (scroll)', 1), (@sense_id, 'en', 'scrolling', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '画面を下にスクロールすると説明が読めます。', 'がめんをしたにスクロールするとせつめいがよめます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Cuộn màn hình xuống dưới bạn sẽ đọc được phần giải thích.'), (@example_id, 'en', 'Scroll down the screen to read the explanation.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'スワイプ', 'スワイプ', 'Vuốt màn hình', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'スクロール', 'スクロール', 'sukurooru', 'cuộn trang, lướt màn hình (scroll)', 'スクロール', 'スクロール', 'すくろーる', 'すくろーる', 'sukurooru', 'cuộn trang, lướt màn hình (scroll)', 'cuon trang, luot man hinh (scroll)', 'scrolling', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-025: チャット (チャット)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-025');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'チャット', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'チャット', 'chatto', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Nhắn tin trò chuyện trực tuyến thời gian thực');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nhắn tin, trò chuyện trực tuyến (chat)', 1), (@sense_id, 'en', 'online chat', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'チームとは主にチャットでやり取りしています。', 'チームとはおもにチャットでやりとりしています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi trao đổi với nhóm chủ yếu qua chat.'), (@example_id, 'en', 'I communicate with the team mainly via chat.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'メッセージ', 'メッセージ', 'Tin nhắn, thông điệp', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'チャット', 'チャット', 'chatto', 'nhắn tin, trò chuyện trực tuyến (chat)', 'チャット', 'チャット', 'ちゃっと', 'ちゃっと', 'chatto', 'nhắn tin, trò chuyện trực tuyến (chat)', 'nhan tin, tro chuyen truc tuyen (chat)', 'online chat', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-026: ブログ (ブログ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-026');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ブログ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ブログ', 'burogu', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Trang nhật ký cá nhân hoặc bài viết chia sẻ trên web');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'blog, nhật ký trực tuyến', 1), (@sense_id, 'en', 'blog', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '日本旅行の思い出をブログに書きました。', 'にほんりょこうのおもいでをブログにかきました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã viết kỷ niệm chuyến du lịch Nhật Bản lên blog.'), (@example_id, 'en', 'I wrote about my memories of the Japan trip on my blog.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '記事 (きじ)', 'きじ', 'Bài viết, bài báo', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ブログ', 'ブログ', 'burogu', 'blog, nhật ký trực tuyến', 'ブログ', 'ブログ', 'ぶろぐ', 'ぶろぐ', 'burogu', 'blog, nhật ký trực tuyến', 'blog, nhat ky truc tuyen', 'blog', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-027: 動画 (どうが)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-027');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '動画', 'KANJI', TRUE, 1), (@entry_id, 'どうが', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'どうが', 'douga', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Video nói chung (YouTube, TikTok, bài giảng)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'video, đoạn phim', 1), (@sense_id, 'en', 'video, moving image', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '料理の作り方を動画で確認しました。', 'りょうりのつくりかたをどうがでかくにんしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã xem cách nấu món ăn qua video.'), (@example_id, 'en', 'I checked how to cook the dish in a video.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '映像 (えいぞう)', 'えいぞう', 'Hình ảnh động, thước phim', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '動画', 'どうが', 'douga', 'video, đoạn phim', '動画 どうが', 'どうが', '動画 どうが', 'どうが', 'douga', 'video, đoạn phim', 'video, doan phim', 'video, moving image', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-028: 配信 (はいしん)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-028');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '配信', 'KANJI', TRUE, 1), (@entry_id, 'はいしん', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'はいしん', 'haishin', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Phát sóng trực tuyến (livestream) hoặc phát hành nội dung số');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phát sóng trực tiếp, phân phối nội dung số', 1), (@sense_id, 'en', 'streaming, digital distribution, broadcast', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '今夜八時から生配信を行います。', 'こんやはちじからなまはいしんをおこないます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tối nay lúc 8 giờ sẽ phát sóng trực tiếp.'), (@example_id, 'en', 'We will hold a live stream from 8 p.m. tonight.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ストリーミング', 'ストリーミング', 'Phát trực tuyến', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, '配信', 'はいしん', 'haishin', 'phát sóng trực tiếp, phân phối nội dung số', '配信 はいしん', 'はいしん', '配信 はいしん', 'はいしん', 'haishin', 'phát sóng trực tiếp, phân phối nội dung số', 'phat song truc tiep, phan phoi noi dung so', 'streaming, digital distribution, broadcast', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-029: 検索 (けんさく)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-029');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '検索', 'KANJI', TRUE, 1), (@entry_id, 'けんさく', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'けんさく', 'kensaku', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Tìm kiếm trên từ điển, cơ sở dữ liệu hoặc công cụ tìm kiếm');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tìm kiếm, tra cứu', 1), (@sense_id, 'en', 'search, lookup', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '分からない単語を辞書で検索します。', 'わからないたんごをじしょでけんさくします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi tra cứu từ vựng không biết trong từ điển.'), (@example_id, 'en', 'I search for unknown words in the dictionary.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '調べる (しらべる)', 'しらべる', 'Tìm hiểu, tra cứu', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, '検索', 'けんさく', 'kensaku', 'tìm kiếm, tra cứu', '検索 けんさく', 'けんさく', '検索 けんさく', 'けんさく', 'kensaku', 'tìm kiếm, tra cứu', 'tim kiem, tra cuu', 'search, lookup', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-030: 人工知能 (じんこうちのう)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-030');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '人工知能', 'KANJI', TRUE, 1), (@entry_id, 'じんこうちのう', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'じんこうちのう', 'jinkouchinou', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Tên tiếng Nhật chuẩn của AI');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'trí tuệ nhân tạo (AI)', 1), (@sense_id, 'en', 'artificial intelligence (AI)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '人工知能の技術は急速に進化している。', 'じんこうちのうのぎじゅつはきゅうそくにしんかしている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Công nghệ trí tuệ nhân tạo đang phát triển nhanh chóng.'), (@example_id, 'en', 'Artificial intelligence technology is evolving rapidly.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'AI', 'エーアイ', 'Trí tuệ nhân tạo (viết tắt)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '人工知能', 'じんこうちのう', 'jinkouchinou', 'trí tuệ nhân tạo (AI)', '人工知能 じんこうちのう', 'じんこうちのう', '人工知能 じんこうちのう', 'じんこうちのう', 'jinkouchinou', 'trí tuệ nhân tạo (AI)', 'tri tue nhan tao (ai)', 'artificial intelligence (AI)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-031: ロボット (ロボット)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-031');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ロボット', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ロボット', 'robotto', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Người máy công nghiệp hoặc robot phục vụ');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'người máy, robot', 1), (@sense_id, 'en', 'robot', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '工場では多くのロボットが活躍している。', 'こうじょうではおおくのロボットがかつやくしている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Trong nhà máy có rất nhiều robot đang hoạt động.'), (@example_id, 'en', 'Many robots are active in the factory.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '自動化 (じどうか)', 'じどうか', 'Tự động hóa', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ロボット', 'ロボット', 'robotto', 'người máy, robot', 'ロボット', 'ロボット', 'ろぼっと', 'ろぼっと', 'robotto', 'người máy, robot', 'nguoi may, robot', 'robot', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-032: バッテリー (バッテリー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-032');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'バッテリー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'バッテリー', 'batterii', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Pin sạc của điện thoại, laptop, xe cộ');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'pin, ắc quy', 1), (@sense_id, 'en', 'battery', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'スマホのバッテリーが残り十パーセントになった。', 'スマホのバッテリーがのこりじゅっパーセントになった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Pin điện thoại chỉ còn 10 phần trăm.'), (@example_id, 'en', 'My smartphone battery is down to ten percent.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '電池 (でんち)', 'でんち', 'Pin (pin tiểu, pin khô)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'バッテリー', 'バッテリー', 'batterii', 'pin, ắc quy', 'バッテリー', 'バッテリー', 'ばってりー', 'ばってりー', 'batterii', 'pin, ắc quy', 'pin, ac quy', 'battery', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-033: 充電器 (じゅうでんき)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-033');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '充電器', 'KANJI', TRUE, 1), (@entry_id, 'じゅうでんき', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'じゅうでんき', 'juudenki', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Cục sạc, bộ sạc pin cho thiết bị điện tử');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'bộ sạc, cục sạc', 1), (@sense_id, 'en', 'battery charger', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '旅行にスマホの充電器を持っていくのを忘れた。', 'りょこうにスマホのじゅうでんきをもっていくのをわすれた。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã quên mang theo cục sạc điện thoại khi đi du lịch.'), (@example_id, 'en', 'I forgot to bring my smartphone charger on the trip.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'モバイルバッテリー', 'モバイルバッテリー', 'Sạc dự phòng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '充電器', 'じゅうでんき', 'juudenki', 'bộ sạc, cục sạc', '充電器 じゅうでんき', 'じゅうでんき', '充電器 じゅうでんき', 'じゅうでんき', 'juudenki', 'bộ sạc, cục sạc', 'bo sac, cuc sac', 'battery charger', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-034: イヤホン (イヤホン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-034');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'イヤホン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'イヤホン', 'iyahon', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Tai nghe nhét tai (có dây hoặc không dây)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tai nghe nhét tai', 1), (@sense_id, 'en', 'earphones, earbuds', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '電車の中ではイヤホンで音楽を聴きます。', 'でんしゃのなかではイヤホンでおんがくをききます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Trên tàu điện tôi nghe nhạc bằng tai nghe.'), (@example_id, 'en', 'I listen to music with earphones on the train.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ヘッドホン', 'ヘッドホン', 'Tai nghe chụp đầu', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'イヤホン', 'イヤホン', 'iyahon', 'tai nghe nhét tai', 'イヤホン', 'イヤホン', 'いやほん', 'いやほん', 'iyahon', 'tai nghe nhét tai', 'tai nghe nhet tai', 'earphones, earbuds', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-035: キーボード (キーボード)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-035');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'キーボード', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'キーボード', 'kiiboodo', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Bàn phím máy tính hoặc đàn phím điện tử');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'bàn phím; đàn keyboard', 1), (@sense_id, 'en', 'keyboard', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'このキーボードはとても打ちやすいです。', 'このキーボードはとてもうちやすいです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Bàn phím này gõ rất êm và dễ chịu.'), (@example_id, 'en', 'This keyboard is very easy to type on.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '入力 (にゅうりょく)', 'にゅうりょく', 'Nhập liệu', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'キーボード', 'キーボード', 'kiiboodo', 'bàn phím; đàn keyboard', 'キーボード', 'キーボード', 'きーぼーど', 'きーぼーど', 'kiiboodo', 'bàn phím; đàn keyboard', 'ban phim; dan keyboard', 'keyboard', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-036: タブレット (タブレット)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-036');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'タブレット', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'タブレット', 'taburetto', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Máy tính bảng hoặc viên nén');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'máy tính bảng; viên nén', 1), (@sense_id, 'en', 'tablet (computer), tablet (pill)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '授業ではノートのかわりにタブレットを使います。', 'じゅぎょうではノートのかわりにタブレットをつかいます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Trong giờ học tôi dùng máy tính bảng thay cho vở ghi.'), (@example_id, 'en', 'In class, I use a tablet instead of a notebook.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'パソコン', 'パソコン', 'Máy tính cá nhân', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'タブレット', 'タブレット', 'taburetto', 'máy tính bảng; viên nén', 'タブレット', 'タブレット', 'たぶれっと', 'たぶれっと', 'taburetto', 'máy tính bảng; viên nén', 'may tinh bang; vien nen', 'tablet (computer), tablet (pill)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-037: フォロー (フォロー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-037');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'フォロー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'フォロー', 'foroo', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Theo dõi trên mạng xã hội hoặc hỗ trợ đồng nghiệp kịp thời');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'theo dõi (mạng xã hội); hỗ trợ, bọc lót', 1), (@sense_id, 'en', 'follow (social media), follow-up, support', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '忙しい同僚の仕事をみんなでフォローした。', 'いそがしいどうりょうのしごとをみんなでフォローした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Mọi người cùng hỗ trợ công việc cho đồng nghiệp đang bận.'), (@example_id, 'en', 'Everyone helped cover for our busy colleague''s work.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '支援 (しえん)', 'しえん', 'Hỗ trợ, chi viện', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'フォロー', 'フォロー', 'foroo', 'theo dõi (mạng xã hội); hỗ trợ, bọc lót', 'フォロー', 'フォロー', 'ふぉろー', 'ふぉろー', 'foroo', 'theo dõi (mạng xã hội); hỗ trợ, bọc lót', 'theo doi (mang xa hoi); ho tro, boc lot', 'follow (social media), follow-up, support', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-038: リモートワーク (リモートワーク)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-038');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'リモートワーク', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'リモートワーク', 'rimootowaaku', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Hình thức làm việc từ xa ngoài văn phòng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'làm việc từ xa (remote work)', 1), (@sense_id, 'en', 'remote work', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '今週は週に三日リモートワークをしています。', 'こんしゅうはしゅうにみっかリモートワークをしています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tuần này tôi làm việc từ xa ba ngày một tuần.'), (@example_id, 'en', 'This week I am working remotely three days a week.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '在宅勤務 (ざいたくきんむ)', 'ざいたくきんむ', 'Làm việc tại nhà', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'リモートワーク', 'リモートワーク', 'rimootowaaku', 'làm việc từ xa (remote work)', 'リモートワーク', 'リモートワーク', 'りもーとわーく', 'りもーとわーく', 'rimootowaaku', 'làm việc từ xa (remote work)', 'lam viec tu xa (remote work)', 'remote work', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-039: テレワーク (テレワーク)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-039');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'テレワーク', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'テレワーク', 'terewaaku', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Thuật ngữ phổ biến tại Nhật chỉ làm việc linh hoạt qua CNTT');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'làm việc từ xa (telework)', 1), (@sense_id, 'en', 'telework, telecommuting', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'テレワークの導入で通勤時間が減った。', 'テレワークのどうにゅうでつうきんじかんがへった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nhờ áp dụng làm việc từ xa mà thời gian đi lại đã giảm.'), (@example_id, 'en', 'Commuting time decreased with the introduction of telework.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'リモートワーク', 'リモートワーク', 'Làm việc từ xa', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'テレワーク', 'テレワーク', 'terewaaku', 'làm việc từ xa (telework)', 'テレワーク', 'テレワーク', 'てれわーく', 'てれわーく', 'terewaaku', 'làm việc từ xa (telework)', 'lam viec tu xa (telework)', 'telework, telecommuting', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-040: オンライン会議 (おんらいんかいぎ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-040');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'オンライン会議', 'KANJI', TRUE, 1), (@entry_id, 'おんらいんかいぎ', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'おんらいんかいぎ', 'onrainkaigi', '6', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Cuộc họp trực tuyến qua Zoom, Teams, Google Meet');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cuộc họp trực tuyến', 1), (@sense_id, 'en', 'online meeting', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '午後二時からクライアントとオンライン会議がある。', 'ごごにじからクライアントとオンラインかいぎがある。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Từ 2 giờ chiều có cuộc họp trực tuyến với khách hàng.'), (@example_id, 'en', 'I have an online meeting with the client at 2 p.m.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ウェブ会議', 'ウェブかいぎ', 'Họp qua web', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'オンライン会議', 'おんらいんかいぎ', 'onrainkaigi', 'cuộc họp trực tuyến', 'オンライン会議 おんらいんかいぎ', 'おんらいんかいぎ', 'おんらいん会議 おんらいんかいぎ', 'おんらいんかいぎ', 'onrainkaigi', 'cuộc họp trực tuyến', 'cuoc hop truc tuyen', 'online meeting', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-041: ミーティング (ミーティング)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-041');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ミーティング', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ミーティング', 'miitingu', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Buổi họp nhóm, họp trao đổi công việc');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'buổi họp, cuộc họp (meeting)', 1), (@sense_id, 'en', 'meeting', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '毎朝十分間の短いミーティングを行います。', 'まいあさじゅっぷんかんのみじかいミーティングをおこないます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Mỗi sáng chúng tôi tổ chức một buổi họp ngắn 10 phút.'), (@example_id, 'en', 'We hold a short ten-minute meeting every morning.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '打ち合わせ (うちあわせ)', 'うちあわせ', 'Trao đổi, bàn bạc trước', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'ミーティング', 'ミーティング', 'miitingu', 'buổi họp, cuộc họp (meeting)', 'ミーティング', 'ミーティング', 'みーてぃんぐ', 'みーてぃんぐ', 'miitingu', 'buổi họp, cuộc họp (meeting)', 'buoi hop, cuoc hop (meeting)', 'meeting', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-042: プロジェクト (プロジェクト)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-042');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'プロジェクト', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'プロジェクト', 'purojekuto', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Dự án công việc hoặc nghiên cứu');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'dự án (project)', 1), (@sense_id, 'en', 'project', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '来月から新しいプロジェクトがスタートします。', 'らいげつからあたらしいプロジェクトがスタートします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Từ tháng sau một dự án mới sẽ bắt đầu.'), (@example_id, 'en', 'A new project will start next month.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '企画 (きかく)', 'きかく', 'Kế hoạch, dự án đề xuất', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'プロジェクト', 'プロジェクト', 'purojekuto', 'dự án (project)', 'プロジェクト', 'プロジェクト', 'ぷろじぇくと', 'ぷろじぇくと', 'purojekuto', 'dự án (project)', 'du an (project)', 'project', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-043: プレゼン (プレゼン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-043');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'プレゼン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'プレゼン', 'purezen', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Viết tắt thông dụng của プレゼンテーション');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'bài thuyết trình, buổi trình bày', 1), (@sense_id, 'en', 'presentation', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '明日のプレゼンに向けて資料を準備している。', 'あしたのプレゼンにむけてしりょうをじゅんびしている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đang chuẩn bị tài liệu cho bài thuyết trình ngày mai.'), (@example_id, 'en', 'I am preparing materials for tomorrow''s presentation.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '発表 (はっぴょう)', 'はっぴょう', 'Phát biểu, trình bày', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'プレゼン', 'プレゼン', 'purezen', 'bài thuyết trình, buổi trình bày', 'プレゼン', 'プレゼン', 'ぷれぜん', 'ぷれぜん', 'purezen', 'bài thuyết trình, buổi trình bày', 'bai thuyet trinh, buoi trinh bay', 'presentation', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-044: マーケティング (マーケティング)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-044');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'マーケティング', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'マーケティング', 'maaketingu', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Chiến lược tiếp thị và nghiên cứu thị trường');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tiếp thị, marketing', 1), (@sense_id, 'en', 'marketing', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'SNSを使ったマーケティングが注目されている。', 'エスエヌエスをつかったマーケティングがちゅうもくされている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tiếp thị sử dụng mạng xã hội đang được chú ý.'), (@example_id, 'en', 'Marketing using social media is attracting attention.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '宣伝 (せんでん)', 'せんでん', 'Quảng bá, tuyên truyền', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'マーケティング', 'マーケティング', 'maaketingu', 'tiếp thị, marketing', 'マーケティング', 'マーケティング', 'まーけてぃんぐ', 'まーけてぃんぐ', 'maaketingu', 'tiếp thị, marketing', 'tiep thi, marketing', 'marketing', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-045: マネージャー (マネージャー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-045');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'マネージャー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'マネージャー', 'maneejaa', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Người quản lý nhóm, dự án, cửa hàng hoặc nghệ sĩ/đội thể thao');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'người quản lý (manager)', 1), (@sense_id, 'en', 'manager', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'プロジェクトの進捗をマネージャーに報告した。', 'プロジェクトのしんちょくをマネージャーにほうこくした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã báo cáo tiến độ dự án cho quản lý.'), (@example_id, 'en', 'I reported the project progress to the manager.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '管理者 (かんりしゃ)', 'かんりしゃ', 'Người quản trị, quản lý', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'マネージャー', 'マネージャー', 'maneejaa', 'người quản lý (manager)', 'マネージャー', 'マネージャー', 'まねーじゃー', 'まねーじゃー', 'maneejaa', 'người quản lý (manager)', 'nguoi quan ly (manager)', 'manager', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-046: リーダーシップ (リーダーシップ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-046');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'リーダーシップ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'リーダーシップ', 'riidaashippu', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Năng lực dẫn dắt, lãnh đạo tập thể');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'năng lực lãnh đạo, tố chất thủ lĩnh', 1), (@sense_id, 'en', 'leadership', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '彼女は困難な状況で強いリーダーシップを発揮した。', 'かのじょはこんなんなじょうきょうでつよいリーダーシップをはっきした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Cô ấy đã thể hiện năng lực lãnh đạo mạnh mẽ trong hoàn cảnh khó khăn.'), (@example_id, 'en', 'She demonstrated strong leadership in a difficult situation.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '指導力 (しどうりょく)', 'しどうりょく', 'Năng lực chỉ đạo, dẫn dắt', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'リーダーシップ', 'リーダーシップ', 'riidaashippu', 'năng lực lãnh đạo, tố chất thủ lĩnh', 'リーダーシップ', 'リーダーシップ', 'りーだーしっぷ', 'りーだーしっぷ', 'riidaashippu', 'năng lực lãnh đạo, tố chất thủ lĩnh', 'nang luc lanh dao, to chat thu linh', 'leadership', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-047: フリーランス (フリーランス)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-047');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'フリーランス', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'フリーランス', 'furiiransu', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, adj-na (Danh từ / Tính từ na)', 'Làm việc tự do, không trực thuộc cố định công ty nào');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'ADJECTIVE');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'người làm việc tự do (freelance)', 1), (@sense_id, 'en', 'freelance, freelancer', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'フリーランスのデザイナーとして活動しています。', 'フリーランスのデザイナーとしてかつどうしています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đang hoạt động với tư cách nhà thiết kế tự do.'), (@example_id, 'en', 'I work as a freelance designer.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '自営業 (じえいぎょう)', 'じえいぎょう', 'Tự kinh doanh', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 5, NULL, 'フリーランス', 'フリーランス', 'furiiransu', 'người làm việc tự do (freelance)', 'フリーランス', 'フリーランス', 'ふりーらんす', 'ふりーらんす', 'furiiransu', 'người làm việc tự do (freelance)', 'nguoi lam viec tu do (freelance)', 'freelance, freelancer', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-048: スタートアップ (スタートアップ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-048');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'スタートアップ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'スタートアップ', 'sutaatoappu', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Công ty khởi nghiệp công nghệ/đổi mới sáng tạo');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'công ty khởi nghiệp (startup)', 1), (@sense_id, 'en', 'startup (company)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '卒業後に友人とスタートアップを立ち上げた。', 'そつぎょうごにゆうじんとスタートアップをたちあげた。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Sau khi tốt nghiệp tôi đã cùng bạn thành lập một công ty khởi nghiệp.'), (@example_id, 'en', 'After graduating, I launched a startup with a friend.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '起業 (きぎょう)', 'きぎょう', 'Khởi nghiệp, lập doanh nghiệp', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'スタートアップ', 'スタートアップ', 'sutaatoappu', 'công ty khởi nghiệp (startup)', 'スタートアップ', 'スタートアップ', 'すたーとあっぷ', 'すたーとあっぷ', 'sutaatoappu', 'công ty khởi nghiệp (startup)', 'cong ty khoi nghiep (startup)', 'startup (company)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-049: スキル (スキル)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-049');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'スキル', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'スキル', 'sukiru', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Kỹ năng chuyên môn hoặc kỹ năng mềm');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'kỹ năng, tay nghề', 1), (@sense_id, 'en', 'skill', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '語学スキルを活かせる仕事を探しています。', 'ごがくスキルをいかせるしごとをさがしています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đang tìm công việc có thể phát huy kỹ năng ngoại ngữ.'), (@example_id, 'en', 'I am looking for a job where I can utilize my language skills.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '技能 (ぎのう)', 'ぎのう', 'Kỹ năng, tay nghề', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'スキル', 'スキル', 'sukiru', 'kỹ năng, tay nghề', 'スキル', 'スキル', 'すきる', 'すきる', 'sukiru', 'kỹ năng, tay nghề', 'ky nang, tay nghe', 'skill', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-050: タスク (タスク)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-050');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'タスク', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'タスク', 'tasuku', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Đầu việc, nhiệm vụ cần hoàn thành');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nhiệm vụ, đầu việc (task)', 1), (@sense_id, 'en', 'task', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '今日のタスクを優先順位順に並べました。', 'きょうのタスクをゆうせんじゅんいじゅんにならべました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã sắp xếp các đầu việc hôm nay theo thứ tự ưu tiên.'), (@example_id, 'en', 'I arranged today''s tasks in order of priority.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '作業 (さぎょう)', 'さぎょう', 'Công việc, thao tác', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'タスク', 'タスク', 'tasuku', 'nhiệm vụ, đầu việc (task)', 'タスク', 'タスク', 'たすく', 'たすく', 'tasuku', 'nhiệm vụ, đầu việc (task)', 'nhiem vu, dau viec (task)', 'task', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-051: フィードバック (フィードバック)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-051');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'フィードバック', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'フィードバック', 'fiidobakku', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Ý kiến phản hồi, góp ý đánh giá');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phản hồi, góp ý (feedback)', 1), (@sense_id, 'en', 'feedback', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'お客様からのフィードバックを製品改善に活かす。', 'おきゃくさまからのフィードバックをせいひんかいぜんにいかす。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tận dụng phản hồi từ khách hàng để cải tiến sản phẩm.'), (@example_id, 'en', 'We apply customer feedback to product improvement.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '意見 (いけん)', 'いけん', 'Ý kiến', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'フィードバック', 'フィードバック', 'fiidobakku', 'phản hồi, góp ý (feedback)', 'フィードバック', 'フィードバック', 'ふぃーどばっく', 'ふぃーどばっく', 'fiidobakku', 'phản hồi, góp ý (feedback)', 'phan hoi, gop y (feedback)', 'feedback', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-052: クライアント (クライアント)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-052');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'クライアント', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'クライアント', 'kuraianto', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Khách hàng doanh nghiệp hoặc đối tác thuê dịch vụ');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'khách hàng, đối tác (client)', 1), (@sense_id, 'en', 'client', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'クライアントの要望に合わせてデザインを修正した。', 'クライアントのようぼうにあわせてデザインをしゅうせいした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã chỉnh sửa thiết kế theo yêu cầu của khách hàng.'), (@example_id, 'en', 'I revised the design to match the client''s request.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '顧客 (こきゃく)', 'こきゃく', 'Khách hàng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'クライアント', 'クライアント', 'kuraianto', 'khách hàng, đối tác (client)', 'クライアント', 'クライアント', 'くらいあんと', 'くらいあんと', 'kuraianto', 'khách hàng, đối tác (client)', 'khach hang, doi tac (client)', 'client', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-053: パートナー (パートナー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-053');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'パートナー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'パートナー', 'paatonaa', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Đối tác kinh doanh hoặc bạn đời');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đối tác; bạn đời, người đồng hành', 1), (@sense_id, 'en', 'partner', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '信頼できるビジネスパートナーと協力して事業を進める。', 'しんらいできるビジネスパートナーときょうりょくしてじぎょうをすすめる。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Hợp tác cùng đối tác kinh doanh đáng tin cậy để thúc đẩy dự án.'), (@example_id, 'en', 'We advance the business by cooperating with a reliable business partner.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '相棒 (あいぼう)', 'あいぼう', 'Bạn đồng hành, cộng sự', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'パートナー', 'パートナー', 'paatonaa', 'đối tác; bạn đời, người đồng hành', 'パートナー', 'パートナー', 'ぱーとなー', 'ぱーとなー', 'paatonaa', 'đối tác; bạn đời, người đồng hành', 'doi tac; ban doi, nguoi dong hanh', 'partner', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-054: コスト (コスト)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-054');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'コスト', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'コスト', 'kosuto', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Chi phí sản xuất, vận hành hoặc thời gian bỏ ra');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chi phí, giá thành (cost)', 1), (@sense_id, 'en', 'cost', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '生産コストを削減する方法を検討しています。', 'せいさんコストをさくげんするほうほうをけんとうしています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Chúng tôi đang xem xét phương pháp cắt giảm chi phí sản xuất.'), (@example_id, 'en', 'We are considering ways to reduce production costs.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '費用 (ひよう)', 'ひよう', 'Chi phí, phí tổn', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'コスト', 'コスト', 'kosuto', 'chi phí, giá thành (cost)', 'コスト', 'コスト', 'こすと', 'こすと', 'kosuto', 'chi phí, giá thành (cost)', 'chi phi, gia thanh (cost)', 'cost', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-055: 納期 (のうき)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-055');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '納期', 'KANJI', TRUE, 1), (@entry_id, 'のうき', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'のうき', 'nouki', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thời hạn giao hàng hoặc hạn bàn giao sản phẩm');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thời hạn giao hàng, kỳ hạn nộp', 1), (@sense_id, 'en', 'delivery date, deadline', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '納期に間に合うように作業を進めています。', 'のうきにまにあうようにさぎょうをすすめています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đang tiến hành công việc để kịp hạn bàn giao.'), (@example_id, 'en', 'I am proceeding with the work so as to meet the delivery deadline.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '期限 (きげん)', 'きげん', 'Kỳ hạn, thời hạn', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '納期', 'のうき', 'nouki', 'thời hạn giao hàng, kỳ hạn nộp', '納期 のうき', 'のうき', '納期 のうき', 'のうき', 'nouki', 'thời hạn giao hàng, kỳ hạn nộp', 'thoi han giao hang, ky han nop', 'delivery date, deadline', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-056: 残業 (ざんぎょう)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-056');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '残業', 'KANJI', TRUE, 1), (@entry_id, 'ざんぎょう', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ざんぎょう', 'zangyou', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Làm thêm giờ sau giờ hành chính');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'làm thêm giờ, tăng ca', 1), (@sense_id, 'en', 'overtime work', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '今週は締め切りが近いため毎日残業している。', 'こんしゅうはしめきりがちかいためまいにちざんぎょうしている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tuần này vì gần hạn chót nên ngày nào tôi cũng tăng ca.'), (@example_id, 'en', 'Because the deadline is near this week, I am working overtime every day.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '定時 (ていじ)', 'ていじ', 'Giờ làm việc quy định (tan làm đúng giờ)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, '残業', 'ざんぎょう', 'zangyou', 'làm thêm giờ, tăng ca', '残業 ざんぎょう', 'ざんぎょう', '残業 ざんぎょう', 'ざんぎょう', 'zangyou', 'làm thêm giờ, tăng ca', 'lam them gio, tang ca', 'overtime work', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-057: 有給休暇 (ゆうきゅうきゅうか)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-057');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '有給休暇', 'KANJI', TRUE, 1), (@entry_id, 'ゆうきゅうきゅうか', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ゆうきゅうきゅうか', 'yuukyuukyuuka', '6', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thường gọi tắt là 有給 (ゆうきゅう)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nghỉ phép có lương', 1), (@sense_id, 'en', 'paid leave, paid vacation', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '来週の金曜日に有給休暇を取る予定です。', 'らいしゅうのきんようびにゆうきゅうきゅうかをとるよていです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi dự định xin nghỉ phép có lương vào thứ Sáu tuần sau.'), (@example_id, 'en', 'I plan to take paid leave next Friday.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '休暇 (きゅうか)', 'きゅうか', 'Kỳ nghỉ, ngày nghỉ phép', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '有給休暇', 'ゆうきゅうきゅうか', 'yuukyuukyuuka', 'nghỉ phép có lương', '有給休暇 ゆうきゅうきゅうか', 'ゆうきゅうきゅうか', '有給休暇 ゆうきゅうきゅうか', 'ゆうきゅうきゅうか', 'yuukyuukyuuka', 'nghỉ phép có lương', 'nghi phep co luong', 'paid leave, paid vacation', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-058: シフト (シフト)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-058');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'シフト', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'シフト', 'shifuto', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Ca làm việc (đặc biệt trong làm thêm, cửa hàng, nhà máy)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'ca làm việc; sự chuyển đổi (shift)', 1), (@sense_id, 'en', 'work shift, shift', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '来月のアルバイトのシフトを提出しました。', 'らいげつのアルバイトのシフトをていしゅつしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã nộp lịch đăng ký ca làm thêm cho tháng sau.'), (@example_id, 'en', 'I submitted my part-time work shift schedule for next month.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '交代 (こうたい)', 'こうたい', 'Luân phiên, đổi ca', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'シフト', 'シフト', 'shifuto', 'ca làm việc; sự chuyển đổi (shift)', 'シフト', 'シフト', 'しふと', 'しふと', 'shifuto', 'ca làm việc; sự chuyển đổi (shift)', 'ca lam viec; su chuyen doi (shift)', 'work shift, shift', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-059: マニュアル (マニュアル)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-059');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'マニュアル', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'マニュアル', 'manyuaru', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Sổ tay hướng dẫn quy trình làm việc hoặc sử dụng thiết bị');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sách hướng dẫn, quy trình chuẩn', 1), (@sense_id, 'en', 'manual, handbook', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '新人研修では業務マニュアルをよく読みます。', 'しんじんけんしゅうではぎょうむマニュアルをよくよみます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Trong buổi đào tạo nhân viên mới, chúng tôi đọc kỹ tài liệu hướng dẫn nghiệp vụ.'), (@example_id, 'en', 'During new employee training, we read the work manual carefully.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '説明書 (せつめいしょ)', 'せつめいしょ', 'Tờ hướng dẫn sử dụng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'マニュアル', 'マニュアル', 'manyuaru', 'sách hướng dẫn, quy trình chuẩn', 'マニュアル', 'マニュアル', 'まにゅある', 'まにゅある', 'manyuaru', 'sách hướng dẫn, quy trình chuẩn', 'sach huong dan, quy trinh chuan', 'manual, handbook', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-060: データベース (データベース)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-060');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'データベース', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'データベース', 'deetabeesu', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Hệ thống lưu trữ dữ liệu có cấu trúc');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cơ sở dữ liệu (database)', 1), (@sense_id, 'en', 'database', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '顧客情報をデータベースで一元管理している。', 'こきゃくじょうほうをデータベースでいちげんかんりしている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Chúng tôi quản lý tập trung thông tin khách hàng bằng cơ sở dữ liệu.'), (@example_id, 'en', 'We centrally manage customer information in a database.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'DB', 'ディービー', 'Cơ sở dữ liệu (viết tắt)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'データベース', 'データベース', 'deetabeesu', 'cơ sở dữ liệu (database)', 'データベース', 'データベース', 'でーたべーす', 'でーたべーす', 'deetabeesu', 'cơ sở dữ liệu (database)', 'co so du lieu (database)', 'database', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-061: コンサルタント (コンサルタント)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-061');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'コンサルタント', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'コンサルタント', 'konsarutanto', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Chuyên gia tư vấn chiến lược, CNTT, kinh doanh');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chuyên gia tư vấn (consultant)', 1), (@sense_id, 'en', 'consultant', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '経営の課題を解決するためにコンサルタントに相談した。', 'けいえいのかだいをかいけつするためにコンサルタントにそうだんした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã tham khảo ý kiến chuyên gia tư vấn để giải quyết vấn đề quản trị.'), (@example_id, 'en', 'We consulted a consultant to solve management challenges.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'アドバイザー', 'アドバイザー', 'Cố vấn', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'コンサルタント', 'コンサルタント', 'konsarutanto', 'chuyên gia tư vấn (consultant)', 'コンサルタント', 'コンサルタント', 'こんさるたんと', 'こんさるたんと', 'konsarutanto', 'chuyên gia tư vấn (consultant)', 'chuyen gia tu van (consultant)', 'consultant', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-062: グローバル (グローバル)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-062');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'グローバル', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'グローバル', 'guroobaru', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adj-na (Tính từ đuôi na)', 'Mang tính toàn cầu, quốc tế');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'toàn cầu, mang tính quốc tế', 1), (@sense_id, 'en', 'global', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'グローバルな視点を持ってビジネスを考える。', 'グローバルなしてんをもってビジネスをかんがえる。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Suy nghĩ về kinh doanh với góc nhìn toàn cầu.'), (@example_id, 'en', 'Think about business with a global perspective.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '国際的 (こくさいてき)', 'こくさいてき', 'Mang tính quốc tế', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 4, NULL, 'グローバル', 'グローバル', 'guroobaru', 'toàn cầu, mang tính quốc tế', 'グローバル', 'グローバル', 'ぐろーばる', 'ぐろーばる', 'guroobaru', 'toàn cầu, mang tính quốc tế', 'toan cau, mang tinh quoc te', 'global', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-063: モチベーション (モチベーション)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-063');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'モチベーション', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'モチベーション', 'mochibeeshon', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Động lực thúc đẩy tinh thần học tập và làm việc');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'động lực, tinh thần hứng khởi', 1), (@sense_id, 'en', 'motivation', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '目標を決めると勉強のモチベーションが上がります。', 'もくひょうをきめるとべんきょうのモチベーションがあがります。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Khi đặt ra mục tiêu, động lực học tập sẽ tăng lên.'), (@example_id, 'en', 'Setting a goal increases motivation for studying.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'やる気 (やるき)', 'やるき', 'Ý chí, động lực làm việc', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'モチベーション', 'モチベーション', 'mochibeeshon', 'động lực, tinh thần hứng khởi', 'モチベーション', 'モチベーション', 'もちべーしょん', 'もちべーしょん', 'mochibeeshon', 'động lực, tinh thần hứng khởi', 'dong luc, tinh than hung khoi', 'motivation', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-064: やりがい (やりがい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-064');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'やりがい', 'KANA', TRUE, 1), (@entry_id, 'やり甲斐', 'KANJI', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'やりがい', 'yarigai', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Cảm giác đáng công sức, ý nghĩa trong công việc');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'niềm vui, ý nghĩa đáng làm (trong công việc)', 1), (@sense_id, 'en', 'worth doing, sense of fulfillment', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '人に感謝される仕事はとてもやりがいがあります。', 'ひとにかんしゃされるしごとはとてもやりがいがあります。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Công việc được mọi người cảm ơn rất đáng làm và đầy ý nghĩa.'), (@example_id, 'en', 'A job where people thank you is very rewarding.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '生きがい', 'いきがい', 'Lẽ sống, ý nghĩa cuộc sống', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'やりがい', 'やりがい', 'yarigai', 'niềm vui, ý nghĩa đáng làm (trong công việc)', 'やりがい やり甲斐', 'やりがい', 'やりがい やり甲斐', 'やりがい', 'yarigai', 'niềm vui, ý nghĩa đáng làm (trong công việc)', 'niem vui, y nghia dang lam (trong cong viec)', 'worth doing, sense of fulfillment', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-065: コンビニ (コンビニ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-065');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'コンビニ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'コンビニ', 'konbini', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Viết tắt của コンビニエンスストア');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cửa hàng tiện lợi', 1), (@sense_id, 'en', 'convenience store', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '家の近くのコンビニは二十四時間営業です。', 'いえのちかくのコンビニはにじゅうよじかんえいぎょうです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Cửa hàng tiện lợi gần nhà tôi mở cửa 24 giờ.'), (@example_id, 'en', 'The convenience store near my house is open 24 hours.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'スーパー', 'スーパー', 'Siêu thị', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'コンビニ', 'コンビニ', 'konbini', 'cửa hàng tiện lợi', 'コンビニ', 'コンビニ', 'こんびに', 'こんびに', 'konbini', 'cửa hàng tiện lợi', 'cua hang tien loi', 'convenience store', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-066: カフェ (カフェ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-066');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'カフェ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'カフェ', 'kafe', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Quán cà phê phong cách hiện đại');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'quán cà phê', 1), (@sense_id, 'en', 'cafe, coffee shop', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '休日の午後は静かなカフェで読書をします。', 'きゅうじつのごごはしずかなカフェでどくしょをします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Chiều ngày nghỉ tôi đọc sách ở một quán cà phê yên tĩnh.'), (@example_id, 'en', 'On holiday afternoons I read at a quiet cafe.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '喫茶店 (きっさてん)', 'きっさてん', 'Quán cà phê truyền thống Nhật', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'カフェ', 'カフェ', 'kafe', 'quán cà phê', 'カフェ', 'カフェ', 'かふぇ', 'かふぇ', 'kafe', 'quán cà phê', 'quan ca phe', 'cafe, coffee shop', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-067: レシート (レシート)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-067');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'レシート', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'レシート', 'reshiito', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Biên lai in từ máy tính tiền');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'hóa đơn bán lẻ, biên lai', 1), (@sense_id, 'en', 'receipt', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'レシートはお受け取りになりますか。', 'レシートはおうけとりになりますか。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Quý khách có lấy hóa đơn không ạ?'), (@example_id, 'en', 'Would you like your receipt?');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '領収書 (りょうしゅうしょ)', 'りょうしゅうしょ', 'Hóa đơn chứng từ thanh toán chính thức', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'レシート', 'レシート', 'reshiito', 'hóa đơn bán lẻ, biên lai', 'レシート', 'レシート', 'れしーと', 'れしーと', 'reshiito', 'hóa đơn bán lẻ, biên lai', 'hoa don ban le, bien lai', 'receipt', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-068: キャッシュレス (キャッシュレス)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-068');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'キャッシュレス', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'キャッシュレス', 'kyasshuresu', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, adj-na (Danh từ / Tính từ na)', 'Thanh toán không dùng tiền mặt (thẻ, QR, ví điện tử)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'ADJECTIVE');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'không tiền mặt (thanh toán điện tử)', 1), (@sense_id, 'en', 'cashless', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '最近はキャッシュレス決済が使える店が増えた。', 'さいきんはキャッシュレスけっさいがつかえるみせがふえた。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Gần đây số cửa hàng hỗ trợ thanh toán không tiền mặt đã tăng lên.'), (@example_id, 'en', 'Recently, the number of stores accepting cashless payment has increased.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '電子決済 (でんしけっさい)', 'でんしけっさい', 'Thanh toán điện tử', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 5, NULL, 'キャッシュレス', 'キャッシュレス', 'kyasshuresu', 'không tiền mặt (thanh toán điện tử)', 'キャッシュレス', 'キャッシュレス', 'きゃっしゅれす', 'きゃっしゅれす', 'kyasshuresu', 'không tiền mặt (thanh toán điện tử)', 'khong tien mat (thanh toan dien tu)', 'cashless', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-069: クレジットカード (クレジットカード)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-069');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'クレジットカード', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'クレジットカード', 'kurejittokaado', '6', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thường gọi tắt là クレカ');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thẻ tín dụng', 1), (@sense_id, 'en', 'credit card', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'お支払いはクレジットカードでもよろしいですか。', 'おしはらいはクレジットカードでもよろしいですか。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Thanh toán bằng thẻ tín dụng có được không ạ?'), (@example_id, 'en', 'May I pay by credit card?');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'デビットカード', 'デビットカード', 'Thẻ ghi nợ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'クレジットカード', 'クレジットカード', 'kurejittokaado', 'thẻ tín dụng', 'クレジットカード', 'クレジットカード', 'くれじっとかーど', 'くれじっとかーど', 'kurejittokaado', 'thẻ tín dụng', 'the tin dung', 'credit card', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-070: 電子マネー (でんしまねー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-070');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '電子マネー', 'KANJI', TRUE, 1), (@entry_id, 'でんしまねー', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'でんしまねー', 'denshimanee', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Ví dụ Suica, PASMO, PayPay, Rakuten Edy');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tiền điện tử, ví điện tử', 1), (@sense_id, 'en', 'electronic money, e-money', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '改札を通るとき電子マネーで支払います。', 'かいさつをとおりときでんしマネーでしはらいます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Khi qua cổng soát vé tôi thanh toán bằng tiền điện tử.'), (@example_id, 'en', 'I pay with e-money when passing through the ticket gate.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'キャッシュレス', 'キャッシュレス', 'Không dùng tiền mặt', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '電子マネー', 'でんしまねー', 'denshimanee', 'tiền điện tử, ví điện tử', '電子マネー でんしまねー', 'でんしまねー', '電子まねー でんしまねー', 'でんしまねー', 'denshimanee', 'tiền điện tử, ví điện tử', 'tien dien tu, vi dien tu', 'electronic money, e-money', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-071: バーコード (バーコード)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-071');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'バーコード', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'バーコード', 'baakoodo', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Mã vạch in trên bao bì sản phẩm hoặc ứng dụng thanh toán');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mã vạch (barcode)', 1), (@sense_id, 'en', 'barcode', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '商品のバーコードをスキャンしてください。', 'しょうひんのバーコードをスキャンしてください。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vui lòng quét mã vạch của sản phẩm.'), (@example_id, 'en', 'Please scan the product''s barcode.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'QRコード', 'キューアールコード', 'Mã QR', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'バーコード', 'バーコード', 'baakoodo', 'mã vạch (barcode)', 'バーコード', 'バーコード', 'ばーこーど', 'ばーこーど', 'baakoodo', 'mã vạch (barcode)', 'ma vach (barcode)', 'barcode', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-072: クーポン (クーポン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-072');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'クーポン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'クーポン', 'kuupon', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Phiếu giảm giá giấy hoặc trên ứng dụng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phiếu giảm giá, mã ưu đãi (coupon)', 1), (@sense_id, 'en', 'coupon, discount voucher', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'アプリのクーポンを使って二百円割引になった。', 'アプリのクーポンをつかってにひゃくえんわりびきになった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nhờ dùng mã giảm giá trên ứng dụng nên được giảm 200 yên.'), (@example_id, 'en', 'I got a 200-yen discount using an app coupon.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '割引券 (わりびきけん)', 'わりびきけん', 'Phiếu giảm giá', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'クーポン', 'クーポン', 'kuupon', 'phiếu giảm giá, mã ưu đãi (coupon)', 'クーポン', 'クーポン', 'くーぽん', 'くーぽん', 'kuupon', 'phiếu giảm giá, mã ưu đãi (coupon)', 'phieu giam gia, ma uu dai (coupon)', 'coupon, discount voucher', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-073: エアコン (エアコン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-073');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'エアコン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'エアコン', 'eakon', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Viết tắt của エアーコンディショナー');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'máy điều hòa không khí', 1), (@sense_id, 'en', 'air conditioner', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '部屋が暑いのでエアコンをつけましょう。', 'へやがあついのでエアコンをつけましょう。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Phòng nóng quá nên chúng ta bật điều hòa nhé.'), (@example_id, 'en', 'The room is hot, so let''s turn on the air conditioner.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '冷房 (れいぼう)', 'れいぼう', 'Chế độ làm lạnh', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'エアコン', 'エアコン', 'eakon', 'máy điều hòa không khí', 'エアコン', 'エアコン', 'えあこん', 'えあこん', 'eakon', 'máy điều hòa không khí', 'may dieu hoa khong khi', 'air conditioner', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-074: 洗濯機 (せんたくき)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-074');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '洗濯機', 'KANJI', TRUE, 1), (@entry_id, 'せんたくき', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'せんたくき', 'sentakuki', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Máy giặt quần áo');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'máy giặt', 1), (@sense_id, 'en', 'washing machine', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '朝起きてすぐ洗濯機を回しました。', 'あさおきてすぐせんたくきをまわしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Sáng dậy tôi bật máy giặt ngay.'), (@example_id, 'en', 'I ran the washing machine right after waking up.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '乾燥機 (かんそうき)', 'かんそうき', 'Máy sấy quần áo', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '洗濯機', 'せんたくき', 'sentakuki', 'máy giặt', '洗濯機 せんたくき', 'せんたくき', '洗濯機 せんたくき', 'せんたくき', 'sentakuki', 'máy giặt', 'may giat', 'washing machine', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-075: 電子レンジ (でんしれんじ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-075');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '電子レンジ', 'KANJI', TRUE, 1), (@entry_id, 'でんしれんじ', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'でんしれんじ', 'denshirenji', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thường gọi ngắn là レンジ');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'lò vi sóng', 1), (@sense_id, 'en', 'microwave oven', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'お弁当を電子レンジで二分温めます。', 'おべんとうをでんしレンジでにふんあたためます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi hâm nóng hộp cơm bằng lò vi sóng trong 2 phút.'), (@example_id, 'en', 'I heat up the bento in the microwave for two minutes.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'オーブン', 'オーブン', 'Lò nướng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '電子レンジ', 'でんしれんじ', 'denshirenji', 'lò vi sóng', '電子レンジ でんしれんじ', 'でんしれんじ', '電子れんじ でんしれんじ', 'でんしれんじ', 'denshirenji', 'lò vi sóng', 'lo vi song', 'microwave oven', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-076: 掃除機 (そうじき)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-076');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '掃除機', 'KANJI', TRUE, 1), (@entry_id, 'そうじき', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'そうじき', 'soujiki', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Máy hút bụi (gồm cả robot hút bụi)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'máy hút bụi', 1), (@sense_id, 'en', 'vacuum cleaner', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '週末に部屋中に掃除機をかけます。', 'しゅうまつにへやじゅうにそうじきをかけます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Cuối tuần tôi hút bụi khắp phòng.'), (@example_id, 'en', 'I vacuum the whole room on weekends.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ロボット掃除機', 'ロボットそうじき', 'Robot hút bụi', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '掃除機', 'そうじき', 'soujiki', 'máy hút bụi', '掃除機 そうじき', 'そうじき', '掃除機 そうじき', 'そうじき', 'soujiki', 'máy hút bụi', 'may hut bui', 'vacuum cleaner', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-077: 炊飯器 (すいはんき)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-077');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '炊飯器', 'KANJI', TRUE, 1), (@entry_id, 'すいはんき', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'すいはんき', 'suihanki', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Nồi cơm điện');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nồi cơm điện', 1), (@sense_id, 'en', 'rice cooker', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '炊飯器のタイマーを朝七時にセットした。', 'すいはんきのタイマーをあさしちじにセットした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã hẹn giờ nồi cơm điện vào 7 giờ sáng.'), (@example_id, 'en', 'I set the rice cooker timer for 7 a.m.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'お釜 (おかま)', 'おかま', 'Nồi nấu cơm', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '炊飯器', 'すいはんき', 'suihanki', 'nồi cơm điện', '炊飯器 すいはんき', 'すいはんき', '炊飯器 すいはんき', 'すいはんき', 'suihanki', 'nồi cơm điện', 'noi com dien', 'rice cooker', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-078: ドライヤー (ドライヤー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-078');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ドライヤー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ドライヤー', 'doraiyaa', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Máy sấy tóc');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'máy sấy tóc', 1), (@sense_id, 'en', 'hair dryer', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'お風呂のあと、ドライヤーで髪を乾かします。', 'おふろのあと、ドライヤーでかみをかわかします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Sau khi tắm, tôi sấy khô tóc bằng máy sấy.'), (@example_id, 'en', 'After taking a bath, I dry my hair with a hair dryer.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ヘアドライヤー', 'ヘアドライヤー', 'Máy sấy tóc (tên đầy đủ)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ドライヤー', 'ドライヤー', 'doraiyaa', 'máy sấy tóc', 'ドライヤー', 'ドライヤー', 'どらいやー', 'どらいやー', 'doraiyaa', 'máy sấy tóc', 'may say toc', 'hair dryer', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-079: シャンプー (シャンプー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-079');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'シャンプー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'シャンプー', 'shanpuu', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Dầu gội đầu hoặc hành động gội đầu');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'dầu gội đầu; gội đầu', 1), (@sense_id, 'en', 'shampoo', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ドラッグストアで新しいシャンプーを買いました。', 'ドラッグストアであたらしいシャンプーをかいました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã mua chai dầu gội đầu mới ở cửa hàng thuốc.'), (@example_id, 'en', 'I bought a new shampoo at the drugstore.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'コンディショナー', 'コンディショナー', 'Dầu xả tóc', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'シャンプー', 'シャンプー', 'shanpuu', 'dầu gội đầu; gội đầu', 'シャンプー', 'シャンプー', 'しゃんぷー', 'しゃんぷー', 'shanpuu', 'dầu gội đầu; gội đầu', 'dau goi dau; goi dau', 'shampoo', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-080: スキンケア (スキンケア)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-080');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'スキンケア', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'スキンケア', 'sukinkea', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Quy trình chăm sóc da hàng ngày');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chăm sóc da (skincare)', 1), (@sense_id, 'en', 'skincare', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '乾燥する季節は丁寧なスキンケアが大切です。', 'かんそうするきせつはていねいなスキンケアがたいせつです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vào mùa hanh khô, việc chăm sóc da cẩn thận rất quan trọng.'), (@example_id, 'en', 'Careful skincare is important during dry seasons.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '保湿 (ほしつ)', 'ほしつ', 'Dưỡng ẩm', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'スキンケア', 'スキンケア', 'sukinkea', 'chăm sóc da (skincare)', 'スキンケア', 'スキンケア', 'すきんけあ', 'すきんけあ', 'sukinkea', 'chăm sóc da (skincare)', 'cham soc da (skincare)', 'skincare', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-081: 化粧水 (けしょうすい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-081');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '化粧水', 'KANJI', TRUE, 1), (@entry_id, 'けしょうすい', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'けしょうすい', 'keshousui', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Nước hoa hồng / lotion cấp ẩm cho da');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nước hoa hồng, nước cân bằng da (lotion/toner)', 1), (@sense_id, 'en', 'skin lotion, toner', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '洗顔後すぐに化粧水をつけて保湿します。', 'せんがんごすぐにけしょうすいをつけてほしつします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngay sau khi rửa mặt tôi thoa nước cân bằng để dưỡng ẩm.'), (@example_id, 'en', 'I apply toner immediately after washing my face to moisturize.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '乳液 (にゅうえき)', 'にゅうえき', 'Sữa dưỡng da', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '化粧水', 'けしょうすい', 'keshousui', 'nước hoa hồng, nước cân bằng da (lotion/toner)', '化粧水 けしょうすい', 'けしょうすい', '化粧水 けしょうすい', 'けしょうすい', 'keshousui', 'nước hoa hồng, nước cân bằng da (lotion/toner)', 'nuoc hoa hong, nuoc can bang da (lotion/toner)', 'skin lotion, toner', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-082: 日焼け止め (ひやけどめ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-082');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '日焼け止め', 'KANJI', TRUE, 1), (@entry_id, 'ひやけどめ', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ひやけどめ', 'hiyakedome', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Kem chống nắng bảo vệ da khỏi tia UV');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'kem chống nắng', 1), (@sense_id, 'en', 'sunscreen, sunblock', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '夏は外出する前に必ず日焼け止めを塗ります。', 'なつはがいしゅつするまえにかならずひやけどめをぬります。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vào mùa hè trước khi ra ngoài tôi luôn bôi kem chống nắng.'), (@example_id, 'en', 'In summer, I always apply sunscreen before going out.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '紫外線対策 (しがいせんたいさく)', 'しがいせんたいさく', 'Biện pháp chống tia cực tím', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '日焼け止め', 'ひやけどめ', 'hiyakedome', 'kem chống nắng', '日焼け止め ひやけどめ', 'ひやけどめ', '日焼け止め ひやけどめ', 'ひやけどめ', 'hiyakedome', 'kem chống nắng', 'kem chong nang', 'sunscreen, sunblock', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-083: コスメ (コスメ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-083');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'コスメ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'コスメ', 'kosume', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Mỹ phẩm trang điểm và làm đẹp nói chung');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mỹ phẩm', 1), (@sense_id, 'en', 'cosmetics, makeup products', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '日本のプチプラコスメは品質がとてもいい。', 'にほんのプチプラコスメはひんしつがとてもいい。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Mỹ phẩm bình dân của Nhật có chất lượng rất tốt.'), (@example_id, 'en', 'Japanese affordable cosmetics are very good quality.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '化粧品 (けしょうひん)', 'けしょうひん', 'Mỹ phẩm (từ Hán Nhật)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'コスメ', 'コスメ', 'kosume', 'mỹ phẩm', 'コスメ', 'コスメ', 'こすめ', 'こすめ', 'kosume', 'mỹ phẩm', 'my pham', 'cosmetics, makeup products', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-084: ティッシュ (ティッシュ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-084');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ティッシュ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ティッシュ', 'tisshu', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Khăn giấy khô (dạng hộp hoặc bỏ túi)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'khăn giấy, giấy ăn', 1), (@sense_id, 'en', 'tissue paper, facial tissue', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '駅前でポケットティッシュをもらいました。', 'えきまえでポケットティッシュをもらいました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã nhận được gói khăn giấy bỏ túi ở trước nhà ga.'), (@example_id, 'en', 'I received pocket tissues in front of the station.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ハンカチ', 'ハンカチ', 'Khăn tay', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ティッシュ', 'ティッシュ', 'tisshu', 'khăn giấy, giấy ăn', 'ティッシュ', 'ティッシュ', 'てぃっしゅ', 'てぃっしゅ', 'tisshu', 'khăn giấy, giấy ăn', 'khan giay, giay an', 'tissue paper, facial tissue', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-085: ゴミ箱 (ごみばこ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-085');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ゴミ箱', 'KANJI', TRUE, 1), (@entry_id, 'ごみばこ', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ごみばこ', 'gomibako', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thùng rác vật lý hoặc biểu tượng thùng rác trên máy tính');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thùng rác', 1), (@sense_id, 'en', 'trash can, rubbish bin, recycle bin', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '空き缶は専用のゴミ箱に捨ててください。', 'あきかんはせんようのごみばこにすててください。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vui lòng bỏ lon rỗng vào thùng rác chuyên dụng.'), (@example_id, 'en', 'Please throw empty cans into the designated trash bin.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'くずかご', 'くずかご', 'Sọt rác', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ゴミ箱', 'ごみばこ', 'gomibako', 'thùng rác', 'ゴミ箱 ごみばこ', 'ごみばこ', 'ごみ箱 ごみばこ', 'ごみばこ', 'gomibako', 'thùng rác', 'thung rac', 'trash can, rubbish bin, recycle bin', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-086: 分別 (ぶんべつ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-086');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '分別', 'KANJI', TRUE, 1), (@entry_id, 'ぶんべつ', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ぶんべつ', 'bunbetsu', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Phân loại rác (đọc là ふんべつ khi mang nghĩa sự chín chắn)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phân loại (rác thải), tách loại', 1), (@sense_id, 'en', 'separation, sorting (especially garbage)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '日本ではゴミの分別ルールがとても細かいです。', 'にほんではゴミのぶんべつルールがとてもこまかいです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ở Nhật Bản quy tắc phân loại rác rất chi tiết.'), (@example_id, 'en', 'In Japan, garbage sorting rules are very detailed.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '燃えるゴミ (もえるゴミ)', 'もえるゴミ', 'Rác đốt được', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, '分別', 'ぶんべつ', 'bunbetsu', 'phân loại (rác thải), tách loại', '分別 ぶんべつ', 'ぶんべつ', '分別 ぶんべつ', 'ぶんべつ', 'bunbetsu', 'phân loại (rác thải), tách loại', 'phan loai (rac thai), tach loai', 'separation, sorting (especially garbage)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-087: リサイクル (リサイクル)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-087');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'リサイクル', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'リサイクル', 'risaikuru', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Tái chế tài nguyên từ rác thải');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tái chế', 1), (@sense_id, 'en', 'recycling', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ペットボトルを洗ってからリサイクルに出します。', 'ペットボトルをあらってからリサイクルにだします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi rửa sạch chai nhựa rồi mới đem đi tái chế.'), (@example_id, 'en', 'I rinse plastic bottles before putting them out for recycling.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '再利用 (さいりよう)', 'さいりよう', 'Tái sử dụng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'リサイクル', 'リサイクル', 'risaikuru', 'tái chế', 'リサイクル', 'リサイクル', 'りさいくる', 'りさいくる', 'risaikuru', 'tái chế', 'tai che', 'recycling', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-088: エコバッグ (エコバッグ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-088');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'エコバッグ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'エコバッグ', 'ekobaggu', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Túi vải/túi gấp gọn mang theo khi đi siêu thị');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'túi môi trường, túi đi chợ tái sử dụng', 1), (@sense_id, 'en', 'reusable shopping bag, eco-bag', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '買い物に行くときはいつもエコバッグを持参します。', 'かいものにいくときはいつもエコバッグをじさんします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Khi đi mua sắm tôi luôn mang theo túi vải bảo vệ môi trường.'), (@example_id, 'en', 'I always bring a reusable bag when going shopping.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'マイバッグ', 'マイバッグ', 'Túi cá nhân mang đi mua sắm', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'エコバッグ', 'エコバッグ', 'ekobaggu', 'túi môi trường, túi đi chợ tái sử dụng', 'エコバッグ', 'エコバッグ', 'えこばっぐ', 'えこばっぐ', 'ekobaggu', 'túi môi trường, túi đi chợ tái sử dụng', 'tui moi truong, tui di cho tai su dung', 'reusable shopping bag, eco-bag', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-089: リモコン (リモコン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-089');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'リモコン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'リモコン', 'rimokon', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Viết tắt của リモートコントロール');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'điều khiển từ xa (remote)', 1), (@sense_id, 'en', 'remote control', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'テレビのリモコンがどこに行ったか見つからない。', 'テレビのリモコンがどこにいったかみつかからない。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Không tìm thấy điều khiển TV ở đâu cả.'), (@example_id, 'en', 'I can''t find where the TV remote control went.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '遠隔操作 (えんかくそうさ)', 'えんかくそうさ', 'Điều khiển từ xa', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'リモコン', 'リモコン', 'rimokon', 'điều khiển từ xa (remote)', 'リモコン', 'リモコン', 'りもこん', 'りもこん', 'rimokon', 'điều khiển từ xa (remote)', 'dieu khien tu xa (remote)', 'remote control', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-090: アラーム (アラーム)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-090');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'アラーム', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'アラーム', 'araamu', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Chuông báo thức hoặc chuông cảnh báo');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chuông báo thức, báo động', 1), (@sense_id, 'en', 'alarm', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '毎朝六時半にスマホのアラームが鳴ります。', 'まいあさろくじはんにスマホのアラームがなります。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Mỗi sáng lúc 6 giờ rưỡi chuông báo thức điện thoại lại reo.'), (@example_id, 'en', 'My smartphone alarm rings at 6:30 every morning.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '目覚まし時計 (めざましどけい)', 'めざましどけい', 'Đồng hồ báo thức', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'アラーム', 'アラーム', 'araamu', 'chuông báo thức, báo động', 'アラーム', 'アラーム', 'あらーむ', 'あらーむ', 'araamu', 'chuông báo thức, báo động', 'chuong bao thuc, bao dong', 'alarm', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-091: 付箋 (ふせん)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-091');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '付箋', 'KANJI', TRUE, 1), (@entry_id, 'ふせん', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ふせん', 'fusen', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Giấy nhớ có keo dán dùng đánh dấu trang sách, ghi chú');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'giấy ghi chú dán (sticky note)', 1), (@sense_id, 'en', 'sticky note, Post-it', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '大切なページに赤い付箋を貼りました。', 'たいせつなページにあかいふせんをはりました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã dán giấy nhớ màu đỏ vào trang quan trọng.'), (@example_id, 'en', 'I stuck a red sticky note on an important page.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'メモ', 'メモ', 'Ghi chú', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '付箋', 'ふせん', 'fusen', 'giấy ghi chú dán (sticky note)', '付箋 ふせん', 'ふせん', '付箋 ふせん', 'ふせん', 'fusen', 'giấy ghi chú dán (sticky note)', 'giay ghi chu dan (sticky note)', 'sticky note, Post-it', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-092: 延長コード (えんちょうこーど)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-092');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '延長コード', 'KANJI', TRUE, 1), (@entry_id, 'えんちょうこーど', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'えんちょうこーど', 'enchoukoodo', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Dây nối dài ổ cắm điện');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'dây nối điện, ổ cắm nối dài', 1), (@sense_id, 'en', 'extension cord', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'コンセントが遠いので延長コードを使っています。', 'コンセントがとおいのでえんちょうコードをつかっています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vì ổ cắm xa nên tôi đang dùng dây nối điện.'), (@example_id, 'en', 'Since the outlet is far away, I am using an extension cord.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '電源タップ (でんげんタップ)', 'でんげんタップ', 'Ổ cắm chia điện nhiều lỗ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '延長コード', 'えんちょうこーど', 'enchoukoodo', 'dây nối điện, ổ cắm nối dài', '延長コード えんちょうこーど', 'えんちょうこーど', '延長こーど えんちょうこーど', 'えんちょうこーど', 'enchoukoodo', 'dây nối điện, ổ cắm nối dài', 'day noi dien, o cam noi dai', 'extension cord', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-093: ペットボトル (ペットボトル)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-093');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ペットボトル', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ペットボトル', 'pettobotoru', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Chai nhựa đựng nước giải khát (PET bottle)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chai nhựa (đựng nước)', 1), (@sense_id, 'en', 'PET bottle, plastic bottle', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '自販機でペットボトルのお茶を買いました。', 'じはんきでペットボトルのおちゃをかいました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã mua một chai trà ở máy bán hàng tự động.'), (@example_id, 'en', 'I bought a bottled tea from a vending machine.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'マイボトル', 'マイボトル', 'Bình nước cá nhân', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ペットボトル', 'ペットボトル', 'pettobotoru', 'chai nhựa (đựng nước)', 'ペットボトル', 'ペットボトル', 'ぺっとぼとる', 'ぺっとぼとる', 'pettobotoru', 'chai nhựa (đựng nước)', 'chai nhua (dung nuoc)', 'PET bottle, plastic bottle', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-094: スーパー (スーパー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-094');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'スーパー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'スーパー', 'suupaa', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Viết tắt của スーパーマーケット');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'siêu thị', 1), (@sense_id, 'en', 'supermarket', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '仕事帰りにスーパーで夕飯の材料を買います。', 'しごとがえりにスーパーでゆうはんのざいりょうをかいます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Trên đường đi làm về tôi ghé siêu thị mua nguyên liệu bữa tối.'), (@example_id, 'en', 'I buy dinner ingredients at the supermarket on my way home from work.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'コンビニ', 'コンビニ', 'Cửa hàng tiện lợi', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'スーパー', 'スーパー', 'suupaa', 'siêu thị', 'スーパー', 'スーパー', 'すーぱー', 'すーぱー', 'suupaa', 'siêu thị', 'sieu thi', 'supermarket', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-095: ドラッグストア (ドラッグストア)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-095');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ドラッグストア', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ドラッグストア', 'doraggusutoa', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Cửa hàng bán thuốc, mỹ phẩm và nhu yếu phẩm rất phổ biến ở Nhật');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cửa hàng thuốc và mỹ phẩm', 1), (@sense_id, 'en', 'drugstore, pharmacy', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ドラッグストアで風邪薬とマスクを買った。', 'ドラッグストアでかぜぐすりとマスクをかった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã mua thuốc cảm và khẩu trang ở cửa hàng thuốc.'), (@example_id, 'en', 'I bought cold medicine and masks at the drugstore.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '薬局 (やっきょく)', 'やっきょく', 'Hiệu thuốc (kê đơn)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ドラッグストア', 'ドラッグストア', 'doraggusutoa', 'cửa hàng thuốc và mỹ phẩm', 'ドラッグストア', 'ドラッグストア', 'どらっぐすとあ', 'どらっぐすとあ', 'doraggusutoa', 'cửa hàng thuốc và mỹ phẩm', 'cua hang thuoc va my pham', 'drugstore, pharmacy', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-096: 居心地 (いごこち)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-096');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '居心地', 'KANJI', TRUE, 1), (@entry_id, 'いごこち', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'いごこち', 'igokochi', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thường dùng dạng 居心地がいい / 居心地が悪い');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cảm giác thoải mái khi ở một nơi nào đó', 1), (@sense_id, 'en', 'comfort, coziness (of a place)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'このカフェは静かでとても居心地がいいです。', 'このカフェはしずかでとてもいごこちがいいです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Quán cà phê này yên tĩnh và mang lại cảm giác rất dễ chịu.'), (@example_id, 'en', 'This cafe is quiet and very cozy.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '快適 (かいてき)', 'かいてき', 'Thoải mái, tiện nghi', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '居心地', 'いごこち', 'igokochi', 'cảm giác thoải mái khi ở một nơi nào đó', '居心地 いごこち', 'いごこち', '居心地 いごこち', 'いごこち', 'igokochi', 'cảm giác thoải mái khi ở một nơi nào đó', 'cam giac thoai mai khi o mot noi nao do', 'comfort, coziness (of a place)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-097: お気に入り (おきにいり)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-097');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'お気に入り', 'KANJI', TRUE, 1), (@entry_id, 'おきにいり', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'おきにいり', 'okiniiri', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Vật yêu thích hoặc mục Yêu thích (Favorites/Bookmarks) trên ứng dụng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'điều yêu thích, mục yêu thích (favorite)', 1), (@sense_id, 'en', 'favorite, pet', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'よく見る単語をお気に入りに登録しました。', 'よくみるたんごをおきにいりにとうろくしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã lưu các từ hay xem vào mục yêu thích.'), (@example_id, 'en', 'I added frequently viewed words to my favorites.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'おすすめ', 'おすすめ', 'Gợi ý, đề xuất nên thử', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'お気に入り', 'おきにいり', 'okiniiri', 'điều yêu thích, mục yêu thích (favorite)', 'お気に入り おきにいり', 'おきにいり', 'お気に入り おきにいり', 'おきにいり', 'okiniiri', 'điều yêu thích, mục yêu thích (favorite)', 'dieu yeu thich, muc yeu thich (favorite)', 'favorite, pet', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-098: おすすめ (おすすめ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-098');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'おすすめ', 'KANA', TRUE, 1), (@entry_id, 'お勧め', 'KANJI', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'おすすめ', 'osusume', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Món hoặc lựa chọn được khuyên dùng nhất');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'gợi ý, đề xuất, món nên thử', 1), (@sense_id, 'en', 'recommendation', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '店長のおすすめのメニューを注文しました。', 'てんちょうのおすすめのメニューをちゅうもんしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã gọi món do quản lý cửa hàng gợi ý.'), (@example_id, 'en', 'I ordered the menu item recommended by the manager.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '推薦 (すいせん)', 'すいせん', 'Tiến cử, giới thiệu', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'おすすめ', 'おすすめ', 'osusume', 'gợi ý, đề xuất, món nên thử', 'おすすめ お勧め', 'おすすめ', 'おすすめ お勧め', 'おすすめ', 'osusume', 'gợi ý, đề xuất, món nên thử', 'goi y, de xuat, mon nen thu', 'recommendation', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-099: ラーメン (ラーメン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-099');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ラーメン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ラーメン', 'raamen', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Món mì nước nổi tiếng của Nhật Bản');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mì ramen', 1), (@sense_id, 'en', 'ramen', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '寒い日に熱いラーメンを食べると体が温まります。', 'さむいひにあついラーメンをたべるとからだがあたたまります。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vào ngày lạnh ăn bát mì ramen nóng sẽ giúp ấm người.'), (@example_id, 'en', 'Eating hot ramen on a cold day warms your body.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'うどん', 'うどん', 'Mì udon sợi to', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ラーメン', 'ラーメン', 'raamen', 'mì ramen', 'ラーメン', 'ラーメン', 'らーめん', 'らーめん', 'raamen', 'mì ramen', 'mi ramen', 'ramen', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-100: 寿司 (すし)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-100');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '寿司', 'KANJI', TRUE, 1), (@entry_id, 'すし', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'すし', 'sushi', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Món cơm trộn giấm ăn kèm hải sản truyền thống của Nhật');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sushi', 1), (@sense_id, 'en', 'sushi', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'お祝いの日に家族で回転寿司に行きました。', 'おいわいのひにかぞくでかいてんずしにいきました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vào ngày kỷ niệm cả gia đình tôi đã đi ăn sushi băng chuyền.'), (@example_id, 'en', 'On the celebration day, my family went to a conveyor-belt sushi restaurant.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '刺身 (さしみ)', 'さしみ', 'Gỏi cá sống thái lát', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '寿司', 'すし', 'sushi', 'sushi', '寿司 すし', 'すし', '寿司 すし', 'すし', 'sushi', 'sushi', 'sushi', 'sushi', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-101: 天ぷら (てんぷら)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-101');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '天ぷら', 'KANJI', TRUE, 1), (@entry_id, 'てんぷら', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'てんぷら', 'tenpura', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Hải sản hoặc rau củ tẩm bột chiên giòn kiểu Nhật');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'món chiên giòn tempura', 1), (@sense_id, 'en', 'tempura', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '揚げたてのエビの天ぷらはサクサクしておいしい。', 'あげたてのエビのてんぷらはサクサクしておいしい。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tempura tôm mới chiên giòn rụm rất ngon.'), (@example_id, 'en', 'Freshly fried shrimp tempura is crispy and delicious.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '唐揚げ (からあげ)', 'からあげ', 'Gà chiên giòn kiểu Nhật', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '天ぷら', 'てんぷら', 'tenpura', 'món chiên giòn tempura', '天ぷら てんぷら', 'てんぷら', '天ぷら てんぷら', 'てんぷら', 'tenpura', 'món chiên giòn tempura', 'mon chien gion tempura', 'tempura', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-102: 焼肉 (やきにく)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-102');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '焼肉', 'KANJI', TRUE, 1), (@entry_id, 'やきにく', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'やきにく', 'yakiniku', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thịt nướng tại bàn kiểu Nhật');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thịt nướng (yakiniku)', 1), (@sense_id, 'en', 'yakiniku, grilled meat', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '金曜日の夜は同僚と焼肉を食べに行きます。', 'きんようびのよるはどうりょうとやきにくをたべにいきます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tối thứ Sáu tôi đi ăn thịt nướng cùng đồng nghiệp.'), (@example_id, 'en', 'On Friday night I go eat yakiniku with colleagues.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '焼き鳥 (やきとり)', 'やきとり', 'Gà xiên nướng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '焼肉', 'やきにく', 'yakiniku', 'thịt nướng (yakiniku)', '焼肉 やきにく', 'やきにく', '焼肉 やきにく', 'やきにく', 'yakiniku', 'thịt nướng (yakiniku)', 'thit nuong (yakiniku)', 'yakiniku, grilled meat', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-103: 焼き鳥 (やきとり)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-103');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '焼き鳥', 'KANJI', TRUE, 1), (@entry_id, 'やきとり', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'やきとり', 'yakitori', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Món nhậu đặc trưng tại các quán izakaya');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thịt gà xiên nướng', 1), (@sense_id, 'en', 'yakitori, grilled chicken skewers', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '駅前の屋台で香ばしい焼き鳥を買った。', 'えきまえのやたいでこうばしいやきとりをかった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã mua xiên gà nướng thơm lừng ở quầy hàng trước ga.'), (@example_id, 'en', 'I bought savory yakitori at a stall in front of the station.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '居酒屋 (いざかや)', 'いざかや', 'Quán nhậu bình dân Nhật Bản', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '焼き鳥', 'やきとり', 'yakitori', 'thịt gà xiên nướng', '焼き鳥 やきとり', 'やきとり', '焼き鳥 やきとり', 'やきとり', 'yakitori', 'thịt gà xiên nướng', 'thit ga xien nuong', 'yakitori, grilled chicken skewers', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-104: たこ焼き (たこやき)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-104');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'たこ焼き', 'KANJI', TRUE, 1), (@entry_id, 'たこやき', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'たこやき', 'takoyaki', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Đặc sản đường phố nổi tiếng của vùng Osaka');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'bánh bạch tuộc nướng (takoyaki)', 1), (@sense_id, 'en', 'takoyaki, octopus balls', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '大阪に行ったら本場のたこ焼きを食べたい。', 'おおさかにいったらほんばのたこやきをたべたい。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nếu đến Osaka tôi muốn ăn bánh takoyaki chính gốc.'), (@example_id, 'en', 'If I go to Osaka, I want to eat authentic takoyaki.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'お好み焼き (おこのみやき)', 'おこのみやき', 'Bánh xèo Nhật Bản', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'たこ焼き', 'たこやき', 'takoyaki', 'bánh bạch tuộc nướng (takoyaki)', 'たこ焼き たこやき', 'たこやき', 'たこ焼き たこやき', 'たこやき', 'takoyaki', 'bánh bạch tuộc nướng (takoyaki)', 'banh bach tuoc nuong (takoyaki)', 'takoyaki, octopus balls', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-105: お好み焼き (おこのみやき)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-105');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'お好み焼き', 'KANJI', TRUE, 1), (@entry_id, 'おこのみやき', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'おこのみやき', 'okonomiyaki', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Bánh áp chảo nhân bắp cải, thịt/hải sản và sốt đặc trưng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'bánh xèo Nhật Bản (okonomiyaki)', 1), (@sense_id, 'en', 'okonomiyaki, savory Japanese pancake', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '友達と鉄板を囲んでお好み焼きを作った。', 'ともだちとてっぱんをかこんでおこのみやきをつくった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi cùng bạn bè quây quần bên chảo gang làm bánh okonomiyaki.'), (@example_id, 'en', 'I made okonomiyaki around a griddle with my friends.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'たこ焼き (たこやき)', 'たこやき', 'Bánh bạch tuộc nướng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'お好み焼き', 'おこのみやき', 'okonomiyaki', 'bánh xèo Nhật Bản (okonomiyaki)', 'お好み焼き おこのみやき', 'おこのみやき', 'お好み焼き おこのみやき', 'おこのみやき', 'okonomiyaki', 'bánh xèo Nhật Bản (okonomiyaki)', 'banh xeo nhat ban (okonomiyaki)', 'okonomiyaki, savory Japanese pancake', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-106: おにぎり (おにぎり)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-106');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'おにぎり', 'KANA', TRUE, 1), (@entry_id, 'お握り', 'KANJI', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'おにぎり', 'onigiri', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Cơm nắm bọc rong biển, món ăn nhanh rất phổ biến');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cơm nắm (onigiri)', 1), (@sense_id, 'en', 'rice ball', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ピクニックのために鮭のおにぎりを握りました。', 'ピクニックのためにさけのおにぎりをにぎりました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã nắm cơm nắm nhân cá hồi cho buổi dã ngoại.'), (@example_id, 'en', 'I made salmon rice balls for the picnic.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'おむすび', 'おむすび', 'Cơm nắm (cách gọi khác)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'おにぎり', 'おにぎり', 'onigiri', 'cơm nắm (onigiri)', 'おにぎり お握り', 'おにぎり', 'おにぎり お握り', 'おにぎり', 'onigiri', 'cơm nắm (onigiri)', 'com nam (onigiri)', 'rice ball', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-107: 味噌汁 (みそしる)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-107');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '味噌汁', 'KANJI', TRUE, 1), (@entry_id, 'みそしる', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'みそしる', 'misoshiru', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Món canh truyền thống không thể thiếu trong bữa cơm Nhật');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'canh tương miso', 1), (@sense_id, 'en', 'miso soup', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '朝ご飯に豆腐とわかめの味噌汁を飲みます。', 'あさごはんにとうふとわかめのみそしるをのみます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Bữa sáng tôi ăn canh miso đậu phụ và rong biển.'), (@example_id, 'en', 'I have tofu and wakame miso soup for breakfast.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'お吸い物 (おすいもの)', 'おすいもの', 'Canh trong kiểu Nhật', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '味噌汁', 'みそしる', 'misoshiru', 'canh tương miso', '味噌汁 みそしる', 'みそしる', '味噌汁 みそしる', 'みそしる', 'misoshiru', 'canh tương miso', 'canh tuong miso', 'miso soup', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-108: 居酒屋 (いざかや)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-108');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '居酒屋', 'KANJI', TRUE, 1), (@entry_id, 'いざかや', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'いざかや', 'izakaya', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Quán ăn uống bình dân buổi tối phục vụ đồ uống và món nhắm');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'quán nhậu kiểu Nhật (izakaya)', 1), (@sense_id, 'en', 'izakaya, Japanese-style pub', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '忘年会は会社の近くの居酒屋で開かれます。', 'ぼうねんかいはかいしゃのちかくのいざかやでひらかれます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tiệc tất niên sẽ được tổ chức tại quán izakaya gần công ty.'), (@example_id, 'en', 'The year-end party will be held at an izakaya near the office.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '飲み会 (のみかい)', 'のみかい', 'Buổi tiệc liên hoan, đi nhậu', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '居酒屋', 'いざかや', 'izakaya', 'quán nhậu kiểu Nhật (izakaya)', '居酒屋 いざかや', 'いざかや', '居酒屋 いざかや', 'いざかや', 'izakaya', 'quán nhậu kiểu Nhật (izakaya)', 'quan nhau kieu nhat (izakaya)', 'izakaya, Japanese-style pub', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-109: 食べ放題 (たべほうだい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-109');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '食べ放題', 'KANJI', TRUE, 1), (@entry_id, 'たべほうだい', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'たべほうだい', 'tabehoudai', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Hình thức trả một mức giá cố định và ăn thoải mái');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'ăn thỏa thích, buffet (all-you-can-eat)', 1), (@sense_id, 'en', 'all-you-can-eat', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'この店は二時間制の焼肉食べ放題が人気だ。', 'このみせはにじかんせいのやきにくたべほうだいがにんきだ。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Quán này nổi tiếng với gói thịt nướng ăn thỏa thích trong 2 tiếng.'), (@example_id, 'en', 'This restaurant is popular for its two-hour all-you-can-eat yakiniku.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '飲み放題 (のみほうだい)', 'のみほうだい', 'Uống thỏa thích', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '食べ放題', 'たべほうだい', 'tabehoudai', 'ăn thỏa thích, buffet (all-you-can-eat)', '食べ放題 たべほうだい', 'たべほうだい', '食べ放題 たべほうだい', 'たべほうだい', 'tabehoudai', 'ăn thỏa thích, buffet (all-you-can-eat)', 'an thoa thich, buffet (all-you-can-eat)', 'all-you-can-eat', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-110: 飲み放題 (のみほうだい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-110');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '飲み放題', 'KANJI', TRUE, 1), (@entry_id, 'のみほうだい', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'のみほうだい', 'nomihoudai', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Gói đồ uống không giới hạn theo thời gian');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'uống thỏa thích (all-you-can-drink)', 1), (@sense_id, 'en', 'all-you-can-drink', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '飲み放題付きのコースを予約しました。', 'のみほうだいつきのコースをよやくしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã đặt suất ăn kèm gói đồ uống không giới hạn.'), (@example_id, 'en', 'I booked a course meal with all-you-can-drink.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '食べ放題 (たべほうだい)', 'たべほうだい', 'Ăn thỏa thích', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '飲み放題', 'のみほうだい', 'nomihoudai', 'uống thỏa thích (all-you-can-drink)', '飲み放題 のみほうだい', 'のみほうだい', '飲み放題 のみほうだい', 'のみほうだい', 'nomihoudai', 'uống thỏa thích (all-you-can-drink)', 'uong thoa thich (all-you-can-drink)', 'all-you-can-drink', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-111: テイクアウト (テイクアウト)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-111');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'テイクアウト', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'テイクアウト', 'teikuauto', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Mua đồ ăn thức uống mang về');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mua mang về (takeout)', 1), (@sense_id, 'en', 'takeout, takeaway', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '今日は忙しいので昼ご飯をテイクアウトします。', 'きょうはいそがしいのでひるごはんをテイクアウトします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Hôm nay bận nên tôi mua bữa trưa mang về.'), (@example_id, 'en', 'I''m busy today, so I''ll get lunch for takeout.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '持ち帰り (もちかえり)', 'もちかえり', 'Mang về nhà', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'テイクアウト', 'テイクアウト', 'teikuauto', 'mua mang về (takeout)', 'テイクアウト', 'テイクアウト', 'ていくあうと', 'ていくあうと', 'teikuauto', 'mua mang về (takeout)', 'mua mang ve (takeout)', 'takeout, takeaway', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-112: デリバリー (デリバリー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-112');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'デリバリー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'デリバリー', 'deribarii', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Dịch vụ giao đồ ăn, giao hàng tận nơi');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'giao hàng tận nơi, ship đồ ăn (delivery)', 1), (@sense_id, 'en', 'delivery', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '雨の日は家でデリバリーを頼むことが多い。', 'あめのひはいえでデリバリーをたのむことがおおい。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngày mưa tôi thường gọi giao đồ ăn về nhà.'), (@example_id, 'en', 'On rainy days, I often order food delivery at home.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '出前 (でまえ)', 'でまえ', 'Giao đồ ăn tận nhà (từ truyền thống)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'デリバリー', 'デリバリー', 'deribarii', 'giao hàng tận nơi, ship đồ ăn (delivery)', 'デリバリー', 'デリバリー', 'でりばりー', 'でりばりー', 'deribarii', 'giao hàng tận nơi, ship đồ ăn (delivery)', 'giao hang tan noi, ship do an (delivery)', 'delivery', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-113: トッピング (トッピング)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-113');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'トッピング', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'トッピング', 'toppingu', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Đồ ăn thêm rắc hoặc đặt lên trên món chính (trứng, phô mai, trân châu)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đồ ăn thêm, phần phủ lên trên (topping)', 1), (@sense_id, 'en', 'topping', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'カレーにチーズをトッピングしてもらいました。', 'カレーにチーズをトッピングしてもらいました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã gọi thêm phô mai phủ lên món cà ri.'), (@example_id, 'en', 'I had cheese added as a topping to my curry.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '追加 (ついか)', 'ついか', 'Thêm vào, bổ sung', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'トッピング', 'トッピング', 'toppingu', 'đồ ăn thêm, phần phủ lên trên (topping)', 'トッピング', 'トッピング', 'とっぴんぐ', 'とっぴんぐ', 'toppingu', 'đồ ăn thêm, phần phủ lên trên (topping)', 'do an them, phan phu len tren (topping)', 'topping', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-114: ドレッシング (ドレッシング)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-114');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ドレッシング', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ドレッシング', 'doresshingu', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Nước sốt trộn salad');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nước sốt trộn salad', 1), (@sense_id, 'en', 'salad dressing', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'サラダにごまドレッシングをかけて食べます。', 'サラダにごまドレッシングをかけてたべます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi rưới sốt mè lên salad để ăn.'), (@example_id, 'en', 'I put sesame dressing on my salad.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ソース', 'ソース', 'Nước sốt', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ドレッシング', 'ドレッシング', 'doresshingu', 'nước sốt trộn salad', 'ドレッシング', 'ドレッシング', 'どれっしんぐ', 'どれっしんぐ', 'doresshingu', 'nước sốt trộn salad', 'nuoc sot tron salad', 'salad dressing', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-115: マヨネーズ (マヨネーズ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-115');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'マヨネーズ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'マヨネーズ', 'mayoneezu', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Sốt mayonnaise');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sốt mayonnaise', 1), (@sense_id, 'en', 'mayonnaise', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'お好み焼きにはソースとマヨネーズがよく合う。', 'おこのみやきにはソースとマヨネーズがよくあう。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Bánh okonomiyaki rất hợp với nước sốt và mayonnaise.'), (@example_id, 'en', 'Sauce and mayonnaise go very well with okonomiyaki.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ケチャップ', 'ケチャップ', 'Tương cà chua', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'マヨネーズ', 'マヨネーズ', 'mayoneezu', 'sốt mayonnaise', 'マヨネーズ', 'マヨネーズ', 'まよねーず', 'まよねーず', 'mayoneezu', 'sốt mayonnaise', 'sot mayonnaise', 'mayonnaise', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-116: 抹茶 (まっちゃ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-116');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '抹茶', 'KANJI', TRUE, 1), (@entry_id, 'まっちゃ', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'まっちゃ', 'maccha', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Bột trà xanh nghiền mịn dùng trong trà đạo và làm bánh');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'trà xanh matcha', 1), (@sense_id, 'en', 'matcha (powdered green tea)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '京都で本格的な抹茶のパフェを食べました。', 'きょうとでほんかくてきなまっちゃのパフェをたべました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã ăn món kem parfait vị matcha chính hiệu ở Kyoto.'), (@example_id, 'en', 'I ate an authentic matcha parfait in Kyoto.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '緑茶 (りょくちゃ)', 'りょくちゃ', 'Trà xanh nói chung', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '抹茶', 'まっちゃ', 'maccha', 'trà xanh matcha', '抹茶 まっちゃ', 'まっちゃ', '抹茶 まっちゃ', 'まっちゃ', 'maccha', 'trà xanh matcha', 'tra xanh matcha', 'matcha (powdered green tea)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-117: 緑茶 (りょくちゃ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-117');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '緑茶', 'KANJI', TRUE, 1), (@entry_id, 'りょくちゃ', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'りょくちゃ', 'ryokucha', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Trà xanh Nhật Bản');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'trà xanh, lục trà', 1), (@sense_id, 'en', 'green tea', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '食後に温かい緑茶を飲むとほっとします。', 'しょくごにあたたかいりょくちゃをのむとほっとします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Sau bữa ăn uống một chén trà xanh ấm cảm thấy thật nhẹ nhõm.'), (@example_id, 'en', 'Drinking warm green tea after a meal is relaxing.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '抹茶 (まっちゃ)', 'まっちゃ', 'Bột trà xanh matcha', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '緑茶', 'りょくちゃ', 'ryokucha', 'trà xanh, lục trà', '緑茶 りょくちゃ', 'りょくちゃ', '緑茶 りょくちゃ', 'りょくちゃ', 'ryokucha', 'trà xanh, lục trà', 'tra xanh, luc tra', 'green tea', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-118: エスプレッソ (エスプレッソ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-118');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'エスプレッソ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'エスプレッソ', 'esupuresso', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Cà phê pha máy đậm đặc kiểu Ý');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cà phê espresso', 1), (@sense_id, 'en', 'espresso', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '眠気を覚ますために濃いエスプレッソを飲んだ。', 'ねむけをさますためにこいエスプレッソをのんだ。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi uống một ly espresso đậm để xua tan cơn buồn ngủ.'), (@example_id, 'en', 'I drank a strong espresso to wake myself up.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ラテ', 'ラテ', 'Cà phê sữa latte', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'エスプレッソ', 'エスプレッソ', 'esupuresso', 'cà phê espresso', 'エスプレッソ', 'エスプレッソ', 'えすぷれっそ', 'えすぷれっそ', 'esupuresso', 'cà phê espresso', 'ca phe espresso', 'espresso', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-119: ラテ (ラテ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-119');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ラテ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ラテ', 'rate', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Cà phê sữa hoặc matcha pha sữa (カフェラテ, 抹茶ラテ)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đồ uống pha sữa (latte)', 1), (@sense_id, 'en', 'latte', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ホットのカフェラテをMサイズでお願いします。', 'ホットのカフェラテをエムサイズでおねがいします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Cho tôi một ly cà phê latte nóng cỡ M.'), (@example_id, 'en', 'A medium hot cafe latte, please.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'カフェオレ', 'カフェオレ', 'Cà phê sữa kiểu Pháp', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ラテ', 'ラテ', 'rate', 'đồ uống pha sữa (latte)', 'ラテ', 'ラテ', 'らて', 'らて', 'rate', 'đồ uống pha sữa (latte)', 'do uong pha sua (latte)', 'latte', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-120: スイーツ (スイーツ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-120');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'スイーツ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'スイーツ', 'suiitsu', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Đồ ngọt, bánh kẹo tráng miệng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đồ ngọt, bánh tráng miệng', 1), (@sense_id, 'en', 'sweets, desserts', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'この商店街にはおいしいスイーツの店が多い。', 'このしょうてんがいにはおいしいスイーツのみせがおおい。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Con phố mua sắm này có nhiều cửa hàng đồ ngọt ngon.'), (@example_id, 'en', 'There are many delicious sweets shops in this shopping street.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'デザート', 'デザート', 'Món tráng miệng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'スイーツ', 'スイーツ', 'suiitsu', 'đồ ngọt, bánh tráng miệng', 'スイーツ', 'スイーツ', 'すいーつ', 'すいーつ', 'suiitsu', 'đồ ngọt, bánh tráng miệng', 'do ngot, banh trang mieng', 'sweets, desserts', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-121: アレルギー (アレルギー)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-121');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'アレルギー', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'アレルギー', 'arerugii', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Dị ứng thực phẩm, phấn hoa hoặc thuốc');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'dị ứng', 1), (@sense_id, 'en', 'allergy', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '春になると花粉アレルギーでくしゃみが止まらない。', 'はるになるとかふんアレルギーでくしゃみがとまらない。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Cứ đến mùa xuân tôi lại hắt hơi không ngừng vì dị ứng phấn hoa.'), (@example_id, 'en', 'When spring comes, I can''t stop sneezing due to pollen allergy.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '花粉症 (かふんしょう)', 'かふんしょう', 'Chứng dị ứng phấn hoa', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'アレルギー', 'アレルギー', 'arerugii', 'dị ứng', 'アレルギー', 'アレルギー', 'あれるぎー', 'あれるぎー', 'arerugii', 'dị ứng', 'di ung', 'allergy', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-122: ベジタリアン (ベジタリアン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-122');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ベジタリアン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ベジタリアン', 'bejitarian', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Người ăn chay (thường có thể dùng trứng, sữa)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'người ăn chay', 1), (@sense_id, 'en', 'vegetarian', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ベジタリアン向けのレストランが増えている。', 'ベジタリアンむけのレストランがふえている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Các nhà hàng dành cho người ăn chay đang ngày càng nhiều.'), (@example_id, 'en', 'Restaurants catering to vegetarians are increasing.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '菜食主義者 (さいしょくしゅぎしゃ)', 'さいしょくしゅぎしゃ', 'Người theo chế độ ăn chay', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ベジタリアン', 'ベジタリアン', 'bejitarian', 'người ăn chay', 'ベジタリアン', 'ベジタリアン', 'べじたりあん', 'べじたりあん', 'bejitarian', 'người ăn chay', 'nguoi an chay', 'vegetarian', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-123: リラックス (リラックス)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-123');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'リラックス', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'リラックス', 'rirakkusu', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Thư giãn tinh thần và cơ thể');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thư giãn, thả lỏng', 1), (@sense_id, 'en', 'relaxation, to relax', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'お風呂に入ってゆっくりリラックスしましょう。', 'おふろにはいってゆっくりリラックスしましょう。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Hãy ngâm bồn tắm và thư giãn thật thoải mái nhé.'), (@example_id, 'en', 'Let''s take a bath and relax comfortably.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'くつろぐ', 'くつろぐ', 'Nghỉ ngơi thoải mái', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'リラックス', 'リラックス', 'rirakkusu', 'thư giãn, thả lỏng', 'リラックス', 'リラックス', 'りらっくす', 'りらっくす', 'rirakkusu', 'thư giãn, thả lỏng', 'thu gian, tha long', 'relaxation, to relax', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-124: リフレッシュ (リフレッシュ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-124');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'リフレッシュ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'リフレッシュ', 'rifuresshu', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Làm mới tinh thần, lấy lại năng lượng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sảng khoái tinh thần, nạp lại năng lượng', 1), (@sense_id, 'en', 'refresh, refreshment', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '自然の中で散歩して気分をリフレッシュした。', 'しぜんのなかでさんぽしてきぶんをリフレッシュした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Đi dạo giữa thiên nhiên giúp tinh thần tôi sảng khoái trở lại.'), (@example_id, 'en', 'I refreshed my mood by taking a walk in nature.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '気分転換 (きぶんてんかん)', 'きぶんてんかん', 'Thay đổi không khí, giải khuây', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'リフレッシュ', 'リフレッシュ', 'rifuresshu', 'sảng khoái tinh thần, nạp lại năng lượng', 'リフレッシュ', 'リフレッシュ', 'りふれっしゅ', 'りふれっしゅ', 'rifuresshu', 'sảng khoái tinh thần, nạp lại năng lượng', 'sang khoai tinh than, nap lai nang luong', 'refresh, refreshment', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-125: ダイエット (ダイエット)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-125');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ダイエット', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ダイエット', 'daietto', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Ở Nhật chủ yếu mang nghĩa ăn kiêng hoặc tập luyện để giảm cân');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'ăn kiêng, giảm cân', 1), (@sense_id, 'en', 'diet (weight loss)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '健康のために今週からダイエットを始めました。', 'けんこうのためにこんしゅうからダイエットをはじめました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vì sức khỏe nên từ tuần này tôi đã bắt đầu giảm cân.'), (@example_id, 'en', 'I started a diet this week for my health.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '減量 (げんりょう)', 'げんりょう', 'Giảm cân, giảm trọng lượng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'ダイエット', 'ダイエット', 'daietto', 'ăn kiêng, giảm cân', 'ダイエット', 'ダイエット', 'だいえっと', 'だいえっと', 'daietto', 'ăn kiêng, giảm cân', 'an kieng, giam can', 'diet (weight loss)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-126: ストレッチ (ストレッチ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-126');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ストレッチ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ストレッチ', 'sutorecchi', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Bài tập kéo giãn cơ bắp trước hoặc sau khi vận động');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'giãn cơ, bài tập căng cơ', 1), (@sense_id, 'en', 'stretching', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '寝る前に十分間ストレッチをするとよく眠れます。', 'ねるまえにじゅっぷんかんストレッチをするとよくねむれます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Giãn cơ 10 phút trước khi ngủ sẽ giúp ngủ ngon hơn.'), (@example_id, 'en', 'Stretching for ten minutes before bed helps you sleep well.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '体操 (たいそう)', 'たいそう', 'Thể dục, bài tập thể chất', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'ストレッチ', 'ストレッチ', 'sutorecchi', 'giãn cơ, bài tập căng cơ', 'ストレッチ', 'ストレッチ', 'すとれっち', 'すとれっち', 'sutorecchi', 'giãn cơ, bài tập căng cơ', 'gian co, bai tap cang co', 'stretching', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-127: ヨガ (ヨガ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-127');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ヨガ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ヨガ', 'yoga', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Bộ môn luyện tập thân tâm yoga');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'yoga', 1), (@sense_id, 'en', 'yoga', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '毎週土曜日の朝にヨガ教室へ通っています。', 'まいしゅうどようびのあさにヨガきょうしつへかよっています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Mỗi sáng thứ Bảy tôi đều đi học lớp yoga.'), (@example_id, 'en', 'I attend a yoga class every Saturday morning.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '瞑想 (めいそう)', 'めいそう', 'Thiền định', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ヨガ', 'ヨガ', 'yoga', 'yoga', 'ヨガ', 'ヨガ', 'よが', 'よが', 'yoga', 'yoga', 'yoga', 'yoga', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-128: ジョギング (ジョギング)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-128');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ジョギング', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ジョギング', 'jogingu', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Chạy bộ chậm rèn luyện sức khỏe');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chạy bộ chậm', 1), (@sense_id, 'en', 'jogging', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '毎朝公園の周りを三十分ジョギングします。', 'まいあさこうえんのまわりをさんじゅっぷんジョギングします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Mỗi sáng tôi chạy bộ quanh công viên 30 phút.'), (@example_id, 'en', 'I go jogging around the park for thirty minutes every morning.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ランニング', 'ランニング', 'Chạy bộ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'ジョギング', 'ジョギング', 'jogingu', 'chạy bộ chậm', 'ジョギング', 'ジョギング', 'じょぎんぐ', 'じょぎんぐ', 'jogingu', 'chạy bộ chậm', 'chay bo cham', 'jogging', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-129: ジム (ジム)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-129');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ジム', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ジム', 'jimu', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Phòng tập thể hình, fitness');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phòng tập thể hình (gym)', 1), (@sense_id, 'en', 'gym, fitness club', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '仕事が終わってから駅前のジムに行きます。', 'しごとがおわってからえきまえのジムにいきます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Sau giờ làm tôi đến phòng gym trước nhà ga.'), (@example_id, 'en', 'After work, I go to the gym in front of the station.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '筋トレ (きんとれ)', 'きんとれ', 'Tập cơ bắp, tập tạ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ジム', 'ジム', 'jimu', 'phòng tập thể hình (gym)', 'ジム', 'ジム', 'じむ', 'じむ', 'jimu', 'phòng tập thể hình (gym)', 'phong tap the hinh (gym)', 'gym, fitness club', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-130: サプリメント (サプリメント)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-130');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'サプリメント', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'サプリメント', 'sapurimento', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thường gọi tắt là サプリ');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thực phẩm chức năng, viên bổ sung', 1), (@sense_id, 'en', 'dietary supplement', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '野菜が足りないときはビタミン系のサプリメントを飲む。', 'やさいがたりないときはビタミンけいのサプリメントをのむ。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Khi thiếu rau xanh tôi uống viên bổ sung vitamin.'), (@example_id, 'en', 'When I don''t get enough vegetables, I take vitamin supplements.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '栄養補助食品 (えいようほじょしょくひん)', 'えいようほじょしょくひん', 'Thực phẩm bổ sung dinh dưỡng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'サプリメント', 'サプリメント', 'sapurimento', 'thực phẩm chức năng, viên bổ sung', 'サプリメント', 'サプリメント', 'さぷりめんと', 'さぷりめんと', 'sapurimento', 'thực phẩm chức năng, viên bổ sung', 'thuc pham chuc nang, vien bo sung', 'dietary supplement', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-131: 免疫力 (めんえきりょく)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-131');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '免疫力', 'KANJI', TRUE, 1), (@entry_id, 'めんえきりょく', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'めんえきりょく', 'menekiryoku', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Khả năng đề kháng bệnh tật của cơ thể');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sức đề kháng, khả năng miễn dịch', 1), (@sense_id, 'en', 'immunity, immune strength', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'バランスの良い食事は免疫力を高めます。', 'バランスのよいしょくじはめんえきりょくをたかめます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Chế độ ăn uống cân bằng giúp nâng cao sức đề kháng.'), (@example_id, 'en', 'A well-balanced diet boosts immunity.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '抵抗力 (ていこうりょく)', 'ていこうりょく', 'Sức đề kháng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '免疫力', 'めんえきりょく', 'menekiryoku', 'sức đề kháng, khả năng miễn dịch', '免疫力 めんえきりょく', 'めんえきりょく', '免疫力 めんえきりょく', 'めんえきりょく', 'menekiryoku', 'sức đề kháng, khả năng miễn dịch', 'suc de khang, kha nang mien dich', 'immunity, immune strength', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-132: 睡眠不足 (すいみんぶそく)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-132');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '睡眠不足', 'KANJI', TRUE, 1), (@entry_id, 'すいみんぶそく', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'すいみんぶそく', 'suiminbusoku', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Tình trạng thiếu ngủ kéo dài');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sự thiếu ngủ', 1), (@sense_id, 'en', 'lack of sleep, sleep deprivation', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '睡眠不足が続くと集中力が低下します。', 'すいみんぶそくがつづくとしゅうちゅうりょくがていかします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nếu thiếu ngủ kéo dài thì khả năng tập trung sẽ giảm sút.'), (@example_id, 'en', 'Continued lack of sleep reduces concentration.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '寝不足 (ねぶそく)', 'ねぶそく', 'Thiếu ngủ (khẩu ngữ)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '睡眠不足', 'すいみんぶそく', 'suiminbusoku', 'sự thiếu ngủ', '睡眠不足 すいみんぶそく', 'すいみんぶそく', '睡眠不足 すいみんぶそく', 'すいみんぶそく', 'suiminbusoku', 'sự thiếu ngủ', 'su thieu ngu', 'lack of sleep, sleep deprivation', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-133: メンタルヘルス (メンタルヘルス)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-133');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'メンタルヘルス', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'メンタルヘルス', 'mentaruherusu', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Sức khỏe tinh thần tại nơi làm việc và đời sống');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sức khỏe tinh thần, tâm thần', 1), (@sense_id, 'en', 'mental health', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '社員のメンタルヘルスを大切にする企業が増えている。', 'しゃいんのメンタルヘルスをたいせつにするきぎょうがふえている。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngày càng nhiều doanh nghiệp coi trọng sức khỏe tinh thần của nhân viên.'), (@example_id, 'en', 'More companies are valuing employees'' mental health.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '心の健康 (こころのけんこう)', 'こころのけんこう', 'Sức khỏe tâm hồn', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'メンタルヘルス', 'メンタルヘルス', 'mentaruherusu', 'sức khỏe tinh thần, tâm thần', 'メンタルヘルス', 'メンタルヘルス', 'めんたるへるす', 'めんたるへるす', 'mentaruherusu', 'sức khỏe tinh thần, tâm thần', 'suc khoe tinh than, tam than', 'mental health', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-134: キャンセル (キャンセル)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-134');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'キャンセル', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'キャンセル', 'kyanseru', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Hủy đặt phòng, vé máy bay, cuộc hẹn hoặc đơn hàng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'hủy bỏ (đặt chỗ, đơn hàng, lịch hẹn)', 1), (@sense_id, 'en', 'cancellation, to cancel', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '予定が変わったため、ホテルの予約をキャンセルした。', 'よていがかわったため、ホテルのよやくをキャンセルした。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Do lịch trình thay đổi nên tôi đã hủy đặt phòng khách sạn.'), (@example_id, 'en', 'Because my plans changed, I canceled the hotel reservation.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '取り消し (とりけし)', 'とりけし', 'Sự hủy bỏ, thu hồi', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'キャンセル', 'キャンセル', 'kyanseru', 'hủy bỏ (đặt chỗ, đơn hàng, lịch hẹn)', 'キャンセル', 'キャンセル', 'きゃんせる', 'きゃんせる', 'kyanseru', 'hủy bỏ (đặt chỗ, đơn hàng, lịch hẹn)', 'huy bo (dat cho, don hang, lich hen)', 'cancellation, to cancel', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-135: チェックイン (チェックイン)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-135');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'チェックイン', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'チェックイン', 'chekkuin', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Làm thủ tục nhận phòng khách sạn hoặc làm thủ tục bay');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nhận phòng, làm thủ tục (check-in)', 1), (@sense_id, 'en', 'check-in', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ホテルのチェックインは午後三時からです。', 'ホテルのチェックインはごごさんじからです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Giờ nhận phòng khách sạn là từ 3 giờ chiều.'), (@example_id, 'en', 'Hotel check-in starts at 3 p.m.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'チェックアウト', 'チェックアウト', 'Trả phòng khách sạn', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'チェックイン', 'チェックイン', 'chekkuin', 'nhận phòng, làm thủ tục (check-in)', 'チェックイン', 'チェックイン', 'ちぇっくいん', 'ちぇっくいん', 'chekkuin', 'nhận phòng, làm thủ tục (check-in)', 'nhan phong, lam thu tuc (check-in)', 'check-in', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-136: チェックアウト (チェックアウト)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-136');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'チェックアウト', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'チェックアウト', 'chekkuauto', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Làm thủ tục trả phòng khách sạn');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'trả phòng, làm thủ tục rời đi (check-out)', 1), (@sense_id, 'en', 'check-out', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '明日は朝十時までにチェックアウトしなければなりません。', 'あしたはあさじゅうじまでにチェックアウトしなければなりません。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngày mai chúng tôi phải trả phòng trước 10 giờ sáng.'), (@example_id, 'en', 'We have to check out by 10 a.m. tomorrow.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'チェックイン', 'チェックイン', 'Nhận phòng khách sạn', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'チェックアウト', 'チェックアウト', 'chekkuauto', 'trả phòng, làm thủ tục rời đi (check-out)', 'チェックアウト', 'チェックアウト', 'ちぇっくあうと', 'ちぇっくあうと', 'chekkuauto', 'trả phòng, làm thủ tục rời đi (check-out)', 'tra phong, lam thu tuc roi di (check-out)', 'check-out', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-137: フライト (フライト)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-137');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'フライト', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'フライト', 'furaito', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Chuyến bay hàng không');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chuyến bay', 1), (@sense_id, 'en', 'flight', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '東京からハノイまでのフライトは約五時間です。', 'とうきょうからハノイまでのフライトはやくごじかんです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Chuyến bay từ Tokyo đến Hà Nội mất khoảng 5 tiếng.'), (@example_id, 'en', 'The flight from Tokyo to Hanoi is about five hours.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '航空便 (こうくうびん)', 'こうくうびん', 'Đường hàng không, chuyến bay', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'フライト', 'フライト', 'furaito', 'chuyến bay', 'フライト', 'フライト', 'ふらいと', 'ふらいと', 'furaito', 'chuyến bay', 'chuyen bay', 'flight', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-138: 搭乗券 (とうじょうけん)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-138');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '搭乗券', 'KANJI', TRUE, 1), (@entry_id, 'とうじょうけん', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'とうじょうけん', 'toujouken', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thẻ lên máy bay (boarding pass)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thẻ lên máy bay', 1), (@sense_id, 'en', 'boarding pass', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '搭乗口で係員に搭乗券とパスポートを見せた。', 'とうじょうぐちでかかりいんにとうじょうけんとパスポートをみせた。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã xuất trình thẻ lên máy bay và hộ chiếu cho nhân viên ở cửa ra máy bay.'), (@example_id, 'en', 'I showed my boarding pass and passport to the staff at the boarding gate.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '航空券 (こうくうけん)', 'こうくうけん', 'Vé máy bay', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '搭乗券', 'とうじょうけん', 'toujouken', 'thẻ lên máy bay', '搭乗券 とうじょうけん', 'とうじょうけん', '搭乗券 とうじょうけん', 'とうじょうけん', 'toujouken', 'thẻ lên máy bay', 'the len may bay', 'boarding pass', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-139: 免税店 (めんぜいてん)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-139');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '免税店', 'KANJI', TRUE, 1), (@entry_id, 'めんぜいてん', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'めんぜいてん', 'menzeiten', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Cửa hàng miễn thuế tại sân bay hoặc trung tâm thương mại');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'cửa hàng miễn thuế', 1), (@sense_id, 'en', 'duty-free shop', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '空港の免税店でお土産のチョコレートを買った。', 'くうこうのめんぜいてんでおみやげのチョコレートをかった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã mua sô-cô-la làm quà ở cửa hàng miễn thuế sân bay.'), (@example_id, 'en', 'I bought souvenir chocolate at the airport duty-free shop.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'お土産 (おみやげ)', 'おみやげ', 'Quà lưu niệm', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '免税店', 'めんぜいてん', 'menzeiten', 'cửa hàng miễn thuế', '免税店 めんぜいてん', 'めんぜいてん', '免税店 めんぜいてん', 'めんぜいてん', 'menzeiten', 'cửa hàng miễn thuế', 'cua hang mien thue', 'duty-free shop', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-140: カーナビ (カーナビ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-140');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'カーナビ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'カーナビ', 'kaanabi', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Viết tắt của カーナビゲーション (hệ thống dẫn đường GPS trên ô tô)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thiết bị dẫn đường trên ô tô (GPS)', 1), (@sense_id, 'en', 'car navigation system', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'カーナビの案内どおりに走れば迷いません。', 'カーナビのあんないどおりにはしればまよいません。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nếu lái theo chỉ dẫn của thiết bị dẫn đường ô tô thì sẽ không bị lạc.'), (@example_id, 'en', 'If you drive according to the car navigation system, you won''t get lost.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ナビ', 'ナビ', 'Hệ thống dẫn đường (gọi tắt)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'カーナビ', 'カーナビ', 'kaanabi', 'thiết bị dẫn đường trên ô tô (GPS)', 'カーナビ', 'カーナビ', 'かーなび', 'かーなび', 'kaanabi', 'thiết bị dẫn đường trên ô tô (GPS)', 'thiet bi dan duong tren o to (gps)', 'car navigation system', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-141: 終電 (しゅうでん)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-141');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '終電', 'KANJI', TRUE, 1), (@entry_id, 'しゅうでん', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'しゅうでん', 'shuuden', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Chuyến tàu cuối cùng trong ngày');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chuyến tàu cuối cùng trong ngày', 1), (@sense_id, 'en', 'last train (of the day)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '終電に乗り遅れないように急いで駅へ向かった。', 'しゅうでんにのりおくれないようにいそいでえきへむかった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi vội vã chạy ra ga để không bị lỡ chuyến tàu cuối.'), (@example_id, 'en', 'I hurried to the station so as not to miss the last train.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '始発 (しはつ)', 'しはつ', 'Chuyến tàu đầu tiên trong ngày', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '終電', 'しゅうでん', 'shuuden', 'chuyến tàu cuối cùng trong ngày', '終電 しゅうでん', 'しゅうでん', '終電 しゅうでん', 'しゅうでん', 'shuuden', 'chuyến tàu cuối cùng trong ngày', 'chuyen tau cuoi cung trong ngay', 'last train (of the day)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-142: バイク (バイク)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-142');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'バイク', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'バイク', 'baiku', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Trong tiếng Nhật dùng để chỉ xe máy/mô tô (khác với bicycle)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'xe máy, mô tô', 1), (@sense_id, 'en', 'motorcycle, motorbike', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ベトナムではバイクで通勤する人が多いです。', 'ベトナムではバイクでつうきんするひとがおおいです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ở Việt Nam có nhiều người đi làm bằng xe máy.'), (@example_id, 'en', 'In Vietnam, many people commute by motorbike.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'オートバイ', 'オートバイ', 'Xe mô tô', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'バイク', 'バイク', 'baiku', 'xe máy, mô tô', 'バイク', 'バイク', 'ばいく', 'ばいく', 'baiku', 'xe máy, mô tô', 'xe may, mo to', 'motorcycle, motorbike', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-143: ヘルメット (ヘルメット)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-143');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ヘルメット', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ヘルメット', 'herumetto', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Mũ bảo hiểm khi đi xe hoặc làm công trường');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mũ bảo hiểm, nón bảo hộ', 1), (@sense_id, 'en', 'helmet', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'バイクに乗るときは必ずヘルメットをかぶりましょう。', 'バイクにのるときはかならずヘルメットをかぶりましょう。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Khi đi xe máy nhất định phải đội mũ bảo hiểm.'), (@example_id, 'en', 'Always wear a helmet when riding a motorcycle.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '帽子 (ぼうし)', 'ぼうし', 'Mũ, nón nói chung', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ヘルメット', 'ヘルメット', 'herumetto', 'mũ bảo hiểm, nón bảo hộ', 'ヘルメット', 'ヘルメット', 'へるめっと', 'へるめっと', 'herumetto', 'mũ bảo hiểm, nón bảo hộ', 'mu bao hiem, non bao ho', 'helmet', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-144: シートベルト (シートベルト)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-144');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'シートベルト', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'シートベルト', 'shiitoberuto', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Dây đai an toàn trên ô tô hoặc máy bay');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'dây an toàn (trên xe, máy bay)', 1), (@sense_id, 'en', 'seat belt', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '車に乗ったら後部座席でもシートベルトを締めてください。', 'くるまにのったらこうぶざせきでもシートベルトをしめてください。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Khi lên ô tô hãy thắt dây an toàn ngay cả ở hàng ghế sau.'), (@example_id, 'en', 'Please fasten your seat belt in the car, even in the back seat.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '安全ベルト', 'あんぜんベルト', 'Dây đai an toàn', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'シートベルト', 'シートベルト', 'shiitoberuto', 'dây an toàn (trên xe, máy bay)', 'シートベルト', 'シートベルト', 'しーとべると', 'しーとべると', 'shiitoberuto', 'dây an toàn (trên xe, máy bay)', 'day an toan (tren xe, may bay)', 'seat belt', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-145: 横断歩道 (おうだんほどう)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-145');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '横断歩道', 'KANJI', TRUE, 1), (@entry_id, 'おうだんほどう', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'おうだんほどう', 'oudanhodou', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Vạch kẻ đường dành cho người đi bộ sang đường');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'vạch sang đường cho người đi bộ', 1), (@sense_id, 'en', 'pedestrian crossing, crosswalk', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '信号が青になってから横断歩道を渡りましょう。', 'しんごうがあおになってからおうだんほどうをわたりましょう。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Hãy qua đường ở vạch sang đường sau khi đèn chuyển xanh.'), (@example_id, 'en', 'Let''s cross the crosswalk after the traffic light turns green.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '歩道橋 (ほどうきょう)', 'ほどうきょう', 'Cầu vượt bộ hành', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '横断歩道', 'おうだんほどう', 'oudanhodou', 'vạch sang đường cho người đi bộ', '横断歩道 おうだんほどう', 'おうだんほどう', '横断歩道 おうだんほどう', 'おうだんほどう', 'oudanhodou', 'vạch sang đường cho người đi bộ', 'vach sang duong cho nguoi di bo', 'pedestrian crossing, crosswalk', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-146: 商店街 (しょうてんがい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-146');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '商店街', 'KANJI', TRUE, 1), (@entry_id, 'しょうてんがい', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'しょうてんがい', 'shoutengai', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Con phố mua sắm sầm uất có nhiều cửa hàng san sát');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phố thương mại, khu phố mua sắm', 1), (@sense_id, 'en', 'shopping street, shopping district', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '昔ながらの商店街を歩くのが好きです。', 'むかしながらのしょうてんがいをあるくのがすきです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi thích đi dạo ở những khu phố mua sắm mang nét xưa cũ.'), (@example_id, 'en', 'I like walking through traditional shopping streets.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '市場 (いちば)', 'いちば', 'Chợ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '商店街', 'しょうてんがい', 'shoutengai', 'phố thương mại, khu phố mua sắm', '商店街 しょうてんがい', 'しょうてんがい', '商店街 しょうてんがい', 'しょうてんがい', 'shoutengai', 'phố thương mại, khu phố mua sắm', 'pho thuong mai, khu pho mua sam', 'shopping street, shopping district', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-147: お寺 (おてら)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-147');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'お寺', 'KANJI', TRUE, 1), (@entry_id, 'おてら', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'おてら', 'otera', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Chùa Phật giáo (khác với 神社 là đền Thần đạo)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'ngôi chùa (Phật giáo)', 1), (@sense_id, 'en', 'Buddhist temple', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '京都には歴史のあるお寺がたくさんあります。', 'きょうとにはれきしのあるおてらがたくさんあります。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ở Kyoto có rất nhiều ngôi chùa mang đậm dấu ấn lịch sử.'), (@example_id, 'en', 'There are many historic Buddhist temples in Kyoto.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '寺院 (じいん)', 'じいん', 'Chùa chiền (từ trang trọng)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'お寺', 'おてら', 'otera', 'ngôi chùa (Phật giáo)', 'お寺 おてら', 'おてら', 'お寺 おてら', 'おてら', 'otera', 'ngôi chùa (Phật giáo)', 'ngoi chua (phat giao)', 'Buddhist temple', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-148: イルミネーション (イルミネーション)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-148');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'イルミネーション', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'イルミネーション', 'irumineeshon', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Hệ thống đèn LED trang trí rực rỡ vào mùa đông hoặc lễ hội');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đèn trang trí nghệ thuật, ánh sáng lễ hội', 1), (@sense_id, 'en', 'illumination, decorative holiday lighting', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '冬になると街のイルミネーションがとてもきれいです。', 'ふゆになるとまちのイルミネーションがとてもきれいです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Khi mùa đông đến, đèn trang trí trên phố rất đẹp.'), (@example_id, 'en', 'When winter comes, the city''s holiday lights are very beautiful.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ライトアップ', 'ライトアップ', 'Chiếu sáng công trình ban đêm', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'イルミネーション', 'イルミネーション', 'irumineeshon', 'đèn trang trí nghệ thuật, ánh sáng lễ hội', 'イルミネーション', 'イルミネーション', 'いるみねーしょん', 'いるみねーしょん', 'irumineeshon', 'đèn trang trí nghệ thuật, ánh sáng lễ hội', 'den trang tri nghe thuat, anh sang le hoi', 'illumination, decorative holiday lighting', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-149: 観光地 (かんこうち)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-149');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '観光地', 'KANJI', TRUE, 1), (@entry_id, 'かんこうち', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'かんこうち', 'kankouchi', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Địa điểm thu hút khách du lịch');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'địa điểm du lịch, danh lam thắng cảnh', 1), (@sense_id, 'en', 'tourist spot, sightseeing destination', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '週末は有名な観光地がとても混雑します。', 'しゅうまつはゆうめいなかんこうちがとてもこんざつします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Cuối tuần các địa điểm du lịch nổi tiếng rất đông đúc.'), (@example_id, 'en', 'Famous tourist spots get very crowded on weekends.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '名所 (めいしょ)', 'めいしょ', 'Danh thắng nổi tiếng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '観光地', 'かんこうち', 'kankouchi', 'địa điểm du lịch, danh lam thắng cảnh', '観光地 かんこうち', 'かんこうち', '観光地 かんこうち', 'かんこうち', 'kankouchi', 'địa điểm du lịch, danh lam thắng cảnh', 'dia diem du lich, danh lam thang canh', 'tourist spot, sightseeing destination', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-150: 世界遺産 (せかいいさん)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-150');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '世界遺産', 'KANJI', TRUE, 1), (@entry_id, 'せかいいさん', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'せかいいさん', 'sekaiisan', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Di sản văn hóa hoặc thiên nhiên được UNESCO công nhận');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'di sản thế giới', 1), (@sense_id, 'en', 'World Heritage site', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '富士山は二〇一三年に世界遺産に登録されました。', 'ふじさんはにせんじゅうさんねんにせかいいさんにとうろくされました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Núi Phú Sĩ được công nhận là Di sản Thế giới vào năm 2013.'), (@example_id, 'en', 'Mount Fuji was registered as a World Heritage site in 2013.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '文化財 (ぶんかざい)', 'ぶんかざい', 'Di sản văn hóa', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '世界遺産', 'せかいいさん', 'sekaiisan', 'di sản thế giới', '世界遺産 せかいいさん', 'せかいいさん', '世界遺産 せかいいさん', 'せかいいさん', 'sekaiisan', 'di sản thế giới', 'di san the gioi', 'World Heritage site', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-151: アニメ (アニメ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-151');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'アニメ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'アニメ', 'anime', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Phim hoạt hình (đặc biệt là hoạt hình Nhật Bản)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'phim hoạt hình (anime)', 1), (@sense_id, 'en', 'anime, animation', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '日本のアニメがきっかけで日本語を勉強し始めた。', 'にほんのアニメがきっかけでにほんごをべんきょうしはじめた。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nhờ xem anime Nhật Bản mà tôi đã bắt đầu học tiếng Nhật.'), (@example_id, 'en', 'Japanese anime inspired me to start studying Japanese.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '漫画 (まんが)', 'まんが', 'Truyện tranh Nhật Bản', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'アニメ', 'アニメ', 'anime', 'phim hoạt hình (anime)', 'アニメ', 'アニメ', 'あにめ', 'あにめ', 'anime', 'phim hoạt hình (anime)', 'phim hoat hinh (anime)', 'anime, animation', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-152: ボランティア (ボランティア)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-152');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ボランティア', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ボランティア', 'borantia', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Hoạt động tình nguyện hoặc tình nguyện viên');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tình nguyện, tình nguyện viên', 1), (@sense_id, 'en', 'volunteer, volunteering', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '休日に地域の清掃ボランティアに参加しました。', 'きゅうじつにちいきのせいそうボランティアにさんかしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngày nghỉ tôi đã tham gia hoạt động tình nguyện dọn vệ sinh khu phố.'), (@example_id, 'en', 'I participated in local cleanup volunteering on my day off.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '社会貢献 (しゃかいこうけん)', 'しゃかいこうけん', 'Đóng góp cho xã hội', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'ボランティア', 'ボランティア', 'borantia', 'tình nguyện, tình nguyện viên', 'ボランティア', 'ボランティア', 'ぼらんてぃあ', 'ぼらんてぃあ', 'borantia', 'tình nguyện, tình nguyện viên', 'tinh nguyen, tinh nguyen vien', 'volunteer, volunteering', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-153: トレンド (トレンド)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-153');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'トレンド', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'トレンド', 'torendo', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Xu hướng thịnh hành trên mạng xã hội, thời trang, thị trường');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'xu hướng, trào lưu (trend)', 1), (@sense_id, 'en', 'trend', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '今年のファッションのトレンドをチェックする。', 'ことしのファッションのトレンドをチェックする。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Kiểm tra xu hướng thời trang năm nay.'), (@example_id, 'en', 'Check out this year''s fashion trends.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '流行 (りゅうこう)', 'りゅうこう', 'Sự thịnh hành, mốt', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'トレンド', 'トレンド', 'torendo', 'xu hướng, trào lưu (trend)', 'トレンド', 'トレンド', 'とれんど', 'とれんど', 'torendo', 'xu hướng, trào lưu (trend)', 'xu huong, trao luu (trend)', 'trend', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-154: ブランド (ブランド)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-154');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ブランド', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ブランド', 'burando', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thương hiệu, nhãn hiệu nổi tiếng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thương hiệu, nhãn hiệu', 1), (@sense_id, 'en', 'brand', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'このバッグは日本発の人気ブランドの商品です。', 'このバッグはにほんはつのにんきブランドのしょうひんです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Chiếc túi này là sản phẩm của thương hiệu nổi tiếng xuất xứ Nhật Bản.'), (@example_id, 'en', 'This bag is a product of a popular Japanese brand.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '銘柄 (めいがら)', 'めいがら', 'Nhãn hiệu, mã cổ phiếu', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ブランド', 'ブランド', 'burando', 'thương hiệu, nhãn hiệu', 'ブランド', 'ブランド', 'ぶらんど', 'ぶらんど', 'burando', 'thương hiệu, nhãn hiệu', 'thuong hieu, nhan hieu', 'brand', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-155: ファッション (ファッション)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-155');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ファッション', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ファッション', 'fasshon', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Thời trang, phong cách ăn mặc');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'thời trang', 1), (@sense_id, 'en', 'fashion', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '原宿は日本の若者ファッションの中心地です。', 'はらじゅくはにほんのわかものファッションのちゅうしんちです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Harajuku là trung tâm thời trang giới trẻ của Nhật Bản.'), (@example_id, 'en', 'Harajuku is a hub for Japanese youth fashion.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '服装 (ふくそう)', 'ふくそう', 'Trang phục, cách ăn mặc', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'ファッション', 'ファッション', 'fasshon', 'thời trang', 'ファッション', 'ファッション', 'ふぁっしょん', 'ふぁっしょん', 'fasshon', 'thời trang', 'thoi trang', 'fashion', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-156: イベント (イベント)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-156');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'イベント', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'イベント', 'ibento', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Sự kiện, lễ hội, chương trình giao lưu');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sự kiện (event)', 1), (@sense_id, 'en', 'event', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '来月、文化交流イベントに参加する予定です。', 'らいげつ、ぶんかこうりゅうイベントにさんかするよていです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tháng sau tôi dự định tham gia sự kiện giao lưu văn hóa.'), (@example_id, 'en', 'Next month I plan to participate in a cultural exchange event.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '行事 (ぎょうじ)', 'ぎょうじ', 'Sự kiện định kỳ, nghi lễ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'イベント', 'イベント', 'ibento', 'sự kiện (event)', 'イベント', 'イベント', 'いべんと', 'いべんと', 'ibento', 'sự kiện (event)', 'su kien (event)', 'event', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-157: グッズ (グッズ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-157');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'グッズ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'グッズ', 'guzzu', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Vật phẩm lưu niệm, đồ dùng theo chủ đề (anime, idol, du lịch)');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đồ lưu niệm, vật phẩm (goods)', 1), (@sense_id, 'en', 'goods, merchandise', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'ライブ会場で限定グッズを購入しました。', 'ライブかいじょうでげんていグッズをこうにゅうしました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã mua vật phẩm phiên bản giới hạn tại địa điểm biểu diễn.'), (@example_id, 'en', 'I bought limited-edition merchandise at the concert venue.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '雑貨 (ざっか)', 'ざっか', 'Đồ tạp hóa, đồ trang trí nhỏ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'グッズ', 'グッズ', 'guzzu', 'đồ lưu niệm, vật phẩm (goods)', 'グッズ', 'グッズ', 'ぐっず', 'ぐっず', 'guzzu', 'đồ lưu niệm, vật phẩm (goods)', 'do luu niem, vat pham (goods)', 'goods, merchandise', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-158: 振り返る (ふりかえる)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-158');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '振り返る', 'KANJI', TRUE, 1), (@entry_id, 'ふりかえる', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ふりかえる', 'furikaeru', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'v5r (Động từ nhóm 1)', 'Quay đầu nhìn lại phía sau hoặc nhìn lại quá khứ, tổng kết lại');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'ngoái nhìn lại; hồi tưởng, nhìn lại (quá khứ)', 1), (@sense_id, 'en', 'to look back, to reflect on', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '一年を振り返って、成長できたと感じます。', 'いちねんをふりかえって、せいちょうできたとかんじます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nhìn lại một năm qua, tôi cảm thấy mình đã trưởng thành.'), (@example_id, 'en', 'Looking back on the year, I feel I have grown.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '思い返す (おもいかえす)', 'おもいかえす', 'Nhớ lại, hồi tưởng lại', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 2, NULL, '振り返る', 'ふりかえる', 'furikaeru', 'ngoái nhìn lại; hồi tưởng, nhìn lại (quá khứ)', '振り返る ふりかえる', 'ふりかえる', '振り返る ふりかえる', 'ふりかえる', 'furikaeru', 'ngoái nhìn lại; hồi tưởng, nhìn lại (quá khứ)', 'ngoai nhin lai; hoi tuong, nhin lai (qua khu)', 'to look back, to reflect on', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-159: 乗り越える (のりこえる)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-159');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '乗り越える', 'KANJI', TRUE, 1), (@entry_id, 'のりこえる', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'のりこえる', 'norikoeru', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'v1 (Động từ nhóm 2)', 'Trèo qua chướng ngại hoặc vượt qua khó khăn thử thách');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'vượt qua (khó khăn, thử thách, rào cản)', 1), (@sense_id, 'en', 'to overcome, to get over', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '仲間と協力して厳しい壁を乗り越えました。', 'なかまときょうりょくしてきびしいかべをのりこえました。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi đã hợp tác cùng đồng đội để vượt qua rào cản khắc nghiệt.'), (@example_id, 'en', 'We cooperated with teammates to overcome a tough barrier.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '克服する (こくふくする)', 'こくふくする', 'Khắc phục', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 2, NULL, '乗り越える', 'のりこえる', 'norikoeru', 'vượt qua (khó khăn, thử thách, rào cản)', '乗り越える のりこえる', 'のりこえる', '乗り越える のりこえる', 'のりこえる', 'norikoeru', 'vượt qua (khó khăn, thử thách, rào cản)', 'vuot qua (kho khan, thu thach, rao can)', 'to overcome, to get over', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-160: 寄り添う (よりそう)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-160');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '寄り添う', 'KANJI', TRUE, 1), (@entry_id, 'よりそう', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'よりそう', 'yorisou', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'v5u (Động từ nhóm 1)', 'Đứng sát bên cạnh hoặc thấu hiểu, đồng hành sẻ chia cảm xúc với ai đó');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sát cánh, tựa vào; thấu hiểu và đồng hành', 1), (@sense_id, 'en', 'to snuggle up, to stand by, to empathize with', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '困っている人の気持ちに寄り添って話を聞く。', 'こまっているひとのきもちによりそってはなしをきく。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Lắng nghe với sự thấu hiểu cảm xúc của người đang gặp khó khăn.'), (@example_id, 'en', 'Listen empathetically to people who are in trouble.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '支える (ささえる)', 'ささえる', 'Nâng đỡ, ủng hộ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 2, NULL, '寄り添う', 'よりそう', 'yorisou', 'sát cánh, tựa vào; thấu hiểu và đồng hành', '寄り添う よりそう', 'よりそう', '寄り添う よりそう', 'よりそう', 'yorisou', 'sát cánh, tựa vào; thấu hiểu và đồng hành', 'sat canh, tua vao; thau hieu va dong hanh', 'to snuggle up, to stand by, to empathize with', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-161: ぼろぼろ (ぼろぼろ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-161');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ぼろぼろ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ぼろぼろ', 'boroboro', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv, adj-na (Phó từ / Tính từ na)', 'Đồ vật cũ rách tơi tả, kiệt sức hoặc nước mắt rơi lã chã');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE'), (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'tơi tả, rách nát, kiệt quệ; rơi lã chã', 1), (@sense_id, 'en', 'worn-out, tattered, exhausted; falling in drops', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '毎日使っていた靴がぼろぼろになってしまった。', 'まいにちつかっていたくつがぼろぼろになってしまった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Đôi giày đi mỗi ngày đã trở nên rách tơi tả mất rồi.'), (@example_id, 'en', 'The shoes I wore every day have become completely worn out.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'くたくた', 'くたくた', 'Mệt lử, rã rời', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 12, NULL, 'ぼろぼろ', 'ぼろぼろ', 'boroboro', 'tơi tả, rách nát, kiệt quệ; rơi lã chã', 'ぼろぼろ', 'ぼろぼろ', 'ぼろぼろ', 'ぼろぼろ', 'boroboro', 'tơi tả, rách nát, kiệt quệ; rơi lã chã', 'toi ta, rach nat, kiet que; roi la cha', 'worn-out, tattered, exhausted; falling in drops', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-162: こだわり (こだわり)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-162');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'こだわり', 'KANA', TRUE, 1), (@entry_id, '拘り', 'KANJI', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'こだわり', 'kodawari', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Sự tỉ mỉ, tiêu chuẩn khắt khe hoặc tâm huyết vào chất lượng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sự cầu kỳ, tâm huyết, nét đặc trưng riêng', 1), (@sense_id, 'en', 'fastidiousness, dedication to quality, particularness', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'このパン屋は国産の小麦にこだわりがある。', 'このパンやはこくさんのこむぎにこだわりがある。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tiệm bánh này rất tâm huyết với nguồn bột mì nội địa.'), (@example_id, 'en', 'This bakery is particular about using domestic wheat.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'こだわる', 'こだわる', 'Cầu toàn, chú trọng vào (động từ)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, 'こだわり', 'こだわり', 'kodawari', 'sự cầu kỳ, tâm huyết, nét đặc trưng riêng', 'こだわり 拘り', 'こだわり', 'こだわり 拘り', 'こだわり', 'kodawari', 'sự cầu kỳ, tâm huyết, nét đặc trưng riêng', 'su cau ky, tam huyet, net dac trung rieng', 'fastidiousness, dedication to quality, particularness', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-163: 気遣い (きづかい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-163');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '気遣い', 'KANJI', TRUE, 1), (@entry_id, 'きづかい', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'きづかい', 'kidzukai', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Sự tinh tế quan tâm đến cảm nhận của người khác');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sự quan tâm tinh tế, sự chu đáo', 1), (@sense_id, 'en', 'thoughtfulness, consideration, care', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '彼女の細やかな気遣いにいつも助けられています。', 'かのじょのまめやかなきづかいにいつもたすけられています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi luôn được giúp đỡ nhờ sự quan tâm tinh tế của cô ấy.'), (@example_id, 'en', 'I am always helped by her thoughtful care.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '配慮 (はいりょ)', 'はいりょ', 'Sự cân nhắc, quan tâm', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, '気遣い', 'きづかい', 'kidzukai', 'sự quan tâm tinh tế, sự chu đáo', '気遣い きづかい', 'きづかい', '気遣い きづかい', 'きづかい', 'kidzukai', 'sự quan tâm tinh tế, sự chu đáo', 'su quan tam tinh te, su chu dao', 'thoughtfulness, consideration, care', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-164: 思いやり (おもいやり)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-164');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '思いやり', 'KANJI', TRUE, 1), (@entry_id, 'おもいやり', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'おもいやり', 'omoiyari', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Lòng trắc ẩn, biết đặt mình vào vị trí người khác');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'lòng cảm thông, sự ân cần thấu hiểu', 1), (@sense_id, 'en', 'compassion, empathy, consideration', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '思いやりのある言葉が人の心を温める。', 'おもいやりのあることばがひとのこころをあたためる。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Những lời nói đầy cảm thông sẽ sưởi ấm lòng người.'), (@example_id, 'en', 'Compassionate words warm people''s hearts.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '優しさ (やさしさ)', 'やさしさ', 'Sự dịu dàng, tốt bụng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '思いやり', 'おもいやり', 'omoiyari', 'lòng cảm thông, sự ân cần thấu hiểu', '思いやり おもいやり', 'おもいやり', '思いやり おもいやり', 'おもいやり', 'omoiyari', 'lòng cảm thông, sự ân cần thấu hiểu', 'long cam thong, su an can thau hieu', 'compassion, empathy, consideration', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-165: 生きがい (いきがい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-165');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '生きがい', 'KANJI', TRUE, 1), (@entry_id, 'いきがい', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'いきがい', 'ikigai', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n (Danh từ)', 'Khái niệm nổi tiếng của Nhật về mục đích và niềm vui sống');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'lẽ sống, ý nghĩa cuộc đời (ikigai)', 1), (@sense_id, 'en', 'reason for living, purpose in life', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '孫の成長を見守ることが今の生きがいです。', 'まごのせいちょうをみまもることがいまのいきがいです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngắm nhìn cháu trưởng thành chính là lẽ sống hiện tại của tôi.'), (@example_id, 'en', 'Watching my grandchildren grow is my purpose in life now.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'やりがい', 'やりがい', 'Ý nghĩa trong công việc', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 1, NULL, '生きがい', 'いきがい', 'ikigai', 'lẽ sống, ý nghĩa cuộc đời (ikigai)', '生きがい いきがい', 'いきがい', '生きがい いきがい', 'いきがい', 'ikigai', 'lẽ sống, ý nghĩa cuộc đời (ikigai)', 'le song, y nghia cuoc doi (ikigai)', 'reason for living, purpose in life', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-166: かりかり (かりかり)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-166');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'かりかり', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'かりかり', 'karikari', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv, adj-na (Phó từ / Tính từ na)', 'Đồ ăn giòn rụm (như thịt nướng, bánh mì nướng) hoặc bực bội cáu kỉnh');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE'), (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'giòn rụm, sần sật; cáu kỉnh, bực bội', 1), (@sense_id, 'en', 'crispy, crunchy; irritable, tense', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'かりかりに焼いたベーコンがとてもおいしい。', 'かりかりにやいたベーコンがとてもおいしい。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Thịt xông khói chiên giòn rụm rất ngon.'), (@example_id, 'en', 'Crisply fried bacon is very delicious.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'さくさく', 'さくさく', 'Giòn tan (bánh, tempura)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 12, NULL, 'かりかり', 'かりかり', 'karikari', 'giòn rụm, sần sật; cáu kỉnh, bực bội', 'かりかり', 'かりかり', 'かりかり', 'かりかり', 'karikari', 'giòn rụm, sần sật; cáu kỉnh, bực bội', 'gion rum, san sat; cau kinh, buc boi', 'crispy, crunchy; irritable, tense', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-167: 仕方がない (しかたがない)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-167');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '仕方がない', 'KANJI', TRUE, 1), (@entry_id, 'しかたがない', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'しかたがない', 'shikataganai', '5', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'exp, adj-i (Quán dụng ngữ)', 'Dùng khi chấp nhận tình huống không thể thay đổi');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE'), (@sense_id, 'IDIOM');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'đành chịu thôi, không còn cách nào khác', 1), (@sense_id, 'en', 'it can''t be helped, there is no choice', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '電車が止まってしまったので仕方がない。', 'でんしゃがとまってしまったのでしかたがない。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tàu điện dừng chạy rồi nên đành chịu thôi.'), (@example_id, 'en', 'Since the train has stopped, it can''t be helped.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'しょうがない', 'しょうがない', 'Đành chịu (khẩu ngữ)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 20, NULL, '仕方がない', 'しかたがない', 'shikataganai', 'đành chịu thôi, không còn cách nào khác', '仕方がない しかたがない', 'しかたがない', '仕方がない しかたがない', 'しかたがない', 'shikataganai', 'đành chịu thôi, không còn cách nào khác', 'danh chiu thoi, khong con cach nao khac', 'it can''t be helped, there is no choice', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-168: やばい (やばい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-168');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'やばい', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'やばい', 'yabai', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adj-i (Tính từ đuôi i)', 'Khẩu ngữ rất phổ biến: có thể mang nghĩa nguy hiểm/tệ hoặc cực kỳ ngon/tuyệt tùy ngữ cảnh');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nguy hiểm, gay go; (khẩu ngữ) đỉnh quá, tuyệt quá', 1), (@sense_id, 'en', 'dangerous, awful; (slang) amazing, awesome', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '寝坊した！遅刻しそうでやばい。', 'ねぼうした！ちこくしそうでやばい。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngủ quên rồi! Sắp muộn học mất, gay go quá!'), (@example_id, 'en', 'I overslept! Oh no, I''m going to be late.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '大変 (たいへん)', 'たいへん', 'Nguy kịch, vất vả', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 4, NULL, 'やばい', 'やばい', 'yabai', 'nguy hiểm, gay go; (khẩu ngữ) đỉnh quá, tuyệt quá', 'やばい', 'やばい', 'やばい', 'やばい', 'yabai', 'nguy hiểm, gay go; (khẩu ngữ) đỉnh quá, tuyệt quá', 'nguy hiem, gay go; (khau ngu) dinh qua, tuyet qua', 'dangerous, awful; (slang) amazing, awesome', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-169: かっこいい (かっこいい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-169');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'かっこいい', 'KANA', TRUE, 1), (@entry_id, '格好いい', 'KANJI', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'かっこいい', 'kakkoii', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adj-i (Tính từ đuôi i)', 'Chia thể phủ định/quá khứ theo dạng いい -> かっこよくない, かっこよかった');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'ngầu, bảnh bao, đẹp trai, phong cách', 1), (@sense_id, 'en', 'cool, handsome, stylish', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'あの先輩は日本語がぺらぺらでかっこいいです。', 'あのせんぱいはにほんごがぺらぺらでかっこいいです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Anh khóa trên kia nói tiếng Nhật trôi chảy trông thật ngầu.'), (@example_id, 'en', 'That senior speaks Japanese fluently and is so cool.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '素敵 (すてき)', 'すてき', 'Tuyệt vời, thanh lịch', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 4, NULL, 'かっこいい', 'かっこいい', 'kakkoii', 'ngầu, bảnh bao, đẹp trai, phong cách', 'かっこいい 格好いい', 'かっこいい', 'かっこいい 格好いい', 'かっこいい', 'kakkoii', 'ngầu, bảnh bao, đẹp trai, phong cách', 'ngau, banh bao, dep trai, phong cach', 'cool, handsome, stylish', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-170: 心地よい (ここちよい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-170');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, '心地よい', 'KANJI', TRUE, 1), (@entry_id, 'ここちよい', 'KANA', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ここちよい', 'kokochiyoi', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adj-i (Tính từ đuôi i)', 'Cảm giác dễ chịu, khoan khoái về thể chất hoặc tinh thần');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'dễ chịu, êm ái, khoan khoái', 1), (@sense_id, 'en', 'comfortable, pleasant, agreeable', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '窓から心地よい春の風が入ってきます。', 'まどからここちよいはるのかぜがはいってきます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Làn gió xuân dễ chịu thổi vào từ cửa sổ.'), (@example_id, 'en', 'A pleasant spring breeze comes in through the window.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '気持ちいい (きもちいい)', 'きもちいい', 'Cảm giác dễ chịu', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 4, NULL, '心地よい', 'ここちよい', 'kokochiyoi', 'dễ chịu, êm ái, khoan khoái', '心地よい ここちよい', 'ここちよい', '心地よい ここちよい', 'ここちよい', 'kokochiyoi', 'dễ chịu, êm ái, khoan khoái', 'de chiu, em ai, khoan khoai', 'comfortable, pleasant, agreeable', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-171: エモい (エモい)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-171');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'エモい', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'エモい', 'emoi', '2', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adj-i (Tính từ đuôi i)', 'Từ hiện đại xuất phát từ emotional, chỉ cảm xúc dạt dào, hoài niệm');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'dạt dào cảm xúc, hoài niệm sâu lắng', 1), (@sense_id, 'en', 'emotional, nostalgic, moving (slang)', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '夕焼けの海を見ていたらエモい気持ちになった。', 'ゆうやけのうみをみていたらエモいきもちになった。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngắm biển lúc hoàng hôn khiến lòng dâng trào cảm xúc hoài niệm.'), (@example_id, 'en', 'Watching the sunset over the sea made me feel emotional.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '懐かしい (なつかしい)', 'なつかしい', 'Nhớ nhung, hoài niệm', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 4, NULL, 'エモい', 'エモい', 'emoi', 'dạt dào cảm xúc, hoài niệm sâu lắng', 'エモい', 'エモい', 'えもい', 'えもい', 'emoi', 'dạt dào cảm xúc, hoài niệm sâu lắng', 'dat dao cam xuc, hoai niem sau lang', 'emotional, nostalgic, moving (slang)', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-172: ちなみに (ちなみに)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-172');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ちなみに', 'KANA', TRUE, 1), (@entry_id, '因みに', 'KANJI', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ちなみに', 'chinamini', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv, conj (Phó từ / Liên từ)', 'Dùng ở đầu câu để bổ sung thêm thông tin thú vị liên quan');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'nhân tiện, nói thêm là', 1), (@sense_id, 'en', 'by the way, incidentally', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '明日は休みです。ちなみに来週の月曜も祝日です。', 'あしたはやすみです。ちなみにらいしゅうのげつようもしゅくじつです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Ngày mai được nghỉ. Nhân tiện nói thêm thứ Hai tuần sau cũng là ngày lễ.'), (@example_id, 'en', 'Tomorrow is a day off. By the way, next Monday is also a public holiday.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ところで', 'ところで', 'Nhân tiện (chuyển sang chủ đề mới)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 8, NULL, 'ちなみに', 'ちなみに', 'chinamini', 'nhân tiện, nói thêm là', 'ちなみに 因みに', 'ちなみに', 'ちなみに 因みに', 'ちなみに', 'chinamini', 'nhân tiện, nói thêm là', 'nhan tien, noi them la', 'by the way, incidentally', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-173: さすがに (さすがに)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-173');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'さすがに', 'KANA', TRUE, 1), (@entry_id, '流石に', 'KANJI', FALSE, 2);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'さすがに', 'sasugani', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv (Phó từ)', 'Quả nhiên là đúng như danh tiếng; hoặc dù cố thế nào cũng đến giới hạn');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'quả nhiên là, đúng như dự đoán; dù vậy cũng khó mà...', 1), (@sense_id, 'en', 'as expected; even so, indeed', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '毎日十時間働いたら、さすがに疲れます。', 'まいにちじゅうじかんはたらいたら、さすがにつかれます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Làm việc mỗi ngày 10 tiếng thì quả thật mệt rã rời.'), (@example_id, 'en', 'If you work ten hours every day, you will naturally get tired.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'やはり', 'やはり', 'Quả nhiên là, suy cho cùng', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 8, NULL, 'さすがに', 'さすがに', 'sasugani', 'quả nhiên là, đúng như dự đoán; dù vậy cũng khó mà...', 'さすがに 流石に', 'さすがに', 'さすがに 流石に', 'さすがに', 'sasugani', 'quả nhiên là, đúng như dự đoán; dù vậy cũng khó mà...', 'qua nhien la, dung nhu du doan; du vay cung kho ma...', 'as expected; even so, indeed', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-174: ばっちり (ばっちり)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-174');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ばっちり', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ばっちり', 'bacchiri', '3', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv, adj-na (Phó từ / Tính từ na)', 'Hoàn hảo, chuẩn xác không chê vào đâu được');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE'), (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'hoàn hảo, chuẩn chỉnh, ngon lành', 1), (@sense_id, 'en', 'perfectly, spot on', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '明日の面接の準備はばっちりです。', 'あしたのめんせつのじゅんびはばっちりです。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Sự chuẩn bị cho buổi phỏng vấn ngày mai đã hoàn hảo rồi.'), (@example_id, 'en', 'My preparation for tomorrow''s interview is completely ready.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '完璧 (かんぺき)', 'かんぺき', 'Hoàn mỹ', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 12, NULL, 'ばっちり', 'ばっちり', 'bacchiri', 'hoàn hảo, chuẩn chỉnh, ngon lành', 'ばっちり', 'ばっちり', 'ばっちり', 'ばっちり', 'bacchiri', 'hoàn hảo, chuẩn chỉnh, ngon lành', 'hoan hao, chuan chinh, ngon lanh', 'perfectly, spot on', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-175: わくわく (わくわく)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-175');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'わくわく', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'わくわく', 'wakuwaku', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv, vs (Phó từ tượng thái)', 'Từ tượng thái diễn tả tâm trạng háo hức mong chờ điều vui');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'VERB'), (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'háo hức, hồi hộp mong chờ', 1), (@sense_id, 'en', 'excited, thrilled', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '明日の旅行を思うとわくわくします。', 'あしたのりょこうをおもうとわくわくします。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Nghĩ đến chuyến du lịch ngày mai tôi thấy háo hức quá.'), (@example_id, 'en', 'I feel excited thinking about tomorrow''s trip.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'どきどき', 'どきどき', 'Tim đập thình thịch (hồi hộp)', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 10, NULL, 'わくわく', 'わくわく', 'wakuwaku', 'háo hức, hồi hộp mong chờ', 'わくわく', 'わくわく', 'わくわく', 'わくわく', 'wakuwaku', 'háo hức, hồi hộp mong chờ', 'hao huc, hoi hop mong cho', 'excited, thrilled', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-176: ライトアップ (ライトアップ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-176');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ライトアップ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ライトアップ', 'raitoappu', '4', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'n, vs (Danh từ / Động từ suru)', 'Chiếu đèn nghệ thuật vào công trình kiến trúc, hoa anh đào hoặc lá đỏ ban đêm');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'NOUN'), (@sense_id, 'VERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'chiếu sáng nghệ thuật ban đêm (light-up)', 1), (@sense_id, 'en', 'lighting up, night illumination', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '桜の季節にはお城がライトアップされます。', 'さくらのきせつにはおしろがライトアップされます。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Vào mùa hoa anh đào, tòa lâu đài sẽ được thắp đèn chiếu sáng vào ban đêm.'), (@example_id, 'en', 'During cherry blossom season, the castle is lit up at night.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'イルミネーション', 'イルミネーション', 'Đèn trang trí lễ hội', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 3, NULL, 'ライトアップ', 'ライトアップ', 'raitoappu', 'chiếu sáng nghệ thuật ban đêm (light-up)', 'ライトアップ', 'ライトアップ', 'らいとあっぷ', 'らいとあっぷ', 'raitoappu', 'chiếu sáng nghệ thuật ban đêm (light-up)', 'chieu sang nghe thuat ban dem (light-up)', 'lighting up, night illumination', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-177: さくさく (さくさく)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-177');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'さくさく', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'さくさく', 'sakusaku', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv (Phó từ tượng thái)', 'Đồ ăn giòn rụm hoặc công việc/máy tính chạy trơn tru nhanh nhẹn');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'giòn tan; trơn tru, nhanh gọn (công việc)', 1), (@sense_id, 'en', 'crispy, crunchy; smoothly, briskly', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '新しいパソコンは動作がさくさくで快適だ。', 'あたらしいパソコンはどうさがさくさくでかいてきだ。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Chiếc máy tính mới chạy mượt mà nhanh nhẹn thật thoải mái.'), (@example_id, 'en', 'The new PC runs smoothly and comfortably.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'スムーズ', 'スムーズ', 'Suôn sẻ, mượt mà', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 8, NULL, 'さくさく', 'さくさく', 'sakusaku', 'giòn tan; trơn tru, nhanh gọn (công việc)', 'さくさく', 'さくさく', 'さくさく', 'さくさく', 'sakusaku', 'giòn tan; trơn tru, nhanh gọn (công việc)', 'gion tan; tron tru, nhanh gon (cong viec)', 'crispy, crunchy; smoothly, briskly', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-178: こつこつ (こつこつ)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-178');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'こつこつ', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'こつこつ', 'kotsukotsu', '1', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv (Phó từ tượng thái)', 'Làm việc kiên trì, cần mẫn từng chút một mỗi ngày');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'kiên trì, cần cù từng bước một', 1), (@sense_id, 'en', 'steadily, diligently, bit by bit', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '毎日こつこつと漢字を勉強しています。', 'まいにちこつこつとかんじをべんきょうしています。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Mỗi ngày tôi đều kiên trì học từng chút chữ Hán một.'), (@example_id, 'en', 'I study kanji steadily every day.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '地道に (じみちに)', 'じみちに', 'Bền bỉ, vững chắc', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 8, NULL, 'こつこつ', 'こつこつ', 'kotsukotsu', 'kiên trì, cần cù từng bước một', 'こつこつ', 'こつこつ', 'こつこつ', 'こつこつ', 'kotsukotsu', 'kiên trì, cần cù từng bước một', 'kien tri, can cu tung buoc mot', 'steadily, diligently, bit by bit', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-179: ぎりぎり (ぎりぎり)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-179');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'ぎりぎり', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'ぎりぎり', 'girigiri', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adv, adj-na (Phó từ / Tính từ na)', 'Sát nút thời gian hoặc ranh giới cuối cùng mới kịp');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE'), (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'sát nút, vừa kịp lúc, suýt soát', 1), (@sense_id, 'en', 'just in time, barely, at the very limit', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, '始業時間のぎりぎりに会社へ飛び込んだ。', 'しぎょうじかんのぎりぎりにかいしゃへとびこんだ。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Tôi chạy ùa vào công ty vừa sát nút giờ làm việc.'), (@example_id, 'en', 'I rushed into the office just in the nick of time for work.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, '間一髪 (かんいっぱつ)', 'かんいっぱつ', 'Trong gang tấc', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 12, NULL, 'ぎりぎり', 'ぎりぎり', 'girigiri', 'sát nút, vừa kịp lúc, suýt soát', 'ぎりぎり', 'ぎりぎり', 'ぎりぎり', 'ぎりぎり', 'girigiri', 'sát nút, vừa kịp lúc, suýt soát', 'sat nut, vua kip luc, suyt soat', 'just in time, barely, at the very limit', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

-- JMDICT-SUPP-180: もちもち (もちもち)
INSERT INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id) VALUES (NULL, NULL, 'JMDICT', 'JMDICT-SUPP-180');
SET @entry_id = LAST_INSERT_ID();
INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order) VALUES (@entry_id, 'もちもち', 'KANA', TRUE, 1);
INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order) VALUES (@entry_id, 'もちもち', 'mochimochi', '0', TRUE, 1);
INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes) VALUES (@entry_id, 1, 'adj-na, adv (Tính từ na / Phó từ)', 'Độ mềm dẻo đàn hồi của bánh mochi, mì, cơm hoặc làn da mịn màng');
SET @sense_id = LAST_INSERT_ID();
INSERT INTO dictionary_sense_pos_categories (sense_id, pos_category) VALUES (@sense_id, 'ADJECTIVE'), (@sense_id, 'ADVERB');
INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order) VALUES (@sense_id, 'vi', 'mềm dẻo, dai dẻo (như bánh mochi)', 1), (@sense_id, 'en', 'chewy, springy, doughy', 2);
INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code) VALUES (@entry_id, 'この店のパンは中がもちもちしていておいしい。', 'このみせのパンはなかがもちもちしていておいしい。', 'TATOEBA');
SET @example_id = LAST_INSERT_ID();
INSERT INTO example_translations (example_sentence_id, language_code, translated_text) VALUES (@example_id, 'vi', 'Bánh mì ở tiệm này bên trong mềm dẻo rất ngon.'), (@example_id, 'en', 'The bread at this shop is soft and chewy inside and delicious.');
INSERT INTO dictionary_synonyms (entry_id, word, reading, meaning, relation_type, display_order) VALUES (@entry_id, 'ふわふわ', 'ふわふわ', 'Mềm xốp, bồng bềnh', 'synonym', 1);
INSERT INTO dictionary_search_index (entry_id, jlpt_level, pos_mask, frequency_rank, primary_form, primary_reading, primary_romaji, primary_meaning, forms_text, readings_text, forms_kana_norm, readings_kana_norm, romaji_text, meanings_vi_text, meanings_vi_ascii, meanings_en_text, ascii_synced, meili_synced, meili_synced_at) VALUES (@entry_id, NULL, 12, NULL, 'もちもち', 'もちもち', 'mochimochi', 'mềm dẻo, dai dẻo (như bánh mochi)', 'もちもち', 'もちもち', 'もちもち', 'もちもち', 'mochimochi', 'mềm dẻo, dai dẻo (như bánh mochi)', 'mem deo, dai deo (nhu banh mochi)', 'chewy, springy, doughy', TRUE, FALSE, NULL) ON DUPLICATE KEY UPDATE jlpt_level=VALUES(jlpt_level), pos_mask=VALUES(pos_mask), frequency_rank=VALUES(frequency_rank), primary_form=VALUES(primary_form), primary_reading=VALUES(primary_reading), primary_romaji=VALUES(primary_romaji), primary_meaning=VALUES(primary_meaning), forms_text=VALUES(forms_text), readings_text=VALUES(readings_text), forms_kana_norm=VALUES(forms_kana_norm), readings_kana_norm=VALUES(readings_kana_norm), romaji_text=VALUES(romaji_text), meanings_vi_text=VALUES(meanings_vi_text), meanings_vi_ascii=VALUES(meanings_vi_ascii), meanings_en_text=VALUES(meanings_en_text), ascii_synced=TRUE, meili_synced=FALSE;

COMMIT;
