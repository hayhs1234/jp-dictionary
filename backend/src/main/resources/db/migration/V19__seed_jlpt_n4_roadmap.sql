-- ========================================================
-- Migration V19: Seed Complete JLPT N4 Roadmap Data
-- - 8 Vocabulary Topics (180 N4 entries: 35 existing + 145 curated)
-- - 8 Kanji Groups (132 genuine N4 Kanji, distinct from N5 set)
-- - 7 Grammar Functional Groups (48 N4 patterns, 96 examples, 35 quiz questions)
-- ========================================================

SET NAMES utf8mb4;

-- ========================================================
-- 1. Seed JLPT N4 Topics (Vocab 31..38, Kanji 41..48, Grammar 51..57)
-- ========================================================
INSERT INTO jlpt_topics (id, code, jlpt_level, skill_type, title, description, display_order, estimated_minutes, is_published) VALUES
-- Vocabulary Topics (31..38)
(31, 'N4_VOCAB_01', 'N4', 'VOCAB', 'Giao tiếp, Quan hệ xã hội & Cảm xúc', 'Từ vựng giao tiếp tự nhiên, lời hứa, cảm ơn, xin lỗi và biểu đạt cảm xúc N4.', 1, 20, TRUE),
(32, 'N4_VOCAB_02', 'N4', 'VOCAB', 'Công việc, Công sở & Kế hoạch', 'Từ vựng môi trường làm việc, cuộc họp, dự định tương lai và báo cáo.', 2, 20, TRUE),
(33, 'N4_VOCAB_03', 'N4', 'VOCAB', 'Trường học, Thi cử & Tri thức', 'Từ vựng về nghiên cứu, bài thi, giải thích, văn phạm và kỹ năng học tập.', 3, 20, TRUE),
(34, 'N4_VOCAB_04', 'N4', 'VOCAB', 'Du lịch, Giao thông & Địa điểm', 'Từ vựng đi lại, sân bay, đặt phòng, địa danh công cộng và chỉ đường.', 4, 20, TRUE),
(35, 'N4_VOCAB_05', 'N4', 'VOCAB', 'Đời sống, Nhà cửa & Mua sắm', 'Sinh hoạt trong gia đình, đồ đạc, thiết bị điện, giá cả và giao dịch.', 5, 20, TRUE),
(36, 'N4_VOCAB_06', 'N4', 'VOCAB', 'Sức khỏe, Cơ thể & Văn hóa Nhật', 'Bộ phận cơ thể, bệnh tật, khám bác sĩ, thói quen và nét văn hóa Nhật Bản.', 6, 20, TRUE),
(37, 'N4_VOCAB_07', 'N4', 'VOCAB', 'Tính từ & Phó từ N4 thường gặp', 'Các tính từ miêu tả mức độ, tính cách và phó từ nối ý quan trọng trong đề N4.', 7, 25, TRUE),
(38, 'N4_VOCAB_08', 'N4', 'VOCAB', 'Động từ N4 mở rộng (Tự – Tha động từ)', 'Các động từ N4 cốt lõi và cặp tự động từ – tha động từ hay xuất hiện trong bài thi.', 8, 25, TRUE),

-- Kanji Groups (41..48)
(41, 'N4_KANJI_01', 'N4', 'KANJI', 'Con người, Gia đình & Xã hội', 'Chữ Hán về anh chị em, bản thân, thành viên, thế hệ và vai trò trong xã hội.', 1, 20, TRUE),
(42, 'N4_KANJI_02', 'N4', 'KANJI', 'Tâm lý, Suy nghĩ & Phẩm chất', 'Nhóm Kanji bộ Tâm/Ngôn diễn tả suy nghĩ, ý định, tính cách và đánh giá.', 2, 20, TRUE),
(43, 'N4_KANJI_03', 'N4', 'KANJI', 'Cơ thể, Sức khỏe & Đời sống', 'Chữ Hán về thân thể, bệnh viện, thuốc men, bữa ăn, vay mượn và nhà cửa.', 3, 20, TRUE),
(44, 'N4_KANJI_04', 'N4', 'KANJI', 'Học tập, Thi cử & Tri thức', 'Chữ Hán về học hành, giảng dạy, nghiên cứu, câu hỏi, đáp án và chữ viết.', 4, 20, TRUE),
(45, 'N4_KANJI_05', 'N4', 'KANJI', 'Du lịch, Địa điểm & Giao thông', 'Chữ Hán về nhà ga, vận chuyển, đi bộ, dừng lại, vùng đất và công trình.', 5, 25, TRUE),
(46, 'N4_KANJI_06', 'N4', 'KANJI', 'Công việc, Giao dịch & Kinh tế', 'Chữ Hán về công ty, nghề nghiệp, xây dựng, mua bán, ngân hàng và chất lượng.', 6, 25, TRUE),
(47, 'N4_KANJI_07', 'N4', 'KANJI', 'Tự nhiên, Màu sắc & Sinh vật', 'Chữ Hán về gió, biển lớn, ánh sáng, màu sắc cơ bản và các loài vật quen thuộc.', 7, 20, TRUE),
(48, 'N4_KANJI_08', 'N4', 'KANJI', 'Hành động, Biến đổi & Khái niệm N4', 'Chữ Hán chỉ bắt đầu, kết thúc, chuyển động, âm thanh và các động tác N4.', 8, 25, TRUE),

-- Grammar Groups (51..57)
(51, 'N4_GRAMMAR_01', 'N4', 'GRAMMAR', 'Khả năng, Dự định & Thói quen mới', 'Thể khả năng, dự định つもり・予定, biến đổi ようになる và thói quen ようにする.', 1, 25, TRUE),
(52, 'N4_GRAMMAR_02', 'N4', 'GRAMMAR', 'Lời khuyên, Mệnh lệnh, Chuẩn bị & Phỏng đoán', 'Lời khuyên ほうがいい, phỏng đoán かもしれない・はず, mệnh lệnh và làm sẵn ておく.', 2, 25, TRUE),
(53, 'N4_GRAMMAR_03', 'N4', 'GRAMMAR', 'Câu điều kiện & Nghịch lý (たら・ば・と・なら・のに)', 'Phân biệt chuẩn 4 mẫu điều kiện tiếng Nhật cùng liên từ nhượng bộ ても・のに・ので.', 3, 30, TRUE),
(54, 'N4_GRAMMAR_04', 'N4', 'GRAMMAR', 'Cho – Nhận & Nhờ vả lịch sự', 'Phân biệt hướng cho – nhận あげる・もらう・くれる và mẫu nhờ vả ていただけませんか.', 4, 25, TRUE),
(55, 'N4_GRAMMAR_05', 'N4', 'GRAMMAR', 'Trích dẫn, Định ngữ & Thời điểm', 'Trích dẫn と言いました, mệnh đề bổ nghĩa danh từ, câu hỏi lồng và diễn biến thời gian.', 5, 25, TRUE),
(56, 'N4_GRAMMAR_06', 'N4', 'GRAMMAR', 'Tự – Tha động từ, Trạng thái & Tính chất', 'Kết quả duy trì てある, xu hướng ていく・てくる, dễ/khó やすい・にくい và すぎる.', 6, 25, TRUE),
(57, 'N4_GRAMMAR_07', 'N4', 'GRAMMAR', 'Bị động, Sai khiến, Mục đích & Kính ngữ', 'Thể bị động られる, sai khiến させる, phân biệt ために・ように và kính ngữ sơ trung cấp.', 7, 30, TRUE);

-- ========================================================
-- 2. Insert 145 Curated N4 Dictionary Entries (ID-agnostic)
-- ========================================================
CREATE TEMPORARY TABLE tmp_n4_vocab_seed (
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

INSERT INTO tmp_n4_vocab_seed VALUES
-- Topic 31: Giao tiếp, Quan hệ xã hội & Cảm xúc (16 new + 6 existing = 22)
('N4-101', 31, 7, 201, 'お礼', 'KANJI', 'おれい', 'orei', '0', 'n (Danh từ)', 'NOUN', 'Lời cảm ơn, quà đáp lễ', 'lời cảm ơn, sự đáp lễ', 'gratitude, thanks', 'lời cảm ơn, đáp lễ', 'Hay dùng trong cụm お礼を言う (nói lời cảm ơn).', '先生にお礼を言いました。', 'せんせいにおれいをいいました。', 'Tôi đã nói lời cảm ơn với thầy giáo.', 'I expressed my thanks to the teacher.'),
('N4-102', 31, 8, 202, '挨拶', 'KANJI', 'あいさつ', 'aisatsu', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Lời chào hỏi, phát biểu ngắn', 'chào hỏi', 'greeting', 'chào hỏi', 'Danh từ có thể ghép する thành động từ chào hỏi.', '朝、近所の人に挨拶します。', 'あさ、きんじょのひとにあいさつします。', 'Buổi sáng tôi chào hỏi người hàng xóm.', 'In the morning, I greet my neighbors.'),
('N4-103', 31, 9, 203, '返事', 'KANJI', 'へんじ', 'henji', '3', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Lời hồi âm, trả lời', 'trả lời, hồi âm', 'reply, answer', 'câu trả lời, hồi âm', 'Phân biệt với 答え (đáp án bài tập); 返事 là hồi âm lời gọi/tin nhắn.', 'メールの返事をすぐ書きました。', 'メールのへんじをすぐかきました。', 'Tôi đã viết thư trả lời email ngay.', 'I wrote a reply to the email right away.'),
('N4-104', 31, 10, 204, '相談', 'KANJI', 'そうだん', 'soudan', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Trao đổi, bàn bạc, xin lời khuyên', 'bàn bạc, tham khảo ý kiến', 'consultation, discussion', 'bàn bạc, xin tư vấn', 'Dùng trợ từ に với người mình hỏi ý kiến: 先生に相談する.', '将来のことを親に相談しました。', 'しょうらいのことをおやにそうだんしました。', 'Tôi đã bàn bạc chuyện tương lai với bố mẹ.', 'I consulted my parents about my future.'),
('N4-105', 31, 11, 205, '招待', 'KANJI', 'しょうたい', 'shoutai', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Mời tham dự tiệc, sự kiện', 'mời (tiệc, sự kiện)', 'invitation', 'mời (tham dự)', 'Khác với 誘う (rủ đi chơi thân mật), 招待 trang trọng hơn.', '結婚式に友達を招待しました。', 'けっこんしきにともだちをしょうたいしました。', 'Tôi đã mời bạn đến dự lễ cưới.', 'I invited my friend to the wedding.'),
('N4-106', 31, 12, 206, '紹介', 'KANJI', 'しょうかい', 'shoukai', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Giới thiệu người, đồ vật, địa điểm', 'giới thiệu', 'introduction', 'giới thiệu', 'Mẫu quen thuộc: 自己紹介 (tự giới thiệu bản thân).', '日本の友達を妹に紹介しました。', 'にほんのともだちをいもうとにしょうかいしました。', 'Tôi đã giới thiệu người bạn Nhật với em gái.', 'I introduced my Japanese friend to my younger sister.'),
('N4-107', 31, 13, 207, '謝る', 'KANJI', 'あやまる', 'ayamaru', '3', 'v5r (Động từ nhóm 1)', 'VERB', 'Xin lỗi ai đó về lỗi lầm', 'xin lỗi', 'to apologize', 'xin lỗi', 'Dùng trợ từ に trước người nhận lời xin lỗi.', '遅刻したので、先生に謝りました。', 'ちこくしたので、せんせいにあやまりました。', 'Vì đến muộn nên tôi đã xin lỗi thầy.', 'Because I was late, I apologized to the teacher.'),
('N4-108', 31, 14, 208, '褒める', 'KANJI', 'ほめる', 'homeru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Khen ngợi, tán dương', 'khen ngợi', 'to praise', 'khen ngợi', 'Hay xuất hiện ở thể bị động N4: 先生に褒められました.', 'テストでいい点を取って、母に褒められました。', 'テストでいいてんをとって、ははにほめられました。', 'Đạt điểm cao bài kiểm tra nên tôi được mẹ khen.', 'I got a good score on the test and was praised by my mother.'),
('N4-109', 31, 15, 209, '叱る', 'KANJI', 'しかる', 'shikaru', '0', 'v5r (Động từ nhóm 1)', 'VERB', 'La mắng, quở trách', 'mắng, la rầy', 'to scold', 'mắng, la', 'Hay xuất hiện ở thể bị động: 叱られる (bị mắng).', '宿題を忘れて、先生に叱られました。', 'しゅくだいをわすれて、せんせいにしかられました。', 'Vì quên bài tập về nhà nên tôi bị thầy mắng.', 'Because I forgot my homework, I was scolded by the teacher.'),
('N4-110', 31, 16, 210, '笑う', 'KANJI', 'わらう', 'warau', '0', 'v5u (Động từ nhóm 1)', 'VERB', 'Cười vui hoặc cười nhạo', 'cười', 'to laugh, to smile', 'cười', 'Động từ nhóm 1 chia thể て là 笑って.', 'みんなで楽しく笑いました。', 'みんなでたのしくわらいました。', 'Mọi người đã cùng cười rất vui vẻ.', 'Everyone laughed happily together.'),
('N4-111', 31, 17, 211, '泣く', 'KANJI', 'なく', 'naku', '0', 'v5k (Động từ nhóm 1)', 'VERB', 'Khóc vì buồn hoặc cảm động', 'khóc', 'to cry', 'khóc', 'Phát âm giống 鳴く (chim/thú kêu).', '悲しい映画を見て泣いてしまいました。', 'かなしいえいがをみてないてしまいました。', 'Xem bộ phim buồn nên tôi đã bật khóc mất.', 'I watched a sad movie and ended up crying.'),
('N4-112', 31, 18, 212, '怒る', 'KANJI', 'おこる', 'okoru', '2', 'v5r (Động từ nhóm 1)', 'VERB', 'Tức giận, nổi nóng', 'tức giận', 'to get angry', 'tức giận', 'Không nhầm với 起こる (xảy ra - viết khác Kanji).', '約束を守らなかったので、友達が怒りました。', 'やくそくをまもらなかったので、ともだちがおこりました。', 'Vì không giữ lời hứa nên bạn tôi đã giận.', 'Because I did not keep my promise, my friend got angry.'),
('N4-113', 31, 19, 213, '喜ぶ', 'KANJI', 'よろこぶ', 'yorokobu', '3', 'v5b (Động từ nhóm 1)', 'VERB', 'Vui mừng, hân hoan', 'vui mừng', 'to be delighted', 'vui mừng', 'Hay dùng để miêu tả cảm xúc của người khác (Khác với 嬉しい).', '合格の知らせを聞いて、家族みんなが喜びました。', 'ごうかくのしらせをきいて、かぞくみんながよろこびました。', 'Nghe tin đỗ kỳ thi, cả gia đình đều vui mừng.', 'Hearing the news of passing, the whole family rejoiced.'),
('N4-114', 31, 20, 214, '心配', 'KANJI', 'しんぱい', 'shinpai', '0', 'n, adj-na, vs (Danh từ / Tính từ な / Động từ)', 'NOUN,VERB,ADJECTIVE', 'Lo lắng, bận tâm', 'lo lắng', 'worry, concern', 'lo lắng', 'Dùng với する: 心配しないでください (Xin đừng lo).', '一人暮らしの母のことが心配です。', 'ひとりぐらしのははのことがしんぱいです。', 'Tôi lo lắng cho mẹ đang sống một mình.', 'I am worried about my mother living alone.'),
('N4-115', 31, 21, 215, '安心', 'KANJI', 'あんしん', 'anshin', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Yên tâm, nhẹ nhõm', 'an tâm, yên tâm', 'relief, peace of mind', 'yên tâm', 'Trái nghĩa trực tiếp với 心配 (lo lắng).', '無事に着いたと聞いて安心しました。', 'ぶじについたときいてあんしんしました。', 'Nghe tin bạn đã đến nơi bình an tôi thấy yên tâm rồi.', 'I was relieved to hear you arrived safely.'),
('N4-116', 31, 22, 216, 'びっくり', 'KANA', 'びっくり', 'bikkuri', '3', 'adv, vs (Phó từ / Động từ suru)', 'ADVERB,VERB', 'Giật mình, ngạc nhiên đột ngột', 'giật mình, ngạc nhiên', 'to be surprised', 'giật mình, ngạc nhiên', 'Tương đương với 驚く nhưng mang sắc thái văn nói tự nhiên hơn.', '大きな音がしてびっくりしました。', 'おおきなおとがしてびっくりしました。', 'Có tiếng động lớn làm tôi giật mình.', 'There was a loud noise and I was surprised.'),

-- Topic 32: Công việc, Công sở & Kế hoạch (18 new + 4 existing = 22)
('N4-117', 32, 5, 217, '会議', 'KANJI', 'かいぎ', 'kaigi', '1', 'n (Danh từ)', 'NOUN', 'Cuộc họp, hội nghị', 'cuộc họp', 'meeting, conference', 'cuộc họp', 'Cụm hay gặp: 会議を開く (tổ chức họp), 会議に出席する.', '午後二時から大切な会議があります。', 'ごごにじからたいせつなかいぎがあります。', 'Từ 2 giờ chiều có cuộc họp quan trọng.', 'There is an important meeting starting at 2 p.m.'),
('N4-118', 32, 6, 218, '社長', 'KANJI', 'しゃちょう', 'shachou', '0', 'n (Danh từ)', 'NOUN', 'Giám đốc công ty', 'giám đốc công ty', 'company president', 'giám đốc công ty', 'Cấp trên cao hơn 部長 (trưởng phòng) và 課長 (tổ trưởng).', '社長は今、海外に出張しています。', 'しゃちょうはいま、かいがいにしゅっちょうしています。', 'Giám đốc hiện đang đi công tác nước ngoài.', 'The company president is on a business trip abroad now.'),
('N4-119', 32, 7, 219, '部長', 'KANJI', 'ぶちょう', 'buchou', '0', 'n (Danh từ)', 'NOUN', 'Trưởng phòng / Trưởng bộ phận', 'trưởng phòng', 'department manager', 'trưởng phòng', 'Không thêm さん sau chức danh khi đã gọi kèm tên (VD: 田中部長).', '分からないことがあったら、部長に聞いてください。', 'わからないことがあったら、ぶちょうにきいてください。', 'Nếu có điều gì không hiểu hãy hỏi trưởng phòng nhé.', 'If there is anything you do not understand, please ask the manager.'),
('N4-120', 32, 8, 220, '事務所', 'KANJI', 'じむしょ', 'jimusho', '2', 'n (Danh từ)', 'NOUN', 'Văn phòng làm việc', 'văn phòng', 'office', 'văn phòng', 'Nơi xử lý công việc hành chính trong công ty hoặc tổ chức.', '書類は事務所の机の上に置いてあります。', 'しょるいはじむしょのつくえのうえにおいてあります。', 'Tài liệu đã được đặt trên bàn trong văn phòng.', 'The documents are placed on the office desk.'),
('N4-121', 32, 9, 221, 'アルバイト', 'KANA', 'アルバイト', 'arubaito', '3', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Công việc làm thêm bán thời gian', 'việc làm thêm', 'part-time job', 'việc làm thêm', 'Thường viết tắt trong văn nói là バイト.', '週末にコンビニでアルバイトをしています。', 'しゅうまつにコンビニでアルバイトをしています。', 'Cuối tuần tôi đang làm thêm ở cửa hàng tiện lợi.', 'I work part-time at a convenience store on weekends.'),
('N4-122', 32, 10, 222, '予定', 'KANJI', 'よてい', 'yotei', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Dự định, lịch trình đã lên kế hoạch', 'dự định, lịch trình', 'plan, schedule', 'dự định, lịch trình', 'Dùng trong mẫu ngữ pháp N4: 〜予定です (dự kiến sẽ...).', '来月、日本へ出張する予定です。', 'らいげつ、にほんへしゅっちょうするよていです。', 'Tháng sau tôi dự kiến sẽ đi công tác Nhật Bản.', 'I plan to go on a business trip to Japan next month.'),
('N4-123', 32, 11, 223, '計画', 'KANJI', 'けいかく', 'keikaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Kế hoạch chi tiết', 'kế hoạch', 'plan, project', 'kế hoạch', 'Cụm quen thuộc: 計画を立てる (lập kế hoạch).', '夏休みの旅行の計画を立てています。', 'なつやすみのりょこうのけいかくをたてています。', 'Tôi đang lên kế hoạch cho chuyến du lịch kỳ nghỉ hè.', 'I am making plans for the summer vacation trip.'),
('N4-124', 32, 12, 224, '用事', 'KANJI', 'ようじ', 'youji', '0', 'n (Danh từ)', 'NOUN', 'Việc bận, công chuyện cần giải quyết', 'việc bận, công việc riêng', 'errand, business', 'việc bận, việc riêng', 'Dùng khi từ chối khéo: 今日はちょっと用事があって…', '午後から用事があるので、先に帰ります。', 'ごごからようじがあるので、さきにかえります。', 'Từ chiều tôi có việc bận nên xin phép về trước.', 'I have an errand in the afternoon, so I will leave early.'),
('N4-125', 32, 13, 225, '残業', 'KANJI', 'ざんぎょう', 'zangyou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Làm thêm giờ, tăng ca', 'làm thêm giờ, tăng ca', 'overtime work', 'tăng ca, làm thêm giờ', 'Từ ghép: 残 (còn lại) + 業 (nghiệp/công việc).', '忙しい時は毎日二時間ぐらい残業します。', 'いそがしいときはまいにちにじかんぐらいざんぎょうします。', 'Lúc bận rộn mỗi ngày tôi tăng ca khoảng 2 tiếng.', 'When busy, I work overtime for about two hours a day.'),
('N4-126', 32, 14, 226, '出張', 'KANJI', 'しゅっちょう', 'shucchou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Đi công tác', 'đi công tác', 'business trip', 'đi công tác', 'Chú ý biến âm nhỏ っ: しゅっちょう.', '先週、大阪へ三日間出張しました。', 'せんしゅう、おおさかへみっかかんしゅっちょうしました。', 'Tuần trước tôi đã đi công tác Osaka 3 ngày.', 'Last week, I went on a three-day business trip to Osaka.'),
('N4-127', 32, 15, 227, '受付', 'KANJI', 'うけつけ', 'uketsuke', '0', 'n (Danh từ)', 'NOUN', 'Quầy lễ tân, tiếp tân', 'quầy lễ tân', 'reception desk', 'lễ tân, quầy tiếp nhận', 'Có ở công ty, bệnh viện, khách sạn.', '会社に着いたら、まず受付で名前を書いてください。', 'かいしゃについたら、まずうけつけでなまえをかいてください。', 'Khi đến công ty, trước hết hãy ghi tên ở quầy lễ tân.', 'When you arrive at the company, please write your name at reception first.'),
('N4-128', 32, 16, 228, '工場', 'KANJI', 'こうじょう', 'koujou', '3', 'n (Danh từ)', 'NOUN', 'Nhà máy, công xưởng sản xuất', 'nhà máy, công xưởng', 'factory, plant', 'nhà máy', 'Chú ý cách đọc こうじょう (không đọc là こうば trong văn chuẩn).', 'この工場では自動車を作っています。', 'このこうじょうではじどうしゃをつくっています。', 'Tại nhà máy này người ta đang sản xuất ô tô.', 'Cars are manufactured at this factory.'),
('N4-129', 32, 17, 229, '貿易', 'KANJI', 'ぼうえき', 'boueki', '0', 'n (Danh từ)', 'NOUN', 'Thương mại quốc tế, xuất nhập khẩu', 'thương mại, ngoại thương', 'foreign trade', 'thương mại (ngoại thương)', 'Hay đi cùng 会社: 貿易会社 (công ty thương mại).', '兄は貿易の会社で働いています。', 'あにはぼうえきのかいしゃではたらいています。', 'Anh trai tôi đang làm việc tại một công ty thương mại.', 'My older brother works at a trading company.'),
('N4-130', 32, 18, 230, 'コンピュータ', 'KANA', 'コンピュータ', 'konpyuuta', '3', 'n (Danh từ)', 'NOUN', 'Máy tính, máy vi tính', 'máy vi tính', 'computer', 'máy tính', 'Cũng thường dùng パソコン cho máy tính cá nhân.', '仕事で毎日コンピュータを使います。', 'しごとでまいにちコンピュータをつかいます。', 'Tôi sử dụng máy tính hằng ngày trong công việc.', 'I use a computer every day at work.'),
('N4-131', 32, 19, 231, 'ワープロ', 'KANA', 'ワープロ', 'waapuro', '0', 'n (Danh từ)', 'NOUN', 'Phần mềm/máy xử lý văn bản', 'trình soạn thảo văn bản', 'word processor', 'máy soạn thảo văn bản', 'Từ vựng truyền thống vẫn hay xuất hiện trong giáo trình Minna/N4.', 'レポートはワープロで打ちました。', 'レポートはワープロでうちました。', 'Bản báo cáo đã được tôi đánh máy bằng trình soạn thảo.', 'I typed the report on a word processor.'),
('N4-132', 32, 20, 232, '経済', 'KANJI', 'けいざい', 'keizai', '1', 'n (Danh từ)', 'NOUN', 'Kinh tế, nền kinh tế', 'kinh tế', 'economy, economics', 'kinh tế', 'Chữ 済 viết gọn theo Tân tự thể.', '大学で日本の経済を勉強しています。', 'だいがくでにほんのけいざいをべんきょうしています。', 'Tôi đang học kinh tế Nhật Bản tại trường đại học.', 'I am studying Japanese economics at university.'),
('N4-133', 32, 21, 233, '技術', 'KANJI', 'ぎじゅつ', 'gijutsu', '1', 'n (Danh từ)', 'NOUN', 'Kỹ thuật, công nghệ', 'kỹ thuật, công nghệ', 'technology, skill', 'kỹ thuật, công nghệ', 'Ghép với 者 thành 技術者 (kỹ sư / kỹ thuật viên).', '日本の科学技術はとても進んでいます。', 'にほんのかがくぎじゅつはとてもすすんでいます。', 'Khoa học kỹ thuật của Nhật Bản rất tiên tiến.', 'Japanese science and technology are very advanced.'),
('N4-134', 32, 22, 234, 'アルバイト先', 'KANJI', 'アルバイトさき', 'arubaito saki', '4', 'n (Danh từ)', 'NOUN', 'Nơi làm thêm', 'chỗ làm thêm', 'part-time workplace', 'nơi làm thêm', 'Hậu tố 先 chỉ địa điểm đối tác/nơi đến làm.', 'アルバイト先で新しい友達ができました。', 'アルバイトさきであたらしいともだちができました。', 'Tôi đã kết được bạn mới ở chỗ làm thêm.', 'I made a new friend at my part-time workplace.'),

-- Topic 33: Trường học, Thi cử & Tri thức (17 new + 5 existing = 22)
('N4-135', 33, 6, 235, '試験', 'KANJI', 'しけん', 'shiken', '2', 'n (Danh từ)', 'NOUN', 'Kỳ thi, bài thi chính thức', 'kỳ thi, bài kiểm tra', 'examination', 'kỳ thi', 'Mẫu hay gặp: 試験を受ける (dự thi), 試験に合格する (đỗ kỳ thi).', '来週の月曜日に日本語の試験があります。', 'らいしゅうのげつようびににほんごのしけんがあります。', 'Thứ Hai tuần sau có kỳ thi tiếng Nhật.', 'There is a Japanese exam next Monday.'),
('N4-136', 33, 7, 236, '予習', 'KANJI', 'よしゅう', 'yoshuu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Xem bài trước khi lên lớp', 'chuẩn bị bài trước', 'preparation for lesson', 'soạn bài trước', 'Đối lập với 復習 (ôn tập lại sau giờ học).', '授業の前に新しい言葉を予習しておきます。', 'じゅぎょうのまえにあたらしいことばをよしゅうしておきます。', 'Trước giờ học tôi xem trước các từ mới.', 'I prepare new words before class.'),
('N4-137', 33, 8, 237, '復習', 'KANJI', 'ふくしゅう', 'fukushuu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Ôn tập lại kiến thức đã học', 'ôn tập', 'review', 'ôn tập', 'Cụm: 復習する (ôn bài).', '毎日習った文法を復習しています。', 'まいにちならったぶんぽうをふくしゅうしています。', 'Mỗi ngày tôi đều ôn lại ngữ pháp đã học.', 'I review the grammar I learned every day.'),
('N4-138', 33, 9, 238, '発音', 'KANJI', 'はつおん', 'hatsuon', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Cách phát âm tiếng nói', 'phát âm', 'pronunciation', 'phát âm', 'Chữ 発 + 音.', '日本語の発音はとても綺麗ですね。', 'にほんごのはつおんはとてもきれいですね。', 'Phát âm tiếng Nhật của bạn rất chuẩn đẹp nhỉ.', 'Your Japanese pronunciation is very good.'),
('N4-139', 33, 10, 239, '文法', 'KANJI', 'ぶんぽう', 'bunpou', '0', 'n (Danh từ)', 'NOUN', 'Ngữ pháp ngôn ngữ', 'ngữ pháp', 'grammar', 'ngữ pháp', 'Cấu tạo bởi 文 (câu văn) + 法 (quy tắc).', 'N4の文法はN5より少し複雑です。', 'エヌよんのぶんぽうはエヌごよりすこしふくざつです。', 'Ngữ pháp N4 hơi phức tạp hơn N5 một chút.', 'N4 grammar is a bit more complicated than N5.'),
('N4-140', 33, 11, 240, '意味', 'KANJI', 'いみ', 'imi', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Ý nghĩa của từ, câu, hành động', 'ý nghĩa', 'meaning', 'ý nghĩa', 'Câu hỏi rất hữu ích: これはどういう意味ですか.', 'この漢字の意味を辞書で調べました。', 'このかんじのいみをじしょでしらべました。', 'Tôi đã tra ý nghĩa của chữ Hán này trong từ điển.', 'I looked up the meaning of this kanji in the dictionary.'),
('N4-141', 33, 12, 241, '教育', 'KANJI', 'きょういく', 'kyouiku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Giáo dục, dạy dỗ', 'giáo dục', 'education', 'giáo dục', 'Gặp nhiều trong bài đọc N4.', '子供の教育はとても大切です。', 'こどものきょういくはとてもたいせつです。', 'Việc giáo dục trẻ em rất quan trọng.', 'Children''s education is very important.'),
('N4-142', 33, 13, 242, '研究', 'KANJI', 'けんきゅう', 'kenkyuu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Nghiên cứu chuyên sâu', 'nghiên cứu', 'research', 'nghiên cứu', 'Cụm: 研究室 (phòng thí nghiệm/nghiên cứu).', '大学で日本の歴史を研究しています。', 'だいがくでにほんのれきしをけんきゅうしています。', 'Tôi đang nghiên cứu lịch sử Nhật Bản ở đại học.', 'I am researching Japanese history at university.'),
('N4-143', 33, 14, 243, '卒業', 'KANJI', 'そつぎょう', 'sotsugyou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tốt nghiệp trường học', 'tốt nghiệp', 'graduation', 'tốt nghiệp', 'Dùng trợ từ を: 大学を卒業する (tốt nghiệp đại học).', '来年三月に大学を卒業します。', 'らいねんさんがつにだいがくをそつぎょうします。', 'Tháng 3 năm sau tôi sẽ tốt nghiệp đại học.', 'I will graduate from university next March.'),
('N4-144', 33, 15, 244, '入学', 'KANJI', 'にゅうがく', 'nyuugaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Nhập học vào trường mới', 'nhập học', 'entering a school', 'nhập học', 'Dùng trợ từ に: 大学に入学する.', '四月に日本語学校に入学しました。', 'しがつににほんごがっこうににゅうがくしました。', 'Tháng 4 tôi đã nhập học trường tiếng Nhật.', 'I entered Japanese language school in April.'),
('N4-145', 33, 16, 245, '授業', 'KANJI', 'じゅぎょう', 'jugyou', '1', 'n (Danh từ)', 'NOUN', 'Tiết học, giờ giảng bài', 'tiết học, giờ học', 'class, lesson', 'giờ học, tiết học', 'Nhớ âm trường âm じゅぎょう.', '今日の授業は九時に始まります。', 'きょうのじゅぎょうはくじにはじまります。', 'Tiết học hôm nay bắt đầu lúc 9 giờ.', 'Today''s class starts at 9 o''clock.'),
('N4-146', 33, 17, 246, '講義', 'KANJI', 'こうぎ', 'kougi', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Bài giảng ở bậc đại học', 'bài giảng', 'lecture', 'bài giảng', 'Thường dùng ở đại học nhiều hơn 授業.', '教授の講義はとても分かりやすかったです。', 'きょうじゅのこうぎはとてもわかりやすかったです。', 'Bài giảng của giáo sư rất dễ hiểu.', 'The professor''s lecture was very easy to understand.'),
('N4-147', 33, 18, 247, '作文', 'KANJI', 'さくぶん', 'sakubun', '0', 'n (Danh từ)', 'NOUN', 'Bài văn viết, tập làm văn', 'bài viết, bài văn', 'composition, essay', 'bài tập làm văn', 'Cụm: 作文を書く (viết bài văn).', '夏休みの思い出について作文を書きました。', 'なつやすみのおもいでについてさくぶんをかきました。', 'Tôi đã viết bài văn về kỷ niệm kỳ nghỉ hè.', 'I wrote an essay about summer vacation memories.'),
('N4-148', 33, 19, 248, '翻訳', 'KANJI', 'ほんやく', 'honyaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Biên dịch văn bản, sách báo', 'dịch thuật (văn bản)', 'translation', 'biên dịch', 'Phân biệt với 通訳 (thông dịch nói).', '日本の小説をベトナム語に翻訳したいです。', 'にほんのしょうせつをベトナムごにほんやくしたいです。', 'Tôi muốn dịch tiểu thuyết Nhật sang tiếng Việt.', 'I want to translate Japanese novels into Vietnamese.'),
('N4-149', 33, 20, 249, '会話', 'KANJI', 'かいわ', 'kaiwa', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hội thoại, giao tiếp bằng lời', 'hội thoại', 'conversation', 'hội thoại', 'Chỉ kỹ năng nói chuyện giao tiếp.', '毎日友達と日本語で会話の練習をします。', 'まいにちともだちとにほんごでかいわのれんしゅうをします。', 'Mỗi ngày tôi luyện tập hội thoại tiếng Nhật với bạn.', 'I practice Japanese conversation with my friend every day.'),
('N4-150', 33, 21, 250, '間違い', 'KANJI', 'まちがい', 'machigai', '3', 'n (Danh từ)', 'NOUN', 'Lỗi sai, sự nhầm lẫn', 'lỗi sai, sự nhầm lẫn', 'mistake, error', 'lỗi sai, nhầm lẫn', 'Danh từ hóa từ động từ 間違える (làm sai).', 'レポートの中に漢字の間違いが二つありました。', 'レポートのなかにかんじのまちがいがふたつありました。', 'Trong báo cáo có hai lỗi sai chữ Hán.', 'There were two kanji mistakes in the report.'),
('N4-151', 33, 22, 251, '答え', 'KANJI', 'こたえ', 'kotae', '2', 'n (Danh từ)', 'NOUN', 'Câu trả lời, đáp án', 'đáp án, câu trả lời', 'answer, response', 'đáp án, câu trả lời', 'Động từ tương ứng là 答える (こたえる).', 'この問題の答えが分かりません。', 'このもんだいのこたえがわかりません。', 'Tôi không biết đáp án của câu hỏi này.', 'I do not know the answer to this problem.'),

-- Topic 34: Du lịch, Giao thông & Địa điểm (18 new + 4 existing = 22)
('N4-152', 34, 5, 252, '交通', 'KANJI', 'こうつう', 'koutsuu', '0', 'n (Danh từ)', 'NOUN', 'Giao thông đi lại', 'giao thông', 'traffic, transportation', 'giao thông', 'Cụm hay gặp: 交通が便利だ (giao thông thuận tiện).', 'ここは交通が便利で、住みやすい町です。', 'ここはこうつうがべんりで、すみやすいまちです。', 'Nơi đây giao thông tiện lợi và là thị trấn dễ sống.', 'Transportation is convenient here, making it an easy town to live in.'),
('N4-153', 34, 6, 253, '駐車場', 'KANJI', 'ちゅうしゃじょう', 'chuushajou', '0', 'n (Danh từ)', 'NOUN', 'Bãi đỗ xe ô tô', 'bãi đỗ xe', 'parking lot', 'bãi đỗ xe', 'Hậu tố 場 (じょう) chỉ địa điểm rộng lớn.', 'デパートの地下に広い駐車場があります。', 'デパートのちかにひろいちゅうしゃじょうがあります。', 'Dưới tầng hầm trung tâm thương mại có bãi đỗ xe rộng.', 'There is a spacious parking lot in the department store basement.'),
('N4-154', 34, 7, 254, '乗り換え', 'KANJI', 'のりかえ', 'norikae', '0', 'n (Danh từ)', 'NOUN', 'Việc chuyển tàu, đổi tuyến xe', 'đổi chuyến, chuyển tuyến', 'transfer (trains/buses)', 'chuyển tuyến, đổi tàu', 'Từ động từ 乗り換える (のりかえる).', '新宿駅で山手線に乗り換えてください。', 'しんじゅくえきでやまのてせんにのりかえてください。', 'Xin hãy đổi sang tuyến Yamanote ở ga Shinjuku.', 'Please transfer to the Yamanote Line at Shinjuku Station.'),
('N4-155', 34, 8, 255, '特急', 'KANJI', 'とっきゅう', 'tokkyuu', '0', 'n (Danh từ)', 'NOUN', 'Tàu tốc hành đặc biệt', 'tàu tốc hành', 'limited express train', 'tàu tốc hành', 'Nhanh hơn 急行 (tàu nhanh) và 普通 (tàu thường).', '特急に乗れば、一時間で着きます。', 'とっきゅうにのれば、いちじかんでつきます。', 'Nếu đi tàu tốc hành thì mất 1 tiếng là tới.', 'If you take the limited express, you will arrive in one hour.'),
('N4-156', 34, 9, 256, '急行', 'KANJI', 'きゅうこう', 'kyuukou', '0', 'n (Danh từ)', 'NOUN', 'Tàu nhanh (dừng ít ga hơn tàu thường)', 'tàu nhanh', 'express train', 'tàu nhanh', 'Thường gặp trên bảng điện tử nhà ga Nhật.', '次の急行電車は横浜に止まります。', 'つぎのきゅうこうでんしゃはよこはまにとまります。', 'Chuyến tàu nhanh tiếp theo sẽ dừng ở Yokohama.', 'The next express train stops at Yokohama.'),
('N4-157', 34, 10, 257, '信号', 'KANJI', 'しんごう', 'shingou', '0', 'n (Danh từ)', 'NOUN', 'Đèn tín hiệu giao thông', 'đèn giao thông', 'traffic light, signal', 'đèn giao thông', 'Hay gặp trong hướng dẫn chỉ đường: 二つ目の信号を右へ.', 'あの信号を左に曲がると、駅が見えます。', 'あのしんごうをひだりにまがると、えきがみえます。', 'Rẽ trái ở đèn giao thông kia là sẽ thấy nhà ga.', 'If you turn left at that traffic light, you will see the station.'),
('N4-158', 34, 11, 258, '角', 'KANJI', 'かど', 'kado', '1', 'n (Danh từ)', 'NOUN', 'Góc đường, ngã rẽ', 'góc đường', 'corner', 'góc đường', 'Phân biệt âm đọc khi ghép với từ chỉ sừng/góc nhọn.', '郵便局の角を右へ曲がってください。', 'ゆうびんきょくのかどをみぎへまがってください。', 'Xin hãy rẽ phải ở góc đường chỗ bưu điện.', 'Please turn right at the corner of the post office.'),
('N4-159', 34, 12, 259, '橋', 'KANJI', 'はし', 'hashi', '2', 'n (Danh từ)', 'NOUN', 'Cây cầu bắc qua sông/đường', 'cây cầu', 'bridge', 'cây cầu', 'Âm điệu [2] おだか (phân biệt với 箸 [1] là đôi đũa).', '大きい橋を渡ると、公園があります。', 'おおきいはしをわたると、こうえんがあります。', 'Đi qua cây cầu lớn sẽ thấy công viên.', 'When you cross the big bridge, there is a park.'),
('N4-160', 34, 13, 260, '神社', 'KANJI', 'じんじゃ', 'jinja', '1', 'n (Danh từ)', 'NOUN', 'Đền Thần đạo (Shinto)', 'đền Thần đạo', 'Shinto shrine', 'đền Thần đạo', 'Phân biệt với お寺 (chùa Phật giáo).', 'お正月に家族と神社へお参りに行きました。', 'おしょうがつにかぞくとじんじゃへおまいりにいきました。', 'Vào dịp Tết tôi đã đi lễ đền Thần đạo cùng gia đình.', 'On New Year''s, I went to visit a shrine with my family.'),
('N4-161', 34, 14, 261, 'お寺', 'KANJI', 'おてら', 'otera', '0', 'n (Danh từ)', 'NOUN', 'Ngôi chùa (Phật giáo)', 'ngôi chùa', 'Buddhist temple', 'ngôi chùa', 'Kyoto nổi tiếng với rất nhiều お寺 và 神社.', '京都には古いお寺がたくさんあります。', 'きょうとにはふるいおてらがたくさんあります。', 'Ở Kyoto có rất nhiều ngôi chùa cổ.', 'There are many old temples in Kyoto.'),
('N4-162', 34, 15, 262, '旅館', 'KANJI', 'りょかん', 'ryokan', '0', 'n (Danh từ)', 'NOUN', 'Lữ quán truyền thống kiểu Nhật', 'lữ quán (kiểu Nhật)', 'Japanese-style inn', 'lữ quán kiểu Nhật', 'Có phòng tatami, futon và thường bao gồm bữa ăn tối/sáng.', '温泉の旅館に二泊しました。', 'おんせんのりょかんににはくしました。', 'Tôi đã nghỉ 2 đêm tại lữ quán suối nước nóng.', 'I stayed two nights at a hot spring ryokan.'),
('N4-163', 34, 16, 263, '予約', 'KANJI', 'よやく', 'yoyaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Đặt trước chỗ, vé, phòng, lịch hẹn', 'đặt trước', 'reservation', 'đặt trước', 'Dùng rất phổ biến khi đi du lịch, nhà hàng, bệnh viện.', 'インターネットでホテルを予約しました。', 'インターネットでホテルをよやくしました。', 'Tôi đã đặt trước khách sạn qua Internet.', 'I booked the hotel online.'),
('N4-164', 34, 17, 264, '地図', 'KANJI', 'ちず', 'chizu', '1', 'n (Danh từ)', 'NOUN', 'Bản đồ', 'bản đồ', 'map', 'bản đồ', 'Không nhầm ず với づ.', 'スマホの地図を見ながら駅を探しました。', 'スマホのちずをみながらえきをさがしました。', 'Tôi vừa xem bản đồ trên điện thoại vừa tìm nhà ga.', 'I looked for the station while checking the map on my phone.'),
('N4-165', 34, 18, 265, '案内', 'KANJI', 'あんない', 'annai', '3', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hướng dẫn đường, giới thiệu tham quan', 'hướng dẫn, dẫn đường', 'guidance, showing around', 'hướng dẫn, dẫn đi thăm', 'Cụm: 案内所 (quầy thông tin hướng dẫn).', '友達に東京の有名な場所を案内してもらいました。', 'ともだちにとうきょうのゆうめいなばしょをあんないしてもらいました。', 'Tôi đã được bạn dẫn đi tham quan các địa điểm nổi tiếng ở Tokyo.', 'My friend showed me around famous places in Tokyo.'),
('N4-166', 34, 19, 266, '港', 'KANJI', 'みなと', 'minato', '0', 'n (Danh từ)', 'NOUN', 'Bến cảng tàu biển', 'bến cảng', 'harbor, port', 'bến cảng', 'Âm On là こう (trong 空港 - sân bay).', '港に大きい船が止まっています。', 'みなとにおおきいふねがとまっています。', 'Ở bến cảng có chiếc tàu thủy lớn đang neo đậu.', 'A big ship is docked at the harbor.'),
('N4-167', 34, 20, 267, '地理', 'KANJI', 'ちり', 'chiri', '1', 'n (Danh từ)', 'NOUN', 'Địa lý', 'địa lý', 'geography', 'địa lý', 'Cũng dùng để chỉ thông thuộc đường sá một vùng.', '私は昔から地理が得意です。', 'わたしはむかしからちりがとくいです。', 'Từ xưa tôi đã giỏi môn địa lý.', 'I have been good at geography for a long time.'),
('N4-168', 34, 21, 268, '田舎', 'KANJI', 'いなか', 'inaka', '0', 'n (Danh từ)', 'NOUN', 'Vùng nông thôn, quê hương', 'nông thôn, vùng quê', 'countryside, hometown', 'vùng quê, nông thôn', 'Từ đọc bất quy tắc (jukujikun), cần học thuộc mặt chữ.', 'お盆に田舎へ帰る人が多いです。', 'おぼんにいなかへかえるひとがおおいです。', 'Dịp lễ Obon có rất nhiều người về quê.', 'Many people return to the countryside during Obon.'),
('N4-169', 34, 22, 269, '海外', 'KANJI', 'かいがい', 'kaigai', '1', 'n (Danh từ)', 'NOUN', 'Nước ngoài, hải ngoại', 'nước ngoài', 'overseas, abroad', 'nước ngoài, hải ngoại', 'Đồng nghĩa gần với 外国 (がいこく).', '一度海外で働いてみたいです。', 'いちどかいがいではたらいてみたいです。', 'Tôi muốn thử làm việc ở nước ngoài một lần.', 'I want to try working overseas once.'),

-- Topic 35: Đời sống, Nhà cửa & Mua sắm (20 new + 2 existing = 22)
('N4-170', 35, 3, 270, '台所', 'KANJI', 'だいどころ', 'daidokoro', '4', 'n (Danh từ)', 'NOUN', 'Nhà bếp, phòng bếp', 'nhà bếp', 'kitchen', 'nhà bếp', 'Từ đọc chuyển âm: 所 đọc là どころ.', '母は台所で晩ご飯を作っています。', 'はははだいどころでばんごはんをつくっています。', 'Mẹ tôi đang nấu bữa tối trong bếp.', 'My mother is making dinner in the kitchen.'),
('N4-171', 35, 4, 271, '玄関', 'KANJI', 'げんかん', 'genkan', '1', 'n (Danh từ)', 'NOUN', 'Tiền sảnh, lối vào nhà cởi giày', 'cửa ra vào (chỗ để giày)', 'entranceway', 'tiền sảnh, lối vào nhà', 'Nét văn hóa đặc trưng của nhà Nhật là cởi giày ở 玄関.', '玄関で靴を脱いでください。', 'げんかんでくつをぬいでください。', 'Xin hãy cởi giày ở lối vào.', 'Please take off your shoes at the entranceway.'),
('N4-172', 35, 5, 272, '引っ越し', 'KANJI', 'ひっこし', 'hikkoshi', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Chuyển nhà, dọn sang chỗ ở mới', 'chuyển nhà', 'moving (house)', 'chuyển nhà', 'Động từ là 引っ越す (ひっこす).', '来週、駅の近くのアパートに引っ越します。', 'らいしゅう、えきのちかくのアパートにひっこします。', 'Tuần sau tôi sẽ chuyển đến căn hộ gần nhà ga.', 'Next week, I will move to an apartment near the station.'),
('N4-173', 35, 6, 273, '掃除', 'KANJI', 'そうじ', 'souji', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Dọn dẹp, quét dọn vệ sinh', 'dọn dẹp', 'cleaning', 'dọn dẹp', 'Cụm hay gặp: 掃除機 (máy hút bụi).', '日曜日の朝、部屋を綺麗に掃除しました。', 'にちようびのあさ、へやをきれいにそうじしました。', 'Sáng Chủ nhật tôi đã dọn dẹp phòng thật sạch sẽ.', 'On Sunday morning, I cleaned my room thoroughly.'),
('N4-174', 35, 7, 274, '洗濯', 'KANJI', 'せんたく', 'sentaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Giặt giũ quần áo', 'giặt giũ', 'laundry', 'giặt giũ', 'Cụm hay gặp: 洗濯機 (máy giặt).', '天気がいいので、たくさん洗濯しました。', 'てんきがいいので、たくさんせんたくしました。', 'Vì thời tiết đẹp nên tôi đã giặt rất nhiều đồ.', 'Because the weather was nice, I did a lot of laundry.'),
('N4-175', 35, 8, 275, '家具', 'KANJI', 'かぐ', 'kagu', '1', 'n (Danh từ)', 'NOUN', 'Đồ nội thất gia đình', 'đồ nội thất', 'furniture', 'đồ nội thất', 'Gồm bàn, ghế, tủ, giường,...', '引っ越したばかりなので、まだ家具が少ないです。', 'ひっこしたばかりなので、まだかぐがすくないです。', 'Vì mới chuyển nhà nên đồ nội thất vẫn còn ít.', 'Since I just moved, I still have little furniture.'),
('N4-176', 35, 9, 276, '冷蔵庫', 'KANJI', 'れいぞうこ', 'reizouko', '3', 'n (Danh từ)', 'NOUN', 'Tủ lạnh', 'tủ lạnh', 'refrigerator', 'tủ lạnh', 'Trong đề N4 hay xuất hiện cùng mẫu 〜てあります.', '冷蔵庫の中に冷たい飲み物が入っています。', 'れいぞうこのなかにつめたいのみものがはいっています。', 'Trong tủ lạnh có đồ uống mát.', 'There are cold drinks inside the refrigerator.'),
('N4-177', 35, 10, 277, '電気', 'KANJI', 'でんき', 'denki', '1', 'n (Danh từ)', 'NOUN', 'Điện, đèn điện', 'điện, đèn điện', 'electricity, light', 'điện, đèn điện', 'Đi cùng つける (bật đèn) và 消す (tắt đèn).', '部屋を出る時、必ず電気を消してください。', 'へやをでるとき、かならずでんきをけしてください。', 'Khi ra khỏi phòng nhất định hãy tắt đèn nhé.', 'Please be sure to turn off the light when leaving the room.'),
('N4-178', 35, 11, 278, '布団', 'KANJI', 'ふとん', 'futon', '0', 'n (Danh từ)', 'NOUN', 'Chăn đệm truyền thống Nhật Bản', 'chăn đệm (futon)', 'futon (Japanese bedding)', 'chăn đệm', 'Cụm: 布団を敷く (trải đệm).', '寝る前に布団を敷きます。', 'ねるまえにふとんをしきます。', 'Trước khi ngủ tôi trải đệm futon ra.', 'I lay out the futon before going to bed.'),
('N4-179', 35, 12, 279, '鏡', 'KANJI', 'かがみ', 'kagami', '3', 'n (Danh từ)', 'NOUN', 'Cái gương soi', 'cái gương', 'mirror', 'cái gương', 'Cụm: 鏡を見る (soi gương).', '出かける前に鏡を見て服を直しました。', 'でかけるまえにかがみをみてふくをなおしました。', 'Trước khi ra ngoài tôi soi gương chỉnh lại quần áo.', 'Before going out, I looked in the mirror and fixed my clothes.'),
('N4-180', 35, 13, 280, '鍵', 'KANJI', 'かぎ', 'kagi', '2', 'n (Danh từ)', 'NOUN', 'Chìa khóa, ổ khóa', 'chìa khóa', 'key, lock', 'chìa khóa', 'Cụm cố định: 鍵をかける (khóa cửa).', '家に帰ってから、鍵をなくしたことに気がつきました。', 'いえにかえってから、かぎをなくしたことにきがつきました。', 'Về đến nhà tôi mới nhận ra mình đã làm mất chìa khóa.', 'After returning home, I realized I had lost my key.'),
('N4-181', 35, 14, 281, 'ゴミ', 'KANA', 'ゴミ', 'gomi', '2', 'n (Danh từ)', 'NOUN', 'Rác, rác thải', 'rác', 'trash, garbage', 'rác', 'Cụm: ゴミを出す (đổ rác), ゴミ箱 (thùng rác).', '火曜日の朝は燃えるゴミを出す日です。', 'かようびのあさはもえるゴミをだすひです。', 'Sáng thứ Ba là ngày mang rác đốt được đi đổ.', 'Tuesday morning is the day to put out burnable trash.'),
('N4-182', 35, 15, 282, '値段', 'KANJI', 'ねだん', 'nedan', '0', 'n (Danh từ)', 'NOUN', 'Giá cả, giá tiền hàng hóa', 'giá cả', 'price, cost', 'giá cả', 'Dùng với 高い (đắt) hoặc 安い (rẻ).', 'この店はおしゃれですが、値段が少し高いです。', 'このみせはおしゃれですが、ねだんがすこしたかいです。', 'Cửa hàng này đẹp nhưng giá hơi đắt một chút.', 'This shop is stylish, though the prices are a bit high.'),
('N4-183', 35, 16, 283, 'お釣り', 'KANJI', 'おつり', 'otsuri', '0', 'n (Danh từ)', 'NOUN', 'Tiền thối lại, tiền thừa', 'tiền thừa, tiền thối', 'change (money)', 'tiền thối lại', 'Thường gặp khi thanh toán tại siêu thị/cửa hàng.', '千円払って、二百円のお釣りをもらいました。', 'せんえんはらって、にひゃくえんのおつりをもらいました。', 'Tôi trả 1.000 yên và nhận lại 200 yên tiền thừa.', 'I paid 1,000 yen and received 200 yen in change.'),
('N4-184', 35, 17, 284, '品物', 'KANJI', 'しなもの', 'shinamono', '0', 'n (Danh từ)', 'NOUN', 'Hàng hóa, vật phẩm', 'hàng hóa, món đồ', 'goods, article', 'hàng hóa, đồ vật', 'Trang trọng hơn もの khi nói về sản phẩm ở cửa hàng.', 'このデパートは品物がとても豊富です。', 'このデパートはしなものがとてもほうふです。', 'Trung tâm thương mại này hàng hóa rất phong phú.', 'This department store has a wide variety of goods.'),
('N4-185', 35, 18, 285, '売り場', 'KANJI', 'うりば', 'uriba', '0', 'n (Danh từ)', 'NOUN', 'Quầy bán hàng, khu vực bán', 'quầy hàng', 'sales counter, department', 'quầy bán hàng', 'Ví dụ: 靴売り場 (quầy giày dép), 切符売り場 (quầy bán vé).', 'すみません、ネクタイの売り場は何階ですか。', 'すみません、ネクタイのうりばはなんがいですか。', 'Xin lỗi, quầy bán cà vạt ở tầng mấy vậy ạ?', 'Excuse me, what floor is the necktie section on?'),
('N4-186', 35, 19, 286, '無料', 'KANJI', 'むりょう', 'muryou', '0', 'n (Danh từ)', 'NOUN', 'Miễn phí, không mất tiền', 'miễn phí', 'free of charge', 'miễn phí', 'Trái nghĩa với 有料 (ゆうりょう - có tính phí).', 'この美術館は学生なら入場が無料です。', 'このびじゅつかんはがくせいならにゅうじょうがむりょうです。', 'Bảo tàng mỹ thuật này nếu là học sinh thì được miễn phí vé vào cửa.', 'Admission to this museum is free for students.'),
('N4-187', 35, 20, 287, '割引', 'KANJI', 'わりびき', 'waribiki', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Giảm giá theo phần trăm/tỷ lệ', 'giảm giá, chiết khấu', 'discount', 'giảm giá', 'Ví dụ: 二割引き (giảm 20%), 学割 (giảm giá cho sinh viên).', 'タイムセールで三十パーセント割引でした。', 'タイムセールでさんじゅっパーセントわりびきでした。', 'Trong giờ vàng đã được giảm giá 30%.', 'It was 30 percent off during the time sale.'),
('N4-188', 35, 21, 288, 'プレゼント', 'KANA', 'プレゼント', 'purezento', '2', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Món quà tặng', 'quà tặng', 'present, gift', 'quà tặng', 'Thường đi cùng mẫu cho – nhận あげる・もらう.', '誕生日に友達から素敵なプレゼントをもらいました。', 'たんじょうびにともだちからすてきなプレゼントをもらいました。', 'Vào ngày sinh nhật tôi nhận được món quà tuyệt vời từ bạn.', 'I received a wonderful present from my friend on my birthday.'),
('N4-189', 35, 22, 289, 'お土産', 'KANJI', 'おみやげ', 'omiyage', '0', 'n (Danh từ)', 'NOUN', 'Quà lưu niệm / đặc sản mang về sau chuyến đi', 'quà lưu niệm', 'souvenir', 'quà lưu niệm', 'Từ đọc đặc biệt (jukujikun). Rất quan trọng trong văn hóa Nhật.', '旅行のお土産に有名なお菓子を買いました。', 'りょこうのおみやげにゆうめいなおかしをかいました。', 'Tôi đã mua bánh kẹo nổi tiếng làm quà du lịch.', 'I bought famous sweets as a souvenir from my trip.'),

-- Topic 36: Sức khỏe, Cơ thể & Văn hóa Nhật Bản (20 new + 2 existing = 22)
('N4-190', 36, 3, 290, '体', 'KANJI', 'からだ', 'karada', '0', 'n (Danh từ)', 'NOUN', 'Cơ thể, sức khỏe thể chất', 'cơ thể', 'body, health', 'cơ thể', 'Cụm hay gặp: 体に気をつける (giữ gìn sức khỏe).', '寒い日が続きますので、お体に気をつけてください。', 'さむいひがつづきますので、おからだにきをつけてください。', 'Những ngày lạnh còn kéo dài nên xin hãy giữ gìn sức khỏe.', 'Cold days are continuing, so please take care of yourself.'),
('N4-191', 36, 4, 291, '頭', 'KANJI', 'あたま', 'atama', '3', 'n (Danh từ)', 'NOUN', 'Cái đầu / trí óc', 'cái đầu', 'head', 'đầu', 'Cụm: 頭がいい (thông minh), 頭が痛い (đau đầu).', '朝から頭が痛くて、会社を休みました。', 'あさからあたまがいたくて、かいしゃをやすみました。', 'Từ sáng tôi bị đau đầu nên đã xin nghỉ làm.', 'I had a headache since morning, so I took the day off from work.'),
('N4-192', 36, 5, 292, '顔', 'KANJI', 'かお', 'kao', '0', 'n (Danh từ)', 'NOUN', 'Khuôn mặt', 'khuôn mặt', 'face', 'khuôn mặt', 'Cụm: 顔を洗う (rửa mặt), 顔色が悪い (sắc mặt kém).', '朝起きてすぐに顔を洗いました。', 'あさおきてすぐにかおをあらいました。', 'Sáng thức dậy tôi rửa mặt ngay.', 'I washed my face right after waking up in the morning.'),
('N4-193', 36, 6, 293, '歯', 'KANJI', 'は', 'ha', '1', 'n (Danh từ)', 'NOUN', 'Răng', 'răng', 'tooth, teeth', 'răng', 'Cụm cố định: 歯を磨く (đánh răng), 歯医者 (nha sĩ).', 'ご飯を食べた後で、いつも歯を磨きます。', 'ごはんをたべたあとで、いつもはをみがきます。', 'Sau khi ăn cơm tôi luôn đánh răng.', 'I always brush my teeth after eating.'),
('N4-194', 36, 7, 294, '熱', 'KANJI', 'ねつ', 'netsu', '2', 'n (Danh từ)', 'NOUN', 'Cơn sốt / nhiệt độ', 'cơn sốt', 'fever, heat', 'sốt, nhiệt', 'Cụm: 熱がある (bị sốt), 熱を測る (đo nhiệt độ).', '昨日から三十八度の熱があります。', 'きのうからさんじゅうはちどのねつがあります。', 'Từ hôm qua tôi bị sốt 38 độ.', 'I have had a 38-degree fever since yesterday.'),
('N4-195', 36, 8, 295, '薬', 'KANJI', 'くすり', 'kusuri', '0', 'n (Danh từ)', 'NOUN', 'Thuốc chữa bệnh', 'thuốc', 'medicine', 'thuốc', 'Động từ đi kèm luôn là 飲む (uống thuốc).', '食後にこの薬を一回二錠飲んでください。', 'しょくごにこのくすりをいっかいにじょうのんでください。', 'Sau bữa ăn xin hãy uống 2 viên thuốc này mỗi lần.', 'Please take two tablets of this medicine after meals.'),
('N4-196', 36, 9, 296, '病気', 'KANJI', 'びょうき', 'byouki', '0', 'n (Danh từ)', 'NOUN', 'Bệnh tật, ốm đau', 'bệnh tật', 'illness, disease', 'bệnh tật', 'Cụm: 病気になる (bị bệnh), 病気が治る (khỏi bệnh).', '無理をして働くと、病気になりますよ。', 'むりをしてはたらくと、びょうきになりますよ。', 'Nếu làm việc quá sức thì sẽ bị ốm đấy.', 'If you overwork yourself, you will get sick.'),
('N4-197', 36, 10, 297, '風邪', 'KANJI', 'かぜ', 'kaze', '0', 'n (Danh từ)', 'NOUN', 'Bệnh cảm cúm, cảm lạnh', 'cảm cúm, cảm lạnh', 'cold (illness)', 'cảm lạnh, cảm cúm', 'Cụm cố định: 風邪を引く (bị cảm).', '風邪を引いたので、今日は早く寝ます。', 'かぜをひいたので、きょうははやくねます。', 'Vì bị cảm nên hôm nay tôi sẽ đi ngủ sớm.', 'Since I caught a cold, I will go to bed early today.'),
('N4-198', 36, 11, 298, '怪我', 'KANJI', 'けが', 'kega', '2', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Vết thương, chấn thương', 'vết thương, bị thương', 'injury', 'chấn thương, bị thương', 'Thường viết Hiragana hoặc Katakana trong N4: けがをする.', 'サッカーをしていて、足に怪我をしました。', 'サッカーをしていて、あしにけがをしました。', 'Khi đang chơi bóng đá tôi bị chấn thương ở chân.', 'I injured my leg while playing soccer.'),
('N4-199', 36, 12, 299, '具合', 'KANJI', 'ぐあい', 'guai', '0', 'n (Danh từ)', 'NOUN', 'Tình trạng sức khỏe hoặc máy móc', 'tình trạng, trạng thái', 'condition, state', 'tình trạng (sức khỏe)', 'Cụm: 具合が悪い (cảm thấy không khỏe trong người).', '朝から具合が悪いので、病院へ行きます。', 'あさからぐあいがわるいので、びょういんへいきます。', 'Vì từ sáng người không khỏe nên tôi đi bệnh viện.', 'Since I have been feeling unwell since morning, I am going to the hospital.'),
('N4-200', 36, 13, 300, '入院', 'KANJI', 'にゅういん', 'nyuuin', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Nhập viện điều trị', 'nhập viện', 'hospitalization', 'nhập viện', 'Trái nghĩa với 退院 (たいいん - xuất viện).', '祖父は先週から病院に入院しています。', 'そふはせんしゅうからびょういんににゅういんしています。', 'Ông tôi đã nhập viện từ tuần trước.', 'My grandfather has been hospitalized since last week.'),
('N4-201', 36, 14, 301, '退院', 'KANJI', 'たいいん', 'taiin', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Xuất viện sau khi khỏi bệnh', 'ra viện, xuất viện', 'leaving hospital', 'xuất viện', 'Cụm: 退院祝い (quà mừng xuất viện).', '病気が治って、来週退院できることになりました。', 'びょうきがなおって、らいしゅうたいいんできることになりました。', 'Bệnh đã khỏi nên tuần sau tôi có thể xuất viện rồi.', 'My illness healed, and it was decided I can leave the hospital next week.'),
('N4-202', 36, 15, 302, 'お祭り', 'KANJI', 'おまつり', 'omatsuri', '0', 'n (Danh từ)', 'NOUN', 'Lễ hội truyền thống Nhật Bản', 'lễ hội', 'festival', 'lễ hội', 'Vào mùa hè Nhật có rất nhiều 花火大会 và お祭り.', '夏のお祭りで浴衣を着て踊りました。', 'なつのおまつりでゆかたをきておどりました。', 'Tại lễ hội mùa hè tôi đã mặc yukata và nhảy múa.', 'I wore a yukata and danced at the summer festival.'),
('N4-203', 36, 16, 303, 'お正月', 'KANJI', 'おしょうがつ', 'oshougatsu', '4', 'n (Danh từ)', 'NOUN', 'Dịp Tết dương lịch truyền thống ở Nhật', 'ngày Tết (Nhật Bản)', 'New Year', 'Tết (Nhật Bản)', 'Người Nhật đón Tết theo dương lịch từ 1/1 đến 3/1.', 'お正月には家族でおせち料理を食べます。', 'おしょうがつにはかぞくでおせちりょうりをたべます。', 'Vào dịp Tết cả gia đình cùng ăn món osechi.', 'At New Year''s, the family eats osechi dishes together.'),
('N4-204', 36, 17, 304, '着物', 'KANJI', 'きもの', 'kimono', '0', 'n (Danh từ)', 'NOUN', 'Trang phục truyền thống Kimono', 'kimono (áo truyền thống)', 'kimono', 'kimono', 'Động từ mặc là 着る (きる).', 'お正月に綺麗な着物を着て写真を撮りました。', 'おしょうがつにきれいなきものをきてしゃしんをとりました。', 'Vào dịp Tết tôi mặc kimono đẹp và chụp ảnh.', 'I wore a pretty kimono and took photos on New Year''s.'),
('N4-205', 36, 18, 305, '温泉', 'KANJI', 'おんせん', 'onsen', '0', 'n (Danh từ)', 'NOUN', 'Suối nước nóng tự nhiên', 'suối nước nóng', 'hot spring', 'suối nước nóng', 'Động từ đi kèm: 温泉に入る (tắm suối nước nóng).', '冬休みに箱根の温泉に行きたいです。', 'ふゆやすみにはこねのおんせんにいきたいです。', 'Kỳ nghỉ đông tôi muốn đi suối nước nóng Hakone.', 'I want to go to a hot spring in Hakone during winter break.'),
('N4-206', 36, 19, 306, '伝統', 'KANJI', 'でんとう', 'dentou', '0', 'n (Danh từ)', 'NOUN', 'Truyền thống lâu đời', 'truyền thống', 'tradition', 'truyền thống', 'Thường kết hợp với 的 thành 伝統的 (mang tính truyền thống).', '日本の伝統的な音楽に興味があります。', 'にほんのでんとうてきなおんがくにきょうみがあります。', 'Tôi có hứng thú với âm nhạc truyền thống Nhật Bản.', 'I am interested in traditional Japanese music.'),
('N4-207', 36, 20, 307, '礼儀', 'KANJI', 'れいぎ', 'reigi', '1', 'n (Danh từ)', 'NOUN', 'Lễ nghi, phép tắc ứng xử', 'lễ nghi, phép lịch sự', 'manners, etiquette', 'lễ nghi, phép tắc', 'Cụm: 礼儀正しい (lịch sự, đúng mực).', '日本では挨拶などの礼儀がとても大切にされます。', 'にほんではあいさつなどのれいぎがとてもたいせつにされます。', 'Ở Nhật các phép lịch sự như chào hỏi rất được coi trọng.', 'In Japan, manners such as greetings are highly valued.'),
('N4-208', 36, 21, 308, '趣味', 'KANJI', 'しゅみ', 'shumi', '1', 'n (Danh từ)', 'NOUN', 'Sở thích cá nhân', 'sở thích', 'hobby, pastime', 'sở thích', 'Mẫu phổ biến: 私の趣味はVることです.', '私の趣味は古いカメラを集めることです。', 'わたしのしゅみはふるいカメラをあつめることです。', 'Sở thích của tôi là sưu tầm máy ảnh cổ.', 'My hobby is collecting old cameras.'),
('N4-209', 36, 22, 309, '運動', 'KANJI', 'うんどう', 'undou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Vận động, tập thể dục thể thao', 'vận động, tập thể dục', 'exercise, sports', 'vận động, tập thể dục', 'Cụm: 運動不足 (thiếu vận động).', '健康のために、毎朝三十分運動しています。', 'けんこうのために、まいあささんじゅっぷんうんどうしています。', 'Vì sức khỏe, mỗi sáng tôi đều tập thể dục 30 phút.', 'For my health, I exercise for 30 minutes every morning.'),

-- Topic 37: Tính từ & Phó từ N4 thường gặp (17 new + 7 existing = 24)
('N4-210', 37, 8, 310, '複雑', 'KANJI', 'ふくざつ', 'fukuzatsu', '0', 'adj-na (Tính từ đuôi na)', 'ADJECTIVE', 'Phức tạp, rắc rối', 'phức tạp', 'complicated, complex', 'phức tạp', 'Trái nghĩa với 簡単 (かんたん - đơn giản).', 'この手続きは少し複雑で分かりにくいです。', 'このてつづきはすこしふくざつでわかりにくいです。', 'Thủ tục này hơi phức tạp và khó hiểu.', 'This procedure is a bit complicated and hard to understand.'),
('N4-211', 37, 9, 311, '簡単', 'KANJI', 'かんたん', 'kantan', '0', 'adj-na (Tính từ đuôi na)', 'ADJECTIVE', 'Đơn giản, dễ làm', 'đơn giản', 'simple, easy', 'đơn giản', 'Chú ý phân biệt với 優しい (hiền lành / dễ tính).', '作り方はとても簡単ですから、作ってみてください。', 'つくりかたはとてもかんたんですから、つくってみてください。', 'Cách làm rất đơn giản nên bạn hãy thử làm xem nhé.', 'The recipe is very simple, so please try making it.'),
('N4-212', 37, 10, 312, '大切', 'KANJI', 'たいせつ', 'taisetsu', '0', 'adj-na (Tính từ đuôi na)', 'ADJECTIVE', 'Quan trọng, quý giá', 'quan trọng, quý trọng', 'important, precious', 'quan trọng, trân trọng', 'Gần nghĩa với 大事 (だいじ).', '家族と過ごす時間は何より大切です。', 'かぞくとすごすじかんはなによりたいせつです。', 'Thời gian bên gia đình quan trọng hơn bất cứ điều gì.', 'Time spent with family is more important than anything else.'),
('N4-213', 37, 11, 313, '特別', 'KANJI', 'とくべつ', 'tokubetsu', '0', 'adj-na, adv (Tính từ な / Phó từ)', 'ADJECTIVE,ADVERB', 'Đặc biệt, ngoại lệ', 'đặc biệt', 'special', 'đặc biệt', 'Có thể dùng làm phó từ: 特別な日 (ngày đặc biệt).', '今日は彼女にとって特別な日です。', 'きょうはかのじょにとってとくべつなひです。', 'Hôm nay là một ngày đặc biệt đối với cô ấy.', 'Today is a special day for her.'),
('N4-214', 37, 12, 314, '必要', 'KANJI', 'ひつよう', 'hitsuyou', '0', 'adj-na, n (Tính từ な / Danh từ)', 'ADJECTIVE,NOUN', 'Cần thiết, thiết yếu', 'cần thiết', 'necessary', 'cần thiết', 'Dùng với trợ từ が: パスポートが必要です.', '日本へ行くにはビザが必要です。', 'にほんへいくにはビザがひつようです。', 'Để đi Nhật thì cần có thị thực (visa).', 'A visa is necessary to go to Japan.'),
('N4-215', 37, 13, 315, '自由', 'KANJI', 'じゆう', 'jiyuu', '2', 'adj-na, n (Tính từ な / Danh từ)', 'ADJECTIVE,NOUN', 'Tự do, thoải mái', 'tự do', 'free, freedom', 'tự do', 'Cụm hay gặp: ご自由にどうぞ (Xin cứ tự nhiên).', 'この資料は自由に持ち帰ってもいいです。', 'このしりょうはじゆうにもちかえってもいいです。', 'Tài liệu này bạn có thể tự do mang về.', 'You may freely take this material home.'),
('N4-216', 37, 14, 316, '危険', 'KANJI', 'きけん', 'kiken', '0', 'adj-na, n (Tính từ な / Danh từ)', 'ADJECTIVE,NOUN', 'Nguy hiểm', 'nguy hiểm', 'dangerous, danger', 'nguy hiểm', 'Trái nghĩa với 安全 (あんぜん - an toàn).', '夜遅く一人で歩くのは危険ですよ。', 'よるおそくひとりであるくのはきけんですよ。', 'Đi bộ một mình lúc đêm khuya rất nguy hiểm đấy.', 'Walking alone late at night is dangerous.'),
('N4-217', 37, 15, 317, '恥ずかしい', 'KANJI', 'はずかしい', 'hazukashii', '4', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Xấu hổ, ngượng ngùng', 'xấu hổ, ngại ngùng', 'embarrassed, shy', 'ngại ngùng, xấu hổ', 'Chú ý chữ Hán 恥 (sỉ).', 'みんなの前で間違えて、とても恥ずかしかったです。', 'みんなのまえでまちがえて、とてもはずかしかったです。', 'Làm sai trước mặt mọi người nên tôi đã rất xấu hổ.', 'Making a mistake in front of everyone was very embarrassing.'),
('N4-218', 37, 16, 318, '珍しい', 'KANJI', 'めずらしい', 'mezurashii', '4', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Hiếm có, lạ lẫm', 'hiếm, lạ', 'rare, unusual', 'hiếm có, lạ', 'Đọc là めずらしい (chú ý âm ず).', '動物公園でとても珍しい鳥を見ました。', 'どうぶつこうえんでとてもめずらしいとりをみました。', 'Ở vườn thú tôi đã thấy một loài chim rất hiếm.', 'I saw a very rare bird at the zoo.'),
('N4-219', 37, 17, 319, '眠い', 'KANJI', 'ねむい', 'nemui', '0', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Buồn ngủ', 'buồn ngủ', 'sleepy', 'buồn ngủ', 'Liên quan đến động từ 眠る (ねむる - ngủ say).', '昨夜あまり寝なかったので、とても眠いです。', 'さくやあまりねなかったので、とてもねむいです。', 'Tối qua tôi ngủ không nhiều nên giờ rất buồn ngủ.', 'I did not sleep much last night, so I am very sleepy.'),
('N4-220', 37, 18, 320, '苦い', 'KANJI', 'にがい', 'nigai', '2', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Vị đắng', 'đắng', 'bitter', 'đắng', 'Học cùng bộ vị giác: 甘い (ngọt), 辛い (cay), 酸っぱい (chua).', 'この薬は少し苦いですが、よく効きます。', 'このくすりはすこしにがいですが、よくききます。', 'Thuốc này hơi đắng một chút nhưng rất công hiệu.', 'This medicine is a bit bitter, but it works well.'),
('N4-221', 37, 19, 321, '柔らかい', 'KANJI', 'やわらかい', 'yawarakai', '4', 'adj-i (Tính từ đuôi i)', 'ADJECTIVE', 'Mềm mại, dẻo dai', 'mềm mại', 'soft, tender', 'mềm', 'Trái nghĩa với 硬い (かたい - cứng).', 'このパンは焼きたてでとても柔らかいです。', 'このパンはやきたてでとてもやわらかいです。', 'Chiếc bánh mì này mới nướng xong nên rất mềm.', 'This bread is freshly baked and very soft.'),
('N4-222', 37, 20, 322, 'ずっと', 'KANA', 'ずっと', 'zutto', '0', 'adv (Phó từ)', 'ADVERB', 'Suốt / Hơn hẳn (trong so sánh)', 'suốt / hơn hẳn', 'all along / much more', 'suốt / hơn hẳn', 'Dùng với 2 nghĩa lớn ở N4: liên tục suốt thời gian và nhấn mạnh so sánh hơn.', '新幹線はバスよりずっと速いです。', 'しんかんせんはバスよりずっとはやいです。', 'Tàu Shinkansen nhanh hơn hẳn xe buýt.', 'The Shinkansen is much faster than the bus.'),
('N4-223', 37, 21, 323, 'そろそろ', 'KANA', 'そろそろ', 'sorosoro', '1', 'adv (Phó từ)', 'ADVERB', 'Sắp sửa, đã đến lúc rồi', 'sắp sửa, đến lúc rồi', 'soon, about time', 'sắp sửa, đã đến lúc', 'Rất hay dùng khi xin phép ra về: そろそろ失礼します.', 'もう十時ですね。そろそろ帰りましょう。', 'もうじゅうじですね。そろそろかえりましょう。', 'Đã 10 giờ rồi nhỉ. Đã đến lúc về thôi nào.', 'It is already ten o''clock. It is about time we head home.'),
('N4-224', 37, 22, 324, 'やっと', 'KANA', 'やっと', 'yatto', '0', 'adv (Phó từ)', 'ADVERB', 'Cuối cùng cũng (sau nhiều vất vả)', 'cuối cùng cũng', 'finally, at last', 'cuối cùng cũng', 'Mang sắc thái nhẹ nhõm vì đạt được kết quả mong chờ.', '三時間並んで、やっとチケットが買えました。', 'さんじかんならんで、やっとチケットがかえました。', 'Xếp hàng 3 tiếng, cuối cùng tôi cũng mua được vé.', 'After lining up for three hours, I finally managed to buy a ticket.'),
('N4-225', 37, 23, 325, 'ほとんど', 'KANA', 'ほとんど', 'hotondo', '2', 'adv, n (Phó từ / Danh từ)', 'ADVERB,NOUN', 'Hầu như, phần lớn (hoặc hầu như không)', 'hầu hết / hầu như không', 'mostly / hardly', 'hầu hết / hầu như không', 'Đi với khẳng định = phần lớn; đi với phủ định = hầu như không.', 'クラスの学生はほとんど全員来ました。', 'クラスのがくせいはほとんどぜんいんきました。', 'Hầu như toàn bộ học sinh của lớp đều đã đến.', 'Almost all of the students in the class came.'),
('N4-226', 37, 24, 326, 'ぜひ', 'KANA', 'ぜひ', 'zehi', '1', 'adv (Phó từ)', 'ADVERB', 'Nhất định, bằng mọi giá', 'nhất định (mong muốn/mời)', 'by all means, certainly', 'nhất định, rất mong', 'Hay đi với 〜たいです hoặc 〜てください.', '日本へ行ったら、ぜひ富士山に登ってみたいです。', 'にほんへいったら、ぜひふじさんにのぼってみたいです。', 'Nếu đến Nhật, nhất định tôi muốn thử leo núi Phú Sĩ.', 'If I go to Japan, I definitely want to try climbing Mt. Fuji.'),

-- Topic 38: Động từ N4 mở rộng (19 new + 5 existing = 24)
('N4-227', 38, 6, 327, '始める', 'KANJI', 'はじめる', 'hajimeru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Bắt đầu làm việc gì (tha động từ)', 'bắt đầu (làm gì)', 'to begin, to start', 'bắt đầu (tha động từ)', 'Tự động từ tương ứng là 始まる (はじまる).', '八時から日本語の勉強を始めました。', 'はちじからにほんごのべんきょうをはじめました。', 'Tôi đã bắt đầu học tiếng Nhật từ lúc 8 giờ.', 'I started studying Japanese at 8 o''clock.'),
('N4-228', 38, 7, 328, '始まる', 'KANJI', 'はじまる', 'hajimaru', '0', 'v5r (Động từ nhóm 1)', 'VERB', 'Bắt đầu (sự kiện tự diễn ra - tự động từ)', 'bắt đầu (tự động từ)', 'to begin (intransitive)', 'bắt đầu (tự diễn ra)', 'Đi với trợ từ が: 授業が始まります.', 'あと五分で映画が始まりますよ。', 'あとごふんでえいががはじまりますよ。', 'Còn 5 phút nữa bộ phim sẽ bắt đầu đấy.', 'The movie will start in five minutes.'),
('N4-229', 38, 8, 329, '決める', 'KANJI', 'きめる', 'kimeru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Quyết định (tha động từ)', 'quyết định', 'to decide', 'quyết định (tha động từ)', 'Tự động từ tương ứng là 決まる (きまる).', '留学する国をもう決めましたか。', 'りゅうがくするくにをもうきめましたか。', 'Bạn đã quyết định quốc gia sẽ đi du học chưa?', 'Have you decided which country to study abroad in yet?'),
('N4-230', 38, 9, 330, '決まる', 'KANJI', 'きまる', 'kimaru', '0', 'v5r (Động từ nhóm 1)', 'VERB', 'Được quyết định (tự động từ)', 'được quyết định', 'to be decided', 'được quyết định', 'Hay đi với mẫu 〜ことになりました.', '来月の出張の日程が決まりました。', 'らいげつのしゅっちょうのにっていがきまりました。', 'Lịch trình chuyến công tác tháng sau đã được chốt.', 'The schedule for next month''s business trip has been decided.'),
('N4-231', 38, 10, 331, '変える', 'KANJI', 'かえる', 'kaeru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Thay đổi (tha động từ)', 'thay đổi (cái gì)', 'to change (something)', 'thay đổi (tha động từ)', 'Tự động từ là 変わる (かわる).', '計画を少し変えなければなりません。', 'けいかくをすこしかえなければなりません。', 'Chúng ta phải thay đổi kế hoạch một chút.', 'We have to change the plan a little.'),
('N4-232', 38, 11, 332, '変わる', 'KANJI', 'かわる', 'kawaru', '0', 'v5r (Động từ nhóm 1)', 'VERB', 'Biến đổi, thay đổi (tự động từ)', 'thay đổi (tự động từ)', 'to change (intransitive)', 'thay đổi (tự biến đổi)', 'Dùng trợ từ が: 季節が変わる (mùa thay đổi).', '春になって、街の景色が変わりました。', 'はるになって、まちのけしきがかわりました。', 'Sang xuân, phong cảnh thị trấn đã đổi khác.', 'Spring came, and the scenery of the town changed.'),
('N4-233', 38, 12, 333, '壊す', 'KANJI', 'こわす', 'kowasu', '2', 'v5s (Động từ nhóm 1)', 'VERB', 'Làm hỏng, phá vỡ (tha động từ)', 'làm hỏng, làm vỡ', 'to break (something)', 'làm hỏng (tha động từ)', 'Tự động từ là 壊れる (こわれる).', 'うっかりして弟のカメラを壊してしまいました。', 'うっかりしておとうとのカメラをこわしてしまいました。', 'Sơ ý nên tôi đã làm hỏng mất máy ảnh của em trai.', 'I accidentally broke my younger brother''s camera.'),
('N4-234', 38, 13, 334, '壊れる', 'KANJI', 'こわれる', 'kowareru', '3', 'v1 (Động từ nhóm 2)', 'VERB', 'Bị hỏng, bị vỡ (tự động từ)', 'bị hỏng, bị vỡ', 'to break (intransitive)', 'bị hỏng (tự động từ)', 'Rất hay dùng với 〜てしまいました hoặc 〜ています.', '台風で屋根の一部が壊れてしまいました。', 'たいふうでやねのいちぶがこわれてしまいました。', 'Do bão nên một phần mái nhà đã bị hỏng mất.', 'Part of the roof broke due to the typhoon.'),
('N4-235', 38, 14, 335, '落とす', 'KANJI', 'おとす', 'otosu', '2', 'v5s (Động từ nhóm 1)', 'VERB', 'Làm rơi, đánh rơi (tha động từ)', 'làm rơi, đánh rơi', 'to drop (something)', 'làm rơi (tha động từ)', 'Tự động từ là 落ちる (おちる).', '電車の中に財布を落としてしまいました。', 'でんしゃのなかにさいふをおとしてしまいました。', 'Tôi đã làm rơi mất ví tiền trên tàu điện.', 'I dropped my wallet inside the train.'),
('N4-236', 38, 15, 336, '落ちる', 'KANJI', 'おちる', 'ochiru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Rơi xuống, thi trượt (tự động từ)', 'rơi xuống / thi trượt', 'to fall / to fail an exam', 'rơi / thi trượt', 'Nghĩa bóng rất hay gặp ở N4: 試験に落ちる (thi trượt).', '秋になると、木の葉がたくさん落ちます。', 'あきになると、きのはがたくさんおちます。', 'Khi sang thu, lá cây rụng rất nhiều.', 'When autumn comes, many tree leaves fall.'),
('N4-237', 38, 16, 337, '見つける', 'KANJI', 'みつける', 'mitsukeru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Tìm thấy (tha động từ)', 'tìm thấy', 'to find', 'tìm thấy (tha động từ)', 'Tự động từ là 見つかる (みつかる - được tìm thấy).', '探していた本を本屋でやっと見つけました。', 'さがしていたほんをほんやでやっとみつけました。', 'Cuối cùng tôi đã tìm thấy cuốn sách mình tìm ở hiệu sách.', 'I finally found the book I was looking for at the bookstore.'),
('N4-238', 38, 17, 338, '見つかる', 'KANJI', 'みつかる', 'mitsukaru', '0', 'v5r (Động từ nhóm 1)', 'VERB', 'Được tìm thấy, phát hiện (tự động từ)', 'được tìm thấy', 'to be found', 'được tìm thấy', 'Dùng với trợ từ が: 鍵が見つかりました.', 'なくしたと思った眼鏡が机の下で見つかりました。', 'なくしたとおもっためがねがつくえのしたでみつかりました。', 'Chiếc kính tưởng mất đã được tìm thấy dưới gầm bàn.', 'The glasses I thought I lost were found under the desk.'),
('N4-239', 38, 18, 339, '届ける', 'KANJI', 'とどける', 'todokeru', '3', 'v1 (Động từ nhóm 2)', 'VERB', 'Giao tới, nộp, chuyển tới (tha động từ)', 'giao tới, chuyển tới', 'to deliver', 'giao tới, chuyển tới', 'Tự động từ là 届く (とどく - hàng/thư được gửi tới).', '忘れた荷物をホテルまで届けてもらいました。', 'わすれたにもつをホテルまでとどけてもらいました。', 'Tôi đã nhờ người giao hành lý bỏ quên tới tận khách sạn.', 'I had my forgotten luggage delivered to the hotel.'),
('N4-240', 38, 19, 340, '届く', 'KANJI', 'とどく', 'todoku', '2', 'v5k (Động từ nhóm 1)', 'VERB', 'Tới nơi, được gửi đến (tự động từ)', 'được gửi đến, tới nơi', 'to arrive, to reach', 'được gửi đến', 'Thường dùng cho bưu phẩm, thư từ, email.', '国から小包が届きました。', 'くにからこづつみがとどきました。', 'Bưu kiện từ quê nhà đã được gửi tới.', 'A parcel arrived from my home country.'),
('N4-241', 38, 20, 341, '片付ける', 'KANJI', 'かたづける', 'katazukeru', '4', 'v1 (Động từ nhóm 2)', 'VERB', 'Thu dọn, sắp xếp gọn gàng', 'thu dọn, dọn gọn', 'to tidy up', 'dọn dẹp gọn gàng', 'Tự động từ là 片付く (かたづく).', '使った道具は元の場所へ片付けてください。', 'つかったどうぐはもとのばしょへかたづけてください。', 'Dụng cụ dùng xong xin hãy cất gọn về chỗ cũ.', 'Please tidy away the tools you used back to their original place.'),
('N4-242', 38, 21, 342, '間に合う', 'KANJI', 'まにあう', 'maniau', '3', 'v5u (Động từ nhóm 1)', 'VERB', 'Kịp giờ, đáp ứng kịp', 'kịp giờ', 'to be in time for', 'kịp giờ', 'Dùng trợ từ に: 電車に間に合う (kịp chuyến tàu).', '急いで走ったので、始発電車に間に合いました。', 'いそいではしったので、しはつでんしゃにまにあいました。', 'Vì chạy vội nên tôi đã kịp chuyến tàu đầu tiên.', 'Because I ran quickly, I made it in time for the first train.'),
('N4-243', 38, 22, 343, '役に立つ', 'KANJI', 'やくにたつ', 'yakunitatsu', '3', 'v5t (Động từ nhóm 1)', 'VERB', 'Có ích, hữu dụng', 'có ích, giúp ích', 'to be useful', 'có ích', 'Dùng trợ từ に: 仕事に役に立つ (có ích cho công việc).', 'この辞書は日本語の勉強にとても役に立ちます。', 'このじしょはにほんごのべんきょうにとてもやくにたちます。', 'Cuốn từ điển này rất có ích cho việc học tiếng Nhật.', 'This dictionary is very useful for studying Japanese.'),
('N4-244', 38, 23, 344, '気を付ける', 'KANJI', 'きをつける', 'kiwotsukeru', '4', 'v1 (Động từ nhóm 2)', 'VERB', 'Chú ý, cẩn thận, giữ gìn', 'cẩn thận, chú ý', 'to be careful, to pay attention', 'chú ý, cẩn thận', 'Dùng trợ từ に: 車に気をつけてください.', '道を渡る時、車に気を付けてください。', 'みちをわたるとき、くるまにきをつけてください。', 'Khi băng qua đường xin hãy chú ý xe cộ.', 'Please be careful of cars when crossing the street.'),
('N4-245', 38, 24, 345, '慣れる', 'KANJI', 'なれる', 'nareru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Làm quen, quen dần với việc gì', 'quen với', 'to get used to', 'quen với', 'Dùng trợ từ に: 生活に慣れる (quen với cuộc sống).', '最近、やっと日本の生活に慣れてきました。', 'さいきん、やっとにほんのせいかつになれてきました。', 'Gần đây cuối cùng tôi cũng đã quen dần với cuộc sống ở Nhật.', 'Recently, I have finally gotten used to life in Japan.');

INSERT IGNORE INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id)
SELECT 4, freq_rank, 'CURATED', src_id FROM tmp_n4_vocab_seed;

INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order)
SELECT e.id, s.written_form, s.form_type, TRUE, 1
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_forms f WHERE f.entry_id = e.id);

INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order)
SELECT e.id, s.reading, 'KANA', FALSE, 2
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE s.written_form <> s.reading
  AND NOT EXISTS (SELECT 1 FROM dictionary_forms f WHERE f.entry_id = e.id AND f.display_order = 2);

INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order)
SELECT e.id, s.reading, s.romaji, s.pitch_accent, TRUE, 1
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_readings r WHERE r.entry_id = e.id);

INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes)
SELECT e.id, 1, s.part_of_speech, s.sense_note
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_senses ds WHERE ds.entry_id = e.id);

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'NOUN'
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('NOUN', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'VERB'
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('VERB', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'ADJECTIVE'
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('ADJECTIVE', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'ADVERB'
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('ADVERB', s.pos_cats) > 0;

INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order)
SELECT ds.id, 'vi', s.gloss_vi, 1
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE NOT EXISTS (SELECT 1 FROM sense_glosses sg WHERE sg.sense_id = ds.id AND sg.language_code = 'vi');

INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order)
SELECT ds.id, 'en', s.gloss_en, 2
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE NOT EXISTS (SELECT 1 FROM sense_glosses sg WHERE sg.sense_id = ds.id AND sg.language_code = 'en');

INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code)
SELECT e.id, s.ex_jp, s.ex_rd, 'CURATED'
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM example_sentences ex WHERE ex.entry_id = e.id);

INSERT INTO example_translations (example_sentence_id, language_code, translated_text)
SELECT ex.id, 'vi', s.ex_vi
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN example_sentences ex ON ex.entry_id = e.id AND ex.source_code = 'CURATED'
WHERE NOT EXISTS (SELECT 1 FROM example_translations et WHERE et.example_sentence_id = ex.id AND et.language_code = 'vi');

INSERT INTO example_translations (example_sentence_id, language_code, translated_text)
SELECT ex.id, 'en', s.ex_en
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN example_sentences ex ON ex.entry_id = e.id AND ex.source_code = 'CURATED'
WHERE NOT EXISTS (SELECT 1 FROM example_translations et WHERE et.example_sentence_id = ex.id AND et.language_code = 'en');

-- ========================================================
-- 3. Map All 180 N4 Vocabulary Items to Topics 31..38
-- ========================================================
INSERT INTO jlpt_topic_vocab_items (topic_id, dictionary_entry_id, display_order, core_meaning_vi, usage_note)
SELECT s.topic_id, e.id, s.topic_order, s.core_meaning_vi, s.usage_note
FROM tmp_n4_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id;

DROP TEMPORARY TABLE tmp_n4_vocab_seed;

-- Map 35 existing N4 dictionary entries from V2 (16..20) & V10 (131..155, 233..237)
INSERT INTO jlpt_topic_vocab_items (topic_id, dictionary_entry_id, display_order, core_meaning_vi, usage_note) VALUES
-- Topic 31 (6 existing)
(31, 132, 1, 'lời hứa, cuộc hẹn', 'Cụm hay gặp: 約束を守る (giữ lời hứa), 約束を破る.'),
(31, 134, 2, 'liên lạc', 'Dùng trợ từ に với người nhận tin: 友達に連絡する.'),
(31, 155, 3, 'được giúp đỡ, mang ơn', 'Câu chào xã giao quan trọng trong giao tiếp Nhật Bản.'),
(31, 16, 4, 'gửi (thư, đồ) / tiễn', NULL),
(31, 17, 5, 'đón tiếp, đi đón', NULL),
(31, 143, 6, 'giúp đỡ', 'Dùng trợ từ を: 母の料理を手伝います.'),
-- Topic 32 (4 existing)
(32, 131, 1, 'chuẩn bị', NULL),
(32, 137, 2, 'tương lai', NULL),
(32, 138, 3, 'lý do, nguyên nhân', NULL),
(32, 236, 4, 'giải thích', NULL),
-- Topic 33 (5 existing)
(33, 133, 1, 'kinh nghiệm, trải nghiệm', NULL),
(33, 140, 2, 'biết, quen biết', 'Ở hiện tại khẳng định luôn dùng thể 知っています.'),
(33, 141, 3, 'ghi nhớ, thuộc lòng', NULL),
(33, 142, 4, 'quên', NULL),
(33, 144, 5, 'tra cứu, điều tra', NULL),
-- Topic 34 (4 existing)
(34, 233, 1, 'du lịch', NULL),
(34, 234, 2, 'sân bay', NULL),
(34, 235, 3, 'phong cảnh', NULL),
(34, 237, 4, 'đợi, chờ đợi', NULL),
-- Topic 35 (2 existing)
(35, 18, 1, 'sửa chữa, chỉnh lại', 'Từ đa nghĩa N4: còn nghĩa "dịch sang tiếng khác" và "làm lại".'),
(35, 20, 2, 'tiện lợi, thuận tiện', NULL),
-- Topic 36 (2 existing)
(36, 135, 1, 'thói quen, tập quán', NULL),
(36, 136, 2, 'văn hóa', NULL),
-- Topic 37 (7 existing)
(37, 19, 1, 'thân thiện, tốt bụng', NULL),
(37, 148, 2, 'tuyệt vời, xuất sắc', NULL),
(37, 149, 3, 'nghiêm khắc, khắc nghiệt', NULL),
(37, 150, 4, 'lịch sự, cẩn thận', NULL),
(37, 151, 5, 'an toàn', NULL),
(37, 152, 6, 'nhất định, chắc chắn', NULL),
(37, 153, 7, 'đột ngột, bỗng nhiên', NULL),
-- Topic 38 (5 existing)
(38, 139, 1, 'suy nghĩ, cho rằng', 'Đi với trợ từ と: 〜と思います.'),
(38, 145, 2, 'tiếp tục (tha động từ)', 'Tự động từ tương ứng là 続く (つづく).'),
(38, 146, 3, 'thu thập, tập hợp (tha động từ)', 'Tự động từ tương ứng là 集まる (あつまる).'),
(38, 147, 4, 'so sánh', NULL),
(38, 154, 5, 'hoàn toàn, sạch trơn', 'Phó từ đi cùng 〜てしまいました: すっかり忘れていました.');

-- ========================================================
-- 4. Insert Additional Genuine N4 Kanji Safely & Map 8 Kanji Groups (132 Kanji)
-- ========================================================
INSERT IGNORE INTO kanji_entries (character_text, stroke_count, jlpt_level, han_viet, on_readings, kun_readings, meaning, radicals, frequency_rank) VALUES
('兄', 5, 'N4', 'HUYNH (Anh trai)', 'ケイ, キョウ', 'あに', 'Anh trai.', '儿', 323),
('姉', 8, 'N4', 'TỶ (Chị gái)', 'シ', 'あね', 'Chị gái.', '女', 324),
('弟', 7, 'N4', 'ĐỆ (Em trai)', 'テイ, ダイ, デ', 'おとうと', 'Em trai.', '弓', 325),
('妹', 8, 'N4', 'MUỘI (Em gái)', 'マイ', 'いもうと', 'Em gái.', '女', 326),
('員', 10, 'N4', 'VIÊN (Thành viên, nhân viên)', 'イン', '', 'Thành viên, nhân viên công ty, nhân sự.', '口', 327),
('者', 8, 'N4', 'GIẢ (Người làm)', 'シャ', 'もの', 'Người, kẻ, nhân vật (hậu tố chỉ nghề nghiệp).', '耂', 328),
('自', 6, 'N4', 'TỰ (Bản thân, tự mình)', 'ジ, シ', 'みずか.ら', 'Tự thân, tự mình, tự nhiên.', '自', 329),
('私', 7, 'N4', 'TƯ (Tôi, cá nhân)', 'シ', 'わたくし, わたし', 'Tôi, cá nhân, riêng tư.', '禾', 330),
('医', 7, 'N4', 'Y (Y học, thầy thuốc)', 'イ', '', 'Y học, bác sĩ, bệnh viện.', '匚', 331),
('代', 5, 'N4', 'ĐẠI (Thay thế, thế hệ)', 'ダイ, タイ', 'か.わる, か.える, よ, しろ', 'Thay thế, thời đại, tiền phí.', '亻', 332),
('同', 6, 'N4', 'ĐỒNG (Giống nhau, cùng)', 'ドウ', 'おな.じ', 'Giống nhau, đồng nhất, cùng nhau.', '口', 333),
('民', 5, 'N4', 'DÂN (Người dân, nhân dân)', 'ミン', 'たみ', 'Nhân dân, công dân, dân tộc.', '氏', 334),
('意', 13, 'N4', 'Ý (Ý kiến, ý nghĩa)', 'イ', '', 'Ý kiến, ý nghĩa, chú ý, chuẩn bị.', '心', 335),
('考', 6, 'N4', 'KHẢO (Suy nghĩ, xem xét)', 'コウ', 'かんが.える', 'Suy nghĩ, cân nhắc, ý kiến.', '耂', 336),
('悪', 11, 'N4', 'ÁC (Xấu, ác)', 'アク, オ', 'わる.い', 'Xấu, dở, độc ác, tồi tệ.', '心', 337),
('正', 5, 'N4', 'CHÍNH (Đúng đắn, ngay thẳng)', 'セイ, ショウ', 'ただ.しい, まさ', 'Đúng đắn, chính xác, tháng Giêng.', '止', 338),
('元', 4, 'N4', 'NGUYÊN (Gốc rễ, khỏe mạnh)', 'ゲン, グワン', 'もと', 'Nguồn gốc, khỏe mạnh, ban đầu.', '儿', 339),
('真', 10, 'N4', 'CHÂN (Thật, chính giữa)', 'シン', 'ま, まこと', 'Chân thật, chính giữa, bức ảnh.', '目', 340),
('特', 10, 'N4', 'ĐẶC (Đặc biệt)', 'トク', '', 'Đặc biệt, đặc trưng.', '牛', 341),
('薬', 16, 'N4', 'DƯỢC (Thuốc men)', 'ヤク', 'くすり', 'Thuốc chữa bệnh, dược phẩm.', '艹', 342),
('飯', 12, 'N4', 'PHẠN (Cơm, bữa ăn)', 'ハン', 'めし', 'Cơm, bữa ăn.', '食', 343),
('着', 12, 'N4', 'TRƯỚC (Mặc vào, đến nơi)', 'チャク, ジャク', 'き.る, き.せる, つ.く, つ.ける', 'Mặc quần áo, đến nơi.', '羊', 344),
('住', 7, 'N4', 'TRÚ (Cư trú, sinh sống)', 'ジュウ', 'す.む, す.まう', 'Sinh sống, cư trú, địa chỉ.', '亻', 345),
('死', 6, 'N4', 'TỬ (Chết)', 'シ', 'し.ぬ', 'Chết, tử vong.', '歹', 346),
('借', 10, 'N4', 'TÁ (Vay, mượn)', 'シャク', 'か.りる', 'Vay, mượn đồ hoặc tiền.', '亻', 347),
('貸', 12, 'N4', 'THẢI (Cho vay, cho mượn)', 'タイ', 'か.す', 'Cho mượn, cho vay.', '貝', 348),
('夕', 3, 'N4', 'TỊCH (Buổi chiều tối)', 'セキ', 'ゆう', 'Buổi chiều tà, hoàng hôn.', '夕', 349),
('堂', 11, 'N4', 'ĐƯỜNG (Tòa nhà, đại sảnh)', 'ドウ', '', 'Nhà ăn, giảng đường, hội trường.', '土', 350),
('台', 5, 'N4', 'ĐÀI (Bệ, chiếc xe/máy)', 'ダイ, タイ', '', 'Bệ đỡ, lượng từ đếm máy móc/xe cộ.', '口', 351),
('勉', 10, 'N4', 'MIỄN (Cố gắng, học tập)', 'ベン', '', 'Nỗ lực, học hành.', '力', 352),
('教', 11, 'N4', 'GIÁO (Dạy học, giáo dục)', 'キョウ', 'おし.える, おそ.わる', 'Chỉ dạy, giảng dạy, giáo dục.', '攵', 353),
('研', 9, 'N4', 'NGHIÊN (Mài giũa, nghiên cứu)', 'ケン', 'と.ぐ', 'Nghiên cứu, mài sắc.', '石', 354),
('究', 7, 'N4', 'CỨU (Nghiên cứu đến cùng)', 'キュウ', 'きわ.める', 'Tìm tòi sâu, nghiên cứu.', '穴', 355),
('問', 11, 'N4', 'VẤN (Hỏi, vấn đề)', 'モン', 'と.う, と.い, とん', 'Câu hỏi, thắc mắc, vấn đề.', '口', 356),
('題', 18, 'N4', 'ĐỀ (Chủ đề, đề bài)', 'ダイ', '', 'Chủ đề, đề thi, vấn đề.', '頁', 357),
('答', 12, 'N4', 'ĐÁP (Trả lời, đáp án)', 'トウ', 'こた.える, こた.え', 'Trả lời, đáp án.', '竹', 358),
('漢', 13, 'N4', 'HÁN (Chữ Hán, Trung Hoa)', 'カン', '', 'Chữ Hán, Hán tự.', '氵', 359),
('字', 6, 'N4', 'TỰ (Chữ viết)', 'ジ', 'あざ', 'Chữ cái, ký tự.', '子', 360),
('写', 5, 'N4', 'TẢ (Sao chép, chụp ảnh)', 'シャ', 'うつ.す, うつ.る', 'Chép lại, chụp ảnh.', '冖', 361),
('通', 10, 'N4', 'THÔNG (Đi qua, đi làm/học)', 'ツウ, ツ', 'とお.る, とお.す, かよ.う', 'Đi qua, thông suốt, đi lại hằng ngày.', '辶', 362),
('運', 12, 'N4', 'VẬN (Vận chuyển, vận mệnh)', 'ウン', 'はこ.ぶ', 'Chở, vận động, may mắn.', '辶', 363),
('転', 11, 'N4', 'CHUYỂN (Lăn, chuyển đổi)', 'テン', 'ころ.がる, ころ.ぶ', 'Quay, chuyển hướng, xe đạp.', '車', 364),
('歩', 8, 'N4', 'BỘ (Đi bộ, bước đi)', 'ホ, ブ, フ', 'ある.く, あゆ.む', 'Đi bộ, từng bước.', '止', 365),
('止', 4, 'N4', 'CHỈ (Dừng lại)', 'シ', 'と.まる, と.める', 'Dừng lại, ngừng.', '止', 366),
('場', 12, 'N4', 'TRƯỜNG (Địa điểm, chỗ)', 'ジョウ', 'ば', 'Địa điểm, nơi chốn, trường hợp.', '土', 367),
('所', 8, 'N4', 'SỞ (Nơi, chỗ)', 'ショ', 'ところ', 'Địa điểm, nơi chốn, trụ sở.', '戸', 368),
('地', 6, 'N4', 'ĐỊA (Đất đai, mặt đất)', 'チ, ジ', '', 'Mặt đất, địa lý, bản đồ.', '土', 369),
('界', 9, 'N4', 'GIỚI (Thế giới, ranh giới)', 'カイ', '', 'Thế giới, giới hạn.', '田', 370),
('京', 8, 'N4', 'KINH (Kinh đô)', 'キョウ, ケイ', 'みやこ', 'Thủ đô, kinh đô (Tokyo, Kyoto).', '亠', 371),
('広', 5, 'N4', 'QUẢNG (Rộng lớn)', 'コウ', 'ひろ.い, ひろ.がる, ひろ.げる', 'Rộng rãi, quảng trường.', '广', 372),
('業', 13, 'N4', 'NGHIỆP (Nghề nghiệp, sản nghiệp)', 'ギョウ, ゴウ', 'わざ', 'Công việc, ngành nghề, tiết học.', '木', 373),
('工', 3, 'N4', 'CÔNG (Công trình, thợ)', 'コウ, ク', '', 'Xây dựng, công nghiệp, kỹ thuật.', '工', 374),
('建', 9, 'N4', 'KIẾN (Xây dựng)', 'ケン, コン', 'た.てる, た.つ', 'Xây dựng nhà cửa, kiến trúc.', '廴', 375),
('売', 7, 'N4', 'MẠI (Bán)', 'バイ', 'う.る, う.れる', 'Bán hàng, buôn bán.', '士', 376),
('銀', 14, 'N4', 'NGÂN (Bạc, ngân hàng)', 'ギン', '', 'Kim loại bạc, ngân hàng.', '金', 377),
('料', 10, 'N4', 'LIỆU (Nguyên liệu, tiền phí)', 'リョウ', '', 'Chi phí, món ăn, nguyên liệu.', '斗', 378),
('有', 6, 'N4', 'HỮU (Có, sở hữu)', 'ユウ, ウ', 'あ.る', 'Có, sở hữu, nổi tiếng.', '月', 379),
('用', 5, 'N4', 'DỤNG (Sử dụng, công việc)', 'ヨウ', 'もち.いる', 'Sử dụng, việc bận, công dụng.', '用', 380),
('品', 9, 'N4', 'PHẨM (Sản phẩm, hàng hóa)', 'ヒン', 'しな', 'Hàng hóa, phẩm chất.', '口', 381),
('質', 15, 'N4', 'CHẤT (Chất lượng, câu hỏi)', 'シツ, シチ, チ', '', 'Chất lượng, câu hỏi, tính chất.', '貝', 382),
('計', 9, 'N4', 'KẾ (Tính toán, đồng hồ)', 'ケイ', 'はか.る, はか.らう', 'Đo lường, kế hoạch, đồng hồ.', '言', 383),
('公', 4, 'N4', 'CÔNG (Công cộng)', 'コウ', 'おおやけ', 'Công cộng, công viên, công ty.', '八', 384),
('風', 9, 'N4', 'PHONG (Gió, phong cách)', 'フウ, フ', 'かぜ, かざ-', 'Cơn gió, cảm cúm, phong cách.', '風', 385),
('洋', 9, 'N4', 'DƯƠNG (Đại dương, phương Tây)', 'ヨウ', '', 'Đại dương, đồ Tây phương.', '氵', 386),
('暗', 13, 'N4', 'ÁM (Tối tăm)', 'アン', 'くら.い', 'Tối tăm, âm thầm.', '日', 387),
('牛', 4, 'N4', 'NGƯU (Con bò)', 'ギュウ', 'うし', 'Con bò, thịt bò, sữa bò.', '牛', 388),
('鳥', 11, 'N4', 'ĐIỂU (Con chim)', 'チョウ', 'とり', 'Loài chim, thịt gà.', '鳥', 389),
('野', 11, 'N4', 'DÃ (Đồng nội, hoang dã)', 'ヤ', 'の', 'Cánh đồng, rau củ, bóng chày.', '里', 390),
('田', 5, 'N4', 'ĐIỀN (Ruộng đồng)', 'デン', 'た', 'Ruộng lúa, cánh đồng.', '田', 391),
('池', 6, 'N4', 'TRÌ (Ao, hồ nhỏ)', 'チ', 'いけ', 'Ao nước, pin (電池).', '氵', 392),
('始', 8, 'N4', 'THỦY (Bắt đầu)', 'シ', 'はじ.める, はじ.まる', 'Bắt đầu, khởi đầu.', '女', 393),
('終', 11, 'N4', 'CHUNG (Kết thúc)', 'シュウ', 'お.わる, お.える', 'Kết thúc, chấm dứt.', '糸', 394),
('発', 9, 'N4', 'PHÁT (Phát ra, xuất phát)', 'ハツ, ホツ', '', 'Xuất phát, phát âm, phát minh.', '癶', 395),
('去', 5, 'N4', 'KHỨ (Đi qua, năm ngoái)', 'キョ, コ', 'さ.る', 'Rời đi, quá khứ (去年).', '厶', 396),
('注', 8, 'N4', 'CHÚ (Rót vào, chú ý)', 'チュウ', 'そそ.ぐ', 'Chú ý, đặt món (注文).', '氵', 397),
('歌', 14, 'N4', 'CA (Bài hát, ca hát)', 'カ', 'うた, うた.う', 'Bài hát, ca hát.', '欠', 398);

-- Map 132 Genuine N4 Kanji across Groups 41..48 (zero overlap with N5's 107 kanji)
-- Group 41: Con người, Gia đình & Xã hội (15)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 1, 'Chữ 口 (miệng) trên đôi chân 儿 -> anh trai cả hay nhắc nhở.', '兄 (あに), お兄さん (おにいさん)' FROM kanji_entries WHERE character_text = '兄';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 2, 'Bộ 女 (phụ nữ) + 市 -> chị gái.', '姉 (あね), お姉さん (おねえさん)' FROM kanji_entries WHERE character_text = '姉';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 3, 'Cây cung 弓 buộc dây theo thứ tự -> em trai.', '弟 (おとうと), 兄弟 (きょうだい)' FROM kanji_entries WHERE character_text = '弟';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 4, 'Bộ 女 (phụ nữ) + 未 (chưa lớn hẳn) -> em gái.', '妹 (いもうと)' FROM kanji_entries WHERE character_text = '妹';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 5, 'Đứng 立 trên cây 木 nhìn 見 trông con -> cha mẹ, thân thiết.', '親 (おや), 親切 (しんせつ)' FROM kanji_entries WHERE character_text = '親';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 6, 'Cờ 方 + mũi tên 矢 -> gia tộc, dòng họ.', '家族 (かぞく)' FROM kanji_entries WHERE character_text = '族';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 7, 'Miệng 口 + tiền 貝 -> nhân viên, thành viên.', '会社員 (かいしゃいん), 店員' FROM kanji_entries WHERE character_text = '員';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 8, 'Chỉ người làm nghề nghiệp hoặc tính chất.', '医者 (いしゃ), 若者 (わかもの)' FROM kanji_entries WHERE character_text = '者';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 9, 'Hình cái mũi tự chỉ bản thân -> tự mình.', '自分 (じぶん), 自由 (じゆう)' FROM kanji_entries WHERE character_text = '自';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 10, 'Lúa 禾 thuộc về riêng tư 厶 -> tôi, cá nhân.', '私 (わたし)' FROM kanji_entries WHERE character_text = '私';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 11, 'Mũi tên 矢 trong hộp 匚 -> ngành y, bác sĩ.', '医者 (いしゃ), 医院 (いいん)' FROM kanji_entries WHERE character_text = '医';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 12, 'Ba thập kỷ gắn kết thành một thế hệ/thế giới.', '世界 (せかい), 世の中' FROM kanji_entries WHERE character_text = '世';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 13, 'Người 亻 đứng thay thế -> thế hệ, tiền cước.', '時代 (じだい), 電気代' FROM kanji_entries WHERE character_text = '代';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 14, 'Một nét 一 cùng nói một lời 口 -> giống nhau, đồng nhất.', '同じ (おなじ)' FROM kanji_entries WHERE character_text = '同';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 41, id, 15, 'Người dân trong quốc gia.', '市民 (しみん), 国民' FROM kanji_entries WHERE character_text = '民';

-- Group 42: Tâm lý, Suy nghĩ & Phẩm chất (15)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 1, 'Hình trái tim 3 chấm nhảy -> tấm lòng, tâm trạng.', '心 (こころ), 安心 (あんしん)' FROM kanji_entries WHERE character_text = '心';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 2, 'Ruộng 田 (não) trên trái tim 心 -> suy nghĩ, nhớ.', '思う (おもう), 思い出' FROM kanji_entries WHERE character_text = '思';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 3, 'Âm thanh 音 từ trái tim 心 -> ý nghĩa, ý kiến.', '意味 (いみ), 意見, 注意' FROM kanji_entries WHERE character_text = '意';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 4, 'Người từng trải suy ngẫm -> suy nghĩ, cân nhắc.', '考える (かんがえる)' FROM kanji_entries WHERE character_text = '考';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 5, 'Bắn tên 矢 đúng vào miệng 口 -> hiểu biết, quen biết.', '知る (しる), 知らせる' FROM kanji_entries WHERE character_text = '知';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 6, 'Trái tim 心 mang điều xấu -> xấu, dở.', '悪い (わるい)' FROM kanji_entries WHERE character_text = '悪';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 7, 'Một 一 dừng lại đúng chỗ 止 -> chính xác, đúng.', '正しい (ただしい), お正月' FROM kanji_entries WHERE character_text = '正';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 8, 'Hai nét trên đôi chân 儿 -> nguồn gốc, khỏe mạnh.', '元気 (げんき)' FROM kanji_entries WHERE character_text = '元';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 9, 'Thật thà, ngay thẳng, chân thực.', '写真 (しゃしん), 真ん中' FROM kanji_entries WHERE character_text = '真';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 10, 'Trái tim 心 đập vội -> vội vàng, gấp, tàu nhanh.', '急ぐ (いそぐ), 急行 (きゅうこう)' FROM kanji_entries WHERE character_text = '急';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 11, 'Phụ nữ 女 dưới mái nhà 宀 -> bình yên, an toàn, rẻ.', '安い (やすい), 安全 (あんぜん), 安心' FROM kanji_entries WHERE character_text = '安';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 12, 'Nhạc cụ trên gỗ 木 -> vui vẻ, âm nhạc.', '楽しい (たのしい), 音楽 (おんがく)' FROM kanji_entries WHERE character_text = '楽';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 13, 'Lúa 禾 gặt bằng dao 刂 -> lợi ích, tiện lợi.', '便利 (べんり), 利用' FROM kanji_entries WHERE character_text = '利';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 14, 'Người 亻 làm việc nhẹ nhàng -> tiện lợi, bưu phẩm.', '便利 (べんり), 不便 (ふべん)' FROM kanji_entries WHERE character_text = '便';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 42, id, 15, 'Con bò 牛 quý hiếm tại chùa 寺 -> đặc biệt.', '特別 (とくべつ), 特急 (とっきゅう)' FROM kanji_entries WHERE character_text = '特';

-- Group 43: Cơ thể, Sức khỏe & Đời sống (16)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 1, 'Người 亻 + gốc rễ 本 -> cơ thể, thể chất.', '体 (からだ), 体育館' FROM kanji_entries WHERE character_text = '体';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 2, 'Bộ 疒 (bệnh) bọc lấy chữ 丙 -> bệnh tật.', '病気 (びょうき), 病院 (びょういん)' FROM kanji_entries WHERE character_text = '病';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 3, 'Tòa nhà lớn có tường bao -> bệnh viện, học viện.', '病院 (びょういん), 入院 (にゅういん)' FROM kanji_entries WHERE character_text = '院';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 4, 'Cỏ cây 艹 mang lại niềm vui 楽 -> thảo dược, thuốc.', '薬 (くすり)' FROM kanji_entries WHERE character_text = '薬';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 5, 'Bộ 食 (ăn) + 反 -> cơm, bữa ăn.', 'ご飯 (ごはん), 朝ご飯' FROM kanji_entries WHERE character_text = '飯';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 6, 'Miệng 口 nếm chưa chín 未 -> hương vị, ý nghĩa.', '味 (あじ), 意味 (いみ)' FROM kanji_entries WHERE character_text = '味';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 7, 'Con cừu 羊 + con mắt 目 -> mặc áo, đến nơi.', '着る (きる), 着く (つく), 着物' FROM kanji_entries WHERE character_text = '着';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 8, 'Người 亻 làm chủ 主 một nơi -> cư trú, sinh sống.', '住む (すむ), 住所 (じゅうしょ)' FROM kanji_entries WHERE character_text = '住';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 9, 'Mái nhà 宀 che chở gia đình -> nhà, gia đình.', '家 (いえ/うち), 家族 (かぞく)' FROM kanji_entries WHERE character_text = '家';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 10, 'Mái che trên đất -> gian phòng, cửa hiệu.', '部屋 (へや), 本屋 (ほんや)' FROM kanji_entries WHERE character_text = '屋';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 11, 'Xương tàn 歹 dưới nét nhất -> cái chết.', '死ぬ (しぬ)' FROM kanji_entries WHERE character_text = '死';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 12, 'Người 亻 hẹn ngày 昔 -> vay, mượn.', '借りる (かりる)' FROM kanji_entries WHERE character_text = '借';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 13, 'Thay mặt 代 trao tiền 貝 -> cho mượn, cho vay.', '貸す (かす)' FROM kanji_entries WHERE character_text = '貸';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 14, 'Ánh trăng non lúc chạng vạng -> buổi chiều tối.', '夕方 (ゆうがた), 夕食' FROM kanji_entries WHERE character_text = '夕';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 15, 'Tòa sảnh rộng trên nền đất 土.', '食堂 (しょくどう)' FROM kanji_entries WHERE character_text = '堂';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 43, id, 16, 'Cái bệ, cái đài; cũng dùng đếm xe/máy.', '台所 (だいどころ), 一台' FROM kanji_entries WHERE character_text = '台';

-- Group 44: Học tập, Thi cử & Tri thức (17)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 1, 'Dùng sức lực 力 để rèn luyện -> học hành.', '勉強 (べんきょう)' FROM kanji_entries WHERE character_text = '勉';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 2, 'Cây cung 弓 kéo căng đầy lực -> mạnh mẽ, học hành.', '勉強 (べんきょう), 強い (つよい)' FROM kanji_entries WHERE character_text = '強';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 3, 'Đôi cánh 羽 vỗ trắng 白 -> tập luyện, học tập.', '習う (ならう), 練習, 復習' FROM kanji_entries WHERE character_text = '習';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 4, 'Cầm thước 攵 dạy con trẻ 子 -> dạy học.', '教える (おしえる), 教室 (きょうしつ)' FROM kanji_entries WHERE character_text = '教';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 5, 'Mài đá 石 sáng bóng -> nghiên cứu.', '研究 (けんきゅう)' FROM kanji_entries WHERE character_text = '研';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 6, 'Tìm hiểu tận hang sâu 穴 -> nghiên cứu.', '研究 (けんきゅう), 研究室' FROM kanji_entries WHERE character_text = '究';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 7, 'Lời nói 言 đem thử thách -> thi cử, thử nghiệm.', '試験 (しけん), 試合' FROM kanji_entries WHERE character_text = '試';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 8, 'Con ngựa 馬 chạy kiểm tra -> thí nghiệm, kinh nghiệm.', '試験 (しけん), 経験 (けいけん)' FROM kanji_entries WHERE character_text = '験';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 9, 'Miệng 口 hé cửa 門 để hỏi -> câu hỏi, vấn đề.', '質問 (しつもん), 問題 (もんだい)' FROM kanji_entries WHERE character_text = '問';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 10, 'Đầu trang 頁 nêu chủ đề -> đề bài, vấn đề.', '問題 (もんだい), 宿題 (しゅくだい)' FROM kanji_entries WHERE character_text = '題';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 11, 'Thẻ tre 竹 khớp nhau 合 -> trả lời, đáp án.', '答える (こたえる), 答え (こたえ)' FROM kanji_entries WHERE character_text = '答';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 12, 'Dòng sông Hán 水 -> chữ Hán, Hán tự.', '漢字 (かんじ)' FROM kanji_entries WHERE character_text = '漢';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 13, 'Đứa trẻ 子 học chữ dưới mái nhà 宀.', '漢字 (かんじ), 文字 (もじ)' FROM kanji_entries WHERE character_text = '字';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 14, 'Sao chép hình ảnh, chụp hình.', '写真 (しゃしん), 写す (うつす)' FROM kanji_entries WHERE character_text = '写';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 15, 'Bản vẽ trong khung vuông 囗 -> bản đồ, thư viện.', '地図 (ちず), 図書館 (としょかん)' FROM kanji_entries WHERE character_text = '図';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 16, 'Sợi tơ 糸 dệt thành trang giấy -> giấy, bức thư.', '紙 (かみ), 手紙 (てがみ)' FROM kanji_entries WHERE character_text = '紙';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 44, id, 17, 'Chia ô ruộng 田 để vẽ tranh -> bức tranh, phim ảnh.', '映画 (えいが), 計画 (けいかく)' FROM kanji_entries WHERE character_text = '画';

-- Group 45: Du lịch, Địa điểm & Giao thông (18)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 1, 'Con ngựa 馬 ở trạm dịch 尺 -> nhà ga tàu điện.', '駅 (えき), 東京駅' FROM kanji_entries WHERE character_text = '駅';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 2, 'Cờ 方 dẫn đoàn người đi xa -> du lịch.', '旅行 (りょこう), 旅館 (りょかん)' FROM kanji_entries WHERE character_text = '旅';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 3, 'Đi lại 辶 thông suốt mọi nơi -> đi qua, đi học/làm.', '通う (かよう), 通る (とおる), 交通' FROM kanji_entries WHERE character_text = '通';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 4, 'Đoàn quân bước 辶 vận chuyển -> vận động, lái xe.', '運ぶ (はこぶ), 運動, 運転' FROM kanji_entries WHERE character_text = '運';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 5, 'Bánh xe 車 lăn xoay -> xoay, xe đạp, lái xe.', '自転車 (じてんしゃ), 運転 (うんてん)' FROM kanji_entries WHERE character_text = '転';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 6, 'Dừng 止 và bước ít 少 -> đi bộ.', '歩く (あるく), 散歩 (さんぽ)' FROM kanji_entries WHERE character_text = '歩';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 7, 'Chân bước nhanh trên đất 土 -> chạy.', '走る (はしる)' FROM kanji_entries WHERE character_text = '走';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 8, 'Hình dấu chân dừng lại -> dừng, ngừng.', '止まる (とまる), 止める (とめる)' FROM kanji_entries WHERE character_text = '止';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 9, 'Quay bước về nhà -> trở về.', '帰る (かえる), 帰国' FROM kanji_entries WHERE character_text = '帰';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 10, 'Đưa bước 辶 gửi vật đi -> gửi, tiễn.', '送る (おくる)' FROM kanji_entries WHERE character_text = '送';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 11, 'Đi ra bước 辶 đón khách -> đón tiếp.', '迎える (むかえる)' FROM kanji_entries WHERE character_text = '迎';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 12, 'Mảnh đất 土 đầy nắng 昜 -> địa điểm, bãi, sân.', '場所 (ばしょ), 売り場, 駐車場' FROM kanji_entries WHERE character_text = '場';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 13, 'Cánh cửa 戸 + chiếc rìu 斤 -> nơi chốn.', '場所 (ばしょ), 台所 (だいどころ)' FROM kanji_entries WHERE character_text = '所';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 14, 'Đất 土 trải dài -> mặt đất, bản đồ, tàu điện ngầm.', '地図 (ちず), 地下鉄 (ちかてつ)' FROM kanji_entries WHERE character_text = '地';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 15, 'Chia ranh giới ruộng 田 -> thế giới.', '世界 (せかい)' FROM kanji_entries WHERE character_text = '界';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 16, 'Tòa tháp cao ở kinh đô -> Tokyo, Kyoto.', '東京 (とうきょう), 京都 (きょうと)' FROM kanji_entries WHERE character_text = '京';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 17, 'Tòa nhà công cộng lớn -> thư viện, lữ quán.', '図書館 (としょかん), 旅館 (りょかん)' FROM kanji_entries WHERE character_text = '館';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 45, id, 18, 'Khoảng không dưới mái nhà 广 -> rộng lớn.', '広い (ひろい), 広場' FROM kanji_entries WHERE character_text = '広';

-- Group 46: Công việc, Giao dịch & Kinh tế (17)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 1, 'Người 亻 làm công việc của kẻ sĩ 士 -> công việc.', '仕事 (しごと), 仕方 (しかた)' FROM kanji_entries WHERE character_text = '仕';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 2, 'Cầm bút ghi công việc -> sự việc, công việc.', '仕事 (しごと), 食事, 用事' FROM kanji_entries WHERE character_text = '事';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 3, 'Lễ tế thần 礻 trên đất 土 -> công ty, xã hội, đền.', '会社 (かいしゃ), 神社 (じんじゃ)' FROM kanji_entries WHERE character_text = '社';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 4, 'Công việc lớn của ngành nghề -> tiết học, tăng ca.', '授業 (じゅぎょう), 残業, 卒業' FROM kanji_entries WHERE character_text = '業';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 5, 'Hình thước thợ -> nhà máy, công việc.', '工場 (こうじょう), 工事' FROM kanji_entries WHERE character_text = '工';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 6, 'Kéo thước dài dựng nhà -> xây dựng.', '建てる (たてる), 建物 (たてもの)' FROM kanji_entries WHERE character_text = '建';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 7, 'Kẻ sĩ 士 đưa hàng ra chân -> bán hàng.', '売る (うる), 売り場 (うりば)' FROM kanji_entries WHERE character_text = '売';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 8, 'Lưới 罒 chụp lên vỏ sò tiền 貝 -> mua.', '買う (かう), 買い物 (かいもの)' FROM kanji_entries WHERE character_text = '買';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 9, 'Kim loại 金 quý thứ nhì -> bạc, ngân hàng.', '銀行 (ぎんこう)' FROM kanji_entries WHERE character_text = '銀';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 10, 'Đong gạo 米 bằng đấu 斗 -> chi phí, món ăn.', '料理 (りょうり), 無料 (むりょう)' FROM kanji_entries WHERE character_text = '料';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 11, 'Bàn tay cầm mảnh thịt 月 -> có, nổi tiếng.', '有名 (ゆうめい), 有料' FROM kanji_entries WHERE character_text = '有';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 12, 'Cái thùng có ngăn sử dụng -> dùng, việc bận.', '用事 (ようじ), 用意 (ようい)' FROM kanji_entries WHERE character_text = '用';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 13, 'Ba hộp chồng lên nhau -> sản phẩm, đồ đạc.', '品物 (しなもの), 食品' FROM kanji_entries WHERE character_text = '品';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 14, 'Hai chiếc rìu cân giá trị tiền 貝 -> câu hỏi, chất lượng.', '質問 (しつもん), 品質' FROM kanji_entries WHERE character_text = '質';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 15, 'Lời nói 言 đếm bằng số mười 十 -> kế hoạch, đồng hồ.', '計画 (けいかく), 時計 (とけい)' FROM kanji_entries WHERE character_text = '計';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 16, 'Chung của mọi người -> công viên.', '公園 (こうえん)' FROM kanji_entries WHERE character_text = '公';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 46, id, 17, 'Chữ 七 (bảy) + 刀 (dao) -> cắt, thân thiết.', '切る (きる), 親切 (しんせつ), 大切' FROM kanji_entries WHERE character_text = '切';

-- Group 47: Tự nhiên, Màu sắc & Sinh vật (16)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 1, 'Cánh buồm đón côn trùng nhỏ bay theo -> cơn gió, cảm cúm.', '風 (かぜ), 台風 (たいふう), 風邪' FROM kanji_entries WHERE character_text = '風';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 2, 'Nước 氵 mênh mông như đàn cừu 羊 -> đại dương, phương Tây.', '洋服 (ようふく), 西洋' FROM kanji_entries WHERE character_text = '洋';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 3, 'Mặt trời 日 vừa nhô trên số mười 十 -> sáng sớm, nhanh.', '早い (はやい), 早起き' FROM kanji_entries WHERE character_text = '早';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 4, 'Mặt trời 日 và mặt trăng 月 cùng tỏa sáng -> sáng sủa.', '明るい (あかるい), 説明 (せつめい), 明日' FROM kanji_entries WHERE character_text = '明';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 5, 'Mặt trời 日 chiếu hình ra giữa 央 -> chiếu phim.', '映画 (えいが)' FROM kanji_entries WHERE character_text = '映';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 6, 'Không có mặt trời 日 để thấy âm thanh 音 -> tối tăm.', '暗い (くらい)' FROM kanji_entries WHERE character_text = '暗';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 7, 'Ống khói đen xì trên ngọn lửa 灬 -> màu đen.', '黒い (くろい), 黒板' FROM kanji_entries WHERE character_text = '黒';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 8, 'Lửa lớn đốt rực đỏ -> màu đỏ.', '赤い (あかい), 赤ちゃん' FROM kanji_entries WHERE character_text = '赤';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 9, 'Màu xanh ngọc bích của bầu trời/cây non.', '青い (あおい), 青空' FROM kanji_entries WHERE character_text = '青';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 10, 'Sắc thái, màu sắc.', '色 (いろ), 景色 (けしき)' FROM kanji_entries WHERE character_text = '色';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 11, 'Chữ 大 (lớn) thêm một chấm tai -> con chó.', '犬 (いぬ)' FROM kanji_entries WHERE character_text = '犬';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 12, 'Hình cặp sừng của con bò.', '牛肉 (ぎゅうにく), 牛乳 (ぎゅうにゅう)' FROM kanji_entries WHERE character_text = '牛';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 13, 'Hình con chim có mào, mắt và 4 chấm móng vuốt.', '鳥 (とり), 焼き鳥' FROM kanji_entries WHERE character_text = '鳥';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 14, 'Cánh đồng bên làng 里 -> đồng quê, rau dã ngoại.', '野菜 (やさい), 野球 (やきゅう)' FROM kanji_entries WHERE character_text = '野';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 15, 'Ô vuông chia bờ thửa ruộng -> cánh đồng.', '田んぼ (たんぼ), 山田' FROM kanji_entries WHERE character_text = '田';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 47, id, 16, 'Nước 氵 tụ lại thành cái ao -> ao hồ, pin.', '池 (いけ), 電池 (でんち)' FROM kanji_entries WHERE character_text = '池';

-- Group 48: Hành động, Biến đổi & Khái niệm N4 (18)
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 1, 'Khởi đầu mới từ nền tảng -> bắt đầu.', '始める (はじめる), 始まる (はじまる)' FROM kanji_entries WHERE character_text = '始';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 2, 'Cuộn sợi tơ 糸 vào mùa đông 夂 -> kết thúc.', '終わる (おわる), 終点' FROM kanji_entries WHERE character_text = '終';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 3, 'Hai tay đẩy chốt cánh cửa 門 -> mở ra.', '開ける (あける), 開く (あく/ひらく)' FROM kanji_entries WHERE character_text = '開';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 4, 'Người đứng vững hai chân trên mặt đất -> đứng lên.', '立つ (たつ), 役に立つ (やくにたつ)' FROM kanji_entries WHERE character_text = '立';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 5, 'Bước chân 彳 dừng trước ngôi chùa 寺 -> chờ đợi.', '待つ (まつ)' FROM kanji_entries WHERE character_text = '待';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 6, 'Bàn tay 扌 cầm giữ vật -> cầm, mang theo.', '持つ (もつ), 気持ち (きもち)' FROM kanji_entries WHERE character_text = '持';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 7, 'Đàn chim 隹 đậu trên cây 木 -> tụ họp, sưu tầm.', '集める (あつめる), 集まる (あつまる)' FROM kanji_entries WHERE character_text = '集';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 8, 'Người 亻 chế tác đồ vật -> làm, chế tạo, viết văn.', '作る (つくる), 作文 (さくぶん)' FROM kanji_entries WHERE character_text = '作';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 9, 'Đôi mắt 目 nhìn thẳng -> ngay thẳng, sửa chữa.', '直す (なおす), 直る (なおる)' FROM kanji_entries WHERE character_text = '直';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 10, 'Bắn cung tên phóng đi -> phát âm, xuất phát.', '発音 (はつおん), 出発' FROM kanji_entries WHERE character_text = '発';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 11, 'Vật nặng 重 có sức lực 力 đẩy -> chuyển động.', '動く (うごく), 自動車, 運動' FROM kanji_entries WHERE character_text = '動';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 12, 'Đồ vật, sinh vật (bộ Ngưu 牛).', '食べ物 (たべもの), 動物, 荷物' FROM kanji_entries WHERE character_text = '物';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 13, 'Âm thanh phát ra từ miệng.', '音 (おと), 音楽 (おんがく)' FROM kanji_entries WHERE character_text = '音';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 14, 'Bước qua cửa ra đi -> quá khứ, năm ngoái.', '去年 (きょねん)' FROM kanji_entries WHERE character_text = '去';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 15, 'Rót dòng nước 氵 tập trung vào một điểm -> chú ý.', '注意 (ちゅうい), 注文 (ちゅうもん)' FROM kanji_entries WHERE character_text = '注';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 16, 'Há miệng 欠 ngân nga bài ca -> hát, bài hát.', '歌 (うた), 歌う (うたう)' FROM kanji_entries WHERE character_text = '歌';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 17, 'Chồng chất nhiều lớp -> nặng nề, quan trọng.', '重い (おもい)' FROM kanji_entries WHERE character_text = '重';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 48, id, 18, 'Hai buổi tối 夕 chồng lên -> nhiều, số đông.', '多い (おおい)' FROM kanji_entries WHERE character_text = '多';

-- ========================================================
-- 5. Seed 48 Core N4 Grammar Points (IDs 43..90) & 96 Examples
-- ========================================================
INSERT INTO jlpt_grammar_points (id, topic_id, code, jlpt_level, pattern, structure, meaning, explanation, common_mistakes, display_order) VALUES
-- Group 51: Khả năng, Dự định & Thói quen mới (7)
(43, 51, 'N4_GR_01_POTENTIAL', 'N4', 'Thể khả năng (V-られる / V-える)', 'Nhóm 1: u->e+る | Nhóm 2: bỏ る+られる | する->できる | 来る->来られる', 'Có thể làm ...', 'Diễn tả năng lực cá nhân hoặc điều kiện hoàn cảnh cho phép làm gì. Tân ngữ thường chuyển từ trợ từ を sang が.', 'Dễ nhầm られる của thể khả năng với られる của thể bị động: thể khả năng nhóm 1 đổi sang hàng え (VD: 書く -> 書ける, còn bị động là 書かれる).', 1),
(44, 51, 'N4_GR_01_TSUMORI', 'N4', 'V-る / V-ない つもりです', 'Động từ thể từ điển / thể ない + つもりです', 'Dự định sẽ (không) làm ...', 'Diễn tả ý định cá nhân đã suy nghĩ từ trước của người nói.', 'Phân biệt với 〜予定です: つもり là ý định cá nhân có thể thay đổi; 予定 là lịch trình khách quan đã ấn định (VD: lịch họp, chuyến bay).', 2),
(45, 51, 'N4_GR_01_YOTEI', 'N4', 'V-る / Nの 予定です', '[V(từ điển) / N + の] + 予定です', 'Dự kiến là / Theo kế hoạch sẽ ...', 'Thông báo lịch trình, kế hoạch đã lên sẵn ở công ty, trường học hoặc chuyến đi.', 'Không ghép thẳng danh từ với 予定です mà phải thêm trợ từ の (VD: 旅行の予定です).', 3),
(46, 51, 'N4_GR_01_YOU_NI_NARU', 'N4', 'V-る / V-ない ようになります', 'Động từ (thường là khả năng/tự động từ) + ようになります', 'Trở nên có thể / Dần dần (không) ...', 'Diễn tả sự biến đổi trạng thái từ chưa làm được sang làm được hoặc thay đổi thói quen theo thời gian.', 'Phân biệt rõ với 〜ようにします: ようになる là kết quả biến đổi tự nhiên; ようにする là hành động cố gắng chủ động của bản thân.', 4),
(47, 51, 'N4_GR_01_YOU_NI_SURU', 'N4', 'V-る / V-ない ようにしています', 'V(từ điển / ない) + ようにする / ようにしています', 'Cố gắng / Tạo thói quen làm ...', 'Biểu thị nỗ lực duy trì một thói quen tốt hoặc tránh làm điều không tốt hằng ngày.', 'Nếu dùng thể tiếp diễn ようにしています mang nghĩa thói quen đang cố duy trì thường xuyên; còn ようにしてください dùng khi nhắc nhở người khác.', 5),
(48, 51, 'N4_GR_01_TE_MIRU', 'N4', 'V-てみます', 'Động từ thể て + みます', 'Thử làm ... xem sao', 'Thử làm một hành động để kiểm tra kết quả hoặc trải nghiệm cảm giác.', 'Phân biệt: 〜てみる (làm thử xem kết quả thế nào) vs 〜たことがある (đã từng làm trong quá khứ).', 6),
(49, 51, 'N4_GR_01_TE_SHIMAU', 'N4', 'V-てしまいます', 'Động từ thể て + しまいます (văn nói: ちゃう/じゃう)', 'Lỡ làm mất / Làm xong hoàn toàn', 'Có 2 sắc thái quan trọng: (1) Hoàn tất trọn vẹn một việc; (2) Tiếc nuối vì lỡ xảy ra điều ngoài ý muốn.', 'Hay đi cùng phó từ もう (đã xong hết rồi) hoặc うっかり (lỡ sơ ý).', 7),

-- Group 52: Lời khuyên, Mệnh lệnh, Chuẩn bị & Phỏng đoán (7)
(50, 52, 'N4_GR_02_HOU_GA_II', 'N4', 'V-た / V-ない ほうがいいです', 'Động từ thể た / thể ない + ほうがいいです', 'Nên / Không nên làm ...', 'Đưa ra lời khuyên trực tiếp cho người nghe rằng phương án này tốt hơn.', 'Khác bẫy: Khi khuyên NÊN làm dùng thể QUÁ KHỨ V-た (食べたほうがいい), không dùng V-る; khi khuyên KHÔNG NÊN mới dùng V-ない.', 1),
(51, 52, 'N4_GR_02_KAMOSHIRENAI', 'N4', '〜かもしれません', 'Thể thông thường (Aな/N bỏ だ) + かもしれません', 'Có lẽ, có thể là ...', 'Phỏng đoán khả năng xảy ra khoảng 50% — người nói không chắc chắn.', 'Chú ý: Trước かもしれません, danh từ và tính từ な KHÔNG dùng だ (VD: 雨かもしれません, không nói 雨だかもしれません).', 2),
(52, 52, 'N4_GR_02_DESHOU', 'N4', '〜でしょう / 〜だろう', 'Thể thông thường (Aな/N bỏ だ) + でしょう', 'Chắc là / Có lẽ là (xác suất cao)', 'Phỏng đoán dựa trên căn cứ, dự báo thời tiết hoặc hỏi xác nhận nhẹ nhàng với đối phương.', 'Phân biệt: でしょう (xác suất ~70–80%, lịch sự) vs かもしれません (~50%, không chắc).', 3),
(53, 52, 'N4_GR_02_HAZU', 'N4', '〜はずです', 'V(thông thường) / Aい / Aな+な / N+の + はずです', 'Chắc chắn là (theo suy luận có căn cứ)', 'Người nói suy luận logic dựa vào bằng chứng, lịch trình hoặc quy luật thực tế.', 'Phân biệt bẫy: Với quá khứ hoặc chuyện đáng lẽ xảy ra nhưng không đúng thực tế, dùng はずでした hoặc はずがありません (không thể nào có chuyện).', 4),
(54, 52, 'N4_GR_02_MEIREI_KINSHI', 'N4', 'Thể Mệnh lệnh & Thể Cấm đoán (V-ろ / V-るな)', 'Mệnh lệnh: N1 u->e | N2 bỏ る+ろ | Cấm: V(từ điển) + な', 'Hãy ...! / Không được ...!', 'Thể mạnh dùng trong biển báo giao thông (止まれ), khẩu hiệu cổ vũ (頑張れ), hoặc tình huống khẩn cấp.', 'Cực kỳ thô lỗ nếu dùng nói chuyện giao tiếp thường ngày với người lạ hoặc cấp trên.', 5),
(55, 52, 'N4_GR_02_NASAI', 'N4', 'V(bỏ ます) + なさい', 'Động từ bỏ ます + なさい', 'Hãy làm ... đi', 'Lời sai bảo nhẹ nhàng từ cha mẹ nói với con cái, giáo viên nói với học sinh hoặc đề thi.', 'Thân mật hơn ってください nhưng chỉ dùng từ trên xuống dưới (không dùng với cấp trên).', 6),
(56, 52, 'N4_GR_02_TE_OKU', 'N4', 'V-ておきます', 'Động từ thể て + おきます (văn nói: とく)', 'Làm sẵn / Để nguyên trạng thái đó', 'Chuẩn bị trước cho một việc sắp tới hoặc giữ nguyên tình trạng hiện tại.', 'Phân biệt với 〜てあります: 〜ておきます nhấn mạnh hành động chuẩn bị trước của người nói; 〜てあります miêu tả kết quả đang bày sẵn.', 7),

-- Group 53: Câu điều kiện & Nghịch lý (7)
(57, 53, 'N4_GR_03_TARA', 'N4', '〜たら (Điều kiện / Khi)', 'Thể た (V/A/N quá khứ thông thường) + ら', 'Nếu ... / Sau khi ... thì', 'Mẫu điều kiện linh hoạt nhất: dùng được cho giả định, tương lai và cả chuỗi sự kiện xảy ra sau một mốc thời gian.', 'Có thể kết hợp lời mời, yêu cầu ở vế sau (VD: 駅に着いたら、電話してください).', 1),
(58, 53, 'N4_GR_03_BA', 'N4', '〜ば (Điều kiện giả định)', 'V(u->e+ば) / Aい(い->ければ) / Aな・N(なら)', 'Nếu ... thì', 'Nhấn mạnh điều kiện cần thiết để dẫn đến kết quả hợp lý ở vế sau.', 'Bẫy hay sai: Không dùng hành động ý chí mạnh/yêu cầu ở vế sau nếu vế trước cũng là hành động của cùng chủ ngữ (khi có mệnh lệnh/yêu cầu ưu tiên dùng 〜たら).', 2),
(59, 53, 'N4_GR_03_TO', 'N4', '〜と (Quy luật tất yếu)', 'V(từ điển / ない) / A・N(thông thường) + と', 'Hễ ... là / Cứ ... thì', 'Diễn tả quy luật tự nhiên, thao tác máy móc, chỉ đường hoặc kết quả tất yếu xảy ra ngay sau hành động.', 'TUYỆT ĐỐI KHÔNG dùng ý chí, rủ rê, mệnh lệnh (たい/てください/ましょう) ở vế sau của 〜と.', 3),
(60, 53, 'N4_GR_03_NARA', 'N4', '〜なら (Điều kiện theo ngữ cảnh)', 'N / Aな / V(thông thường) + なら', 'Nếu là ... thì (dựa trên lời người kia nói)', 'Đưa ra lời khuyên hoặc gợi ý dựa trên thông tin đối phương vừa đề cập.', 'So sánh 4 điều kiện: と (quy luật/chỉ đường) • ば (điều kiện logic) • たら (sau khi/giả sử đa năng) • なら (tiếp nhận chủ đề đối phương vừa nói).', 4),
(61, 53, 'N4_GR_03_TEMO', 'N4', '〜ても / 〜でも', 'Vて / Aくて / Aな・N+で + も', 'Dù ... cũng ...', 'Diễn tả sự nhượng bộ: dù điều kiện vế trước xảy ra thì kết quả vế sau vẫn không thay đổi.', 'Hay kết hợp cùng nghi vấn từ いくら〜ても (dù bao nhiêu đi nữa) hoặc どんなに〜ても.', 5),
(62, 53, 'N4_GR_03_NONI', 'N4', '〜のに (Tuy... nhưng lại)', 'Thể thông thường (Aな/N + な) + のに', 'Mặc dù ... vậy mà ...', 'Thể hiện sự ngạc nhiên, thất vọng hoặc bất mãn vì kết quả trái ngược với dự đoán.', 'Phân biệt: けれど/が (nối khách quan trung tính) vs のに (chứa cảm xúc tiếc nuối/trách móc và KHÔNG dùng câu mệnh lệnh ở vế sau).', 6),
(63, 53, 'N4_GR_03_NODE', 'N4', '〜ので (Bởi vì... nên)', 'Thể thông thường (Aな/N + な) + ので', 'Vì ... nên ... (nhẹ nhàng, khách quan)', 'Diễn đạt nguyên nhân – kết quả một cách lịch sự, khách quan hơn から.', 'Không nhầm cách chia: trước ので với danh từ/tính từ な phải thêm な (VD: 雨なので, không phải 雨だので).', 7),

-- Group 54: Cho – Nhận & Hành động giúp đỡ (6)
(64, 54, 'N4_GR_04_AGERU_MORAU_KURERU', 'N4', 'あげます / もらいます / くれます', 'Người cho は Người nhận に Vật を あげる/くれる | Người nhận は Người cho に/から もらう', 'Cho / Nhận / Ai đó cho mình', 'Phân biệt chiều cho-nhận: あげる (mình/người trong cho người khác), くれる (người khác cho mình/người nhà mình), もらう (mình nhận từ ai).', 'Bẫy kinh điển JLPT: KHÔNG BAO GIỜ dùng あげる khi người khác cho mình; phải dùng くれる.', 1),
(65, 54, 'N4_GR_04_TE_AGERU', 'N4', '〜てあげます', 'Động từ thể て + あげます', 'Làm giúp ai đó việc gì', 'Mình (hoặc người thứ 3) làm giúp một việc tốt cho người khác.', 'Cẩn thận khi nói với cấp trên hoặc người không thân: dùng 〜てあげます dễ gây cảm giác ban ơn; nên dùng 〜ましょうか thay thế.', 2),
(66, 54, 'N4_GR_04_TE_MORAU', 'N4', '〜てもらいます / 〜ていただきます', 'Động từ thể て + もらいます (kính ngữ: いただきます)', 'Nhờ / Được ai đó làm giúp việc gì', 'Chủ ngữ là người nhận hành động giúp đỡ (tác nhân hành động đi với trợ từ に hoặc から).', 'So sánh: 友達に教えてもらった (chủ ngữ "tôi" nhờ bạn dạy) vs 友達が教えてくれた (chủ ngữ "bạn" tự nguyện dạy cho tôi).', 3),
(67, 54, 'N4_GR_04_TE_KURERU', 'N4', '〜てくれます / 〜てくださいます', 'Động từ thể て + くれます (kính ngữ: くださいます)', 'Ai đó làm giúp cho mình', 'Nhấn mạnh lòng tốt của người khác (chủ ngữ là người thực hiện hành động + が/は) làm gì cho bản thân hoặc người nhà mình.', 'Thường dùng để bày tỏ lòng biết ơn mà không cần chuyển chủ ngữ về "tôi".', 4),
(68, 54, 'N4_GR_04_TE_ITADAKEMASENKA', 'N4', '〜ていただけませんか / 〜てくれませんか', 'Động từ thể て + いただけませんか / くれませんか', 'Anh/chị có thể làm giúp tôi ... được không?', 'Cách nhờ vả lịch sự cao hơn 〜てください, tôn trọng quyền từ chối của người nghe.', 'Cấp độ lịch sự tăng dần: てくれる？ -> てくれませんか -> ていただけませんか.', 5),
(69, 54, 'N4_GR_04_TE_SUMIMASEN', 'N4', '〜てすみません / 〜てよかったです', 'Vて / Vなくて + すみません・よかったです', 'Xin lỗi vì đã... / Thật may vì đã...', 'Diễn đạt lý do xin lỗi, cảm ơn hoặc cảm giác nhẹ nhõm sau một sự việc.', 'Nhớ đổi phủ định sang 〜なくて (VD: 行けなくてすみません - xin lỗi vì đã không thể đi).', 6),

-- Group 55: Trích dẫn, Định ngữ & Thời điểm (7)
(70, 55, 'N4_GR_05_TO_IIMASHITA', 'N4', '〜と言いました (Trích dẫn)', '「Câu trực tiếp」/ Thể thông thường + と言いました', 'Đã nói rằng ...', 'Tường thuật lại lời nói trực tiếp (trong ngoặc 「」) hoặc gián tiếp (dùng thể thông thường + と).', 'Khi chuyển sang gián tiếp nhớ chuyển đại từ/thời gian và chia động từ/tính từ về thể thông thường (danh từ/tính từ な thêm だ).', 1),
(71, 55, 'N4_GR_05_TE_IMASU_QUOTE', 'N4', '〜と書いてあります / 〜と言っています', '「Nội dung」/ Thể thông thường + と書いてあります・言っています', 'Có viết là ... / Đang nói rằng ...', 'Thông báo nội dung biển báo, bảng hiệu hoặc lời truyền đạt của người khác.', 'Dùng 言っています (thể tiếp diễn) khi thuật lại ý kiến/thói quen của người thứ 3.', 2),
(72, 55, 'N4_GR_05_NOUN_MODIFIER', 'N4', 'Mệnh đề bổ nghĩa danh từ', 'Thể thông thường (Aな+な / N+の) + Danh từ', 'Danh từ mà (ai đó đã làm/đang mặc...)', 'Đưa cả một mệnh đề lên trước để xác định rõ danh từ phía sau (VD: 昨日買った本 = cuốn sách đã mua hôm qua).', 'Bẫy trợ từ: Chủ ngữ trong mệnh đề định ngữ dùng が hoặc の, tuyệt đối KHÔNG dùng は bên trong cụm bổ nghĩa.', 3),
(73, 55, 'N4_GR_05_EMBEDDED_Q', 'N4', 'Câu hỏi lồng (〜か / 〜かどうか)', 'Từ để hỏi + Thể thông thường + か / Thể thông thường + かどうか', '... là gì không / ... có hay không', 'Lồng câu hỏi có từ để hỏi (〜か) hoặc câu hỏi Yes/No (〜かどうか) vào trong câu lớn hơn (VD: 分かりません, 知っていますか).', 'Trước か và かどうか không dùng です hoặc ます (sai: 行くかどうか分かりません -> đúng; 行きますかどうか -> sai).', 4),
(74, 55, 'N4_GR_05_NAGARA', 'N4', 'V1(bỏ ます) + ながら、V2', 'V1(bỏ ます) + ながら + V2', 'Vừa làm V1 vừa làm V2', 'Hai hành động diễn ra đồng thời bởi cùng một chủ ngữ; hành động chính nhấn mạnh nằm ở V2.', 'Nếu là hai hành động của 2 người khác nhau thì không dùng ながら mà dùng 〜間に.', 5),
(75, 55, 'N4_GR_05_TOKI', 'N4', '〜時 (Khi / Lúc)', 'V(る/た/ている) / Aい / Aな+な / N+の + 時', 'Khi / Lúc ...', 'Chỉ thời điểm diễn ra hành động ở vế sau.', 'Điểm dễ sai nhất ở N4: V-る時 (trước khi/lúc sắp làm) khác hoàn toàn với V-た時 (sau khi đã làm xong). VD: 日本へ行く時 (lúc đi Nhật) vs 日本へ行った時 (sau khi đã đến Nhật).', 6),
(76, 55, 'N4_GR_05_MAE_ATO', 'N4', '〜前に / 〜あとで', 'V(từ điển) / Nの + 前に | V(た) / Nの + あとで', 'Trước khi ... / Sau khi ...', 'Sắp xếp thứ tự thời gian giữa hai sự việc.', 'Chú ý động từ đi kèm: Trước 前に LUÔN dùng V-る (ngay cả khi câu ở quá khứ); trước あとで LUÔN dùng V-た.', 7),

-- Group 56: Tự – Tha động từ, Trạng thái & Tính chất (7)
(77, 56, 'N4_GR_06_TE_ARU', 'N4', 'N が V(tha động từ)-てあります', 'Danh từ + が + Tha động từ thể て + あります', 'Đã được ... sẵn rồi (kết quả hành động có chủ đích)', 'Miêu tả kết quả hiện tại của một hành động do con người cố ý thực hiện từ trước.', 'Phân biệt cực kỹ: 窓が開いています (tự động từ: cửa đang mở - chỉ trạng thái tự nhiên) vs 窓が開けてあります (tha động từ: cửa đã được ai đó mở sẵn).', 1),
(78, 56, 'N4_GR_06_TE_IKU_KURU', 'N4', '〜ていきます / 〜てきます', 'Động từ thể て + いきます / きます', 'Tiếp tục về tương lai / Diễn biến từ quá khứ tới nay', 'Ngoài nghĩa không gian (mua rồi quay lại), ở N4 biểu thị biến đổi theo thời gian: てくる (dần trở nên tới hiện tại), ていく (tiếp tục hướng tới tương lai).', 'Ví dụ điển hình: 暖かくなってきました (Trời đã ấm dần lên rồi).', 2),
(79, 56, 'N4_GR_06_YASUI_NIKUI', 'N4', 'V(bỏ ます) + やすい / にくい', 'Động từ bỏ ます + やすいです / にくいです', 'Dễ làm ... / Khó làm ...', 'Đánh giá mức độ dễ hay khó khi sử dụng/thực hiện một hành động nào đó. Chia như tính từ đuôi い.', 'Không nhầm với 簡単 (đơn giản) hay 難しい (khó về kiến thức). やすい/にくい gắn trực tiếp với hành động (VD: 書きやすい = bút dễ viết).', 3),
(80, 56, 'N4_GR_06_SUGIRU', 'N4', 'V(bỏ ます) / A(bỏ い/な) + すぎます', '[V(bỏ ます) / Aい(bỏ い) / Aな] + すぎます', 'Quá ... (vượt mức bình thường)', 'Diễn tả mức độ quá đà, thường mang nghĩa không tốt hoặc quá sức.', 'Tính từ いい chuyển thành よすぎます; ない chuyển thành なさすぎます.', 4),
(81, 56, 'N4_GR_06_GARU', 'N4', 'A(bỏ い/な) + がっています', 'Tính từ cảm xúc (bỏ い/な) + がる / がっています', 'Có vẻ muốn / Thể hiện cảm giác ra ngoài (ngôi thứ 3)', 'Miêu tả cảm giác, mong muốn (たい -> たがる, ほしい -> ほしがる, 怖い -> 怖がる) của người thứ 3.', 'Ở tiếng Nhật không nói trực tiếp 彼は帰りたいです mà phải nói 彼は帰りたがっています.', 5),
(82, 56, 'N4_GR_06_MAMA', 'N4', 'V-た / V-ない / Nの + まま', 'V(た/ない) / Aい / Aな+な / N+の + まま', 'Giữ nguyên trạng thái đó mà ...', 'Diễn tả hành động tiếp theo diễn ra trong khi vẫn giữ nguyên trạng thái ban đầu (thường hơi bất thường).', 'Ví dụ rất hay thi: 電気をつけたまま寝てしまいました (Để nguyên đèn sáng mà ngủ quên mất).', 6),
(83, 56, 'N4_GR_06_BAKARI', 'N4', 'V-たばかり / V-てばかりいます', 'V-た + ばかりです / V-て + ばかりいます', 'Vừa mới làm xong / Suốt ngày chỉ toàn làm...', 'V-たばかり chỉ thời điểm vừa mới diễn ra theo cảm nhận người nói; V-てばかりいます chê trách làm lặp lại một việc quá nhiều.', 'Phân biệt với ところ: たばかり dùng được cho cả việc xảy ra vài ngày/tháng trước nếu người nói thấy vẫn "mới".', 7),

-- Group 57: Bị động, Sai khiến, Mục đích & Kính ngữ (7)
(84, 57, 'N4_GR_07_PASSIVE', 'N4', 'Thể Bị động (V-(ら)れる)', 'Nhóm 1: u->a+れる | Nhóm 2: bỏ る+られる | する->される | 来る->来られる', 'Bị / Được làm ...', 'Chủ thể chịu tác động từ người/vật khác (tác nhân thường đi với trợ từ に hoặc によって).', 'Tiếng Nhật hay dùng "bị động phiền toái" (VD: 雨に降られた = bị mưa rơi vào người; 隣の人に足を踏まれた = bị người bên cạnh dẫm vào chân).', 1),
(85, 57, 'N4_GR_07_CAUSATIVE', 'N4', 'Thể Sai khiến (V-(さ)せる)', 'Nhóm 1: u->a+せる | Nhóm 2: bỏ る+させる | する->させる | 来る->来させる', 'Bắt / Cho phép ai làm ...', 'Người có thẩm quyền ra lệnh (bắt) hoặc cho phép người khác thực hiện hành động. Người thực hiện đi với を (tự động từ) hoặc に (tha động từ).', 'Rất hay kết hợp với てください để xin phép: 私にやらせてください (Xin hãy cho phép tôi làm việc này).', 2),
(86, 57, 'N4_GR_07_CAUSATIVE_PASSIVE', 'N4', 'Bị động Sai khiến (V-(さ)せられる)', 'Nhóm 1: u->a+される (trừ す->させられる) | Nhóm 2: させられる', 'Bị bắt phải làm ...', 'Diễn tả cảm giác miễn cưỡng khi bị người khác (cấp trên, bố mẹ, thầy cô) ép làm điều mình không muốn.', 'Chú ý dạng rút gọn phổ biến của động từ nhóm 1: 書かせる -> 書かされる (trừ động từ đuôi す như 話す -> 話させられる).', 3),
(87, 57, 'N4_GR_07_TAMENI', 'N4', 'V-る / Nの ために (Mục đích / Lợi ích)', '[V(từ điển) / N + の] + ために', 'Để làm ... / Vì lợi ích của ...', 'Diễn đạt mục đích có ý chí chủ động của người thực hiện hoặc lợi ích hướng về một danh từ.', 'Phân biệt cực quan trọng với ように: ために đi với động từ CÓ Ý CHÍ và cùng một chủ ngữ ở hai vế.', 4),
(88, 57, 'N4_GR_07_YOUNI_PURPOSE', 'N4', 'V-る / V-ない ように (Mục đích đạt trạng thái)', 'V(khả năng / tự động từ / thể ない) + ように', 'Để sao cho có thể / Để không bị...', 'Diễn đạt mục đích hướng tới một trạng thái khả năng hoặc phòng tránh rủi ro.', 'So sánh: N4 漢字が書けるようになるために ❌ -> đúng là 書けるように ⭕ (sau khả năng/thể ない dùng ように, không dùng ために).', 5),
(89, 57, 'N4_GR_07_SONKEIGO', 'N4', 'Tôn kính ngữ (おVになります / 特別形)', 'お + V(bỏ ます) + になります | いらっしゃる・おっしゃる・なさる', 'Kính trọng hành động của người nghe/bề trên', 'Nâng cao vị thế hành động của đối phương (khách hàng, thầy cô, cấp trên).', 'Không bao giờ dùng Tôn kính ngữ cho hành động của chính bản thân mình!', 6),
(90, 57, 'N4_GR_07_KENJOUGO', 'N4', 'Khiêm nhường ngữ (おVします / 特別形)', 'お + V(bỏ ます) + します (いたす) | 参る・申す・いただく・拝見する', 'Hạ mình khi nói hành động của bản thân hướng về người trên', 'Thể hiện sự tôn trọng bằng cách hạ thấp hành động của mình khi giao tiếp với khách hàng hoặc cấp trên.', 'Phân biệt cặp: 先生が来られました (Tôn kính) vs 私が参りました (Khiêm nhường).', 7);

INSERT INTO jlpt_grammar_examples (grammar_point_id, japanese_text, reading_text, vietnamese_translation, display_order) VALUES
(43, '私は日本語を少し話すことができますし、漢字も読めます。', 'わたしはにほんごをすこしはなすことができますし、かんじもよめます。', 'Tôi vừa có thể nói tiếng Nhật một chút vừa đọc được chữ Hán.', 1),
(43, '忙しくて、今日は早く帰られません。', 'いそがしくて、きょうははやくかえられません。', 'Vì bận nên hôm nay tôi không thể về sớm.', 2),
(44, '来年、日本の大学院へ進学するつもりです。', 'らいねん、にほんのだいがくいんへしんがくするつもりです。', 'Năm sau tôi dự định sẽ học lên cao học ở Nhật.', 1),
(44, '明日は忙しいので、どこへも行かないつもりです。', 'あしたはいそがしいので、どこへもいかないつもりです。', 'Vì ngày mai bận nên tôi định sẽ không đi đâu cả.', 2),
(45, '飛行機は午後三時に成田空港に着く予定です。', 'ひこうきはごごさんじになりたくうこうにつくよていです。', 'Máy bay dự kiến sẽ hạ cánh xuống sân bay Narita lúc 3 giờ chiều.', 1),
(45, '来週の会議は三階の会議室で行う予定です。', 'らいしゅうのかいぎはさんかいのかいぎしつでおこなうよていです。', 'Cuộc họp tuần sau dự kiến tổ chức tại phòng họp tầng 3.', 2),
(46, '毎日練習して、やっと自転車に乗れるようになりました。', 'まいにちれんしゅうして、やっとじてんしゃにのれるようになりました。', 'Luyện tập mỗi ngày nên cuối cùng tôi đã đi được xe đạp.', 1),
(46, '最近、日本語のニュースが少し分かるようになりました。', 'さいきん、にほんごのニュースがすこしわかるようになりました。', 'Gần đây tôi đã dần hiểu được tin tức tiếng Nhật một chút.', 2),
(47, '健康のために、毎日野菜を食べるようにしています。', 'けんこうのために、まいにちやさいをたべるようにしています。', 'Vì sức khỏe, tôi cố gắng ăn rau mỗi ngày.', 1),
(47, '夜は十時以降にコーヒーを飲まないようにしています。', 'よるはじゅうじいこうにコーヒーをのまないようにしています。', 'Buổi tối sau 10 giờ tôi cố gắng không uống cà phê.', 2),
(48, 'この靴は履きやすそうなので、履いてみます。', 'このくつははきやすそうなので、はいてみます。', 'Đôi giày này trông có vẻ dễ đi nên tôi sẽ xỏ thử xem.', 1),
(48, '納豆はまだ食べたことがないので、一度食べてみたいです。', 'なっとうはまだたべたことがないので、いちどたべてみたいです。', 'Tôi chưa từng ăn natto bao giờ nên muốn ăn thử một lần.', 2),
(49, '電車の中に大事な傘を忘れてしまいました。', 'でんしゃのなかにだいじなかさをわすれてしまいました。', 'Tôi lỡ bỏ quên mất chiếc ô quan trọng trên tàu điện.', 1),
(49, '今日の宿題はもう全部やってしまいました。', 'きょうのしゅくだいはもうぜんぶやってしまいました。', 'Bài tập về nhà hôm nay tôi đã làm xong hết cả rồi.', 2),

(50, '熱があるなら、今日はお風呂に入らないほうがいいですよ。', 'ねつがあるなら、きょうはおふろにはいらないほうがいいですよ。', 'Nếu đang sốt thì hôm nay bạn không nên tắm bồn đâu.', 1),
(50, '道が混んでいるので、電車で行ったほうがいいです。', 'みちがこんでいるので、でんしゃでいったほうがいいです。', 'Vì đường đang đông nên bạn nên đi bằng tàu điện.', 2),
(51, '午後は雨が降るかもしれませんから、傘を持って行きましょう。', 'ごごはあめがふるかもしれませんから、かさをもっていきましょう。', 'Buổi chiều có lẽ trời sẽ mưa nên hãy mang ô theo nhé.', 1),
(51, '田中さんはもう家へ帰ったかもしれません。', 'たなかさんはもういえへかえったかもしれません。', 'Anh Tanaka có lẽ đã về nhà rồi.', 2),
(52, '明日は晴れて、暖かい一日になるでしょう。', 'あしたははれて、あたたかいいちにちになるでしょう。', 'Ngày mai trời sẽ nắng và trở thành một ngày ấm áp.', 1),
(52, 'N4の合格発表は来月ですね。緊張するでしょう。', 'エヌよんのごうかくはっぴょうはらいげつですね。きんちょうするでしょう。', 'Thông báo kết quả N4 là tháng sau nhỉ. Chắc bạn hồi hộp lắm.', 2),
(53, '毎日二時間勉強したから、試験に合格できるはずです。', 'まいにちにじかんべんきょうしたから、しけんにごうかくできるはずです。', 'Vì mỗi ngày đều học 2 tiếng nên chắc chắn sẽ đỗ kỳ thi.', 1),
(53, 'さっき送ったばかりなので、荷物はまだ届いていないはずです。', 'さっきおくったばかりなので、にもつはまだとどいていないはずです。', 'Vì vừa mới gửi lúc nãy nên hành lý chắc chắn vẫn chưa tới đâu.', 2),
(54, '危ない！止まれ！', 'あぶない！とまれ！', 'Nguy hiểm! Dừng lại!', 1),
(54, 'この部屋には絶対に入るな。', 'このへやにはぜったいにはいるな。', 'Tuyệt đối không được bước vào căn phòng này.', 2),
(55, '寝る前にちゃんと歯を磨きなさい。', 'ねるまえにちゃんとはをみがきなさい。', 'Trước khi đi ngủ hãy đánh răng đàng hoàng đi con.', 1),
(55, 'テストを始めます。次の文を読みなさい。', 'テストをはじめます。つぎのぶんをよみなさい。', 'Bắt đầu bài thi. Hãy đọc đoạn văn sau.', 2),
(56, 'お客さんが来る前に、部屋を掃除しておきます。', 'おきゃくさんがくるまえに、へやをそうじしておきます。', 'Trước khi khách đến, tôi sẽ dọn sẵn phòng trước.', 1),
(56, '会議の資料はそのまま机の上に置いておいてください。', 'かいぎのしりょうはそのままつくえのうえにおいておいてください。', 'Tài liệu cuộc họp xin cứ để nguyên trên bàn nhé.', 2),

(57, '日本へ着いたら、すぐに連絡してください。', 'にほんへついたら、すぐにれんらくしてください。', 'Khi nào đến Nhật Bản thì hãy liên lạc ngay nhé.', 1),
(57, 'もし一億円あったら、大きい家を買いたいです。', 'もしいちおくえんあったら、おおきいいえをかいたいです。', 'Nếu có 100 triệu yên, tôi muốn mua một ngôi nhà lớn.', 2),
(58, 'たくさん練習すれば、日本語が上手になりますよ。', 'たくさんれんしゅうすれば、にほんごがじょうずになりますよ。', 'Nếu luyện tập nhiều thì tiếng Nhật sẽ giỏi lên đấy.', 1),
(58, '安ければ、買おうと思います。', 'やすければ、かおうとおもいます。', 'Nếu rẻ thì tôi định sẽ mua.', 2),
(59, 'このボタンを押すと、お釣りが出ます。', 'このボタンをおすと、おつりがでます。', 'Hễ bấm nút này thì tiền thừa sẽ ra.', 1),
(59, '春になると、きれいな桜が咲きます。', 'はるになると、きれいなさくらがさきます。', 'Cứ đến mùa xuân là hoa anh đào đẹp lại nở.', 2),
(60, '京都へ行くなら、秋が一番おすすめですよ。', 'きょうとへいくなら、あきがいちばんおすすめですよ。', 'Nếu đi Kyoto thì mùa thu là đáng gợi ý nhất đấy.', 1),
(60, '電子辞書なら、あの電気屋が一番安いですよ。', 'でんしじしょなら、あのでんきやがいちばんやすいですよ。', 'Nếu là kim từ điển thì cửa hàng điện máy kia rẻ nhất đấy.', 2),
(61, '何度説明しても、なかなか分かってもらえません。', 'なんどせつめいしても、なかなかわかってもらえません。', 'Dù giải thích bao nhiêu lần cũng chẳng chịu hiểu cho.', 1),
(61, '雨が降っても、サッカーの試合は行います。', 'あめがふっても、サッカーのしあいはおこないます。', 'Dù trời có mưa thì trận đấu bóng đá vẫn diễn ra.', 2),
(62, '目覚まし時計をかけたのに、寝坊してしまいました。', 'めざましどけいをかけたのに、ねぼうしてしまいました。', 'Rõ ràng đã đặt đồng hồ báo thức vậy mà vẫn ngủ quên mất.', 1),
(62, 'このレストランは高いのに、あまり美味しくないです。', 'このレストランはたかいのに、あまりおいしくないです。', 'Nhà hàng này đắt vậy mà không ngon lắm.', 2),
(63, '風邪を引いたので、今日のパーティーには行けません。', 'かぜをひいたので、きょうのパーティーにはいけません。', 'Vì bị cảm rồi nên hôm nay tôi không thể đến bữa tiệc.', 1),
(63, '明日は試験なので、今夜は早く寝ます。', 'あしたはしけんなので、こんやははやくねます。', 'Vì ngày mai thi nên tối nay tôi ngủ sớm.', 2),

(64, '誕生日に母に花をあげました。', 'たんじょうびにははにはなをあげました。', 'Vào ngày sinh nhật tôi đã tặng hoa cho mẹ.', 1),
(64, '佐藤さんが私にお土産をくれました。', 'さとうさんがわたしにおみやげをくれました。', 'Chị Sato đã tặng quà lưu niệm cho tôi.', 2),
(65, '道に迷っている観光客に駅への道を教えてあげました。', 'みちにまよっているかんこうきゃくにえきへのみちをおしえてあげました。', 'Tôi đã chỉ đường ra ga giúp vị khách du lịch bị lạc.', 1),
(65, '友達の引っ越しを手伝ってあげました。', 'ともだちのひっこしをてつだってあげました。', 'Tôi đã giúp bạn chuyển nhà.', 2),
(66, '分からない漢字を田中さんに教えてもらいました。', 'わからないかんじをたなかさんにおしえてもらいました。', 'Tôi đã được anh Tanaka chỉ cho chữ Hán không biết.', 1),
(66, '先生に推薦状を書いていただきました。', 'せんせいにすいせんじょうをかいていただきました。', 'Tôi đã vinh dự được thầy viết thư giới thiệu cho.', 2),
(67, '母が私のために温かいお弁当を作ってくれました。', 'ははがわたしのためにあたたかいおべんとうをつくってくれました。', 'Mẹ đã làm hộp cơm ấm áp cho tôi.', 1),
(67, '部長が新しい仕事を丁寧に説明してくださいました。', 'ぶちょうがあたらしいしごとをていねいにせつめいしてくださいました。', 'Trưởng phòng đã giải thích công việc mới một cách tận tình cho tôi.', 2),
(68, 'すみませんが、この書類の書き方を教えていただけませんか。', 'すみませんが、このしょるいのかきかたをおしえていただけませんか。', 'Xin lỗi, anh/chị có thể chỉ giúp tôi cách viết giấy tờ này được không ạ?', 1),
(68, 'ちょっとこの荷物を持ってくれませんか。', 'ちょっとこのにもつをもってくれませんか。', 'Bạn cầm giúp tôi hành lý này một chút được không?', 2),
(69, '約束の時間に遅れてすみませんでした。', 'やくそくのじかんにおくれてすみませんでした。', 'Xin lỗi vì tôi đã đến muộn giờ hẹn.', 1),
(69, '日本へ留学できて本当によかったです。', 'にほんへりゅうがくできてほんとうによかったです。', 'Có thể đi du học Nhật Bản thật là tuyệt vời quá.', 2),

(70, '先生は「来週テストがあります」と言いました。', 'せんせいは「らいしゅうテストがあります」といいました。', 'Thầy giáo đã nói: "Tuần sau có bài kiểm tra".', 1),
(70, '山田さんは明日遅れると言っていました。', 'やまださんはあしたおくれるといっていました。', 'Anh Yamada có nói là ngày mai anh ấy sẽ đến muộn.', 2),
(71, '入り口に「撮影禁止」と書いてあります。', 'いりぐちに「さつえいきんし」とかいてあります。', 'Ở lối vào có viết là "Cấm quay phim chụp ảnh".', 1),
(71, '天気予報では、明日は雪が降ると言っていました。', 'てんきよほうでは、あしたはゆきがふるといっていました。', 'Theo dự báo thời tiết thì ngày mai tuyết sẽ rơi.', 2),
(72, 'これは去年私が京都で撮った写真です。', 'これはきょねんわたしがきょうとでとったしゃしんです。', 'Đây là bức ảnh tôi đã chụp ở Kyoto năm ngoái.', 1),
(72, 'あそこで本を読んでいる人は私の兄です。', 'あそこでほんをよんでいるひとはわたしのあにです。', 'Người đang đọc sách ở đằng kia là anh trai tôi.', 2),
(73, '明日の会議が何時に始まるか知っていますか。', 'あしたのかいぎがなんじにはじまるかしっていますか。', 'Bạn có biết cuộc họp ngày mai bắt đầu lúc mấy giờ không?', 1),
(73, 'この店が日曜日も開いているかどうか調べてみます。', 'このみせがにちようびもあいているかどうかしらべてみます。', 'Tôi sẽ kiểm tra xem cửa hàng này Chủ nhật có mở cửa hay không.', 2),
(74, '音楽を聞きながら、コーヒーを飲んでいます。', 'おんがくをききながら、コーヒーをのんでいます。', 'Tôi vừa nghe nhạc vừa uống cà phê.', 1),
(74, 'アルバイトをしながら、大学に通っています。', 'アルバイトをしながら、だいがくにかよっています。', 'Tôi vừa đi làm thêm vừa đi học đại học.', 2),
(75, '日本へ行く時、東京駅で友達に会いました。', 'にほんへいくとき、とうきょうえきでともだちにあいました。', 'Trên đường đi Nhật, tôi đã gặp bạn ở ga Tokyo.', 1),
(75, '朝起きた時、もう雪が積もっていました。', 'あさおきたとき、もうゆきがつもっていました。', 'Lúc sáng thức dậy thì tuyết đã phủ dày rồi.', 2),
(76, '寝る前に、必ず部屋の鍵をかけます。', 'ねるまえに、かならずへやのかぎをかけます。', 'Trước khi đi ngủ tôi nhất định khóa cửa phòng.', 1),
(76, '仕事が終わったあとで、みんなで食事に行きました。', 'しごとがおわったあとで、みんなでしょくじにいきました。', 'Sau khi xong việc mọi người đã cùng đi ăn.', 2),

(77, '壁にきれいな世界地図が貼ってあります。', 'かべにきれいなせかいちずがはってあります。', 'Trên tường có dán sẵn một tấm bản đồ thế giới đẹp.', 1),
(77, 'テーブルの上にお皿とコップが並べてあります。', 'テーブルのうえにおさらとコップがならべてあります。', 'Trên bàn đã bày sẵn đĩa và cốc.', 2),
(78, 'だんだん日本語の会話が上手になってきましたね。', 'だんだんにほんごのかいわがじょうずになってきましたね。', 'Giao tiếp tiếng Nhật của bạn ngày càng giỏi lên rồi đấy nhỉ.', 1),
(78, 'これからも日本の文化を学び続けていきたいです。', 'これからもにほんのぶんかをまなびつづけていきたいです。', 'Từ nay về sau tôi cũng muốn tiếp tục học văn hóa Nhật.', 2),
(79, 'このボールペンはとても軽くて書きやすいです。', 'このボールペンはとてもかるくてかきやすいです。', 'Cây bút bi này rất nhẹ và dễ viết.', 1),
(79, 'この靴は少し小さくて歩きにくいです。', 'このくつはすこしちいさくてあるきにくいです。', 'Đôi giày này hơi nhỏ nên khó đi bộ.', 2),
(80, '晩ご飯を食べすぎて、お腹が痛いです。', 'ばんごはんをたべすぎて、おなかがいたいです。', 'Vì ăn tối quá nhiều nên tôi bị đau bụng.', 1),
(80, 'この問題集は難しすぎて、一人では解けません。', 'このもんだいしゅうはむずかしすぎて、ひとりではとけません。', 'Quyển sách bài tập này quá khó, một mình tôi không giải nổi.', 2),
(81, '犬が外へ出たがっていますよ。', 'いぬがそとへでたがっていますよ。', 'Con chó có vẻ muốn ra ngoài đấy.', 1),
(81, '弟は新しいゲーム機をほしがっています。', 'おとうとはあたらしいゲームきをほしがっています。', 'Em trai tôi đang rất muốn có máy chơi game mới.', 2),
(82, '眼鏡をかけたまま寝てしまいました。', 'めがねをかけたままねてしまいました。', 'Tôi đã ngủ quên trong khi vẫn đeo nguyên kính.', 1),
(82, '靴を履いたまま部屋に入らないでください。', 'くつをはいたままへやにはいらないでください。', 'Xin đừng đi nguyên giày bước vào trong phòng.', 2),
(83, '先月日本へ来たばかりなので、まだ道が分かりません。', 'せんげつにほんへきたばかりなので、まだみちがわかりません。', 'Vì tháng trước mới tới Nhật nên tôi vẫn chưa rành đường.', 1),
(83, '弟は毎日ゲームをしてばかりいます。', 'おとうとはまいにちゲームをしてばかりいます。', 'Em trai tôi ngày nào cũng chỉ toàn chơi game.', 2),

(84, '満員電車の中で、知らない人に足を踏まれました。', 'まんいんでんしゃのなかで、しらないひとにあしをふまれました。', 'Trong chuyến tàu đông đúc tôi bị người lạ dẫm lên chân.', 1),
(84, '昨日帰る時、急に雨に降られて困りました。', 'きのうかえるとき、きゅうにあめにふられてこまりました。', 'Hôm qua lúc về nhà tôi bất ngờ bị mắc mưa nên rất khổ sở.', 2),
(85, '部長は田中さんを東京支店へ行かせました。', 'ぶちょうはたなかさんをとうきょうしてんへいかせました。', 'Trưởng phòng đã cử anh Tanaka đi tới chi nhánh Tokyo.', 1),
(85, '母は私に好きな大学を選ばせてくれました。', 'はははわたしにすきなだいがくをえらばせてくれました。', 'Mẹ đã cho phép tôi tự chọn trường đại học mình thích.', 2),
(86, '子供の頃、母に毎日ピアノを練習させられました。', 'こどものころ、ははにまいにちピアノをれんしゅうさせられました。', 'Hồi nhỏ tôi bị mẹ bắt luyện đàn piano mỗi ngày.', 1),
(86, '昨日の飲み会で、先輩にお酒を飲まされました。', 'きのうのみかいで、せんぱいにおさけをのまされました。', 'Ở buổi tiệc nhậu hôm qua tôi bị tiền bối ép uống rượu.', 2),
(87, '自分の店を持つために、一生懸命貯金しています。', 'じぶんのみせをもつために、いっしょうけんめいちょきんしています。', 'Để mở được cửa hàng của riêng mình, tôi đang dốc sức tiết kiệm tiền.', 1),
(87, '家族の健康のために、毎日栄養のある料理を作っています。', 'かぞくのけんこうのために、まいにちえいようのあるりょうりをつくっています。', 'Vì sức khỏe gia đình, mỗi ngày tôi đều nấu các món giàu dinh dưỡng.', 2),
(88, '漢字が読めるように、毎日十個ずつ練習しています。', 'かんじがよめるように、まいにちじゅっこずつれんしゅうしています。', 'Để có thể đọc được chữ Hán, mỗi ngày tôi luyện 10 chữ.', 1),
(88, '忘れないように、手帳にメモしておきます。', 'わすれないように、てちょうにメモしておきます。', 'Để không bị quên, tôi ghi chú sẵn vào sổ tay.', 2),
(89, '社長はもう会議室にお入りになりました。', 'しゃちょうはもうかいぎしつにおはいりになりました。', 'Giám đốc đã vào trong phòng họp rồi ạ.', 1),
(89, '先生、明日のお昼は何を召し上がりますか。', 'せんせい、あしたのおひるはなにをめしあがりますか。', 'Thưa thầy, trưa mai thầy sẽ dùng món gì ạ?', 2),
(90, '重そうですね。お荷物をお運びします。', 'おもそうですね。おにもつをおはこびします。', 'Trông nặng quá nhỉ. Để tôi mang hành lý giúp anh/chị ạ.', 1),
(90, '先生にいただいた本は、大切に拝見しました。', 'せんせいにいただいたほんは、たいせつにはいけんしました。', 'Cuốn sách thầy tặng tôi đã trân trọng đọc kỹ ạ.', 2);

-- ========================================================
-- 6. Seed 35 Curated N4 Grammar Quiz Questions (Topics 51..57)
-- ========================================================
INSERT INTO jlpt_quiz_questions (topic_id, question_text, question_reading, option_a, option_b, option_c, option_d, correct_option, explanation, display_order) VALUES
-- Topic 51
(51, '毎日練習して、やっとピアノが（　）ようになりました。', 'まいにちれんしゅうして、やっとピアノが（　）ようになりました。', '弾く', '弾ける', '弾かれる', '弾かせる', 1, 'Cấu trúc 「〜ようになる」 diễn tả sự biến đổi từ chưa làm được sang làm được thường đi cùng thể khả năng: 弾く -> 弾ける.', 1),
(51, '健康のために、夜遅く甘いものを（　）ようにしています。', 'けんこうのために、よるおそくあまいものを（　）ようにしています。', '食べない', '食べなくて', '食べなく', '食べないで', 0, 'Cấu trúc cố gắng tạo thói quen dùng thể từ điển hoặc thể ない + ようにしている -> 食べない.', 2),
(51, '飛行機は午後二時に（　）予定です。', 'ひこうきはごごにじに（　）よていです。', '着いて', '着いた', '着く', '着きます', 2, 'Trước 予定です dùng động từ thể từ điển (nguyên dạng): 着く予定です.', 3),
(51, 'この料理は美味しそうだから、ちょっと（　）みます。', 'このりょうりはおいしそうだから、ちょっと（　）みます。', '食べる', '食べて', '食べた', '食べ', 1, 'Mẫu "làm thử xem sao" dùng động từ thể て + みます -> 食べてみます.', 4),
(51, 'うっかりして、駅に傘を（　）しまいました。', 'うっかりして、えきにかさを（　）しまいました。', '忘れて', '忘れる', '忘れた', '忘れない', 0, 'Diễn tả sự tiếc nuối lỡ làm mất việc gì dùng thể て + しまいました.', 5),

-- Topic 52
(52, '熱が高いから、今日は無理を（　）ほうがいいですよ。', 'ねつがたかいから、きょうはむりを（　）ほうがいいですよ。', 'する', 'しない', 'して', 'しなくて', 1, 'Khuyên KHÔNG NÊN làm dùng V-ない + ほうがいいです (chỉ dùng V-た khi khuyên NÊN làm).', 1),
(52, '曇っているから、午後は雨が降る（　）。', 'くもっているから、ごごはあめがふる（　）。', 'はず', 'つもり', 'かもしれません', 'ほうがいい', 2, 'Phỏng đoán khả năng khoảng 50% khi nhìn thấy mây mù dùng 「〜かもしれません」.', 2),
(52, 'お客さんが来る前に、部屋を綺麗に掃除（　）。', 'おきゃくさんがくるまえに、へやをきれいにそうじ（　）。', 'してみます', 'しておきます', 'してあります', 'してしまいます', 1, 'Làm sẵn để chuẩn bị trước khi khách đến dùng 「V-ておきます」.', 3),
(52, '田中さんは真面目だから、今日の約束を忘れる（　）がありません。', 'たなかさんはまじめだから、きょうのやくそくをわすれる（　）がありません。', 'はず', 'つもり', 'よう', 'こと', 0, 'Phủ định suy luận logic ("chắc chắn không có chuyện...") dùng 「〜はずがありません」.', 4),
(52, '先生：「テストを始めます。名前を（　）。」', 'せんせい：「テストをはじめます。なまえを（　）。」', '書け', '書きなさい', '書くな', '書いてみる', 1, 'Giáo viên hướng dẫn học sinh nhẹ nhàng nhưng dứt khoát dùng 「V(bỏ ます) + なさい」.', 5),

-- Topic 53
(53, 'このボタンを（　）、冷たい水が出ます。', 'このボタンを（　）、つめたいみずがでます。', '押すと', '押すなら', '押したら', '押せば', 0, 'Thao tác máy móc tất yếu xảy ra kết quả tức thì dùng 「V-ると」.', 1),
(53, '「来月京都へ行くんです。」「京都へ行く（　）、金閣寺がおすすめですよ。」', '「らいげつきょうとへいくんです。」「きょうとへいく（　）、きんかくじがおすすめですよ。」', 'と', 'なら', 'ば', 'ても', 1, 'Tiếp nhận chủ đề đối phương vừa nói để đưa ra lời gợi ý dùng 「〜なら」.', 2),
(53, '急いで走った（　）、電車に間に合いませんでした。', 'いそいではしった（　）、でんしゃにまにあいませんでした。', 'から', 'ので', 'のに', 'ば', 2, 'Kết quả trái ngược kèm cảm giác tiếc nuối ("rõ ràng đã... vậy mà") dùng 「〜のに」.', 3),
(53, '明日は大切な試験（　）、今夜は早く寝ます。', 'あしたはたいせつなしけん（　）、こんやははやくねます。', 'なので', 'だから', 'のに', 'でも', 0, 'Danh từ nối trước ので phải thêm な -> 試験なので.', 4),
(53, 'いくら（　）、この問題の意味が分かりません。', 'いくら（　）、このもんだいのいみがわかりません。', '考えたら', '考えれば', '考えても', '考えると', 2, 'Cấu trúc 「いくら〜ても」 mang nghĩa "dù làm bao nhiêu đi nữa cũng không...".', 5),

-- Topic 54
(54, '友達が私に日本の綺麗な絵葉書を（　）。', 'ともだちがわたしににほんのきれいなえはがきを（　）。', 'あげました', 'くれました', 'もらいました', 'さしあげました', 1, 'Người khác (友達) tặng cho mình (私) bắt buộc dùng くれました (không dùng あげました).', 1),
(54, '先生に分からない文法を丁寧に説明して（　）。', 'せんせいにわからないぶんぽうをていねいにせつめいして（　）。', 'あげました', 'やりました', 'いただきました', 'くださりました', 2, 'Mình nhận được sự giúp đỡ từ thầy giáo (tác nhân đi với に) dùng khiêm nhường ngữ 「〜ていただきました」.', 2),
(54, '母が私のために温かい料理を作って（　）。', 'ははがわたしのためにあたたかいりょうりをつくって（　）。', 'あげました', 'もらいました', 'くれました', 'いただきました', 2, 'Chủ ngữ là người thân (母が) làm giúp cho mình (私のために) dùng 「〜てくれました」.', 3),
(54, 'すみませんが、この漢字の読み方を教えて（　）。', 'すみませんが、このかんじのよみかたをおしえて（　）。', 'いただけませんか', 'あげませんか', 'もらいませんか', 'やりませんか', 0, 'Câu nhờ vả lịch sự chuẩn N4 là 「〜ていただけませんか」.', 4),
(54, '約束の時間に（　）すみませんでした。', 'やくそくのじかんに（　）すみませんでした。', '遅れる', '遅れて', '遅れた', '遅れ', 1, 'Nêu lý do xin lỗi dùng thể て + すみませんでした -> 遅れてすみませんでした.', 5),

-- Topic 55
(55, 'あそこで眼鏡を（　）人は田中先生です。', 'あそこでめがねを（　）ひとはたなかせんせいです。', 'かけています', 'かけている', 'かけて', 'かけてある', 1, 'Bổ nghĩa cho danh từ 人 dùng thể thông thường (plain form): かけている人.', 1),
(55, '明日の会議が何時に始まる（　）、まだ分かりません。', 'あしたのかいぎがなんじにはじまる（　）、まだわかりません。', 'か', 'かどうか', 'と', 'を', 0, 'Câu hỏi lồng có từ để hỏi (何時) dùng trợ từ 「か」 (không dùng かどうか).', 2),
(55, 'いつも音楽を（　）ながら、部屋を掃除します。', 'いつもおんがくを（　）ながら、へやをそうじします。', '聞く', '聞いて', '聞き', '聞いた', 2, 'Mẫu vừa làm V1 vừa làm V2 dùng V1(bỏ ます) + ながら -> 聞きながら.', 3),
(55, '日本へ（　）時、お土産に時計を買いました。（đang ở Nhật rồi mới mua）', 'にほんへ（　）とき、おみやげにとけいをかいました。', '行く', '行った', '行って', '行きます', 1, 'Hành động chính xảy ra SAU KHI đã tới Nhật nên trước 時 dùng quá khứ V-た -> 行った時.', 4),
(55, 'ご飯を食べる（　）、手を洗ってください。', 'ごはんをたべる（　）、てをあらってください。', 'まえに', 'あとで', 'ながら', 'まま', 0, 'Trước まえに luôn dùng động từ thể từ điển (食べるまえに = trước khi ăn).', 5),

-- Topic 56
(56, '壁に美しい絵が（　）あります。', 'かべにうつくしいえが（　）あります。', '飾って', '飾られて', '飾る', '飾った', 0, 'Cấu trúc miêu tả đồ vật đã được ai đó bày sẵn 「N が V(tha động từ)てあります」.', 1),
(56, 'この傘は軽くて、とても使い（　）です。', 'このかさはかるくて、とてもつかい（　）です。', 'やすい', 'にくい', 'すぎる', 'まま', 0, 'Diễn tả tính chất dễ dùng của đồ vật dùng V(bỏ ます) + やすい -> 使いやすい.', 2),
(56, '昨夜は飲み（　）、今朝は頭が痛いです。', 'さくやはのみ（　）、けさはあたまがいたいです。', 'やすくて', 'すぎて', 'ながら', 'てしまって', 1, 'Uống quá đà dẫn đến đau đầu dùng V(bỏ ます) + すぎて -> 飲みすぎて.', 3),
(56, 'テレビを（　）まま、寝てしまいました。', 'テレビを（　）まま、ねてしまいました。', 'つける', 'つけて', 'つけた', 'つけ', 2, 'Để nguyên trạng thái đã bật từ trước mà ngủ quên dùng thể た + まま -> つけたまま.', 4),
(56, '子供が新しいおもちゃを（　）います。', 'こどもがあたらしいおもちゃを（　）います。', 'ほしい', 'ほしがって', 'ほしくて', 'ほしく', 1, 'Nói về mong muốn của ngôi thứ 3 (子供) dùng ほしい -> ほしがっています.', 5),

-- Topic 57
(57, '電車の中で隣の人に足を（　）。', 'でんしゃのなかでとなりのひとにあしを（　）。', '踏みました', '踏まれました', '踏ませました', '踏めました', 1, 'Bị người khác dẫm lên chân (bị động phiền toái) dùng thể bị động 踏まれました.', 1),
(57, '子供の頃、よく兄に部屋を掃除（　）。', 'こどものころ、よくあににへやをそうじ（　）。', 'しました', 'されました', 'させられました', 'させました', 2, 'Bị anh trai bắt phải dọn phòng (miễn cưỡng) dùng bị động sai khiến させられました.', 2),
(57, '日本語が話せる（　）、毎日会話の練習をしています。', 'にほんごがはなせる（　）、まいにちかいわのれんしゅうをしています。', 'ために', 'ように', 'ほど', 'ので', 1, 'Mục đích đi sau động từ khả năng (話せる) bắt buộc dùng 「〜ように」, không dùng ために.', 3),
(57, '先生はもう教室にお入り（　）ましたか。', 'せんせいはもうきょうしつにおはいり（　）ましたか。', 'し', 'なり', 'いたし', 'ください', 1, 'Tôn kính ngữ dành cho hành động của thầy giáo là 「お + V(bỏ ます) + になります」.', 4),
(57, 'お荷物をお持ち（　）。（Tôi xin phép xách hành lý giúp quý khách）', 'おにもつをおもち（　）。', 'になります', 'します', 'くださいます', 'なさいます', 1, 'Khiêm nhường ngữ cho hành động của chính mình giúp người khác dùng 「お + V(bỏ ます) + します」.', 5);

