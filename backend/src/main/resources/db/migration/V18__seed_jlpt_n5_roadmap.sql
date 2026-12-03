-- ========================================================
-- Migration V18: Seed Complete JLPT N5 Roadmap Data
-- - 8 Vocabulary Topics (165 N5 entries: 65 existing + 100 curated)
-- - 7 Kanji Groups (107 essential N5 Kanji)
-- - 6 Grammar Functional Groups (42 N5 patterns, 84 examples, 30 quiz questions)
-- ========================================================

SET NAMES utf8mb4;

-- ========================================================
-- 1. Seed JLPT N5 Topics (Vocab, Kanji, Grammar)
-- ========================================================
INSERT INTO jlpt_topics (id, code, jlpt_level, skill_type, title, description, display_order, estimated_minutes, is_published) VALUES
-- Vocabulary Topics (1..8)
(1, 'N5_VOCAB_01', 'N5', 'VOCAB', 'Chào hỏi & Giao tiếp cơ bản', 'Các câu chào hỏi, cảm ơn, xin lỗi và đại từ xưng hô dùng hằng ngày.', 1, 15, TRUE),
(2, 'N5_VOCAB_02', 'N5', 'VOCAB', 'Số đếm, Thời gian & Lịch', 'Thời gian trong ngày, thứ trong tuần, các mùa và từ chỉ tần suất.', 2, 20, TRUE),
(3, 'N5_VOCAB_03', 'N5', 'VOCAB', 'Gia đình, Con người & Nghề nghiệp', 'Từ vựng chỉ người thân, bạn bè, thầy cô và nghề nghiệp cơ bản.', 3, 15, TRUE),
(4, 'N5_VOCAB_04', 'N5', 'VOCAB', 'Trường học, Học tập & Công việc', 'Đồ dùng học tập, môn học, ngôn ngữ và từ vựng văn phòng quen thuộc.', 4, 20, TRUE),
(5, 'N5_VOCAB_05', 'N5', 'VOCAB', 'Ăn uống, Thực phẩm & Mua sắm', 'Đồ ăn, thức uống, tiền bạc, cửa hàng và giá cả khi mua sắm.', 5, 20, TRUE),
(6, 'N5_VOCAB_06', 'N5', 'VOCAB', 'Địa điểm, Giao thông & Phương hướng', 'Các địa danh công cộng, phương tiện đi lại và từ chỉ vị trí.', 6, 20, TRUE),
(7, 'N5_VOCAB_07', 'N5', 'VOCAB', 'Thiên nhiên, Động vật & Tính chất', 'Cảnh quan tự nhiên, thời tiết, động vật và các tính từ miêu tả N5.', 7, 20, TRUE),
(8, 'N5_VOCAB_08', 'N5', 'VOCAB', 'Động từ hành động & Sinh hoạt hằng ngày', 'Các động từ cốt lõi trong sinh hoạt, làm việc và học tập cấp độ N5.', 8, 25, TRUE),

-- Kanji Groups (11..17)
(11, 'N5_KANJI_01', 'N5', 'KANJI', 'Số đếm, Tiền tệ & Hỏi lượng', 'Nhóm Kanji nền tảng về chữ số từ 1 đến 10.000, đơn vị Yên và từ để hỏi.', 1, 15, TRUE),
(12, 'N5_KANJI_02', 'N5', 'KANJI', 'Thời gian, Thứ & Lịch biểu', 'Các chữ Hán chỉ ngày, tháng, năm, giờ, phút, buổi và thứ trong tuần.', 2, 20, TRUE),
(13, 'N5_KANJI_03', 'N5', 'KANJI', 'Thiên nhiên, Thời tiết & Bốn mùa', 'Nhóm Kanji tượng hình về núi, sông, biển, trời, mưa, hoa và bốn mùa.', 3, 15, TRUE),
(14, 'N5_KANJI_04', 'N5', 'KANJI', 'Con người, Gia đình & Bộ phận cơ thể', 'Chữ Hán về người, nam nữ, bố mẹ, con cái và các giác quan cơ bản.', 4, 15, TRUE),
(15, 'N5_KANJI_05', 'N5', 'KANJI', 'Phương hướng & Vị trí không gian', 'Trên, dưới, trong, ngoài, trái, phải, trước, sau và bốn hướng Đông Tây Nam Bắc.', 5, 15, TRUE),
(16, 'N5_KANJI_06', 'N5', 'KANJI', 'Trường học, Sách vở & Ngôn ngữ', 'Các chữ Hán liên quan tới học tập, đọc, viết, nghe, nói và ngôn từ.', 6, 15, TRUE),
(17, 'N5_KANJI_07', 'N5', 'KANJI', 'Đời sống, Di chuyển & Tính chất', 'Động tác di chuyển, ăn uống, mua sắm, địa điểm và tính từ miêu tả cơ bản.', 7, 20, TRUE),

-- Grammar Groups (21..26)
(21, 'N5_GRAMMAR_01', 'N5', 'GRAMMAR', 'Câu khẳng định, phủ định & Chỉ định từ', 'Nền tảng cấu trúc câu danh từ (です / じゃありません), câu hỏi か và これ/それ/あれ.', 1, 20, TRUE),
(22, 'N5_GRAMMAR_02', 'N5', 'GRAMMAR', 'Trợ từ không gian, thời gian & Tồn tại', 'Cách phân biệt trợ từ を, へ, に, で, から〜まで và mẫu tồn tại あります/います.', 2, 25, TRUE),
(23, 'N5_GRAMMAR_03', 'N5', 'GRAMMAR', 'Động từ thể ます & Đề nghị, mong muốn', 'Chia thì quá khứ/phủ định với ます, rủ rê ましょう/ませんか và mong muốn たい/ほしい.', 3, 20, TRUE),
(24, 'N5_GRAMMAR_04', 'N5', 'GRAMMAR', 'Tính từ đuôi い / な & So sánh', 'Cách chia tính từ ở hiện tại/quá khứ/phủ định, mức độ とても/あまり và câu so sánh.', 4, 20, TRUE),
(25, 'N5_GRAMMAR_05', 'N5', 'GRAMMAR', 'Thể て (Te-form) & Giao tiếp thiết yếu', 'Yêu cầu lịch sự てください, xin phép てもいいです, cấm đoán và thì tiếp diễn.', 5, 25, TRUE),
(26, 'N5_GRAMMAR_06', 'N5', 'GRAMMAR', 'Thể ない, Thể từ điển, Thể た & Câu phức', 'Các mẫu câu mở rộng N5: đừng làm, phải làm, có thể, kinh nghiệm, liệt kê và lý do.', 6, 25, TRUE);

-- ========================================================
-- 2. Insert 100 Curated N5 Dictionary Entries (ID-agnostic)
-- ========================================================
CREATE TEMPORARY TABLE tmp_n5_vocab_seed (
    src_id VARCHAR(50) NOT NULL,
    topic_id BIGINT NOT NULL,
    topic_order INT NOT NULL,
    freq_rank INT NOT NULL,
    written_form VARCHAR(255) NOT NULL,
    form_type VARCHAR(20) NOT NULL,
    reading VARCHAR(255) NOT NULL,
    romaji VARCHAR(255) NOT NULL,
    pitch_accent VARCHAR(50) NOT NULL,
    part_of_speech VARCHAR(50) NOT NULL,
    pos_cats VARCHAR(50) NOT NULL,
    sense_note TEXT NOT NULL,
    gloss_vi TEXT NOT NULL,
    gloss_en TEXT NOT NULL,
    core_meaning_vi VARCHAR(255) NOT NULL,
    usage_note VARCHAR(500) NULL,
    ex_jp TEXT NOT NULL,
    ex_rd TEXT NOT NULL,
    ex_vi TEXT NOT NULL,
    ex_en TEXT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT INTO tmp_n5_vocab_seed VALUES
('N5-101', 1, 1, 31, 'おはようございます', 'KANA', 'おはようございます', 'ohayou gozaimasu', '4', 'chào buổi sáng', 'IDIOM', 'Dùng với thầy cô, cấp trên hoặc đồng nghiệp vào buổi sáng; thân mật bỏ ございます.', 'chào buổi sáng', 'good morning', 'chào buổi sáng', 'Dùng với thầy cô, cấp trên hoặc đồng nghiệp vào buổi sáng; thân mật bỏ ございます.', '先生、おはようございます。', 'せんせい、おはようございます。', 'Em chào thầy buổi sáng ạ.', 'Good morning, teacher.'),
('N5-102', 1, 2, 32, 'こんにちは', 'KANA', 'こんにちは', 'konnichiwa', '5', 'exp (Cụm từ chào hỏi)', 'IDIOM', 'Lời chào buổi trưa/ban ngày', 'xin chào (ban ngày)', 'hello, good afternoon', 'xin chào (ban ngày)', 'Dùng vào buổi trưa/chiều, viết là こんにちは (đuôi は đọc là wa).', '田中さん、こんにちは。', 'たなかさん、こんにちは。', 'Xin chào anh Tanaka.', 'Hello, Mr. Tanaka.'),
('N5-103', 1, 3, 33, 'こんばんは', 'KANA', 'こんばんは', 'konbanwa', '5', 'exp (Cụm từ chào hỏi)', 'IDIOM', 'Lời chào buổi tối', 'chào buổi tối', 'good evening', 'chào buổi tối', 'Dùng khi gặp mặt vào buổi tối (đuôi は đọc là wa).', 'こんばんは、お元気ですか。', 'こんばんは、おげんきですか。', 'Chào buổi tối, bạn có khỏe không?', 'Good evening, how are you?'),
('N5-104', 1, 5, 34, 'ありがとうございます', 'KANA', 'ありがとうございます', 'arigatou gozaimasu', '2', 'exp (Cụm từ giao tiếp)', 'IDIOM', 'Lời cảm ơn lịch sự', 'xin cảm ơn', 'thank you', 'xin cảm ơn', 'Dạng lịch sự chuẩn; thân mật dùng ありがとう.', '手伝ってくれて、ありがとうございます。', 'てつだってくれて、ありがとうございます。', 'Cảm ơn bạn đã giúp đỡ tôi.', 'Thank you for helping me.'),
('N5-105', 1, 6, 35, 'すみません', 'KANA', 'すみません', 'sumimasen', '4', 'exp (Cụm từ giao tiếp)', 'IDIOM', 'Xin lỗi hoặc dùng để gọi người khác nhờ giúp đỡ', 'xin lỗi / cho tôi hỏi chút', 'excuse me, I am sorry', 'xin lỗi / cho hỏi', 'Dùng cả khi xin lỗi nhẹ và khi bắt chuyện hỏi đường.', 'すみません、駅はどこですか。', 'すみません、えきはどこですか。', 'Xin lỗi, nhà ga ở đâu vậy ạ?', 'Excuse me, where is the station?'),
('N5-106', 1, 4, 36, 'はじめまして', 'KANA', 'はじめまして', 'hajimemashite', '4', 'exp (Cụm từ giao tiếp)', 'IDIOM', 'Câu chào lần đầu tiên gặp mặt', 'rất hân hạnh được gặp bạn', 'nice to meet you', 'rất hân hạnh được gặp bạn', 'Luôn dùng đầu tiên khi tự giới thiệu bản thân.', 'はじめまして、アンです。', 'はじめまして、アンです。', 'Rất hân hạnh được gặp bạn, tôi là An.', 'Nice to meet you, I am An.'),
('N5-107', 1, 9, 37, 'おやすみなさい', 'KANA', 'おやすみなさい', 'oyasuminasai', '6', 'exp (Cụm từ chào hỏi)', 'IDIOM', 'Chúc ngủ ngon lịch sự', 'chúc ngủ ngon', 'good night', 'chúc ngủ ngon', 'Dạng thân mật với người nhà là おやすみ.', '遅くなりました。おやすみなさい。', 'おそくなりました。おやすみなさい。', 'Muộn rồi, chúc bạn ngủ ngon nhé.', 'It got late. Good night.'),
('N5-108', 1, 10, 38, 'さようなら', 'KANA', 'さようなら', 'sayounara', '4', 'exp (Cụm từ chào hỏi)', 'IDIOM', 'Lời chào tạm biệt', 'tạm biệt', 'goodbye', 'tạm biệt', 'Thường dùng khi tạm biệt lâu dài hoặc học sinh chào thầy cô.', '先生、さようなら。また明日。', 'せんせい、さようなら。またあした。', 'Em chào thầy, hẹn gặp thầy ngày mai ạ.', 'Goodbye, teacher. See you tomorrow.'),
('N5-109', 1, 7, 39, 'お願いします', 'KANJI', 'おねがいします', 'onegaishimasu', '5', 'exp (Cụm từ giao tiếp)', 'IDIOM', 'Xin vui lòng / nhờ vả một cách lịch sự', 'xin vui lòng, làm ơn', 'please', 'xin vui lòng / làm ơn', 'Dùng khi gọi món hoặc nhờ vả lịch sự.', 'コーヒーを一つお願いします。', 'コーヒーをひとつおねがいします。', 'Cho tôi gọi một ly cà phê nhé.', 'One coffee, please.'),
('N5-110', 1, 11, 40, 'はい', 'KANA', 'はい', 'hai', '1', 'exp (Thán từ)', 'OTHER', 'Vâng, đúng vậy', 'vâng, dạ, có', 'yes', 'vâng, dạ, có', 'Đáp lời xác nhận đồng ý hoặc có mặt.', 'はい、分かりました。', 'はい、わかりました。', 'Vâng, tôi đã hiểu rồi ạ.', 'Yes, I understand.'),
('N5-111', 1, 12, 41, 'いいえ', 'KANA', 'いいえ', 'iie', '3', 'exp (Thán từ)', 'OTHER', 'Không, không phải', 'không', 'no', 'không', 'Phủ định lịch sự.', 'いいえ、違います。', 'いいえ、ちがいます。', 'Không, không phải thế đâu.', 'No, that is not right.'),
('N5-112', 1, 13, 42, '私', 'KANJI', 'わたし', 'watashi', '0', 'n (Đại từ)', 'NOUN', 'Tôi (xưng hô lịch sự trung tính)', 'tôi', 'I, me', 'tôi', 'Đại từ ngôi thứ nhất an toàn nhất ở cấp độ N5.', '私はベトナムから来ました。', 'わたしはベトナムからきました。', 'Tôi đến từ Việt Nam.', 'I came from Vietnam.'),
('N5-113', 1, 14, 43, 'あなた', 'KANA', 'あなた', 'anata', '2', 'n (Đại từ)', 'NOUN', 'Bạn, anh/chị (tránh lạm dụng khi đã biết tên)', 'bạn', 'you', 'bạn', 'Trong hội thoại thực tế nên gọi tên người nghe + さん thay vì あなた.', 'あなたのお名前は何ですか。', 'あなたのおなまえはなんですか。', 'Tên của bạn là gì vậy?', 'What is your name?'),
('N5-114', 1, 15, 44, '元気', 'KANJI', 'げんき', 'genki', '1', 'adj-na, n (Tính từ đuôi na)', 'ADJECTIVE', 'Khỏe mạnh, tràn đầy năng lượng', 'khỏe mạnh, phấn chấn', 'healthy, energetic', 'khỏe mạnh, tốt', 'Dùng hỏi thăm: お元気ですか (Bạn có khỏe không?).', 'はい、とても元気です。', 'はい、とてもげんきです。', 'Vâng, tôi rất khỏe ạ.', 'Yes, I am very well.'),
('N5-115', 1, 8, 45, 'どうぞ', 'KANA', 'どうぞ', 'douzo', '1', 'adv (Phó từ / Giao tiếp)', 'ADVERB', 'Xin mời, cứ tự nhiên', 'xin mời', 'please, here you go', 'xin mời', 'Dùng kèm khi đưa đồ hoặc mời vào chỗ.', 'どうぞ、こちらへお入りください。', 'どうぞ、こちらへおはいりください。', 'Xin mời đi lối này vào trong ạ.', 'Please come in this way.'),
('N5-116', 2, 8, 46, '今日', 'KANJI', 'きょう', 'kyou', '1', 'n (Danh từ thời gian)', 'NOUN', 'Ngày hôm nay', 'hôm nay', 'today', 'hôm nay', 'Cách đọc đặc biệt (bất quy tắc), không đọc theo âm On thông thường.', '今日は金曜日です。', 'きょうはきんようびです。', 'Hôm nay là thứ Sáu.', 'Today is Friday.'),
('N5-117', 2, 9, 47, '明日', 'KANJI', 'あした', 'ashita', '3', 'n (Danh từ thời gian)', 'NOUN', 'Ngày mai', 'ngày mai', 'tomorrow', 'ngày mai', NULL, '明日は学校が休みです。', 'あしたはがっこうがやすみです。', 'Ngày mai trường được nghỉ.', 'School is closed tomorrow.'),
('N5-118', 2, 10, 48, '昨日', 'KANJI', 'きのう', 'kinou', '2', 'n (Danh từ thời gian)', 'NOUN', 'Ngày hôm qua', 'hôm qua', 'yesterday', 'hôm qua', NULL, '昨日、友達と映画を見ました。', 'きのう、ともだちとえいがをみました。', 'Hôm qua tôi đã đi xem phim cùng bạn.', 'Yesterday I watched a movie with a friend.'),
('N5-119', 2, 1, 49, '今', 'KANJI', 'いま', 'ima', '1', 'bây giờ', 'NOUN', 'Thường gặp trong mẫu 今、何時ですか.', 'bây giờ', 'now', 'bây giờ', 'Thường gặp trong mẫu 今、何時ですか.', '今、何時ですか。', 'いま、なんじですか。', 'Bây giờ là mấy giờ rồi?', 'What time is it now?'),
('N5-120', 2, 2, 50, '朝', 'KANJI', 'あさ', 'asa', '1', 'n (Danh từ thời gian)', 'NOUN', 'Buổi sáng', 'buổi sáng', 'morning', 'buổi sáng', NULL, '朝七時に家を出ます。', 'あさしちじにいえをでます。', 'Buổi sáng tôi ra khỏi nhà lúc 7 giờ.', 'I leave home at 7 a.m.'),
('N5-121', 2, 3, 51, '昼', 'KANJI', 'ひる', 'hiru', '2', 'n (Danh từ thời gian)', 'NOUN', 'Buổi trưa', 'buổi trưa', 'noon, daytime', 'buổi trưa', NULL, '昼は会社の食堂で食べます。', 'ひるはかいしゃのしょくどうでたべます。', 'Buổi trưa tôi ăn ở căng-tin công ty.', 'At noon I eat at the company cafeteria.'),
('N5-122', 2, 4, 52, '夜', 'KANJI', 'よる', 'yoru', '1', 'n (Danh từ thời gian)', 'NOUN', 'Buổi tối, ban đêm', 'buổi tối, đêm', 'evening, night', 'buổi tối, ban đêm', NULL, '夜は十一時に寝ます。', 'よるはじゅういちじにねます。', 'Buổi tối tôi đi ngủ lúc 11 giờ.', 'At night I go to bed at 11 o''clock.'),
('N5-123', 2, 12, 53, '今週', 'KANJI', 'こんしゅう', 'konshuu', '0', 'n (Danh từ thời gian)', 'NOUN', 'Tuần này', 'tuần này', 'this week', 'tuần này', NULL, '今週はとても忙しいです。', 'こんしゅうはとてもいそがしいです。', 'Tuần này tôi rất bận.', 'I am very busy this week.'),
('N5-124', 2, 13, 54, '来週', 'KANJI', 'らいしゅう', 'raishuu', '0', 'n (Danh từ thời gian)', 'NOUN', 'Tuần sau', 'tuần sau', 'next week', 'tuần sau', NULL, '来週、東京へ行きます。', 'らいしゅう、とうきょうへいきます。', 'Tuần sau tôi sẽ đi Tokyo.', 'I will go to Tokyo next week.'),
('N5-125', 2, 14, 55, '先週', 'KANJI', 'せんしゅう', 'senshuu', '0', 'n (Danh từ thời gian)', 'NOUN', 'Tuần trước', 'tuần trước', 'last week', 'tuần trước', NULL, '先週、新しい辞書を買いました。', 'せんしゅう、あたらしいじしょをかいました。', 'Tuần trước tôi đã mua một cuốn từ điển mới.', 'Last week I bought a new dictionary.'),
('N5-126', 2, 15, 56, '今年', 'KANJI', 'ことし', 'kotoshi', '0', 'n (Danh từ thời gian)', 'NOUN', 'Năm nay', 'năm nay', 'this year', 'năm nay', NULL, '今年、N5の試験を受けます。', 'ことし、エヌごのしけんをうけます。', 'Năm nay tôi sẽ thi JLPT N5.', 'This year I will take the JLPT N5 exam.'),
('N5-127', 2, 5, 57, '午前', 'KANJI', 'ごぜん', 'gozen', '1', 'n (Danh từ thời gian)', 'NOUN', 'Buổi sáng (AM, trước 12 giờ trưa)', 'buổi sáng (AM)', 'morning, a.m.', 'buổi sáng (AM)', 'Đặt trước giờ: 午前九時 (9 giờ sáng).', '午前九時から授業が始まります。', 'ごぜんくじからじゅぎょうがはじまります。', 'Tiết học bắt đầu từ 9 giờ sáng.', 'Class starts at 9:00 a.m.'),
('N5-128', 2, 6, 58, '午後', 'KANJI', 'ごご', 'gogo', '1', 'n (Danh từ thời gian)', 'NOUN', 'Buổi chiều (PM, sau 12 giờ trưa)', 'buổi chiều (PM)', 'afternoon, p.m.', 'buổi chiều (PM)', 'Đặt trước giờ: 午後二時 (2 giờ chiều).', '午後二時に会議があります。', 'ごごにじにかいぎがあります。', 'Có cuộc họp vào lúc 2 giờ chiều.', 'There is a meeting at 2:00 p.m.'),
('N5-129', 2, 7, 59, '半分', 'KANJI', 'はんぶん', 'hanbun', '3', 'n (Danh từ)', 'NOUN', 'Một nửa', 'một nửa', 'half', 'một nửa', 'Khác với 半 (はん) đứng sau giờ như 九時半.', 'ケーキを半分食べました。', 'ケーキをはんぶんたべました。', 'Tôi đã ăn một nửa cái bánh ngọt.', 'I ate half of the cake.'),
('N5-130', 2, 21, 60, 'いつも', 'KANA', 'いつも', 'itsumo', '1', 'adv (Phó từ)', 'ADVERB', 'Luôn luôn, lúc nào cũng', 'luôn luôn', 'always', 'luôn luôn', NULL, 'いつもバスで学校へ行きます。', 'いつもバスでがっこうへいきます。', 'Tôi luôn đi học bằng xe buýt.', 'I always go to school by bus.'),
('N5-131', 2, 22, 61, '時々', 'KANJI', 'ときどき', 'tokidoki', '0', 'adv (Phó từ)', 'ADVERB', 'Thỉnh thoảng, đôi khi', 'thỉnh thoảng', 'sometimes', 'thỉnh thoảng', NULL, '時々、公園を散歩します。', 'ときどき、こうえんをさんぽします。', 'Thỉnh thoảng tôi đi dạo ở công viên.', 'Sometimes I take a walk in the park.'),
('N5-132', 3, 2, 62, '父', 'KANJI', 'ちち', 'chichi', '1', 'n (Danh từ)', 'NOUN', 'Bố của mình (khiêm nhường khi nói với người ngoài)', 'bố (của mình)', 'father (my)', 'bố (của mình)', 'Khi gọi bố hoặc nói về bố người khác dùng お父さん (おとうさん).', '父は毎日電車で会社へ行きます。', 'ちちはまいにちでんしゃでかいしゃへいきます。', 'Bố tôi hằng ngày đi làm bằng tàu điện.', 'My father commutes by train every day.'),
('N5-133', 3, 3, 63, '母', 'KANJI', 'はは', 'haha', '1', 'n (Danh từ)', 'NOUN', 'Mẹ của mình (khiêm nhường khi nói với người ngoài)', 'mẹ (của mình)', 'mother (my)', 'mẹ (của mình)', 'Khi gọi mẹ hoặc nói về mẹ người khác dùng お母さん (おかあさん).', '母の料理はとても美味しいです。', 'ははのりょうりはとてもおいしいです。', 'Món ăn mẹ nấu rất ngon.', 'My mother''s cooking is very delicious.'),
('N5-134', 3, 4, 64, '兄', 'KANJI', 'あに', 'ani', '1', 'n (Danh từ)', 'NOUN', 'Anh trai của mình', 'anh trai (của mình)', 'older brother (my)', 'anh trai (của mình)', 'Anh trai người khác dùng お兄さん.', '兄は東京の会社で働いています。', 'あにはとうきょうのかいしゃではたらいています。', 'Anh trai tôi đang làm việc tại công ty ở Tokyo.', 'My older brother works at a company in Tokyo.'),
('N5-135', 3, 5, 65, '姉', 'KANJI', 'あね', 'ane', '0', 'n (Danh từ)', 'NOUN', 'Chị gái của mình', 'chị gái (của mình)', 'older sister (my)', 'chị gái (của mình)', 'Chị gái người khác dùng お姉さん.', '姉は英語の先生です。', 'あねはえいごのせんせいです。', 'Chị gái tôi là giáo viên tiếng Anh.', 'My older sister is an English teacher.'),
('N5-136', 3, 6, 66, '弟', 'KANJI', 'おとうと', 'otouto', '4', 'n (Danh từ)', 'NOUN', 'Em trai', 'em trai', 'younger brother', 'em trai', NULL, '弟は今年高校生になりました。', 'おとうとはことしこうこうせいになりました。', 'Em trai tôi năm nay đã lên cấp 3.', 'My younger brother became a high school student this year.'),
('N5-137', 3, 7, 67, '妹', 'KANJI', 'いもうと', 'imouto', '4', 'n (Danh từ)', 'NOUN', 'Em gái', 'em gái', 'younger sister', 'em gái', NULL, '妹は音楽を聞くのが好きです。', 'いもうとはおんがくをきくのがすきです。', 'Em gái tôi thích nghe nhạc.', 'My younger sister likes listening to music.'),
('N5-138', 3, 8, 68, '子供', 'KANJI', 'こども', 'kodomo', '0', 'n (Danh từ)', 'NOUN', 'Trẻ em, con cái', 'trẻ em, con cái', 'child, children', 'trẻ em, con cái', NULL, '公園で子供たちが遊んでいます。', 'こうえんでこどもたちがあそんでいます。', 'Lũ trẻ đang chơi đùa trong công viên.', 'The children are playing in the park.'),
('N5-139', 3, 9, 69, '人', 'KANJI', 'ひと', 'hito', '0', 'n (Danh từ)', 'NOUN', 'Người, con người', 'người, con người', 'person', 'người, con người', NULL, 'あの人はとても親切です。', 'あのひとはとてもしんせつです。', 'Người kia rất tốt bụng.', 'That person is very kind.'),
('N5-140', 3, 10, 70, '男', 'KANJI', 'おとこ', 'otoko', '3', 'n (Danh từ)', 'NOUN', 'Đàn ông, nam giới', 'đàn ông, nam', 'man, male', 'đàn ông, nam giới', NULL, '男の人が三人います。', 'おとこのひとがさんにんいます。', 'Có 3 người đàn ông.', 'There are three men.'),
('N5-141', 3, 11, 71, '女', 'KANJI', 'おんな', 'onna', '3', 'n (Danh từ)', 'NOUN', 'Phụ nữ, nữ giới', 'phụ nữ, nữ', 'woman, female', 'phụ nữ, nữ giới', NULL, '女の人が図書館にいます。', 'おんなのひとがとしょかんにいます。', 'Có một người phụ nữ ở trong thư viện.', 'There is a woman in the library.'),
('N5-142', 3, 15, 72, '医者', 'KANJI', 'いしゃ', 'isha', '0', 'n (Danh từ)', 'NOUN', 'Bác sĩ', 'bác sĩ', 'doctor', 'bác sĩ', NULL, '将来、医者になりたいです。', 'しょうらい、いしゃになりたいです。', 'Tương lai tôi muốn trở thành bác sĩ.', 'I want to become a doctor in the future.'),
('N5-143', 3, 16, 73, '会社員', 'KANJI', 'かいしゃいん', 'kaishain', '3', 'n (Danh từ)', 'NOUN', 'Nhân viên công ty', 'nhân viên công ty', 'company employee', 'nhân viên công ty', NULL, '山田さんは銀行の会社員です。', 'やまださんはぎんこうのかいしゃいんです。', 'Anh Yamada là nhân viên ngân hàng.', 'Mr. Yamada is a bank employee.'),
('N5-144', 4, 3, 74, '教室', 'KANJI', 'きょうしつ', 'kyoushitsu', '0', 'n (Danh từ)', 'NOUN', 'Phòng học, lớp học', 'phòng học', 'classroom', 'phòng học', NULL, '教室で日本語を勉強します。', 'きょうしつでにほんごをべんきょうします。', 'Tôi học tiếng Nhật ở phòng học.', 'I study Japanese in the classroom.'),
('N5-145', 4, 10, 75, '勉強', 'KANJI', 'べんきょう', 'benkyou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Việc học, học tập', 'học tập, việc học', 'study', 'việc học, học tập', 'Kết hợp với します thành động từ học.', '毎日二時間日本語を勉強します。', 'まいにちにじかんにほんごをべんきょうします。', 'Mỗi ngày tôi học tiếng Nhật 2 tiếng.', 'I study Japanese for two hours every day.'),
('N5-146', 4, 11, 76, '宿題', 'KANJI', 'しゅくだい', 'shukudai', '0', 'n (Danh từ)', 'NOUN', 'Bài tập về nhà', 'bài tập về nhà', 'homework', 'bài tập về nhà', NULL, '晩ご飯の後で宿題をします。', 'ばんごはんのあとでしゅくだいをします。', 'Sau bữa tối tôi làm bài tập về nhà.', 'I do homework after dinner.'),
('N5-147', 4, 12, 77, '質問', 'KANJI', 'しつもん', 'shitsumon', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Câu hỏi, thắc mắc', 'câu hỏi', 'question', 'câu hỏi', NULL, '先生に質問してもいいですか。', 'せんせいにしつもんしてもいいですか。', 'Em hỏi thầy một câu được không ạ?', 'May I ask you a question, teacher?'),
('N5-148', 4, 14, 78, '辞書', 'KANJI', 'じしょ', 'jisho', '1', 'n (Danh từ)', 'NOUN', 'Từ điển', 'từ điển', 'dictionary', 'từ điển', NULL, '分からない言葉は辞書で調べます。', 'わからないことばはじしょでしらべます。', 'Từ nào không biết tôi tra bằng từ điển.', 'I look up unknown words in a dictionary.'),
('N5-149', 4, 15, 79, '鉛筆', 'KANJI', 'えんぴつ', 'enpitsu', '0', 'n (Danh từ)', 'NOUN', 'Bút chì', 'bút chì', 'pencil', 'bút chì', NULL, '鉛筆で名前を書いてください。', 'えんぴつでなまえをかいてください。', 'Hãy viết tên bằng bút chì nhé.', 'Please write your name with a pencil.'),
('N5-150', 4, 16, 80, 'ノート', 'KANA', 'ノート', 'nooto', '1', 'n (Danh từ)', 'NOUN', 'Quyển vở, sổ tay', 'quyển vở', 'notebook', 'quyển vở', NULL, 'カバンの中にノートがあります。', 'カバンのなかにノートがあります。', 'Trong cặp sách có quyển vở.', 'There is a notebook in the bag.'),
('N5-151', 4, 17, 81, '机', 'KANJI', 'つくえ', 'tsukue', '0', 'n (Danh từ)', 'NOUN', 'Cái bàn', 'cái bàn', 'desk', 'cái bàn', NULL, '机の上に本が二冊あります。', 'つくえのうえにほんがにさつあります。', 'Trên bàn có 2 quyển sách.', 'There are two books on the desk.'),
('N5-152', 4, 18, 82, '椅子', 'KANJI', 'いす', 'isu', '0', 'n (Danh từ)', 'NOUN', 'Cái ghế', 'cái ghế', 'chair', 'cái ghế', NULL, 'どうぞこの椅子に座ってください。', 'どうぞこのいすにすわってください。', 'Xin mời ngồi vào chiếc ghế này.', 'Please sit on this chair.'),
('N5-153', 4, 8, 83, '英語', 'KANJI', 'えいご', 'eigo', '0', 'n (Danh từ)', 'NOUN', 'Tiếng Anh', 'tiếng Anh', 'English language', 'tiếng Anh', NULL, '毎日英語のニュースを聞きます。', 'まいにちえいごのニュースをききます。', 'Mỗi ngày tôi đều nghe tin tức tiếng Anh.', 'I listen to English news every day.'),
('N5-154', 4, 20, 84, '新聞', 'KANJI', 'しんぶん', 'shinbun', '0', 'n (Danh từ)', 'NOUN', 'Tờ báo', 'báo giấy', 'newspaper', 'tờ báo', NULL, '父は毎朝新聞を読みます。', 'ちちはまいあさしんぶんをよみます。', 'Bố tôi đọc báo mỗi sáng.', 'My father reads the newspaper every morning.'),
('N5-155', 4, 21, 85, '雑誌', 'KANJI', 'ざっし', 'zasshi', '0', 'n (Danh từ)', 'NOUN', 'Tạp chí', 'tạp chí', 'magazine', 'tạp chí', NULL, 'この雑誌はとても面白いです。', 'このざっしはとてもおもしろいです。', 'Cuốn tạp chí này rất thú vị.', 'This magazine is very interesting.'),
('N5-156', 5, 3, 86, '朝ご飯', 'KANJI', 'あさごはん', 'asagohan', '3', 'n (Danh từ)', 'NOUN', 'Bữa sáng', 'bữa sáng', 'breakfast', 'bữa sáng', NULL, '毎朝七時に朝ご飯を食べます。', 'まいあさしちじにあさごはんをたべます。', 'Mỗi sáng tôi ăn sáng lúc 7 giờ.', 'I eat breakfast at 7 every morning.'),
('N5-157', 5, 4, 87, '昼ご飯', 'KANJI', 'ひるごはん', 'hirugohan', '3', 'n (Danh từ)', 'NOUN', 'Bữa trưa', 'bữa trưa', 'lunch', 'bữa trưa', NULL, '十二時半に昼ご飯を食べました。', 'じゅうにじはんにひるごはんをたべました。', 'Tôi đã ăn trưa lúc 12 giờ rưỡi.', 'I ate lunch at 12:30.'),
('N5-158', 5, 5, 88, '晩ご飯', 'KANJI', 'ばんごはん', 'bangohan', '3', 'n (Danh từ)', 'NOUN', 'Bữa tối', 'bữa tối', 'dinner', 'bữa tối', NULL, '今日、家族と晩ご飯を食べます。', 'きょう、かぞくとばんごはんをたべます。', 'Hôm nay tôi ăn tối cùng gia đình.', 'Today I will have dinner with my family.'),
('N5-159', 5, 7, 89, 'お茶', 'KANJI', 'おちゃ', 'ocha', '0', 'n (Danh từ)', 'NOUN', 'Trà, trà xanh', 'trà', 'tea', 'trà xanh', NULL, '日本のお茶は美味しいです。', 'にほんのおちゃはおいしいです。', 'Trà Nhật Bản rất ngon.', 'Japanese tea is delicious.'),
('N5-160', 5, 8, 90, 'コーヒー', 'KANA', 'コーヒー', 'koohii', '3', 'n (Danh từ)', 'NOUN', 'Cà phê', 'cà phê', 'coffee', 'cà phê', NULL, '朝はいつもコーヒーを飲みます。', 'あさはいつもコーヒーをのみます。', 'Buổi sáng tôi luôn uống cà phê.', 'I always drink coffee in the morning.'),
('N5-161', 5, 10, 91, 'パン', 'KANA', 'パン', 'pan', '1', 'n (Danh từ)', 'NOUN', 'Bánh mì', 'bánh mì', 'bread', 'bánh mì', NULL, 'パンと卵を買いました。', 'パンとたまごをかいました。', 'Tôi đã mua bánh mì và trứng.', 'I bought bread and eggs.'),
('N5-162', 5, 11, 92, '肉', 'KANJI', 'にく', 'niku', '2', 'n (Danh từ)', 'NOUN', 'Thịt', 'thịt', 'meat', 'thịt', NULL, '私は肉より魚が好きです。', 'わたしはにくよりさかながすきです。', 'Tôi thích cá hơn thịt.', 'I like fish better than meat.'),
('N5-163', 5, 13, 93, '野菜', 'KANJI', 'やさい', 'yasai', '0', 'n (Danh từ)', 'NOUN', 'Rau củ', 'rau củ', 'vegetables', 'rau củ', NULL, '毎日野菜をたくさん食べましょう。', 'まいにちやさいをたくさんたべましょう。', 'Mỗi ngày hãy ăn thật nhiều rau nhé.', 'Let''s eat plenty of vegetables every day.'),
('N5-164', 5, 14, 94, '果物', 'KANJI', 'くだもの', 'kudamono', '2', 'n (Danh từ)', 'NOUN', 'Hoa quả, trái cây', 'trái cây, hoa quả', 'fruit', 'trái cây, hoa quả', NULL, '冷蔵庫の中に果物があります。', 'れいぞうこのなかにくだものがあります。', 'Trong tủ lạnh có hoa quả.', 'There is fruit in the refrigerator.'),
('N5-165', 5, 15, 95, '卵', 'KANJI', 'たまご', 'tamago', '2', 'n (Danh từ)', 'NOUN', 'Trứng', 'trứng', 'egg', 'trứng', NULL, '卵を三つ買ってください。', 'たまごをみっつかってください。', 'Hãy mua giúp tôi 3 quả trứng.', 'Please buy three eggs.'),
('N5-166', 5, 9, 96, '牛乳', 'KANJI', 'ぎゅうにゅう', 'gyuunyuu', '0', 'n (Danh từ)', 'NOUN', 'Sữa bò', 'sữa bò', 'milk', 'sữa bò', NULL, '毎朝牛乳を飲みます。', 'まいあさぎゅうにゅうをのみます。', 'Mỗi sáng tôi uống sữa bò.', 'I drink milk every morning.'),
('N5-167', 5, 16, 97, '店', 'KANJI', 'みせ', 'mise', '2', 'n (Danh từ)', 'NOUN', 'Cửa hàng, tiệm', 'cửa hàng', 'shop, store', 'cửa hàng', NULL, 'あの店は野菜がとても安いです。', 'あのみせはやさいがとてもやすいです。', 'Cửa hàng kia rau củ rất rẻ.', 'Vegetables at that shop are very cheap.'),
('N5-168', 5, 17, 98, 'お金', 'KANJI', 'おかね', 'okane', '0', 'n (Danh từ)', 'NOUN', 'Tiền bạc', 'tiền bạc', 'money', 'tiền bạc', NULL, '財布にお金がありません。', 'さいふにおかねがありません。', 'Trong ví không có tiền.', 'There is no money in my wallet.'),
('N5-169', 5, 18, 99, '円', 'KANJI', 'えん', 'en', '1', 'n, ctr (Danh từ / Đơn vị tiền)', 'NOUN', 'Yên (đơn vị tiền tệ Nhật Bản)', 'yên (tiền Nhật)', 'yen', 'yên (tiền Nhật)', NULL, 'この本は千五百円です。', 'このほんはせんごひゃくえんです。', 'Quyển sách này giá 1.500 Yên.', 'This book costs 1,500 yen.'),
('N5-170', 6, 1, 100, '家', 'KANJI', 'いえ', 'ie', '2', 'n (Danh từ)', 'NOUN', 'Ngôi nhà, gia đình', 'ngôi nhà', 'house, home', 'ngôi nhà', NULL, '私の家は駅の近くにあります。', 'わたしのいえはえきのちかくにあります。', 'Nhà của tôi ở gần nhà ga.', 'My house is near the station.'),
('N5-171', 6, 5, 101, '銀行', 'KANJI', 'ぎんこう', 'ginkou', '0', 'n (Danh từ)', 'NOUN', 'Ngân hàng', 'ngân hàng', 'bank', 'ngân hàng', NULL, '郵便局の隣に銀行があります。', 'ゆうびんきょくのとなりにぎんこうがあります。', 'Bên cạnh bưu điện có ngân hàng.', 'There is a bank next to the post office.'),
('N5-172', 6, 6, 102, '郵便局', 'KANJI', 'ゆうびんきょく', 'yuubinkyoku', '3', 'n (Danh từ)', 'NOUN', 'Bưu điện', 'bưu điện', 'post office', 'bưu điện', NULL, '郵便局で切手を買いました。', 'ゆうびんきょくできってをかいました。', 'Tôi đã mua tem ở bưu điện.', 'I bought stamps at the post office.'),
('N5-173', 6, 7, 103, '公園', 'KANJI', 'こうえん', 'kouen', '0', 'n (Danh từ)', 'NOUN', 'Công viên', 'công viên', 'park', 'công viên', NULL, '休みの日に公園へ行きます。', 'やすみのひにこうえんへいきます。', 'Vào ngày nghỉ tôi đi ra công viên.', 'I go to the park on my days off.'),
('N5-174', 6, 8, 104, 'トイレ', 'KANA', 'トイレ', 'toire', '1', 'n (Danh từ)', 'NOUN', 'Nhà vệ sinh', 'nhà vệ sinh', 'toilet, restroom', 'nhà vệ sinh', NULL, 'すみません、トイレはどこですか。', 'すみません、トイレはどこですか。', 'Xin lỗi, nhà vệ sinh ở đâu ạ?', 'Excuse me, where is the restroom?'),
('N5-175', 6, 10, 105, '車', 'KANJI', 'くるま', 'kuruma', '0', 'n (Danh từ)', 'NOUN', 'Xe hơi, ô tô', 'xe ô tô', 'car', 'xe ô tô', NULL, '父は新しい車を買いました。', 'ちちはあたらしいくるまをかいました。', 'Bố tôi đã mua một chiếc ô tô mới.', 'My father bought a new car.'),
('N5-176', 6, 11, 106, '自転車', 'KANJI', 'じてんしゃ', 'jitensha', '0', 'n (Danh từ)', 'NOUN', 'Xe đạp', 'xe đạp', 'bicycle', 'xe đạp', NULL, '自転車で学校へ通っています。', 'じてんしゃでがっこうへかよっています。', 'Tôi đi học hằng ngày bằng xe đạp.', 'I commute to school by bicycle.'),
('N5-177', 6, 12, 107, 'バス', 'KANA', 'バス', 'basu', '1', 'n (Danh từ)', 'NOUN', 'Xe buýt', 'xe buýt', 'bus', 'xe buýt', NULL, '駅の前でバスに乗ります。', 'えきのまえでバスにのります。', 'Tôi lên xe buýt ở trước nhà ga.', 'I get on the bus in front of the station.'),
('N5-178', 6, 13, 108, '飛行機', 'KANJI', 'ひこうき', 'hikouki', '2', 'n (Danh từ)', 'NOUN', 'Máy bay', 'máy bay', 'airplane', 'máy bay', NULL, '飛行機で日本へ行きました。', 'ひこうきでにほんへいきました。', 'Tôi đã đi Nhật Bản bằng máy bay.', 'I went to Japan by airplane.'),
('N5-179', 6, 14, 109, '道', 'KANJI', 'みち', 'michi', '0', 'n (Danh từ)', 'NOUN', 'Con đường, lối đi', 'con đường', 'road, street', 'con đường', NULL, 'この道をまっすぐ行ってください。', 'このみちをまっすぐいってください。', 'Hãy đi thẳng con đường này nhé.', 'Please go straight down this road.'),
('N5-180', 6, 15, 110, '上', 'KANJI', 'うえ', 'ue', '2', 'n (Danh từ vị trí)', 'NOUN', 'Phía trên, ở trên', 'phía trên', 'above, on, top', 'phía trên', NULL, 'テーブルの上に花があります。', 'テーブルのうえにはながあります。', 'Trên bàn có bông hoa.', 'There are flowers on the table.'),
('N5-181', 6, 16, 111, '下', 'KANJI', 'した', 'shita', '0', 'n (Danh từ vị trí)', 'NOUN', 'Phía dưới, ở dưới', 'phía dưới', 'below, under', 'phía dưới', NULL, '机の下に猫が寝ています。', 'つくえのしたにねこがねています。', 'Con mèo đang ngủ ở dưới gầm bàn.', 'A cat is sleeping under the desk.'),
('N5-182', 6, 17, 112, '近く', 'KANJI', 'ちかく', 'chikaku', '2', 'n (Danh từ vị trí)', 'NOUN', 'Gần, khu vực lân cận', 'gần, lân cận', 'near, neighborhood', 'gần, lân cận', NULL, '学校の近くに大きい本屋があります。', 'がっこうのちかくにおおきいほんやがあります。', 'Gần trường học có hiệu sách lớn.', 'There is a big bookstore near the school.'),
('N5-183', 7, 6, 113, '雨', 'KANJI', 'あめ', 'ame', '1', 'n (Danh từ)', 'NOUN', 'Mưa, cơn mưa', 'mưa', 'rain', 'mưa', NULL, '今日は朝から雨が降っています。', 'きょうはあさからあめがふっています。', 'Hôm nay trời mưa từ sáng.', 'It has been raining since this morning.'),
('N5-184', 7, 7, 114, '雪', 'KANJI', 'ゆき', 'yuki', '2', 'n (Danh từ)', 'NOUN', 'Tuyết', 'tuyết', 'snow', 'tuyết', NULL, '冬になると、よく雪が降ります。', 'ふゆになると、よくゆきがふります。', 'Cứ đến mùa đông là tuyết hay rơi.', 'When winter comes, it often snows.'),
('N5-185', 7, 9, 115, '木', 'KANJI', 'き', 'ki', '1', 'n (Danh từ)', 'NOUN', 'Cây, gỗ', 'cây, gỗ', 'tree, wood', 'cây, gỗ', NULL, '庭に大きい木があります。', 'にわにおおきいきがあります。', 'Trong sân vườn có một cái cây lớn.', 'There is a big tree in the garden.'),
('N5-186', 7, 17, 116, '暑い', 'KANJI', 'あつい', 'atsui', '2', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Nóng (thời tiết, nhiệt độ)', 'nóng (thời tiết)', 'hot (weather)', 'nóng (thời tiết)', NULL, '今年の夏はとても暑いですね。', 'ことしのなつはとてもあついですね。', 'Mùa hè năm nay nóng quá nhỉ.', 'This summer is very hot, isn''t it?'),
('N5-187', 7, 18, 117, '寒い', 'KANJI', 'さむい', 'samui', '2', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Lạnh (thời tiết)', 'lạnh (thời tiết)', 'cold (weather)', 'lạnh (thời tiết)', NULL, '北海道の冬はとても寒いです。', 'ほっかいどうのふゆはとてもさむいです。', 'Mùa đông ở Hokkaido rất lạnh.', 'Winter in Hokkaido is very cold.'),
('N5-188', 7, 19, 118, '美味しい', 'KANJI', 'おいしい', 'oishii', '3', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Ngon miệng', 'ngon', 'delicious', 'ngon', NULL, 'このラーメンはとても美味しいです。', 'このラーメンはとてもおいしいです。', 'Món mì ramen này rất ngon.', 'This ramen is very delicious.'),
('N5-189', 7, 21, 119, '忙しい', 'KANJI', 'いそがしい', 'isogashii', '4', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Bận rộn', 'bận rộn', 'busy', 'bận rộn', NULL, '今週は仕事で忙しいです。', 'こんしゅうはしごとでいそがしいです。', 'Tuần này tôi bận vì công việc.', 'I am busy with work this week.'),
('N5-190', 7, 22, 120, '難しい', 'KANJI', 'むずかしい', 'muzukashii', '4', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Khó, khó khăn', 'khó', 'difficult', 'khó', NULL, '漢字は少し難しいですが、面白いです。', 'かんじはすこしむずかしいですが、おもしろいです。', 'Chữ Hán hơi khó nhưng thú vị.', 'Kanji is a bit difficult, but interesting.'),
('N5-191', 7, 25, 121, '綺麗', 'KANJI', 'きれい', 'kirei', '1', 'adj-na (Tính từ đuôi na)', 'ADJECTIVE', 'Đẹp, sạch sẽ', 'đẹp, sạch sẽ', 'pretty, clean', 'đẹp, sạch sẽ (tính từ な)', 'Tuy tận cùng là い nhưng là tính từ đuôi な.', '京都は静かで綺麗な町です。', 'きょうとはしずかできれいなまちです。', 'Kyoto là một thành phố yên tĩnh và đẹp.', 'Kyoto is a quiet and beautiful city.'),
('N5-192', 8, 17, 122, '会う', 'KANJI', 'あう', 'au', '1', 'v5u (Động từ nhóm 1)', 'VERB', 'Gặp gỡ (dùng với trợ từ に)', 'gặp gỡ', 'to meet', 'gặp gỡ', 'Dùng với trợ từ に: 友達に会います.', '週末、駅で友達に会います。', 'しゅうまつ、えきでともだちにあいます。', 'Cuối tuần tôi gặp bạn ở nhà ga.', 'I will meet my friend at the station on the weekend.'),
('N5-193', 8, 18, 123, '浴びる', 'KANJI', 'あびる', 'abiru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Tắm, dội (シャワーを浴びる)', 'tắm, dội nước', 'to take a shower', 'tắm', 'Động từ nhóm 2 (ngoại lệ đuôi -iru).', '朝起きてから、シャワーを浴びます。', 'あさおきてから、シャワーをあびます。', 'Sau khi thức dậy vào buổi sáng, tôi đi tắm.', 'After waking up in the morning, I take a shower.'),
('N5-194', 8, 19, 124, '洗う', 'KANJI', 'あらう', 'arau', '0', 'v5u (Động từ nhóm 1)', 'VERB', 'Rửa, giặt giũ', 'rửa, giặt', 'to wash', 'rửa, giặt', 'Động từ nhóm 1.', '食べる前に手を洗ってください。', 'たべるまえにてをあらってください。', 'Trước khi ăn hãy rửa tay nhé.', 'Please wash your hands before eating.'),
('N5-195', 8, 20, 125, '歩く', 'KANJI', 'あるく', 'aruku', '2', 'v5k (Động từ nhóm 1)', 'VERB', 'Đi bộ', 'đi bộ', 'to walk', 'đi bộ', 'Động từ nhóm 1.', '駅から家まで歩いて帰ります。', 'えきからいえまであるいてかえります。', 'Tôi đi bộ từ nhà ga về nhà.', 'I walk home from the station.'),
('N5-196', 8, 21, 126, '走る', 'KANJI', 'はしる', 'hashiru', '2', 'v5r (Động từ nhóm 1)', 'VERB', 'Chạy', 'chạy', 'to run', 'chạy', 'Động từ nhóm 1 (ngoại lệ đuôi -iru).', '毎朝公園で三十分走ります。', 'まいあさこうえんでさんじゅっぷんはしります。', 'Mỗi sáng tôi chạy bộ 30 phút trong công viên.', 'I run for 30 minutes in the park every morning.'),
('N5-197', 8, 22, 127, '乗る', 'KANJI', 'のる', 'noru', '0', 'v5r (Động từ nhóm 1)', 'VERB', 'Lên (xe, tàu - dùng trợ từ に)', 'lên xe, đi (phương tiện)', 'to get on, to ride', 'lên (xe/tàu)', 'Dùng với trợ từ に: 電車に乗ります.', '次の電車に乗りましょう。', 'つぎのでんしゃにのりましょう。', 'Hãy lên chuyến tàu tiếp theo nào.', 'Let''s get on the next train.'),
('N5-198', 8, 23, 128, '降りる', 'KANJI', 'おりる', 'oriru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Xuống (xe, tàu - dùng trợ từ を)', 'xuống xe', 'to get off', 'xuống (xe/tàu)', 'Động từ nhóm 2, dùng với trợ từ を.', '東京駅で電車を降ります。', 'とうきょうえきででんしゃをおります。', 'Tôi xuống tàu ở ga Tokyo.', 'I get off the train at Tokyo Station.'),
('N5-199', 8, 24, 129, '開ける', 'KANJI', 'あける', 'akeru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Mở (cửa, hộp - tha động từ)', 'mở', 'to open', 'mở', 'Động từ nhóm 2.', '暑いので、窓を開けてください。', 'あついので、まどをあけてください。', 'Vì trời nóng nên hãy mở cửa sổ giúp tôi.', 'Since it is hot, please open the window.'),
('N5-200', 8, 25, 130, '閉める', 'KANJI', 'しめる', 'shimeru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Đóng (cửa, cửa sổ - tha động từ)', 'đóng', 'to close', 'đóng', 'Động từ nhóm 2.', '部屋を出る時、ドアを閉めてください。', 'へやをでるとき、ドアをしめてください。', 'Khi ra khỏi phòng, xin hãy đóng cửa lại.', 'When leaving the room, please close the door.');

INSERT IGNORE INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id)
SELECT 5, freq_rank, 'CURATED', src_id FROM tmp_n5_vocab_seed;

INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order)
SELECT e.id, s.written_form, s.form_type, TRUE, 1
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_forms f WHERE f.entry_id = e.id);

INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order)
SELECT e.id, s.reading, 'KANA', FALSE, 2
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE s.written_form <> s.reading
  AND NOT EXISTS (SELECT 1 FROM dictionary_forms f WHERE f.entry_id = e.id AND f.display_order = 2);

INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order)
SELECT e.id, s.reading, s.romaji, s.pitch_accent, TRUE, 1
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_readings r WHERE r.entry_id = e.id);

INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes)
SELECT e.id, 1, s.part_of_speech, s.sense_note
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_senses ds WHERE ds.entry_id = e.id);

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'NOUN'
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('NOUN', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'VERB'
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('VERB', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'ADJECTIVE'
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('ADJECTIVE', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'ADVERB'
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('ADVERB', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'IDIOM'
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('IDIOM', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'OTHER'
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('OTHER', s.pos_cats) > 0;

INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order)
SELECT ds.id, 'vi', s.gloss_vi, 1
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE NOT EXISTS (SELECT 1 FROM sense_glosses sg WHERE sg.sense_id = ds.id AND sg.language_code = 'vi');

INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order)
SELECT ds.id, 'en', s.gloss_en, 2
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE NOT EXISTS (SELECT 1 FROM sense_glosses sg WHERE sg.sense_id = ds.id AND sg.language_code = 'en');

INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code)
SELECT e.id, s.ex_jp, s.ex_rd, 'CURATED'
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM example_sentences ex WHERE ex.entry_id = e.id);

INSERT INTO example_translations (example_sentence_id, language_code, translated_text)
SELECT ex.id, 'vi', s.ex_vi
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN example_sentences ex ON ex.entry_id = e.id AND ex.source_code = 'CURATED'
WHERE NOT EXISTS (SELECT 1 FROM example_translations et WHERE et.example_sentence_id = ex.id AND et.language_code = 'vi');

INSERT INTO example_translations (example_sentence_id, language_code, translated_text)
SELECT ex.id, 'en', s.ex_en
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN example_sentences ex ON ex.entry_id = e.id AND ex.source_code = 'CURATED'
WHERE NOT EXISTS (SELECT 1 FROM example_translations et WHERE et.example_sentence_id = ex.id AND et.language_code = 'en');

-- ========================================================
-- 3. Map All 165 N5 Vocabulary Items to Topics 1..8
-- ========================================================
INSERT INTO jlpt_topic_vocab_items (topic_id, dictionary_entry_id, display_order, core_meaning_vi, usage_note)
SELECT s.topic_id, e.id, s.topic_order, s.core_meaning_vi, s.usage_note
FROM tmp_n5_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id;

DROP TEMPORARY TABLE tmp_n5_vocab_seed;

INSERT INTO jlpt_topic_vocab_items (topic_id, dictionary_entry_id, display_order, core_meaning_vi, usage_note) VALUES
(2, 130, 11, 'mỗi ngày', NULL),
(2, 110, 16, 'thời gian, thì giờ', 'Cũng dùng để đếm khoảng tiếng đồng hồ (二時間 = 2 tiếng).'),
(2, 221, 17, 'mùa xuân', NULL),
(2, 222, 18, 'mùa hè', NULL),
(2, 223, 19, 'mùa thu', NULL),
(2, 224, 20, 'mùa đông', NULL),
(3, 109, 1, 'gia đình', NULL),
(3, 15, 12, 'bạn bè', NULL),
(3, 13, 13, 'thầy cô giáo, bác sĩ', 'Dùng gọi tôn trọng nghề giáo, bác sĩ, luật sư.'),
(3, 14, 14, 'học sinh, sinh viên', NULL),
(3, 216, 17, 'tên', NULL),
(4, 107, 1, 'trường học', NULL),
(4, 108, 2, 'đại học', NULL),
(4, 225, 4, 'thư viện', NULL),
(4, 111, 5, 'công ty', NULL),
(4, 219, 6, 'công việc', NULL),
(4, 6, 7, 'tiếng Nhật', NULL),
(4, 217, 9, 'từ ngữ, ngôn từ', NULL),
(4, 5, 13, 'quyển sách', 'Cốt lõi N5 là "sách". Các nghĩa gốc/lượng từ xem thêm trong chi tiết từ điển.'),
(4, 114, 19, 'bức thư', NULL),
(4, 220, 22, 'điện thoại', NULL),
(5, 214, 1, 'đồ ăn', NULL),
(5, 215, 2, 'đồ uống', NULL),
(5, 213, 6, 'nước (nước lọc)', NULL),
(5, 229, 12, 'cá', NULL),
(5, 125, 19, 'đắt / cao', NULL),
(5, 126, 20, 'rẻ', NULL),
(6, 218, 2, 'căn phòng', NULL),
(6, 113, 3, 'nhà ga', NULL),
(6, 226, 4, 'bệnh viện', NULL),
(6, 112, 9, 'tàu điện', NULL),
(6, 116, 18, 'phim ảnh', NULL),
(7, 101, 1, 'núi', NULL),
(7, 102, 2, 'sông', NULL),
(7, 103, 3, 'biển', NULL),
(7, 104, 4, 'bầu trời', NULL),
(7, 105, 5, 'thời tiết', NULL),
(7, 106, 8, 'bông hoa', NULL),
(7, 227, 10, 'con mèo', NULL),
(7, 228, 11, 'con chó', NULL),
(7, 115, 12, 'âm nhạc', NULL),
(7, 123, 13, 'lớn, to', NULL),
(7, 124, 14, 'nhỏ, bé', NULL),
(7, 7, 15, 'mới', NULL),
(7, 8, 16, 'cũ (đồ vật)', NULL),
(7, 232, 20, 'vui vẻ', NULL),
(7, 127, 23, 'yên tĩnh (tính từ な)', NULL),
(7, 128, 24, 'thích (tính từ な)', 'Dùng với trợ từ が: 日本料理が好きです.'),
(7, 129, 26, 'rất', NULL),
(8, 119, 1, 'thức dậy', 'Động từ nhóm 2 (chú ý ngoại lệ đuôi -iru).'),
(8, 120, 2, 'ngủ', 'Động từ nhóm 2.'),
(8, 1, 3, 'ăn', 'Động từ nhóm 2.'),
(8, 2, 4, 'uống', 'Động từ nhóm 1.'),
(8, 3, 5, 'đi', 'Thể て bất quy tắc: 行って / 行った.'),
(8, 4, 6, 'đến', 'Động từ nhóm 3 (bất quy tắc).'),
(8, 122, 7, 'trở về (nhà/nước)', 'Động từ nhóm 1 (ngoại lệ đuôi -eru).'),
(8, 121, 8, 'nghỉ ngơi', 'Động từ nhóm 1.'),
(8, 230, 9, 'làm việc', 'Động từ nhóm 1.'),
(8, 9, 10, 'nói chuyện', 'Động từ nhóm 1.'),
(8, 10, 11, 'viết', 'Động từ nhóm 1.'),
(8, 11, 12, 'nghe / hỏi', 'Động từ nhóm 1.'),
(8, 12, 13, 'nhìn, xem', 'Động từ nhóm 2.'),
(8, 117, 14, 'đọc', 'Động từ nhóm 1.'),
(8, 118, 15, 'mua', 'Động từ nhóm 1.'),
(8, 231, 16, 'làm, chế tạo, nấu', 'Động từ nhóm 1.');

-- ========================================================
-- 4. Insert Missing N5 Kanji Entries Safely & Map 7 Kanji Groups
-- ========================================================
INSERT IGNORE INTO kanji_entries (character_text, stroke_count, jlpt_level, han_viet, on_readings, kun_readings, meaning, radicals, frequency_rank) VALUES
('円', 4, 'N5', 'VIÊN (Yên, hình tròn)', 'エン', 'まる.い, まる, まど.か', 'Đồng Yên Nhật Bản, hình tròn, tròn trịa.', '冂', 301),
('何', 7, 'N5', 'HÀ (Cái gì)', 'カ', 'なに, なん', 'Cái gì, bao nhiêu, từ để hỏi.', '亻', 302),
('半', 5, 'N5', 'BÁN (Một nửa)', 'ハン', 'なか.ば', 'Một nửa, phân nửa, rưỡi (giờ).', '十', 303),
('午', 4, 'N5', 'NGỌ (Buổi trưa)', 'ゴ', '', 'Buổi trưa, chính ngọ (trong 午前, 午後).', '十', 304),
('分', 4, 'N5', 'PHÂN / PHẦN (Phút, chia, hiểu)', 'ブン, フン, ブ', 'わ.ける, わ.かる, わ.かれる', 'Phút đồng hồ, chia phần, hiểu biết.', '刀', 305),
('週', 11, 'N5', 'CHU (Tuần lễ)', 'シュウ', '', 'Tuần lễ, chu kỳ một tuần.', '辶', 306),
('今', 4, 'N5', 'KIM (Bây giờ)', 'コン, キン', 'いま', 'Hiện tại, bây giờ, hôm nay.', '人', 307),
('父', 4, 'N5', 'PHỤ (Cha, bố)', 'フ', 'ちち', 'Cha, bố.', '父', 308),
('母', 5, 'N5', 'MẪU (Mẹ)', 'ボ', 'はは', 'Mẹ, mẫu thân.', '毋', 309),
('店', 8, 'N5', 'ĐIẾM (Cửa hàng)', 'テン', 'みせ', 'Cửa hàng, tiệm buôn bán.', '广', 310),
('道', 12, 'N5', 'ĐẠO (Con đường, đạo lý)', 'ドウ, トウ', 'みち', 'Con đường, lối đi, đạo lý.', '辶', 311),
('少', 4, 'N5', 'THIỂU (Ít)', 'ショウ', 'すく.ない, すこ.し', 'Ít ỏi, một chút.', '小', 312),
('朝', 12, 'N5', 'TRIỀU (Buổi sáng)', 'チョウ', 'あさ', 'Buổi sáng, sáng sớm.', '月', 313),
('昼', 9, 'N5', 'TRÚ (Buổi trưa)', 'チュウ', 'ひる', 'Buổi trưa, ban ngày.', '日', 314),
('夜', 8, 'N5', 'DẠ (Buổi tối, đêm)', 'ヤ', 'よ, よる', 'Ban đêm, buổi tối.', '夕', 315),
('曜', 18, 'N5', 'DIỆU (Thứ trong tuần)', 'ヨウ', '', 'Ngày trong tuần (trong 月曜日...).', '日', 316),
('茶', 9, 'N5', 'TRÀ (Cây trà, nước trà)', 'チャ, サ', '', 'Trà xanh, màu nâu trà.', '艹', 317),
('肉', 6, 'N5', 'NHỤC (Thịt)', 'ニク', '', 'Thịt, cơ thể.', '肉', 318),
('町', 7, 'N5', 'ĐINH (Thị trấn, khu phố)', 'チョウ', 'まち', 'Thị trấn, khu phố.', '田', 319),
('室', 9, 'N5', 'THẤT (Căn phòng)', 'シツ', 'むろ', 'Căn phòng, phòng học.', '宀', 320),
('英', 8, 'N5', 'ANH (Nước Anh, tài giỏi)', 'エイ', '', 'Nước Anh, tiếng Anh, anh tài.', '艹', 321),
('雪', 11, 'N5', 'TUYẾT (Tuyết rơi)', 'セツ', 'ゆき', 'Tuyết trắng.', '雨', 322);

-- Map 102 N5 Kanji across 7 Groups using character lookup (safe against ID drift)
-- Group 11: Số đếm, Tiền tệ & Hỏi lượng (14)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 1, 'Một nét ngang tượng trưng cho số 1.', '一 (いち), 一つ (ひとつ)' FROM kanji_entries WHERE character_text = '一';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 2, 'Hai nét ngang biểu thị số 2.', '二 (に), 二つ (ふたつ)' FROM kanji_entries WHERE character_text = '二';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 3, 'Ba nét ngang biểu thị số 3.', '三 (さん), 三つ (みっつ)' FROM kanji_entries WHERE character_text = '三';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 4, 'Khung vuông bốn góc như bốn phương.', '四 (よん/し), 四月 (しがつ)' FROM kanji_entries WHERE character_text = '四';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 5, 'Gồm 4 nét ghép cân đối.', '五 (ご), 五日 (いつか)' FROM kanji_entries WHERE character_text = '五';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 6, 'Chóp mũ và hai chân đứng vững.', '六 (ろく), 六つ (むっつ)' FROM kanji_entries WHERE character_text = '六';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 7, 'Cẩn thận chiều cong nét sổ móc để không nhầm với 匕.', '七 (しち/なな), 七月 (しちがつ)' FROM kanji_entries WHERE character_text = '七';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 8, 'Hai nét xòe rộng ra hai bên (bát).', '八 (はち), 八日 (ようか)' FROM kanji_entries WHERE character_text = '八';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 9, 'Đọc là きゅう hoặc く tùy cụm giờ/tháng.', '九 (きゅう/く), 九時 (くじ)' FROM kanji_entries WHERE character_text = '九';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 10, 'Hình chữ thập tượng trưng đủ mười phương.', '十 (じゅう), 十円 (じゅうえん)' FROM kanji_entries WHERE character_text = '十';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 11, 'Chữ 一 thêm nét phẩy và chữ 白 (trăm).', '百 (ひゃく), 三百 (さんびゃく)' FROM kanji_entries WHERE character_text = '百';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 12, 'Chữ 十 đội thêm nét phẩy trên đầu (nghìn).', '千 (せん), 三千 (さんぜん)' FROM kanji_entries WHERE character_text = '千';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 13, 'Đơn vị vạn (10.000) theo hệ đếm Nhật.', '一万 (いちまん)' FROM kanji_entries WHERE character_text = '万';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 14, 'Đơn vị tiền tệ Nhật Bản (Yên).', '百円 (ひゃくえん), 円 (えん)' FROM kanji_entries WHERE character_text = '円';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 11, id, 15, 'Bộ 小 (nhỏ) thêm nét phẩy -> ít ỏi.', '少し (すこし), 少ない (すくない)' FROM kanji_entries WHERE character_text = '少';

-- Group 12: Thời gian, Thứ & Lịch biểu (19)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 1, 'Hình mặt trời -> ngày, chủ nhật, Nhật Bản.', '日本 (にほん), 日曜日 (にちようび)' FROM kanji_entries WHERE character_text = '日';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 2, 'Hình trăng lưỡi liềm -> tháng, thứ Hai.', '月曜日 (げつようび), 一月 (いちがつ)' FROM kanji_entries WHERE character_text = '月';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 3, 'Ngọn lửa bùng lên -> thứ Ba.', '火曜日 (かようび), 火 (ひ)' FROM kanji_entries WHERE character_text = '火';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 4, 'Dòng nước chảy -> nước, thứ Tư.', '水 (みず), 水曜日 (すいようび)' FROM kanji_entries WHERE character_text = '水';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 5, 'Cái cây có tán và rễ -> gỗ, thứ Năm.', '木 (き), 木曜日 (もくようび)' FROM kanji_entries WHERE character_text = '木';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 6, 'Vàng nằm trong đất -> tiền bạc, thứ Sáu.', 'お金 (おかね), 金曜日 (きんようび)' FROM kanji_entries WHERE character_text = '金';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 7, 'Cây mọc từ mặt đất -> đất, thứ Bảy.', '土曜日 (どようび)' FROM kanji_entries WHERE character_text = '土';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 8, 'Ghép 日 (mặt trời) + 翟, dùng cho các thứ trong tuần.', '日曜日, 何曜日 (なんようび)' FROM kanji_entries WHERE character_text = '曜';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 9, 'Năm, chu kỳ mùa màng.', '今年 (ことし), 来年 (らいねん)' FROM kanji_entries WHERE character_text = '年';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 10, 'Tuần lễ (có bộ 辶 chỉ vòng quay đều).', '今週 (こんしゅう), 来週 (らいしゅう)' FROM kanji_entries WHERE character_text = '週';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 11, 'Hiện tại, ngay lúc này.', '今 (いま), 今日 (きょう)' FROM kanji_entries WHERE character_text = '今';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 12, 'Bộ 日 (mặt trời) + 寺 (chùa) -> giờ giấc.', '時間 (じかん), 何時 (なんじ)' FROM kanji_entries WHERE character_text = '時';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 13, '八 (tám) + 刀 (dao) -> chia nhỏ thành phút.', '五分 (ごふん), 半分 (はんぶん)' FROM kanji_entries WHERE character_text = '分';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 14, 'Cắt đôi ở giữa -> một nửa, rưỡi.', '九時半 (くじはん), 半分 (はんぶん)' FROM kanji_entries WHERE character_text = '半';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 15, 'Chính ngọ, phân biệt buổi sáng/chiều.', '午前 (ごぜん), 午後 (ごご)' FROM kanji_entries WHERE character_text = '午';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 16, 'Mặt trời lên bên cạnh trăng tàn -> buổi sáng.', '朝 (あさ), 朝ご飯 (あさごはん)' FROM kanji_entries WHERE character_text = '朝';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 17, 'Buổi trưa, ban ngày.', '昼 (ひる), 昼ご飯 (ひるごはん)' FROM kanji_entries WHERE character_text = '昼';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 18, 'Buổi tối, màn đêm buông xuống.', '夜 (よる)' FROM kanji_entries WHERE character_text = '夜';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 12, id, 19, 'Mỗi, lặp lại hằng kỳ.', '毎日 (まいにち), 毎朝 (まいあさ)' FROM kanji_entries WHERE character_text = '毎';

-- Group 13: Thiên nhiên, Thời tiết & Bốn mùa (14)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 1, 'Ba đỉnh núi nhô cao -> núi.', '山 (やま), 富士山 (ふじさん)' FROM kanji_entries WHERE character_text = '山';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 2, 'Ba dòng chảy song song -> sông.', '川 (かわ)' FROM kanji_entries WHERE character_text = '川';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 3, 'Bộ 氵(nước) + 毎 (mỗi) -> biển cả mênh mông.', '海 (うみ)' FROM kanji_entries WHERE character_text = '海';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 4, 'Bộ 穴 (hang) + 工 -> bầu trời / trống rỗng.', '空 (そら), 空港 (くうこう)' FROM kanji_entries WHERE character_text = '空';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 5, 'Một nét trên đầu chữ 大 -> bầu trời.', '天気 (てんき)' FROM kanji_entries WHERE character_text = '天';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 6, 'Hơi khí bay lên -> không khí, tinh thần.', '天気 (てんき), 元気 (げんき)' FROM kanji_entries WHERE character_text = '気';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 7, 'Những giọt nước rơi dưới mái trời -> mưa.', '雨 (あめ)' FROM kanji_entries WHERE character_text = '雨';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 8, 'Bộ 雨 ở trên -> tuyết rơi trắng.', '雪 (ゆき)' FROM kanji_entries WHERE character_text = '雪';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 9, 'Bộ 艹 (cỏ cây) + 化 -> bông hoa nở.', '花 (はな)' FROM kanji_entries WHERE character_text = '花';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 10, 'Mùa xuân ấm áp (có chữ 日 ở dưới).', '春 (はる)' FROM kanji_entries WHERE character_text = '春';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 11, 'Mùa hè nắng nóng.', '夏 (なつ)' FROM kanji_entries WHERE character_text = '夏';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 12, 'Lúa 禾 chín vàng bên ánh lửa 火 -> mùa thu.', '秋 (あき)' FROM kanji_entries WHERE character_text = '秋';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 13, 'Hai chấm băng phía dưới -> mùa đông.', '冬 (ふゆ)' FROM kanji_entries WHERE character_text = '冬';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 13, id, 14, 'Con cá dưới nước (4 chấm hỏa ở dưới).', '魚 (さかな)' FROM kanji_entries WHERE character_text = '魚';

-- Group 14: Con người, Gia đình & Cơ thể (15)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 1, 'Dáng người đứng bước đi -> con người.', '人 (ひと), 日本人 (にほんじん)' FROM kanji_entries WHERE character_text = '人';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 2, 'Ruộng 田 + sức lực 力 -> đàn ông.', '男 (おとこ), 男の人' FROM kanji_entries WHERE character_text = '男';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 3, 'Dáng người phụ nữ uyển chuyển.', '女 (おんな), 女の人' FROM kanji_entries WHERE character_text = '女';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 4, 'Đứa trẻ dang tay -> con cái.', '子供 (こども), 女の子' FROM kanji_entries WHERE character_text = '子';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 5, 'Người cha cầm công cụ làm việc -> bố.', '父 (ちち), お父さん' FROM kanji_entries WHERE character_text = '父';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 6, 'Người mẹ ôm con -> mẹ.', '母 (はは), お母さん' FROM kanji_entries WHERE character_text = '母';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 7, 'Hai bàn tay nắm lấy nhau -> bạn bè.', '友達 (ともだち)' FROM kanji_entries WHERE character_text = '友';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 8, 'Hoàng hôn 夕 gọi tên bằng miệng 口 -> tên.', '名前 (なまえ)' FROM kanji_entries WHERE character_text = '名';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 9, 'Người 亻 tựa vào cây 木 -> nghỉ ngơi.', '休む (やすむ), 休み' FROM kanji_entries WHERE character_text = '休';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 10, 'Cây non mọc lên -> sinh sống, học sinh.', '学生 (がくせい), 先生 (せんせい)' FROM kanji_entries WHERE character_text = '生';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 11, 'Từ để hỏi người/vật: cái gì.', '何 (なに/なん), 何時' FROM kanji_entries WHERE character_text = '何';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 12, 'Hình cái miệng há ra -> miệng, cửa vào.', '口 (くち), 入口 (いりぐち)' FROM kanji_entries WHERE character_text = '口';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 13, 'Hình đôi mắt đứng thẳng -> mắt.', '目 (め)' FROM kanji_entries WHERE character_text = '目';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 14, 'Hình bàn tay xòe các ngón -> tay.', '手 (て), 手紙 (てがみ)' FROM kanji_entries WHERE character_text = '手';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 14, id, 15, 'Hình cái chân bước -> chân, đủ.', '足 (あし)' FROM kanji_entries WHERE character_text = '足';

-- Group 15: Phương hướng & Vị trí không gian (13)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 1, 'Mũi tên chỉ lên trên mặt đất -> trên.', '上 (うえ)' FROM kanji_entries WHERE character_text = '上';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 2, 'Mũi tên chỉ xuống dưới mặt đất -> dưới.', '下 (した), 地下鉄' FROM kanji_entries WHERE character_text = '下';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 3, 'Nét sổ xuyên thẳng chính giữa -> trong, giữa.', '中 (なか), 一日中' FROM kanji_entries WHERE character_text = '中';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 4, 'Buổi tối 夕 đi ra ngoài 卜 -> bên ngoài.', '外 (そと), 外国 (がいこく)' FROM kanji_entries WHERE character_text = '外';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 5, 'Bên trái có chữ 工 (công).', '左 (ひだり)' FROM kanji_entries WHERE character_text = '左';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 6, 'Bên phải có chữ 口 (miệng - tay phải ăn cơm).', '右 (みぎ)' FROM kanji_entries WHERE character_text = '右';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 7, 'Phía trước, trước đây.', '前 (まえ), 名前 (なまえ)' FROM kanji_entries WHERE character_text = '前';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 8, 'Phía sau, sau này.', '後ろ (うしろ), 午後 (ごご)' FROM kanji_entries WHERE character_text = '後';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 9, 'Mặt trời mọc sau thân cây 木 -> hướng Đông.', '東 (ひがし), 東京 (とうきょう)' FROM kanji_entries WHERE character_text = '東';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 10, 'Mặt trời lặn -> hướng Tây.', '西 (にし)' FROM kanji_entries WHERE character_text = '西';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 11, 'Hướng Nam ấm áp.', '南 (みなみ)' FROM kanji_entries WHERE character_text = '南';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 12, 'Hai người quay lưng tránh gió rét -> hướng Bắc.', '北 (きた)' FROM kanji_entries WHERE character_text = '北';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 15, id, 13, 'Mặt trời 日 lọt qua khe cửa 門 -> khoảng giữa.', '時間 (じかん), 間 (あいだ)' FROM kanji_entries WHERE character_text = '間';

-- Group 16: Trường học, Sách vở & Ngôn ngữ (13)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 1, 'Đứa trẻ 子 ngồi dưới mái trường học tập.', '学生 (がくせい), 大学 (だいがく)' FROM kanji_entries WHERE character_text = '学';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 2, 'Gỗ 木 dựng nên trường học -> trường.', '学校 (がっこう)' FROM kanji_entries WHERE character_text = '校';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 3, 'Đi trước để dẫn dắt -> trước, thầy cô.', '先生 (せんせい), 先週 (せんしゅう)' FROM kanji_entries WHERE character_text = '先';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 4, 'Gốc rễ cây 木 -> sách, gốc, Nhật Bản.', '本 (ほん), 日本 (にほん)' FROM kanji_entries WHERE character_text = '本';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 5, 'Lời nói 言 của năm 五 châu -> ngôn ngữ.', '日本語 (にほんご), 英語 (えいご)' FROM kanji_entries WHERE character_text = '語';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 6, 'Tiếng Anh, hoa anh hùng.', '英語 (えいご)' FROM kanji_entries WHERE character_text = '英';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 7, 'Bộ 言 (lời nói) + 舌 (lưỡi) -> nói chuyện.', '話す (はなす), 電話 (でんわ)' FROM kanji_entries WHERE character_text = '話';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 8, 'Cầm bút viết xuống giấy -> viết.', '書く (かく), 辞書 (じしょ)' FROM kanji_entries WHERE character_text = '書';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 9, 'Bộ 言 (lời nói) + 売 -> đọc sách.', '読む (よむ)' FROM kanji_entries WHERE character_text = '読';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 10, 'Đặt tai 耳 sau cánh cửa 門 để nghe -> nghe, hỏi.', '聞く (きく), 新聞 (しんぶん)' FROM kanji_entries WHERE character_text = '聞';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 11, 'Con mắt 目 đứng trên hai chân -> nhìn, xem.', '見る (みる)' FROM kanji_entries WHERE character_text = '見';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 12, 'Sóng âm từ miệng phát ra -> lời nói.', '言う (いう), 言葉 (ことば)' FROM kanji_entries WHERE character_text = '言';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 13, 'Chữ viết văn chương.', '作文 (さくぶん), 文化 (ぶんか)' FROM kanji_entries WHERE character_text = '文';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 16, id, 14, 'Dưới mái nhà 宀 có phòng học.', '教室 (きょうしつ)' FROM kanji_entries WHERE character_text = '室';

-- Group 17: Đời sống, Di chuyển & Tính chất (14)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 1, 'Ngã tư đường phố -> đi, ngân hàng.', '行く (いく), 銀行 (ぎんこう)' FROM kanji_entries WHERE character_text = '行';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 2, 'Đến, tương lai sắp tới.', '来る (くる), 来週 (らいしゅう)' FROM kanji_entries WHERE character_text = '来';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 3, 'Hai ngọn núi chồng lên bước ra -> đi ra.', '出る (でる), 出口 (でぐち)' FROM kanji_entries WHERE character_text = '出';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 4, 'Cửa lều mở nghiêng đi vào (khác với 人).', '入る (はいる), 入口 (いりぐち)' FROM kanji_entries WHERE character_text = '入';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 5, 'Ăn uống, thực phẩm.', '食べる (たべる), 食べ物 (たべもの)' FROM kanji_entries WHERE character_text = '食';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 6, 'Bộ 食 (ăn) + 欠 (há miệng) -> uống.', '飲む (のむ), 飲み物 (のみもの)' FROM kanji_entries WHERE character_text = '飲';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 7, 'Cái xe có hai bánh -> xe hơi, ô tô.', '車 (くるま), 電車 (でんしゃ)' FROM kanji_entries WHERE character_text = '車';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 8, 'Mưa 雨 kèm tia chớp -> điện năng.', '電車 (でんしゃ), 電話 (でんわ)' FROM kanji_entries WHERE character_text = '電';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 9, 'Bộ 広 (mái rộng) + 占 -> cửa hàng.', '店 (みせ), 喫茶店' FROM kanji_entries WHERE character_text = '店';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 10, 'Đường đi có bộ 辶 -> con đường.', '道 (みち)' FROM kanji_entries WHERE character_text = '道';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 11, 'Người dang rộng tay chân -> to lớn.', '大きい (おおきい), 大学 (だいがく)' FROM kanji_entries WHERE character_text = '大';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 12, 'Ba chấm nhỏ xíu -> nhỏ bé.', '小さい (ちいさい)' FROM kanji_entries WHERE character_text = '小';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 13, 'Cổng thành cao vút -> cao, đắt.', '高い (たかい)' FROM kanji_entries WHERE character_text = '高';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 14, 'Mới mẻ (dùng rìu 斤 chặt gỗ mới).', '新しい (あたらしい), 新聞 (しんぶん)' FROM kanji_entries WHERE character_text = '新';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 15, 'Cỏ cây 艹 + mái che -> nước trà.', 'お茶 (おちゃ)' FROM kanji_entries WHERE character_text = '茶';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 16, 'Miếng thịt cắt lát.', '肉 (にく)' FROM kanji_entries WHERE character_text = '肉';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 17, id, 17, 'Ruộng 田 gần phố 丁 -> thị trấn, khu phố.', '町 (まち)' FROM kanji_entries WHERE character_text = '町';

-- ========================================================
-- 5. Seed 42 Core N5 Grammar Points & 84 Examples
-- ========================================================
INSERT INTO jlpt_grammar_points (id, topic_id, code, jlpt_level, pattern, structure, meaning, explanation, common_mistakes, display_order) VALUES
-- Group 21: Câu khẳng định, phủ định & Chỉ định từ (7)
(1, 21, 'N5_GR_01_WA_DESU', 'N5', 'N1 は N2 です', 'Danh từ 1 + は + Danh từ 2 + です', 'N1 là N2', 'Mẫu câu giới thiệu cơ bản nhất trong tiếng Nhật. Trợ từ は đánh dấu chủ đề của câu và luôn đọc là "wa" thay vì "ha".', 'Nhiều người mới hay đọc は là "ha" hoặc quên thêm です ở cuối câu lịch sự.', 1),
(2, 21, 'N5_GR_01_JA_ARIMASEN', 'N5', '〜じゃありません / ではありません', 'N + じゃありません / ではありません', 'Không phải là ...', 'Dạng phủ định lịch sự của です. じゃありません dùng phổ biến trong giao tiếp; ではありません trang trọng hơn (thường gặp trong văn viết).', 'Không viết là はありません; chữ は ở dạng ではありません cũng đọc là "wa".', 2),
(3, 21, 'N5_GR_01_KA', 'N5', '〜か (Câu nghi vấn)', 'Câu khẳng định + か', '... phải không? / ... à?', 'Đặt trợ từ か ở cuối câu để biến thành câu hỏi mà không cần đảo ngữ. Trong tiếng Nhật chuẩn kết thúc bằng dấu 。 chứ không bắt buộc dấu ?.', 'Không thêm cả か lẫn です lộn thứ tự (phải là ですか, không dùng かです).', 3),
(4, 21, 'N5_GR_01_NO', 'N5', 'N1 の N2', 'Danh từ 1 + の + Danh từ 2', 'N2 của N1 / N2 thuộc N1', 'Dùng trợ từ の nối hai danh từ để chỉ sở hữu, nguồn gốc hoặc bổ nghĩa. Ngược trật tự tiếng Việt: danh từ chính đứng sau の.', 'Rất dễ dịch ngược thứ tự (VD: "sách tiếng Nhật" phải là 日本語の本, không phải 本の日本語).', 4),
(5, 21, 'N5_GR_01_KORE_SORE_ARE', 'N5', 'これ / それ / あれ (Chỉ định đại từ)', 'これ / それ / あれ + は + N + です', 'Cái này / Cái đó / Cái kia', 'これ chỉ vật gần người nói; それ chỉ vật gần người nghe; あれ chỉ vật xa cả hai. Đứng độc lập như một danh từ.', 'Phân biệt với この/その/あの: bộ これ/それ/あれ KHÔNG đi trực tiếp trước danh từ (sai: これ本).', 5),
(6, 21, 'N5_GR_01_KONO_SONO_ANO', 'N5', 'この / その / あの + N', 'この / その / あの + Danh từ', 'N này / N đó / N kia', 'Định từ chỉ định bắt buộc phải đứng ngay trước một danh từ để bổ nghĩa cho danh từ đó.', 'Không đứng một mình làm chủ ngữ nếu thiếu danh từ phía sau.', 6),
(7, 21, 'N5_GR_01_MO', 'N5', '〜も (Trợ từ "cũng")', 'Danh từ + も', '... cũng ...', 'Thay thế trợ từ は, が hoặc を khi muốn diễn đạt sự tương đồng ("cũng vậy").', 'Không viết chồng lên は (sai: 私もは, đúng: 私も).', 7),

-- Group 22: Trợ từ không gian, thời gian & Tồn tại (7)
(8, 22, 'N5_GR_02_WO', 'N5', 'N を V', 'Danh từ + を + Tha động từ', 'Thực hiện hành động lên N', 'Trợ từ を (đọc là "o") đánh dấu tân ngữ trực tiếp chịu tác động của động từ (VD: パンを食べます).', 'Không dùng を cho tự động từ như 行く, 来る hay với tính từ 好き.', 1),
(9, 22, 'N5_GR_02_HE_NI_MOVE', 'N5', 'Địa điểm へ / に 行きます・来ます・帰ります', 'Địa điểm + へ / に + Động từ di chuyển', 'Đi / đến / trở về địa điểm nào đó', 'Chỉ hướng di chuyển đến một địa điểm. Trợ từ へ đọc là "e" nhấn mạnh hướng đi; に nhấn mạnh đích đến.', 'へ khi làm trợ từ chỉ hướng luôn đọc là "e", không đọc là "he".', 2),
(10, 22, 'N5_GR_02_NI_TIME', 'N5', 'Thời gian に V', 'Mốc thời gian cụ thể + に + Động từ', 'Làm gì vào lúc ...', 'Dùng に sau các mốc thời gian có con số cụ thể (7 giờ, thứ Hai, ngày 5...).', 'KHÔNG dùng に với các từ chỉ thời gian tương đối như 今日, 明日, 昨日, 毎日, 今.', 3),
(11, 22, 'N5_GR_02_DE_PLACE_TOOL', 'N5', 'Nơi chốn で V / Phương tiện で V', 'Địa điểm + で + V / Phương tiện + で + V', 'Làm gì tại nơi nào / bằng phương tiện gì', 'で vừa chỉ địa điểm diễn ra hành động, vừa chỉ phương tiện, công cụ hoặc ngôn ngữ dùng để thực hiện hành động.', 'Rất dễ nhầm với に: hành động diễn ra ở đó dùng で (図書館で勉強します), tồn tại đứng yên dùng に.', 4),
(12, 22, 'N5_GR_02_KARA_MADE', 'N5', '〜から 〜まで', 'Mốc 1 + から + Mốc 2 + まで', 'Từ ... đến ...', 'Chỉ điểm bắt đầu (から) và điểm kết thúc (まで) về thời gian hoặc không gian. Có thể tách dùng riêng từng trợ từ.', 'Đừng nhầm với から mang nghĩa "vì/bởi vì" khi đứng cuối mệnh đề nguyên nhân.', 5),
(13, 22, 'N5_GR_02_ARIMASU_IMASU', 'N5', 'N が あります / います', 'Địa điểm に N が あります / います', 'Ở ... có ...', 'Diễn tả sự tồn tại. あります dùng cho đồ vật, thực vật, sự kiện; います dùng cho người và động vật.', 'Bắt buộc dùng trợ từ が trước あります/います, và trợ từ に cho nơi chốn (không dùng で).', 6),
(14, 22, 'N5_GR_02_TO_YA', 'N5', 'N1 と N2 / N1 や N2', 'N1 + と + N2 / N1 + や + N2 (+ など)', 'N1 và N2 (đầy đủ) / N1, N2... (liệt kê ví dụ)', 'と liệt kê toàn bộ các đối tượng; や liệt kê đại diện vài món tiêu biểu (thường đi kèm など).', 'と không dùng để nối hai mệnh đề động từ ở cấp độ N5.', 7),

-- Group 23: Động từ thể ます & Đề nghị, mong muốn (7)
(15, 23, 'N5_GR_03_MASU_TENSE', 'N5', 'V-ます / ません / ました / ませんでした', 'Động từ bỏ ます + ます/ません/ました/ませんでした', 'Chia 4 thì lịch sự cơ bản', 'Hệ thống đuôi lịch sự của động từ tiếng Nhật: hiện tại-tương lai khẳng định (ます), phủ định (ません), quá khứ khẳng định (ました), quá khứ phủ định (ませんでした).', 'Tiếng Nhật không có thì tương lai riêng: dùng ます kèm trạng từ chỉ tương lai như 明日.', 1),
(16, 23, 'N5_GR_03_MASHOU', 'N5', 'V-ましょう / V-ましょうか', 'V(bỏ ます) + ましょう(か)', 'Hãy cùng làm ... / Để tôi giúp ... nhé?', 'V-ましょう dùng rủ rê người nghe cùng làm. Thêm か (ましょうか) dùng khi ngỏ ý làm giúp ai đó.', 'Lưu ý không dùng ましょう để từ chối; khi mời lịch sự hơn thì dùng ませんか.', 2),
(17, 23, 'N5_GR_03_MASENKA', 'N5', 'V-ませんか', 'V(bỏ ます) + ませんか', 'Bạn có muốn cùng ... không?', 'Câu mời rủ lịch sự và tôn trọng ý kiến đối phương hơn so với ましょう.', 'Khi đồng ý lời mời V-ませんか, đáp bằng 「ええ、そうしましょう」 hoặc 「いいですね」.', 3),
(18, 23, 'N5_GR_03_TAI', 'N5', 'V-たいです', 'V(bỏ ます) + たいです', 'Muốn làm ...', 'Diễn tả mong muốn của bản thân người nói. Chia giống tính từ đuôi い (たくないです / たかったです). Tân ngữ có thể dùng が hoặc を.', 'Không dùng trực tiếp V-たいです để hỏi mong muốn của cấp trên, hay gán cho ngôi thứ 3.', 4),
(19, 23, 'N5_GR_03_HOSHII', 'N5', 'N が ほしいです', 'Danh từ + が + ほしいです', 'Muốn có N', 'Diễn tả mong muốn sở hữu một đồ vật hoặc sự việc nào đó. Chia phủ định giống tính từ đuôi い: ほしくないです.', 'Chỉ dùng với danh từ (muốn đồ vật), không ghép trực tiếp sau động từ (sai: 食べるほしい).', 5),
(20, 23, 'N5_GR_03_NI_IKU', 'N5', 'Địa điểm へ N / V(ます) に 行きます', 'Địa điểm + へ + [V(bỏ ます) / N] + に + 行きます/来ます', 'Đi đâu để làm gì', 'Diễn tả mục đích của việc di chuyển (đi, đến, về).', 'Trước に phải bỏ đuôi ます của động từ (VD: 食べに行きます, không dùng 食べますに行きます).', 6),
(21, 23, 'N5_GR_03_GA_SUKI_JOUZU', 'N5', 'N が 好き / 上手 / 分かります', 'N + が + 好きです / 上手です / 分かります', 'Thích / Giỏi / Hiểu N', 'Các tính từ/động từ chỉ sở thích, năng lực, tri giác ở tiếng Nhật dùng trợ từ が đánh dấu đối tượng.', 'Lỗi kinh điển của người Việt là dùng を thay vì が (sai: 日本語を好きです).', 7),

-- Group 24: Tính từ đuôi い / な & So sánh (7)
(22, 24, 'N5_GR_04_I_ADJ', 'N5', 'Tính từ đuôi い (Chia thì & Bổ nghĩa)', 'A-い / A-くない / A-かった / A-くなかった', 'Chia tính từ đuôi い', 'Tính từ đuôi い giữ nguyên い khi đứng trước danh từ. Khi chia phủ định/quá khứ: bỏ い thêm くない / かった / くなかった.', 'Từ いい (tốt) chia bất quy tắc từ よい: よくない, よかった, よくなかった.', 1),
(23, 24, 'N5_GR_04_NA_ADJ', 'N5', 'Tính từ đuôi な (Chia thì & Bổ nghĩa)', 'A-な + N / A + です・じゃありません・でした', 'Chia tính từ đuôi な', 'Khi đứng trước bổ nghĩa danh từ phải thêm な (VD: 静かな町). Khi đứng cuối câu thì bỏ な và chia giống danh từ.', 'Chú ý những từ tận cùng là い nhưng là tính từ đuôi な như きれい(な), 嫌い(な), 有名(な).', 2),
(24, 24, 'N5_GR_04_TOTEMO_AMARI', 'N5', 'とても / あまり 〜ない', 'とても + Khẳng định / あまり + Phủ định', 'Rất ... / Không ... lắm', 'Phó từ chỉ mức độ. とても luôn đi với thể khẳng định; あまり đi với thể phủ định mang nghĩa "không ... lắm".', 'Không dùng あまり đi với câu khẳng định mang nghĩa tích cực ở N5.', 3),
(25, 24, 'N5_GR_04_YORI_HOU_GA', 'N5', 'A は B より 〜です', 'A + は + B + より + Tính từ + です', 'A thì ... hơn B', 'Mẫu câu so sánh giữa hai đối tượng A và B. Có thể đổi vị trí dùng B より A のほうが.', 'Không dịch ngược thành A より B: đối tượng đứng ngay trước より luôn là mốc bị so sánh (kém hơn).', 4),
(26, 24, 'N5_GR_04_DOCCHI_HOU_GA', 'N5', 'A と B と どちらが 〜ですか', 'A + と + B + と + どちらが + 〜ですか / 〜のほうが', 'Giữa A và B, cái nào ... hơn?', 'Dùng để hỏi lựa chọn so sánh giữa 2 đối tượng. Câu trả lời dùng 〜のほうが.', 'Trong văn nói thân mật どちら hay rút gọn thành どっち.', 5),
(27, 24, 'N5_GR_04_ICHIBAN', 'N5', '〜の中で 〜が一番 〜です', 'Phạm vi + の中で + Đối tượng + が一番 + 〜です', 'Trong ..., ... là ... nhất', 'So sánh bậc nhất trong một tập hợp từ 3 đối tượng trở lên. Từ để hỏi tương ứng là 何/どこ/だれ/いつ が一番.', 'Sau từ để hỏi bắt buộc dùng が (何がいちばん), không dùng は.', 6),
(28, 24, 'N5_GR_04_DONNA', 'N5', 'どんな + N', 'どんな + Danh từ + ですか', 'N như thế nào? / Loại N nào?', 'Hỏi về tính chất, đặc điểm hoặc thể loại của một danh từ.', 'Phân biệt với どう (hỏi cảm nhận/tình trạng đứng độc lập không đi trước danh từ).', 7),

-- Group 25: Thể て (Te-form) & Giao tiếp thiết yếu (7)
(29, 25, 'N5_GR_05_TE_KUDASAI', 'N5', 'V-てください', 'Động từ thể て + ください', 'Xin hãy làm ...', 'Đưa ra lời yêu cầu, đề nghị hoặc hướng dẫn lịch sự cho người nghe.', 'Đừng quên quy tắc chia thể て của động từ nhóm 1 (い・ち・り->って, み・び・に->んで, き->いて, ぎ->いで, し->して).', 1),
(30, 25, 'N5_GR_05_TE_MO_II', 'N5', 'V-てもいいです(か)', 'Động từ thể て + もいいです(か)', 'Làm ... cũng được / Cho phép tôi ... nhé?', 'Dùng để xin phép hoặc cho phép ai đó làm một hành động.', 'Khi từ chối lịch sự câu hỏi 〜てもいいですか, tránh nói thẳng だめです mà dùng ちょっと… hoặc てはいけません.', 2),
(31, 25, 'N5_GR_05_TE_WA_IKEMASEN', 'N5', 'V-てはいけません', 'Động từ thể て + はいけません', 'Không được phép làm ...', 'Diễn tả quy định, điều cấm đoán không được thực hiện.', 'Chữ は trong てはいけません đọc là "wa".', 3),
(32, 25, 'N5_GR_05_TE_IMASU', 'N5', 'V-ています', 'Động từ thể て + います', 'Đang làm ... / Trạng thái duy trì', 'Vừa diễn tả hành động đang diễn ra tại thời điểm nói, vừa chỉ thói quen lặp lại hoặc trạng thái nghề nghiệp/hôn nhân (結婚しています, 住んでいます).', 'Động từ 知っています (biết) luôn dùng ở thể ています khi muốn nói "tôi biết".', 4),
(33, 25, 'N5_GR_05_TE_KARA', 'N5', 'V1-てから、V2', 'V1(thể て) + から + V2', 'Sau khi làm V1 thì làm V2', 'Nhấn mạnh trình tự thời gian: hành động V1 hoàn tất xong mới thực hiện tiếp V2.', 'Không dùng から này với danh từ (với danh từ phải dùng N のあとで).', 5),
(34, 25, 'N5_GR_05_TE_CHAIN', 'N5', 'V1-て、V2-て、V3', 'V1(て)、V2(て)、V3', 'Làm V1, rồi V2, rồi V3', 'Liệt kê các hành động xảy ra liên tiếp theo trình tự thời gian. Thì của cả câu quyết định ở động từ cuối cùng.', 'Không chia quá khứ ở các động từ thể て đứng giữa câu.', 6),
(35, 25, 'N5_GR_05_ADJ_TE_KUTE', 'N5', 'A-くて / N・Aな で (Nối tính từ)', 'Aい(bỏ い)くて / Aな・N + で', '... và ... (nối hai tính từ/danh từ)', 'Dùng để nối nhiều tính từ hoặc danh từ cùng chiều tính chất trong một câu (VD: 安くて美味しい).', 'Tránh dùng と để nối hai tính từ (sai: 安いと美味しい).', 7),

-- Group 26: Thể ない, Thể từ điển, Thể た & Câu phức (7)
(36, 26, 'N5_GR_06_NAIDE_KUDASAI', 'N5', 'V-ないでください', 'Động từ thể ない + でください', 'Xin đừng làm ...', 'Đề nghị, nhắc nhở lịch sự đối phương không làm một việc gì đó.', 'Động từ nhóm 1 kết thúc bằng う đổi sang わ trước ない (VD: 買わない, không phải 買あない).', 1),
(37, 26, 'N5_GR_06_NAKEREBA', 'N5', 'V-なければなりません', 'V(bỏ ない) + なければなりません', 'Phải làm ...', 'Diễn tả nghĩa vụ hoặc sự cần thiết phải làm một việc gì đó.', 'Chú ý bỏ đuôi い của thể ない trước khi ghép ければなりません.', 2),
(38, 26, 'N5_GR_06_NAKUTEMO_II', 'N5', 'V-なくてもいいです', 'V(bỏ ない) + なくてもいいです', 'Không cần làm ... cũng được', 'Diễn tả việc không bắt buộc phải thực hiện hành động nào đó.', 'Đây là dạng phủ định nghĩa của なければなりません (không phải なくてはいけません).', 3),
(39, 26, 'N5_GR_06_KOTO_GA_DEKIRU', 'N5', 'V-ることができます / N ができます', '[V(thể từ điển) + こと / N] + ができます', 'Có thể làm ...', 'Diễn tả khả năng làm được việc gì đó hoặc khả năng được phép thực hiện tại nơi nào.', 'Động từ đứng trước こと phải chia về thể từ điển (nguyên dạng), không dùng thể ます.', 4),
(40, 26, 'N5_GR_06_TA_KOTO_GA_ARU', 'N5', 'V-たことがあります', 'Động từ thể た + ことがあります', 'Đã từng làm ...', 'Nói về trải nghiệm, kinh nghiệm từng có trong quá khứ (ít nhất một lần).', 'Không dùng cho việc mới làm hôm qua/sáng nay (khi đó dùng thì quá khứ bình thường ました).', 5),
(41, 26, 'N5_GR_06_TARI_TARI', 'N5', 'V1-たり V2-たり します', 'V1(thể た)り + V2(thể た)り + します', 'Làm lúc thì V1, lúc thì V2', 'Liệt kê một vài hành động tiêu biểu không theo thứ tự bắt buộc (trái với thể て nối theo trình tự).', 'Luôn kết thúc cụm bằng します (hoặc しました nếu ở quá khứ), không bỏ します.', 6),
(42, 26, 'N5_GR_06_TO_OMOIMASU_KARA', 'N5', '〜と思います / 〜から (Lý do)', 'Thể thông thường + と思います / Mệnh đề lý do + から', 'Tôi nghĩ rằng ... / Vì ... nên ...', 'Thể thông thường (普通形) kết hợp と思います để nêu suy nghĩ cá nhân; から đứng sau mệnh đề nguyên nhân.', 'Trước と思います với tính từ な hoặc danh từ phải thêm だ (VD: 綺麗だと思います).', 7);

INSERT INTO jlpt_grammar_examples (grammar_point_id, japanese_text, reading_text, vietnamese_translation, display_order) VALUES
(1, '私は学生です。', 'わたしはがくせいです。', 'Tôi là sinh viên.', 1),
(1, '田中さんは会社員です。', 'たなかさんはかいしゃいんです。', 'Anh Tanaka là nhân viên công ty.', 2),
(2, '私は医者じゃありません。', 'わたしはいしゃじゃありません。', 'Tôi không phải là bác sĩ.', 1),
(2, '今日は休みではありません。', 'きょうはやすみではありません。', 'Hôm nay không phải ngày nghỉ.', 2),
(3, 'あなたは学生ですか。', 'あなたはがくせいですか。', 'Bạn là học sinh phải không?', 1),
(3, 'これは日本語の本ですか。', 'これはにほんごのほんですか。', 'Đây là sách tiếng Nhật phải không?', 2),
(4, 'これは私の辞書です。', 'これはわたしのじしょです。', 'Đây là cuốn từ điển của tôi.', 1),
(4, '姉は大学の先生です。', 'あねはだいがくのせんせいです。', 'Chị gái tôi là giảng viên đại học.', 2),
(5, 'これはコーヒーです。', 'これはコーヒーです。', 'Cái này là cà phê.', 1),
(5, 'あれは図書館です。', 'あれはとしょかんです。', 'Kia là thư viện.', 2),
(6, 'この本はとても面白いです。', 'このほんはとてもおもしろいです。', 'Quyển sách này rất thú vị.', 1),
(6, 'あの人は誰ですか。', 'あのひとはだれですか。', 'Người kia là ai vậy?', 2),
(7, '私もベトナム人です。', 'わたしもベトナムじんです。', 'Tôi cũng là người Việt Nam.', 1),
(7, '兄も会社員です。', 'あにもかいしゃいんです。', 'Anh trai tôi cũng là nhân viên công ty.', 2),

(8, '毎朝パンと卵を食べます。', 'まいあさパンとたまごをたべます。', 'Mỗi sáng tôi ăn bánh mì và trứng.', 1),
(8, '図書館で日本語の本を読みます。', 'としょかんでにほんごのほんをよみます。', 'Tôi đọc sách tiếng Nhật ở thư viện.', 2),
(9, '来週、友達と東京へ行きます。', 'らいしゅう、ともだちととうきょうへいきます。', 'Tuần sau tôi sẽ đi Tokyo cùng bạn.', 1),
(9, '午後五時に家へ帰ります。', 'ごごごじにいえへかえります。', 'Tôi về nhà lúc 5 giờ chiều.', 2),
(10, '毎日朝六時に起きます。', 'まいにちあさろくじにおきます。', 'Mỗi ngày tôi thức dậy lúc 6 giờ sáng.', 1),
(10, '日曜日に公園へ行きます。', 'にちようびにこうえんへいきます。', 'Tôi đi công viên vào Chủ Nhật.', 2),
(11, '教室で日本語を勉強します。', 'きょうしつでにほんごをべんきょうします。', 'Tôi học tiếng Nhật ở phòng học.', 1),
(11, '毎日電車で会社に行きます。', 'まいにちでんしゃでかいしゃにいきます。', 'Mỗi ngày tôi đi làm bằng tàu điện.', 2),
(12, '銀行は九時から三時までです。', 'ぎんこうはくじからさんじまでです。', 'Ngân hàng làm việc từ 9 giờ đến 3 giờ.', 1),
(12, '家から駅まで歩いて十分かかります。', 'いえからえきまであるいてじゅっぷんかかります。', 'Từ nhà đến ga đi bộ mất 10 phút.', 2),
(13, '机の上にノートがあります。', 'つくえのうえにノートがあります。', 'Trên bàn có quyển vở.', 1),
(13, '部屋の中に猫がいます。', 'へやのなかにねこがいます。', 'Trong phòng có con mèo.', 2),
(14, '朝ご飯にパンと牛乳を買いました。', 'あさごはんにパンとぎゅうにゅうをかいました。', 'Tôi đã mua bánh mì và sữa cho bữa sáng.', 1),
(14, '机の上に辞書や鉛筆などがあります。', 'つくえのうえにじしょやえんぴつなどがあります。', 'Trên bàn có từ điển, bút chì,...', 2),

(15, '昨日、友達と映画を見ました。', 'きのう、ともだちとえいがをみました。', 'Hôm qua tôi đã xem phim với bạn.', 1),
(15, '昨日の夜、テレビを見ませんでした。', 'きのうのよる、テレビをみませんでした。', 'Tối qua tôi đã không xem TV.', 2),
(16, '一緒に昼ご飯を食べましょう。', 'いっしょにひるごはんをたべましょう。', 'Chúng ta hãy cùng ăn trưa nào.', 1),
(16, '荷物を持ちましょうか。', 'にもつをもちましょうか。', 'Để tôi xách hành lý giúp bạn nhé?', 2),
(17, '明日、一緒に公園へ行きませんか。', 'あした、いっしょにこうえんへいきませんか。', 'Ngày mai bạn có muốn đi công viên cùng tôi không?', 1),
(17, 'ちょっとお茶を飲みませんか。', 'ちょっとおちゃをのみませんか。', 'Uống chút trà không bạn?', 2),
(18, '疲れたので、早く寝たいです。', 'つかれたので、はやくねたいです。', 'Vì mệt rồi nên tôi muốn đi ngủ sớm.', 1),
(18, '日本へ行って、富士山を見たいです。', 'にほんへいって、ふじさんをみたいです。', 'Tôi muốn đến Nhật và ngắm núi Phú Sĩ.', 2),
(19, '私は新しい自転車がほしいです。', 'わたしはあたらしいじてんしゃがほしいです。', 'Tôi muốn có một chiếc xe đạp mới.', 1),
(19, '今は時間がほしいです。', 'いまはじかんがほしいです。', 'Bây giờ tôi muốn có thời gian.', 2),
(20, 'スーパーへ野菜を買いに行きます。', 'スーパーへやさいをかいにいきます。', 'Tôi đi siêu thị để mua rau.', 1),
(20, '喫茶店へコーヒーを飲みに行きませんか。', 'きっさてんへコーヒーをのみにいきませんか。', 'Đi quán cà phê uống cà phê không?', 2),
(21, '私は日本の音楽が大好きです。', 'わたしはにほんのおんがくがだいすきです。', 'Tôi rất thích âm nhạc Nhật Bản.', 1),
(21, '田中さんは英語がよく分かります。', 'たなかさんはえいごがよくわかります。', 'Anh Tanaka hiểu rất rõ tiếng Anh.', 2),

(22, '昨日のテストは難しくなかったです。', 'きのうのテストはむずかしくなかったです。', 'Bài kiểm tra hôm qua không khó.', 1),
(22, '今日は天気がよかったです。', 'きょうはてんきがよかったです。', 'Hôm nay thời tiết đã rất đẹp.', 2),
(23, 'この部屋は静かできれいです。', 'このへやはしずかできれいです。', 'Căn phòng này yên tĩnh và sạch đẹp.', 1),
(23, '昨日はあまり暇じゃありませんでした。', 'きのうはあまりひまじゃありませんでした。', 'Hôm qua tôi không rảnh lắm.', 2),
(24, 'このラーメンはとても美味しいです。', 'このラーメンはとてもおいしいです。', 'Món ramen này rất ngon.', 1),
(24, '私の部屋はあまり広くないです。', 'わたしのへやはあまりひろくないです。', 'Phòng của tôi không rộng lắm.', 2),
(25, '東京は大阪より大きいです。', 'とうきょうはおおさかよりおおきいです。', 'Tokyo lớn hơn Osaka.', 1),
(25, '飛行機は電車より速いです。', 'ひこうきはでんしゃよりはやいです。', 'Máy bay nhanh hơn tàu điện.', 2),
(26, '肉と魚とどちらが好きですか。', 'にくとさかなとどちらがすきですか。', 'Giữa thịt và cá bạn thích món nào hơn?', 1),
(26, '魚のほうが好きです。', 'さかなのほうがすきです。', 'Tôi thích cá hơn.', 2),
(27, '季節の中で春が一番好きです。', 'きせつのなかではるがいちばんすきです。', 'Trong các mùa tôi thích mùa xuân nhất.', 1),
(27, '日本で富士山が一番高い山です。', 'にほんでふじさんがいちばんたかいやまです。', 'Ở Nhật núi Phú Sĩ là ngọn núi cao nhất.', 2),
(28, '日本はどんな国ですか。', 'にほんはどんなくにですか。', 'Nhật Bản là đất nước như thế nào?', 1),
(28, 'どんな音楽が好きですか。', 'どんなおんがくがすきですか。', 'Bạn thích thể loại nhạc nào?', 2),

(29, 'すみません、ゆっくり話してください。', 'すみません、ゆっくりはなしてください。', 'Xin lỗi, hãy nói chậm một chút ạ.', 1),
(29, 'ここに名前を書いてください。', 'ここになまえをかいてください。', 'Xin hãy viết tên vào đây.', 2),
(30, 'ここで写真を撮ってもいいですか。', 'ここでしゃしんをとってもいいですか。', 'Tôi chụp ảnh ở đây có được không?', 1),
(30, '窓を開けてもいいですよ。', 'まどをあけてもいいですよ。', 'Bạn mở cửa sổ cũng được nhé.', 2),
(31, 'この部屋に入ってはいけません。', 'このへやにはいってはいけません。', 'Không được phép vào căn phòng này.', 1),
(31, '図書館で電話をかけてはいけません。', 'としょかんででんわをかけてはいけません。', 'Không được gọi điện thoại trong thư viện.', 2),
(32, '今、友達と図書館で勉強しています。', 'いま、ともだちととしょかんでべんきょうしています。', 'Bây giờ tôi đang học cùng bạn ở thư viện.', 1),
(32, '私はハノイに住んでいます。', 'わたしはハノイにすんでいます。', 'Tôi đang sống ở Hà Nội.', 2),
(33, 'ご飯を食べてから、薬を飲みます。', 'ごはんをたべてから、くすりをのみます。', 'Sau khi ăn cơm xong, tôi uống thuốc.', 1),
(33, '仕事が終わってから、すぐ家に帰ります。', 'しごとがおわってから、すぐいえにかえります。', 'Sau khi xong việc, tôi về nhà ngay.', 2),
(34, '朝起きて、顔を洗って、朝ご飯を食べます。', 'あさおきて、かおをあらって、あさごはんをたべます。', 'Sáng thức dậy, rửa mặt rồi ăn sáng.', 1),
(34, '駅で電車を降りて、学校へ歩きます。', 'えきででんしゃをおりて、がっこうへあるきます。', 'Tôi xuống tàu ở ga rồi đi bộ đến trường.', 2),
(35, 'あの店は安くて美味しいです。', 'あのみせはやすくておいしいです。', 'Quán kia vừa rẻ vừa ngon.', 1),
(35, '父は親切で元気な人です。', 'ちちはしんせつでげんきなひとです。', 'Bố tôi là người tốt bụng và khỏe mạnh.', 2),

(36, '部屋の中でタバコを吸わないでください。', 'へやのなかでタバコをすわないでください。', 'Xin đừng hút thuốc trong phòng.', 1),
(36, '傘を忘れないでくださいね。', 'かさをわすれないでくださいね。', 'Đừng quên mang ô đấy nhé.', 2),
(37, '明日テストがあるので、今夜勉強しなければなりません。', 'あしたテストがあるので、こんやべんきょうしなければなりません。', 'Vì mai có bài kiểm tra nên tối nay tôi phải học bài.', 1),
(37, '九時までに学校へ行かなければなりません。', 'くじまでにがっこうへいかなければなりません。', 'Tôi phải đến trường trước 9 giờ.', 2),
(38, '明日は休みですから、早く起きなくてもいいです。', 'あしたはやすみですから、はやくおきなくてもいいです。', 'Vì mai là ngày nghỉ nên không cần dậy sớm cũng được.', 1),
(38, '靴を脱がなくてもいいですよ。', 'くつをぬがなくてもいいですよ。', 'Không cần cởi giày cũng được ạ.', 2),
(39, '私は日本語を少し話すことができます。', 'わたしはにほんごをすこしはなすことができます。', 'Tôi có thể nói tiếng Nhật một chút.', 1),
(39, 'ここで自転車を借りることができますか。', 'ここでじてんしゃをかりることができますか。', 'Ở đây có thể thuê xe đạp không ạ?', 2),
(40, '私は日本へ行ったことがあります。', 'わたしはにほんへいったことがあります。', 'Tôi đã từng đi Nhật Bản rồi.', 1),
(40, '納豆を食べたことがありますか。', 'なっとうをたべたことがありますか。', 'Bạn đã từng ăn natto bao giờ chưa?', 2),
(41, '日曜日は本を読んだり、音楽を聞いたりします。', 'にちようびはほんをよんだり、おんがくをきいたりします。', 'Chủ nhật tôi lúc thì đọc sách, lúc thì nghe nhạc.', 1),
(41, '休みの日は友達に会ったり、映画を見たりしました。', 'やすみのひはともだちにあったり、えいがをみたりしました。', 'Ngày nghỉ tôi đã đi gặp bạn, xem phim,...', 2),
(42, '明日は雨が降ると思います。', 'あしたはあめがふると思います。', 'Tôi nghĩ ngày mai trời sẽ mưa.', 1),
(42, '時間がありませんから、タクシーで行きましょう。', 'じかんがありませんから、タクシーでいきましょう。', 'Vì không có thời gian nên hãy đi bằng taxi nhé.', 2);

-- ========================================================
-- 6. Seed 30 Curated N5 Grammar Quiz Questions (Topics 21..26)
-- ========================================================
INSERT INTO jlpt_quiz_questions (topic_id, question_text, question_reading, option_a, option_b, option_c, option_d, correct_option, explanation, display_order) VALUES
-- Topic 21
(21, 'わたし（　）ベトナム人です。', 'わたし（　）ベトナムじんです。', 'は', 'を', 'へ', 'で', 0, 'Trợ từ は đánh dấu chủ đề của câu giới thiệu「私は〜です」.', 1),
(21, '（　）は私の辞書です。（đồ vật ở gần người nghe）', '（　）はわたしのじしょです。', 'これ', 'それ', 'あれ', 'この', 1, 'Vật ở gần người nghe dùng đại từ それ; この phải đi kèm danh từ.', 2),
(21, '（　）本はとても面白いです。', '（　）ほんはとてもおもしろいです。', 'これ', 'それ', 'この', 'あれ', 2, 'Đứng ngay trước danh từ 本 phải dùng định từ chỉ định この/その/あの.', 3),
(21, '田中さんは医者（　）。（không phải là）', 'たなかさんはいしゃ（　）。', 'ですか', 'じゃありません', 'の', 'です', 1, 'Phủ định lịch sự của danh từ là 「じゃありません」.', 4),
(21, '私も学生です。山田さん（　）学生です。', 'わたしもがくせいです。やまださん（　）がくせいです。', 'は', 'の', 'も', 'を', 2, 'Trợ từ も mang nghĩa "cũng", thay thế cho は khi có điểm giống nhau.', 5),

-- Topic 22
(22, '毎朝パン（　）食べます。', 'まいあさパン（　）たべます。', 'に', 'で', 'を', 'へ', 2, 'を đánh dấu tân ngữ trực tiếp chịu tác động của động từ 食べます.', 1),
(22, '図書館（　）日本語を勉強します。', 'としょかん（　）にほんごをべんきょうします。', 'で', 'に', 'へ', 'を', 0, 'で chỉ địa điểm diễn ra hành động (học tập tại thư viện).', 2),
(22, '部屋の中に猫（　）います。', 'へやのなかにねこ（　）います。', 'を', 'が', 'は', 'で', 1, 'Mẫu câu tồn tại dùng trợ từ が: 「〜に〜がいます」.', 3),
(22, '毎日朝六時（　）起きます。', 'まいにちあさろくじ（　）おきます。', 'で', 'を', 'に', 'へ', 2, 'に đứng sau mốc thời gian cụ thể có con số (6 giờ); 毎日 không dùng に.', 4),
(22, '明日、学校（　）行きます。（hướng đi）', 'あした、がっこう（　）いきます。', 'を', 'で', 'から', 'へ', 3, 'Động từ di chuyển 行きます đi với trợ từ chỉ hướng へ (đọc là "e") hoặc に.', 5),

-- Topic 23
(23, '昨日、家で映画を（　）。', 'きのう、いえでえいがを（　）。', '見ます', '見ました', '見ましょう', '見たい', 1, 'Có trạng từ 昨日 (hôm qua) nên động từ phải chia ở thì quá khứ 見ました.', 1),
(23, '明日、一緒に公園へ行き（　）か。（mời rủ lịch sự）', 'あした、いっしょにこうえんへいき（　）か。', 'ます', 'ました', 'ません', 'ましょう', 2, 'Mẫu câu mời rủ lịch sự là 「V-ませんか」.', 2),
(23, '私は日本へ（　）たいです。', 'わたしはにほんへ（　）たいです。', '行く', '行き', '行って', '行った', 1, 'Cấu trúc mong muốn lấy động từ bỏ ます ghép với たいです -> 行きたいです.', 3),
(23, '私は新しい車（　）ほしいです。', 'わたしはあたらしいくるま（　）ほしいです。', 'を', 'に', 'で', 'が', 3, 'Mẫu mong muốn đồ vật là 「Danh từ が ほしいです」.', 4),
(23, '私は日本の音楽（　）好きです。', 'わたしはにほんのおんがく（　）すきです。', 'が', 'を', 'へ', 'で', 0, 'Tính từ chỉ sở thích 好き đi với trợ từ が.', 5),

-- Topic 24
(24, '昨日のテストは（　）です。（không khó）', 'きのうのテストは（　）です。', '難しいくない', '難しくなかった', '難しない', '難しいじゃありません', 1, 'Quá khứ phủ định của tính từ đuôi い: bỏ い thêm くなかった.', 1),
(24, '京都は（　）町です。（yên tĩnh）', 'きょうとは（　）まちです。', '静か', '静かい', '静かな', '静かだ', 2, '静か là tính từ đuôi な nên khi bổ nghĩa cho danh từ 町 phải thêm な.', 2),
(24, 'この部屋は（　）広くないです。（không rộng lắm）', 'このへやは（　）ひろくないです。', 'とても', 'いちばん', 'あまり', 'どちら', 2, 'Phó từ あまり đi với thể phủ định mang nghĩa "không ... lắm".', 3),
(24, '新幹線は電車（　）速いです。', 'しんかんせんはでんしゃ（　）はやいです。', 'より', 'から', 'まで', 'のほうが', 0, 'A は B より tính từ: dùng より sau đối tượng làm mốc so sánh.', 4),
(24, '季節の中で春（　）一番好きです。', 'きせつのなかではる（　）いちばんすきです。', 'は', 'を', 'で', 'が', 3, 'Mẫu so sánh nhất dùng が trước 一番 và tính từ 好き.', 5),

-- Topic 25
(25, 'すみません、ここに名前を（　）ください。', 'すみません、ここになまえを（　）ください。', '書きます', '書いて', '書く', '書かない', 1, 'Mẫu yêu cầu lịch sự dùng thể て + ください; 書く chia thể て là 書いて.', 1),
(25, '図書館で写真を撮って（　）。（không được phép）', 'としょかんでしゃしんをとって（　）。', 'もいいです', 'ください', 'はいけません', 'います', 2, 'Mẫu cấm đoán là 「V-てはいけません」.', 2),
(25, '今、友達と教室で（　）います。', 'いま、ともだちときょうしつで（　）います。', '勉強し', '勉強して', '勉強する', '勉強した', 1, 'Diễn tả hành động đang diễn ra tại thời điểm nói dùng 「V-ています」.', 3),
(25, 'ご飯を食べて（　）、薬を飲みます。', 'ごはんをたべて（　）、くすりをのみます。', 'から', 'まで', 'より', 'ので', 0, '「V1-てから、V2」 mang nghĩa "sau khi làm V1 thì làm V2".', 4),
(25, 'あの店の料理は（　）美味しいです。（vừa rẻ vừa ngon）', 'あのみせのりょうりは（　）おいしいです。', '安いで', '安いと', '安くて', '安く', 2, 'Nối hai tính từ đuôi い dùng dạng bỏ い thêm くて -> 安くて.', 5),

-- Topic 26
(26, 'ここでタバコを（　）ください。（xin đừng hút）', 'ここでタバコを（　）ください。', '吸って', '吸う', '吸わないで', '吸わなくて', 2, 'Mẫu câu đề nghị đừng làm là 「V-ないでください」.', 1),
(26, '明日は休みですから、早く（　）もいいです。', 'あしたはやすみですから、はやく（　）もいいです。', '起きなくて', '起きないで', '起きなければ', '起きて', 0, '「V-なくてもいいです」 mang nghĩa "không cần làm cũng được".', 2),
(26, '私は日本語を少し（　）ことができます。', 'わたしはにほんごをすこし（　）ことができます。', '話します', '話して', '話す', '話した', 2, 'Trước ことができます phải dùng động từ thể từ điển (nguyên dạng): 話す.', 3),
(26, '私は日本へ（　）ことがあります。', 'わたしはにほんへ（　）ことがあります。', '行く', '行って', '行き', '行った', 3, 'Diễn tả kinh nghiệm đã từng làm dùng thể た + ことがあります.', 4),
(26, '日曜日は本を（　）、音楽を聞いたりします。', 'にちようびはほんを（　）、おんがくをきいたりします。', '読んで', '読んだり', '読むと', '読んだら', 1, 'Liệt kê hành động tiêu biểu dùng cặp 「V1-たり、V2-たりします」.', 5);
