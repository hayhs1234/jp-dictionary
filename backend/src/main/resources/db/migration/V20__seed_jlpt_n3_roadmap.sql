-- ========================================================
-- Migration V20: Seed Complete JLPT N3 Roadmap Data
-- - 12 Vocabulary Topics (330 N3 entries: 30 existing V10 + 300 curated)
-- - 15 Kanji Groups (365 genuine N3 Kanji, 0 overlap with N5/N4)
-- - 10 Grammar Functional Groups (70 N3 patterns, 140 examples, 50 quiz questions)
-- ========================================================

SET NAMES utf8mb4;

-- ========================================================
-- 1. Seed JLPT N3 Topics (Vocab 61..72, Kanji 81..95, Grammar 101..110)
-- ========================================================
INSERT INTO jlpt_topics (id, code, jlpt_level, skill_type, title, description, display_order, estimated_minutes, is_published) VALUES
(61, 'N3_VOCAB_01', 'N3', 'VOCAB', 'Phát triển bản thân, Mục tiêu & Thử thách', 'Từ vựng N3 về nỗ lực, mục tiêu, thành công, thực lực và vượt qua thử thách.', 1, 25, TRUE),
(62, 'N3_VOCAB_02', 'N3', 'VOCAB', 'Tâm lý, Cảm xúc & Phẩm chất con người', 'Từ vựng biểu đạt cảm xúc phức tạp, tính cách, thái độ và tâm trạng ở trình độ N3.', 2, 25, TRUE),
(63, 'N3_VOCAB_03', 'N3', 'VOCAB', 'Giao tiếp, Truyền đạt & Quan hệ xã hội', 'Từ vựng thuyết phục, hiểu lầm, đồng tình, phản đối và ứng xử giao tiếp N3.', 3, 25, TRUE),
(64, 'N3_VOCAB_04', 'N3', 'VOCAB', 'Công việc, Công sở & Kinh doanh', 'Từ vựng xin việc, phỏng vấn, hợp đồng, báo cáo, quản lý và doanh nghiệp.', 4, 25, TRUE),
(65, 'N3_VOCAB_05', 'N3', 'VOCAB', 'Học thuật, Trường học & Tri thức', 'Từ vựng nghiên cứu, khảo sát, so sánh, luận văn, thi tuyển và khoa học.', 5, 25, TRUE),
(66, 'N3_VOCAB_06', 'N3', 'VOCAB', 'Xã hội, Tin tức, Pháp luật & Môi trường', 'Từ vựng cốt lõi cho đọc hiểu báo chí N3 về chính trị, pháp luật, dân số và môi trường.', 6, 25, TRUE),
(67, 'N3_VOCAB_07', 'N3', 'VOCAB', 'Đời sống, Gia đình & Sinh hoạt thường nhật', 'Từ vựng việc nhà, tiết kiệm, thuê nhà, mua sắm, bảo quản và nấu ăn N3.', 7, 25, TRUE),
(68, 'N3_VOCAB_08', 'N3', 'VOCAB', 'Sức khỏe, Y tế & Thiên nhiên', 'Từ vựng khám chữa bệnh, triệu chứng, khí hậu, thiên tai và sinh thái tự nhiên.', 8, 25, TRUE),
(69, 'N3_VOCAB_09', 'N3', 'VOCAB', 'Du lịch, Giao thông, Quy định & Sự cố', 'Từ vựng di chuyển bằng tàu xe, thủ tục hành chính, quy định công cộng và xử lý sự cố.', 9, 25, TRUE),
(70, 'N3_VOCAB_10', 'N3', 'VOCAB', 'Tính từ N3 trọng tâm (い / な)', 'Các tính từ mô tả mức độ, độ chính xác, giá trị và đánh giá hay xuất hiện trong đề N3.', 10, 25, TRUE),
(71, 'N3_VOCAB_11', 'N3', 'VOCAB', 'Phó từ, Liên từ & Thành ngữ N3', 'Các phó từ biểu thị mức độ, bất ngờ, liên từ mạch văn đọc hiểu và thành ngữ thiết yếu.', 11, 25, TRUE),
(72, 'N3_VOCAB_12', 'N3', 'VOCAB', 'Động từ N3 mở rộng & Cặp Tự – Tha động từ', 'Các cặp tự – tha động từ trung cấp và động từ kép quan trọng trong đề thi N3.', 12, 25, TRUE),
(81, 'N3_KANJI_01', 'N3', 'KANJI', 'Chính trị, Pháp luật & Quy chuẩn', 'Nhóm Kanji về nhà nước, luật pháp, trật tự, quyền hạn, trách nhiệm và quyết định.', 1, 25, TRUE),
(82, 'N3_KANJI_02', 'N3', 'KANJI', 'Kinh tế, Tài chính & Giao dịch', 'Nhóm Kanji bộ Bối và khái niệm tiền bạc, chi phí, thu nhập, thương mại và số lượng.', 2, 25, TRUE),
(83, 'N3_KANJI_03', 'N3', 'KANJI', 'Công việc, Tổ chức & Hiệu quả', 'Nhóm Kanji bộ Lực và khái niệm nghề nghiệp, bộ phận, thiết bị, năng lực và thành quả.', 3, 25, TRUE),
(84, 'N3_KANJI_04', 'N3', 'KANJI', 'Tâm lý, Ý chí & Nhận thức (Bộ Tâm)', 'Nhóm Kanji bộ Tâm (心・忄) và bộ Kiến (見) về cảm xúc, ghi nhớ, nghi ngờ và hy vọng.', 4, 25, TRUE),
(85, 'N3_KANJI_05', 'N3', 'KANJI', 'Ngôn ngữ, Truyền đạt & Đàm luận (Bộ Ngôn)', 'Nhóm Kanji bộ Ngôn (言) và bộ Khẩu (口) về giải thích, bàn luận, báo tin và phát âm.', 5, 25, TRUE),
(86, 'N3_KANJI_06', 'N3', 'KANJI', 'Hành động tay & Xử lý (Bộ Thủ)', 'Nhóm Kanji bộ Thủ (扌) và bộ Đao/Phác về thao tác, nắm giữ, sắp xếp và cạnh tranh.', 6, 25, TRUE),
(87, 'N3_KANJI_07', 'N3', 'KANJI', 'Di chuyển, Đường đi & Phương hướng (Bộ Xước)', 'Nhóm Kanji bộ Xước (辶), bộ Túc/Chu về tiến lùi, tốc độ, lạc đường và đi lại.', 7, 25, TRUE),
(88, 'N3_KANJI_08', 'N3', 'KANJI', 'Cư trú, Địa điểm & Không gian (Bộ Miên・Môn)', 'Nhóm Kanji bộ Miên (宀), Môn (門) và Phụ (阝) về nhà cửa, phòng ốc, cửa ải và địa hình.', 8, 25, TRUE),
(89, 'N3_KANJI_09', 'N3', 'KANJI', 'Con người, Gia đình & Xã hội (Bộ Nhân・Nữ)', 'Nhóm Kanji bộ Nhân (亻), bộ Nữ (女) về vai trò gia đình, kính trọng và phẩm chất người.', 9, 25, TRUE),
(90, 'N3_KANJI_10', 'N3', 'KANJI', 'Cơ thể, Sức khỏe & Đời sống hằng ngày', 'Nhóm Kanji về bộ phận cơ thể, giấc ngủ, mệt mỏi, bữa ăn, thói quen sinh hoạt N3.', 10, 25, TRUE),
(91, 'N3_KANJI_11', 'N3', 'KANJI', 'Thời gian, Số lượng & Trình tự', 'Nhóm Kanji về chu kỳ, kỳ hạn, quá khứ – hiện tại, thứ tự và ước hẹn thời gian.', 11, 25, TRUE),
(92, 'N3_KANJI_12', 'N3', 'KANJI', 'Thiên nhiên, Thời tiết, Thực vật & Sinh vật', 'Nhóm Kanji bộ Mộc, Thảo, Thủy, Hỏa về hoa anh đào, dòng chảy, khí hậu và động thực vật.', 12, 25, TRUE),
(93, 'N3_KANJI_13', 'N3', 'KANJI', 'Đời sống, Đồ vật, Văn hóa & Nghệ thuật', 'Nhóm Kanji bộ Mễ, Mịch, Cân về vật dụng, trang phục, biểu diễn và văn hóa Nhật.', 13, 25, TRUE),
(94, 'N3_KANJI_14', 'N3', 'KANJI', 'Tương tác, Biến đổi & Điều chỉnh', 'Nhóm Kanji chỉ biến hóa, đối chiếu, trao đổi, nghiên cứu, tích lũy và kỹ thuật.', 14, 25, TRUE),
(95, 'N3_KANJI_15', 'N3', 'KANJI', 'Tính chất, Đánh giá & Khái niệm tổng hợp', 'Nhóm Kanji tính từ và khái niệm đánh giá mức độ, hình dáng, tốt xấu, cân bằng N3.', 15, 25, TRUE),
(101, 'N3_GRAMMAR_01', 'N3', 'GRAMMAR', 'Thời điểm, Khoảng thời gian & Diễn biến', 'Phân biệt うちに・間に・最中に, trình tự điều kiện てからでないと và 際に・たびに・ついでに.', 1, 30, TRUE),
(102, 'N3_GRAMMAR_02', 'N3', 'GRAMMAR', 'Nguyên nhân, Kết quả & Hệ quả', 'Phân biệt sắc thái tích cực/tiêu cực おかげで・せいで, nguyên nhân khách quan によって・ことから・あまり・につき.', 2, 30, TRUE),
(103, 'N3_GRAMMAR_03', 'N3', 'GRAMMAR', 'Điều kiện & Giả định trung cấp', 'Cấu trúc giả định としたら, điều kiện tối thiểu さえ〜ば, tiên quyết ないことには, nhượng bộ ものの・たとえ〜ても.', 3, 30, TRUE),
(104, 'N3_GRAMMAR_04', 'N3', 'GRAMMAR', 'Mức độ, Xu hướng & Giới hạn', 'Diễn tả tỷ lệ thuận ほど・〜ば〜ほど, xu hướng biến đổi 一方だ・つつある và mức độ きる・だけでなく.', 4, 30, TRUE),
(105, 'N3_GRAMMAR_05', 'N3', 'GRAMMAR', 'Khẳng định, Đánh giá & Suy luận logic', 'Phân biệt はずがない・わけがない・わけではない・わけにはいかない, suy đoán に違いない・恐れがある và べきだ.', 5, 30, TRUE),
(106, 'N3_GRAMMAR_06', 'N3', 'GRAMMAR', 'Thái độ, Sắc thái & Cảm nhận', 'Sắc thái giả vờ ふりをする, khuynh hướng がち, cảm nhận ngoại hình っぽい・らしい và bế tắc ようがない.', 6, 30, TRUE),
(107, 'N3_GRAMMAR_07', 'N3', 'GRAMMAR', 'Đối chiếu, Bổ sung & Nhượng bộ', 'Liên kết đối lập に対して・一方で・反面, phê phán くせに, bất ngờ わりに, trang trọng にもかかわらず và むしろ.', 7, 30, TRUE),
(108, 'N3_GRAMMAR_08', 'N3', 'GRAMMAR', 'Cấu trúc văn viết, Báo chí & Trích dẫn', 'Chủ đề について・に関して, lập trường にとって, tư cách として, trích dẫn によると・ということだ và てはじめて.', 8, 30, TRUE),
(109, 'N3_GRAMMAR_09', 'N3', 'GRAMMAR', 'Cảm xúc, Mong muốn & Tác động N3', 'Cảm xúc dâng trào てたまらない, mong muốn てほしい, bỏ qua ずに, để mặc っぱなし, かけ và 向き・向け.', 9, 30, TRUE),
(110, 'N3_GRAMMAR_10', 'N3', 'GRAMMAR', 'Hội thoại tự nhiên, Nỗ lực & Kính ngữ N3', 'Quyết tâm てみせる, sắp sửa ようとする, tần suất Vることがある, rút gọn hội thoại và kính ngữ công sở N3.', 10, 30, TRUE);

-- ========================================================
-- 2. Insert 300 Curated N3 Dictionary Entries (ID-agnostic)
-- ========================================================
CREATE TEMPORARY TABLE tmp_n3_vocab_seed (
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

INSERT INTO tmp_n3_vocab_seed VALUES
('N3-101', 61, 1, 346, '努力', 'KANJI', 'どりょく', 'doryoku', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Sự nỗ lực, cố gắng bền bỉ hướng tới mục tiêu.', 'nỗ lực, sự cố gắng', 'effort, endeavor', 'nỗ lực, cố gắng', 'Thường đi với する: 合格のために毎日努力する.', '夢を実現するために、毎日コツコツ努力しています。', 'ゆめをじつげんするために、まいにちコツコツどりょくしています。', 'Để thực hiện ước mơ, tôi đang nỗ lực từng chút một mỗi ngày.', 'I work hard little by little every day to make my dream come true.'),
('N3-102', 61, 2, 347, '成功', 'KANJI', 'せいこう', 'seikou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Đạt được kết quả tốt đẹp như dự định.', 'thành công', 'success, achievement', 'thành công', 'Trái nghĩa là 失敗 (thất bại).', '実験はやっと成功して、チーム全員が喜びました。', 'じっけんはやっとせいこうして、チームぜんいんがよろこびました。', 'Thí nghiệm cuối cùng đã thành công và cả nhóm đều vui mừng.', 'The experiment finally succeeded, and everyone on the team was delighted.'),
('N3-103', 61, 3, 348, '失敗', 'KANJI', 'しっぱい', 'shippai', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Không đạt được mục tiêu hoặc làm hỏng việc.', 'thất bại, sai sót', 'failure, mistake', 'thất bại', 'Cụm hay gặp: 失敗を恐れずに挑戦する.', '一度失敗しても、諦めずに原因を調べることが大切です。', 'いちどしっぱいしても、あきらめずにげんいんをしらべることがたいせつです。', 'Dù thất bại một lần cũng đừng bỏ cuộc mà hãy tìm hiểu nguyên nhân.', 'Even if you fail once, it is important not to give up and to investigate the cause.'),
('N3-104', 61, 4, 349, '達成', 'KANJI', 'たっせい', 'tassei', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hoàn thành trọn vẹn mục tiêu hoặc chỉ tiêu đề ra.', 'đạt được, hoàn thành', 'achievement, attainment', 'đạt được (mục tiêu)', 'Hay kết hợp với 目標 (mục tiêu): 目標を達成する.', '今月の営業目標を期限内に達成できました。', 'こんげつのえいぎょうもくひょうをきげんないにたっせいできました。', 'Tôi đã hoàn thành mục tiêu kinh doanh tháng này đúng thời hạn.', 'I managed to achieve this month''s sales target within the deadline.'),
('N3-105', 61, 5, 350, '実現', 'KANJI', 'じつげん', 'jitsugen', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Biến giấc mơ, ý tưởng hoặc kế hoạch thành hiện thực.', 'thực hiện, hiện thực hóa', 'realization, fulfillment', 'biến thành hiện thực', 'Cụm cố định: 夢を実現する / 夢が実現する.', '長年の夢だった自分の店をついに実現しました。', 'ながねんのゆめだったじぶんのみせをついにじつげんしました。', 'Cuối cùng tôi đã hiện thực hóa cửa hàng của riêng mình như mơ ước bao năm.', 'I finally realized my longtime dream of opening my own shop.'),
('N3-106', 61, 6, 351, '自信', 'KANJI', 'じしん', 'jishin', '0', 'n (Danh từ)', 'NOUN', 'Niềm tin vào năng lực của chính bản thân mình.', 'sự tự tin', 'self-confidence', 'sự tự tin', 'Cụm quen thuộc: 自信を持つ (tự tin), 自信を失う (mất tự tin).', 'たくさん練習したので、本番では自信を持って話せました。', 'たくさんれんしゅうしたので、ほんばんではじしんをもってはなせました。', 'Vì đã luyện tập nhiều nên lúc thi thật tôi đã nói một cách tự tin.', 'Because I practiced a lot, I was able to speak with confidence on the real day.'),
('N3-107', 61, 7, 352, '諦める', 'KANJI', 'あきらめる', 'akirameru', '4', 'v1 (Động từ nhóm 2)', 'VERB', 'Từ bỏ ý định vì thấy không thể thực hiện được.', 'từ bỏ, bỏ cuộc', 'to give up, to abandon', 'từ bỏ, bỏ cuộc', 'Dùng với trợ từ を: 途中で諦めないでください.', '難しくても最後まで諦めないで続けてみます。', 'むずかしくてもさいごまであきらめないでつづけてみます。', 'Dù khó nhưng tôi sẽ không bỏ cuộc mà cố tiếp tục tới cùng.', 'Even though it is difficult, I will try continuing to the end without giving up.'),
('N3-108', 61, 8, 353, '我慢', 'KANJI', 'がまん', 'gaman', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Nén chịu cơn đau, cơn giận hoặc sự bất tiện.', 'chịu đựng, nhẫn nhịn', 'patience, endurance', 'kiên nhẫn, chịu đựng', 'Hay dùng trong đời sống: 痛みを我慢する.', '甘いものを食べたい気持ちを我慢してダイエットしています。', 'あまいものをたべたいきもちをがまんしてダイエットしています。', 'Tôi đang kìm nén cảm giác thèm đồ ngọt để ăn kiêng.', 'I am holding back my craving for sweets to stay on a diet.'),
('N3-109', 61, 9, 354, '工夫', 'KANJI', 'くふう', 'kufuu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tìm tòi sáng kiến, xoay xở cách làm tốt hơn.', 'sáng kiến, xoay xở cách làm', 'ingenuity, devising a way', 'sáng kiến, khéo léo cải tiến', 'Nhấn mạnh việc tự nghĩ ra cách giải quyết hiệu quả.', '狭い部屋でも広く見えるように家具の配置を工夫しました。', 'せまいへやでもひろくみえるようにかぐのはいちをくふうしました。', 'Tôi đã khéo léo bố trí nội thất để phòng nhỏ trông rộng hơn.', 'I arranged the furniture cleverly so that even a small room looks spacious.'),
('N3-110', 61, 10, 355, '能力', 'KANJI', 'のうりょく', 'nouryoku', '1', 'n (Danh từ)', 'NOUN', 'Khả năng thực hiện công việc hoặc kỹ năng chuyên môn.', 'năng lực, khả năng', 'ability, capability', 'năng lực', 'Khác với 可能性 (xác suất); 能力 chỉ trình độ, sức lực.', '語学の能力を伸ばすには毎日声に出して読むのが効果的です。', 'ごがくののうりょくをのばすにはまいにちこえにだしてよむのがこうかてきです。', 'Để phát triển năng lực ngoại ngữ, đọc to thành tiếng hằng ngày rất hiệu quả.', 'Reading aloud every day is effective for developing language ability.'),
('N3-111', 61, 11, 356, '才能', 'KANJI', 'さいのう', 'sainou', '0', 'n (Danh từ)', 'NOUN', 'Năng khiếu bẩm sinh trong một lĩnh vực nghệ thuật hay thể thao.', 'tài năng, năng khiếu', 'talent, gift', 'tài năng, năng khiếu', 'Cụm hay gặp: 音楽の才能がある (có năng khiếu âm nhạc).', '彼女は若い頃から絵の才能に恵まれていました。', 'かのじょはわかいころからえのさいのうにめぐまれていました。', 'Cô ấy từ nhỏ đã được trời phú cho năng khiếu hội họa.', 'She has been blessed with a talent for painting since she was young.'),
('N3-112', 61, 12, 357, '実力', 'KANJI', 'じつりょく', 'jitsuryoku', '0', 'n (Danh từ)', 'NOUN', 'Năng lực thật sự thể hiện qua kết quả, không phải may mắn.', 'thực lực', 'real ability, merit', 'thực lực', 'Cụm N3 phổ biến: 実力を試す / 実力を発揮する.', '本番の試合で日頃の実力を十分に発揮しました。', 'ほんばんのしあいでひごろのじつりょくをじゅうぶんにはっきしました。', 'Trong trận đấu thật, cậu ấy đã phát huy trọn vẹn thực lực hằng ngày.', 'He fully demonstrated his everyday ability in the actual match.'),
('N3-113', 61, 13, 358, '克服', 'KANJI', 'こくふく', 'kokufuku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Vượt qua điểm yếu, nỗi sợ hoặc khó khăn.', 'khắc phục, vượt qua', 'overcoming, conquering', 'khắc phục, vượt qua', 'Cụm đi kèm: 弱点を克服する (khắc phục điểm yếu).', '人前で話すのが苦手でしたが、練習して克服しました。', 'ひとまえではなすのがにがてでしたが、れんしゅうしてこくふくしました。', 'Tôi từng ngại nói trước đám đông nhưng đã luyện tập và khắc phục được.', 'I used to be bad at speaking in public, but I overcame it through practice.'),
('N3-114', 61, 14, 359, '前進', 'KANJI', 'ぜんしん', 'zenshin', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tiến lên phía trước hoặc phát triển tiến bộ.', 'tiến bước, tiến lên', 'advance, progress', 'tiến lên phía trước', 'Trái nghĩa là 後退 (lùi lại).', '一歩ずつでも確実に前進していくことが大事です。', 'いっぽずつでもかくじつにぜんしんしていくことがだいじです。', 'Dù từng bước một nhưng tiến lên một cách chắc chắn mới là điều quan trọng.', 'What matters is moving forward steadily, even one step at a time.'),
('N3-115', 61, 15, 360, '向上', 'KANJI', 'こうじょう', 'koujou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Nâng cao trình độ, kỹ năng hoặc chất lượng.', 'nâng cao, tiến bộ', 'improvement, elevation', 'nâng cao, cải thiện trình độ', 'Dùng được cả tự và tha: 実力が向上する / 技術を向上させる.', '日本語会話の力を向上させるために交流会に参加しています。', 'にほんごかいわのちからをこうじょうさせるためにこうりゅうかいにさんかしています。', 'Để nâng cao khả năng hội thoại tiếng Nhật, tôi tham gia câu lạc bộ giao lưu.', 'I attend meetup events to improve my Japanese conversation skills.'),
('N3-116', 61, 16, 361, '発揮', 'KANJI', 'はっき', 'hakki', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Phát huy hết năng lực hay tác dụng vốn có.', 'phát huy', 'demonstration, exhibition', 'phát huy', 'Cụm cố định trong N3: 実力 / 能力 / 力を発揮する.', '新しい部署でもこれまでの経験を大いに発揮してください。', 'あたらしいぶしょでもこれまでのけいけんをおおいにはっきしてください。', 'Ở bộ phận mới cũng hãy phát huy tối đa kinh nghiệm từ trước tới nay nhé.', 'Please make great use of your past experience in the new department as well.'),
('N3-117', 61, 17, 362, '伸ばす', 'KANJI', 'のばす', 'nobasu', '2', 'v5s (Động từ nhóm 1)', 'VERB', 'Kéo dài ra hoặc trau dồi nâng cao năng lực (tha động từ).', 'kéo dài, phát triển (năng lực)', 'to stretch, to extend, to cultivate', 'kéo dài, trau dồi', 'Tự động từ là 伸びる (のびる). Cũng dùng cho việc hoãn hạn 締め切りを伸ばす.', '子どもの良いところを見つけてさらに伸ばしてあげたいです。', 'こどものよいところをみつけてさらにのばしてあげたいです。', 'Tôi muốn tìm điểm mạnh của con để giúp con phát triển thêm nữa.', 'I want to find my child''s strengths and help develop them further.'),
('N3-118', 61, 18, 363, '磨く', 'KANJI', 'みがく', 'migaku', '0', 'v5k (Động từ nhóm 1)', 'VERB', 'Chà bóng hoặc rèn giũa kỹ năng/bản thân.', 'đánh bóng, trau dồi', 'to polish, to brush, to refine', 'đánh bóng, rèn giũa', 'N5 học 歯を磨く (đánh răng); N3 thêm nghĩa bóng 腕を磨く (trau dồi tay nghề).', '専門学校で料理の腕を磨いて、いつか店を開きたいです。', 'せんもんがっこうでりょうりのうでをみがいて、いつかみせをひらきたいです。', 'Tôi muốn trau dồi tay nghề nấu ăn ở trường nghề và một ngày mở quán riêng.', 'I want to hone my cooking skills at vocational school and open a restaurant someday.'),
('N3-119', 61, 19, 364, '目指す', 'KANJI', 'めざす', 'mezasu', '2', 'v5s (Động từ nhóm 1)', 'VERB', 'Hướng tới, đặt mục tiêu đạt được danh hiệu hay vị trí.', 'hướng tới, nhắm tới', 'to aim at, to pursue', 'hướng tới, nhắm đến', 'Đi thẳng với danh từ + を: 合格を目指す / プロを目指す.', '来年の夏の大会で優勝を目指して練習しています。', 'らいねんのなつのたいかいでゆうしょうをめざしてれんしゅうしています。', 'Chúng tôi đang tập luyện với mục tiêu vô địch giải đấu mùa hè năm sau.', 'We are training with our sights set on winning next summer''s tournament.'),
('N3-120', 61, 20, 365, '希望', 'KANJI', 'きぼう', 'kibou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Mong ước tốt đẹp hướng về tương lai hoặc nguyện vọng.', 'hy vọng, nguyện vọng', 'hope, wish, aspiration', 'hy vọng, nguyện vọng', 'Dùng phổ biến khi xin việc: 希望の職種 (ngành nghề mong muốn).', '就職活動では自分の希望に合った会社を探しています。', 'しゅうしょくかつどうではじぶんのきぼうにあったかいしゃをさがしています。', 'Trong quá trình tìm việc, tôi tìm công ty phù hợp với nguyện vọng của bản thân.', 'During job hunting, I am looking for a company that matches my wishes.'),
('N3-121', 61, 21, 366, '理想', 'KANJI', 'りそう', 'risou', '0', 'n (Danh từ)', 'NOUN', 'Hình mẫu hoàn hảo nhất mà con người hướng tới.', 'lý tưởng', 'ideal', 'lý tưởng', 'Cụm quen: 理想と現実 (lý tưởng và thực tế), 理想的 (mang tính lý tưởng).', '理想の働き方に近づくため、資格の勉強を始めました。', 'りそうのはたらきかたにちかづくため、しかくのべんきょうをはじめました。', 'Để tiến gần tới cách làm việc lý tưởng, tôi đã bắt đầu học lấy chứng chỉ.', 'To get closer to my ideal work style, I started studying for a qualification.'),
('N3-122', 61, 22, 367, '意欲', 'KANJI', 'いよく', 'iyoku', '1', 'n (Danh từ)', 'NOUN', 'Ý chí hăng hái, động lực chủ động muốn làm việc.', 'nhiệt huyết, ý chí', 'will, motivation, eagerness', 'nhiệt huyết, động lực', 'Cụm hay gặp khi phỏng vấn: 学習意欲 / 働く意欲が高い.', '彼は新しい仕事への意欲がとても高く、吸収も早いです。', 'かれはあたらしいしごとへのいよくがとてもたかく、きゅうしゅうもはやいです。', 'Anh ấy có tinh thần hăng hái với công việc mới và tiếp thu cũng nhanh.', 'He has very high motivation toward new tasks and learns quickly.'),
('N3-123', 61, 23, 368, '決心', 'KANJI', 'けっしん', 'kesshin', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Quyết tâm dứt khoát làm một việc quan trọng.', 'quyết tâm, hạ quyết tâm', 'determination, resolution', 'quyết tâm', 'Khác với 決定 (quyết định khách quan); 決心 mang tính ý chí cá nhân.', '大学を卒業したら海外で働こうと決心しました。', 'だいがくをそつぎょうしたらかいがいでたらこうとけっしんしました。', 'Tôi đã hạ quyết tâm rằng sau khi tốt nghiệp đại học sẽ ra nước ngoài làm việc.', 'I resolved to work overseas after graduating from university.'),
('N3-124', 61, 24, 369, '経験者', 'KANJI', 'けいけんしゃ', 'keikensha', '3', 'n (Danh từ)', 'NOUN', 'Người đã từng có kinh nghiệm làm công việc đó.', 'người có kinh nghiệm', 'experienced person', 'người đã có kinh nghiệm', 'Hậu tố 者 (しゃ) chỉ người; trái nghĩa là 未経験者 (chưa có kinh nghiệm).', 'この求人は実務の経験者を優先して採用しています。', 'このきゅうじんはじつむのけいけんしゃをゆうせんしてさいようしています。', 'Tin tuyển dụng này ưu tiên nhận người đã có kinh nghiệm thực tế.', 'This job opening gives hiring priority to candidates with practical experience.'),
('N3-125', 61, 25, 370, '順調', 'KANJI', 'じゅんちょう', 'junchou', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Diễn tiến trôi chảy, đúng tiến độ và không gặp trở ngại.', 'thuận lợi, suôn sẻ', 'smooth, favorable, going well', 'thuận lợi, suôn sẻ', 'Hay dùng với 進む / 回復する: 準備は順調に進んでいます.', '今のところ、新しいプロジェクトは順調に進んでいます。', 'いまのところ、あたらしいプロジェクトはじゅんちょうにすすんでいます。', 'Hiện tại, dự án mới đang tiến triển rất suôn sẻ.', 'So far, the new project is progressing smoothly.'),
('N3-126', 62, 1, 371, '感情', 'KANJI', 'かんじょう', 'kanjou', '0', 'n (Danh từ)', 'NOUN', 'Tâm trạng, cảm xúc vui buồn giận ghét của con người.', 'cảm xúc, tình cảm', 'emotion, feeling', 'cảm xúc', 'Cụm N3 hay gặp: 感情を表す (bộc lộ cảm xúc), 感情を抑える.', '彼女は嬉しい時でもあまり感情を表に出しません。', 'かのじょはうれしいときでもあまりかんじょうをおもてにだしません。', 'Ngay cả khi vui cô ấy cũng ít khi bộc lộ cảm xúc ra bên ngoài.', 'Even when she is happy, she rarely shows her emotions outwardly.'),
('N3-127', 62, 2, 372, '性格', 'KANJI', 'せいかく', 'seikaku', '0', 'n (Danh từ)', 'NOUN', 'Tính cách, bản tính ổn định của một người.', 'tính cách', 'personality, character', 'tính cách', 'Tránh nhầm với 正確 (せいかく - chính xác), hai từ đọc giống hệt nhau!', '双子でも兄弟によって性格はまったく違うことがあります。', 'ふたごでもきょうだいによってせいかくはまったくちがうことがあります。', 'Ngay cả anh em sinh đôi cũng có lúc tính cách khác hẳn nhau.', 'Even among twins, personalities can differ completely from sibling to sibling.'),
('N3-128', 62, 3, 373, '緊張', 'KANJI', 'きんちょう', 'kinchou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Căng thẳng, hồi hộp tim đập nhanh trước sự kiện quan trọng.', 'căng thẳng, hồi hộp', 'tension, nervousness', 'căng thẳng, hồi hộp', 'Dùng với する: 面接の前はとても緊張します.', '大勢の前でスピーチをする時は誰でも緊張するものです。', 'おおぜいのまえでスピーチをするときはだれでもきんちょうするものです。', 'Khi phát biểu trước đám đông thì ai cũng sẽ hồi hộp cả thôi.', 'Anyone feels nervous when giving a speech in front of a large crowd.'),
('N3-129', 62, 4, 374, '不安', 'KANJI', 'ふあん', 'fuan', '0', 'n, adj-na (Danh từ / Tính từ な)', 'NOUN,ADJECTIVE', 'Lo âu, bất an vì chưa rõ tương lai hoặc kết quả.', 'lo lắng, bất an', 'anxiety, uneasiness', 'lo âu, bất an', 'Cụm hay dùng: 不安を感じる (cảm thấy bất an), 将来が不安だ.', '初めての留学なので、楽しみな反面少し不安もあります。', 'はじめてのりゅうがくなので、たのしみなはんめんすこしふあんもあります。', 'Vì là lần đầu du học nên bên cạnh háo hức tôi cũng hơi lo lắng.', 'Since it is my first time studying abroad, I feel a bit anxious alongside my excitement.'),
('N3-130', 62, 5, 375, '後悔', 'KANJI', 'こうかい', 'koukai', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hối tiếc, ân hận vì việc mình đã làm hoặc bỏ lỡ.', 'hối hận, hối tiếc', 'regret, remorse', 'hối hận, hối tiếc', 'Cụm hay gặp: 後で後悔しないように今頑張ろう.', 'あの時もっとよく考えて決めればよかったと後悔しています。', 'あのときもっとよくかんがえてきめればよかったとこうかいしています。', 'Tôi hối hận vì giá như lúc đó suy nghĩ kỹ hơn rồi hẵng quyết định.', 'I regret not having thought more carefully before making that decision back then.'),
('N3-131', 62, 6, 376, '満足', 'KANJI', 'まんぞく', 'manzoku', '1', 'n, vs, adj-na (Danh từ / Động từ / な)', 'NOUN,VERB,ADJECTIVE', 'Cảm thấy hài lòng, thỏa mãn với kết quả hiện tại.', 'hài lòng, thỏa mãn', 'satisfaction', 'hài lòng, mãn nguyện', 'Đi với trợ từ に: 結果に満足している.', '今回のテストの点数には自分でもかなり満足しています。', 'こんかいのテストのてんすうにはじぶんでもかなりまんぞくしています。', 'Bản thân tôi cũng khá hài lòng với điểm số bài kiểm tra lần này.', 'I am quite satisfied myself with my score on this test.'),
('N3-132', 62, 7, 377, '感謝', 'KANJI', 'かんしゃ', 'kansha', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Lòng biết ơn chân thành đối với sự giúp đỡ của người khác.', 'biết ơn, cảm tạ', 'gratitude, appreciation', 'biết ơn, tri ân', 'Trang trọng hơn ありがとう: 家族に感謝の気持ちを伝える.', '今まで支えてくれた両親に心から感謝しています。', 'いままでささえてくれたりょうしんにこころからかんしゃしています。', 'Tôi chân thành biết ơn bố mẹ đã luôn nâng đỡ mình từ trước đến nay.', 'I am deeply grateful to my parents for supporting me until now.'),
('N3-133', 62, 8, 378, '期待', 'KANJI', 'きたい', 'kitai', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Trông đợi, kỳ vọng vào điều tốt đẹp sắp diễn ra.', 'kỳ vọng, mong đợi', 'expectation, anticipation', 'kỳ vọng, trông đợi', 'Cụm phổ biến: 期待に応える (đáp lại sự kỳ vọng), 期待外れ (trái kỳ vọng).', '新人の活躍に会社全体が大きな期待を寄せています。', 'しんじんのかつやくにかいしゃぜんたいがおおきなきたいをよせています。', 'Toàn công ty đang đặt nhiều kỳ vọng vào sự thể hiện của nhân viên mới.', 'The entire company places high expectations on the new recruits'' performance.'),
('N3-134', 62, 9, 379, '遠慮', 'KANJI', 'えんりょ', 'enryo', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Ngại ngùng, giữ ý hoặc kiềm chế không làm phiền người khác.', 'khách sáo, ngại ngùng, kiêng dè', 'reserve, hesitation, refraining', 'giữ ý, khách sáo, kiềm chế', 'Biểu ngữ cảnh Nhật cực hay dùng: 遠慮しないで召し上がってください.', '分からないことがあれば遠慮なく質問してください。', 'わからないことがあればえんりょなくしつもんしてください。', 'Nếu có điều gì chưa hiểu xin cứ tự nhiên hỏi đừng ngại nhé.', 'If there is anything you don''t understand, please don''t hesitate to ask.'),
('N3-135', 62, 10, 380, '素直', 'KANJI', 'すなお', 'sunao', '1', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Thẳng thắn, ngoan ngoãn, biết tiếp thu ý kiến không cố chấp.', 'thẳng thắn, ngoan ngoãn, thật thà', 'obedient, honest, frank', 'thật thà, biết lắng nghe', 'Mang nghĩa rất tích cực ở Nhật: 素直に謝る (xin lỗi một cách thành thật).', '間違いを指摘された時は素直に受け止めるようにしています。', 'まちがいをしてきされたときはすなおにうけとめるようにしています。', 'Khi bị góp ý lỗi sai, tôi cố gắng thẳng thắn tiếp nhận.', 'Whenever my mistakes are pointed out, I try to accept them openly.'),
('N3-136', 62, 11, 381, '誠実', 'KANJI', 'せいじつ', 'seijitsu', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Chân thành, đứng đắn và giữ chữ tín trong đối nhân xử thế.', 'chân thành, trung thực', 'sincere, faithful, honest', 'chân thành, giữ chữ tín', 'Thường dùng mô tả phẩm chất đáng tin cậy trong công việc và tình cảm.', '彼は誰に対しても誠実な態度で接するので信頼されています。', 'かれはだれにたいしてもせいじつなたいどでせっするのでしんらいされています。', 'Anh ấy đối xử chân thành với tất cả mọi người nên rất được tin tưởng.', 'Because he treats everyone with sincerity, he is widely trusted.'),
('N3-137', 62, 12, 382, '真面目', 'KANJI', 'まじめ', 'majime', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Nghiêm túc, chăm chỉ, không cợt nhả hay lười biếng.', 'nghiêm túc, đứng đắn', 'serious, earnest, diligent', 'nghiêm túc, chăm chỉ', 'Phát âm đặc biệt, không đọc theo âm Hán thường lệ!', '田中さんはいつも真面目に授業を受けていてノートも綺麗です。', 'たなかさんはいつもまじめにじゅぎょうをうけていてノートもきれいです。', 'Bạn Tanaka luôn học bài nghiêm túc và vở ghi cũng sạch đẹp.', 'Tanaka always takes classes seriously and keeps very neat notes.'),
('N3-138', 62, 13, 383, '我慢強い', 'KANJI', 'がまんづよい', 'gamanzuyoi', '5', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Kiên trì, nhẫn nại, chịu đựng giỏi trước áp lực.', 'kiên nhẫn, chịu đựng giỏi', 'patient, persevering', 'kiên nhẫn, nhẫn nại', 'Biến âm từ 我慢 + 強い (つよい -> づよい).', '彼女は我慢強い性格で、大変な仕事も文句を言わずにやり遂げます。', 'かのじょはがまんづよいせいかくで、たいへんなしごとももんくをいわずにやりとげます。', 'Cô ấy tính rất kiên nhẫn, việc vất vả cũng làm tới cùng không kêu ca.', 'She has a patient nature and sees even tough tasks through without complaining.'),
('N3-139', 62, 14, 384, '優しい', 'KANJI', 'やさしい', 'yasashii', '3', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Dịu dàng, tốt bụng và chu đáo với mọi người.', 'hiền lành, dịu dàng, tốt bụng', 'kind, gentle, affectionate', 'hiền hậu, tốt bụng', 'Khác chữ Hán với 易しい (やさしい - dễ dàng).', '困っている人を放っておけない優しい人です。', 'こまっているひとをはっておけないやさしいひとです。', 'Anh ấy là người tốt bụng, không thể làm ngơ trước người đang gặp khó khăn.', 'He is a kind person who cannot leave someone in trouble alone.'),
('N3-140', 62, 15, 385, '頑固', 'KANJI', 'がんこ', 'ganko', '1', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Cứng đầu, bảo thủ không chịu nghe ý kiến người khác.', 'cứng đầu, bảo thủ', 'stubborn, obstinate', 'bướng bỉnh, bảo thủ', 'Thường dùng phê bình thái độ cố chấp, đôi khi khen tính kiên định nguyên tắc.', '祖父は少し頑固なところがありますが、本当は優しい人です。', 'そふはすこしがんこなところがありますが、ほんとうはやさしいひとです。', 'Ông nội tôi hơi cứng đầu một chút nhưng thực ra là người rất hiền hậu.', 'My grandfather can be a bit stubborn, though he is truly a kind person.'),
('N3-141', 62, 16, 386, '落ち着く', 'KANJI', 'おちつく', 'ochitsuku', '0', 'v5k (Động từ nhóm 1)', 'VERB', 'Bình tĩnh lại, trấn tĩnh hoặc cảm thấy thư thái yên ổn.', 'bình tĩnh, ổn định', 'to calm down, to settle down', 'bình tĩnh lại, điềm tĩnh', 'Hay dùng: 落ち着いて話そう (Hãy bình tĩnh nói chuyện); 落ち着いた雰囲気.', '深呼吸をして気持ちを落ち着かせてから発表を始めました。', 'しんこきゅうをしてきもちをおちつかせてからはっぴょうをはじめました。', 'Tôi hít thở sâu cho bình tĩnh lại rồi mới bắt đầu bài thuyết trình.', 'I took a deep breath to calm myself down before starting the presentation.'),
('N3-142', 62, 17, 387, '焦る', 'KANJI', 'あせる', 'aseru', '2', 'v5r (Động từ nhóm 1)', 'VERB', 'Sốt ruột, cuống quýt lo lắng vì sợ trễ hoặc thua kém.', 'sốt ruột, vội vàng cuống lên', 'to be in a hurry, to feel impatient, to panic', 'sốt ruột, luống cuống', 'Là động từ nhóm 1 (あせります), KHÔNG phải nhóm 2! Cặp hay nhầm: 焦らないで.', '時間が迫ってきても、焦るとかえってミスが増えます。', 'じかんがせまってきても、あせるとかえってミスがふえます。', 'Dù sát giờ rồi nhưng càng cuống lại càng dễ mắc thêm lỗi.', 'Even when time is running out, panicking only increases mistakes.'),
('N3-143', 62, 18, 388, '驚く', 'KANJI', 'おどろく', 'odoroku', '3', 'v5k (Động từ nhóm 1)', 'VERB', 'Ngạc nhiên, giật mình trước sự việc bất ngờ.', 'ngạc nhiên, sửng sốt', 'to be surprised, to be astonished', 'ngạc nhiên, bất ngờ', 'Đi với trợ từ に: ニュースに驚いた (ngạc nhiên trước tin tức).', '彼の日本語が半年でそこまで上達していて本当に驚きました。', 'かれのにほんごがはんとしでそこまでじょうたつしていてほんとうにおどろきました。', 'Tôi thật sự bất ngờ khi tiếng Nhật của anh ấy tiến bộ tới mức đó chỉ trong nửa năm.', 'I was truly surprised that his Japanese improved that much in half a year.'),
('N3-144', 62, 19, 389, '悲しむ', 'KANJI', 'かなしむ', 'kanashimu', '3', 'v5m (Động từ nhóm 1)', 'VERB', 'Đau buồn, thương tiếc trước chuyện không vui.', 'buồn bã, thương tiếc', 'to be sad, to grieve', 'buồn rầu, đau buồn', 'Khác với 悲しい (tính từ), 悲しむ là động từ dùng được cho ngôi thứ 3.', '愛犬を亡くして家族みんなが深く悲しんでいます。', 'あいけんをなくしてかぞくみんながふかくかなしんでいます。', 'Cả gia đình đều vô cùng đau buồn khi mất chú chó cưng.', 'The whole family is deeply saddened by the passing of their beloved dog.'),
('N3-145', 62, 20, 390, '好む', 'KANJI', 'このむ', 'konomu', '2', 'v5m (Động từ nhóm 1)', 'VERB', 'Ưa chuộng, thích thú một phong cách hay thói quen.', 'ưa thích, ưa chuộng', 'to like, to prefer', 'ưa thích, ưa chuộng', 'Trang trọng và mang tính văn viết hơn 好きだ.', '最近の若者は静かな場所より賑やかな店を好む傾向があります。', 'さいきんのわかものはしずかなばしょよりにぎやかなみせをこのむけいこうがあります。', 'Giới trẻ gần đây có xu hướng chuộng quán xá nhộn nhịp hơn nơi yên tĩnh.', 'Young people lately tend to prefer lively shops over quiet places.'),
('N3-146', 62, 21, 391, '憧れる', 'KANJI', 'あこがれる', 'akogareru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Ngưỡng mộ, khao khát được trở thành hoặc sống giống ai/nơi nào.', 'ngưỡng mộ, ao ước', 'to yearn for, to admire, to look up to', 'ngưỡng mộ, ao ước', 'Đi với trợ từ に: 先輩に憧れる / 海外生活に憧れる.', '高校生の頃から外交官の仕事にずっと憧れていました。', 'こうこうせいのころからがいこうかんのしごとにずっとあこがれていました。', 'Từ thời cấp 3 tôi đã luôn ao ước công việc ngoại giao.', 'Since high school, I had always aspired to a career as a diplomat.'),
('N3-147', 62, 22, 392, '羨ましい', 'KANJI', 'うらやましい', 'urayamashii', '5', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Ghen tị (theo nghĩa ước ao) khi thấy người khác may mắn hơn.', 'ghen tị, đáng ngưỡng mộ', 'envious, enviable', 'ước ao, ghen tị', 'Dùng cho cảm giác của bản thân; ngôi thứ 3 dùng 羨ましがる.', '好きなことを仕事にできるなんて、本当に羨ましいです。', 'すきなことをしごとにできるなんて、ほんとうにうらやましいです。', 'Có thể biến sở thích thành công việc thật đáng ngưỡng mộ quá.', 'Being able to turn what you love into your job is truly enviable.'),
('N3-148', 62, 23, 393, '悔しい', 'KANJI', 'くやしい', 'kuyashii', '3', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Cay cú, ấm ức, tiếc nuối vì thất bại sát nút hay bị đối xử bất công.', 'cay cú, tiếc nuối, ấm ức', 'vexing, frustrating, regrettable', 'tiếc nuối, cay cú', 'Thường gặp sau thi đấu thể thao hoặc trượt kỳ thi chỉ thiếu vài điểm.', 'あと一点で合格できたのに落ちてしまって本当に悔しいです。', 'あといってんでごうかくできたのにおちてしまってほんとうにくやしいです。', 'Chỉ thiếu một điểm nữa là đỗ mà lại trượt nên tôi thấy tiếc đứt ruột.', 'Missing passing by just one point and failing is truly frustrating.'),
('N3-149', 62, 24, 394, '安心感', 'KANJI', 'あんしんかん', 'anshinkan', '3', 'n (Danh từ)', 'NOUN', 'Cảm giác yên tâm, an toàn khi có ai đó hoặc hệ thống bảo đảm.', 'cảm giác yên tâm', 'sense of security, peace of mind', 'cảm giác yên tâm', 'Cụm tự nhiên: 安心感を与える (mang lại cảm giác an tâm).', '経験豊富な医師に診てもらい、大きな安心感を得ました。', 'けいけんほうふないしにみてもらえて、おおきなあんしんかんをえました。', 'Được bác sĩ giàu kinh nghiệm khám giúp tôi có cảm giác yên tâm rất lớn.', 'Being examined by an experienced doctor gave me a great sense of reassurance.'),
('N3-150', 62, 25, 395, '態度', 'KANJI', 'たいど', 'taido', '1', 'n (Danh từ)', 'NOUN', 'Thái độ, cử chỉ biểu hiện ra bên ngoài trước người/việc nào đó.', 'thái độ, cử chỉ', 'attitude, manner', 'thái độ', 'Hay đi với とる: 丁寧な態度をとる (giữ thái độ lịch sự).', '店員の明るく丁寧な態度のおかげで気持ちよく買い物ができました。', 'てんいんのあかるくていねいなたいどのおかげできもちよくかいものができました。', 'Nhờ thái độ vui vẻ lịch sự của nhân viên nên tôi mua sắm rất thoải mái.', 'Thanks to the clerk''s cheerful and polite manner, I enjoyed shopping.'),
('N3-151', 63, 1, 396, '伝える', 'KANJI', 'つたえる', 'tsutaeru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Truyền đạt thông điệp, lời nhắn hoặc cảm xúc cho người khác.', 'truyền đạt, nhắn lại', 'to convey, to report, to pass on', 'truyền đạt, nhắn lại', 'Tự động từ là 伝わる (được truyền tới / người khác hiểu được).', '会議の時間が変更になったことを全員に伝えてください。', 'かいぎのじかんがへんこうになったことをぜんいんにつたえてください。', 'Hãy nhắn lại cho mọi người biết giờ họp đã thay đổi nhé.', 'Please let everyone know that the meeting time has changed.'),
('N3-152', 63, 2, 397, '誤解', 'KANJI', 'ごかい', 'gokai', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hiểu lầm ý định hoặc lời nói của đối phương.', 'sự hiểu lầm, hiểu nhầm', 'misunderstanding', 'hiểu lầm', 'Cụm hay dùng: 誤解を招く (gây hiểu lầm), 誤解を解く (giải tỏa hiểu lầm).', '言い方が悪かったせいで相手に誤解されてしまいました。', 'いいかたがわるかったせいであいてにごかいされてしまいました。', 'Do cách nói chưa khéo nên tôi đã bị đối phương hiểu lầm mất.', 'Because I phrased it poorly, the other person misunderstood me.'),
('N3-153', 63, 3, 398, '説得', 'KANJI', 'せっとく', 'settoku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Thuyết phục ai đó đồng tình hoặc thay đổi quyết định bằng lý lẽ.', 'thuyết phục', 'persuasion', 'thuyết phục', 'Cẩn thận đừng nhầm 説得 (thuyết phục người khác) với 納得 (tự mình hiểu và đồng ý).', '反対していた父を何時間もかけてやっと説得しました。', 'はんたいしていたちちをなんじかんもかけてやっとせっとくしました。', 'Tôi mất nhiều tiếng đồng hồ mới thuyết phục được bố đang phản đối.', 'After hours of talking, I finally persuaded my father who had been opposed.'),
('N3-154', 63, 4, 399, '納得', 'KANJI', 'なっとく', 'nattoku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hiểu rõ lý do và tâm phục khẩu phục chấp nhận.', 'hiểu và đồng tình, tâm phục', 'consent, comprehension, being convinced', 'đồng tình, thấy thỏa đáng', 'Đi với trợ từ に hoặc が: 説明に納得する / 納得がいく.', '丁寧な説明を聞いて、ようやく納得がいきました。', 'ていねいなせつめいをきいて、ようやくなっとくがいきました。', 'Nghe giải thích kỹ càng xong, cuối cùng tôi cũng thấy hoàn toàn thỏa đáng.', 'After hearing a thorough explanation, I was finally convinced.'),
('N3-155', 63, 5, 400, '断る', 'KANJI', 'ことわる', 'kotowaru', '3', 'v5r (Động từ nhóm 1)', 'VERB', 'Từ chối lời mời, đề nghị hoặc xin phép trước.', 'từ chối, báo trước', 'to refuse, to decline, to turn down', 'từ chối', 'Chính thức hơn いいえ trong hội thoại người lớn: 誘いを断る.', '先約があったので、せっかくの誘いをやむを得ず断りました。', 'せんやくがあったので、せっかくのさそいをやむをえずことわりました。', 'Vì có hẹn trước nên tôi đành bất đắc dĩ từ chối lời mời quý hóa đó.', 'Since I had a prior engagement, I reluctantly had to turn down the kind invitation.'),
('N3-156', 63, 6, 401, '約束事', 'KANJI', 'やくそくごと', 'yakusokugoto', '0', 'n (Danh từ)', 'NOUN', 'Quy ước, nguyên tắc chung giữa các thành viên.', 'quy ước, điều đã giao ước', 'rule, promise, agreement', 'quy ước, quy tắc chung', 'Khác với 約束 (lời hứa cá nhân), đây là quy tắc sinh hoạt tập thể.', 'シェアハウスにはみんなで守るべき約束事がいくつかあります。', 'シェアハウスにはみんなでまもるべきやくそくごとがいくつかあります。', 'Ở nhà thuê chung có một vài quy ước chung mà mọi người phải tuân thủ.', 'The share house has several agreed-upon rules that everyone should follow.'),
('N3-157', 63, 7, 402, '申し込む', 'KANJI', 'もうしこむ', 'moushikomu', '4', 'v5m (Động từ nhóm 1)', 'VERB', 'Đăng ký tham gia khóa học, kỳ thi, thẻ hoặc cầu hôn.', 'đăng ký, nộp đơn xin', 'to apply for, to enter for', 'đăng ký, xin tham gia', 'Danh từ tương ứng là 申し込み (đăng ký) - bỏ ます.', 'オンラインで来月の日本語能力試験に申し込みました。', 'オンラインでらいげつのにほんごのうりょくしけんにもうしこみました。', 'Tôi đã đăng ký kỳ thi năng lực tiếng Nhật tháng sau qua mạng.', 'I applied online for next month''s Japanese Language Proficiency Test.'),
('N3-158', 63, 8, 403, '許可', 'KANJI', 'きょか', 'kyoka', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Sự cho phép chính thức từ người có thẩm quyền hoặc quy định.', 'sự cho phép, cấp phép', 'permission, approval', 'sự cho phép, giấy phép', 'Cụm hay dùng: 許可を得る / 許可なく写真を撮らない.', '美術館の中は係員の許可なく撮影してはいけません。', 'びじゅつかんのなかはかかりいんのきょかなくさつえいしてはいけません。', 'Bên trong bảo tàng không được chụp ảnh nếu chưa có sự cho phép của nhân viên.', 'Inside the museum, you must not take photos without the staff''s permission.'),
('N3-159', 63, 9, 404, '賛成', 'KANJI', 'さんせい', 'sansei', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Đồng ý, ủng hộ đề xuất hay ý kiến của ai.', 'tán thành, đồng ý', 'approval, agreement', 'tán thành, ủng hộ', 'Trái nghĩa là 反対 (phản đối). Cả hai đều đi với trợ từ に.', '部長の新しい提案にはメンバー全員が賛成しました。', 'ぶちょうのあたらしいていあんにはメンバーぜんいんがさんせいしました。', 'Toàn bộ thành viên đều tán thành với đề xuất mới của trưởng phòng.', 'All members agreed with the department manager''s new proposal.'),
('N3-160', 63, 10, 405, '反対', 'KANJI', 'はんたい', 'hantai', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Không đồng ý (phản đối) hoặc mặt đối lập (ngược lại).', 'phản đối, ngược lại', 'opposition, opposite', 'phản đối / trái ngược', 'Dùng trợ từ に cho "phản đối điều gì": 計画に反対する.', '環境を守るため、新しい道路の建設に反対する住民もいます。', 'かんきょうをまもるため、あたらしいどうろのけんせつにはんたいするじゅうみんもいます。', 'Để bảo vệ môi trường, có những cư dân phản đối việc xây con đường mới.', 'To protect the environment, some residents oppose building the new road.'),
('N3-161', 63, 11, 406, '文句', 'KANJI', 'もんく', 'monku', '1', 'n (Danh từ)', 'NOUN', 'Lời phàn nàn, kêu ca trách móc (hoặc câu chữ trích dẫn).', 'lời phàn nàn, càu nhàu', 'complaint, grumbling', 'lời phàn nàn, kêu ca', 'Cụm cố định: 文句を言う (phàn nàn), 文句なし (không chê vào đâu được).', '自分で決めたことだから、今さら文句を言っても仕方ありません。', 'じぶんできめたことだから、いまさらもんくをいってもしかたありません。', 'Vì là việc tự mình quyết định nên giờ có kêu ca cũng chẳng ích gì.', 'Since you decided it yourself, complaining about it now won''t help.'),
('N3-162', 63, 12, 407, '噂', 'KANJI', 'うわさ', 'uwasa', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tin đồn lan truyền trong cộng đồng chưa chắc chắn đúng.', 'tin đồn, lời bàn tán', 'rumor, gossip', 'tin đồn', 'Hay đi với 広まる (lan rộng) hoặc たつ: 変な噂が流れている.', '根拠のない噂をそのまま信じてはいけません。', 'こんきょのないうわさをそのまましんじてはいけません。', 'Không nên tin ngay vào những tin đồn vô căn cứ.', 'You must not blindly believe baseless rumors.'),
('N3-163', 63, 13, 408, '仲直り', 'KANJI', 'なかなおり', 'nakanaori', '3', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Làm hòa, giảng hòa sau khi cãi vã giận dỗi.', 'làm hòa, giảng hòa', 'reconciliation, making up', 'làm hòa', 'Dùng với trợ từ と: 喧嘩した友達と仲直りした.', 'ささいなことで喧嘩しましたが、次の日にはすぐ仲直りしました。', 'ささいなことでけんかしましたが、つぎのひにはすぐなかなおりしました。', 'Dù cãi nhau vì chuyện nhỏ nhặt nhưng hôm sau chúng tôi đã làm hòa ngay.', 'We argued over a trivial matter, but we made up right the next day.'),
('N3-164', 63, 14, 409, '付き合い', 'KANJI', 'つきあい', 'tsukiai', '0', 'n (Danh từ)', 'NOUN', 'Mối quan hệ giao lưu xã giao với đồng nghiệp, hàng xóm, bạn bè.', 'sự giao du, quan hệ xã giao', 'association, socializing, company', 'quan hệ giao tiếp, xã giao', 'Từ động từ 付き合う (つきあう - hẹn hò, kết bạn, đi cùng xã giao).', '近所の人との付き合いは挨拶から始まります。', 'きんじょのひととのつきあいはあいさつからはじまります。', 'Mối quan hệ với hàng xóm bắt đầu từ những lời chào hỏi.', 'Getting along with neighbors starts with simple greetings.'),
('N3-165', 63, 15, 410, '頼み', 'KANJI', 'たのみ', 'tanomi', '3', 'n (Danh từ)', 'NOUN', 'Lời nhờ vả, sự nhờ cậy ai đó giúp một việc.', 'lời nhờ vả', 'request, favor', 'lời nhờ vả', 'Cụm lịch sự: 折り入ってお願い/頼みがあります.', '急で申し訳ありませんが、一つ頼みを聞いてもらえませんか。', 'きゅうでもうしわけありませんが、ひとつたのみをきいてもらえませんか。', 'Xin lỗi vì đột ngột nhưng anh có thể giúp tôi một lời nhờ được không?', 'I am sorry for the suddenness, but could you do me one favor?'),
('N3-166', 63, 16, 411, '誘う', 'KANJI', 'さそう', 'sasou', '0', 'v5u (Động từ nhóm 1)', 'VERB', 'Rủ rê, mời bạn bè hoặc đồng nghiệp đi cùng.', 'rủ, mời đi cùng', 'to invite, to ask someone out', 'rủ, mời', 'Cụm hay gặp: ランチに誘う (rủ đi ăn trưa).', '週末に新しくできたカフェへ友達を誘って行きます。', 'しゅうまつにあたらしくできたカフェへともだちをさそっていきます。', 'Cuối tuần tôi sẽ rủ bạn cùng đi quán cà phê mới mở.', 'This weekend I am going to invite a friend to the newly opened cafe.'),
('N3-167', 63, 17, 412, '尋ねる', 'KANJI', 'たずねる', 'tazuneru', '3', 'v1 (Động từ nhóm 2)', 'VERB', 'Hỏi thăm đường, hỏi thông tin hoặc tìm kiếm.', 'hỏi thăm, tìm hỏi', 'to ask, to inquire', 'hỏi, hỏi thăm', 'Phân biệt với 訪ねる (たずねる - đến thăm nơi nào/ai đó).', '道に迷ったので、近くの交番で警察官に尋ねました。', 'みちにまよったので、ちかくのこうばんでけいさつかんにたずねました。', 'Vì lạc đường nên tôi đã hỏi đường cảnh sát ở bốt gần đó.', 'Since I got lost, I asked a police officer at a nearby police box for directions.'),
('N3-168', 63, 18, 413, '褒め言葉', 'KANJI', 'ほめことば', 'homekotoba', '3', 'n (Danh từ)', 'NOUN', 'Lời khen ngợi dành cho thành tích hoặc nỗ lực của người khác.', 'lời khen', 'compliment, word of praise', 'lời khen ngợi', 'Ghép từ 褒める + 言葉 (tránh trùng động từ 褒める đã học ở N4).', '先生からの温かい褒め言葉が大きな励みになりました。', 'せんせいからのあたたかいほめことばがおおきなはげみになりました。', 'Lời khen ấm áp từ thầy giáo đã trở thành động lực lớn đối với tôi.', 'The teacher''s warm words of praise became a huge encouragement for me.'),
('N3-169', 63, 19, 414, '指摘', 'KANJI', 'してき', 'shiteki', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Chỉ ra điểm sai sót, khuyết điểm hoặc vấn đề quan trọng.', 'chỉ ra, nhắc nhở điểm sai', 'pointing out, identification', 'chỉ ra (lỗi, vấn đề)', 'Rất phổ biến trong review công việc: 問題点を指摘する.', '先輩に資料の誤字を指摘されてすぐ修正しました。', 'せんぱいにしりょうのごじをしてきされてすぐしゅうせいしました。', 'Được anh khóa trên chỉ ra lỗi sai chính tả trong tài liệu nên tôi sửa ngay.', 'My senior pointed out a typo in the handout, so I corrected it right away.'),
('N3-170', 63, 20, 415, '相談役', 'KANJI', 'そうだんやく', 'soudanyaku', '3', 'n (Danh từ)', 'NOUN', 'Người cố vấn, người lắng nghe và cho lời khuyên.', 'người cố vấn, nơi trút bầu tâm sự', 'advisor, counselor', 'người cố vấn, người để hỏi ý kiến', 'Từ 相談 + 役 (tránh trùng 相談 ở N4).', '彼はチームの中で頼りになる相談役として親しまれています。', 'かれはチームのなかでたよりになるそうだんやくとしてしたしまれています。', 'Anh ấy trong nhóm được quý mến như một người cố vấn đáng tin cậy.', 'He is well-liked in the team as a dependable advisor.'),
('N3-171', 63, 21, 416, '話題', 'KANJI', 'わだい', 'wadai', '0', 'n (Danh từ)', 'NOUN', 'Đề tài đang được mọi người trò chuyện hoặc bàn tán sôi nổi.', 'đề tài, chủ đề nói chuyện', 'topic, subject of conversation', 'chủ đề bàn tán, đề tài', 'Cụm quen thuộc: 話題になる (trở thành chủ đề hot), 話題を変える.', 'その映画は面白いとSNSでも大きな話題になっています。', 'そのえいがはおもしろいとSNSでもおおきなわだいになっています。', 'Bộ phim đó được khen hay và đang trở thành chủ đề bàn tán sôi nổi trên mạng xã hội.', 'That movie is praised as great and has become a hot topic on social media as well.'),
('N3-172', 63, 22, 417, '議論', 'KANJI', 'ぎろん', 'giron', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Thảo luận, tranh luận nghiêm túc để tìm giải pháp.', 'tranh luận, thảo luận', 'argument, discussion, debate', 'tranh luận, thảo luận', 'Sắc thái học thuật/công việc hơn 話し合い (nói chuyện trao đổi).', '新しい規則について社員同士で活発に議論しました。', 'あたらしいきそくについてしゃいんどうしでかっぱつにぎろんしました。', 'Nhân viên đã thảo luận sôi nổi với nhau về quy định mới.', 'Employees actively debated the new rules among themselves.'),
('N3-173', 63, 23, 418, '合図', 'KANJI', 'あいず', 'aizu', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tín hiệu hoặc cử chỉ ra hiệu để phối hợp hành động.', 'ra hiệu, tín hiệu', 'sign, signal, cue', 'ra hiệu, tín hiệu', 'Hay dùng: 合図を出す / 合図を送る (ra hiệu).', '司会者の合図で会場から一斉に拍手が起こりました。', 'しかいしゃのあいずでかいじょうからいっせいにはくしゅがおこりました。', 'Theo hiệu lệnh của người dẫn chương trình, cả hội trường đồng loạt vỗ tay.', 'At the MC''s cue, applause broke out simultaneously throughout the hall.'),
('N3-174', 63, 24, 419, 'おしゃべり', 'KANJI', 'おしゃべり', 'oshaberi', '2', 'n, vs, adj-na (Danh từ / Động từ / な)', 'NOUN,VERB,ADJECTIVE', 'Trò chuyện rôm rả, tám chuyện (hoặc tính hay nói nhiều).', 'nói chuyện phiếm, lắm lời', 'chatter, chat, talkative', 'tán gẫu, hay nói', 'Dạng thân mật trong hội thoại: カフェでおしゃべりする.', 'カフェで友達と二時間もおしゃべりしてしまいました。', 'カフェでともだちとにじかんもおしゃべりしてしまいました。', 'Tôi đã mải tán gẫu với bạn ở quán cà phê suốt hai tiếng đồng hồ.', 'I ended up chatting with my friend at a cafe for two whole hours.'),
('N3-175', 63, 25, 420, '通訳', 'KANJI', 'つうやく', 'tsuuyaku', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Phiên dịch trực tiếp bằng lời nói (hoặc người phiên dịch).', 'phiên dịch (nói)', 'interpreting, interpreter', 'phiên dịch, thông dịch', 'Phân biệt với 翻訳 (biên dịch văn bản viết, đã học ở N4/V10).', '国際会議で社長の隣に立って通訳を務めました。', 'こくさいかいぎでしゃちょうのとなりにたってつうやくをつとめました。', 'Tại hội nghị quốc tế, tôi đứng cạnh giám đốc đảm nhận việc phiên dịch.', 'At the international conference, I stood next to the president and served as interpreter.'),
('N3-176', 64, 1, 421, '就職', 'KANJI', 'しゅうしょく', 'shuushoku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Bắt đầu vào làm việc chính thức tại công ty/tổ chức.', 'tìm việc, vào làm việc', 'finding employment, getting a job', 'đi làm, nhận việc chính thức', 'Cụm N3 rất phổ biến: 就職活動 / 就活 (hoạt động xin việc).', '来年の春から東京のIT企業に就職することが決まりました。', 'らいねんのはるからとうきょうのアイティーきぎょうにしゅうしょくすることがきまりました。', 'Tôi đã chốt sẽ vào làm tại một công ty IT ở Tokyo từ mùa xuân năm sau.', 'It has been decided that I will join an IT company in Tokyo starting next spring.'),
('N3-177', 64, 2, 422, '転職', 'KANJI', 'てんしょく', 'tenshoku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Chuyển đổi sang làm việc ở công ty hay nghề nghiệp khác.', 'chuyển việc, nhảy việc', 'changing jobs', 'chuyển việc', 'Ghép từ 転 (chuyển) + 職 (nghề nghiệp).', 'キャリアアップのために来月別の会社へ転職します。', 'キャリアアップのためにらいげつべつのかいしゃへてんしょくします。', 'Tháng sau tôi sẽ chuyển sang công ty khác để phát triển sự nghiệp.', 'Next month I will switch to another company to advance my career.'),
('N3-178', 64, 3, 423, '給料', 'KANJI', 'きゅうりょう', 'kyuuryou', '1', 'n (Danh từ)', 'NOUN', 'Tiền lương trả định kỳ hàng tháng cho người lao động.', 'tiền lương', 'salary, wages', 'tiền lương', 'Cụm hay gặp: 給料日 (ngày nhận lương), 給料が上がる.', '初めてのアルバイトで給料をもらった時は嬉しかったです。', 'はじめてのアルバイトできゅうりょうをもらったときはうれしかったです。', 'Khi nhận lương từ công việc làm thêm đầu tiên, tôi đã rất vui.', 'I was thrilled when I received my first paycheck from a part-time job.'),
('N3-179', 64, 4, 424, '募集', 'KANJI', 'ぼしゅう', 'boshuu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tuyển dụng nhân sự, tuyển sinh hoặc kêu gọi đăng ký.', 'tuyển dụng, chiêu mộ', 'recruitment, invitation', 'tuyển dụng, kêu gọi', 'Hay thấy trên bảng tin: アルバイト募集中 (Đang tuyển làm thêm).', '駅前の新しいレストランがスタッフを募集しています。', 'えきまえのあたらしいレストランがスタッフをぼしゅうしています。', 'Nhà hàng mới trước nhà ga đang tuyển dụng nhân viên.', 'The new restaurant in front of the station is recruiting staff.'),
('N3-180', 64, 5, 425, '面接', 'KANJI', 'めんせつ', 'mensetsu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Buổi phỏng vấn trực tiếp để tuyển chọn ứng viên.', 'phỏng vấn', 'interview (job, admission)', 'phỏng vấn', 'Cụm hay dùng: 面接を受ける (đi phỏng vấn), 面接官.', '来週、希望している会社の最終面接があります。', 'らいしゅう、きぼうしているかいしゃのさいしゅうめんせつがあります。', 'Tuần sau tôi có buổi phỏng vấn vòng cuối ở công ty mình mong muốn.', 'Next week I have my final interview at the company I want to join.'),
('N3-181', 64, 6, 426, '履歴書', 'KANJI', 'りれきしょ', 'rirekisho', '0', 'n (Danh từ)', 'NOUN', 'Sơ yếu lý lịch / CV theo mẫu quy chuẩn khi xin việc tại Nhật.', 'sơ yếu lý lịch, CV', 'resume, CV', 'sơ yếu lý lịch, CV', 'Gồm thông tin cá nhân, học vấn (学歴) và kinh nghiệm (職歴).', '面接の前日までに履歴書を丁寧に書き上げました。', 'めんせつのぜんじつまでにりれきしょをていねいにかきあげました。', 'Trước ngày phỏng vấn, tôi đã viết xong bản CV một cách cẩn thận.', 'I carefully completed my resume by the day before the interview.'),
('N3-182', 64, 7, 427, '採用', 'KANJI', 'さいよう', 'saiyou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tuyển chọn vào làm hoặc áp dụng một phương án, công nghệ.', 'tuyển dụng, áp dụng', 'hiring, adoption', 'tuyển chọn / áp dụng', 'Kết quả đậu xin việc gọi là 採用される.', '厳しい選考の結果、ようやく希望の会社に採用されました。', 'きびしいせんこうのけっか、ようやくきぼうのかいしゃにさいようされました。', 'Sau vòng tuyển chọn gắt gao, cuối cùng tôi đã được công ty mong muốn nhận vào.', 'After a tough selection process, I was finally hired by my desired company.'),
('N3-183', 64, 8, 428, '営業', 'KANJI', 'えいぎょう', 'eigyou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hoạt động kinh doanh bán hàng (Sale) hoặc mở cửa phục vụ.', 'kinh doanh, bán hàng (Sale)', 'business, sales, operation', 'kinh doanh, mở cửa phục vụ', 'Bảng treo trước quán: 営業中 (Đang mở cửa); 営業時間 (giờ mở cửa).', 'このスーパーは年中無休で夜十時まで営業しています。', 'このスーパーはねんじゅうむきゅうでよるじゅうじまでえいぎょうしています。', 'Siêu thị này mở cửa quanh năm không nghỉ đến tận 10 giờ tối.', 'This supermarket is open year-round until 10 p.m.'),
('N3-184', 64, 9, 429, '契約', 'KANJI', 'けいやく', 'keiyaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hợp đồng cam kết pháp lý giữa hai bên (thuê nhà, lao động, dịch vụ).', 'hợp đồng, ký kết', 'contract, agreement', 'hợp đồng, ký hợp đồng', 'Cụm cố định: 契約を結ぶ (ký hợp đồng), 契約を更新する.', 'アパートを借りる際は契約内容をよく確認しましょう。', 'アパートをかりるさいはけいやくないようをよくかくにんしましょう。', 'Khi thuê căn hộ, hãy kiểm tra kỹ nội dung hợp đồng.', 'When renting an apartment, check the contract terms carefully.'),
('N3-185', 64, 10, 430, '締め切り', 'KANJI', 'しめきり', 'shimekiri', '0', 'n (Danh từ)', 'NOUN', 'Hạn chót nộp hồ sơ, báo cáo hoặc bài tập.', 'hạn chót, deadline', 'deadline, closing date', 'hạn chót (deadline)', 'Thường dùng với 迫る (sát hạn) hoặc 過ぎる (quá hạn).', 'レポートの締め切りに間に合うように急いで書きました。', 'レポートのしめきりにまにあうようにいそいでかきました。', 'Tôi đã vội viết để kịp hạn chót nộp báo cáo.', 'I hurried to write the report so I could meet the deadline.'),
('N3-186', 64, 11, 431, '報告', 'KANJI', 'ほうこく', 'houkoku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Báo cáo kết quả hoặc tình hình công việc cho cấp trên.', 'báo cáo', 'report, information', 'báo cáo', 'Nằm trong quy tắc công sở Nhật 報連相 (ほうれんそう: Báo - Liên - Thảo).', '出張の結果をまとめて上司にメールで報告しました。', 'しゅっちょうのけっかをまとめてじょうしにメールでほうこくしました。', 'Tôi đã tổng hợp kết quả chuyến công tác và báo cáo qua email cho cấp trên.', 'I summarized the business trip results and reported them to my boss by email.'),
('N3-187', 64, 12, 432, '経営', 'KANJI', 'けいえい', 'keiei', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Quản lý, điều hành hoạt động kinh doanh của doanh nghiệp.', 'kinh doanh, điều hành quản lý', 'management, administration', 'quản trị, điều hành', 'Thường dùng cho chủ doanh nghiệp: レストランを経営する.', '祖父の代から続く小さな旅館を家族で経営しています。', 'そふのだいからつづくちいさなりょかんをかぞくでけいえいしています。', 'Gia đình tôi đang điều hành quán trọ nhỏ truyền nối từ đời ông nội.', 'My family manages a small traditional inn passed down from my grandfather''s time.'),
('N3-188', 64, 13, 433, '利益', 'KANJI', 'りえき', 'rieki', '1', 'n (Danh từ)', 'NOUN', 'Tiền lời thu được sau khi trừ chi phí, hoặc quyền lợi.', 'lợi nhuận, lợi ích', 'profit, benefit', 'lợi nhuận, lợi ích', 'Cụm hay gặp: 利益が出る / 利益を上げる.', '新商品が人気を集め、会社の利益が大きく増えました。', 'しんしょうひんがにんきをあつめ、かいしゃのりえきがおおきくふえました。', 'Sản phẩm mới thu hút đông đảo khách nên lợi nhuận công ty tăng mạnh.', 'The new product gained popularity and greatly increased company profits.'),
('N3-189', 64, 14, 434, '費用', 'KANJI', 'ひよう', 'hiyou', '1', 'n (Danh từ)', 'NOUN', 'Số tiền chi ra để thực hiện một việc (học phí, phẫu thuật, tổ chức).', 'chi phí, kinh phí', 'cost, expense', 'chi phí', 'Hay gặp: 費用がかかる (tốn chi phí), 生活費 / 交通費.', '留学にかかる費用を自分で貯めるためにバイトを増やしました。', 'りゅうがくにかかるひようをじぶんでためるためにバイトをふやしました。', 'Để tự tiết kiệm chi phí du học, tôi đã làm thêm nhiều ca hơn.', 'I picked up more part-time shifts to save up for study abroad expenses myself.'),
('N3-190', 64, 15, 435, '収入', 'KANJI', 'しゅうにゅう', 'shuunyuu', '0', 'n (Danh từ)', 'NOUN', 'Tổng số tiền kiếm được, thu nhập cá nhân hay tổ chức.', 'thu nhập, nguồn thu', 'income, revenue', 'thu nhập', 'Trái nghĩa là 支出 (chi tiêu).', '安定した収入を得るために正社員として働く道を選びました。', 'あんていしたしゅうにゅうをえるためにせいしゃいんとしてはたらくみちをえらびました。', 'Để có thu nhập ổn định, tôi chọn làm việc với tư cách nhân viên chính thức.', 'I chose to work as a full-time employee to secure a stable income.'),
('N3-191', 64, 16, 436, '予算', 'KANJI', 'よさん', 'yosan', '1', 'n (Danh từ)', 'NOUN', 'Khoản ngân sách dự trù trước cho dự án hoặc chuyến đi.', 'ngân sách, dự toán', 'budget, estimate', 'ngân sách, dự toán', 'Cụm quen: 予算内に収まる (nằm trong ngân sách).', '旅行の予算に合わせて泊まるホテルを選びました。', 'りょこうのよさんにあわせてとまるホテルをえらびました。', 'Tôi đã chọn khách sạn lưu trú phù hợp với ngân sách chuyến đi.', 'I chose a hotel to stay at in accordance with my travel budget.'),
('N3-192', 64, 17, 437, '企業', 'KANJI', 'きぎょう', 'kigyou', '1', 'n (Danh từ)', 'NOUN', 'Doanh nghiệp, công ty hoạt động kinh doanh.', 'doanh nghiệp', 'enterprise, corporation', 'doanh nghiệp', 'Trang trọng hơn 会社: 大企業 (tập đoàn lớn) / 中小企業 (DN vừa và nhỏ).', '最近は海外に進出する日本の企業が増えています。', 'さいきんはかいがいにしんしゅつするにほんのきぎょうがふえています。', 'Gần đây các doanh nghiệp Nhật Bản mở rộng ra nước ngoài ngày càng tăng.', 'Recently, the number of Japanese enterprises expanding overseas is increasing.'),
('N3-193', 64, 18, 438, '上司', 'KANJI', 'じょうし', 'joushi', '1', 'n (Danh từ)', 'NOUN', 'Cấp trên trực tiếp quản lý mình trong công ty.', 'cấp trên, sếp', 'superior, boss', 'cấp trên', 'Trái nghĩa là 部下 (cấp dưới).', '分からない点はすぐに上司に相談するのが良い習慣です。', 'わからないてんはすぐにじょうしにそうだんするのがよいしゅうかんです。', 'Trao đổi ngay với cấp trên khi có điểm chưa rõ là thói quen tốt.', 'Consulting your boss right away when something is unclear is a good habit.'),
('N3-194', 64, 19, 439, '同僚', 'KANJI', 'どうりょう', 'douryou', '0', 'n (Danh từ)', 'NOUN', 'Đồng nghiệp cùng làm việc tại một cơ quan/bộ phận.', 'đồng nghiệp', 'coworker, colleague', 'đồng nghiệp', 'Khác với 先輩 (khóa trên) / 後輩 (khóa dưới), 同僚 ngang hàng.', '仕事終わりに同僚と居酒屋へ食事に行くことがあります。', 'しごとおわりにどうりょうといざかやへしょくじにいくことがあります。', 'Sau giờ làm tôi thỉnh thoảng đi ăn cùng đồng nghiệp ở quán nhậu bình dân.', 'After work, I sometimes go out to eat at an izakaya with my colleagues.'),
('N3-195', 64, 20, 440, '提出', 'KANJI', 'ていしゅつ', 'teishutsu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Nộp bài tập, báo cáo, hồ sơ đúng nơi quy định.', 'nộp, đệ trình', 'submission, handing in', 'nộp (bài, hồ sơ)', 'Cụm phổ biến hơn 出す trong bối cảnh học tập/công sở.', '申請書類は今週の金曜日までに窓口へ提出してください。', 'しんせいしょるいはこんしゅうのきんようびまでにまどぐちへていしゅつしてください。', 'Hồ sơ xin cấp xin hãy nộp tại quầy trước thứ Sáu tuần này.', 'Please submit the application documents to the counter by this Friday.'),
('N3-196', 64, 21, 441, '作業', 'KANJI', 'さぎょう', 'sagyou', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Công đoạn thao tác cụ thể (lắp ráp, nhập liệu, sửa chữa).', 'thao tác, công việc thực hành', 'work, operation, task', 'công việc, thao tác', 'Thường nhấn mạnh khâu làm tay chân/kỹ thuật trong nhà xưởng hoặc máy tính.', '機械の点検作業が終わってから電源を入れてください。', 'きかいのてんけんさぎょうがおわってからでんげんをいれてください。', 'Sau khi hoàn tất khâu kiểm tra máy móc rồi hãy bật nguồn nhé.', 'Please turn on the power after finishing the machine inspection work.'),
('N3-197', 64, 22, 442, '担当', 'KANJI', 'たんとう', 'tantou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Phụ trách, đảm nhận một phần việc hoặc khách hàng cụ thể.', 'phụ trách, đảm nhiệm', 'being in charge (of)', 'phụ trách', 'Hay ghép thành 担当者 (người phụ trách).', '私は来月から新しいプロジェクトを担当することになりました。', 'わたしはらいげつからあたらしいプロジェクトをたんとうすることになりました。', 'Từ tháng sau tôi được phân công phụ trách dự án mới.', 'It has been decided that I will be in charge of the new project starting next month.'),
('N3-198', 64, 23, 443, '商売', 'KANJI', 'しょうばい', 'shoubai', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Nghề buôn bán, giao thương mua bán hàng hóa dịch vụ.', 'buôn bán, thương mại', 'trade, business, commerce', 'buôn bán, làm ăn', 'Gần gũi, mang sắc thái đời thường hơn 経営.', '駅が近くにできてから、この辺りの商売が繁盛しています。', 'えきがちかくにできてから、このあたりのしょうばいがはんじょうしています。', 'Từ khi có nhà ga gần đây, việc buôn bán quanh khu này trở nên phát đạt.', 'Since the station opened nearby, businesses around here have been thriving.'),
('N3-199', 64, 24, 444, '協力', 'KANJI', 'きょうりょく', 'kyouryoku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hợp sức, chung tay cùng làm với người khác.', 'hợp tác, phối hợp', 'cooperation, collaboration', 'hợp tác, chung sức', 'Cụm lịch sự rất hay gặp: ご協力ありがとうございます.', '地域のイベントを成功させるため、住民全員で協力しました。', 'ちいきのイベントをせいこうさせるため、じゅうみんぜんいんできょうりょくしました。', 'Để sự kiện địa phương thành công, toàn thể cư dân đã chung tay hợp tác.', 'All residents cooperated to make the local event a success.'),
('N3-200', 64, 25, 445, '完成', 'KANJI', 'かんせい', 'kansei', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Làm xong toàn bộ công trình, tác phẩm hay sản phẩm.', 'hoàn thành, hoàn thiện', 'completion, perfection', 'hoàn thành trọn vẹn', 'Dùng cho công trình, bức tranh, phần mềm, sản phẩm (khác với 終わる).', '三年かかって新しい市民図書館がついに完成しました。', 'さんねんかかってあたらしいしみんとしょかんがついにかんせいしました。', 'Mất ba năm thi công, thư viện thành phố mới cuối cùng đã hoàn thành.', 'Taking three years, the new city library was finally completed.'),
('N3-201', 65, 1, 446, '知識', 'KANJI', 'ちしき', 'chishiki', '1', 'n (Danh từ)', 'NOUN', 'Kiến thức, sự hiểu biết thu nhận được qua học tập và trải nghiệm.', 'kiến thức, tri thức', 'knowledge', 'kiến thức', 'Cụm đi kèm: 知識を深める (đào sâu kiến thức), 基礎知識.', '本を読むことで社会の幅広い知識を身につけられます。', 'ほんをよむことでしゃかいのはばひろいちしきをみにつけられます。', 'Nhờ đọc sách ta có thể trang bị kiến thức sâu rộng về xã hội.', 'By reading books, you can acquire wide-ranging knowledge about society.'),
('N3-202', 65, 2, 447, '調査', 'KANJI', 'ちょうさ', 'chousa', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Khảo sát, điều tra thu thập số liệu một cách hệ thống.', 'điều tra, khảo sát', 'investigation, survey', 'khảo sát, điều tra', 'Trang trọng hơn 調べる; ví dụ アンケート調査 (khảo sát bảng hỏi).', '学生の生活習慣について千人を対象に調査を行いました。', 'がくせいのせいかつしゅうかんについてせんにんをたいしょうにちょうさをおこないました。', 'Chúng tôi đã thực hiện khảo sát trên 1.000 người về thói quen sinh hoạt sinh viên.', 'We conducted a survey of 1,000 people regarding students'' lifestyle habits.'),
('N3-203', 65, 3, 448, '比較', 'KANJI', 'ひかく', 'hikaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'So sánh hai hay nhiều đối tượng để thấy điểm giống/khác.', 'so sánh', 'comparison', 'so sánh', 'Văn viết của 比べる (くらべる); cũng hay dùng phó từ 比較的 (tương đối).', '二つの都市の物価と住みやすさを表にして比較しました。', 'ふたつのとしのぶっかとすみやすさをひょうにしてひかくしました。', 'Tôi lập bảng so sánh giá cả và mức độ đáng sống của hai thành phố.', 'I created a table comparing the cost of living and livability of the two cities.'),
('N3-204', 65, 4, 449, '理解', 'KANJI', 'りかい', 'rikai', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hiểu thấu đáo ý nghĩa, nguyên lý hoặc hoàn cảnh của người khác.', 'hiểu, thông hiểu', 'understanding, comprehension', 'hiểu, thông hiểu', 'Trang trọng hơn 分かる (học ở N5).', '文化の違いを互いに理解することが国際交流の第一歩です。', 'ぶんかのちがいをたがいにりかいすることがこくさいこうりゅうのだいいっぽです。', 'Hiểu biết lẫn nhau về sự khác biệt văn hóa là bước đầu của giao lưu quốc tế.', 'Understanding each other''s cultural differences is the first step of international exchange.'),
('N3-205', 65, 5, 450, '暗記', 'KANJI', 'あんき', 'anki', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Học thuộc lòng mặt chữ, từ vựng hay công thức.', 'học thuộc lòng, ghi nhớ', 'memorization, learning by heart', 'học thuộc lòng', 'Cụm hay gặp khi học ngoại ngữ: 単語を暗記する.', 'ただ丸暗記するより、例文と一緒に覚えるほうが忘れにくいです。', 'ただまるあんきするより、れいぶんといっしょにおぼえるほうがわすれにくいです。', 'Thay vì chỉ học vẹt thuộc lòng, nhớ kèm câu ví dụ sẽ khó quên hơn.', 'Remembering words along with example sentences makes them harder to forget than rote memorization.'),
('N3-206', 65, 6, 451, '受験', 'KANJI', 'じゅけん', 'juken', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tham gia thi tuyển sinh đầu vào trường học hoặc chứng chỉ.', 'dự thi, thi tuyển', 'taking an examination', 'dự thi, thi cử', 'Khép với chữ 試 ở N4: 受験生 (thí sinh ôn thi đại học/cấp 3).', '姉は志望校に合格するために受験勉強に励んでいます。', 'あねはしぼうこうにごうかくするためにじゅけんべんきょうにはげんでいます。', 'Chị gái tôi đang dốc sức ôn thi để đỗ vào ngôi trường mơ ước.', 'My older sister is studying hard for entrance exams to get into her preferred school.'),
('N3-207', 65, 7, 452, '成績', 'KANJI', 'せいせき', 'seiseki', '0', 'n (Danh từ)', 'NOUN', 'Thành tích học tập, kết quả thi cử hoặc doanh số.', 'thành tích, điểm số', 'grades, academic record, results', 'thành tích, kết quả học tập', 'Cụm quen: 成績が上がる / 下がる / 優秀な成績.', '毎日復習を続けたおかげで、今学期の成績が大きく上がりました。', 'まいにちふくしゅうをつづけたおかげで、こんがっきのせいせきがおおきくあがりました。', 'Nhờ kiên trì ôn tập mỗi ngày nên điểm số học kỳ này của tôi tăng vọt.', 'Thanks to reviewing every day, my grades improved significantly this semester.'),
('N3-208', 65, 8, 453, '専攻', 'KANJI', 'せんこう', 'senkou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Chuyên ngành học chính ở bậc đại học hoặc cao học.', 'chuyên ngành, theo học chuyên', 'major subject, field of study', 'chuyên ngành', 'Rất hay hỏi trong phỏng vấn: 大学での専攻は何ですか.', '大学では経済学を専攻して、国際貿易について学びました。', 'だいがくではけいざいがくをせんこうして、こくさいぼうえきについてまなびました。', 'Ở đại học tôi học chuyên ngành Kinh tế và nghiên cứu về thương mại quốc tế.', 'In university I majored in economics and studied international trade.'),
('N3-209', 65, 9, 454, '論文', 'KANJI', 'ろんぶん', 'ronbun', '0', 'n (Danh từ)', 'NOUN', 'Bài luận văn tốt nghiệp hoặc bài nghiên cứu khoa học.', 'luận văn, bài nghiên cứu', 'thesis, essay, academic paper', 'luận văn, bài báo nghiên cứu', 'Hay gặp: 卒業論文 (khóa luận tốt nghiệp - viết tắt là 卒論).', '来月の提出に向けて、今卒業論文の最後の章を書いています。', 'らいげつのていしゅつにむけて、いまそつぎょうろんぶんのさいごのしょうをかいています。', 'Hướng tới hạn nộp tháng sau, tôi đang viết chương cuối cùng của luận văn tốt nghiệp.', 'Heading toward next month''s deadline, I am currently writing the final chapter of my graduation thesis.'),
('N3-210', 65, 10, 455, '資料', 'KANJI', 'しりょう', 'shiryou', '1', 'n (Danh từ)', 'NOUN', 'Tài liệu, số liệu tham khảo phục vụ báo cáo hoặc bài giảng.', 'tài liệu, tư liệu', 'materials, data, documents', 'tài liệu, số liệu', 'Hay dùng: 会議の資料を配る (phát tài liệu cuộc họp).', '発表に使う分かりやすい資料をパワーポイントで作りました。', 'はっぴょうにつかうわかりやすいしりょうをパワーポイントでつくりました。', 'Tôi đã làm bộ tài liệu dễ hiểu trên PowerPoint để dùng cho buổi thuyết trình.', 'I created clear materials in PowerPoint to use for the presentation.'),
('N3-211', 65, 11, 456, '参考', 'KANJI', 'さんこう', 'sankou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tham khảo ý kiến hoặc sách vở để làm tư liệu đối chiếu.', 'tham khảo', 'reference, consultation', 'tham khảo', 'Cụm hay gặp: 参考になる (rất đáng tham khảo/có ích), 参考書.', '先輩のアドバイスがとても参考になって、発表がうまくいきました。', 'せんぱいのアドバイスがとてもさんこうになって、はっぴょうがうまくいきました。', 'Lời khuyên của anh khóa trên rất hữu ích giúp bài thuyết trình suôn sẻ.', 'My senior''s advice was very helpful, and the presentation went well.'),
('N3-212', 65, 12, 457, '分析', 'KANJI', 'ぶんせき', 'bunseki', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Phân tích chia nhỏ dữ liệu hay nguyên nhân để hiểu bản chất.', 'phân tích', 'analysis', 'phân tích', 'Cụm chuẩn N3: データを分析する / 原因を分析する.', '集めたアンケート結果を詳しく分析してレポートにまとめました。', 'あつめたアンケートけっかをくわしくぶんせきしてレポートにまとめました。', 'Chúng tôi đã phân tích kỹ kết quả khảo sát thu thập được rồi tổng hợp thành báo cáo.', 'We analyzed the collected survey results in detail and compiled them into a report.'),
('N3-213', 65, 13, 458, '発見', 'KANJI', 'はっけん', 'hakken', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Phát hiện ra điều mới lạ hoặc tìm thấy điều chưa từng ai biết.', 'phát hiện, khám phá', 'discovery, detection', 'phát hiện, khám phá', 'Phân biệt với 発明 (phát minh ra thứ chưa từng tồn tại).', '散歩の途中で、静かで雰囲気の良い喫茶店を発見しました。', 'さんぽのとちゅうで、しずかでふんいきのよいきっさてんをはっけんしました。', 'Trên đường đi dạo, tôi đã phát hiện ra một quán cà phê yên tĩnh có không gian đẹp.', 'While walking, I discovered a quiet cafe with a great atmosphere.'),
('N3-214', 65, 14, 459, '発明', 'KANJI', 'はつめい', 'hatsumei', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Phát minh sáng chế ra máy móc, công nghệ hoặc phương pháp hoàn toàn mới.', 'phát minh, sáng chế', 'invention', 'phát minh, sáng chế', 'Gồm 発 (phát ra) + 明 (làm sáng tỏ).', 'スマートフォンの発明は私たちの生活を一変させました。', 'スマートフォンのはつめいはわたしたちのせいかつをいっぺんさせました。', 'Phát minh ra điện thoại thông minh đã thay đổi hoàn toàn đời sống của chúng ta.', 'The invention of the smartphone completely transformed our lives.'),
('N3-215', 65, 15, 460, '科学', 'KANJI', 'かがく', 'kagaku', '1', 'n (Danh từ)', 'NOUN', 'Khoa học tự nhiên và tri thức nghiên cứu có hệ thống.', 'khoa học', 'science', 'khoa học', 'Cẩn thận đồng âm với 化学 (hóa học - cùng đọc là かがく).', '科学技術の進歩によって、遠く離れた人ともすぐ話せます。', 'かがくぎじゅつのしんぽによって、とおくはなれたひとともすぐはなせます。', 'Nhờ tiến bộ khoa học kỹ thuật, ta có thể nói chuyện ngay với người ở xa.', 'Thanks to advances in science and technology, we can talk right away with people far away.'),
('N3-216', 65, 16, 461, '技術者', 'KANJI', 'ぎじゅつしゃ', 'gijutsusha', '3', 'n (Danh từ)', 'NOUN', 'Kỹ sư, chuyên viên kỹ thuật (tránh trùng 技術 đã có ở V10/N3).', 'kỹ sư, chuyên gia kỹ thuật', 'engineer, technician', 'kỹ sư, kỹ thuật viên', 'Thường thay thế cho từ mượn エンジニア trong văn bản.', '優秀な技術者が不足している分野も少なくありません。', 'ゆうしゅうなぎじゅつしゃがふそくしているぶんやもすくなくありません。', 'Cũng có không ít lĩnh vực đang thiếu hụt đội ngũ kỹ sư giỏi.', 'There are quite a few fields facing a shortage of skilled engineers.'),
('N3-217', 65, 17, 462, '読書', 'KANJI', 'どくしょ', 'dokusho', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Việc đọc sách nói chung như một thói quen hay sở thích.', 'việc đọc sách', 'reading books', 'đọc sách', 'Cụm văn hóa Nhật: 読書の秋 (Mùa thu đọc sách).', '寝る前の三十分を読書の時間にするようにしています。', 'ねるまえのさんじゅっぷんをどくしょのじかんにするようにしています。', 'Tôi cố gắng dành 30 phút trước khi đi ngủ làm thời gian đọc sách.', 'I try to make the thirty minutes before bed my reading time.'),
('N3-218', 65, 18, 463, '文章', 'KANJI', 'ぶんしょう', 'bunshou', '1', 'n (Danh từ)', 'NOUN', 'Đoạn văn, bài văn cấu thành từ nhiều câu hoàn chỉnh.', 'đoạn văn, câu văn', 'sentence, text, writing', 'đoạn văn, văn bản', 'Khác với 文 (1 câu đơn lẻ) và 文字 (chữ cái/ký tự).', '相手に誤解されないように、分かりやすい文章を書く練習をしています。', 'あいてにごかいされないように、わかりやすいぶんしょうをかくれんしゅうをしています。', 'Để người đọc không hiểu lầm, tôi đang luyện viết câu văn dễ hiểu.', 'I am practicing writing clear prose so that readers will not misunderstand.'),
('N3-219', 65, 19, 464, '計算', 'KANJI', 'けいさん', 'keisan', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tính toán số học hoặc ước tính chi phí.', 'tính toán, phép tính', 'calculation, reckoning', 'tính toán', 'Động từ 計算する; máy tính cầm tay gọi là 電卓.', '複雑な計算でもパソコンを使えば一瞬で答えが出ます。', 'ふくざつなけいさんでもパソコンをつかえばいっしゅんでこたえがでます。', 'Dù là phép tính phức tạp thì dùng máy tính cũng ra đáp án trong chớp mắt.', 'Even complex calculations yield an answer in an instant using a computer.'),
('N3-220', 65, 20, 465, '解答', 'KANJI', 'かいとう', 'kaitou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Đáp án đúng cho câu hỏi trong đề thi hoặc bài tập.', 'đáp án, giải đáp bài thi', 'answer, solution (to a test)', 'đáp án, lời giải', 'Phân biệt với 回答 (phúc đáp câu hỏi khảo sát/thư từ).', '問題を解き終わってから後ろのページの解答を確認しました。', 'もんだいをときおわってからうしろのページのかいとうをかくにんしました。', 'Sau khi giải xong hết câu hỏi, tôi kiểm tra đáp án ở trang cuối.', 'After finishing solving the questions, I checked the answers on the back page.'),
('N3-221', 65, 21, 466, '合格', 'KANJI', 'ごうかく', 'goukaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Thi đỗ, vượt qua kỳ thi tuyển hay kiểm tra tiêu chuẩn.', 'thi đỗ, đạt chuẩn', 'passing an exam', 'đỗ đạt, trúng tuyển', 'Đi với trợ từ に: JLPT N3に合格する. Trái nghĩa: 不合格.', '去年は残念でしたが、今年は無事に試験に合格できました。', 'きょねんはざんねんでしたが、ことしはぶじにしけんにごうかくできました。', 'Năm ngoái thật tiếc nhưng năm nay tôi đã thuận lợi thi đỗ.', 'Last year was unfortunate, but this year I passed the exam safely.'),
('N3-222', 65, 22, 467, '留学', 'KANJI', 'りゅうがく', 'ryuugaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Đi du học ở nước ngoài để học tập và trải nghiệm văn hóa.', 'du học', 'studying abroad', 'du học', 'Danh từ chỉ người đi là 留学生 (du học sinh).', '高校を卒業したら、日本の大学へ留学する予定です。', 'こうこうをそつぎょうしたら、にほんのだいがくへりゅうがくするよていです。', 'Sau khi tốt nghiệp cấp 3, tôi dự định sang đại học Nhật Bản du học.', 'Once I graduate from high school, I plan to study abroad at a Japanese university.'),
('N3-223', 65, 23, 468, '講義室', 'KANJI', 'こうぎしつ', 'kougishitsu', '3', 'n (Danh từ)', 'NOUN', 'Giảng đường lớn ở trường đại học (tránh trùng 講義 đã có N3).', 'giảng đường, phòng giảng', 'lecture hall', 'giảng đường', 'Thường lớn hơn 教室 (phòng học phổ thông).', '人気の授業なので、大きい講義室でも学生でいっぱいです。', 'にんきのじゅぎょうなので、おおきいこうぎしつでもがくせいでいっぱいです。', 'Vì là môn học được yêu thích nên dù giảng đường lớn cũng chật kín sinh viên.', 'Because it is a popular class, even the large lecture hall is packed with students.'),
('N3-224', 65, 24, 469, '内容', 'KANJI', 'ないよう', 'naiyou', '0', 'n (Danh từ)', 'NOUN', 'Nội dung chi tiết bên trong một cuốn sách, cuộc họp hay hợp đồng.', 'nội dung', 'contents, substance', 'nội dung', 'Cụm hay gặp: 内容を確認する (xác nhận nội dung).', '本の表紙だけでなく、中身の内容も読んでから買います。', 'ほんのひょうしだけでなく、なかみのないようもよんでからかいます。', 'Tôi đọc cả nội dung bên trong chứ không chỉ nhìn bìa sách rồi mới mua.', 'I read the contents inside, not just the book cover, before buying.'),
('N3-225', 65, 25, 470, '意味合い', 'KANJI', 'いみあい', 'imiai', '0', 'n (Danh từ)', 'NOUN', 'Hàm ý, sắc thái nghĩa sâu xa ẩn sau lời nói hay hành động.', 'hàm ý, sắc thái nghĩa', 'nuance, implication', 'hàm ý, sắc thái nghĩa', 'Khác với 意味 ở mức độ tinh tế hơn (nghĩa bóng/ngữ cảnh).', '同じ言葉でも場面によって少し意味合いが変わってきます。', 'おなじことばでもばめんによってすこしいみあいがかわってきます。', 'Cùng một từ ngữ nhưng tùy hoàn cảnh mà sắc thái nghĩa hơi đổi khác.', 'Even the same word takes on slightly different nuances depending on the situation.'),
('N3-226', 66, 1, 471, '政治', 'KANJI', 'せいじ', 'seiji', '0', 'n (Danh từ)', 'NOUN', 'Chính trị, hoạt động quản lý nhà nước và chính sách công.', 'chính trị', 'politics, government', 'chính trị', 'Người làm chính trị gọi là 政治家 (chính trị gia).', '新聞やニュースを通して、社会の政治に関心を持つようになりました。', 'しんぶんやニュースをとおして、しゃかいのせいじにかんしんをもつようになりました。', 'Thông qua báo chí và tin tức, tôi bắt đầu quan tâm tới chính trị xã hội.', 'Through newspapers and the news, I became interested in social politics.'),
('N3-227', 66, 2, 472, '法律', 'KANJI', 'ほうりつ', 'houritsu', '0', 'n (Danh từ)', 'NOUN', 'Luật pháp, hệ thống quy định bắt buộc do nhà nước ban hành.', 'pháp luật, luật pháp', 'law', 'pháp luật', 'Cụm cố định: 法律を守る (tuân thủ pháp luật), 法律を改正する.', '新しい法律が来月から施行されることになりました。', 'あたらしいほうりつがらいげつからしこうされることになりました。', 'Bộ luật mới đã được quyết định sẽ có hiệu lực từ tháng sau.', 'It has been decided that the new law will take effect next month.'),
('N3-228', 66, 3, 473, '権利', 'KANJI', 'けんり', 'kenri', '1', 'n (Danh từ)', 'NOUN', 'Quyền lợi chính đáng mà một người được hưởng theo quy định.', 'quyền lợi, quyền hạn', 'right, privilege', 'quyền lợi', 'Thường đi đôi với 義務 (ぎむ - nghĩa vụ): 権利と義務.', '全ての市民には平等に教育を受ける権利があります。', 'すべてのしみんにはびょうどうにきょういくをうけるけんりがあります。', 'Mọi công dân đều có quyền được hưởng nền giáo dục bình đẳng.', 'All citizens have the right to receive an equal education.'),
('N3-229', 66, 4, 474, '義務', 'KANJI', 'ぎむ', 'gimu', '1', 'n (Danh từ)', 'NOUN', 'Nghĩa vụ bắt buộc phải làm theo pháp luật hay đạo đức.', 'nghĩa vụ, bổn phận', 'duty, obligation', 'nghĩa vụ', 'Từ ghép quen: 義務教育 (giáo dục phổ cập bắt buộc 9 năm ở Nhật).', '社会人として税金を納めるのは大切な義務の一つです。', 'しゃかいじんとしてぜいきんをおさめるのはたいせつなぎむのひとつです。', 'Đóng thuế với tư cách công dân trưởng thành là một trong những nghĩa vụ quan trọng.', 'Paying taxes as an adult member of society is one important duty.'),
('N3-230', 66, 5, 475, '選挙', 'KANJI', 'せんきょ', 'senkyo', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Cuộc bầu cử chọn người đại diện quốc hội hoặc chính quyền.', 'bầu cử', 'election', 'bầu cử', 'Cụm quen thuộc: 選挙に投票する (đi bỏ phiếu bầu cử).', '次の日曜日は市長を選ぶ大切な選挙の日です。', 'つぎのにちようびはしちょうをえらぶたいせつなせんきょのひです。', 'Chủ nhật tới là ngày bầu cử quan trọng để chọn thị trưởng.', 'Next Sunday is an important election day to choose the city mayor.'),
('N3-231', 66, 6, 476, '記事', 'KANJI', 'きじ', 'kiji', '1', 'n (Danh từ)', 'NOUN', 'Bài báo, bài viết đăng trên báo giấy hoặc trang tin điện tử.', 'bài báo, tin bài', 'article, news story', 'bài báo', 'Phân biệt với 雑誌 (tạp chí) hoặc 新聞 (tờ báo nói chung).', '今朝の新聞に日本の人口問題についての記事が載っていました。', 'けさのしんぶんににほんのじんこうもんだいについてのきじがのっていました。', 'Trên tờ báo sáng nay có đăng bài viết về vấn đề dân số Nhật Bản.', 'An article about Japan''s population issue appeared in this morning''s newspaper.'),
('N3-232', 66, 7, 477, '報道', 'KANJI', 'ほうどう', 'houdou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Đưa tin, tường thuật tin tức thời sự trên truyền thông.', 'đưa tin, bản tin truyền thông', 'news report, media coverage', 'đưa tin, báo chí đưa tin', 'Sắc thái chính thống hơn ニュース: テレビで報道される.', '台風による被害の様子がテレビで詳しく報道されています。', 'たいふうによるひがいのようすがテレビでくわしくほうどうされています。', 'Tình hình thiệt hại do bão đang được truyền hình đưa tin chi tiết.', 'The state of damage from the typhoon is being reported in detail on TV.'),
('N3-233', 66, 8, 478, '地域', 'KANJI', 'ちいき', 'chiiki', '1', 'n (Danh từ)', 'NOUN', 'Khu vực địa lý, vùng miền hoặc cộng đồng dân cư địa phương.', 'khu vực, địa phương', 'area, region, community', 'khu vực, địa phương', 'Hay đi kèm: 地域社会 / 地域の人々 (người dân địa phương).', 'この地域は緑が多くて治安も良いため子育てしやすいです。', 'このちいきはみどりがおおくてちあんもよいためこそだてしやすいです。', 'Khu vực này nhiều cây xanh lại an ninh tốt nên rất dễ nuôi dạy con.', 'Because this area has plenty of greenery and good public safety, it is easy to raise kids here.'),
('N3-234', 66, 9, 479, '都会', 'KANJI', 'とかい', 'tokai', '0', 'n (Danh từ)', 'NOUN', 'Đô thị lớn, thành phố sầm uất hiện đại (trái với 田舎).', 'đô thị, thành thị', 'city, urban area', 'thành thị, đô thị', 'Gợi cảm giác sầm uất, tiện nghi (trái nghĩa 田舎 ở N4).', '便利ですが、私は都会の騒がしさより静かな郊外が好きです。', 'べんりですが、わたしはとかいのさわがしさよりしずかなこうがいがすきです。', 'Dù tiện lợi nhưng tôi thích vùng ngoại ô yên tĩnh hơn sự ồn ào của đô thị.', 'Although convenient, I prefer the quiet suburbs over the hustle of the big city.'),
('N3-235', 66, 10, 480, '人口', 'KANJI', 'じんこう', 'jinkou', '0', 'n (Danh từ)', 'NOUN', 'Tổng số dân sinh sống trong một quốc gia hoặc thành phố.', 'dân số', 'population', 'dân số', 'Đọc là じんこう (không đọc ひとくち). Cụm hay thi N3: 人口減少 (giảm dân số).', '少子高齢化により、日本の総人口は年々減少しています。', 'しょうしこうれいかにより、にほんのそうじんこうはねんねんげんしょうしています。', 'Do sinh ít và già hóa, tổng dân số Nhật Bản đang giảm qua từng năm.', 'Due to a declining birthrate and aging population, Japan''s total population is decreasing year by year.'),
('N3-236', 66, 11, 481, '税金', 'KANJI', 'ぜいきん', 'zeikin', '0', 'n (Danh từ)', 'NOUN', 'Tiền thuế công dân đóng cho nhà nước (thuế tiêu dùng, thu nhập).', 'tiền thuế', 'tax, taxes', 'thuế, tiền thuế', 'Thuế tiêu dùng tiếng Nhật gọi là 消費税 (しょうひぜい).', '買い物をすると、商品の値段に消費税がかかります。', 'かいものをすると、しょうひんのねだんにしょうひぜいがかかります。', 'Khi mua sắm thì tiền thuế tiêu dùng sẽ được tính vào giá sản phẩm.', 'When shopping, consumption tax is added to the price of goods.'),
('N3-237', 66, 12, 482, '事件', 'KANJI', 'じけん', 'jiken', '1', 'n (Danh từ)', 'NOUN', 'Vụ án, vụ việc nghiêm trọng do con người gây ra (trộm cắp, án mạng).', 'vụ việc, vụ án', 'incident, case, affair', 'vụ án, vụ việc', 'Phân biệt rõ với 事故 (tai nạn ngoài ý muốn) ở từ dưới.', '昨夜、銀行の近くで奇妙な事件が起きたそうです。', 'さくや、ぎんこうのちかくできみょうなじけんがおきたそうです。', 'Nghe nói tối qua có một vụ việc kỳ lạ đã xảy ra gần ngân hàng.', 'I heard that a strange incident occurred near the bank last night.'),
('N3-238', 66, 13, 483, '事故', 'KANJI', 'じこ', 'jiko', '1', 'n (Danh từ)', 'NOUN', 'Tai nạn ngoài ý muốn (tai nạn giao thông, sự cố máy móc).', 'tai nạn, sự cố', 'accident, mishap', 'tai nạn, sự cố', 'Cụm hay gặp: 交通事故 (tai nạn giao thông), 事故に遭う (gặp tai nạn).', '交差点での事故の影響で、道路がひどく渋滞しています。', 'こうさてんでのじこのえいきょうで、どうろがひどくじゅうたいしています。', 'Do ảnh hưởng vụ tai nạn ở ngã tư nên đường đang tắc nghiêm trọng.', 'Due to an accident at the intersection, traffic on the road is heavily congested.'),
('N3-239', 66, 14, 484, '犯罪', 'KANJI', 'はんざい', 'hanzai', '0', 'n (Danh từ)', 'NOUN', 'Hành vi phạm pháp, tội phạm gây hại cho xã hội.', 'tội phạm, hành vi phạm tội', 'crime, offense', 'tội phạm', 'Người phạm tội gọi là 犯人 (はんにん - thủ phạm).', '街に防犯カメラを増やしてから、地域の犯罪が減りました。', 'まちにぼうはんカメラをふやしてから、ちいきのはんざいがへりました。', 'Từ khi tăng camera an ninh trên phố, tỷ lệ tội phạm ở địa phương đã giảm.', 'Since installing more security cameras in town, local crime has decreased.'),
('N3-240', 66, 15, 485, '平和', 'KANJI', 'へいわ', 'heiwa', '0', 'n, adj-na (Danh từ / Tính từ な)', 'NOUN,ADJECTIVE', 'Trạng thái hòa bình, không có chiến tranh hay xung đột.', 'hòa bình, yên bình', 'peace, harmony', 'hòa bình', 'Cụm quen thuộc: 世界平和 (hòa bình thế giới), 平和な暮らし.', '世界中の人々が争いのない平和な社会を願っています。', 'せかいじゅうのひとびとがあらそいのないへいわなしゃかいをねがっています。', 'Con người khắp thế giới đều mong mỏi một xã hội hòa bình không chiến tranh.', 'People all over the world wish for a peaceful society without conflict.'),
('N3-241', 66, 16, 486, '資源', 'KANJI', 'しげん', 'shigen', '1', 'n (Danh từ)', 'NOUN', 'Tài nguyên thiên nhiên (nước, rừng, khoáng sản, năng lượng).', 'tài nguyên', 'resources', 'tài nguyên', 'Cụm chủ đề môi trường N3: 資源を大切にする / 省エネ.', '限られた資源を無駄にしないようにリサイクルを進めています。', 'かぎられたしげんをむだにしないようにリサイクルをすすめています。', 'Chúng ta đẩy mạnh tái chế để không lãng phí nguồn tài nguyên hữu hạn.', 'We are promoting recycling so as not to waste limited resources.'),
('N3-242', 66, 17, 487, '汚染', 'KANJI', 'おせん', 'osen', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Ô nhiễm môi trường (không khí, nước, đất) do hóa chất/khí thải.', 'ô nhiễm', 'pollution, contamination', 'ô nhiễm', 'Cụm thi N3 hay ra: 大気汚染 (ô nhiễm không khí), 水質汚染.', '工場からの排水による川の汚染が大きな社会問題になっています。', 'こうじょうからのはいすいによるかわのおせんがおおきなしゃかいもんだいになっています。', 'Tình trạng ô nhiễm sông ngòi do nước thải nhà máy đang là vấn đề xã hội lớn.', 'River pollution caused by factory wastewater has become a major social issue.'),
('N3-243', 66, 18, 488, '増加', 'KANJI', 'ぞうか', 'zouka', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Gia tăng về số lượng hoặc quy mô (mang tính thống kê văn viết).', 'gia tăng, tăng lên', 'increase, growth', 'gia tăng', 'Trái nghĩa là 減少 (giảm đi); dùng phổ biến trong bài đọc biểu đồ N3.', '近年、一人暮らしの高齢者の数が急速に増加しています。', 'きんねん、ひとりぐらしのこうれいしゃのかずがきゅうそくにぞうかしています。', 'Những năm gần đây, số lượng người cao tuổi sống một mình tăng nhanh chóng.', 'In recent years, the number of elderly people living alone has increased rapidly.'),
('N3-244', 66, 19, 489, '減少', 'KANJI', 'げんしょう', 'genshou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Suy giảm về số lượng hoặc mật độ theo thời gian.', 'suy giảm, giảm xuống', 'decrease, decline', 'suy giảm', 'Tránh nhầm với 現象 (げんしょう - hiện tượng, cùng cách đọc!).', '森林の面積が少しずつ減少していることが心配されています。', 'しんりんのめんせきがすこしずつげんしょうしていることがしんぱいされています。', 'Việc diện tích rừng đang giảm dần từng chút một rất đáng lo ngại.', 'There is concern that forest area is gradually decreasing.'),
('N3-245', 66, 20, 490, '解決策', 'KANJI', 'かいけつさく', 'kaiketsusaku', '5', 'n (Danh từ)', 'NOUN', 'Biện pháp, phương sách để giải quyết một vấn đề xã hội/công việc.', 'giải pháp, biện pháp giải quyết', 'solution, measure to solve', 'giải pháp', 'Ghép 解決 (đã học ở V10) + 策 (phương sách).', 'このゴミ問題の解決策を見つけるため、会議を開きました。', 'このゴミもんだいのかいけつさくをみつけるため、かいぎをひらきました。', 'Chúng tôi đã họp bàn để tìm giải pháp cho vấn đề rác thải này.', 'We held a meeting to find a solution to this garbage problem.'),
('N3-246', 66, 21, 491, '社会問題', 'KANJI', 'しゃかいもんだい', 'shakaimondai', '5', 'n (Danh từ)', 'NOUN', 'Vấn đề nhức nhối của toàn xã hội.', 'vấn đề xã hội', 'social issue, social problem', 'vấn đề xã hội', 'Từ vựng cốt lõi cho dạng bài đọc hiểu nghị luận JLPT N3.', '長時間労働は今や国全体で取り組むべき社会問題です。', 'ちょうじかんろうどうはいまやくにぜんたいでとりくむべきしゃかいもんだいです。', 'Làm việc quá giờ giờ đây là vấn đề xã hội cần cả nước chung tay xử lý.', 'Long working hours are now a social issue that the whole country must tackle.'),
('N3-247', 66, 22, 492, '地球温暖化', 'KANJI', 'ちきゅうおんだんか', 'chikyuuondanka', '6', 'n (Danh từ)', 'NOUN', 'Hiện tượng nóng lên toàn cầu gây biến đổi khí hậu.', 'hiện tượng ấm lên toàn cầu', 'global warming', 'sự nóng lên toàn cầu', 'Từ xuất hiện rất nhiều trong bài đọc môi trường.', '地球温暖化を防ぐために、普段から節電を心がけています。', 'ちきゅうおんだんかをふせぐために、ふだんからせつでんをこころがけています。', 'Để ngăn chặn hiện tượng nóng lên toàn cầu, hằng ngày tôi luôn chú ý tiết kiệm điện.', 'To prevent global warming, I make a daily habit of saving electricity.'),
('N3-248', 66, 23, 493, 'リサイクル', 'KANA', 'リサイクル', 'risaikuru', '2', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tái chế rác thải (nhựa, giấy, lon) thành vật dụng mới.', 'tái chế', 'recycling', 'tái chế', 'Văn hóa phân loại rác rất nghiêm ngặt ở Nhật Bản.', 'ペットボトルはラベルを剥がしてからリサイクルに出します。', 'ペットボトルはラベルをはがしてからリサイクルにだします。', 'Chai nhựa PET cần bóc nhãn mác rồi mới mang đi tái chế.', 'Remove the labels from plastic bottles before putting them out for recycling.'),
('N3-249', 66, 24, 494, '経済状況', 'KANJI', 'けいざいじょうきょう', 'keizaijoukyou', '5', 'n (Danh từ)', 'NOUN', 'Tình hình kinh tế hiện tại của một quốc gia hoặc khu vực.', 'tình hình kinh tế', 'economic condition', 'tình hình kinh tế', 'Ghép 経済 (N4) + 状況 (tình hình).', '世界全体の経済状況が不安定なため、慎重に計画を立てます。', 'せかいぜんたいのけいざいじょうきょうがふあんていなため、しんちょうにけいかくをたてます。', 'Do tình hình kinh tế toàn cầu bất ổn nên tôi lập kế hoạch thận trọng.', 'Because the global economic situation is unstable, we plan carefully.'),
('N3-250', 66, 25, 495, '制度', 'KANJI', 'せいど', 'seido', '1', 'n (Danh từ)', 'NOUN', 'Hệ thống chế độ, chính sách quy định của nhà nước hoặc công ty.', 'chế độ, hệ thống quy định', 'system, institution', 'chế độ, hệ thống', 'Hay gặp: 年金制度 (chế độ hưu trí), 奨学金制度 (chế độ học bổng).', 'この大学は留学生向けの奨学金制度が充実しています。', 'このだいがくはりゅうがくせいむけのしょうがくきんせいどがじゅうじつしています。', 'Trường đại học này có chế độ học bổng cho du học sinh rất phong phú.', 'This university has a well-developed scholarship system for international students.'),
('N3-251', 67, 1, 496, '暮らし', 'KANJI', 'くらし', 'kurashi', '0', 'n (Danh từ)', 'NOUN', 'Đời sống, cuộc sống sinh hoạt hằng ngày.', 'cuộc sống, sinh hoạt', 'living, livelihood, lifestyle', 'đời sống, sinh hoạt', 'Danh từ hóa từ động từ 暮らす (sống, sinh sống).', '田舎での穏やかな暮らしにとても満足しています。', 'いなかでのおだやかなくらしにとてもまんぞくしています。', 'Tôi rất hài lòng với cuộc sống bình yên ở vùng quê.', 'I am very satisfied with the peaceful life in the countryside.'),
('N3-252', 67, 2, 497, '家事', 'KANJI', 'かじ', 'kaji', '1', 'n (Danh từ)', 'NOUN', 'Công việc nội trợ trong gia đình (nấu ăn, giặt giũ, quét dọn).', 'việc nhà, việc nội trợ', 'housework, domestic chores', 'việc nhà', 'Đồng âm với 火事 (hỏa hoạn - かじ), chú ý phân biệt qua ngữ cảnh!', '共働きなので、夫婦で家事を分担するようにしています。', 'ともばたらきなので、ふうふでかじをぶんたんするようにしています。', 'Vì cả hai vợ chồng cùng đi làm nên chúng tôi chia sẻ việc nhà với nhau.', 'Since both of us work, we try to divide household chores between husband and wife.'),
('N3-253', 67, 3, 498, '育児', 'KANJI', 'いくじ', 'ikuji', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Chăm sóc và nuôi dạy con nhỏ.', 'nuôi con, chăm sóc trẻ nhỏ', 'childcare, raising children', 'nuôi dạy con nhỏ', 'Ghép 育 (nuôi) + 児 (trẻ em); cụm quen: 育児休暇 (nghỉ thai sản/chăm con).', '会社が育児休暇を取りやすい環境を整えてくれました。', 'かいしゃがいくじきゅうかをとりやすいかんきょうをととのえてくれました。', 'Công ty đã tạo môi trường thuận lợi cho việc xin nghỉ chăm con.', 'The company created an environment where taking childcare leave is easy.'),
('N3-254', 67, 4, 499, '夫婦', 'KANJI', 'ふうふ', 'fuufu', '1', 'n (Danh từ)', 'NOUN', 'Hai vợ chồng (nói chung về cặp đôi đã kết hôn).', 'vợ chồng', 'husband and wife, married couple', 'vợ chồng', 'Đọc là ふうふ (nhớ 夫 trong N3 đọc ふう ở từ này).', '結婚して十年になりますが、今でも仲の良い夫婦です。', 'けっこんしてじゅうねんになりますが、いまでもなかのよいふうふです。', 'Đã kết hôn được 10 năm nhưng đến nay họ vẫn là cặp vợ chồng hòa thuận.', 'They have been married for ten years and are still a close couple.'),
('N3-255', 67, 5, 500, '親戚', 'KANJI', 'しんせき', 'shinseki', '0', 'n (Danh từ)', 'NOUN', 'Họ hàng, bà con thân thích bên nội ngoại.', 'họ hàng, bà con thân thích', 'relatives', 'họ hàng, thân thích', 'Dịp Tết Obon ở Nhật cả họ hàng hay tụ họp sum vầy.', 'お正月には遠くに住む親戚も実家に集まります。', 'おしょうがつにはとおくにすむしんせきもじっかにあつまります。', 'Dịp đầu năm mới, ngay cả họ hàng sống ở xa cũng tập trung về nhà quê.', 'For New Year''s, even relatives living far away gather at our parents'' home.'),
('N3-256', 67, 6, 501, '近所', 'KANJI', 'きんじょ', 'kinjo', '1', 'n (Danh từ)', 'NOUN', 'Khu vực lân cận quanh nhà hoặc hàng xóm láng giềng.', 'khu lân cận, hàng xóm', 'neighborhood', 'hàng xóm, gần nhà', 'Cụm quen: 近所付き合い (quan hệ hàng xóm), 近所のスーパー.', '近所のパン屋さんは焼きたての匂いがして毎朝楽しみです。', 'きんじょのパンやさんはやきたてのにおいがしてまいあさたのしみです。', 'Tiệm bánh mì gần nhà lúc nào cũng thơm mùi mới nướng, sáng nào cũng mong ghé.', 'The neighborhood bakery smells of freshly baked bread every morning, which I look forward to.'),
('N3-257', 67, 7, 502, '節約', 'KANJI', 'せつやく', 'setsuyaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tiết kiệm tiền bạc, thời gian hoặc điện nước hợp lý.', 'tiết kiệm', 'economizing, saving', 'tiết kiệm', 'Cụm hay dùng: 電気代を節約する / 無駄遣いを減らして節約する.', '一人暮らしを始めてから、自炊をして食費を節約しています。', 'ひとりぐらしをはじめてから、じすいをしてしょくひをせつやくしています。', 'Từ khi sống một mình, tôi tự nấu ăn để tiết kiệm tiền ăn.', 'Since starting to live alone, I have been cooking for myself to save on food costs.'),
('N3-258', 67, 8, 503, '贅沢', 'KANJI', 'ぜいたく', 'zeitaku', '3', 'n, vs, adj-na (Danh từ / Động từ / な)', 'NOUN,VERB,ADJECTIVE', 'Xa xỉ, sang trọng vượt mức sinh hoạt thông thường.', 'xa xỉ, sang trọng', 'luxury, extravagance', 'xa xỉ, sang chảnh', 'Cũng hay dùng nghĩa tích cực cho tự thưởng: たまには贅沢な夕食.', '普段は節約していますが、誕生日は少し贅沢なレストランへ行きます。', 'ふだんはせつやくしていますが、たんじょうびはすこしぜいたくなレストランへいきます。', 'Ngày thường thì tiết kiệm nhưng vào sinh nhật tôi sẽ đi nhà hàng sang một chút.', 'Normally I save money, but on my birthday I go to a somewhat luxurious restaurant.'),
('N3-259', 67, 9, 504, '家賃', 'KANJI', 'やちん', 'yachin', '1', 'n (Danh từ)', 'NOUN', 'Tiền thuê nhà, tiền thuê căn hộ hàng tháng.', 'tiền thuê nhà', 'rent', 'tiền thuê nhà', 'Từ thiết yếu khi đi thuê trọ ở Nhật (phân biệt với 敷金 tiền cọc).', '駅から近いアパートは便利ですが、家賃がかなり高いです。', 'えきからちかいアパートはべんりですが、やちんがかなりたかいです。', 'Căn hộ gần ga thì tiện thật nhưng tiền thuê nhà khá đắt.', 'Apartments near the station are convenient, though the rent is quite high.'),
('N3-260', 67, 10, 505, '修理', 'KANJI', 'しゅうり', 'shuuri', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Sửa chữa đồ đạc, máy móc, xe cộ bị hỏng.', 'sửa chữa', 'repair, mending', 'sửa chữa', 'Thay thế cho 直す (なおす) ở ngữ cảnh kỹ thuật, bảo hành.', 'エアコンの調子が悪いので、専門業者に修理を頼みました。', 'エアコンのちょうしがわるいので、せんもんぎょうしゃにしゅうりをたのみました。', 'Vì điều hòa trục trặc nên tôi đã gọi thợ chuyên nghiệp đến sửa.', 'Since the air conditioner wasn''t working well, I asked a specialist to repair it.'),
('N3-261', 67, 11, 506, '注文', 'KANJI', 'ちゅうもん', 'chuumon', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Gọi món ở nhà hàng hoặc đặt mua hàng hóa theo yêu cầu.', 'đặt hàng, gọi món', 'order (food, goods)', 'gọi món, đặt hàng', 'Hay thấy trong trang web bán hàng: ご注文ありがとうございます.', 'メニューが決まったら、ボタンを押して料理を注文してください。', 'メニューがきまったら、ボタンをおしてりょうりをちゅうもんしてください。', 'Khi chọn xong thực đơn, hãy bấm nút để gọi món nhé.', 'Once you have chosen from the menu, please press the button to order.'),
('N3-262', 67, 12, 507, '配達', 'KANJI', 'はいたつ', 'haitatsu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Giao hàng, chuyển phát bưu kiện hoặc đồ ăn tận nhà.', 'giao hàng, chuyển phát', 'delivery', 'giao hàng, phát thư', 'Ví dụ: 配達員 (nhân viên giao hàng), 配達指定 (chọn khung giờ giao).', 'ネットで注文した本が指定通りの時間に配達されました。', 'ネットでちゅうもんしたほんがしていどおりのじかんにはいたつされました。', 'Cuốn sách đặt mua qua mạng đã được giao tới đúng khung giờ hẹn.', 'The book I ordered online was delivered at the exact time requested.'),
('N3-263', 67, 13, 508, '包装', 'KANJI', 'ほうそう', 'housou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Gói quà, đóng gói bao bì sản phẩm cẩn thận.', 'đóng gói, gói quà', 'packing, wrapping', 'đóng gói, bao bì', 'Cụm mua sắm ở Nhật: プレゼント用に包装してもらえますか.', '贈り物なので、店員さんに綺麗な紙で包装してもらいました。', 'おくりものなので、てんいんさんにきれいなかみでほうそうしてもらいました。', 'Vì là quà tặng nên tôi đã nhờ nhân viên gói bằng giấy đẹp.', 'Since it was a gift, I had the shop clerk wrap it in pretty paper.'),
('N3-264', 67, 14, 509, '領収書', 'KANJI', 'りょうしゅうしょ', 'ryoushuusho', '0', 'n (Danh từ)', 'NOUN', 'Hóa đơn đỏ, biên lai xác nhận đã thanh toán hợp lệ.', 'hóa đơn, biên lai thu tiền', 'receipt', 'biên lai, hóa đơn thanh toán', 'Khác với レシート (phiếu in tính tiền thường); 領収書 dùng thanh toán công ty.', '会社の経費で落とすため、レジで領収書を発行してもらいました。', 'かいしゃのけいひでおとすため、レジでりょうしゅうしょをはっこうしてもらいました。', 'Để thanh toán chi phí công ty, tôi đã xin xuất hóa đơn tại quầy thu ngân.', 'To expense it through the company, I had a formal receipt issued at the register.'),
('N3-265', 67, 15, 510, '現金', 'KANJI', 'げんきん', 'genkin', '3', 'n (Danh từ)', 'NOUN', 'Tiền mặt (tiền giấy và tiền xu dùng trực tiếp khi thanh toán).', 'tiền mặt', 'cash, ready money', 'tiền mặt', 'Cụm mua sắm ở Nhật: 現金払い (trả bằng tiền mặt) vs キャッシュレス (không tiền mặt).', 'この個人商店ではクレジットカードが使えず、現金のみです。', 'このこじんしょうてんではクレジットカードがつかえず、げんきんのみです。', 'Cửa hàng nhỏ này không dùng được thẻ tín dụng mà chỉ nhận tiền mặt.', 'Credit cards cannot be used at this local shop; it is cash only.'),
('N3-266', 67, 16, 511, '預金', 'KANJI', 'よきん', 'yokin', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tiền gửi tiết kiệm trong tài khoản ngân hàng.', 'tiền gửi ngân hàng, gửi tiết kiệm', 'bank deposit, savings', 'gửi tiền ngân hàng', 'Ghép 預 (gửi nhờ) + 金 (tiền); sổ ngân hàng là 預金通帳.', '将来の生活のために、毎月少しずつ預金を増やしています。', 'しょうらいのせいかつのために、まいつきすこしずつよきんをふやしています。', 'Để lo cho cuộc sống tương lai, mỗi tháng tôi tăng thêm một chút tiền gửi tiết kiệm.', 'For future living expenses, I add a little to my bank savings every month.'),
('N3-267', 67, 17, 512, '保管', 'KANJI', 'ほかん', 'hokan', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Bảo quản, cất giữ đồ đạc hay hồ sơ ở nơi an toàn.', 'bảo quản, cất giữ', 'custody, storage, safekeeping', 'bảo quản, cất giữ', 'Hay ghi trên hộp đồ/tài liệu: 大切に保管してください.', 'パスポートなどの大切な書類は鍵のかかる引き出しに保管します。', 'パスポートなどのたいせつなしょるいはかぎのかかるひきだしにほかんします。', 'Giấy tờ quan trọng như hộ chiếu được cất giữ trong ngăn kéo có khóa.', 'Important documents such as passports are kept in a locked drawer.'),
('N3-268', 67, 18, 513, '整理', 'KANJI', 'せいり', 'seiri', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Sắp xếp gọn gàng, phân loại đồ đạc hay thông tin cho ngăn nắp.', 'sắp xếp gọn, chỉnh đốn', 'sorting, organization, tidying', 'sắp xếp, chỉnh lý', 'Cụm quen: 整理整頓 (sắp xếp gọn gàng sạch sẽ - khẩu hiệu công xưởng Nhật).', '年末の大掃除で不要な服を整理してリサイクルに出しました。', 'ねんまつのおおそうじでふようなふくをせいりしてリサイクルにだしました。', 'Trong đợt tổng vệ sinh cuối năm, tôi đã phân loại quần áo cũ mang đi tái chế.', 'During year-end cleaning, I sorted out unneeded clothes and put them out for recycling.'),
('N3-269', 67, 19, 514, '汚れ', 'KANJI', 'よごれ', 'yogore', '0', 'n (Danh từ)', 'NOUN', 'Vết bẩn bám trên quần áo, sàn nhà hoặc bề mặt đồ dùng.', 'vết bẩn, chất bẩn', 'dirt, stain', 'vết bẩn', 'Từ động từ 汚れる (よごれる - bị bẩn); ghép 洗剤 để giặt sạch.', 'この洗剤は襟のしつこい汚れも綺麗に落としてくれます。', 'このせんざいはえりのしつこいよごれもきれいにおとしてくれます。', 'Loại bột giặt này tẩy sạch cả vết bẩn cứng đầu ở cổ áo.', 'This detergent neatly removes even stubborn stains on collars.'),
('N3-270', 67, 20, 515, '洗濯機', 'KANJI', 'せんたくき', 'sentakuki', '4', 'n (Danh từ)', 'NOUN', 'Máy giặt gia đình.', 'máy giặt', 'washing machine', 'máy giặt', 'Đọc là せんたくき (cũng có người đọc せんたっき trong khẩu ngữ).', '洗濯機が回っている間に部屋の掃除を済ませました。', 'せんたくきがまわっているあいだにへやのそうじをすませました。', 'Trong lúc máy giặt đang chạy, tôi đã dọn xong phòng.', 'While the washing machine was running, I finished cleaning the room.'),
('N3-271', 67, 21, 516, '暖房', 'KANJI', 'だんぼう', 'danbou', '0', 'n (Danh từ)', 'NOUN', 'Hệ thống/máy sưởi ấm phòng vào mùa đông.', 'máy sưởi, điều hòa chiều nóng', 'heating', 'hệ thống sưởi ấm', 'Trái nghĩa là 冷房 (làm lạnh / điều hòa mát).', '外は雪が降っていて寒いので、部屋の暖房をつけました。', 'そとはゆきがふっていてさむいので、へやのだんぼうをつけました。', 'Ngoài trời tuyết rơi lạnh buốt nên tôi đã bật sưởi trong phòng.', 'It is cold and snowing outside, so I turned on the room heater.'),
('N3-272', 67, 22, 517, '食器', 'KANJI', 'しょっき', 'shokki', '0', 'n (Danh từ)', 'NOUN', 'Bát đĩa, chén đũa dùng trong bữa ăn.', 'bát đĩa, đồ dùng ăn uống', 'tableware, dishes', 'bát đĩa, chén dĩa', 'Đồ gia dụng: 食器棚 (tủ chén bát), 食洗機 (máy rửa bát).', 'お気に入りの和風の食器を少しずつ集めるのが趣味です。', 'おきにいりのわふうのしょっきをすこしずつあつめるのがしゅみです。', 'Sở thích của tôi là sưu tầm dần bộ bát đĩa phong cách Nhật yêu thích.', 'Collecting my favorite Japanese-style tableware little by little is my hobby.'),
('N3-273', 67, 23, 518, '栄養', 'KANJI', 'えいよう', 'eiyou', '0', 'n (Danh từ)', 'NOUN', 'Chất dinh dưỡng cần thiết cho cơ thể từ thức ăn.', 'dinh dưỡng', 'nutrition, nourishment', 'dinh dưỡng', 'Cụm quen thuộc: 栄養のバランス (cân bằng dinh dưỡng).', '毎日コンビニ弁当ばかり食べていると栄養が偏ります。', 'まいにちコンビニべんとうばかりたべているとえいようがかたよります。', 'Ngày nào cũng chỉ ăn cơm hộp cửa hàng tiện lợi thì sẽ bị lệch dinh dưỡng.', 'If you eat only convenience store bento every day, your nutrition becomes unbalanced.'),
('N3-274', 67, 24, 519, '材料', 'KANJI', 'ざいりょう', 'zairyou', '3', 'n (Danh từ)', 'NOUN', 'Nguyên liệu nấu ăn hoặc vật liệu chế tạo sản phẩm.', 'nguyên liệu, vật liệu', 'ingredients, material', 'nguyên liệu, vật liệu', 'Nấu ăn cũng dùng 材料 cho "nguyên liệu món ăn".', 'スーパーで今夜のカレーを作る材料を全部買ってきました。', 'スーパーでこんやのカレーをつくるざいりょうをぜんぶかってきました。', 'Tôi đã mua đủ hết nguyên liệu ở siêu thị về nấu cà ri tối nay.', 'I bought all the ingredients at the supermarket to make curry tonight.'),
('N3-275', 67, 25, 520, '味付け', 'KANJI', 'あじつけ', 'ajitsuke', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Cách nêm nếm gia vị tạo vị cho món ăn.', 'nêm nếm, cách tẩm ướp vị', 'seasoning, flavoring', 'nêm nếm gia vị', 'Ghép 味 (vị) + 付け (gắn vào); 薄い味付け = nêm nhạt vừa.', '母の作る煮物は甘辛い味付けでとても美味しいです。', 'ははのつくるにものはあまからいあじつけでとてもおいしいです。', 'Món kho mẹ nấu có vị nêm đậm đà mặn ngọt rất ngon.', 'My mother''s simmered dishes have a sweet-and-salty seasoning and are delicious.'),
('N3-276', 68, 1, 521, '健康', 'KANJI', 'けんこう', 'kenkou', '0', 'n, adj-na (Danh từ / Tính từ な)', 'NOUN,ADJECTIVE', 'Tình trạng sức khỏe thể chất và tinh thần tốt.', 'sức khỏe, khỏe mạnh', 'health, healthy', 'sức khỏe, khỏe mạnh', 'Cụm hay gặp: 健康診断 (khám sức khỏe định kỳ).', '健康を維持するために毎朝三十分ほどジョギングをしています。', 'けんこうをいじするためにまいあささんじゅっぷんほどジョギングをしています。', 'Để duy trì sức khỏe, mỗi sáng tôi chạy bộ khoảng 30 phút.', 'To maintain my health, I jog for about thirty minutes every morning.'),
('N3-277', 68, 2, 522, '体力', 'KANJI', 'たいりょく', 'tairyoku', '1', 'n (Danh từ)', 'NOUN', 'Thể lực, sức bền và sự dẻo dai của cơ thể.', 'thể lực, sức bền', 'physical strength, stamina', 'thể lực', 'Hay gặp: 体力をつける (tăng cường thể lực), 体力が落ちる.', '最近運動不足で体力が落ちてきたと感じています。', 'さいきんうんどうぶそくでたいりょくがおちてきたとかんじています。', 'Gần đây tôi thấy thiếu vận động nên thể lực đang đi xuống.', 'Lately I feel my physical stamina has dropped due to lack of exercise.'),
('N3-278', 68, 3, 523, '診察', 'KANJI', 'しんさつ', 'shinsatsu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Bác sĩ khám và chẩn đoán tình trạng bệnh cho bệnh nhân.', 'khám bệnh (bác sĩ khám)', 'medical examination', 'khám bệnh, chẩn đoán', 'Phiếu khám bệnh gọi là 診察券 (しんさつけん).', '病院の受付で保険証と診察券を出して待ちました。', 'びょういんのうけつけでほけんしょうとしんさつけんをだしてまちました。', 'Tại quầy tiếp đón bệnh viện, tôi đưa thẻ bảo hiểm và phiếu khám rồi chờ.', 'I handed in my insurance card and patient card at hospital reception and waited.'),
('N3-279', 68, 4, 524, '治療', 'KANJI', 'ちりょう', 'chiryou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Điều trị, chữa trị bệnh tật hoặc chấn thương.', 'điều trị, chữa trị', 'medical treatment, therapy', 'điều trị', 'Rộng nghĩa hơn 治す; ví dụ 虫歯の治療 (điều trị sâu răng).', '虫歯が痛むので、今週歯医者へ行って治療を受けます。', 'むしばがいたむので、こんしゅうはいしゃへいってちりょうをうけます。', 'Vì răng sâu bị đau nên tuần này tôi sẽ đi nha khoa điều trị.', 'Since my cavity hurts, I will go to the dentist for treatment this week.'),
('N3-280', 68, 5, 525, '症状', 'KANJI', 'しょうじょう', 'shoujou', '3', 'n (Danh từ)', 'NOUN', 'Triệu chứng biểu hiện của bệnh (sốt, ho, đau đầu, phát ban).', 'triệu chứng', 'symptoms, condition', 'triệu chứng', 'Bác sĩ thường hỏi: どんな症状がありますか.', '薬を飲んでから数日で咳の症状がすっかり良くなりました。', 'くすりをのんでからすうじつでせきのしょうじょうがすっかりよくなりました。', 'Sau vài ngày uống thuốc, triệu chứng ho đã đỡ hẳn.', 'Within a few days after taking the medicine, my cough symptoms got completely better.'),
('N3-281', 68, 6, 526, '回復', 'KANJI', 'かいふく', 'kaifuku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Bình phục sức khỏe, khôi phục thể lực hoặc hệ thống.', 'hồi phục, bình phục', 'recovery, restoration', 'hồi phục, phục hồi', 'Cũng dùng cho thời tiết và kinh tế: 天気が回復する / 景気が回復する.', '入院していた祖母も順調に回復して来週退院できます。', 'にゅういんしていたそぼもじゅんちょうにかいふくしてらいしゅうたいいんできます。', 'Bà ngoại tôi nằm viện cũng hồi phục suôn sẻ và tuần sau có thể xuất viện.', 'My hospitalized grandmother recovered smoothly and can be discharged next week.'),
('N3-282', 68, 7, 527, '睡眠', 'KANJI', 'すいみん', 'suimin', '0', 'n (Danh từ)', 'NOUN', 'Giấc ngủ (dạng danh từ Hán Nhật trang trọng hơn 寝ること).', 'giấc ngủ, sự ngủ', 'sleep', 'giấc ngủ', 'Từ ghép rất hay gặp: 睡眠不足 (thiếu ngủ), 睡眠時間.', '睡眠不足が続くと昼間の集中力が落ちてしまいます。', 'すいみんぶそくがつづくとひるまのしゅうちゅうりょくがおちてしまいます。', 'Nếu thiếu ngủ kéo dài thì khả năng tập trung ban ngày sẽ giảm sút.', 'If lack of sleep continues, your daytime concentration drops.'),
('N3-283', 68, 8, 528, '予防', 'KANJI', 'よぼう', 'yobou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Phòng ngừa, ngăn chặn bệnh tật hay tai họa trước khi xảy ra.', 'phòng ngừa, dự phòng', 'prevention, precaution', 'phòng ngừa', 'Tiêm phòng vắc xin gọi là 予防接種 (よぼうせっしゅ).', '風邪の予防のために、外から帰ったらうがいと手洗いをします。', 'かぜのよぼうのために、そとからかえったらうがいとてあらいをします。', 'Để phòng ngừa cảm cúm, khi từ ngoài về tôi súc miệng và rửa tay.', 'To prevent colds, I gargle and wash my hands when coming back from outside.'),
('N3-284', 68, 9, 529, 'ストレス', 'KANA', 'ストレス', 'sutoresu', '2', 'n (Danh từ)', 'NOUN', 'Căng thẳng thần kinh, áp lực tâm lý kéo dài.', 'căng thẳng (stress)', 'stress', 'căng thẳng (stress)', 'Cụm hay dùng: ストレスが溜まる (tích tụ stress), ストレスを発散する.', '休日は好きな音楽を聴いたり散歩したりしてストレスを発散します。', 'きゅうじつはすきなおんがくをきいたりさんぽしたりしてストレスをはっさんします。', 'Ngày nghỉ tôi nghe nhạc yêu thích và đi dạo để giải tỏa căng thẳng.', 'On holidays I relieve stress by listening to music I like and going for walks.'),
('N3-285', 68, 10, 530, '胃', 'KANJI', 'い', 'i', '0', 'n (Danh từ)', 'NOUN', 'Dạ dày trong cơ thể (chỉ 1 chữ Kanji nhưng xuất hiện nhiều ở N3).', 'dạ dày, bao tử', 'stomach', 'dạ dày', 'Cụm quen: 胃が痛い (đau dạ dày), 胃薬 (thuốc đau dạ dày).', '仕事のプレッシャーのせいか、最近少し胃の調子が悪いです。', 'しごとのプレッシャーのせいか、さいきんすこしいのちょうしがわるいです。', 'Chắc tại áp lực công việc nên dạo này dạ dày tôi hơi khó chịu.', 'Perhaps due to work pressure, my stomach hasn''t been feeling well lately.'),
('N3-286', 68, 11, 531, '呼吸', 'KANJI', 'こきゅう', 'kokyuu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hô hấp, hít thở không khí (hoặc nhịp điệu phối hợp ăn ý).', 'hô hấp, hít thở', 'breathing, respiration', 'hít thở, hô hấp', 'Ghép từ 呼 (thở ra) + 吸 (hít vào).', '山の上で大きく深呼吸をしたら、とても爽やかな気分になりました。', 'やまのうえでおおきくしんこきゅうをしたら、とてもさわやかなきぶんになりました。', 'Hít thở thật sâu trên đỉnh núi khiến tinh thần sảng khoái hẳn lên.', 'Taking a big deep breath atop the mountain made me feel very refreshed.'),
('N3-287', 68, 12, 532, '気候', 'KANJI', 'きこう', 'kikou', '0', 'n (Danh từ)', 'NOUN', 'Khí hậu chung theo mùa và vùng miền (dài hạn hơn 天気).', 'khí hậu', 'climate', 'khí hậu', 'Trong khi 天気 là thời tiết từng ngày, 気候 nói về đặc trưng cả vùng/năm.', 'この地方は一年中温暖な気候でとても過ごしやすいです。', 'このちほうはいちねんじゅうおんだんなきこうでとてもすごしやすいです。', 'Vùng này khí hậu ôn hòa quanh năm nên rất dễ chịu.', 'This region has a mild climate all year round and is very pleasant to live in.'),
('N3-288', 68, 13, 533, '台風', 'KANJI', 'たいふう', 'taifuu', '3', 'n (Danh từ)', 'NOUN', 'Cơn bão lớn nhiệt đới kèm gió mạnh và mưa to.', 'cơn bão', 'typhoon', 'cơn bão', 'Thời tiết Nhật hay có bão tháng 8–10: 台風が近づく / 上陸する.', '強い台風が近づいているので、早めの備えが必要です。', 'つよいたいふうがちかづいているので、はやめのそなえがひつようです。', 'Cơn bão mạnh đang tiến gần nên cần chuẩn bị phòng tránh từ sớm.', 'A strong typhoon is approaching, so early preparation is necessary.'),
('N3-289', 68, 14, 534, '地震', 'KANJI', 'じしん', 'jishin', '0', 'n (Danh từ)', 'NOUN', 'Trận động đất do rung chấn vỏ Trái Đất.', 'động đất', 'earthquake', 'động đất', 'Đồng âm với 自信 (tự tin - じしん), phân biệt bằng chữ Hán và văn cảnh!', '日本は地震が多い国なので、防災グッズを用意しています。', 'にほんはじしんがおおいくになので、ぼうさいグッズをよういしています。', 'Nhật Bản là nước hay có động đất nên tôi có chuẩn bị túi đồ phòng thiên tai.', 'Because Japan experiences many earthquakes, I keep emergency supplies prepared.'),
('N3-290', 68, 15, 535, '雷', 'KANJI', 'かみなり', 'kaminari', '3', 'n (Danh từ)', 'NOUN', 'Sấm sét, tiếng sấm chớp khi có cơn giông.', 'sấm sét, thiên lôi', 'thunder, lightning', 'sấm sét', 'Động từ đi kèm: 雷が鳴る (sấm nổ) / 雷が落ちる (sét đánh).', '急に空が暗くなって遠くで雷が鳴り始めました。', 'きゅうにそらがくらくなってとおくでかみなりがなりはじめました。', 'Bầu trời đột nhiên tối sầm lại và đằng xa bắt đầu vang tiếng sấm.', 'The sky suddenly darkened and thunder began to rumble in the distance.'),
('N3-291', 68, 16, 536, '湿度', 'KANJI', 'しつど', 'shitsudo', '1', 'n (Danh từ)', 'NOUN', 'Độ ẩm không khí trong phòng hoặc ngoài trời.', 'độ ẩm', 'humidity', 'độ ẩm', 'Mùa mưa Nhật Bản 梅雨 (つゆ) độ ẩm rất cao.', '日本の夏は気温だけでなく湿度も高いので蒸し暑く感じます。', 'にほんのなつはきおんだけでなくしつどもたかいのでむしあつくかんじます。', 'Mùa hè ở Nhật không chỉ nhiệt độ cao mà độ ẩm cũng cao nên cảm thấy oi bức.', 'Japanese summers have high humidity as well as high temperatures, making them feel muggy.'),
('N3-292', 68, 17, 537, '気温', 'KANJI', 'きおん', 'kion', '0', 'n (Danh từ)', 'NOUN', 'Nhiệt độ không khí đo được bằng độ C.', 'nhiệt độ (không khí)', 'air temperature', 'nhiệt độ không khí', 'Phân biệt với 体温 (nhiệt độ cơ thể / thân nhiệt).', '朝晩と昼間の気温差が大きいので体調に気をつけてください。', 'あさばんとひるまのきおんさがおおきいのでたいちょうにきをつけてください。', 'Chênh lệch nhiệt độ sáng tối và ban ngày khá lớn nên hãy giữ gìn sức khỏe.', 'Because the temperature difference between morning/evening and daytime is large, watch your health.'),
('N3-293', 68, 18, 538, '晴天', 'KANJI', 'せいてん', 'seiten', '0', 'n (Danh từ)', 'NOUN', 'Trời nắng đẹp trong xanh không mây (trang trọng hơn 晴れ).', 'trời nắng đẹp, quang đãng', 'fine weather, clear sky', 'trời quang mây tạnh', 'Hay dùng trong bản tin thời tiết hoặc tường thuật sự kiện ngoài trời.', '当日は雲一つない晴天に恵まれ、運動会は無事に終わりました。', 'とうじつはくもひとつないせいてんにめぐまれ、うんどうかいはぶじにおわりました。', 'Hôm đó được ưu ái trời quang không gợn mây nên hội thao kết thúc tốt đẹp.', 'On that day we were blessed with a cloudless clear sky, and the sports day went smoothly.'),
('N3-294', 68, 19, 539, '太陽', 'KANJI', 'たいよう', 'taiyou', '1', 'n (Danh từ)', 'NOUN', 'Mặt trời - thiên thể chiếu sáng và sưởi ấm Trái Đất.', 'mặt trời', 'the sun', 'mặt trời', 'Khác với 日 (nhật/ngày) và お日様 (cách gọi thân mật).', '分厚い雲の隙間から太陽の光が差し込んできました。', 'ぶあついくものすきまからたいようのひかりがさしこんできました。', 'Ánh sáng mặt trời đã chiếu rọi xuyên qua khe hở của tầng mây dày.', 'Sunlight broke through the gaps in the thick clouds.'),
('N3-295', 68, 20, 540, '風景', 'KANJI', 'ふうけい', 'fuukei', '1', 'n (Danh từ)', 'NOUN', 'Phong cảnh tự nhiên hoặc khung cảnh sinh hoạt đáng nhớ.', 'phong cảnh, quang cảnh', 'scenery, landscape, scene', 'phong cảnh, khung cảnh', 'Tương đồng với 景色 (N4) nhưng hay chỉ cảnh rộng lớn hoặc tranh vẽ.', '窓から見える美しい山の風景を写真に撮りました。', 'まどからみえるうつくしいやまのふうけいをしゃしんにとりました。', 'Tôi đã chụp ảnh phong cảnh núi non tuyệt đẹp nhìn qua khung cửa sổ.', 'I took a photo of the beautiful mountain scenery visible from the window.'),
('N3-296', 68, 21, 541, '植物', 'KANJI', 'しょくぶつ', 'shokubutsu', '2', 'n (Danh từ)', 'NOUN', 'Thực vật nói chung (cây cỏ, hoa lá).', 'thực vật, cây cối', 'plant, vegetation', 'thực vật', 'Cặp tự nhiên N3: 動物 (động vật) vs 植物 (thực vật).', 'この植物園では世界の珍しい花や木を見ることができます。', 'このしょくぶつえんではせかいのめずらしいはなやきをみることができます。', 'Ở vườn thực vật này bạn có thể ngắm các loài hoa và cây hiếm trên thế giới.', 'At this botanical garden you can see rare flowers and trees from around the world.'),
('N3-297', 68, 22, 542, '森林', 'KANJI', 'しんりん', 'shinrin', '0', 'n (Danh từ)', 'NOUN', 'Rừng cây lớn, hệ sinh thái rừng rậm.', 'rừng rậm, lâm nghiệp', 'forest, woods', 'rừng cây', 'Cụm hay gặp: 森林浴 (tắm rừng - đi dạo hít thở không khí rừng cây).', '都市の近くにも豊かな森林が残っていて市民の憩いの場です。', 'としのちかくにもゆたかなしんりんがのこっていてしみんのいこいのばです。', 'Ngay gần đô thị vẫn còn những cánh rừng trù phú làm nơi thư giãn cho người dân.', 'Even near the city, rich forests remain as a place for citizens to relax.'),
('N3-298', 68, 23, 543, '海岸', 'KANJI', 'かいがん', 'kaigan', '0', 'n (Danh từ)', 'NOUN', 'Bờ biển nơi sóng biển vỗ vào bãi cát hoặc vách đá.', 'bờ biển', 'coast, seashore, beach', 'bờ biển', 'Khác với ビーチ (bãi tắm) ở sắc thái tổng quát hơn (dọc duyên hải).', '夕暮れ時に海岸沿いを歩くと、とてもロマンチックです。', 'ゆうぐれどきにかいがんぞいをあるくと、とてもロマンチックです。', 'Đi dạo dọc bờ biển lúc hoàng hôn cảm giác thật lãng mạn.', 'Walking along the coast at dusk feels very romantic.'),
('N3-299', 68, 24, 544, '災害', 'KANJI', 'さいがい', 'saigai', '0', 'n (Danh từ)', 'NOUN', 'Thiên tai hoặc thảm họa gây thiệt hại nặng về người và tài sản.', 'thiên tai, thảm họa', 'disaster, calamity', 'thiên tai, thảm họa', 'Ghép 災 (tai họa) + 害 (thiệt hại): 自然災害 (thiên tai tự nhiên).', '自然災害に備えて避難場所を事前に確認しておきましょう。', 'しぜんさいがいにそなえてひなんばしょをじぜんにかくにんしておきましょう。', 'Hãy kiểm tra sẵn nơi lánh nạn từ trước để đề phòng thiên tai tự nhiên.', 'Let us check evacuation shelters in advance to prepare for natural disasters.'),
('N3-300', 68, 25, 545, '命', 'KANJI', 'いのち', 'inochi', '1', 'n (Danh từ)', 'NOUN', 'Sinh mạng, mạng sống quý giá của con người và sinh vật.', 'sinh mạng, tính mạng', 'life', 'tính mạng, sinh mệnh', 'Đọc âm Kun là いのち; trong từ ghép đọc めい (như 生命 / 命じる).', '救急隊員の素早い対応のおかげで多くの命が救われました。', 'きゅうきゅうたいいんのすばやいたいおうのおかげでおおくのいのちがすくわれました。', 'Nhờ phản ứng nhanh nhạy của đội cấp cứu mà nhiều sinh mạng đã được cứu sống.', 'Thanks to the paramedics'' swift response, many lives were saved.'),
('N3-301', 69, 1, 546, '到着', 'KANJI', 'とうちゃく', 'touchaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tới nơi, cập bến (máy bay, tàu hỏa, bưu phẩm, đoàn khách).', 'đến nơi, hạ cánh, cập bến', 'arrival', 'đến nơi, tới bến', 'Trái nghĩa là 出発 (xuất phát); dùng rất nhiều ở sân bay/ga tàu.', '飛行機は予定より十分早く空港に到着しました。', 'ひこうきはよていよりじゅっぷんはやくくうこうにとうちゃくしました。', 'Máy bay đã hạ cánh tới sân bay sớm hơn dự kiến 10 phút.', 'The airplane arrived at the airport ten minutes earlier than scheduled.'),
('N3-302', 69, 2, 547, '出発時刻', 'KANJI', 'しゅっぱつじこく', 'shuppatsujikoku', '5', 'n (Danh từ)', 'NOUN', 'Giờ khởi hành chính thức của chuyến tàu, xe buýt hoặc máy bay.', 'giờ khởi hành', 'departure time', 'giờ khởi hành', 'Dùng kết hợp 到着時刻 (giờ đến); tránh trùng đơn lẻ 空港 đã có ở N4.', '新幹線の出発時刻まであと五分しかありません。', 'しんかんせんのしゅっぱつじこくまであとごふんしかありません。', 'Chỉ còn 5 phút nữa là tới giờ khởi hành của tàu Shinkansen.', 'There are only five minutes left until the Shinkansen departure time.'),
('N3-303', 69, 3, 548, '渋滞', 'KANJI', 'じゅうたい', 'juutai', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Tắc đường, kẹt xe kéo dài trên đường phố hoặc cao tốc.', 'tắc đường, kẹt xe', 'traffic jam, congestion', 'kẹt xe, ùn tắc giao thông', 'Cụm hay gặp trong bản tin giao thông: 渋滞に巻き込まれる (dính kẹt xe).', '連休の最終日なので、高速道路は朝から大渋滞しています。', 'れんきゅうのさいしゅうびなので、こうそくどうろはあさからだいじゅうたいしています。', 'Vì là ngày cuối kỳ nghỉ dài nên đường cao tốc kẹt cứng từ sáng.', 'Because it is the final day of the long holiday, the expressway has had heavy traffic jams since morning.'),
('N3-304', 69, 4, 549, '通行止め', 'KANJI', 'つうこうどめ', 'tsuukoudome', '0', 'n (Danh từ)', 'NOUN', 'Cấm lưu thông, đóng đường tạm thời do thi công hoặc tai nạn.', 'cấm đường, phong tỏa giao thông', 'road closed, no thoroughfare', 'cấm đường, chặn lưu thông', 'Biển báo giao thông hay gặp ở Nhật (工事中・通行止め).', '土砂崩れの恐れがあるため、この山道は現在通行止めです。', 'どしゃくずれのおそれがあるため、このやまみちはげんざいつうこうどめです。', 'Vì có nguy cơ sạt lở đất nên con đường núi này hiện đang cấm lưu thông.', 'Due to the risk of landslides, this mountain road is currently closed to traffic.'),
('N3-305', 69, 5, 550, '指定席', 'KANJI', 'していせき', 'shiteiseki', '2', 'n (Danh từ)', 'NOUN', 'Ghế đặt chỗ trước theo số toa và số ghế trên tàu.', 'ghế đặt trước (có số ghế)', 'reserved seat', 'ghế đặt chỗ trước', 'Đối lập với 自由席 (じゆうせき - ghế tự do ai lên trước ngồi trước).', '帰省シーズンで混みそうなので、新幹線の指定席を予約しました。', 'きせいシーズンでこみそうなので、しんかんせんのしていせきをよやくしました。', 'Vì mùa về quê có vẻ đông nên tôi đã đặt trước vé ghế chỉ định tàu Shinkansen.', 'Since it looked like it would be crowded during homecoming season, I reserved a Shinkansen seat.'),
('N3-306', 69, 6, 551, '改札口', 'KANJI', 'かいさつぐち', 'kaisatsuguchi', '3', 'n (Danh từ)', 'NOUN', 'Cổng soát vé vào/ra sân ga tàu điện ở Nhật Bản.', 'cổng soát vé (nhà ga)', 'ticket gate', 'cổng soát vé nhà ga', 'Điểm hẹn quen thuộc của người Nhật: 駅の中央改札口で待ち合わせ.', '渋谷駅のハチ公改札口の前で友達と待ち合わせます。', 'しぶやえきのはちこうかいさつぐちのまえでともだちとまちあわせます。', 'Tôi hẹn gặp bạn ở trước cửa soát vé Hachiko ga Shibuya.', 'I will meet up with my friend in front of the Hachiko ticket gate at Shibuya Station.'),
('N3-307', 69, 7, 552, '遅延', 'KANJI', 'ちえん', 'chien', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Bị chậm trễ lịch trình (tàu điện, chuyến bay, hồ sơ).', 'trễ chuyến, trì hoãn', 'delay', 'chậm trễ, trễ giờ', 'Ở ga Nhật có thể xin 遅延証明書 (giấy xác nhận tàu trễ) để nộp công ty/trường.', '人身事故の影響で山手線に二十分ほどの遅延が出ています。', 'じんしんじこのえいきょうでやまのてせんににじゅっぷんほどのちえんがでています。', 'Do ảnh hưởng sự cố giao thông, tuyến Yamanote đang bị chậm khoảng 20 phút.', 'Due to an incident on the tracks, the Yamanote Line is delayed by about twenty minutes.'),
('N3-308', 69, 8, 553, '乗り過ごす', 'KANJI', 'のりすごす', 'norisugosu', '4', 'v5s (Động từ nhóm 1)', 'VERB', 'Ngồi quá bến, ngủ quên hoặc mải xem điện thoại nên đi lố ga.', 'đi quá bến, lỡ ga', 'to ride past (one''s stop)', 'đi lố trạm/ga', 'Cấu trúc động từ ghép V + 過ごす (quá mức): 寝過ごす (ngủ quên quá giờ).', '本を読むのに夢中になって、降りる駅を乗り過ごしてしまいました。', 'ほんをよむのにむちゅうになって、おりるえきをのりすごしてしまいました。', 'Vì mải đọc sách quá nên tôi đã đi lố mất ga cần xuống.', 'I got so absorbed in reading a book that I rode past my stop.'),
('N3-309', 69, 9, 554, '道順', 'KANJI', 'みちじゅん', 'michijun', '0', 'n (Danh từ)', 'NOUN', 'Lộ trình đường đi cụ thể qua từng ngã rẽ từ điểm xuất phát.', 'chỉ dẫn đường đi, lộ trình', 'route, itinerary, directions', 'lộ trình, đường đi', 'Thường kèm động từ 説明する hoặc 調べる.', '初めて行く場所だったので、駅からの道順をスマホで確認しました。', 'はじめていくばしょだったので、えきからのみちじゅんをスマホでかくにんしました。', 'Vì là nơi lần đầu tới nên tôi xem trước chỉ đường từ nhà ga trên điện thoại.', 'Since it was my first time going there, I checked the route from the station on my phone.'),
('N3-310', 69, 10, 555, '迷子', 'KANJI', 'まいご', 'maigo', '1', 'n (Danh từ)', 'NOUN', 'Trẻ bị đi lạc hoặc người bị lạc đường trong khu vực rộng.', 'bị lạc đường, trẻ lạc', 'lost child, missing person', 'đi lạc, lạc đường', 'Cụm quen: 迷子になる (bị đi lạc); ở siêu thị hay có thông báo tìm trẻ lạc.', 'デパートの人混みの中で子どもが迷子になって慌てました。', 'デパートのひとごみのなかでこどもがまいごになってあわてました。', 'Giữa đám đông trong trung tâm thương mại, đứa trẻ bị lạc khiến tôi hốt hoảng.', 'In the department store crowd, my child got lost and I panicked.'),
('N3-311', 69, 11, 556, '観光客', 'KANJI', 'かんこうきゃく', 'kankoukyaku', '3', 'n (Danh từ)', 'NOUN', 'Khách du lịch đến tham quan danh lam thắng cảnh.', 'khách du lịch', 'tourist, sightseer', 'khách du lịch', 'Ghép 観光 (tham quan du lịch) + 客 (khách).', '桜の季節になると京都には世界中から観光客が訪れます。', 'さくらのきせつになるときょうとにはせかいじゅうからかんこうきゃくがおとずれます。', 'Tới mùa hoa anh đào, du khách từ khắp thế giới lại ghé thăm Kyoto.', 'When cherry blossom season arrives, tourists from all over the world visit Kyoto.'),
('N3-312', 69, 12, 557, '宿泊', 'KANJI', 'しゅくはく', 'shukuhaku', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Lưu trú qua đêm tại khách sạn, nhà trọ hoặc nhà người quen.', 'lưu trú, nghỉ qua đêm', 'lodging, accommodation', 'lưu trú qua đêm', 'Đặt phòng ghi là 宿泊予約; chi phí là 宿泊費.', '出張中は会社の近くのビジネスホテルに宿泊します。', 'しゅっちょうちゅうはかいしゃのちかくのビジネスホテルにしゅくはくします。', 'Trong thời gian công tác tôi sẽ nghỉ lại ở khách sạn doanh nhân gần công ty.', 'During the business trip, I will stay at a business hotel near the company.'),
('N3-313', 69, 13, 558, '名所', 'KANJI', 'めいしょ', 'meisho', '1', 'n (Danh từ)', 'NOUN', 'Danh lam thắng cảnh, địa điểm tham quan nổi tiếng.', 'danh lam thắng cảnh, điểm nổi tiếng', 'famous place, landmark', 'thắng cảnh nổi tiếng', 'Đọc là めいしょ (âm ngắn, không phải めいしょう!).', 'ガイドブックを見ながら東京の名所を一通り回りました。', 'ガイドブックをみながらとうきょうのめいしょをひととおりまわりました。', 'Vừa xem sách hướng dẫn, tôi vừa đi qua một lượt các thắng cảnh nổi tiếng ở Tokyo.', 'Looking through a guidebook, I toured Tokyo''s famous landmarks.'),
('N3-314', 69, 14, 559, '風景写真', 'KANJI', 'ふうけいしゃしん', 'fuukeishashin', '5', 'n (Danh từ)', 'NOUN', 'Ảnh chụp phong cảnh thiên nhiên hoặc thành phố.', 'ảnh phong cảnh', 'landscape photograph', 'ảnh phong cảnh', 'Chú ý viết liền ghép chữ Hán quen thuộc ở N4–N3.', '旅の思い出として綺麗な風景写真をたくさん撮りました。', 'たびのおもいでとしてきれいなふうけいしゃしんをたくさんとりました。', 'Để làm kỷ niệm chuyến đi, tôi đã chụp rất nhiều ảnh phong cảnh đẹp.', 'I took many beautiful landscape photos as memories of the trip.'),
('N3-315', 69, 15, 560, '手続き', 'KANJI', 'てつづき', 'tetsuzuki', '2', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Thủ tục hành chính (nhập cảnh, ngân hàng, đăng ký cư trú, check-in).', 'thủ tục', 'procedure, formalities', 'thủ tục (hành chính, check-in)', 'Từ cực kỳ thiết thực ở Nhật: 搭乗手続き (làm thủ tục lên máy bay).', '引っ越したら十四日以内に市役所で住所変更の手続きをします。', 'ひっこしたらじゅうよっかいないにしやくしょでじゅうしょへんこうのてつづきをします。', 'Sau khi chuyển nhà, trong vòng 14 ngày phải làm thủ tục đổi địa chỉ ở tòa thị chính.', 'After moving, complete the address change procedure at city hall within 14 days.'),
('N3-316', 69, 16, 561, 'パスポート', 'KANA', 'パスポート', 'pasupooto', '3', 'n (Danh từ)', 'NOUN', 'Hộ chiếu dùng khi xuất nhập cảnh quốc tế.', 'hộ chiếu', 'passport', 'hộ chiếu', 'Chữ Hán tương đương là 旅券 (りょけん), khẩu ngữ hay dùng パスポート.', '海外旅行へ行く前にパスポートの有効期限を確認してください。', 'かいがいりょこうへいくまえにパスポートのゆうこうきげんをかくにんしてください。', 'Trước khi đi du lịch nước ngoài, hãy kiểm tra ngày hết hạn hộ chiếu.', 'Please check your passport''s expiration date before traveling abroad.'),
('N3-317', 69, 17, 562, '規則', 'KANJI', 'きそく', 'kisoku', '2', 'n (Danh từ)', 'NOUN', 'Nội quy, quy tắc sinh hoạt của trường học, công ty hay ký túc xá.', 'quy tắc, nội quy', 'rule, regulation', 'quy tắc, nội quy', 'Cụm hay gặp: 規則正しい生活 (sinh hoạt điều độ đúng giờ giấc).', '寮の規則を守らないと他の人に迷惑がかかります。', 'りょうのきそくをまもらないとほかのひとにめいわくがかかります。', 'Nếu không tuân thủ nội quy ký túc xá thì sẽ gây phiền toái cho người khác.', 'If you don''t follow dormitory rules, it causes trouble for others.'),
('N3-318', 69, 18, 563, '禁止', 'KANJI', 'きんし', 'kinshi', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Nghiêm cấm tuyệt đối theo quy định (cấm hút thuốc, cấm vào, cấm chụp ảnh).', 'cấm, nghiêm cấm', 'prohibition, ban', 'nghiêm cấm', 'Biển báo khắp Nhật Bản: 駐車禁止 (Cấm đỗ xe), 立入禁止 (Cấm vào).', 'この公園内ではゴミのポイ捨てや花火が禁止されています。', 'このこうえんないではゴミのポイすてやはなびがきんしされています。', 'Trong công viên này nghiêm cấm vứt rác bừa bãi và đốt pháo hoa.', 'Littering and fireworks are prohibited inside this park.'),
('N3-319', 69, 19, 564, '違反', 'KANJI', 'いはん', 'ihan', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Vi phạm luật lệ giao thông hoặc điều khoản hợp đồng.', 'vi phạm', 'violation, infringement', 'vi phạm', 'Đi với trợ từ に: 交通ルールに違反する (vi phạm luật giao thông).', '駐輪場以外の場所に自転車を止めると駐車違反になります。', 'ちゅうりんじょういがいのばしょにじてんしゃをとめるとちゅうしゃいはんになります。', 'Đỗ xe đạp ngoài khu vực quy định sẽ bị tính là vi phạm đỗ xe.', 'Parking a bicycle outside designated bicycle lots constitutes a parking violation.'),
('N3-320', 69, 20, 565, '注意書き', 'KANJI', 'ちゅういがき', 'chuuigaki', '0', 'n (Danh từ)', 'NOUN', 'Bảng ghi chú dặn dò cảnh báo quy tắc sử dụng.', 'lời lưu ý, hướng dẫn cảnh báo', 'warning notice, cautionary note', 'lưu ý hướng dẫn', 'Rất phổ biến trên vé, máy móc và hướng dẫn sử dụng tiếng Nhật.', '利用する前にチケットの裏面の注意書きを読んでください。', 'りようするまえにチケットのりめんのちゅういがきをよんでください。', 'Trước khi sử dụng, vui lòng đọc lưu ý ở mặt sau của vé.', 'Please read the cautionary notes on the back of the ticket before use.'),
('N3-321', 69, 21, 566, '故障', 'KANJI', 'こしょう', 'koshou', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Hỏng hóc, trục trặc kỹ thuật (máy móc, thang máy, xe cộ).', 'hỏng hóc, trục trặc', 'breakdown, malfunction', 'hỏng hóc (máy móc)', 'Chỉ dùng cho máy móc/thiết bị, KHÔNG dùng cho đồ gốm vỡ (dùng 壊れる).', 'エレベーターが故障中のため、階段をご利用ください。', 'エレベーターがこしょうちゅうのため、かいだんをごりようください。', 'Vì thang máy đang bị hỏng nên xin quý khách vui lòng đi cầu thang bộ.', 'Since the elevator is out of order, please use the stairs.'),
('N3-322', 69, 22, 567, '衝突', 'KANJI', 'しょうとつ', 'shoutotsu', '0', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Va chạm giao thông hoặc xung đột bất đồng quan điểm.', 'va chạm, xung đột', 'collision, crash, clash', 'va chạm, xung đột', 'Dùng được cả nghĩa đen (tai nạn xe) lẫn nghĩa bóng (xung đột ý kiến).', '見通しの悪い交差点で自転車同士が衝突する事故がありました。', 'みとおしのわるいこうさてんでじてんしゃどうしがしょうとつするじこがありました。', 'Đã xảy ra vụ tai nạn hai xe đạp va chạm nhau tại ngã tư khuất tầm nhìn.', 'There was an accident where two bicycles collided at an intersection with poor visibility.'),
('N3-323', 69, 23, 568, '避難', 'KANJI', 'ひなん', 'hinan', '1', 'n, vs (Danh từ / Động từ suru)', 'NOUN,VERB', 'Di tản, sơ tán tới nơi an toàn khi có động đất, hỏa hoạn, lũ lụt.', 'sơ tán, lánh nạn', 'evacuation, taking shelter', 'sơ tán, lánh nạn', 'Nơi tránh trú là 避難所 (ひなんじょ); diễn tập là 避難訓練.', '地震の揺れが収まったら、落ち着いて指定の場所へ避難してください。', 'じしんのゆれがおさまったら、おちついてしていのばしょへひなんしてください。', 'Khi rung chấn động đất ngớt đi, hãy bình tĩnh sơ tán tới địa điểm chỉ định.', 'Once the earthquake shaking subsides, evacuate calmly to the designated location.'),
('N3-324', 69, 24, 569, '免許証', 'KANJI', 'めんきょしょう', 'menkyoshou', '3', 'n (Danh từ)', 'NOUN', 'Bằng lái xe hoặc giấy phép hành nghề hợp pháp.', 'giấy phép, bằng lái xe', 'license card, certificate', 'bằng lái, giấy phép', 'Thường gặp nhất là 運転免許証 (bằng lái xe).', 'レンタカーを借りる時は必ず運転免許証を持参してください。', 'レンタカーをかりるときはかならずうんてんめんきょしょうをじさんください。', 'Khi thuê xe ô tô tự lái nhất định phải mang theo bằng lái xe.', 'When renting a car, be sure to bring your driver''s license.'),
('N3-325', 69, 25, 570, 'お土産話', 'KANJI', 'おみやげばなし', 'omiyagebanashi', '5', 'n (Danh từ)', 'NOUN', 'Câu chuyện thú vị kể lại cho người ở nhà sau chuyến đi xa.', 'chuyện kể sau chuyến đi', 'travel stories to share back home', 'chuyện kể làm quà', 'Nét giao tiếp rất duyên của Nhật (thay vì お土産 đã học ở N5).', '旅行から戻ったら、写真を見せながらお土産話を聞かせてくださいね。', 'りょこうからもどったら、しゃしんをみせながらおみやげばなしをきかせてくださいね。', 'Khi đi du lịch về nhớ vừa cho xem ảnh vừa kể chuyện chuyến đi cho mình nghe nhé.', 'When you get back from your trip, show me photos and tell me all your travel stories.'),
('N3-326', 70, 1, 571, '具体的', 'KANJI', 'ぐたいてき', 'gutaiteki', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Cụ thể, rõ ràng từng chi tiết chứ không chung chung mơ hồ.', 'cụ thể', 'concrete, specific', 'cụ thể, rõ ràng', 'Hậu tố 的 biến danh từ thành tính từ な; trái nghĩa 抽象的 (trừu tượng).', 'もっと具体的な例を挙げて説明したほうが相手に伝わります。', 'もっとぐたいてきなれいをあげてせつめいしたほうがあいてにつたわります。', 'Đưa ra ví dụ cụ thể hơn để giải thích thì người nghe sẽ dễ hiểu hơn.', 'Giving more concrete examples when explaining helps get your point across.'),
('N3-327', 70, 2, 572, '一般的', 'KANJI', 'いっぱんてき', 'ippanteki', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Phổ biến, thông thường, đúng với đa số mọi người.', 'phổ biến, nói chung', 'general, common, typical', 'phổ biến, thông thường', 'Thường dùng làm phó từ 一般的に (nói chung thì...).', '日本では玄関で靴を脱いでスリッパに履き替えるのが一般的です。', 'にほんではげんかんでくつをぬいでスリッパにはきかえるのがいっぱんてきです。', 'Ở Nhật việc cởi giày ở cửa chính rồi thay dép đi trong nhà là chuyện phổ biến.', 'In Japan, it is common practice to take off shoes at the entrance and switch to slippers.'),
('N3-328', 70, 3, 573, '理想的', 'KANJI', 'りそうてき', 'risouteki', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Hoàn hảo đúng như mong ước, đạt chuẩn lý tưởng.', 'lý tưởng, hoàn hảo', 'ideal', 'lý tưởng', 'Tính từ hóa của 理想.', '静かで通勤にも便利な理想的な部屋が見つかりました。', 'しずかでつうきんにもべんりなりそうてきなへやがみつかりました。', 'Tôi đã tìm thấy căn phòng lý tưởng vừa yên tĩnh vừa tiện đi làm.', 'I found an ideal apartment that is both quiet and convenient for commuting.'),
('N3-329', 70, 4, 574, '現実的', 'KANJI', 'げんじつてき', 'genjitsuteki', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Thực tế, khả thi, bám sát điều kiện hiện tại chứ không viển vông.', 'thực tế, khả thi', 'realistic, practical', 'thực tế, khả thi', 'Thường đối lập với 理想的 trong các bài nghị luận N3.', '予算と時間を考えると、その計画はあまり現実的ではありません。', 'よさんとじかんをかんがえると、そのけいかくはあまりげんじつてきではありません。', 'Xét về ngân sách và thời gian thì kế hoạch đó không mấy khả thi thực tế.', 'Considering the budget and time, that plan is not very realistic.'),
('N3-330', 70, 5, 575, '正式', 'KANJI', 'せいしき', 'seishiki', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Chính thức, đúng quy trình và nghi thức chuẩn.', 'chính thức, trang trọng', 'formal, official', 'chính thức', 'Cụm hay gặp: 正式な書類 / 正式に発表される.', '来月の人事異動については来週正式に発表されます。', 'らいげつのじんじいどうについてはらいしゅうせいしきにはっぴょうされます。', 'Việc điều chuyển nhân sự tháng tới sẽ được thông báo chính thức vào tuần sau.', 'Next month''s personnel transfers will be officially announced next week.'),
('N3-331', 70, 6, 576, '正確', 'KANJI', 'せいかく', 'seikaku', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Chính xác tuyệt đối không sai sót (số liệu, giờ giấc, phát âm).', 'chính xác', 'accurate, exact, precise', 'chính xác', 'Đồng âm với 性格 (tính cách), rất hay bẫy trong phần nghe hiểu N3.', '時計の電池を換えたばかりなので、今は時間が正確です。', 'とけいのでんちをかえたばかりなので、いまはじかんがせいかくです。', 'Vì mới thay pin đồng hồ xong nên giờ hiển thị rất chính xác.', 'Since I just changed the watch battery, the time is accurate now.'),
('N3-332', 70, 7, 577, '確実', 'KANJI', 'かくじつ', 'kakujitsu', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Chắc chắn, đáng tin cậy, bảo đảm xảy ra hoặc thành công.', 'chắc chắn, đảm bảo', 'certain, reliable, sure', 'chắc chắn, bảo đảm', 'Phó từ hóa 確実に thường đi với động từ đạt được hoặc tăng lên.', 'メモを取っておけば、大事な予定を確実に覚えられます。', 'メモをとっておけば、だいじなよていをかくじつにおぼえられます。', 'Nếu ghi chú lại thì có thể nhớ chắc chắn các lịch hẹn quan trọng.', 'If you take notes, you can reliably remember important plans.'),
('N3-333', 70, 8, 578, '明確', 'KANJI', 'めいかく', 'meikaku', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Rõ ràng, rành mạch không mập mờ (mục tiêu, lý do, tiêu chí).', 'rõ ràng, minh bạch', 'clear, distinct, explicit', 'rõ ràng, rành mạch', 'Gần nghĩa với はっきり nhưng mang tính trang trọng, văn viết.', 'この仕事を引き受けた明確な理由を説明してください。', 'このしごとをひきうけためいかくなりゆうをせつめいしてください。', 'Xin hãy giải thích lý do rõ ràng vì sao bạn nhận công việc này.', 'Please explain your clear reason for taking on this job.'),
('N3-334', 70, 9, 579, '重大', 'KANJI', 'じゅうだい', 'juudai', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Trọng đại, nghiêm trọng có sức ảnh hưởng lớn (lỗi lầm, quyết định).', 'trọng đại, nghiêm trọng', 'serious, important, grave', 'nghiêm trọng, trọng đại', 'Nặng sắc thái hơn 大事 / 重要 khi nói về sự cố, sai lầm hay quyết định lớn.', '情報の漏洩は会社にとって極めて重大な問題です。', 'じょうほうのろうえいはかいしゃにとってきわめてじゅうだいなもんだいです。', 'Rò rỉ thông tin là vấn đề cực kỳ nghiêm trọng đối với công ty.', 'Information leakage is an extremely serious issue for a company.'),
('N3-335', 70, 10, 580, '貴重', 'KANJI', 'きちょう', 'kichou', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Quý giá, hiếm có giá trị lớn (thời gian, kinh nghiệm, tài liệu).', 'quý giá, quý báu', 'precious, valuable', 'quý giá', 'Cụm lịch sự hay nói: 貴重なご意見ありがとうございます.', '海外で働いた一年間は人生で最も貴重な経験になりました。', 'かいがいではたらいたいちねんかんはじんせいでもっともきちょうなけいけんになりました。', 'Một năm làm việc ở nước ngoài đã trở thành trải nghiệm quý giá nhất đời tôi.', 'Working abroad for a year became the most valuable experience of my life.'),
('N3-336', 70, 11, 581, '十分', 'KANJI', 'じゅうぶん', 'juubun', '3', 'adj-na, adv (Tính từ な / Phó từ)', 'ADJECTIVE,ADVERB', 'Đầy đủ, thỏa đáng, quá đủ mức cần thiết.', 'đầy đủ, kỹ càng', 'enough, sufficient, plenty', 'đầy đủ, dư dả', 'Vừa làm tính từ (十分な準備), vừa làm phó từ (十分に休む).', '明日の発表の準備はもう十分できているので安心してください。', 'あしたのはっぴょうのじゅんびはもうじゅうぶんできているのであんしんしてください。', 'Sự chuẩn bị cho bài thuyết trình ngày mai đã đủ đầy rồi nên cứ yên tâm nhé.', 'The preparation for tomorrow''s presentation is already sufficient, so rest assured.'),
('N3-337', 70, 12, 582, '適当', 'KANJI', 'てきとう', 'tekitou', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Phù hợp/thích hợp với hoàn cảnh; ngoài ra trong khẩu ngữ có nghĩa là "qua loa, đại khái".', 'thích hợp / qua loa (khẩu ngữ)', 'suitable, appropriate / careless', 'phù hợp / (khẩu ngữ) qua loa', 'CẨN THẬN 2 nghĩa: văn bản là "thích hợp", nhưng 適当にやる là "làm qua loa đại khái"!', '自分のレベルに適当な問題集を選んで勉強しましょう。', 'じぶんのレベルにてきとうなもんだいしゅうをえらんでべんきょうしましょう。', 'Hãy chọn bộ đề thi phù hợp với trình độ của mình để ôn luyện.', 'Let''s choose a workbook appropriate for your level and study.'),
('N3-338', 70, 13, 583, '意外', 'KANJI', 'いがい', 'igai', '0', 'adj-na, adv (Tính từ な / Phó từ)', 'ADJECTIVE,ADVERB', 'Bất ngờ, ngoài dự đoán ban đầu.', 'bất ngờ, ngoài dự đoán', 'unexpected, surprising', 'bất ngờ, ngoài dự kiến', 'Dùng rất tự nhiên: 意外な結果 (kết quả bất ngờ) / 意外と (tưởng không thế mà...).', '見た目は怖そうですが、話してみると意外と優しい人でした。', 'みためはこわそうですが、はなしてみるといがいとやさしいひとでした。', 'Nhìn bề ngoài có vẻ đáng sợ nhưng nói chuyện thử mới thấy anh ấy hiền bất ngờ.', 'He looks intimidating, but when you talk to him he is surprisingly kind.'),
('N3-339', 70, 14, 584, '平気', 'KANJI', 'へいき', 'heiki', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Bình thản, không hề hấn gì hoặc chẳng bận tâm lo lắng.', 'bình tĩnh, không sao cả', 'cool, calm, unconcerned, alright', 'bình thản, không hề gì', 'Thường dùng trong khẩu ngữ: このくらいの寒さなら平気です.', '少し辛い料理でも私はまったく平気で食べられます。', 'すこしからいりょうりでもわたしはまったくへいきでたべられます。', 'Món hơi cay một chút tôi vẫn ăn ngon lành chẳng hề hấn gì.', 'Even somewhat spicy dishes, I can eat completely fine without problem.'),
('N3-340', 70, 15, 585, '退屈', 'KANJI', 'たいくつ', 'taikutsu', '0', 'adj-na, n, vs (Tính từ な / Danh từ / suru)', 'ADJECTIVE,NOUN,VERB', 'Chán ngắt, buồn tẻ vì không có việc gì làm hoặc nội dung nhạt nhẽo.', 'nhàm chán, buồn tẻ', 'tedious, boring, boredom', 'nhàm chán, tẻ nhạt', 'Khác với つまらない (dở/không thú vị), 退屈 nhấn mạnh cảm giác buồn chán chờ đợi.', '長い待ち時間も本を持っていれば退屈しません。', 'ながいまちじかんもほんをもっていればたいくつしません。', 'Khoảng thời gian chờ đợi dài nếu mang theo sách cũng không thấy chán.', 'Even a long wait won''t feel boring if you bring a book along.'),
('N3-341', 70, 16, 586, '豪華', 'KANJI', 'ごうか', 'gouka', '1', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Tráng lệ, lộng lẫy, thịnh soạn (khách sạn, bữa tiệc, quà tặng).', 'lộng lẫy, xa hoa, thịnh soạn', 'luxurious, gorgeous, splendid', 'sang trọng, thịnh soạn', 'Ví dụ hay gặp: 豪華な食事 (bữa ăn thịnh soạn), 豪華なホテル.', 'お祝いの席なので、テーブルに豪華な料理が並びました。', 'おいわいのせきなので、テーブルにごうかなりょうりがならびました。', 'Vì là tiệc chúc mừng nên trên bàn bày biện nhiều món ăn thịnh soạn.', 'Since it was a celebratory occasion, sumptuous dishes were lined up on the table.'),
('N3-342', 70, 17, 587, '新鮮', 'KANJI', 'しんせん', 'shinsen', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Tươi ngon (thực phẩm) hoặc mới mẻ đầy cảm hứng (ý tưởng, trải nghiệm).', 'tươi mới, tươi ngon', 'fresh', 'tươi ngon, mới mẻ', 'Dùng được cả cho hải sản/rau củ lẫn cảm giác 新鮮な気持ち.', '漁港の近くの食堂では毎日新鮮な魚が食べられます。', 'ぎょこうのちかくのしょくどうではまいにちしんせんなさかながたべられます。', 'Ở quán ăn gần cảng cá, mỗi ngày đều có thể ăn cá tươi rói.', 'At the diner near the fishing port, you can eat fresh fish every day.'),
('N3-343', 70, 18, 588, '鋭い', 'KANJI', 'するどい', 'surudoi', '3', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Sắc bén (lưỡi dao) hoặc sắc sảo, tinh nhạy (ánh mắt, nhận xét).', 'sắc bén, sắc sảo', 'sharp, keen, pointed', 'sắc bén, tinh nhạy', 'Trái nghĩa là 鈍い (cùn / chậm chạp); cụm quen: 鋭い指摘 (nhận xét sắc sảo).', '記者は核心を突く鋭い質問を次々と投げかけました。', 'きしゃはかくしんをつくするどいしつもんをつぎつぎとなげかけました。', 'Phóng viên liên tiếp đặt ra những câu hỏi sắc sảo đi thẳng vào trọng tâm.', 'The reporter fired one sharp question after another hitting the core issue.'),
('N3-344', 70, 19, 589, '激しい', 'KANJI', 'はげしい', 'hageshii', '3', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Dữ dội, mãnh liệt, gay gắt (mưa gió, cạnh tranh, cảm xúc).', 'dữ dội, gay gắt, mãnh liệt', 'violent, intense, fierce', 'dữ dội, mãnh liệt', 'Cụm hay gặp: 激しい雨 (mưa như trút), 激しい競争 (cạnh tranh khốc liệt).', '昨夜は激しい雷雨のせいで夜中に何度も目が覚めました。', 'さくやははげしいらいうのせいでよなかになんどもめがさめました。', 'Đêm qua vì cơn mưa dông dữ dội nên nửa đêm tôi tỉnh giấc mấy lần.', 'Last night, due to a fierce thunderstorm, I woke up several times in the middle of the night.'),
('N3-345', 70, 20, 590, '怪しい', 'KANJI', 'あやしい', 'ayashii', '3', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Đáng ngờ, khả nghi (hành vi, trang web) hoặc mây đen sắp mưa.', 'khả nghi, đáng ngờ', 'suspicious, dubious', 'khả nghi, đáng ngờ', 'Ví dụ quen: 怪しいメール (email đáng ngờ/lừa đảo), 天気が怪しい.', '知らない人からの怪しいURLは絶対に開かないでください。', 'しらないひとからのあやしいユーアールエルはぜったいにひらかないでください。', 'Tuyệt đối đừng mở đường link đáng ngờ gửi từ người lạ.', 'Never open suspicious URLs sent by someone you do not know.'),
('N3-346', 70, 21, 591, '恐ろしい', 'KANJI', 'おそろしい', 'osoroshii', '4', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Đáng sợ, kinh hoàng (cấp độ mạnh và trang trọng hơn 怖い).', 'đáng sợ, kinh khủng', 'terrible, dreadful, frightening', 'đáng sợ, kinh hoàng', 'Cũng dùng nhấn mạnh mức độ: 恐ろしい速さ (tốc độ kinh hồn).', '自然の力の恐ろしさをニュースの映像で改めて感じました。', 'しぜんのちからのおそろしさをニュースのえいぞうであらためてかんじました。', 'Qua hình ảnh thời sự, tôi một lần nữa cảm nhận sự đáng sợ của sức mạnh thiên nhiên.', 'Through the news footage, I felt anew the terrifying power of nature.'),
('N3-347', 70, 22, 592, '図々しい', 'KANJI', 'ずうずうしい', 'zuuzuushii', '5', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Trơ trẽn, mặt dày, không biết ngại ngùng phiền hà người khác.', 'mặt dày, trơ trẽn, không biết ngại', 'impudent, shameless, brazen', 'mặt dày, quá đáng', 'Từ vựng diễn tả tính cách rất hay gặp trong giao tiếp/đọc hiểu N3.', '人の家に勝手に入り込んで冷蔵庫を開けるなんて図々しいですね。', 'ひとのいえにかってにはいりこんでれいぞうこをあけるなんてずうずうしいですね。', 'Tự tiện vào nhà người khác mở tủ lạnh thật quá đáng quá đi.', 'Barging into someone''s house uninvited and opening their fridge is really shameless.'),
('N3-348', 70, 23, 593, '大人しい', 'KANJI', 'おとなしい', 'otonashii', '4', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Hiền lành, ít nói, ngoan ngoãn (cả người lẫn vật nuôi).', 'hiền lành, ít nói, ngoan', 'obedient, quiet, gentle', 'hiền lành, điềm đạm', 'Cách đọc đặc biệt (熟字訓), không đọc だいじんしい!', '隣の家の犬はとても大人しくて、見知らぬ人にも吠えません。', 'となりのいえのいぬはとてもおとなしくて、みしらぬひとにもほえません。', 'Chú chó nhà bên cạnh rất hiền lành, gặp người lạ cũng không sủa.', 'The dog next door is very gentle and does not even bark at strangers.'),
('N3-349', 70, 24, 594, '親しい', 'KANJI', 'したしい', 'shitashii', '3', 'adj-i (Tính từ đuôi い)', 'ADJECTIVE', 'Thân thiết, gắn bó gần gũi (bạn bè, quan hệ).', 'thân thiết, gần gũi', 'intimate, close (friends)', 'thân thiết, thân cận', 'Tránh nhầm chữ 親 trong 親切 (しんせつ - N4) với 親しい (したしい - N3).', '高校時代からの親しい友人と久しぶりに食事をしました。', 'こうこうじだいからのしたしいゆうじんとひさしぶりにしょくじをしました。', 'Tôi đã đi ăn sau bao ngày xa cách cùng người bạn thân từ thời cấp 3.', 'I had a meal for the first time in a while with a close friend from high school.'),
('N3-350', 70, 25, 595, '清潔', 'KANJI', 'せいけつ', 'seiketsu', '0', 'adj-na (Tính từ đuôi な)', 'ADJECTIVE', 'Sạch sẽ, hợp vệ sinh (quần áo, phòng bếp, ngoại hình chỉnh tề).', 'sạch sẽ, vệ sinh', 'clean, hygienic, neat', 'sạch sẽ, hợp vệ sinh', 'Nhấn mạnh tính hợp vệ sinh/ngăn nắp hơn 綺麗 (chỉ đẹp/sạch nói chung).', '飲食店では調理場を常に清潔に保つことが求められます。', 'いんしょくてんではちょうりばをつねにせいけつにたもつことがもとめられます。', 'Ở quán ăn luôn đòi hỏi phải giữ khu bếp sạch sẽ hợp vệ sinh.', 'Restaurants are required to keep their kitchens clean and hygienic at all times.'),
('N3-351', 71, 1, 596, 'かなり', 'KANA', 'かなり', 'kanari', '1', 'adv (Phó từ)', 'ADVERB', 'Khá là, tương đối nhiều/tốt (mức độ cao hơn 少し nhưng chưa đến 非常に).', 'khá là, tương đối', 'considerably, fairly, quite', 'khá là, tương đối', 'Hay đứng trước tính từ/động từ: かなり難しい / かなり進んだ.', '駅前の新しいモールは休日になるとかなり混み合います。', 'えきまえのあたらしいモールはきゅうじつになるとかなりこみあいます。', 'Trung tâm thương mại mới trước ga cứ đến ngày nghỉ là đông khá nhiều.', 'The new mall in front of the station gets fairly crowded on holidays.'),
('N3-352', 71, 2, 597, 'ずいぶん', 'KANA', 'ずいぶん', 'zuibun', '1', 'adv (Phó từ)', 'ADVERB', 'Khá nhiều, đáng kể (kèm sắc thái bất ngờ của người nói vì vượt kỳ vọng).', 'khá là, thật là (ngạc nhiên)', 'very, remarkably, extremely', 'khá nhiều, bất ngờ thật đấy', 'Hay dùng khi khen thay đổi qua thời gian: ずいぶん上手になりましたね.', '半年見ないうちに、お子さんはずいぶん大きくなりましたね。', 'はんとしみないうちに、おこさんはずいぶんおおきくなりましたね。', 'Mới nửa năm không gặp mà bé nhà anh/chị lớn lên nhiều thật đấy nhé.', 'In the half year I haven''t seen you, your child has grown remarkably big.'),
('N3-353', 71, 3, 598, '案外', 'KANJI', 'あんがい', 'angai', '0', 'adv, adj-na (Phó từ / Tính từ な)', 'ADVERB,ADJECTIVE', 'Không ngờ tới, khác hẳn tưởng tượng ban đầu (thường theo hướng dễ/nhẹ hơn).', 'không ngờ, hóa ra lại', 'unexpectedly, surprisingly', 'không ngờ là, hóa ra lại', 'Tương đồng với 意外と nhưng mang sắc thái "tính ra cũng dễ/ổn hơn tưởng tượng".', '難しそうに見えたパズルも、やってみたら案外簡単でした。', 'むずかしそうにみえたパズルも、やってみたらあんがいかんたんでした。', 'Trò xếp hình trông có vẻ khó thế mà làm thử xong hóa ra lại đơn giản bất ngờ.', 'The puzzle looked hard, yet once I tried it, it was surprisingly easy.'),
('N3-354', 71, 4, 599, 'せっかく', 'KANJI', 'せっかく', 'sekkaku', '0', 'adv (Phó từ)', 'ADVERB', 'Khó khăn lắm mới có dịp / đã mất công làm (nếu bỏ lỡ thì rất uổng).', 'cất công, hiếm có dịp', 'with much trouble, especially (chance)', 'hiếm khi / đã mất công', 'Rất hay đi với のに hoặc から trong câu điều kiện N3.', 'せっかく京都まで来たのだから、清水寺にも寄って帰りましょう。', 'せっかくきょうとまできたのだから、きよみずでらにもよってかえりましょう。', 'Khó khăn lắm mới tới được tận Kyoto nên hãy ghé chùa Kiyomizu rồi hãy về.', 'Since we came all the way to Kyoto, let''s stop by Kiyomizu-dera before heading home.'),
('N3-355', 71, 5, 600, 'わざわざ', 'KANA', 'わざわざ', 'wazawaza', '1', 'adv (Phó từ)', 'ADVERB', 'Cất công, không quản ngại đường xa hay bận rộn làm riêng cho việc gì.', 'cất công, đích thân lặn lội', 'expressly, specially, going out of one''s way', 'cất công, lặn lội', 'Dùng cảm ơn khách: わざわざお越しいただきありがとうございます.', 'お忙しいところ、わざわざお見舞いに来てくださり恐縮です。', 'おいそがしいところ、わざわざおみまいにきてくださりきょうしゅくです。', 'Giữa lúc bận rộn thế này mà anh chị đã cất công tới thăm ốm, tôi thật áy náy quá.', 'I truly appreciate you taking the trouble to visit me despite your busy schedule.'),
('N3-356', 71, 6, 601, 'わざと', 'KANA', 'わざと', 'wazato', '1', 'adv (Phó từ)', 'ADVERB', 'Cố tình, cố ý làm dù biết là sai hoặc gây chú ý.', 'cố tình, cố ý', 'on purpose, intentionally', 'cố tình, cố ý', 'CẨN THẬN phân biệt: わざわざ (cất công - tốt) vs わざと (cố ý - thường mang sắc thái xấu/trêu chọc).', '弟はわざと大きい音を立てて私の邪魔をしようとしました。', 'おとうとはわざとおおきいおとをたててわたしのじゃまをしようとしました。', 'Em trai tôi cố tình gây tiếng ồn lớn để phá đám tôi.', 'My younger brother intentionally made loud noises to disturb me.'),
('N3-357', 71, 7, 602, 'うっかり', 'KANA', 'うっかり', 'ukkari', '3', 'adv (Phó từ)', 'ADVERB', 'Lơ đãng, lỡ quên, sơ suất ngoài ý muốn.', 'vô ý, lơ đãng, lỡ', 'carelessly, thoughtlessly, by mistake', 'lơ đễnh, vô tình lỡ', 'Hay đi với quên/nhầm: うっかり忘れる / うっかり口を滑らせる.', '友達の秘密をうっかり他の人の前で話してしまい、焦りました。', 'ともだちのひみつをうっかりほかのひとのまえではなしてしまい、あせりました。', 'Tôi lỡ miệng kể mất bí mật của bạn trước mặt người khác làm hoảng quá.', 'I accidentally let my friend''s secret slip in front of others and panicked.'),
('N3-358', 71, 8, 603, 'いつの間にか', 'KANJI', 'いつのまにか', 'itsunomanika', '0', 'adv, exp (Phó từ / Thành ngữ)', 'ADVERB,IDIOM', 'Từ lúc nào không hay, chẳng biết tự bao giờ sự việc đã diễn ra rồi.', 'tự bao giờ chẳng hay', 'before one knows it, unnoticed', 'lúc nào không hay', 'Nhấn mạnh sự thay đổi âm thầm qua thời gian không để ý thấy.', '夢中で作業していたら、いつの間にか外が暗くなっていました。', 'むちゅうでさぎょうしていたら、いつのまにかそとがくらくなっていました。', 'Vì mải mê làm việc nên ngoài trời tối sầm lúc nào không hay.', 'While absorbed in work, it grew dark outside before I even noticed.'),
('N3-359', 71, 9, 604, 'いきなり', 'KANA', 'いきなり', 'ikinari', '0', 'adv (Phó từ)', 'ADVERB', 'Đột ngột bất thình lình không báo trước (mạnh và bất ngờ hơn 急に).', 'đột ngột, bất thình lình', 'abruptly, suddenly, out of the blue', 'bất ngờ đột ngột', 'Ví dụ: いきなり電話がかかってきた (đột nhiên chuông gọi tới).', '挨拶もせずにいきなり部屋に入ってくるのは失礼ですよ。', 'あいさつもせずにいきなりへやにはいってくるのはしつれいですよ。', 'Không thèm chào mà đùng đùng đi thẳng vào phòng là thất lễ đấy nhé.', 'Entering a room abruptly without even a greeting is rude.'),
('N3-360', 71, 10, 605, 'たちまち', 'KANA', 'たちまち', 'tachimachi', '0', 'adv (Phó từ)', 'ADVERB', 'Trong chớp mắt, thoáng cái đã lan rộng hoặc thay đổi toàn bộ.', 'trong chốc lát, thoáng cái', 'in an instant, in no time', 'thoáng cái, lập tức', 'Rất hay gặp trong bài đọc miêu tả tin đồn, dịch bệnh hoặc sản phẩm hot.', 'その動画は公開されるや否や、たちまち世界中で話題になりました。', 'そのどうがはこうかいされるやいなや、たちまちせかいじゅうでわだいになりました。', 'Video đó vừa công khai xong thoáng cái đã thành chủ đề khắp thế giới.', 'No sooner was that video published than it became a topic worldwide in no time.'),
('N3-361', 71, 11, 606, 'ますます', 'KANA', 'ますます', 'masumasu', '2', 'adv (Phó từ)', 'ADVERB', 'Càng ngày càng... (nhấn mạnh mức độ tiếp tục gia tăng thêm).', 'càng ngày càng', 'increasingly, more and more', 'ngày càng, càng thêm', 'Thường kết hợp với câu xu hướng 〜ていく hoặc 〜一方だ.', '台風が近づくにつれて、風雨がますます強くなってきました。', 'たいふうがちかづくにつれて、ふううがますますつよくなってきました。', 'Càng lúc bão đến gần, gió mưa càng lúc càng mạnh dữ dội hơn.', 'As the typhoon approaches, the wind and rain have become increasingly intense.'),
('N3-362', 71, 12, 607, 'だいぶ', 'KANA', 'だいぶ', 'daibu', '0', 'adv (Phó từ)', 'ADVERB', 'Khá nhiều, đỡ hẳn, thay đổi rõ so với trước đó.', 'khá nhiều, đỡ hẳn', 'considerably, greatly, fairly', 'khá nhiều, đỡ hơn hẳn', 'Hay dùng khi nói về bệnh đỡ hơn hoặc tiếng Nhật tiến bộ: だいぶ良くなりました.', '薬を飲んで一晩寝たら、今朝は熱も下がってだいぶ楽になりました。', 'くすりをのんでひとばんねたら、けさはねつもさがってだいぶらくになりました。', 'Uống thuốc ngủ một đêm xong sáng nay hạ sốt hẳn, người nhẹ nhõm hơn nhiều.', 'After taking medicine and sleeping overnight, my fever dropped and I feel much better this morning.'),
('N3-363', 71, 13, 608, '結局', 'KANJI', 'けっきょく', 'kekkyoku', '0', 'adv, n (Phó từ / Danh từ)', 'ADVERB,NOUN', 'Rốt cuộc, kết cục sau nhiều bàn bạc hay do dự vẫn chốt lại là...', 'rốt cuộc, kết cục là', 'after all, in the end', 'rốt cuộc, cuối cùng thì', 'Nhấn mạnh kết luận thực tế dù quá trình có dài: 悩んだが結局買わなかった.', '迷った末に、結局一番シンプルなデザインの靴を買いました。', 'まよったすえに、けっきょくいちばんシンプルなデザインのくつをかいました。', 'Sau hồi đắn đo, rốt cuộc tôi đã mua đôi giày thiết kế đơn giản nhất.', 'After hesitating, I ended up buying the shoes with the simplest design.'),
('N3-364', 71, 14, 609, 'つまり', 'KANA', 'つまり', 'tsumari', '1', 'conj, adv (Liên từ / Phó từ)', 'OTHER,ADVERB', 'Tức là, nói tóm lại là (diễn đạt lại một cách súc tích dễ hiểu hơn).', 'tức là, nói tóm lại', 'in other words, in short', 'tức là, tóm lại là', 'Liên từ trọng tâm dạng bài đọc hiểu N3: đằng sau つまり là ý tóm tắt của tác giả!', '来月は祝日が多い。つまり、休みがたくさんあるということです。', 'らいげつはしゅくじつがおおい。つまり、やすみがたくさんあるということです。', 'Tháng sau nhiều ngày lễ. Tức là sẽ có rất nhiều ngày nghỉ.', 'Next month has many holidays. In other words, we will have lots of days off.'),
('N3-365', 71, 15, 610, 'なぜなら', 'KANA', 'なぜなら', 'nazenara', '1', 'conj (Liên từ)', 'OTHER', 'Bởi vì, nguyên nhân là do... (đầu câu giải thích nguyên nhân câu trước).', 'bởi vì, sở dĩ là do', 'because, the reason is', 'bởi vì', 'Cặp chuẩn văn viết: 〜だ。なぜなら〜からだ。', 'この計画に反対します。なぜなら費用がかかりすぎるからです。', 'このけいかくにはんたいします。なぜならひようがかかりすぎるからです。', 'Tôi phản đối kế hoạch này. Bởi vì chi phí tốn kém quá mức.', 'I oppose this plan. Because the costs are far too high.'),
('N3-366', 71, 16, 611, 'たとえば', 'KANA', 'たとえば', 'tatoeba', '2', 'adv, conj (Phó từ / Liên từ)', 'ADVERB,OTHER', 'Ví dụ như, chẳng hạn như... (mở đầu câu đưa ví dụ minh họa).', 'ví dụ như, chẳng hạn', 'for example, for instance', 'ví dụ như', 'Thường đi cùng mẫu câu giải thích ở N3: たとえば〜など.', '健康のために、たとえば毎日一駅歩くだけでも効果があります。', 'けんこうのために、たとえばまいにちひとえきあるくだけでもこうかがあります。', 'Vì sức khỏe, ví dụ như mỗi ngày chỉ cần đi bộ thêm một ga thôi cũng có tác dụng.', 'For your health, for example, just walking one station''s distance every day is effective.'),
('N3-367', 71, 17, 612, 'それに', 'KANA', 'それに', 'soreni', '0', 'conj (Liên từ)', 'OTHER', 'Hơn nữa, ngoài ra còn... (bổ sung thêm ý cùng chiều).', 'hơn nữa, thêm vào đó', 'moreover, besides', 'hơn nữa, thêm nữa', 'Gần nghĩa với さらに / そのうえ.', 'この店はお値段が手頃だし、それに店員さんも親切です。', 'このみせはおねだんがてごろだし、それにてんいんさんもしんせつです。', 'Quán này giá cả phải chăng, hơn nữa nhân viên lại rất nhiệt tình.', 'This shop has reasonable prices, and besides, the staff are kind.'),
('N3-368', 71, 18, 613, 'そのうえ', 'KANA', 'そのうえ', 'sonoue', '0', 'conj (Liên từ)', 'OTHER', 'Hơn thế nữa, không những vậy mà còn (văn viết/trang trọng hơn それに).', 'hơn thế nữa, vả lại', 'in addition, furthermore', 'hơn thế nữa', 'Dùng cho cả mặt tốt lẫn chồng chất khó khăn.', '台風で電車が止まり、そのうえ停電まで起きてしまいました。', 'たいふうででんしゃがとまり、そのうえていでんまでおきてしまいました。', 'Vì bão nên tàu ngừng chạy, hơn thế nữa còn bị cúp điện nữa chứ.', 'Trains stopped due to the typhoon, and on top of that, there was a power outage.'),
('N3-369', 71, 19, 614, 'ところが', 'KANA', 'ところが', 'tokoroga', '3', 'conj (Liên từ)', 'OTHER', 'Thế nhưng mà... (dẫn sang kết quả hoàn toàn trái ngược dự đoán).', 'thế nhưng, vậy mà (ngược dự đoán)', 'however, even so, yet', 'thế nhưng (trái dự đoán)', 'Khác với しかし (đối lập chung); ところが nhấn mạnh "ngờ đâu lại xảy ra chuyện ngược lại".', '今日は晴れると思って傘を持たずに出た。ところが昼から雨が降った。', 'きょうははれるとおもってかさをもたずにでた。ところがひるからあめがふった。', 'Nghĩ nay nắng nên tôi ra ngoài không mang ô. Thế nhưng từ trưa trời lại đổ mưa.', 'I thought it would be sunny today and left without an umbrella. Yet from noon it started raining.'),
('N3-370', 71, 20, 615, 'したがって', 'KANA', 'したがって', 'shitagatte', '0', 'conj (Liên từ)', 'OTHER', 'Do đó, vì vậy cho nên (suy luận logic trong bài báo, báo cáo).', 'do đó, vì thế mà', 'therefore, consequently', 'do đó, suy ra là', 'Văn viết trang trọng tương đương だから trong bài đọc nghị luận N3.', '来月は祝日が増えます。したがって、営業日は例月より少なくなります。', 'らいげつはしゅくじつがふえます。したがって、えいぎょうびはれいげつよりすくなくなります。', 'Tháng sau tăng thêm ngày lễ. Do đó, số ngày làm việc sẽ ít hơn mọi tháng.', 'Next month has extra holidays. Therefore, there will be fewer business days than usual.'),
('N3-371', 71, 21, 616, 'それとも', 'KANA', 'それとも', 'soretomo', '3', 'conj (Liên từ)', 'OTHER', 'Hay là... (đặt giữa hai lựa chọn A hay B trong câu hỏi).', 'hay là', 'or (offering alternatives)', 'hay là', 'Khác với または (dùng trong câu trần thuật/thông báo), それとも dùng trong câu hỏi.', 'コーヒーにしますか。それとも紅茶のほうがよろしいですか。', 'コーヒーにしますか。それともこうちゃのほうがよろしいですか。', 'Bạn dùng cà phê nhé? Hay là trà đen sẽ hợp hơn?', 'Would you like coffee? Or would you prefer black tea?'),
('N3-372', 71, 22, 617, 'めっきり', 'KANA', 'めっきり', 'mekkiri', '3', 'adv (Phó từ)', 'ADVERB', 'Rõ rệt, hẳn đi (dùng cho thay đổi thời tiết chuyển lạnh hoặc già đi).', 'rõ rệt hẳn (thời tiết/sức khỏe)', 'noticeably, markedly', 'hẳn lên, rõ rệt', 'Cụm kinh điển mùa thu: 朝晩はめっきり涼しくなりましたね.', '十月に入ってから、朝晩がめっきり冷え込むようになりました。', 'じゅうがつにはいってから、あさばんがめっきりひえこむようになりました。', 'Từ khi bước sang tháng 10, sáng tối trở lạnh rõ rệt hẳn lên.', 'Since October began, mornings and evenings have grown noticeably chilly.'),
('N3-373', 71, 23, 618, 'ぐっすり', 'KANA', 'ぐっすり', 'gussuri', '3', 'adv (Phó từ)', 'ADVERB', 'Ngủ say sưa, ngủ một mạch ngon giấc không mộng mị.', 'ngủ say sưa, ngon giấc', 'soundly, fast asleep', 'ngủ say sưa', 'Từ tượng thanh/tượng hình (擬態語) hay đi với 眠る / 寝る.', 'たくさん歩いたおかげで、昨夜は朝までぐっすり眠れました。', 'たくさんあるいたおかげで、さくやはあさまでぐっすりねむれました。', 'Nhờ đi bộ nhiều nên đêm qua tôi ngủ một mạch ngon giấc tới sáng.', 'Thanks to walking a lot, I slept soundly until morning last night.'),
('N3-374', 71, 24, 619, '気にする', 'KANJI', 'きにする', 'ki ni suru', '4', 'exp, vs (Thành ngữ / suru)', 'IDIOM,VERB', 'Để bụng, bận tâm suy nghĩ quá mức về lời nói hay lỗi nhỏ.', 'để bụng, bận tâm', 'to mind, to worry about', 'bận tâm, để ý', 'Khẩu ngữ khích lệ hay gặp: そんなに気にしないでくださいね (Đừng bận tâm thế chứ).', '失敗は誰にでもあるから、あまり気にしなくていいですよ。', 'しっぱいはだれにでもあるから、あまりきにしなくていいですよ。', 'Sai sót thì ai chẳng có lúc mắc phải, bạn đừng bận tâm quá nhé.', 'Everyone makes mistakes, so you don''t need to worry about it too much.'),
('N3-375', 71, 25, 620, '気を使う', 'KANJI', 'きをつかう', 'ki o tsukau', '5', 'exp, v5u (Thành ngữ / Nhóm 1)', 'IDIOM,VERB', 'Để ý tứ, giữ kẽ chăm chút tránh làm người khác phật lòng.', 'để ý tứ, giữ ý cho người khác', 'to pay attention to others, to be considerate', 'giữ ý, chú ý tới cảm nhận người khác', 'Khác với 気を付ける (cẩn thận an toàn); 気を使う là khéo léo giữ ý trong quan hệ.', '新しい職場では周囲の人に気を使って少し疲れてしまいました。', 'あたらしいしょくばではしゅういのひとにきをつかってすこしつかれてしまいました。', 'Ở chỗ làm mới vì phải để ý tứ với mọi người xung quanh nên tôi hơi mệt.', 'At the new workplace, being considerate of everyone around me wore me out a bit.'),
('N3-376', 72, 1, 621, '増やす', 'KANJI', 'ふやす', 'fuyasu', '2', 'v5s (Động từ nhóm 1)', 'VERB', 'Làm tăng lên về số lượng hoặc khối lượng (tha động từ).', 'làm tăng thêm (tha động từ)', 'to increase, to add to', 'tăng thêm (tha động từ)', 'Cặp tự động từ là 増える (ふえる - tự tăng lên).', '読解力を高めるために、毎日少しずつ語彙を増やしています。', 'どっかいりょくをたかめるために、まいにちすこしずつごいをふやしています。', 'Để nâng cao kỹ năng đọc hiểu, mỗi ngày tôi tăng dần vốn từ vựng.', 'To improve reading comprehension, I increase my vocabulary little by little every day.'),
('N3-377', 72, 2, 622, '減らす', 'KANJI', 'へらす', 'herasu', '0', 'v5s (Động từ nhóm 1)', 'VERB', 'Cắt giảm, làm bớt đi (rác thải, chi phí, cân nặng - tha động từ).', 'cắt giảm, làm giảm (tha động từ)', 'to decrease, to reduce', 'cắt giảm (tha động từ)', 'Cặp tự động từ là 減る (へる - tự giảm).', 'プラスチックゴミを減らすためにマイバッグを持ち歩いています。', 'プラスチックゴミをへらすためにマイバッグをもちあるいています。', 'Để giảm rác thải nhựa, tôi luôn mang theo túi vải cá nhân bên mình.', 'To reduce plastic waste, I carry my own reusable shopping bag.'),
('N3-378', 72, 3, 623, '折れる', 'KANJI', 'おれる', 'oreru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Bị gãy đôi (cành cây, bút chì, xương) hoặc gập lại (tự động từ).', 'bị gãy, gập lại (tự động từ)', 'to break, to snap, to bend', 'bị gãy (tự động từ)', 'Cặp tha động từ là 折る (おる - bẻ gãy, gấp giấy 折り紙).', '昨日の強い風で庭の古い木の枝が折れてしまいました。', 'きのうのつよいかぜでにわのふるいきのえだがおれてしまいました。', 'Do trận gió mạnh hôm qua mà cành cây già ngoài vườn đã bị gãy mất.', 'Due to yesterday''s strong wind, a branch of the old tree in the yard snapped.'),
('N3-379', 72, 4, 624, '破れる', 'KANJI', 'やぶれる', 'yabureru', '3', 'v1 (Động từ nhóm 2)', 'VERB', 'Bị rách, nứt toác (giấy, túi, quần áo - tự động từ).', 'bị rách, rách (tự động từ)', 'to tear, to rip, to be torn', 'bị rách (tự động từ)', 'Cặp tha động từ là 破る (やぶる - xé rách; phá vỡ kỷ lục/lời hứa).', '荷物を詰め込みすぎて紙袋の底が破れてしまいました。', 'にもつをつめこみすぎてかみぶくろのそこがやぶれてしまいました。', 'Vì nhét đồ nhiều quá nên đáy túi giấy bị rách toạc mất rồi.', 'Because I packed too much luggage in it, the bottom of the paper bag tore.'),
('N3-380', 72, 5, 625, '汚れる', 'KANJI', 'よごれる', 'yogoreru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Bị lấm bẩn, dơ bẩn (tự động từ).', 'bị bẩn (tự động từ)', 'to get dirty, to become stained', 'bị bẩn (tự động từ)', 'Cặp tha động từ là 汚す (よごす - làm bẩn).', '白いシャツはすぐ汚れるので、食事の時は気をつけます。', 'しろいシャツはすぐよごれるので、しょくじのときはきをつけます。', 'Áo sơ mi trắng rất dễ bị bẩn nên lúc ăn tôi luôn cẩn thận.', 'White shirts get dirty easily, so I am careful when eating.'),
('N3-381', 72, 6, 626, '乾く', 'KANJI', 'かわく', 'kawaku', '2', 'v5k (Động từ nhóm 1)', 'VERB', 'Khô ráo (quần áo phơi, vết mực - tự động từ).', 'khô (tự động từ)', 'to get dry', 'khô ráo (tự động từ)', 'Phân biệt chữ Hán với 渇く (かわく - khát nước 喉が渇く). Tha: 乾かす.', '天気予報通り午後から晴れて、洗濯物がよく乾きました。', 'てんきよほうどおりごごからはれて、せんたくものがよくかわきました。', 'Đúng như dự báo thời tiết, chiều trời hửng nắng nên đồ giặt đã khô cong.', 'Just as forecast, it cleared up in the afternoon and the laundry dried well.'),
('N3-382', 72, 7, 627, '濡れる', 'KANJI', 'ぬれる', 'nureru', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Bị ướt đẫm do mưa hay nước bắn vào (tự động từ).', 'bị ướt (tự động từ)', 'to get wet', 'bị ướt (tự động từ)', 'Cặp tha động từ là 濡らす (ぬらす - làm ướt).', '傘を忘れてしまい、駅まで歩く間に服がびっしょり濡れました。', 'かさをわすれてしまい、えきまであるくあいだにふくがびっしょりぬれました。', 'Vì quên mang ô nên lúc đi bộ ra ga quần áo tôi ướt sũng hết cả.', 'Having forgotten my umbrella, my clothes got soaked through while walking to the station.'),
('N3-383', 72, 8, 628, '冷える', 'KANJI', 'ひえる', 'hieru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Bị lạnh đi, hạ nhiệt độ (cơ thể, đồ uống, thời tiết - tự động từ).', 'nguội đi, lạnh đi (tự động từ)', 'to grow cold, to chill', 'lạnh đi, mát lạnh (tự động từ)', 'Cặp tha động từ là 冷やす (ひやす - ướp lạnh / làm mát).', '秋が深まって、夜になると部屋の中も急に冷えてきます。', 'あきがふかまって、よるになるとへやのなかもきゅうにひえてきます。', 'Thu càng sâu, hễ tối xuống là trong phòng cũng trở lạnh nhanh.', 'As autumn deepens, even inside the room suddenly chills at night.'),
('N3-384', 72, 9, 629, '温める', 'KANJI', 'あたためる', 'atatameru', '4', 'v1 (Động từ nhóm 2)', 'VERB', 'Hâm nóng thức ăn hoặc sưởi ấm đồ uống/cơ thể (tha động từ).', 'hâm nóng, sưởi ấm (tha động từ)', 'to warm up, to heat up', 'hâm nóng, sưởi ấm', 'Tự động từ là 温まる (あたたまる - ấm lên).', '冷めてしまったスープを電子レンジで温め直しました。', 'さめてしまったスープをでんしレンジであたためなおしました。', 'Tôi đã cho tô súp bị nguội vào lò vi sóng hâm nóng lại.', 'I reheated the cooled soup in the microwave.'),
('N3-385', 72, 10, 630, '沸かす', 'KANJI', 'わかす', 'wakasu', '0', 'v5s (Động từ nhóm 1)', 'VERB', 'Đun sôi nước hoặc pha nước tắm nóng (tha động từ).', 'đun sôi (tha động từ)', 'to boil, to heat water', 'đun sôi nước (tha động từ)', 'Cặp tự động từ là 沸く (わく - nước tự sôi: お湯が沸く).', 'お茶を淹れるために、やかんでお湯を沸かしています。', 'おちゃをいれるために、やかんでおゆをわかしています。', 'Tôi đang đun sôi nước bằng ấm để pha trà.', 'I am boiling water in a kettle to brew tea.'),
('N3-386', 72, 11, 631, '並べる', 'KANJI', 'ならべる', 'naraberu', '0', 'v1 (Động từ nhóm 2)', 'VERB', 'Xếp thành hàng, bày biện đồ đạc hoặc món ăn (tha động từ).', 'xếp hàng, bày biện (tha động từ)', 'to line up, to arrange side by side', 'xếp, bày ra (tha động từ)', 'Cặp tự động từ là 並ぶ (ならぶ - đứng xếp hàng).', '商品を種類ごとに見やすく棚に並べてください。', 'しょうひんをしゅるいごとにみやすくたなにならべてください。', 'Hãy xếp sản phẩm lên kệ theo từng loại sao cho dễ nhìn nhé.', 'Please arrange the products neatly on the shelf by category.'),
('N3-387', 72, 12, 632, '片付く', 'KANJI', 'かたづく', 'katazuku', '3', 'v5k (Động từ nhóm 1)', 'VERB', 'Được dọn dẹp gọn hoặc công việc được giải quyết xong xuôi (tự động từ).', 'gọn gàng, giải quyết xong (tự động từ)', 'to be tidied up, to be settled', 'được dọn gọn / xong việc', 'Cặp tha động từ đã học ở N4: 片付ける (かたづける).', '忙しかった仕事がやっと片付いたので、今夜はゆっくり休みます。', 'いそがしかったしごとがやっとかたづいたので、こんやはゆっくりやすみます。', 'Công việc bận rộn cuối cùng cũng xong xuôi rồi, tối nay tôi sẽ nghỉ ngơi thoải mái.', 'Since the busy work is finally wrapped up, I will relax tonight.'),
('N3-388', 72, 13, 633, '倒れる', 'KANJI', 'たおれる', 'taoreru', '3', 'v1 (Động từ nhóm 2)', 'VERB', 'Ngã đổ (cây, người ngất, tòa nhà, công ty phá sản - tự động từ).', 'ngã đổ, ngất xỉu (tự động từ)', 'to fall over, to collapse', 'đổ xuống, ngất xuống', 'Tha động từ là 倒す (たおす - đánh đổ, hạ gục).', '真夏の炎天下で無理をして倒れる人が増えています。', 'まなつのえんてんかでむりをしてたおれるひとがふえています。', 'Số người cố sức làm việc dưới nắng gắt giữa hè rồi ngất xỉu đang tăng.', 'More people are collapsing from overexerting themselves under the blazing midsummer sun.'),
('N3-389', 72, 14, 634, '逃げる', 'KANJI', 'にげる', 'nigeru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Chạy trốn, né tránh khỏi nguy hiểm hoặc trách nhiệm.', 'chạy trốn, trốn thoát', 'to escape, to run away', 'chạy trốn, lẩn tránh', 'Dùng với trợ từ から: 危険から逃げる / 責任から逃げない.', '飼っていた小鳥がかごから逃げてしまって大変でした。', 'かっていたことりがかごからにげてしまってたいへんでした。', 'Chú chim nhỏ tôi nuôi bay thoát khỏi lồng làm cả nhà nháo nhào đi tìm.', 'The small bird I was keeping escaped from its cage, causing quite a fuss.'),
('N3-390', 72, 15, 635, '避ける', 'KANJI', 'さける', 'sakeru', '2', 'v1 (Động từ nhóm 2)', 'VERB', 'Tránh né (chướng ngại vật, giờ cao điểm, đối đầu).', 'tránh né, né tránh', 'to avoid, to dodge', 'né tránh, tránh', 'Dùng trực tiếp với を: 人混みを避ける (tránh đám đông).', '朝の混雑を避けるため、いつもより三十分早く家を出ます。', 'あさのこんざつをさけるため、いつもよりさんじゅっぷんはやくいえをでます。', 'Để tránh cảnh ùn tắc buổi sáng, tôi ra khỏi nhà sớm hơn mọi khi 30 phút.', 'To avoid the morning rush, I leave home thirty minutes earlier than usual.'),
('N3-391', 72, 16, 636, '防ぐ', 'KANJI', 'ふせぐ', 'fusegu', '2', 'v5g (Động từ nhóm 1)', 'VERB', 'Phòng chống, ngăn chặn tai nạn, bệnh tật hoặc rủi ro.', 'phòng chống, ngăn chặn', 'to prevent, to defend against', 'ngăn chặn, phòng ngừa', 'Thường gặp ở dạng N3: 事故を防ぐ (phòng ngừa tai nạn).', 'ミスを防ぐため、提出前にもう一度見直す癖をつけましょう。', 'ミスをふせぐため、ていしゅつまえにもういちどみなおすくせをつけましょう。', 'Để ngăn ngừa sai sót, hãy tập thói quen rà soát lại một lần trước khi nộp.', 'To prevent mistakes, let''s make a habit of reviewing once more before submitting.'),
('N3-392', 72, 17, 637, '救う', 'KANJI', 'すくう', 'sukuu', '0', 'v5u (Động từ nhóm 1)', 'VERB', 'Cứu giúp, cứu sống người gặp nạn hoặc cứu vãn tình thế.', 'cứu sống, cứu giúp', 'to rescue, to save', 'cứu, cứu vớt', 'Khác 助ける (giúp đỡ việc hằng ngày lẫn cứu), 救う nhấn mạnh cứu khỏi hiểm nguy/bệnh tật.', '通行人の勇敢な行動が川に落ちた子どもの命を救いました。', 'つうこうにんのゆうかんなこうどうがかわにおちたこどものいのちをすくいました。', 'Hành động dũng cảm của người đi đường đã cứu sống em nhỏ rơi xuống sông.', 'The passerby''s brave action saved the life of the child who fell into the river.'),
('N3-393', 72, 18, 638, '抱える', 'KANJI', 'かかえる', 'kakaeru', '3', 'v1 (Động từ nhóm 2)', 'VERB', 'Ôm gọn bằng hai tay hoặc mang vác gánh nặng (vấn đề, nợ nần, lo âu).', 'ôm, mang gánh (vấn đề, nợ)', 'to hold in one''s arms, to have (a problem)', 'ôm, gánh chịu (vấn đề)', 'Rất hay gặp nghĩa bóng: 大きな問題を抱えている (đang ôm một vấn đề lớn).', '一人で悩みを抱え込まずに、信頼できる人に相談してください。', 'ひとりでなやみをかかえこまずに、しんらいできるひとにそうだんしてください。', 'Đừng ôm hết nỗi lo một mình mà hãy chia sẻ với người bạn tin cậy nhé.', 'Without bottling up your worries alone, please talk with someone you trust.'),
('N3-394', 72, 19, 639, '担ぐ', 'KANJI', 'かつぐ', 'katsugu', '2', 'v5g (Động từ nhóm 1)', 'VERB', 'Vác nặng lên vai (ba lô, kiệu lễ hội) hoặc chơi khăm.', 'vác lên vai, khiêng vác', 'to shoulder, to carry on one''s shoulder', 'vác lên vai', 'Nét văn hóa Nhật: お神輿 (みこし) を担ぐ (khiêng kiệu thần trong lễ hội).', '祭りの日は地域の若者が集まって重いお神輿を担ぎます。', 'まつりのひはちいきのわかものがあつまっておもいおみこしをかつぎます。', 'Vào ngày lễ hội, thanh niên trong vùng tụ họp cùng nhau khiêng kiệu thần nặng trĩu.', 'On the festival day, local youths gather to carry the heavy portable shrine on their shoulders.'),
('N3-395', 72, 20, 640, '測る', 'KANJI', 'はかる', 'hakaru', '2', 'v5r (Động từ nhóm 1)', 'VERB', 'Đo đạc kích thước, chiều dài, nhiệt độ hoặc thời gian.', 'đo, đo lường', 'to measure, to gauge', 'đo đạc, đo lường', 'Cùng đọc はかる còn có 計る (đo thời gian/số đếm) và 量る (cân trọng lượng).', '体調が悪いと感じたら、まず体温計で熱を測ってみましょう。', 'たいちょうがわるいとかんじたら、まずたいおんけいでねつをはかってみましょう。', 'Khi thấy người mệt, trước tiên hãy thử cặp nhiệt kế đo xem có sốt không.', 'If you feel unwell, first measure your temperature with a thermometer.'),
('N3-396', 72, 21, 641, '確かめる', 'KANJI', 'たしかめる', 'tashikameru', '4', 'v1 (Động từ nhóm 2)', 'VERB', 'Kiểm tra xác nhận lại lần nữa để bảo đảm chắc chắn đúng.', 'xác nhận lại, kiểm chứng', 'to make sure, to ascertain, to verify', 'kiểm tra chắc chắn, xác nhận', 'Gần nghĩa với 確認する (hành chính) nhưng sắc thái tự nhiên hơn.', '出かける前にガスの元栓が閉まっているか確かめました。', 'でかけるまえにガスのもとせんがしまっているかたしかめました。', 'Trước khi ra ngoài tôi đã kiểm tra kỹ xem van tổng ga đã đóng chưa.', 'Before going out, I made sure the main gas valve was turned off.'),
('N3-397', 72, 22, 642, '広まる', 'KANJI', 'ひろまる', 'hiromaru', '3', 'v5r (Động từ nhóm 1)', 'VERB', 'Lan rộng, phổ biến ra khắp nơi (tin tức, xu hướng - tự động từ).', 'lan rộng, phổ biến (tự động từ)', 'to spread, to become widespread', 'lan rộng (tự động từ)', 'Tha động từ là 広める (ひろめる - truyền bá/quảng bá).', '新しい働き方のスタイルが全国に急速に広まっています。', 'あたらしいはたらきかたのスタイルがぜんこくにきゅうそくにひろまっています。', 'Phong cách làm việc kiểu mới đang lan rộng nhanh chóng ra toàn quốc.', 'The new style of working is rapidly spreading throughout the country.'),
('N3-398', 72, 23, 643, '深まる', 'KANJI', 'ふかまる', 'fukamaru', '3', 'v5r (Động từ nhóm 1)', 'VERB', 'Sâu sắc thêm (tình bạn, hiểu biết, mùa thu - tự động từ).', 'sâu sắc thêm, đậm dần', 'to deepen, to heighten', 'trở nên sâu sắc hơn', 'Tha động từ là 深める (ふかめる): 理解を深める (nâng cao sự thấu hiểu).', '合宿を通してクラスメイトとの絆がさらに深まりました。', 'がっしゅくをとおしてクラスメイトとのきずながさらにふかまりました。', 'Thông qua chuyến tập huấn chung, sự gắn kết với bạn cùng lớp sâu sắc thêm.', 'Through the training camp, my bond with classmates deepened even further.'),
('N3-399', 72, 24, 644, '取り戻す', 'KANJI', 'とりもどす', 'torimodosu', '0', 'v5s (Động từ nhóm 1)', 'VERB', 'Lấy lại, khôi phục lại thứ đã mất (sức khỏe, niềm tin, phong độ).', 'lấy lại, khôi phục lại', 'to take back, to regain, to recover', 'lấy lại, giành lại', 'Động từ ghép 取り + 戻す: 元気を取り戻す (lấy lại tinh thần).', '十分な睡眠を取って、ようやく元の元気を取り戻しました。', 'じゅうぶんなすいみんをとって、ようやくもとのげんきをとりもどしました。', 'Ngủ đủ giấc xong cuối cùng tôi cũng lấy lại được tinh thần như ban đầu.', 'After getting enough sleep, I finally regained my original energy.'),
('N3-400', 72, 25, 645, '乗り越える', 'KANJI', 'のりこえる', 'norikoeru', '4', 'v1 (Động từ nhóm 2)', 'VERB', 'Vượt qua (khó khăn, thử thách, rào cản).', 'vượt qua (khó khăn/trở ngại)', 'to overcome, to surmount, to climb over', 'vượt qua (thử thách)', 'Động từ ghép N3 rất hay gặp: 壁を乗り越える / 困難を乗り越える.', '家族や仲間の応援があって、辛い時期を乗り越えることができました。', 'かぞくやなかまのおうえんがあって、つらいじきをのりこえることができました。', 'Nhờ sự cổ vũ của gia đình và bạn bè, tôi đã vượt qua được giai đoạn khó khăn.', 'With the support of my family and friends, I was able to overcome the tough period.');

INSERT IGNORE INTO dictionary_entries (jlpt_level, frequency_rank, source_code, source_entry_id)
SELECT 3, freq_rank, 'CURATED', src_id FROM tmp_n3_vocab_seed;

INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order)
SELECT e.id, s.written_form, s.form_type, TRUE, 1
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_forms f WHERE f.entry_id = e.id);

INSERT INTO dictionary_forms (entry_id, written_form, form_type, is_primary, display_order)
SELECT e.id, s.reading, 'KANA', FALSE, 2
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE s.written_form <> s.reading
  AND NOT EXISTS (SELECT 1 FROM dictionary_forms f WHERE f.entry_id = e.id AND f.display_order = 2);

INSERT INTO dictionary_readings (entry_id, reading, romaji, pitch_accent, is_primary, display_order)
SELECT e.id, s.reading, s.romaji, s.pitch_accent, TRUE, 1
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_readings r WHERE r.entry_id = e.id);

INSERT INTO dictionary_senses (entry_id, sense_order, part_of_speech, notes)
SELECT e.id, 1, s.part_of_speech, s.sense_note
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM dictionary_senses ds WHERE ds.entry_id = e.id);

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'NOUN'
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('NOUN', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'VERB'
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('VERB', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'ADJECTIVE'
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('ADJECTIVE', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'ADVERB'
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('ADVERB', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'IDIOM'
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('IDIOM', s.pos_cats) > 0;

INSERT IGNORE INTO dictionary_sense_pos_categories (sense_id, pos_category)
SELECT ds.id, 'OTHER'
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE FIND_IN_SET('OTHER', s.pos_cats) > 0;

INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order)
SELECT ds.id, 'vi', s.gloss_vi, 1
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE NOT EXISTS (SELECT 1 FROM sense_glosses sg WHERE sg.sense_id = ds.id AND sg.language_code = 'vi');

INSERT INTO sense_glosses (sense_id, language_code, meaning, display_order)
SELECT ds.id, 'en', s.gloss_en, 2
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN dictionary_senses ds ON ds.entry_id = e.id AND ds.sense_order = 1
WHERE NOT EXISTS (SELECT 1 FROM sense_glosses sg WHERE sg.sense_id = ds.id AND sg.language_code = 'en');

INSERT INTO example_sentences (entry_id, japanese_text, reading, source_code)
SELECT e.id, s.ex_jp, s.ex_rd, 'CURATED'
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
WHERE NOT EXISTS (SELECT 1 FROM example_sentences ex WHERE ex.entry_id = e.id);

INSERT INTO example_translations (example_sentence_id, language_code, translated_text)
SELECT ex.id, 'vi', s.ex_vi
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN example_sentences ex ON ex.entry_id = e.id AND ex.source_code = 'CURATED'
WHERE NOT EXISTS (SELECT 1 FROM example_translations et WHERE et.example_sentence_id = ex.id AND et.language_code = 'vi');

INSERT INTO example_translations (example_sentence_id, language_code, translated_text)
SELECT ex.id, 'en', s.ex_en
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id
INNER JOIN example_sentences ex ON ex.entry_id = e.id AND ex.source_code = 'CURATED'
WHERE NOT EXISTS (SELECT 1 FROM example_translations et WHERE et.example_sentence_id = ex.id AND et.language_code = 'en');

-- ========================================================
-- 3. Map All 330 N3 Vocabulary Items to Topics 61..72
-- ========================================================
INSERT INTO jlpt_topic_vocab_items (topic_id, dictionary_entry_id, display_order, core_meaning_vi, usage_note)
SELECT s.topic_id, e.id, s.topic_order, s.core_meaning_vi, s.usage_note
FROM tmp_n3_vocab_seed s
INNER JOIN dictionary_entries e ON e.source_code = 'CURATED' AND e.source_entry_id = s.src_id;

DROP TEMPORARY TABLE tmp_n3_vocab_seed;

-- Map 30 existing V10 N3 entries (156..180, 238..242) into Topics 61..72
INSERT INTO jlpt_topic_vocab_items (topic_id, dictionary_entry_id, display_order, core_meaning_vi, usage_note) VALUES
(61, 156, 26, 'trưởng thành, phát triển', 'Chủ yếu dùng cho sự phát triển về năng lực, nhân cách hoặc kinh tế (成長する).'),
(61, 238, 27, 'thử thách, thách thức', 'Đi với trợ từ に: 新しい仕事に挑戦する (thử thách công việc mới).'),
(61, 165, 28, 'mục đích, mục tiêu', 'Dùng trong bối cảnh rõ ràng, trang trọng hơn つもり.'),
(61, 240, 29, 'khả năng, tiềm năng', 'Khả năng xảy ra hoặc tiềm năng phát triển (可能性がある).'),
(61, 169, 30, 'lớn lên, trưởng thành (tự động từ)', 'Thường dùng cho trẻ em, cây cối trưởng thành (育つ vs 育てる).'),
(62, 159, 26, 'cảm động, xúc động', 'Thường dùng dạng 感動する trước một bộ phim, câu chuyện hay hành động đẹp.'),
(62, 161, 27, 'tưởng tượng, hình dung', 'Dạng động từ 想像する hoặc danh từ 想像 (tưởng tượng).'),
(62, 166, 28, 'nụ cười, gương mặt tươi cười', 'Danh từ ghép quen thuộc chỉ vẻ mặt tươi cười (笑顔が素敵).'),
(62, 242, 29, 'tích cực, chủ động', 'Tính từ đuôi な chỉ thái độ chủ động xông xáo, trái nghĩa với 消極的.'),
(63, 158, 26, 'biểu hiện, diễn đạt', 'Thể hiện suy nghĩ, cảm xúc bằng lời nói hay nghệ thuật (表現する).'),
(63, 170, 27, 'tin tưởng', 'Dùng với を hoặc trợ từ に trong sắc thái tin cậy ai/điều gì.'),
(63, 171, 28, 'công nhận, thừa nhận', 'Công nhận thành quả, lỗi sai hoặc cấp phép hợp lệ (認める).'),
(63, 241, 29, 'ấn tượng', 'Cụm quen thuộc: 印象に残る (để lại ấn tượng), 第一印象 (ấn tượng đầu).'),
(64, 157, 26, 'giải quyết, tháo gỡ', 'Cặp tự-tha quen thuộc: 問題を解決する (giải quyết) / 問題が解決する.'),
(64, 164, 27, 'trách nhiệm', 'Cụm N3 hay gặp: 責任を持つ (có trách nhiệm), 責任を感じる.'),
(65, 160, 26, 'tập trung', 'Tập trung tinh thần hoặc nguồn lực vào một điểm (勉強に集中する).'),
(65, 163, 27, 'thông tin, tin tức', 'Thông tin truyền thông, dữ liệu; đi với động từ 集める, 伝える.'),
(65, 239, 28, 'ký ức, trí nhớ', 'Ký ức được lưu giữ lại hoặc ghi nhớ (記憶に残る / 記憶する).'),
(66, 162, 26, 'môi trường, hoàn cảnh', 'Bao gồm cả môi trường thiên nhiên lẫn hoàn cảnh sống, làm việc.'),
(69, 167, 26, 'tuân thủ, bảo vệ', 'Cụm N3 hay gặp: ルールを守る (tuân thủ quy tắc giao thông/nội quy).'),
(70, 173, 26, 'nhớ nhung, hoài niệm', 'Cảm xúc hoài niệm ấm áp khi nhớ lại tuổi thơ, quê hương, kỷ niệm xưa.'),
(70, 174, 27, 'hiếm có, lạ, độc đáo', 'Mô tả thứ ít gặp hoặc hiếm thấy trong đời sống.'),
(70, 175, 28, 'phức tạp, rắc rối', 'Trái nghĩa với 単純 (đơn giản) và 簡単 (dễ dàng).'),
(70, 176, 29, 'phong phú, giàu có, trù phú', 'Dùng cho thiên nhiên, biểu cảm, đời sống: 豊かな自然 / 豊かな心.'),
(71, 177, 26, 'cuối cùng thì, mãi mới', 'Phó từ chỉ kết quả đạt được sau nhiều thời gian chờ đợi hoặc cố gắng.'),
(71, 178, 27, 'hiếm khi, hầu như không', 'Luôn đi với thể phủ định: めったに〜ない (hiếm khi làm...).'),
(71, 179, 28, 'nhất kỳ nhất hội (cơ hội gặp gỡ một lần)', 'Thành ngữ trà đạo Nhật Bản khuyên trân trọng từng lần hội ngộ trong đời.'),
(71, 180, 29, 'hợp cạ, ăn ý', 'Thành ngữ diễn tả hai người dễ nói chuyện, đồng điệu tính cách.'),
(72, 168, 26, 'còn lại, ở lại (tự động từ)', 'Thường gặp: 記憶に残る (còn mãi trong ký ức); tha động từ là 残す.'),
(72, 172, 27, 'tỏa sáng, lấp lánh (tự động từ)', 'Dùng cả nghĩa đen (ngôi sao tỏa sáng) lẫn nghĩa bóng (tài năng tỏa sáng).');

-- ========================================================
-- 4. Ensure All 365 N3 Kanji Exist + Enrich 14 English-Only Meanings + Map Groups 81..95
-- ========================================================
INSERT IGNORE INTO kanji_entries (character_text, stroke_count, jlpt_level, han_viet, on_readings, kun_readings, meaning, radicals, frequency_rank) VALUES
('政', 9, 'N3', 'CHINH, CHÁNH, CHÍNH', 'セイ, ショウ', 'まつりごと, まん', 'việc của nhà nước, chính trị (politics, government)', '攴', 399),
('議', 20, 'N3', 'NGHỊ', 'ギ', NULL, 'bàn bạc (deliberation, consultation, debate, consideration)', '言', 400),
('権', 15, 'N3', 'QUYỀN', 'ケン, ゴン', 'おもり, かり, はか.る', 'quả cân; quyền lợi (authority, power, rights)', '木', 401),
('法', 8, 'N3', 'PHÁP', 'ホウ, ハッ, ホッ, フラン', 'のり', 'phép tắc, khuôn phép, khuôn mẫu (method, law, rule, principle)', '水', 402),
('制', 8, 'N3', 'CHẾ', 'セイ', NULL, 'làm, chế tạo; chế độ; hạn chế, ngăn cấm (system, law, rule)', '刀', 403),
('治', 8, 'N3', 'TRÌ, TRỊ', 'ジ, チ', 'おさ.める, おさ.まる, なお.る, なお.す', 'cai trị (reign, be at peace, calm down, subdue)', '水', 404),
('都', 11, 'N3', 'ĐÔ', 'ト, ツ', 'みやこ', 'tất cả, toàn bộ; đã; thủ phủ, thủ đô (metropolis, capital, all, everything)', '邑', 405),
('局', 7, 'N3', 'CỤC', 'キョク', 'つぼね', 'ván (cờ), cuộc, bữa; phần, bộ phận (bureau, board, office, affair)', '尸', 406),
('官', 8, 'N3', 'QUAN', 'カン', NULL, 'quan, người làm việc cho nhà nước (bureaucrat, the government, organ)', '宀', 407),
('規', 11, 'N3', 'QUY', 'キ', NULL, 'quy tắc, quy chế; khuyến khích, khích lệ; cái compa (standard, measure)', '見', 408),
('察', 14, 'N3', 'SÁT', 'サツ', NULL, 'xem kỹ (guess, presume, surmise, judge)', '宀', 409),
('警', 19, 'N3', 'CẢNH', 'ケイ', 'いまし.める', 'đề phòng, phòng ngừa (admonish, commandment)', '言', 410),
('犯', 5, 'N3', 'PHẠM', 'ハン, ボン', 'おか.す', 'xâm phạm, phạm phải, mắc phải; phạm nhân (crime, sin, offense)', '犬', 411),
('罪', 13, 'N3', 'TỘI', 'ザイ', 'つみ', 'tội lỗi (guilt, sin, crime, fault)', '网', 412),
('許', 11, 'N3', 'HỔ, HỨA, HỬ', 'キョ', 'ゆる.す, もと', 'khen; hứa hẹn; rất, lắm; như thế (tiếng dùng làm trợ ngữ) (permit, approve)', '言', 413),
('因', 6, 'N3', 'NHÂN', 'イン', 'よ.る, ちな.む', 'nguyên nhân; nhân tiện; tuỳ theo; phép toán nhân (cause, factor, be associated with, depend on)', '囗', 414),
('断', 11, 'N3', 'ĐOÁN, ĐOẠN', 'ダン', 'た.つ, ことわ.る, さだ.める', 'phán đoán; quyết đoán; đứt; cắt đứt (severance, decline, refuse, apologize)', '斤', 415),
('定', 8, 'N3', 'ĐÍNH, ĐỊNH', 'テイ, ジョウ', 'さだ.める, さだ.まる, さだ.か', 'định; yên lặng (determine, fix, establish, decide)', '宀', 416),
('完', 7, 'N3', 'HOÀN', 'カン', NULL, 'hết, xong; vẹn, đủ (perfect, completion, end)', '宀', 417),
('済', 11, 'N3', 'TẾ', 'サイ, セイ', 'す.む, -ず.み, -ずみ, す.まない, す.ます, -す.ます, すく.う, な.す, わたし, わた.る', 'hoàn tất, thanh toán xong, giải quyết, cứu tế', '水', 418),
('資', 13, 'N3', 'TƯ', 'シ', NULL, 'của cải, vốn; giúp đỡ, cung cấp; tư chất, tư cách (assets, resources, capital, funds)', '貝', 419),
('財', 10, 'N3', 'TÀI', 'ザイ, サイ, ゾク', 'たから', 'của cải (property, money, wealth, assets)', '貝', 420),
('商', 11, 'N3', 'THƯƠNG', 'ショウ', 'あきな.う', 'buôn bán (make a deal, selling, dealing in, merchant)', '口', 421),
('費', 12, 'N3', 'BÍ, BỈ, PHÍ, PHẤT, PHỈ', 'ヒ', 'つい.やす, つい.える', 'chi phí, lệ phí, tiêu phí; phí phạm (expense, cost, spend, consume)', '貝', 422),
('収', 4, 'N3', 'THÂU', 'シュウ', 'おさ.める, おさ.まる', 'thu thập, thu hoạch, thu nhập, cất gọn vào', '又', 423),
('給', 12, 'N3', 'CẤP', 'キュウ', 'たま.う, たも.う, -たま.え', 'đủ dùng; cấp, phát (salary, wage, gift, allow)', '糸', 424),
('払', 5, 'N3', 'BẬT, PHẤT', 'フツ, ヒツ, ホツ', 'はら.う, -はら.い, -ばら.い', 'thanh toán, trả tiền, phủi sạch, gạt đi', '手', 425),
('貧', 11, 'N3', 'BẦN', 'ヒン, ビン', 'まず.しい', 'nghèo (poverty, poor)', '貝', 426),
('富', 12, 'N3', 'PHÚ', 'フ, フウ', 'と.む, とみ', 'giàu có; dồi dào (wealth, enrich, abundant)', '宀', 427),
('割', 12, 'N3', 'CÁT', 'カツ', 'わ.る, わり, わ.り, わ.れる, さ.く', 'cắt đứt (proportion, comparatively, divide, cut)', '刀', 428),
('両', 6, 'N3', 'LƯỠNG, LƯỢNG, LẠNG', 'リョウ', 'てる, ふたつ', 'hai, 2 (both, old Japanese coin, counter for carriages (e.g., in a train), two)', '一', 429),
('与', 3, 'N3', 'DƯ, DỮ, DỰ', 'ヨ', 'あた.える, あずか.る, くみ.する, ともに', 'cho; đi lại chơi bời, thân thiện; khen ngợi, tán thưởng; và, với; chơi thân (bestow, participate in, give, award)', '一', 430),
('供', 8, 'N3', 'CUNG, CÚNG', 'キョウ, ク, クウ, グ', 'そな.える, とも, -ども', 'cung cấp; tặng; lời khai, khẩu cung (submit, offer, present, serve (meal))', '人', 431),
('得', 11, 'N3', 'ĐẮC', 'トク', 'え.る, う.る', 'được; trúng, đúng (gain, get, find, earn)', '彳', 432),
('取', 8, 'N3', 'THỦ, TỤ', 'シュ', 'と.る, と.り, と.り-, とり, -ど.り', 'lấy (take, fetch, take up)', '又', 433),
('支', 4, 'N3', 'CHI', 'シ', 'ささ.える, つか.える, か.う', 'cấp cho, chi cấp (branch, support, sustain, branch radical (no. 65))', '支', 434),
('産', 11, 'N3', 'SẢN', 'サン', 'う.む, う.まれる, うぶ-, む.す', 'sinh đẻ (products, bear, give birth, yield)', '生', 435),
('増', 14, 'N3', 'TĂNG', 'ゾウ', 'ま.す, ま.し, ふ.える, ふ.やす', 'tăng thêm lên (increase, add, augment, gain)', '土', 436),
('余', 7, 'N3', 'DƯ, XÀ', 'ヨ', 'あま.る, あま.り, あま.す, あんま.り', 'thừa; ngoài ra, thừa ra; nhàn rỗi; số lẻ ra; họ Dư (too much, myself, surplus, other)', '人', 437),
('欠', 4, 'N3', 'KHIẾM', 'ケツ, ケン', 'か.ける, か.く', 'thiếu thốn, nợ; ngáp (lack, gap, fail, yawning radical (no. 76))', '欠', 438),
('務', 11, 'N3', 'VŨ, VỤ', 'ム', 'つと.める', 'công việc (task, duties)', '力', 439),
('職', 18, 'N3', 'CHỨC, DẶC, XÍ', 'ショク, ソク', NULL, 'phần việc về mình (post, employment, work)', '耳', 440),
('労', 7, 'N3', 'LAO', 'ロウ', 'ろう.する, いたわ.る, いた.ずき, ねぎら, つか.れる, ねぎら.う', 'nặng nhọc (labor, thank for, reward for, toil)', '力', 441),
('勤', 12, 'N3', 'CẦN', 'キン, ゴン', 'つと.める, -づと.め, つと.まる, いそ.しむ', 'cố hết sức, chăm chỉ, cần cù (diligence, become employed, serve)', '力', 442),
('役', 7, 'N3', 'DỊCH', 'ヤク, エキ', NULL, 'đi thú ngoài biên thuỳ; việc quân (duty, war, campaign, drafted labor)', '彳', 443),
('係', 9, 'N3', 'HỆ', 'ケイ', 'かか.る, かかり, -がかり, かか.わる', 'buộc, bó, nối (person in charge, connection, duty, concern oneself)', '人', 444),
('組', 11, 'N3', 'TỔ', 'ソ', 'く.む, くみ, -ぐみ', 'dây tơ mỏng và to bản; liên lạc (association, braid, plait, construct)', '糸', 445),
('構', 14, 'N3', 'CẤU', 'コウ', 'かま.える, かま.う', 'làm ra, tạo ra, xây dựng; tác phẩm (posture, stance, appearance, build)', '木', 446),
('式', 6, 'N3', 'THỨC', 'シキ', NULL, 'phép tắc, cách thức (style, ceremony, rite, function)', '弋', 447),
('件', 6, 'N3', 'KIỆN', 'ケン', 'くだん', 'phân biệt; từ chỉ đồ đựng trong bồ hay sọt (affair, case, matter, item)', '人', 448),
('例', 8, 'N3', 'LỆ', 'レイ', 'たと.える', 'lệ thường (example, custom, usage, precedent)', '人', 449),
('機', 16, 'N3', 'CƠ, KI, KY', 'キ', 'はた', 'công việc; máy móc (loom, mechanism, machine, airplane)', '木', 450),
('実', 8, 'N3', 'CHÍ, THẬT, THỰC', 'ジツ, シツ', 'み, みの.る, まこと, みの, みち.る', 'sự thật, thực tế, thực lực, đơm quả', '宀', 451),
('確', 15, 'N3', 'XÁC', 'カク, コウ', 'たし.か, たし.かめる', 'bền lâu; đúng, trúng, chính xác (assurance, firm, tight, hard)', '石', 452),
('要', 9, 'N3', 'YÊU, YẾU', 'ヨウ', 'い.る, かなめ', 'đòi hỏi; quan trọng, nhất định phải (need, main point, essence, pivot)', '襾', 453),
('助', 7, 'N3', 'TRỢ', 'ジョ', 'たす.ける, たす.かる, す.ける, すけ', 'trợ giúp (help, rescue, assist)', '力', 454),
('勝', 12, 'N3', 'THĂNG, THẮNG', 'ショウ', 'か.つ, -が.ち, まさ.る, すぐ.れる, かつ', 'được, thắng lợi; hơn, giỏi; tốt đẹp; cảnh đẹp; có thể gánh vác, có thể chịu đựng; xuể, xiết, hết (victory, win, prevail, excel)', '力', 455),
('念', 8, 'N3', 'NIỆM', 'ネン', NULL, 'mong mỏi, nhớ (wish, sense, idea, thought)', '心', 456),
('恐', 10, 'N3', 'KHÚNG, KHỦNG', 'キョウ', 'おそ.れる, おそ.る, おそ.ろしい, こわ.い, こわ.がる', 'sợ hãi; doạ nạt (fear, dread, awe)', '心', 457),
('息', 10, 'N3', 'TỨC', 'ソク', 'いき', 'hơi thở; than vãn (breath, respiration, son, interest (on money))', '心', 458),
('悲', 12, 'N3', 'BI', 'ヒ', 'かな.しい, かな.しむ', 'buồn; thương cảm (grieve, sad, deplore, regret)', '心', 459),
('怒', 9, 'N3', 'NỘ', 'ド, ヌ', 'いか.る, おこ.る', 'giận, nổi cáu (angry, be offended)', '心', 460),
('怖', 8, 'N3', 'BỐ, PHỐ', 'フ, ホ', 'こわ.い, こわ.がる, お.じる, おそ.れる', 'sợ hãi; doạ nạt (dreadful, be frightened, fearful)', '心', 461),
('恥', 10, 'N3', 'SỈ', 'チ', 'は.じる, はじ, は.じらう, は.ずかしい', 'xấu hổ, thẹn (shame, dishonor)', '心', 462),
('愛', 13, 'N3', 'ÁI', 'アイ', 'いと.しい, かな.しい, め.でる, お.しむ, まな', 'yêu, thích, quý; hay, thường xuyên (love, affection, favourite)', '心', 463),
('忙', 6, 'N3', 'MANG', 'ボウ, モウ', 'いそが.しい, せわ.しい, おそ.れる, うれえるさま', 'bận rộn, bề bộn (busy, occupied, restless)', '心', 464),
('観', 18, 'N3', 'QUAN, QUÁN', 'カン', 'み.る, しめ.す', 'xem, quan sát (outlook, look, appearance, condition)', '見', 465),
('疑', 14, 'N3', 'NGHI, NGHĨ, NGƯNG, NGẬT', 'ギ', 'うたが.う', 'nghi ngờ; ngỡ là (doubt, distrust, be suspicious, question)', '疋', 466),
('望', 11, 'N3', 'VỌNG', 'ボウ, モウ', 'のぞ.む, もち', 'trông ngóng, xem; mong ước; ngày rằm (ambition, full moon, hope, desire)', '月', 467),
('願', 19, 'N3', 'NGUYỆN', 'ガン', 'ねが.う, -ねがい', 'mong muốn (petition, request, vow, wish)', '頁', 468),
('喜', 12, 'N3', 'HI, HÍ, HÝ, HỈ, HỶ', 'キ', 'よろこ.ぶ, よろこ.ばす', 'thích, ưa thích; vui vẻ (rejoice, take pleasure in)', '口', 469),
('欲', 11, 'N3', 'DỤC', 'ヨク', 'ほっ.する, ほ.しい', 'ham muốn (longing, covetousness, greed, passion)', '欠', 470),
('論', 15, 'N3', 'LUÂN, LUẬN', 'ロン', 'あげつら.う', 'bàn bạc (argument, discourse)', '言', 471),
('談', 15, 'N3', 'ĐÀM', 'ダン', NULL, 'bàn bạc (discuss, talk)', '言', 472),
('識', 19, 'N3', 'CHÍ, THỨC', 'シキ', 'し.る, しる.す', 'ghi chép; văn ký sự; biết; kiến thức (discriminating, know, write)', '言', 473),
('訪', 11, 'N3', 'PHÓNG, PHỎNG', 'ホウ', 'おとず.れる, たず.ねる, と.う', 'thăm viếng, hỏi thăm; dò xét (call on, visit, look up, offer sympathy)', '言', 474),
('申', 5, 'N3', 'THÂN', 'シン', 'もう.す, もう.し-, さる', 'nói, trình bày; Thân (ngôi thứ 9 hàng Chi) (have the honor to, sign of the monkey, 3-5PM, ninth sign of Chinese zodiac)', '田', 475),
('告', 7, 'N3', 'CÁO, CỐC', 'コク', 'つ.げる', 'bảo cho biết, báo cáo (revelation, tell, inform, announce)', '口', 476),
('呼', 8, 'N3', 'HAO, HÁ, HÔ', 'コ', 'よ.ぶ', 'gọi to (call, call out to, invite)', '口', 477),
('辞', 13, 'N3', 'TỪ', 'ジ', 'や.める, いな.む', 'nói ra thành văn; từ biệt; từ chối (resign, word, term, expression)', '辛', 478),
('和', 8, 'N3', 'HOÀ, HOẠ, HỒ', 'ワ, オ, カ', 'やわ.らぐ, やわ.らげる, なご.む, なご.やか, あ.える', 'cùng, và; trộn lẫn; hoạ theo, hoà theo (thơ, nhạc) (harmony, Japanese style, peace, soften)', '口', 479),
('命', 8, 'N3', 'MỆNH', 'メイ, ミョウ', 'いのち', 'mạng; lời sai khiến (fate, command, decree, destiny)', '口', 480),
('君', 7, 'N3', 'QUÂN', 'クン', 'きみ, -ぎみ', 'chỉ người con trai; vua; chồng (mister, you, ruler, male name suffix)', '口', 481),
('否', 7, 'N3', 'BĨ, BỈ, PHẦU, PHỦ', 'ヒ', 'いな, いや', 'khổ cực; một quẻ trong Kinh Dịch tượng trưng cho vận xấu; không (negate, no, noes, refuse)', '口', 482),
('号', 5, 'N3', 'HIỆU, HÀO', 'ゴウ', 'さけ.ぶ, よびな', 'hiệu (phù hiệu, biển hiệu, ...); làm hiệu, dấu hiệu; gào khóc, kêu gào (nickname, number, item, title)', '口', 483),
('吸', 6, 'N3', 'HẤP', 'キュウ', 'す.う', 'hấp thụ; hút vào (suck, imbibe, inhale, sip)', '口', 484),
('吹', 7, 'N3', 'XUY, XUÝ', 'スイ', 'ふ.く', 'thổi (blow, breathe, puff, emit)', '口', 485),
('鳴', 14, 'N3', 'MINH, Ô', 'メイ', 'な.く, な.る, な.らす', 'hót (chim), gáy (gà) (chirp, cry, bark, sound)', '鳥', 486),
('指', 9, 'N3', 'CHỈ', 'シ', 'ゆび, さ.す, -さ.し', 'ngón tay; chỉ, trỏ (finger, point to, indicate, put into)', '手', 487),
('投', 7, 'N3', 'ĐẦU, ĐẬU', 'トウ', 'な.げる, -な.げ', 'ném, quẳng; đưa vào, bỏ vào; hợp với nhau (throw, discard, abandon, launch into)', '手', 488),
('打', 5, 'N3', 'TÁ, ĐẢ', 'ダ, ダース', 'う.つ, う.ち-, ぶ.つ', 'tá, 12; đánh, đập (strike, hit, knock, pound)', '手', 489),
('押', 8, 'N3', 'ÁP', 'オウ', 'お.す, お.し-, お.っ-, お.さえる, おさ.える', 'cầm cố, nợ, cược, đặt cọc; ký tên, đóng dấu; áp giải (push, stop, check, subdue)', '手', 490),
('招', 8, 'N3', 'CHIÊU, KIÊU, KIỀU, THIÊU, THIỀU', 'ショウ', 'まね.く', 'mời; vẫy tay gọi (beckon, invite, summon, engage)', '手', 491),
('抱', 8, 'N3', 'BÀO, BÃO', 'ホウ', 'だ.く, いだ.く, かか.える', 'ôm ấp, bế; ấp ủ; vừa khít, khớp (embrace, hug, hold in arms)', '手', 492),
('探', 11, 'N3', 'THAM, THÁM', 'タン', 'さぐ.る, さが.す', 'thăm (grope, search, look for)', '手', 493),
('折', 7, 'N3', 'CHIẾT, ĐỀ', 'セツ, シャク', 'お.る, おり, お.り, -お.り, お.れる', 'bẻ gãy; gấp lại, gập lại; lộn nhào (fold, break, fracture, bend)', '手', 494),
('掛', 11, 'N3', 'QUẢI', 'カイ, ケイ', 'か.ける, -か.ける, か.け, -か.け, -が.け, か.かる, -か.かる, -が.かる, か.かり, -が.かり, かかり, -がかり', 'treo lên (hang, suspend, depend, arrive at)', '手', 495),
('捕', 10, 'N3', 'BỔ, BỘ', 'ホ', 'と.らえる, と.らわれる, と.る, とら.える, とら.われる, つか.まえる, つか.まる', 'bắt (catch, capture)', '手', 496),
('受', 8, 'N3', 'THÂU, THỌ, THỤ', 'ジュ', 'う.ける, -う.け, う.かる', 'chịu đựng; được; bị, mắc phải; nhận lấy (accept, undergo, answer (phone), take)', '又', 497),
('反', 4, 'N3', 'PHIÊN, PHIẾN, PHẢN', 'ハン, ホン, タン, ホ', 'そ.る, そ.らす, かえ.す, かえ.る, -かえ.る', 'ngược; sai trái; trở lại; trả lại (anti-)', '又', 498),
('放', 8, 'N3', 'PHÓNG, PHƯƠNG, PHỎNG', 'ホウ', 'はな.す, -っぱな.し, はな.つ, はな.れる, こ.く, ほう.る', 'phóng, phi (ngựa) (set free, release, fire, shoot)', '攴', 499),
('敗', 11, 'N3', 'BẠI', 'ハイ', 'やぶ.れる', 'hỏng, đổ nát; thua, thất bại; phá; ôi, thối, úa, héo (failure, defeat, reversal)', '攴', 500),
('散', 12, 'N3', 'TÁN, TẢN', 'サン', 'ち.る, ち.らす, -ち.らす, ち.らかす, ち.らかる, ち.らばる, ばら, ばら.ける', 'tan nhỏ ra (scatter, disperse, spend, squander)', '攴', 501),
('刻', 8, 'N3', 'HẶC, KHẮC', 'コク', 'きざ.む, きざ.み', 'chạm, khắc; khắc giờ (engrave, cut fine, chop, hash)', '刀', 502),
('破', 10, 'N3', 'PHÁ', 'ハ', 'やぶ.る, やぶ.れる, わ.れる', 'rách nát; phá vỡ, bổ ra (rend, rip, tear, break)', '石', 503),
('処', 5, 'N3', 'XỨ, XỬ', 'ショ', 'ところ, -こ, お.る', 'xử lý, giải quyết, nơi chốn', '几', 504),
('配', 10, 'N3', 'PHỐI', 'ハイ', 'くば.る', 'kết hợp; giao hợp; pha, hoà; phân phối (distribute, spouse, exile, rationing)', '酉', 505),
('争', 6, 'N3', 'TRANH, TRÁNH', 'ソウ', 'あらそ.う, いか.でか', 'tranh giành; bàn luận; sai khác, khác biệt; khuyên bảo; nào, thế nào (contend, dispute, argue)', '亅', 506),
('列', 6, 'N3', 'LIỆT', 'レツ, レ', NULL, 'bày ra; xếp theo hàng ngang (file, row, rank, tier)', '刀', 507),
('殺', 10, 'N3', 'SÁI, SÁT, TÁT, ÁI', 'サツ, サイ, セツ', 'ころ.す, -ごろ.し, そ.ぐ, あや.める', 'giết chết (kill, murder, butcher, slice off)', '殳', 508),
('段', 9, 'N3', 'ĐOÀN, ĐOÁN, ĐOẠN', 'ダン, タン', NULL, 'đoạn, khúc; quãng, khoảng; họ Đoàn (âm Đoàn) (grade, steps, stairs)', '殳', 509),
('選', 15, 'N3', 'SOÁT, TOÁN, TOẢN, TUYẾN, TUYỂN', 'セン', 'えら.ぶ, え.る, よ.る', 'chọn lựa (elect, select, choose, prefer)', '辵', 510),
('進', 11, 'N3', 'TIẾN, TẤN', 'シン', 'すす.む, すす.める', 'đi lên, tiến lên (advance, proceed, progress, promote)', '辵', 511),
('過', 12, 'N3', 'QUA, QUÁ', 'カ', 'す.ぎる, す.ごす, あやま.ち, あやま.つ, よぎ.る, よ.ぎる', 'qua, vượt; hơn, quá; đã từng (overdo, exceed, go beyond, error)', '辵', 512),
('違', 13, 'N3', 'VI, VY', 'イ', 'ちが.う, ちが.い, ちが.える, -ちが.える, たが.う, たが.える', 'không theo, không nghe, không tuân, làm trái; xa nhau (difference, differ)', '辵', 513),
('追', 9, 'N3', 'TRUY, ĐÔI', 'ツイ', 'お.う', 'đuổi theo, truy tìm; truy cứu; hồi tưởng, nhớ lại (chase, drive away, follow, pursue)', '辵', 514),
('退', 9, 'N3', 'THOÁI, THỐI', 'タイ', 'しりぞ.く, しりぞ.ける, ひ.く, の.く, の.ける, ど.く', 'lui, lùi lại (retreat, withdraw, retire, resign)', '辵', 515),
('速', 10, 'N3', 'TỐC', 'ソク', 'はや.い, はや-, はや.める, すみ.やか', 'nhanh chóng; tốc độ (quick, fast)', '辵', 516),
('適', 14, 'N3', 'QUÁT, THÍCH, TRÍCH, ĐÍCH, ĐỊCH', 'テキ', 'かな.う', 'đang lúc (suitable, occasional, rare, qualified)', '辵', 517),
('込', 5, 'N3', 'VU', NULL, '-こ.む, こ.む, こ.み, -こ.み, こ.める', 'đông đúc, chật chội, dồn vào, bao gồm', '辵', 518),
('返', 7, 'N3', 'PHIÊN, PHẢN', 'ヘン', 'かえ.す, -かえ.す, かえ.る, -かえ.る', 'ngược; sai trái; trở lại; trả lại (return, answer, fade, repay)', '辵', 519),
('途', 10, 'N3', 'ĐỒ', 'ト', 'みち', 'đường lối (route, way, road)', '辵', 520),
('遠', 13, 'N3', 'VIẾN, VIỂN, VIỄN', 'エン, オン', 'とお.い', 'xa xôi (distant, far)', '辵', 521),
('逃', 9, 'N3', 'ĐÀO', 'トウ', 'に.げる, に.がす, のが.す, のが.れる', 'bỏ trốn (escape, flee, shirk, evade)', '辵', 522),
('遊', 12, 'N3', 'DU', 'ユウ, ユ', 'あそ.ぶ, あそ.ばす', 'đi chơi (play)', '辵', 523),
('迷', 9, 'N3', 'MÊ', 'メイ', 'まよ.う', 'lạc, mất; mê, say, ham; lầm mê, mê tín; lờ mờ (astray, be perplexed, in doubt, lost)', '辵', 524),
('越', 12, 'N3', 'HOẠT, VIỆT', 'エツ, オツ', 'こ.す, -こ.す, -ご.し, こ.える, -ご.え', 'vượt quá; nước Việt; họ Việt (surpass, cross over, move to, exceed)', '走', 525),
('到', 8, 'N3', 'ĐÁO', 'トウ', 'いた.る', 'đến nơi (arrival, proceed, reach, attain)', '刀', 526),
('戻', 7, 'N3', 'LỆ, LIỆT, LƯ', 'レイ', 'もど.す, もど.る', 'quay trở lại, trả về chỗ cũ, khôi phục', '戶', 527),
('渡', 12, 'N3', 'ĐỘ', 'ト', 'わた.る, -わた.る, わた.す', 'vượt qua; cứu giúp; bến đò (transit, ford, ferry, cross)', '水', 528),
('登', 12, 'N3', 'ĐĂNG', 'トウ, ト, ドウ, ショウ, チョウ', 'のぼ.る, あ.がる', 'lên, leo lên (ascend, climb up)', '癶', 529),
('路', 13, 'N3', 'LẠC, LỘ', 'ロ, ル', '-じ, みち', 'đường đi (path, route, road, distance)', '足', 530),
('内', 4, 'N3', 'NẠP, NỘI', 'ナイ, ダイ', 'うち', 'bên trong (inside, within, between, among)', '冂', 531),
('関', 14, 'N3', 'QUAN', 'カン', 'せき, -ぜき, かか.わる, からくり, かんぬき', 'cửa ải, cửa ô; đóng (cửa); quan hệ, liên quan (connection, barrier, gateway, involve)', '門', 532),
('宅', 6, 'N3', 'TRẠCH', 'タク', NULL, 'nhà ở (home, house, residence, our house)', '宀', 533),
('害', 10, 'N3', 'HẠI, HẠT', 'ガイ', NULL, 'hãm hại; hại, có hại (harm, injury)', '宀', 534),
('寄', 11, 'N3', 'KÍ, KÝ', 'キ', 'よ.る, -よ.り, よ.せる', 'phó thác, gửi (draw near, stop in, bring near, gather)', '宀', 535),
('宿', 11, 'N3', 'TÚ, TÚC', 'シュク', 'やど, やど.る, やど.す', 'trú đêm, ở qua đêm; lưu lại (inn, lodging, relay station, dwell)', '宀', 536),
('寒', 12, 'N3', 'HÀN', 'カン', 'さむ.い', 'lạnh (cold)', '宀', 537),
('客', 9, 'N3', 'KHÁCH', 'キャク, カク', NULL, 'khách, người ngoài (guest, visitor, customer, client)', '宀', 538),
('容', 10, 'N3', 'DONG, DUNG', 'ヨウ', 'い.れる', 'chứa đựng; dáng dấp, hình dong (contain, form, looks)', '宀', 539),
('在', 6, 'N3', 'TẠI', 'ザイ', 'あ.る', 'ở, tại (exist, outskirts, suburbs, located in)', '土', 540),
('庭', 10, 'N3', 'THÍNH, ĐÌNH', 'テイ', 'にわ', 'sân trước (courtyard, garden, yard)', '广', 541),
('居', 8, 'N3', 'CƯ, KY, KÍ, KÝ', 'キョ, コ', 'い.る, -い, お.る', 'ở, cư trú (reside, to be, exist, live with)', '尸', 542),
('窓', 11, 'N3', 'SONG', 'ソウ, ス', 'まど, てんまど, けむだし', 'cửa sổ (window, pane)', '穴', 543),
('園', 13, 'N3', 'VIÊN', 'エン', 'その', 'cái vườn (park, garden, yard, farm)', '囗', 544),
('席', 10, 'N3', 'TỊCH', 'セキ', 'むしろ', 'cái chiếu; chỗ ngồi (seat, mat, occasion, place)', '巾', 545),
('除', 10, 'N3', 'TRỪ', 'ジョ, ジ', 'のぞ.く, -よ.け', 'thềm; loại bỏ, phép trừ (exclude, division (x/3), remove, abolish)', '阜', 546),
('際', 14, 'N3', 'TẾ', 'サイ', 'きわ, -ぎわ', 'bên cạnh, bên bờ, mép, lề; giữa; dịp, lúc, trong khoảng (occasion, side, edge, verge)', '阜', 547),
('限', 9, 'N3', 'HẠN', 'ゲン', 'かぎ.る, かぎ.り, -かぎ.り', 'giới hạn; bậc cửa (limit, restrict, to best of ability)', '阜', 548),
('険', 11, 'N3', 'HIỂM', 'ケン', 'けわ.しい', 'hiểm trở, nguy hiểm, mạo hiểm', '阜', 549),
('突', 8, 'N3', 'GIA, ĐỘT', 'トツ, カ', 'つ.く', 'phá tung; đột ngột, bỗng nhiên; ống khói (stab, protruding, thrust, pierce)', '穴', 550),
('側', 11, 'N3', 'TRẮC', 'ソク', 'かわ, がわ, そば', 'một bên (side, lean, oppose, regret)', '人', 551),
('位', 7, 'N3', 'VỊ', 'イ', 'くらい, ぐらい', 'vị trí (rank, grade, throne, crown)', '人', 552),
('他', 5, 'N3', 'THA, ĐÀ', 'タ', 'ほか', 'nó; khác (other, another, the others)', '人', 553),
('候', 10, 'N3', 'HẬU', 'コウ', 'そうろう', 'thời gian; tình hình, tình trạng; khí hậu; dò ngóng, thăm dò (climate, season, weather, wait for)', '人', 554),
('倒', 10, 'N3', 'ĐÁO, ĐẢO', 'トウ', 'たお.れる, -だお.れ, たお.す, さかさま, さかさ, さかしま', 'lật ngược, đổ, ngã; đổi (overthrow, fall, collapse, drop)', '人', 555),
('彼', 8, 'N3', 'BỈ', 'ヒ', 'かれ, かの, か.の', 'kia, nọ; phía bên kia; đối phương (he, that, the)', '彳', 556),
('御', 12, 'N3', 'NGỮ, NGỰ, NHẠ', 'ギョ, ゴ', 'おん-, お-, み-', 'ngăn lại, chống lại (honorable, manipulate, govern)', '彳', 557),
('礼', 5, 'N3', 'LỄ', 'レイ, ライ', NULL, 'lễ nghi (salute, bow, ceremony, thanks)', '示', 558),
('祖', 9, 'N3', 'TỔ', 'ソ', NULL, 'ông; tổ sư (ancestor, pioneer, founder)', '示', 559),
('老', 6, 'N3', 'LÃO', 'ロウ', 'お.いる, ふ.ける', 'già, nhiều tuổi (old man, old age, grow old)', '老', 560),
('夫', 4, 'N3', 'PHU, PHÙ', 'フ, フウ, ブ', 'おっと, それ', 'chồng; đàn ông; (thán từ dùng để bắt đầu hoặc kết thúc câu) (husband, man)', '大', 561),
('王', 4, 'N3', 'VƯƠNG, VƯỢNG', 'オウ, -ノウ', NULL, 'vua (king, rule, magnate)', '玉', 562),
('師', 10, 'N3', 'SƯ', 'シ', 'いくさ', 'nhiều, đông đúc; sư (gồm 2500 lính); thầy giáo; sư sãi (expert, teacher, master, model)', '巾', 563),
('婦', 11, 'N3', 'PHỤ', 'フ', 'よめ', 'đàn bà; vợ (lady, woman, wife, bride)', '女', 564),
('妻', 8, 'N3', 'THÊ, THẾ', 'サイ', 'つま', 'vợ cả (wife, spouse)', '女', 565),
('娘', 10, 'N3', 'NƯƠNG', 'ジョウ', 'むすめ, こ', 'cô, chị; mẹ (daughter, girl)', '女', 566),
('婚', 11, 'N3', 'HÔN', 'コン', NULL, 'cưới; lễ cưới; bố vợ (marriage)', '女', 567),
('太', 4, 'N3', 'THÁI', 'タイ, タ', 'ふと.い, ふと.る', 'cao, to; rất (plump, thick, big around)', '大', 568),
('偉', 12, 'N3', 'VĨ', 'イ', 'えら.い', 'cao to (admirable, greatness, remarkable, conceited)', '人', 569),
('偶', 11, 'N3', 'NGẪU', 'グウ', 'たま', 'tình cờ; đôi, chẵn; tượng gỗ (accidentally, even number, couple, man & wife)', '人', 570),
('徒', 10, 'N3', 'ĐỒ', 'ト', 'いたずら, あだ', 'đi bộ; không, trống; đồ đệ, học trò (on foot, junior, emptiness, vanity)', '彳', 571),
('身', 7, 'N3', 'QUYÊN, THÂN', 'シン', 'み', 'thân thể (somebody, person, one''s station in life)', '身', 572),
('才', 3, 'N3', 'TÀI', 'サイ', NULL, 'tài năng; mới, vừa mới (genius, years old, cubic shaku)', '手', 573),
('首', 9, 'N3', 'THÚ, THỦ', 'シュ', 'くび', 'thú tội, đầu thú; đầu; chúa, chủ, trùm (neck, counter for songs and poems)', '首', 574),
('頭', 16, 'N3', 'ĐẦU', 'トウ, ズ, ト', 'あたま, かしら, -がしら, かぶり', 'cái đầu (head, counter for large animals)', '頁', 575),
('腹', 13, 'N3', 'PHÚC', 'フク', 'はら', 'bụng (abdomen, belly, stomach)', '肉', 576),
('歯', 12, 'N3', 'XỈ', 'シ', 'よわい, は, よわ.い, よわい.する', 'răng; tuổi tác (tooth, cog)', '止', 577),
('背', 9, 'N3', 'BẮC, BỐI, BỘI', 'ハイ', 'せ, せい, そむ.く, そむ.ける', 'lưng; mặt trái, mặt sau; mu bàn tay; cõng, đeo, địu, khoác; quay lưng lại; làm trái, làm ngược lại (stature, height, back, behind)', '肉', 578),
('髪', 14, 'N3', 'PHÁT', 'ハツ', 'かみ', 'tóc; một phần nghìn của một tấc (hair of the head)', '髟', 579),
('眠', 10, 'N3', 'MIÊN', 'ミン', 'ねむ.る, ねむ.い', 'ngủ (sleep, die, sleepy)', '目', 580),
('疲', 10, 'N3', 'BÌ', 'ヒ', 'つか.れる, -づか.れ, つか.らす', 'mỏi mệt, mệt nhọc (exhausted, tire, weary)', '疒', 581),
('痛', 12, 'N3', 'THỐNG', 'ツウ', 'いた.い, いた.む, いた.ましい, いた.める', 'đau đớn; quá mức (pain, hurt, damage, bruise)', '疒', 582),
('活', 9, 'N3', 'HOẠT, QUẠT', 'カツ', 'い.きる, い.かす, い.ける', 'hoạt động (lively, resuscitation, being helped, living)', '水', 583),
('盗', 11, 'N3', 'ĐẠO', 'トウ', 'ぬす.む, ぬす.み', 'ăm trộm, ăm cắp; kẻ trộm (steal, rob, pilfer)', '皿', 584),
('酒', 10, 'N3', 'TỬU', 'シュ', 'さけ, さか-', 'rượu (sake, alcohol)', '酉', 585),
('杯', 8, 'N3', 'BÔI', 'ハイ', 'さかずき', 'cái cốc, cái chén (counter for cupfuls, wine glass, glass, toast)', '木', 586),
('煙', 13, 'N3', 'YÊN', 'エン', 'けむ.る, けむり, けむ.い', 'khói; thuốc lá (smoke)', '火', 587),
('頂', 11, 'N3', 'ĐÍNH, ĐỈNH', 'チョウ', 'いただ.く, いただき', 'đỉnh đầu; chỗ cao nhất (place on the head, receive, top of head, top)', '頁', 588),
('亡', 3, 'N3', 'VONG, VÔ', 'ボウ, モウ', 'な.い, な.き-, ほろ.びる, ほろ.ぶ, ほろ.ぼす', 'mất đi; chết, mất (deceased, the late, dying, perish)', '亠', 589),
('苦', 8, 'N3', 'CỔ, KHỔ', 'ク', 'くる.しい, -ぐる.しい, くる.しむ, くる.しめる, にが.い, にが.る', 'khổ cực; cố gắng hết sức (suffering, trial, worry, hardship)', '艸', 590),
('夢', 13, 'N3', 'MÔNG, MỘNG', 'ム, ボウ', 'ゆめ, ゆめ.みる, くら.い', 'mơ, mộng, chiêm bao; mơ tưởng, ao ước; họ Mộng (dream, vision, illusion)', '夕', 591),
('回', 6, 'N3', 'HỐI, HỒI', 'カイ, エ', 'まわ.る, -まわ.る, -まわ.り, まわ.す, -まわ.す, まわ.し-, -まわ.し, もとお.る, か.える', 'về; đạo Hồi, Hồi giáo (-times, round, game, revolve)', '囗', 592),
('当', 6, 'N3', 'ĐANG, ĐÁNG, ĐƯƠNG', 'トウ', 'あ.たる, あ.たり, あ.てる, あ.て, まさ.に, まさ.にべし', 'xứng nhau, ngang nhau, tương đương, tương ứng; nên, đáng; thẳng, trực tiếp; đang, đương lúc, khi, hiện thời; chống giữ; đảm đương, gánh vác, làm, lo liệu (hit, right, appropriate, himself)', '彐', 593),
('最', 12, 'N3', 'TỐI', 'サイ, シュ', 'もっと.も, つま', 'cực kỳ, hơn nhất, chót (utmost, most, extreme)', '曰', 594),
('平', 5, 'N3', 'BIỀN, BÌNH', 'ヘイ, ビョウ, ヒョウ', 'たい.ら, たい.らげる, ひら', 'bằng; âm bằng (even, flat, peace)', '干', 595),
('加', 5, 'N3', 'GIA', 'カ', 'くわ.える, くわ.わる', 'thêm vào, tăng thêm (add, addition, increase, join)', '力', 596),
('数', 13, 'N3', 'SÁC, SỐ, SỔ, XÚC', 'スウ, ス, サク, ソク, シュ', 'かず, かぞ.える, しばしば, せ.める, わずらわ.しい', 'số lượng; một vài; đếm; kể ra, nêu ra (number, strength, fate, law)', '攴', 597),
('初', 7, 'N3', 'SƠ', 'ショ', 'はじ.め, はじ.めて, はつ, はつ-, うい-, -そ.める, -ぞ.め', 'lần đầu, vừa mới, bắt đầu (first time, beginning)', '刀', 598),
('共', 6, 'N3', 'CUNG, CỘNG, CỦNG', 'キョウ', 'とも, とも.に, -ども', 'cùng; chung; cộng (together, both, neither, all)', '八', 599),
('予', 4, 'N3', 'DƯ, DỮ', 'ヨ, シャ', 'あらかじ.め', 'ta, tôi (tiếng xưng hô); cho (beforehand, previous, myself, I)', '亅', 600),
('昨', 9, 'N3', 'TẠC', 'サク', NULL, 'hôm qua (yesterday, previous)', '日', 601),
('歳', 13, 'N3', 'TUẾ', 'サイ, セイ', 'とし, とせ, よわい', 'năm; tuổi (year-end, age, occasion, opportunity)', '止', 602),
('常', 11, 'N3', 'THƯỜNG', 'ジョウ', 'つね, とこ-', 'thông thường, bình thường (usual, ordinary, normal, common)', '巾', 603),
('番', 12, 'N3', 'BA, BÀ, PHAN, PHIÊN', 'バン', 'つが.い', 'khoẻ mạnh; phiên, lượt, lần; người Phiên; phấp phới; phiên dịch (turn, number in a series)', '田', 604),
('末', 5, 'N3', 'MẠT', 'マツ, バツ', 'すえ, うら, うれ', 'cuối cùng; ngọn (end, close, tip, powder)', '木', 605),
('程', 12, 'N3', 'TRÌNH', 'テイ', 'ほど, -ほど', 'đường đi, đoạn đường; đo, lường; trật tự (extent, degree, law, formula)', '禾', 606),
('単', 9, 'N3', 'ĐAN, ĐƠN, THIỀN', 'タン', 'ひとえ', 'đơn giản, đơn chiếc, một, đơn vị', '十', 607),
('未', 5, 'N3', 'MÙI, VỊ', 'ミ, ビ', 'いま.だ, ま.だ, ひつじ', 'Mùi (ngôi thứ 8 hàng Chi); chưa (un-, not yet, hitherto, still)', '木', 608),
('更', 7, 'N3', 'CANH, CÁNH', 'コウ', 'さら, さら.に, ふ.ける, ふ.かす', 'canh giờ; càng, hơn (grow late, night watch, sit up late, of course)', '曰', 609),
('暮', 14, 'N3', 'MỘ', 'ボ', 'く.れる, く.らす', 'buổi chiều tối (evening, twilight, season''s end, livelihood)', '日', 610),
('昔', 8, 'N3', 'THÁC, THỐ, TÍCH, TỊCH', 'セキ, シャク', 'むかし', 'xưa, cũ, trước kia; đêm (once upon a time, antiquity, old times)', '日', 611),
('晩', 12, 'N3', 'VÃN', 'バン', NULL, 'buổi chiều (nightfall, night)', '日', 612),
('原', 10, 'N3', 'NGUYÊN, NGUYỆN', 'ゲン', 'はら', 'cánh đồng; gốc, vốn (từ trước) (meadow, original, primitive, field)', '厂', 613),
('流', 10, 'N3', 'LƯU', 'リュウ, ル', 'なが.れる, なが.れ, なが.す, -なが.す', 'dòng nước; trôi, chảy (current, a sink, flow, forfeit)', '水', 614),
('浮', 10, 'N3', 'PHÙ', 'フ', 'う.く, う.かれる, う.かぶ, う.かべる', 'nổi (floating, float, rise to surface)', '水', 615),
('冷', 7, 'N3', 'LÃNH', 'レイ', 'つめ.たい, ひ.える, ひ.や, ひ.ややか, ひ.やす, ひ.やかす, さ.める, さ.ます', 'lạnh lẽo; lặng lẽ (cool, cold (beer, person), chill)', '冫', 616),
('熱', 15, 'N3', 'NHIỆT', 'ネツ', 'あつ.い', 'nóng; bị sốt (heat, temperature, fever, mania)', '火', 617),
('陽', 12, 'N3', 'DƯƠNG', 'ヨウ', 'ひ', 'mặt trời; dương (sunshine, yang principle, positive, male)', '阜', 618),
('光', 6, 'N3', 'QUANG', 'コウ', 'ひか.る, ひかり', 'sáng (ray, light)', '儿', 619),
('石', 5, 'N3', 'THẠCH, ĐẠN', 'セキ, シャク, コク', 'いし', 'đá; tạ (đơn vị đo, bằng 120 cân) (stone)', '石', 620),
('落', 12, 'N3', 'LẠC', 'ラク', 'お.ちる, お.ち, お.とす', 'rơi, rụng; xóm (đơn vị hành chính) (fall, drop, come down, village)', '艸', 621),
('種', 14, 'N3', 'CHÚNG, CHỦNG', 'シュ', 'たね, -ぐさ', 'thóc giống; chủng loại, giống (species, kind, class, variety)', '禾', 622),
('草', 9, 'N3', 'THẢO, TẠO', 'ソウ', 'くさ, くさ-, -ぐさ', 'cỏ, thảo mộc (grass, weeds, herbs, pasture)', '艸', 623),
('畑', 9, 'N3', '-', NULL, 'はた, はたけ, -ばたけ', 'ruộng cạn, nương rẫy trồng trọt (chữ Quốc tự Nhật)', '田', 624),
('馬', 10, 'N3', 'MÃ', 'バ, メ, マ, ボ, モ', 'うま, ま', 'con ngựa (horse)', '馬', 625),
('船', 11, 'N3', 'THUYỀN', 'セン', 'ふね, ふな-', 'cái thuyền (ship, boat)', '舟', 626),
('深', 11, 'N3', 'THÂM', 'シン', 'ふか.い, -ぶか.い, ふか.まる, ふか.める, み-', 'sâu; khuya (đêm) (deep, heighten, intensify, strengthen)', '水', 627),
('消', 10, 'N3', 'TIÊU', 'ショウ', 'き.える, け.す', 'tiêu tan, tiêu biến (extinguish, blow out, turn off, neutralize)', '水', 628),
('然', 12, 'N3', 'NHIÊN', 'ゼン, ネン', 'しか, しか.り, しか.し, さ', 'đúng; thế, vậy; nhưng (sort of thing, so, if so, in that case)', '火', 629),
('市', 5, 'N3', 'THỊ', 'シ', 'いち', 'thị xã; cái chợ (market, city, town)', '巾', 630),
('米', 6, 'N3', 'MỄ', 'ベイ, マイ, メエトル', 'こめ, よね', 'gạo; mét (đơn vị đo chiều dài) (rice, USA, metre)', '米', 631),
('面', 9, 'N3', 'DIỆN, MIẾN', 'メン, ベン', 'おも, おもて, つら', 'mặt; bề mặt; bột gạo, sợi miến (mask, face, features, surface)', '面', 632),
('絵', 12, 'N3', 'HỘI', 'カイ, エ', NULL, 'bức tranh, hội họa, tranh minh họa', '糸', 633),
('緒', 14, 'N3', 'TỰ', 'ショ, チョ', 'お, いとぐち', 'đầu dây, đầu mối (thong, beginning, inception, end)', '糸', 634),
('絶', 12, 'N3', 'TUYỆT', 'ゼツ', 'た.える, た.やす, た.つ', 'tuyệt đối, đứt đoạn, chấm dứt, hết sức', '糸', 635),
('具', 8, 'N3', 'CỤ', 'グ', 'そな.える, つぶさ.に', 'đồ dùng (tool, utensil, means, possess)', '八', 636),
('精', 14, 'N3', 'TINH', 'セイ, ショウ', 'しら.げる, くわ.しい', 'gạo đã giã; tinh tuý (refined, ghost, fairy, energy)', '米', 637),
('箱', 15, 'N3', 'SƯƠNG, TƯƠNG', 'ソウ', 'はこ', 'cái hòm, rương, vali (box, chest, case, bin)', '竹', 638),
('粧', 12, 'N3', 'TRANG', 'ショウ', NULL, 'đồ trang điểm, trang sức (cosmetics, adorn (one''s person))', '米', 639),
('靴', 13, 'N3', 'NGOA', 'カ', 'くつ', 'giày ủng (shoes)', '革', 640),
('演', 14, 'N3', 'DIỄN', 'エン', NULL, 'diễn ra; diễn thuyết, diễn giảng, nói rõ; làm thử, mô phỏng, tập trước (performance, act, play, render)', '水', 641),
('舞', 15, 'N3', 'VŨ', 'ブ', 'ま.う, -ま.う, まい', 'múa (dance, flit, circle, wheel)', '舛', 642),
('球', 11, 'N3', 'CẦU', 'キュウ', 'たま', 'cái khánh bằng ngọc; hình cầu; quả cầu, quả bóng (ball, sphere)', '玉', 643),
('神', 9, 'N3', 'THẦN', 'シン, ジン', 'かみ, かん-, こう-', 'thần linh, thánh (gods, mind, soul)', '示', 644),
('福', 13, 'N3', 'PHÚC', 'フク', NULL, 'phúc, may mắn (blessing, fortune, luck, wealth)', '示', 645),
('声', 7, 'N3', 'THANH', 'セイ, ショウ', 'こえ, こわ-', 'tiếng, âm thanh (voice)', '士', 646),
('類', 18, 'N3', 'LOẠI', 'ルイ', 'たぐ.い', 'chủng loại, loài (sort, kind, variety, class)', '頁', 647),
('曲', 6, 'N3', 'KHÚC', 'キョク', 'ま.がる, ま.げる, くま', 'cong queo; khúc, đoạn (bend, music, melody, composition)', '曰', 648),
('変', 9, 'N3', 'BIẾN', 'ヘン', 'か.わる, か.わり, か.える', 'biến đổi, thay đổi, kỳ lạ, bất thường', '夂', 649),
('対', 7, 'N3', 'ĐỐI', 'タイ, ツイ', 'あいて, こた.える, そろ.い, つれあ.い, なら.ぶ, むか.う', 'đối diện, đối chiếu, đối lập, phản đối, cặp đôi', '寸', 650),
('相', 9, 'N3', 'TƯƠNG, TƯỚNG', 'ソウ, ショウ', 'あい-', 'qua lại lẫn nhau; tự mình xem xét; vẻ mặt, tướng mạo; phụ tá, phụ trợ (inter-, mutual, together, each other)', '目', 651),
('交', 6, 'N3', 'GIAO', 'コウ', 'まじ.わる, まじ.える, ま.じる, まじ.る, ま.ざる, ま.ぜる, -か.う, か.わす, かわ.す, こもごも', 'trao cho, giao cho; tiếp giáp (mingle, mixing, association, coming & going)', '亠', 652),
('引', 4, 'N3', 'DẤN, DẪN', 'イン', 'ひ.く, ひ.ける', 'dương cung; dẫn, dắt; gây ra; dẫn (đơn vị đo, bằng 10 trượng) (pull, tug, jerk, admit)', '弓', 653),
('求', 7, 'N3', 'CẦU', 'キュウ, グ', 'もと.める', 'cầu xin (request, want, wish for, require)', '水', 654),
('置', 13, 'N3', 'TRÍ', 'チ', 'お.く, -お.き', 'đặt, để, bày (placement, put, set, deposit)', '网', 655),
('付', 5, 'N3', 'PHÓ, PHỤ', 'フ', 'つ.ける, -つ.ける, -づ.ける, つ.け, つ.け-, -つ.け, -づ.け, -づけ, つ.く, -づ.く, つ.き, -つ.き, -つき, -づ.き, -づき', 'giao phó (adhere, attach, refer to, append)', '人', 656),
('留', 10, 'N3', 'LƯU', 'リュウ, ル', 'と.める, と.まる, とど.める, とど.まる, るうぶる', 'lưu giữ, ở lại (detain, fasten, halt, stop)', '田', 657),
('負', 9, 'N3', 'PHỤ', 'フ', 'ま.ける, ま.かす, お.う', 'cậy thế, ỷ thế người khác; vác, cõng; làm trái ngược; thua (defeat, negative, -, minus)', '貝', 658),
('失', 5, 'N3', 'THẤT', 'シツ', 'うしな.う, う.せる', 'lỡ, sai lầm; mất (lose, error, fault, disadvantage)', '大', 659),
('賛', 15, 'N3', 'TÁN', 'サン', 'たす.ける, たた.える', 'khen ngợi; văn tán dương công đức; giúp đỡ (approve, praise, title or inscription on picture, assist)', '貝', 660),
('困', 7, 'N3', 'KHỐN', 'コン', 'こま.る', 'khốn cùng, khốn khổ, khốn đốn; vây hãm; mỏi mệt; buồn ngủ; ngủ (quandary, become distressed, annoyed)', '囗', 661),
('存', 6, 'N3', 'TỒN', 'ソン, ゾン', 'ながら.える, あ.る, たも.つ, と.う', 'còn; xét tới; đang, còn (exist, suppose, be aware of, believe)', '子', 662),
('危', 6, 'N3', 'NGUY, QUỴ', 'キ', 'あぶ.ない, あや.うい, あや.ぶむ', 'cao mà không vững; nguy khốn; sao Nguy (một trong Nhị thập bát tú) (dangerous, fear, uneasy)', '卩', 663),
('術', 11, 'N3', 'THUẬT, TOẠI', 'ジュツ', 'すべ', 'kỹ thuật, học thuật, phương pháp (art, technique, skill, means)', '行', 664),
('科', 9, 'N3', 'KHOA', 'カ', NULL, 'khoa, bộ môn; xử tội, kết án; khoa cử, khoa thi; để đầu trần; phần trong một vở tuồng (department, course, section)', '禾', 665),
('形', 7, 'N3', 'HÌNH', 'ケイ, ギョウ', 'かた, -がた, かたち, なり', 'dáng vẻ, hình dáng (shape, form, style)', '彡', 666),
('点', 9, 'N3', 'ĐIỂM', 'テン', 'つ.ける, つ.く, た.てる, さ.す, とぼ.す, とも.す, ぼち', 'điểm, chấm, nốt, giờ (spot, point, mark, speck)', '火', 667),
('参', 8, 'N3', 'SAM, SÂM, TAM, THAM, XAM', 'サン, シン', 'まい.る, まい-, まじわる, みつ', 'tua cờ; cỏ sâm (thứ cỏ quý, lá như bàn tay, hoa trắng, dùng làm thuốc); sao Sâm (một trong Nhị thập bát tú); ba, 3; can dự, tham gia (nonplussed, three (in documents), going, coming)', '厶', 668),
('果', 8, 'N3', 'QUẢ', 'カ', 'は.たす, はた.す, -は.たす, は.てる, -は.てる, は.て', 'quả, trái; quả nhiên; kết quả; nếu (fruit, reward, carry out, achieve)', '木', 669),
('格', 10, 'N3', 'CÁC, CÁCH', 'カク, コウ, キャク, ゴウ', NULL, 'cách thức (status, rank, capacity, character)', '木', 670),
('状', 7, 'N3', 'TRẠNG', 'ジョウ', NULL, 'hình dáng; trạng (người đỗ đầu kỳ thi) (status quo, conditions, circumstances, form)', '犬', 671),
('難', 18, 'N3', 'NA, NAN, NẠN', 'ナン', 'かた.い, -がた.い, むずか.しい, むづか.しい, むつか.しい, -にく.い', 'khó khăn; hoạn nạn (difficult, impossible, trouble, accident)', '隹', 672),
('差', 10, 'N3', 'SAI, SI, SOA, SÁI, TA, THA', 'サ', 'さ.す, さ.し', 'sai khiến; không đều, so le; hiệu số; sai, lỗi, nhầm; khác biệt; ít ỏi, thiếu (distinction, difference, variation, discrepancy)', '工', 673),
('若', 8, 'N3', 'NHÃ, NHƯỢC', 'ジャク, ニャク, ニャ', 'わか.い, わか-, も.しくわ, も.し, も.しくは, ごと.し', 'giống như; nếu (young, if, perhaps, possibly)', '艸', 674),
('美', 9, 'N3', 'MĨ, MỸ', 'ビ, ミ', 'うつく.しい', 'đẹp; nước Mỹ; châu Mỹ (beauty, beautiful)', '羊', 675),
('非', 8, 'N3', 'PHI, PHỈ', 'ヒ', 'あら.ず', 'không phải; châu Phi (un-, mistake, negative, injustice)', '非', 676),
('横', 15, 'N3', 'HOÀNH, HOẠNH, QUÁNG', 'オウ', 'よこ', 'ngang (sideways, side, horizontal, width)', '木', 677),
('様', 14, 'N3', 'DẠNG', 'ヨウ, ショウ', 'さま, さん', 'hình dạng, dáng vẻ; mẫu (Esq., way, manner, situation)', '木', 678),
('良', 7, 'N3', 'LƯƠNG', 'リョウ', 'よ.い, -よ.い, い.い, -い.い', 'hiền lành, tốt (good, pleasing, skilled)', '艮', 679),
('易', 8, 'N3', 'DỊ, DỊCH', 'エキ, イ', 'やさ.しい, やす.い', 'dễ dàng; thay đổi, biến đổi (easy, ready to, simple, fortune-telling)', '日', 680),
('幸', 8, 'N3', 'HẠNH', 'コウ', 'さいわ.い, さち, しあわ.せ', 'may mắn; yêu dấu (happiness, blessing, fortune)', '干', 681),
('等', 12, 'N3', 'ĐẲNG', 'トウ', 'ひと.しい, など, -ら', 'bằng nhau; thứ bậc; chờ đợi (etc., and so forth, class (first), quality)', '竹', 682),
('互', 4, 'N3', 'HỖ', 'ゴ', 'たが.い, かたみ.に', 'lẫn nhau (mutually, reciprocally, together)', '二', 683),
('似', 7, 'N3', 'TỰ, TỰA', 'ジ', 'に.る, ひ.る', 'như, giống như (becoming, resemble, counterfeit, imitate)', '人', 684),
('皆', 9, 'N3', 'GIAI', 'カイ', 'みな, みんな', 'cùng, đồng thời (all, everything)', '白', 685),
('幾', 12, 'N3', 'CƠ, KHỞI, KI, KY, KÍ, KÝ, KỈ, KỲ, KỶ', 'キ', 'いく-, いく.つ, いく.ら', 'hầu như, gần như; bao nhiêu (how many, how much, how far, how long)', '幺', 686);

-- Enrich 14 N3 Kanji whose existing DB meaning is English-only
UPDATE kanji_entries SET meaning = 'đối diện, đối chiếu, đối lập, phản đối, cặp đôi' WHERE character_text = '対' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'sự thật, thực tế, thực lực, đơm quả' WHERE character_text = '実' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'hoàn tất, thanh toán xong, giải quyết, cứu tế' WHERE character_text = '済' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'biến đổi, thay đổi, kỳ lạ, bất thường' WHERE character_text = '変' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'thu thập, thu hoạch, thu nhập, cất gọn vào' WHERE character_text = '収' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'xử lý, giải quyết, nơi chốn' WHERE character_text = '処' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'đơn giản, đơn chiếc, một, đơn vị' WHERE character_text = '単' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'đông đúc, chật chội, dồn vào, bao gồm' WHERE character_text = '込' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'hiểm trở, nguy hiểm, mạo hiểm' WHERE character_text = '険' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'tuyệt đối, đứt đoạn, chấm dứt, hết sức' WHERE character_text = '絶' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'thanh toán, trả tiền, phủi sạch, gạt đi' WHERE character_text = '払' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'quay trở lại, trả về chỗ cũ, khôi phục' WHERE character_text = '戻' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'bức tranh, hội họa, tranh minh họa' WHERE character_text = '絵' AND jlpt_level = 'N3';
UPDATE kanji_entries SET meaning = 'ruộng cạn, nương rẫy trồng trọt (chữ Quốc tự Nhật)' WHERE character_text = '畑' AND jlpt_level = 'N3';

INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 1, 'Chữ 正 (chính đáng) ghép với bộ 攵 (đánh/điều hành) -> điều hành đất nước ngay thẳng là chính trị.', '政治 (せいじ), 政府 (せいふ)' FROM kanji_entries WHERE character_text = '政';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 2, 'Bộ 言 (ngôn) + 義 (nghĩa) -> phát biểu ý kiến thảo luận nghĩa lý trong cuộc họp.', '会議 (かいぎ), 議論 (ぎろん)' FROM kanji_entries WHERE character_text = '議';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 3, 'Bộ 木 (mộc) + 雚 -> quả cân gỗ đo lường công bằng, mở rộng nghĩa thành quyền hạn, quyền lợi.', '権利 (けんり), 政権 (せいけん)' FROM kanji_entries WHERE character_text = '権';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 4, 'Bộ 氵 (thủy) + 去 (khứ) -> pháp luật công bằng phẳng lặng như mặt nước, gạt bỏ cái xấu.', '法律 (ほうりつ), 方法 (ほうほう)' FROM kanji_entries WHERE character_text = '法';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 5, 'Bên trái 𠂒 (cành cây bị tỉa) + bộ 刂 (đao) -> dùng dao cắt gọn khuôn mẫu thành chế độ, quy chế.', '制度 (せいど), 制限 (せいげん)' FROM kanji_entries WHERE character_text = '制';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 6, 'Bộ 氵 (thủy) + 台 (đài) -> trị thủy ngăn nước lụt từ xưa, mở rộng nghĩa thành cai trị và chữa bệnh.', '政治 (せいじ), 治療 (ちりょう)' FROM kanji_entries WHERE character_text = '治';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 7, 'Bộ 者 (người) + 阝 (ấp/vùng đất) -> nơi tụ họp đông đúc dân cư sầm uất chính là đô thị, thủ đô.', '都会 (とかい), 都合 (つごう)' FROM kanji_entries WHERE character_text = '都';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 8, 'Bộ 尸 (mái nhà/cơ thể) + 句 -> căn phòng chuyên trách giải quyết việc công như bưu cục, cục quản lý.', '結局 (けっきょく), 薬局 (やっきょく)' FROM kanji_entries WHERE character_text = '局';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 9, 'Bộ 宀 (mái nhà) + 㠯 -> người ngồi làm việc trong dinh phủ nhà nước chính là quan chức, cơ quan.', '官庁 (かんちょう), 外交官 (がいこうかん)' FROM kanji_entries WHERE character_text = '官';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 10, 'Bộ 夫 (người trưởng thành) + 見 (nhìn) -> thước compa nhìn đo vẽ chuẩn xác làm quy tắc, quy định.', '規則 (きそく), 規定 (きてい)' FROM kanji_entries WHERE character_text = '規';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 11, 'Bộ 宀 (mái nhà) + 祭 (tế lễ) -> đứng dưới mái nhà xem xét cẩn trọng mọi chi tiết là quan sát, cảnh sát.', '警察 (けいさつ), 観察 (かんさつ)' FROM kanji_entries WHERE character_text = '察';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 12, 'Trên 敬 (kính cẩn/thận trọng) + dưới 言 (lời nói) -> cất tiếng nhắc nhở cẩn trọng đề phòng nguy hiểm.', '警察 (けいさつ), 警告 (けいこく)' FROM kanji_entries WHERE character_text = '警';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 13, 'Bộ 犭 (khuyển) + 卩 -> hành vi hung hăng vượt ranh giới chuẩn mực là phạm tội, thủ phạm.', '犯罪 (はんざい), 犯人 (はんにん)' FROM kanji_entries WHERE character_text = '犯';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 14, 'Bộ 罒 (lưới) + 非 (sai trái) -> lưới pháp luật bủa vây kẻ làm điều sai trái gọi là tội lỗi.', '犯罪 (はんざい), 罪悪 (ざいあく)' FROM kanji_entries WHERE character_text = '罪';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 15, 'Bộ 言 (ngôn) + 午 -> cất lời gật đầu đồng ý vào ban trưa là cho phép, tha thứ.', '許可 (きょか), 許す (ゆるす)' FROM kanji_entries WHERE character_text = '許';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 16, 'Nửa chữ 半 (một nửa) + 刂 (đao) -> dùng dao tách đôi rạch ròi đúng sai để phán đoán, xét xử.', '判断 (はんだん), 批判 (ひはん)' FROM kanji_entries WHERE character_text = '判';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 17, 'Ruộng 田 nhô mầm lên trên -> nguyên nhân nảy sinh, căn nguyên của tự do và lý do.', '理由 (りゆう), 自由 (じゆう)' FROM kanji_entries WHERE character_text = '由';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 18, 'Bộ 亻 (nhân đứng) + 壬 (gánh vác) -> người đứng ra gánh vác công việc là đảm nhiệm, trách nhiệm.', '責任 (せきにん), 任せる (まかせる)' FROM kanji_entries WHERE character_text = '任';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 19, 'Trên 朿 (gai nhọn) + dưới 貝 (tiền/tài sản) -> thúc ép đòi nợ nghiêm ngặt, đòi hỏi trách nhiệm.', '責任 (せきにん), 責める (せめる)' FROM kanji_entries WHERE character_text = '責';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 20, 'Khung 囗 bao chữ 大 -> hạt nhân ẩn sâu bên trong chính là nguyên nhân.', '原因 (げんいん), 要因 (よういん)' FROM kanji_entries WHERE character_text = '因';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 21, 'Bộ 氵 (nước) + 夬 (vỡ đê) -> nước dâng phá vỡ bờ ngăn, quyết một lần dứt khoát.', '決定 (けってい), 解決 (かいけつ)' FROM kanji_entries WHERE character_text = '決';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 22, 'Bốn bó tơ bị tách + bộ 斤 (búa rìu) -> vung búa chặt đứt dứt khoát để phán đoán hay từ chối.', '判断 (はんだん), 断る (ことわる)' FROM kanji_entries WHERE character_text = '断';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 23, 'Bộ 宀 (mái nhà) + 寸 (tấc tay) -> bàn tay giữ gìn cẩn thận dưới mái nhà là bảo vệ, tuân thủ.', '守る (まもる), 留守 (るす)' FROM kanji_entries WHERE character_text = '守';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 24, 'Bộ 宀 (mái nhà) + 疋 (bàn chân dừng lại) -> bước vào nhà ổn định chỗ đứng là quyết định, cố định.', '予定 (よてい), 決定 (けってい)' FROM kanji_entries WHERE character_text = '定';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 81, id, 25, 'Bộ 宀 (mái nhà) + 元 (nguyên vẹn) -> ngôi nhà xây xong nguyên vẹn từ đầu tới cuối là hoàn thành.', '完成 (かんせい), 完璧 (かんぺき)' FROM kanji_entries WHERE character_text = '完';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 1, 'Bộ 糸 (sợi tơ) + 圣 -> sợi tơ dọc xuyên suốt thời gian tạo thành kinh nghiệm và kinh tế.', '経済 (けいざい), 経験 (けいけん)' FROM kanji_entries WHERE character_text = '経';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 2, 'Bộ 氵 (thủy) + 斉 -> bắc cầu vượt sông phẳng lặng giải quyết xong xuôi nợ nần, cứu tế.', '経済 (けいざい), 済む (すむ)' FROM kanji_entries WHERE character_text = '済';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 3, 'Trên 次 (kế tiếp) + dưới 貝 (vỏ sò/tiền) -> tích lũy tiền bạc nối tiếp nhau thành vốn liếng, tư liệu.', '資源 (しげん), 資料 (しりょう)' FROM kanji_entries WHERE character_text = '資';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 4, 'Bộ 貝 (tiền bạc) + 才 (tài) -> tiền bạc sinh sôi nhờ tài năng chính là tài sản, tài chính.', '財布 (さいふ), 財産 (ざいさん)' FROM kanji_entries WHERE character_text = '財';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 5, 'Gợi dáng sạp hàng hóa có mái che -> hoạt động mua bán trao đổi thương mại.', '商品 (しょうひん), 商売 (しょうばい)' FROM kanji_entries WHERE character_text = '商';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 6, 'Trên 弗 (tiêu tán) + dưới 貝 (tiền) -> đồng tiền bị phân tán đi chính là chi phí, tiêu dùng.', '費用 (ひよう), 消費税 (しょうひぜい)' FROM kanji_entries WHERE character_text = '費';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 7, 'Trái 丩 + bộ 又 (bàn tay) -> bàn tay gom gọn lại một chỗ là thu hoạch, thu nhập.', '収入 (しゅうにゅう), 吸収 (きゅうしゅう)' FROM kanji_entries WHERE character_text = '収';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 8, 'Bộ 糸 (sợi tơ) + 合 (hợp lại) -> gom tơ cấp đủ cho người cần là cung cấp, trả lương.', '給料 (きゅうりょう), 供給 (きょうきゅう)' FROM kanji_entries WHERE character_text = '給';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 9, 'Bộ 扌 (tay) + 厶 -> dùng tay gạt sạch nợ nần hoặc chi trả tiền bạc.', '払う (はらう), 支払い (しはらい)' FROM kanji_entries WHERE character_text = '払';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 10, 'Trên 分 (chia lẻ) + dưới 貝 (tiền) -> tiền của bị chia năm xẻ bảy ngày càng ít đi -> nghèo khó.', '貧しい (まずしい), 貧富 (ひんぷ)' FROM kanji_entries WHERE character_text = '貧';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 11, 'Bộ 宀 (mái nhà) + 畐 (bình đầy rượu) -> kho chứa dưới mái nhà đầy ắp của cải -> giàu có.', '豊富 (ほうふ), 富士山 (ふじさん)' FROM kanji_entries WHERE character_text = '富';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 12, 'Bộ 亻 (nhân đứng) + 直 (thẳng) -> đối chiếu thẳng mặt người bán mua để định giá trị.', '値段 (ねだん), 価値 (かち)' FROM kanji_entries WHERE character_text = '値';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 13, 'Bên trái 害 + bộ 刂 (đao) -> dùng dao chia nhỏ thành từng phần hay giảm giá chiết khấu.', '割引 (わりびき), 割合 (わりあい)' FROM kanji_entries WHERE character_text = '割';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 14, 'Hai vật cân đối treo hai bên đòn gánh -> hai bên, cả hai phía hoặc tiền tệ xưa.', '両親 (りょうしん), 両方 (りょうほう)' FROM kanji_entries WHERE character_text = '両';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 15, 'Bàn tay trao nâng một món đồ cho người khác -> trao tặng, ban cho.', '与える (あたえる), 給与 (きゅうよ)' FROM kanji_entries WHERE character_text = '与';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 16, 'Bộ 亻 (người) + 共 (cùng nhau) -> dâng lên cung cấp cho tập thể, hoặc trẻ nhỏ đi cùng người lớn.', '子供 (こども), 提供 (ていきょう)' FROM kanji_entries WHERE character_text = '供';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 17, 'Bộ 彳 (bước đi) + 㝵 (tay cầm vỏ sò/tiền) -> bước đi tìm kiếm và nắm được tiền lợi -> đạt được.', '納得 (なっとく), 得意 (とくい)' FROM kanji_entries WHERE character_text = '得';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 18, 'Bộ 耳 (tai) + 又 (tay) -> tay nắm chặt lấy vật mang về (lấy, chọn lựa, giao dịch).', '取る (とる), 取引 (とりひき)' FROM kanji_entries WHERE character_text = '取';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 19, 'Bàn tay cầm cành tre chống đỡ -> chống đỡ, chi nhánh, chi trả.', '支える (ささえる), 支店 (してん)' FROM kanji_entries WHERE character_text = '支';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 20, 'Trên 立 + 厂 + dưới 生 (sinh sôi) -> sinh nở ra của cải vật chất, sản phẩm công nghiệp.', '産業 (さんぎょう), 生産 (せいさん)' FROM kanji_entries WHERE character_text = '産';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 21, 'Bộ 土 (đất) + 曽 (chồng tầng lên) -> đắp thêm đất chồng cao mãi -> gia tăng, tăng thêm.', '増える (ふえる), 増加 (ぞうか)' FROM kanji_entries WHERE character_text = '増';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 22, 'Bộ 氵 (nước) + 𦰩 -> nước tràn đầy hai bên cân bằng -> đầy đủ, thỏa mãn.', '満足 (まんぞく), 満員 (まんいん)' FROM kanji_entries WHERE character_text = '満';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 23, 'Mái che trên cây cối xum xuê -> dư dả vẫn còn thừa ra, phần dư.', '余裕 (よゆう), 余る (あまる)' FROM kanji_entries WHERE character_text = '余';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 82, id, 24, 'Người há miệng thở dài vì thiếu thốn -> thiếu hụt, khiếm khuyết, vắng mặt.', '欠席 (けっせき), 欠点 (けってん)' FROM kanji_entries WHERE character_text = '欠';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 1, 'Bộ 矛 (giáo mác) + 攵 + 力 -> dốc sức làm nhiệm vụ công vụ.', '事務所 (じむしょ), 義務 (ぎむ)' FROM kanji_entries WHERE character_text = '務';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 2, 'Bộ 耳 (nghe) + 音 + 戈 -> người lắng nghe mệnh lệnh giữ chức vụ nghề nghiệp.', '就職 (しゅうしょく), 職業 (しょくぎょう)' FROM kanji_entries WHERE character_text = '職';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 3, 'Bộ 亻 (người) + 動 (chuyển động) -> con người chuyển động tay chân chính là lao động, làm việc.', '働く (はたらく), 労働 (ろうどう)' FROM kanji_entries WHERE character_text = '働';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 4, 'Hai đốm lửa làm sáng đêm + 力 (sức lực) -> bỏ sức lao động vất vả cống hiến.', '苦労 (くろう), 労働 (ろうどう)' FROM kanji_entries WHERE character_text = '労';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 5, 'Bên trái 菫 + bộ 力 -> dốc sức cần cù đi làm mỗi ngày ở công sở.', '通勤 (つうきん), 勤める (つとめる)' FROM kanji_entries WHERE character_text = '勤';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 6, 'Bộ 彳 (bước đi) + 殳 -> đi thực hiện công tác, đóng một vai trò hữu ích.', '役に立つ (やくにたつ), 役割 (やくわり)' FROM kanji_entries WHERE character_text = '役';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 7, 'Bộ 亻 (người) + 系 (dây nối) -> người gắn kết phụ trách một đầu việc hay mối quan hệ.', '関係 (かんけい), 係員 (かかりいん)' FROM kanji_entries WHERE character_text = '係';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 8, 'Bên trái 咅 + 阝 -> tách chia cơ quan lớn thành từng bộ phận, phòng ban nhỏ.', '部屋 (へや), 部長 (ぶちょう)' FROM kanji_entries WHERE character_text = '部';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 9, 'Bộ 糸 (sợi tơ) + 且 -> tết nhiều sợi tơ lại thành tổ đội, nhóm làm việc hay lắp ráp.', '番組 (ばんぐみ), 組織 (そしき)' FROM kanji_entries WHERE character_text = '組';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 10, 'Bộ 亻 (người) + 𤰇 -> người thu xếp đầy đủ trang bị phòng bị sẵn sàng từ trước.', '準備 (じゅんび), 設備 (せつび)' FROM kanji_entries WHERE character_text = '備';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 11, 'Bộ 木 (cây gỗ) + 冓 (giàn khung đan chéo) -> dựng bộ khung gỗ làm kết cấu, xây dựng hay bận tâm.', '構造 (こうぞう), 構う (かまう)' FROM kanji_entries WHERE character_text = '構';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 12, 'Bộ 弋 + 工 -> chuẩn mực công cụ đo đạc tạo thành hình thức, công thức, buổi lễ.', '卒業式 (そつぎょうしき), 正式 (せいしき)' FROM kanji_entries WHERE character_text = '式';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 13, 'Bộ 亻 (người) + 牛 -> tách riêng con vật ra điểm danh từng vụ việc, điều kiện.', '事件 (じけん), 条件 (じょうけん)' FROM kanji_entries WHERE character_text = '件';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 14, 'Bộ 亻 (người) + 列 (hàng lối) -> hàng người làm mẫu chuẩn cho người sau noi theo -> ví dụ, lệ thường.', '例えば (たとえば), 例外 (れいがい)' FROM kanji_entries WHERE character_text = '例';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 15, 'Thanh mác giữ thế đứng vững chắc -> trưởng thành, thành công, hoàn thành.', '成功 (せいこう), 成長 (せいちょう)' FROM kanji_entries WHERE character_text = '成';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 16, 'Bộ 木 (gỗ) + 幾 (bánh răng nhỏ) -> cỗ máy gỗ tinh xảo -> máy móc, cơ hội.', '機会 (きかい), 飛行機 (ひこうき)' FROM kanji_entries WHERE character_text = '機';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 17, 'Bốn phần thân gấu cường tráng -> sức mạnh tràn đầy trở thành năng lực, khả năng.', '能力 (のうりょく), 可能性 (かのうせい)' FROM kanji_entries WHERE character_text = '能';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 18, 'Bộ 宀 (mái nhà) + 貫 -> hoa quả đơm kết đầy nhà -> kết quả thật sự, thực tế.', '現実 (げんじつ), 実力 (じつりょく)' FROM kanji_entries WHERE character_text = '実';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 19, 'Bộ 石 (đá) + 雚 -> cứng chắc như đá tảng, kiểm tra cho chính xác, chắc chắn.', '確認 (かくにん), 正確 (せいかく)' FROM kanji_entries WHERE character_text = '確';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 20, 'Bộ 白 (trắng sáng) + 勺 (muôi) -> chấm trắng chính giữa bia bắn -> mục đích, hậu tố tính từ.', '目的 (もくてき), 具体的 (ぐたいてき)' FROM kanji_entries WHERE character_text = '的';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 21, 'Hai tay 襾 + 女 (phụ nữ) -> giữ chặt phần cốt lõi thiết yếu, cần thiết.', '必要 (ひつよう), 重要 (じゅうよう)' FROM kanji_entries WHERE character_text = '要';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 22, 'Bộ 工 (công việc) + 力 (sức) -> dùng sức làm nên công trạng, thành công.', '成功 (せいこう), 功績 (こうせき)' FROM kanji_entries WHERE character_text = '功';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 23, 'Trên 奴 + dưới 力 -> dồn sức bền bỉ không ngơi nghỉ là nỗ lực.', '努力 (どりょく), 努める (つとめる)' FROM kanji_entries WHERE character_text = '努';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 24, 'Bên trái 且 + 力 -> góp thêm sức nâng lên để trợ giúp, cứu giúp.', '助ける (たすける), 協力・援助 (えんじょ)' FROM kanji_entries WHERE character_text = '助';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 83, id, 25, 'Bộ 月 + 券/力 -> giơ nắm đấm thắng lợi vượt qua đối thủ.', '勝つ (かつ), 優勝 (ゆうしょう)' FROM kanji_entries WHERE character_text = '勝';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 1, 'Trái tim 心 có đường vạch cắt ngang dứt khoát -> tâm niệm nhất định phải thực hiện.', '必要 (ひつよう), 必ず (かならず)' FROM kanji_entries WHERE character_text = '必';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 2, 'Trên 亡 (mất) + dưới 心 (tâm) -> để mất khỏi tâm trí chính là quên mất.', '忘れる (わすれる), 忘年会 (ぼうねんかい)' FROM kanji_entries WHERE character_text = '忘';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 3, 'Bộ 忄 (tâm) + 生 (sinh ra) -> tính nết bẩm sinh từ lúc chào đời -> tính cách, giới tính.', '性格 (せいかく), 女性 (じょせい)' FROM kanji_entries WHERE character_text = '性';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 4, 'Bộ 忄 (tâm) + 青 (trong trẻo) -> tình cảm chân thành và thông tin sự tình.', '情報 (じょうほう), 感情 (かんじょう)' FROM kanji_entries WHERE character_text = '情';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 5, 'Trên 相 (hình ảnh đối diện) + dưới 心 (tâm) -> hình ảnh hiện lên trong tâm trí là suy tưởng, tưởng tượng.', '想像 (そうぞう), 感想 (かんそう)' FROM kanji_entries WHERE character_text = '想';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 6, 'Trên 咸 + dưới 心 (tâm) -> rung động chạm vào trái tim chính là cảm giác, cảm động.', '感動 (かんどう), 感謝 (かんしゃ)' FROM kanji_entries WHERE character_text = '感';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 7, 'Bộ 忄 (tâm) + 貫 (xuyên suốt) -> làm đi làm lại thấm vào tâm thành thói quen, quen thuộc.', '慣れる (なれる), 習慣 (しゅうかん)' FROM kanji_entries WHERE character_text = '慣';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 8, 'Trên 今 (hiện tại) + dưới 心 (tâm) -> điều luôn giữ trong tim ngay lúc này là ý niệm, kỷ niệm.', '記念 (きねん), 残念 (ざんねん)' FROM kanji_entries WHERE character_text = '念';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 9, 'Trên 巩 + dưới 心 (tâm) -> tim đập thình thịch bất an là sợ hãi, kinh khủng.', '恐ろしい (おそろしい), 恐縮 (きょうしゅく)' FROM kanji_entries WHERE character_text = '恐';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 10, 'Trên 自 (mũi/bản thân) + dưới 心 (tim) -> hơi thở nối mũi với tim, cũng chỉ con trai hay nghỉ ngơi.', '呼吸 (こきゅう), 休息 (きゅうそく)' FROM kanji_entries WHERE character_text = '息';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 11, 'Trên 非 (trái ý) + dưới 心 (tim) -> điều trái lòng làm trái tim đau -> buồn bã, bi thương.', '悲しい (かなしい), 悲しむ (かなしむ)' FROM kanji_entries WHERE character_text = '悲';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 12, 'Trên 奴 + dưới 心 (tim) -> lửa bốc trong lòng nổi cơn giận dữ.', '怒る (おこる), 怒り (いかり)' FROM kanji_entries WHERE character_text = '怒';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 13, 'Bộ 忄 (tâm) + 布 (khăn che) -> nỗi sợ sệt bao phủ tâm trí khiến rùng mình.', '怖い (こわい), 恐怖 (きょうふ)' FROM kanji_entries WHERE character_text = '怖';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 14, 'Bộ 耳 (tai) + 心 (tim) -> việc sai làm đỏ tai thẹn lòng -> xấu hổ, sỉ nhục.', '恥ずかしい (はずかしい), 恥 (はじ)' FROM kanji_entries WHERE character_text = '恥';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 15, 'Trái tim 心 ôm ấp dưới mái che 爫 -> tình yêu thương che chở, yêu quý.', '愛情 (あいじょう), 愛する (あいする)' FROM kanji_entries WHERE character_text = '愛';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 16, 'Bộ 忄 (tâm) + 亡 (mất) -> tâm trí bận rộn túi bụi đến quên cả bản thân.', '忙しい (いそがしい), 多忙 (たぼう)' FROM kanji_entries WHERE character_text = '忙';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 17, 'Bộ 學 thu gọn + 見 (thấy) -> nhìn hiểu thông suốt trong đầu -> ghi nhớ, cảm giác, thức tỉnh.', '覚える (おぼえる), 感覚 (かんかく)' FROM kanji_entries WHERE character_text = '覚';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 18, 'Bên trái 雚 + bộ 見 (nhìn) -> phóng tầm mắt nhìn bao quát chăm chú -> quan sát, tham quan.', '観光 (かんこう), 観察 (かんさつ)' FROM kanji_entries WHERE character_text = '観';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 19, 'Bộ 言 (lời nói) + 忍 (kiên nhẫn) -> kiên nhẫn lắng nghe rồi thừa nhận, công nhận.', '確認 (かくにん), 認める (みとめる)' FROM kanji_entries WHERE character_text = '認';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 20, 'Người ngoái nhìn phân vân ngã rẽ -> nghi ngờ, câu hỏi nghi vấn.', '疑問 (ぎもん), 疑う (うたがう)' FROM kanji_entries WHERE character_text = '疑';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 21, 'Bộ 亻 (người) + 言 (lời nói) -> lời nói của người đáng tin giữ chữ tín -> tin tưởng.', '信じる (しんじる), 自信 (じしん)' FROM kanji_entries WHERE character_text = '信';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 22, 'Người ngóng trông ánh trăng dưới đất -> mong ước, hy vọng, triển vọng.', '希望 (きぼう), 望む (のぞむ)' FROM kanji_entries WHERE character_text = '望';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 23, 'Bên trái 原 (gốc rễ) + 頁 (cái đầu) -> cúi đầu thành tâm mong cầu, nguyện vọng.', 'お願い (おねがい), 願う (ねがう)' FROM kanji_entries WHERE character_text = '願';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 24, 'Miệng cười bên trống nhạc lễ hội -> vui sướng, hoan hỉ.', '喜ぶ (よろこぶ), 喜び (よろこび)' FROM kanji_entries WHERE character_text = '喜';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 84, id, 25, 'Bên trái 谷 (thung lũng trống) + 欠 (há miệng) -> thung lũng há miệng khao khát mong muốn, tham vọng.', '欲しい (ほしい), 意欲 (いよく)' FROM kanji_entries WHERE character_text = '欲';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 1, 'Bộ 言 (ngôn) + 帝 -> xem xét thấu đáo sự thật để buông bỏ, từ bỏ.', '諦める (あきらめる), 諦め (あきらめ)' FROM kanji_entries WHERE character_text = '諦';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 2, 'Bộ 言 (ngôn) + 己 (tự mình) -> tự tay viết lời ghi chép lại thành ký ức, bài báo.', '記事 (きじ), 記憶 (きおく)' FROM kanji_entries WHERE character_text = '記';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 3, 'Bộ 言 (ngôn) + 兌 -> mở lòng nói cho người khác hiểu rõ -> giải thích, thuyết phục.', '説明 (せつめい), 説得 (せっとく)' FROM kanji_entries WHERE character_text = '説';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 4, 'Bộ 言 (ngôn) + 呉 -> nói nhầm lời dẫn đến hiểu lầm, sai sót.', '誤解 (ごかい), 誤字 (ごじ)' FROM kanji_entries WHERE character_text = '誤';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 5, 'Bộ 言 (ngôn) + 侖 -> sắp xếp lời nói có thứ tự logic để bàn luận, viết luận văn.', '議論 (ぎろん), 論文 (ろんぶん)' FROM kanji_entries WHERE character_text = '論';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 6, 'Bộ 言 (ngôn) + 炎 (ngọn lửa) -> nói chuyện rôm rả nồng nhiệt như lửa -> bàn bạc, tư vấn.', '相談 (そうだん), 冗談 (じょうだん)' FROM kanji_entries WHERE character_text = '談';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 7, 'Bộ 言 (ngôn) + 音 + 戈 -> phân biệt rõ lời lẽ và kiến thức thành tri thức, nhận thức.', '知識 (ちしき), 意識 (いしき)' FROM kanji_entries WHERE character_text = '識';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 8, 'Bộ 言 (ngôn) + 方 (phương) -> đi tới từng phương hỏi thăm, ghé thăm.', '訪問 (ほうもん), 訪れる (おとずれる)' FROM kanji_entries WHERE character_text = '訪';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 9, 'Hai tay cung kính đưa lên trình báo -> thưa bẩm, đăng ký (khiêm nhường).', '申し込む (もうしこむ), 申し訳ない (もうしわけない)' FROM kanji_entries WHERE character_text = '申';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 10, 'Bò kêu báo hiệu cho miệng trên cao -> thông báo, báo cáo.', '報告 (ほうこく), 広告 (こうこく)' FROM kanji_entries WHERE character_text = '告';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 11, 'Bộ 口 (miệng) + 乎 -> mở miệng cất tiếng gọi ai đó lại gần hoặc hít thở ra.', '呼ぶ (よぶ), 呼吸 (こきゅう)' FROM kanji_entries WHERE character_text = '呼';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 12, 'Bên phải 卩 + 又 nắm người phạm -> báo tin tức kết quả, đền đáp.', '情報 (じょうほう), 天気予報 (てんきよほう)' FROM kanji_entries WHERE character_text = '報';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 13, 'Bộ 亻 (người) + 云 -> người đi nối bước truyền tin, truyền đạt văn hóa.', '伝える (つたえる), 伝統 (でんとう)' FROM kanji_entries WHERE character_text = '伝';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 14, 'Lập trường lý lẽ ở tòa án -> từ ngữ, cuốn từ điển hoặc từ chức.', '辞書 (じしょ), 辞める (やめる)' FROM kanji_entries WHERE character_text = '辞';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 15, 'Cây lúa 禾 + miệng 口 ăn no đủ -> hòa thuận, hòa bình, phong cách Nhật Bản.', '平和 (へいわ), 和食 (わしょく)' FROM kanji_entries WHERE character_text = '和';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 16, 'Nắp và hộp khép khớp miệng với nhau -> vừa vặn, phù hợp, gặp gỡ.', '合格 (ごうかく), 場合 (ばあい)' FROM kanji_entries WHERE character_text = '合';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 17, 'Cửa sổ nhỏ trên tường hướng ra ngoài -> quay hướng về, đối diện.', '向かう (むかう), 傾向 (けいこう)' FROM kanji_entries WHERE character_text = '向';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 18, 'Mái che + lệnh khớp + miệng -> mệnh lệnh tối cao và sinh mệnh con người.', '命 (いのち), 命令 (めいれい)' FROM kanji_entries WHERE character_text = '命';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 19, 'Tay cầm quyền trượng + miệng ban lệnh -> bậc quân vương; trong đời thường gọi thân mật "cậu/bạn".', '君 (きみ), 〜君 (くん)' FROM kanji_entries WHERE character_text = '君';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 20, 'Chữ 不 (không) + 口 (miệng) -> miệng nói không đồng ý -> phủ nhận, đồng ý hay không.', '否定 (ひてい), 賛否 (さんぴ)' FROM kanji_entries WHERE character_text = '否';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 21, 'Miệng 口 cất tiếng vang trên ký hiệu -> số hiệu, tên hiệu, tiếng còi hiệu.', '番号 (ばんごう), 信号 (しんごう)' FROM kanji_entries WHERE character_text = '号';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 22, 'Bộ 口 (miệng) + 及 -> dùng miệng kéo không khí hoặc nước vào trong là hít vào, hút.', '吸う (すう), 呼吸 (こきゅう)' FROM kanji_entries WHERE character_text = '吸';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 23, 'Bộ 口 (miệng) + 欠 (thở mạnh) -> há miệng thổi luồng khí ra ngoài (gió thổi, thổi sáo).', '吹く (ふく), 吹き飛ばす (ふきとばす)' FROM kanji_entries WHERE character_text = '吹';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 85, id, 24, 'Bộ 口 (miệng) + 鳥 (chim) -> chim hót, thú kêu hoặc chuông đồng hồ reo vang.', '鳴く (なく), 鳴る (なる)' FROM kanji_entries WHERE character_text = '鳴';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 1, 'Bộ 扌 (tay) + 旨 -> ngón tay đưa lên chỉ dẫn phương hướng hoặc ra chỉ thị.', '指 (ゆび), 指示 (しじ)' FROM kanji_entries WHERE character_text = '指';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 2, 'Bộ 扌 (tay) + 友 -> dùng tay rút nhổ bật gốc ra ngoài.', '抜く (ぬく), 手を抜く (てをぬく)' FROM kanji_entries WHERE character_text = '抜';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 3, 'Bộ 扌 (tay) + 殳 -> vung tay ném quả bóng hoặc bỏ phiếu, đầu tư.', '投げる (なげる), 投票 (とうひょう)' FROM kanji_entries WHERE character_text = '投';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 4, 'Bộ 扌 (tay) + 丁 (đinh) -> dùng tay đóng đinh -> đánh bóng, gõ phím.', '打つ (うつ), 打ち合わせ (うちあわせ)' FROM kanji_entries WHERE character_text = '打';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 5, 'Bộ 扌 (tay) + 甲 -> đặt tay ấn mạnh xuống nút hoặc đẩy cánh cửa ra.', '押す (おす), 押さえる (おさえる)' FROM kanji_entries WHERE character_text = '押';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 6, 'Bộ 扌 (tay) + 召 -> vẫy tay mời gọi khách quý tới dự tiệc.', '招待 (しょうたい), 招く (まねく)' FROM kanji_entries WHERE character_text = '招';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 7, 'Bộ 扌 (tay) + 包 (gói gọn) -> vòng hai tay ôm trọn vào lòng hay ôm nỗi lo.', '抱く (だく), 抱える (かかえる)' FROM kanji_entries WHERE character_text = '抱';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 8, 'Bộ 扌 (tay) + 罙 (hang sâu) -> thò tay sờ tìm vật mất trong hang sâu -> tìm kiếm, thám hiểm.', '探す (さがす), 探る (さぐる)' FROM kanji_entries WHERE character_text = '探';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 9, 'Bộ 扌 (tay) + 斤 (rìu) -> dùng tay bẻ gãy cành hoặc gấp gọn tờ giấy.', '折る (おる), 折れる (おれる)' FROM kanji_entries WHERE character_text = '折';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 10, 'Bộ 扌 (tay) + 圭 -> tay treo vật lên móc, gọi điện, đeo kính hay tốn công.', '掛ける (かける), 掛かる (かかる)' FROM kanji_entries WHERE character_text = '掛';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 11, 'Bộ 扌 (tay) + 甫 -> vươn tay tóm bắt giữ chặt lại.', '捕まえる (つかまえる), 逮捕 (たいほ)' FROM kanji_entries WHERE character_text = '捕';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 12, 'Hai bàn tay trên dưới chuyển đồ cho nhau -> đón nhận, tiếp nhận, dự thi.', '受ける (うける), 受付 (うけつけ)' FROM kanji_entries WHERE character_text = '受';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 13, 'Sườn dốc và bàn tay lật úp -> lật ngược lại thành phản đối, phản xạ.', '反対 (はんたい), 反面 (はんめん)' FROM kanji_entries WHERE character_text = '反';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 14, 'Bộ 方 + 攵 (vung tay) -> buông tay thả ra tự do hoặc phát thanh.', '放送 (ほうそう), 放っておく (ほうっておく)' FROM kanji_entries WHERE character_text = '放';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 15, 'Bộ 貝 (tài sản) + 攵 -> tài sản tan nát bị đánh bại -> thất bại, thua cuộc.', '失敗 (しっぱい), 敗れる (やぶれる)' FROM kanji_entries WHERE character_text = '敗';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 16, 'Dùng tay tách đều sợi mây -> tản ra, đi dạo, làm rơi vãi.', '散歩 (さんぽ), 散らかる (ちらかる)' FROM kanji_entries WHERE character_text = '散';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 17, 'Chữ 亥 + 刂 (dao) -> dùng dao khắc chữ lên gỗ, chỉ thời khắc đúng giờ.', '彫刻 (ちょうこく), 時刻 (じこく)' FROM kanji_entries WHERE character_text = '刻';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 18, 'Bộ 石 (đá) + 皮 (da) -> đá đập rách lớp vỏ ngoài -> xé rách, phá vỡ.', '破る (やぶる), 破れる (やぶれる)' FROM kanji_entries WHERE character_text = '破';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 19, 'Ghế ngồi và bàn chân dừng xử trí -> xử lý tình huống, nơi chốn.', '対処 (たいしょ), 処理 (しょり)' FROM kanji_entries WHERE character_text = '処';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 20, 'Bộ 酉 (bình rượu) + 己 -> rót rượu phân chia đều cho mọi bàn -> phân phát, lo lắng.', '心配 (しんぱい), 配達 (はいたつ)' FROM kanji_entries WHERE character_text = '配';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 21, 'Hai bàn tay tranh giành nhau một cây gậy -> tranh cãi, cạnh tranh.', '競争 (きょうそう), 戦争 (せんそう)' FROM kanji_entries WHERE character_text = '争';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 22, 'Xương tách đứng ngay ngắn cạnh dao 刂 -> xếp thành hàng ngay ngắn.', '行列 (ぎょうれつ), 列車 (れっしゃ)' FROM kanji_entries WHERE character_text = '列';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 23, 'Cây cối bị đánh đổ bằng búa -> giết hại (dùng nhiều trong tin tức hình sự).', '殺す (ころす), 殺人 (さつじん)' FROM kanji_entries WHERE character_text = '殺';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 86, id, 24, 'Từng bậc đá chênh chếch từ dưới lên -> bậc thang, giai đoạn, đoạn văn.', '階段 (かいだん), 普段 (ふだん)' FROM kanji_entries WHERE character_text = '段';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 1, 'Bộ 辶 (đi) + 巽 -> đi lựa kỹ mới chọn ra người giỏi -> lựa chọn, tuyển chọn.', '選ぶ (えらぶ), 選挙 (せんきょ)' FROM kanji_entries WHERE character_text = '選';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 2, 'Bộ 辶 (bước đi) + 隹 (con chim) -> chim bay thẳng về trước không lùi -> tiến lên, tiến bộ.', '進む (すすむ), 進歩 (しんぽ)' FROM kanji_entries WHERE character_text = '進';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 3, 'Bộ 辶 (đi) + 車 (xe) -> đoàn xe nối đuôi nhau chạy liên tiếp -> liên lạc, dẫn đi.', '連絡 (れんらく), 連れる (つれる)' FROM kanji_entries WHERE character_text = '連';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 4, 'Bộ 辶 (đi) + 犀 -> bước đi chậm chạp như tê giác -> muộn, chậm trễ.', '遅れる (おくれる), 遅刻 (ちこく)' FROM kanji_entries WHERE character_text = '遅';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 5, 'Bộ 辶 (đi) + 咼 -> bước đi lướt qua giới hạn -> vượt quá, đi quá bến, quá khứ.', '過ぎる (すぎる), 乗り過ごす (のりすごす)' FROM kanji_entries WHERE character_text = '過';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 6, 'Bộ 辶 (đi) + 韋 -> đi lệch khỏi tuyến đường chung -> khác biệt, sai lầm, vi phạm.', '違う (ちがう), 違反 (いはん)' FROM kanji_entries WHERE character_text = '違';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 7, 'Bộ 辶 (đi) + 𠂤 -> rảo bước chạy đuổi theo phía sau.', '追う (おう), 追いつく (おいつく)' FROM kanji_entries WHERE character_text = '追';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 8, 'Bộ 辶 (đi) + 艮 -> quay gót rút lui về phía sau -> thoái lui, nghỉ hưu, xuất viện.', '退院 (たいいん), 退職 (たいしょく)' FROM kanji_entries WHERE character_text = '退';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 9, 'Bộ 辶 (đi) + 束 -> đi nhanh vùn vụt như mũi tên bó gọn -> nhanh chóng, tốc độ.', '速い (はやい), 高速道路 (こうそくどうろ)' FROM kanji_entries WHERE character_text = '速';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 10, 'Bộ 辶 (đi) + 啇 -> bước đi tìm đúng vị trí phù hợp nhất -> thích hợp, thoải mái.', '適当 (てきとう), 快適 (かいてき)' FROM kanji_entries WHERE character_text = '適';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 11, 'Bộ 辶 (đi) + 入 (vào) -> dòng người bước dồn vào trong -> đông đúc, nhét vào.', '混み合う・込む (こむ), 申し込む (もうしこむ)' FROM kanji_entries WHERE character_text = '込';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 12, 'Bộ 辶 (đi) + 反 (ngược lại) -> đi quay ngược lại chỗ cũ -> trả lại, hồi âm.', '返す (かえす), 返事 (へんじ)' FROM kanji_entries WHERE character_text = '返';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 13, 'Bộ 辶 (đi) + 余 -> quãng đường còn dư phía trước -> dọc đường, nửa chừng.', '途中 (とちゅう), 用途 (ようと)' FROM kanji_entries WHERE character_text = '途';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 14, 'Bộ 辶 (đi) + 袁 (áo dài) -> con đường đi dài dằng dặc xa xôi.', '遠い (とおい), 遠慮 (えんりょ)' FROM kanji_entries WHERE character_text = '遠';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 15, 'Bộ 辶 (đi) + 兆 -> thấy điềm nguy liền chạy trốn thoát thân.', '逃げる (にげる), 逃がす (にがす)' FROM kanji_entries WHERE character_text = '逃';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 16, 'Bộ 辶 (đi) + 斿 (cờ bay) -> đi dong chơi khắp nơi dưới lá cờ hội -> vui chơi.', '遊ぶ (あそぶ), 遊園地 (ゆうえんち)' FROM kanji_entries WHERE character_text = '遊';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 17, 'Bộ 辶 (đi) + 米 (hạt gạo) -> đi rơi vãi gạo khắp hướng không biết đường về -> lạc lối, phân vân.', '迷う (まよう), 迷子 (まいご)' FROM kanji_entries WHERE character_text = '迷';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 18, 'Bộ 走 (chạy) + 戉 -> sải bước chạy nhảy vượt qua rào cản.', '越える (こえる), 引っ越し (ひっこし)' FROM kanji_entries WHERE character_text = '越';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 19, 'Đến 至 + 刂 (dao) -> mũi tên bay vút chạm đúng đích -> đến nơi, tới bến.', '到着 (とうちゃく), 到達 (とうたつ)' FROM kanji_entries WHERE character_text = '到';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 20, 'Bộ 戸 (cửa) + 大 -> quay người mở cửa bước ngược trở về vị trí cũ.', '戻る (もどる), 戻す (もどす)' FROM kanji_entries WHERE character_text = '戻';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 21, 'Người đứng cao trên cây -> bước lên lưng ngựa, lên tàu xe.', '乗る (のる), 乗り換え (のりかえ)' FROM kanji_entries WHERE character_text = '乗';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 22, 'Đôi cánh xòe rộng vút lên bầu trời -> bay lượn, nhảy vọt.', '飛ぶ (とぶ), 飛行機 (ひこうき)' FROM kanji_entries WHERE character_text = '飛';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 23, 'Bộ 氵 (nước) + 度 -> băng qua dòng nước rộng từ bờ này sang bờ kia -> băng qua, trao tay.', '渡る (わたる), 渡す (わたす)' FROM kanji_entries WHERE character_text = '渡';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 24, 'Đôi chân 癶 bước đều lên bệ đá 豆 -> leo núi, đăng ký.', '登る (のぼる), 登山 (とざん)' FROM kanji_entries WHERE character_text = '登';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 87, id, 25, 'Bộ 足 (chân) + 各 -> lối mòn dưới bàn chân đi mãi thành con đường.', '道路 (どうろ), 通路 (つうろ)' FROM kanji_entries WHERE character_text = '路';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 1, 'Khung 冂 che chở người 入 ở bên trong -> nội bộ, bên trong.', '内容 (ないよう), 国内 (こくない)' FROM kanji_entries WHERE character_text = '内';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 2, 'Cánh cửa 門 có chốt cài ngang -> cửa ải then chốt, liên quan mật thiết.', '関係 (かんけい), 関心 (かんしん)' FROM kanji_entries WHERE character_text = '関';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 3, 'Cánh cửa 門 đóng chốt才 lại -> đóng cửa, khép kín.', '閉める (しめる), 閉店 (へいてん)' FROM kanji_entries WHERE character_text = '閉';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 4, 'Bộ 宀 (mái nhà) + 乇 -> nơi nương tựa ấm cúng gọi là nhà ở, tư gia.', 'お宅 (おたく), 自宅 (じたく)' FROM kanji_entries WHERE character_text = '宅';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 5, 'Dưới mái nhà 宀 có miệng ẩu đả cắt nhau -> tai hại, thiệt hại.', '被害 (ひがい), 災害 (さいがい)' FROM kanji_entries WHERE character_text = '害';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 6, 'Bộ 宀 (mái nhà) + 奇 -> ghé bước vào mái nhà nghỉ nhờ -> ghé qua, gửi gắm.', '寄る (よる), 立ち寄る (たちよる)' FROM kanji_entries WHERE character_text = '寄';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 7, 'Mái nhà 宀 có trăm 百 người亻 trú ngụ -> quán trọ qua đêm, bài tập về nhà.', '宿題 (しゅくだい), 宿泊 (しゅくはく)' FROM kanji_entries WHERE character_text = '宿';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 8, 'Dưới mái nhà 宀 rơm rạ + hai chấm băng 冫 -> cái lạnh rét buốt mùa đông.', '寒い (さむい), 寒気 (かんき)' FROM kanji_entries WHERE character_text = '寒';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 9, 'Dưới mái nhà 宀 có giường 爿 và tay vuốt mắt -> nằm xuống giường ngủ.', '寝る (ねる), 昼寝 (ひるね)' FROM kanji_entries WHERE character_text = '寝';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 10, 'Mái nhà 宀 đón bước chân 各 từ xa tới -> vị khách, hành khách.', 'お客さん (おきゃくさん), 観光客 (かんこうきゃく)' FROM kanji_entries WHERE character_text = '客';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 11, 'Mái nhà 宀 rộng như thung lũng 谷 -> chứa đựng rộng rãi, dung nhan, nội dung.', '内容 (ないよう), 容易 (ようい)' FROM kanji_entries WHERE character_text = '容';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 12, 'Đất 土 mọc mầm cỏ tồn tại bền vững -> tồn tại, có mặt hiện tại.', '現在 (げんざい), 存在 (そんざい)' FROM kanji_entries WHERE character_text = '在';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 13, 'Mái hiên 广 mở ra sân đình bằng phẳng -> sân vườn, gia đình.', '家庭 (かてい), 庭 (にわ)' FROM kanji_entries WHERE character_text = '庭';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 14, 'Dưới mái 尸 ngồi thẳng thoải mái -> cư trú, hiện diện, quán nhậu.', '居酒屋 (いざかや), 居間 (いま)' FROM kanji_entries WHERE character_text = '居';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 15, 'Bộ 穴 (hang hốc) + 囱 + 心 -> ô cửa mở sáng trên tường nhà -> cửa sổ.', '窓 (まど), 窓口 (まどぐち)' FROM kanji_entries WHERE character_text = '窓';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 16, 'Vòng tường bao 囗 trồng cây quanh sân -> công viên, vườn bách thảo.', '公園 (こうえん), 幼稚園 (ようちえん)' FROM kanji_entries WHERE character_text = '園';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 17, 'Mái che 广 trải tấm vải 巾 làm chỗ ngồi -> ghế ngồi, chỗ tham dự.', '指定席 (していせき), 出席 (しゅっせき)' FROM kanji_entries WHERE character_text = '席';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 18, 'Bộ 氵 (nước) + 巷 -> con đường thủy thuyền bè cập bến -> bến cảng, sân bay.', '港 (みなと), 空港 (くうこう)' FROM kanji_entries WHERE character_text = '港';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 19, 'Bậc thềm 阝 dọn bớt đi phần thừa -> loại bỏ, trừ đi, quét dọn.', '掃除 (そうじ), 除く (のぞく)' FROM kanji_entries WHERE character_text = '除';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 20, 'Bậc thềm 阝 giao nhau bên lễ hội 祭 -> đường biên, dịp lúc, quốc tế.', '国際 (こくさい), 実際 (じっさい)' FROM kanji_entries WHERE character_text = '際';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 21, 'Bậc thềm 阝 và đôi chân đi xuống dốc -> bước xuống xe, mưa rơi.', '降りる (おりる), 降る (ふる)' FROM kanji_entries WHERE character_text = '降';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 22, 'Bậc thềm 阝 ngăn đôi ánh mắt dừng lại -> giới hạn, hạn mức.', '制限 (せいげん), 期限 (きげん)' FROM kanji_entries WHERE character_text = '限';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 23, 'Vách đá dốc 阝 dựng đứng -> vách núi hiểm trở, nguy hiểm.', '危険 (きけん), 保険 (ほけん)' FROM kanji_entries WHERE character_text = '険';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 88, id, 24, 'Chú chó 犬 lao vọt ra khỏi hang 穴 -> đột nhiên, đâm sầm bất ngờ.', '突然 (とつぜん), 衝突 (しょうとつ)' FROM kanji_entries WHERE character_text = '突';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 1, 'Bộ 亻 (người) + 則 -> đứng ở một phía bên cạnh làm cạnh sườn, phía bên.', '左側 (ひだりがわ), 両側 (りょうがわ)' FROM kanji_entries WHERE character_text = '側';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 2, 'Bộ 亻 (người) + 立 (đứng) -> vị trí đứng của con người -> vị trí, thứ hạng, cỡ khoảng.', '位置 (いち), 単位 (たんい)' FROM kanji_entries WHERE character_text = '位';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 3, 'Bộ 亻 (người) + 也 -> người khác ngoài bản thân mình.', 'その他 (そのた), 他人 (たにん)' FROM kanji_entries WHERE character_text = '他';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 4, 'Bộ 亻 (người) + 侯 -> người đứng canh quan sát thời tiết -> khí hậu, ứng cử viên.', '気候 (きこう), 天候 (てんこう)' FROM kanji_entries WHERE character_text = '候';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 5, 'Bộ 亻 (người) + 到 -> ngã gục chạm mặt đất -> ngã đổ, đánh đổ, phiền phức.', '倒れる (たおれる), 面倒 (めんどう)' FROM kanji_entries WHERE character_text = '倒';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 6, 'Bộ 彳 (bước) + 皮 -> người đứng đằng kia xa xa -> anh ấy, bạn trai, bọn họ.', '彼 (かれ), 彼女 (かのじょ)' FROM kanji_entries WHERE character_text = '彼';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 7, 'Bộ 彳 (bước) + 卸 -> điều khiển xe ngựa tôn kính -> tiền tố kính ngữ quý vị.', '御飯 (ごはん), 御礼 (おれい)' FROM kanji_entries WHERE character_text = '御';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 8, 'Bộ 礻 (thần) + 乚 -> người cúi đầu dâng lễ bày tỏ lòng tôn kính -> lễ nghi, lời cảm ơn.', 'お礼 (おれい), 礼儀 (れいぎ)' FROM kanji_entries WHERE character_text = '礼';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 9, 'Bộ 礻 (thần/tổ tiên) + 且 -> bàn thờ tổ tiên -> ông bà tổ tiên.', '祖父 (そふ), 祖先 (そせん)' FROM kanji_entries WHERE character_text = '祖';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 10, 'Người cao tuổi chống gậy dài tóc bạc -> già cả, người cao tuổi.', '老人 (ろうじん), 老後 (ろうご)' FROM kanji_entries WHERE character_text = '老';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 11, 'Chữ 大 (lớn) thêm nét cài trâm trên đầu -> người đàn ông trưởng thành, người chồng.', '夫婦 (ふうふ), 工夫 (くふう)' FROM kanji_entries WHERE character_text = '夫';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 12, 'Ba nét ngang Trời-Người-Đất nối bởi một trục dọc -> vị vua đứng đầu trị vì.', '王子 (おうじ), 国王 (こくおう)' FROM kanji_entries WHERE character_text = '王';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 13, 'Người cầm cờ hiệu chỉ huy ở đô thị -> bậc thầy, bác sĩ, giáo sư, đầu bếp.', '教師 (きょうし), 医師 (いし)' FROM kanji_entries WHERE character_text = '師';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 14, 'Bộ 女 (phụ nữ) + 帚 (chổi) -> người phụ nữ quán xuyến gia đình -> vợ, phu nhân.', '夫婦 (ふうふ), 主婦 (しゅふ)' FROM kanji_entries WHERE character_text = '婦';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 15, 'Tay cầm trâm cài tóc phụ nữ -> người vợ.', '妻 (つま), 夫妻 (ふさい)' FROM kanji_entries WHERE character_text = '妻';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 16, 'Bộ 女 (phụ nữ) + 良 (tốt đẹp) -> cô con gái hiền ngoan trong nhà.', '娘 (むすめ), 娘さん (むすめさん)' FROM kanji_entries WHERE character_text = '娘';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 17, 'Bộ 女 (phụ nữ) + 昏 (chiều tối) -> nghi lễ cưới hỏi xưa thường cử hành lúc hoàng hôn -> kết hôn.', '結婚 (けっこん), 離婚 (りこん)' FROM kanji_entries WHERE character_text = '婚';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 18, 'Chữ 大 (lớn) thêm chấm lớn bên dưới -> to lớn, mập béo, mặt trời thái dương.', '太陽 (たいよう), 太る (ふとる)' FROM kanji_entries WHERE character_text = '太';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 19, 'Bộ 亻 (người) + 憂 (lo lắng) -> người thấu hiểu âu lo của kẻ khác -> hiền dịu, ưu tú.', '優しい (やさしい), 優秀 (ゆうしゅう)' FROM kanji_entries WHERE character_text = '優';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 20, 'Bộ 亻 (người) + 韋 -> con người vượt trội kiệt xuất -> vĩ đại, xuất sắc.', '偉い (えらい), 偉大 (いだい)' FROM kanji_entries WHERE character_text = '偉';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 21, 'Bộ 亻 (người) + 禺 -> gặp nhau tình cờ đúng đôi ngẫu nhiên.', '偶然 (ぐうぜん), たまに・偶然に' FROM kanji_entries WHERE character_text = '偶';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 22, 'Bộ 彳 (đi bộ) + 走 biến thể -> học trò đi bộ theo thầy -> học sinh, đi bộ, đồng đội.', '生徒 (せいと), 徒歩 (とほ)' FROM kanji_entries WHERE character_text = '徒';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 23, 'Dáng thân người đứng thẳng hơi mang bụng -> thân thể, bản thân.', '出身 (しゅっしん), 身長 (しんちょう)' FROM kanji_entries WHERE character_text = '身';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 89, id, 24, 'Mầm non vươn lên đầy sức sống -> tài năng, tuổi tác (rút gọn của 歳).', '才能 (さいのう), 天才 (てんさい)' FROM kanji_entries WHERE character_text = '才';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 1, 'Hình vẽ cái tai với vành tai ở hai bên -> đôi tai lắng nghe.', '耳 (みみ), 噂を耳にする' FROM kanji_entries WHERE character_text = '耳';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 2, 'Tóc rủ trên khuôn mặt cái đầu -> cái cổ, thủ tướng, tự thú.', '首 (くび), 首都 (しゅと)' FROM kanji_entries WHERE character_text = '首';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 3, 'Bên trái 彦 (văn hoa) + bộ 頁 (đầu) -> dung mạo trên đầu chính là khuôn mặt.', '顔 (かお), 笑顔 (えがお)' FROM kanji_entries WHERE character_text = '顔';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 4, 'Bên trái 豆 + bộ 頁 (đầu) -> phần đầu suy nghĩ, trí tuệ thông minh.', '頭 (あたま), 頭痛 (ずつう)' FROM kanji_entries WHERE character_text = '頭';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 5, 'Bộ 月 (thịt) + 复 -> vùng thịt tròn giữa thân mình chính là cái bụng, tấm lòng.', 'お腹 (おなか), 腹が立つ (はらがたつ)' FROM kanji_entries WHERE character_text = '腹';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 6, 'Hàm miệng mở ra xếp bốn chiếc răng đều đặn -> hàm răng.', '歯 (は), 虫歯 (むしば)' FROM kanji_entries WHERE character_text = '歯';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 7, 'Trên 北 (quay lưng nhau) + dưới 月 (thịt) -> phần lưng phía sau, chiều cao.', '背中 (せなか), 背が高い (せがたかい)' FROM kanji_entries WHERE character_text = '背';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 8, 'Bộ 髟 (tóc dài rủ) + 友 -> mái tóc trên đầu.', '髪 (かみ), 髪の毛 (かみのけ)' FROM kanji_entries WHERE character_text = '髪';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 9, 'Bộ 目 (mắt) + 民 -> đôi mắt khép lại nghỉ ngơi chính là ngủ.', '眠い (ねむい), 睡眠 (すいみん)' FROM kanji_entries WHERE character_text = '眠';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 10, 'Bộ 疒 (bệnh tật) + 皮 -> cơ thể mỏi rã rời như tấm da chùng xuống -> mệt mỏi.', '疲れる (つかれる), 疲れ (つかれ)' FROM kanji_entries WHERE character_text = '疲';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 11, 'Bộ 疒 (bệnh) + 甬 -> cơn đau nhói xuyên qua thân thể -> đau đớn, nỗi đau.', '痛い (いたい), 頭痛 (ずつう)' FROM kanji_entries WHERE character_text = '痛';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 12, 'Bộ 氵 (nước) + 舌 (lưỡi) -> nước thấm vào miệng giúp hồi sinh sinh hoạt, hoạt động.', '生活 (せいかつ), 活動 (かつどう)' FROM kanji_entries WHERE character_text = '活';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 13, 'Đứa trẻ sinh ngược đầu + 月 (thịt) -> nuôi nấng con cái lớn lên, giáo dục.', '教育 (きょういく), 育児 (いくじ)' FROM kanji_entries WHERE character_text = '育';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 14, 'Dưới mái hiên 广 có hai người trên đất ngồi đối diện -> ngồi xuống, chỗ ngồi.', '座る (すわる), 座席 (ざせき)' FROM kanji_entries WHERE character_text = '座';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 15, 'Bộ 氵 (nước) + 先 -> dùng nước gột sạch trước mọi việc -> rửa sạch, giặt giũ.', '洗う (あらう), 洗濯 (せんたく)' FROM kanji_entries WHERE character_text = '洗';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 16, 'Trên 次 (thèm khát) + dưới 皿 (đồ vật) -> thèm thuồng tài sản người khác rồi lấy trộm.', '盗む (ぬすむ), 泥棒・強盗 (ごうとう)' FROM kanji_entries WHERE character_text = '盗';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 17, 'Bộ 氵 (nước) + 酉 (vò rượu) -> nước ủ trong vò lên men chính là rượu.', 'お酒 (おさけ), 日本酒 (にほんしゅ)' FROM kanji_entries WHERE character_text = '酒';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 18, 'Bộ 木 (gỗ) + 不 -> chiếc chén gỗ xưa đựng rượu, đơn vị đếm cốc.', '乾杯 (かんぱい), 一杯 (いっぱい)' FROM kanji_entries WHERE character_text = '杯';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 19, 'Bộ 火 (lửa) + 垔 -> khói bay bốc lên từ đống lửa, thuốc lá.', '煙 (けむり), 禁煙 (きんえん)' FROM kanji_entries WHERE character_text = '煙';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 20, 'Bộ 丁 + 頁 (cái đầu) -> điểm cao nhất trên đỉnh đầu; khiêm nhường "nhận/ăn".', '頂上 (ちょうじょう), いただく' FROM kanji_entries WHERE character_text = '頂';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 21, 'Người khuất sau bức tường -> mất đi, qua đời, diệt vong.', '死亡 (しぼう), 亡くなる (なくなる)' FROM kanji_entries WHERE character_text = '亡';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 22, 'Bộ 艹 (cỏ) + 古 -> vị cỏ đắng ngắt, nỗi khổ cực vất vả.', '苦しい (くるしい), 苦手 (にがて)' FROM kanji_entries WHERE character_text = '苦';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 23, 'Dưới ánh đêm 夕 đôi mắt khép lại mơ thấy cảnh mộng mơ -> giấc mơ, ước mơ.', '夢 (ゆめ), 夢中 (むちゅう)' FROM kanji_entries WHERE character_text = '夢';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 90, id, 24, 'Bộ 竹 (tre) rung rinh như đôi mắt nheo cười vui vẻ -> cười mỉm, nụ cười.', '笑う (わらう), 笑顔 (えがお)' FROM kanji_entries WHERE character_text = '笑';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 1, 'Hai vòng vuông lồng nhau xoay tròn -> quay vòng, số lần.', '回る (まわる), 今回 (こんかい)' FROM kanji_entries WHERE character_text = '回';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 2, 'Ngọn lửa ⺌ trên ruộng 田 chiếu trúng đích -> trúng tuyển, đúng lúc, thích đáng.', '本当 (ほんとう), 担当 (たんとう)' FROM kanji_entries WHERE character_text = '当';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 3, 'Trên 日 (mặt trời) + dưới 取 -> vươn lên cao tột đỉnh -> nhất, tối cao.', '最近 (さいきん), 最初 (さいしょ)' FROM kanji_entries WHERE character_text = '最';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 4, 'Mặt cân chia đều hai bên bằng phẳng -> bằng phẳng, bình thường, hòa bình.', '平和 (へいわ), 平日 (へいじつ)' FROM kanji_entries WHERE character_text = '平';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 5, 'Bộ 力 (sức) + 口 (miệng) -> góp thêm sức và lời nói -> tăng thêm, tham gia.', '参加 (さんか), 増加 (ぞうか)' FROM kanji_entries WHERE character_text = '加';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 6, 'Nhiều hạt giống tính đếm bằng tay 攵 -> con số, đếm số lượng.', '数字 (すうじ), 数える (かぞえる)' FROM kanji_entries WHERE character_text = '数';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 7, 'Bộ 衤 (áo) + 刀 (dao) -> nhát cắt đầu tiên may tấm áo mới -> lần đầu, ban đầu.', '最初 (さいしょ), 初級 (しょきゅう)' FROM kanji_entries WHERE character_text = '初';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 8, 'Mái che 人 bao trọn lấy ngọc 王 -> hoàn toàn, toàn bộ tất cả.', '全部 (ぜんぶ), 安全 (あんぜん)' FROM kanji_entries WHERE character_text = '全';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 9, 'Nhiều đôi tay cùng nâng đỡ chung -> cùng chung, cộng đồng.', '共通 (きょうつう), 共働き (ともばたらき)' FROM kanji_entries WHERE character_text = '共';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 10, 'Hai giọt 冫 bên người ngáp -> bước nối tiếp ngay phía sau -> lần tới, thứ tự.', '次回 (じかい), 次第に (しだいに)' FROM kanji_entries WHERE character_text = '次';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 11, 'Hình chiếc thoi dệt đưa ra trước -> dự báo, dự định, lên lịch trước.', '予定 (よてい), 予約 (よやく)' FROM kanji_entries WHERE character_text = '予';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 12, 'Bộ 歹 (xương) + 戋 -> phần còn sót lại sau cùng -> còn lại, tàn dư, đáng tiếc.', '残業 (ざんぎょう), 残念 (ざんねん)' FROM kanji_entries WHERE character_text = '残';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 13, 'Bên trái 其 + bộ 月 (tháng) -> chu kỳ mặt trăng quay tròn thành kỳ hạn, mong đợi.', '期間 (きかん), 期待 (きたい)' FROM kanji_entries WHERE character_text = '期';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 14, 'Bộ 日 (ngày) + 乍 -> ngày vừa lùi lại phía sau -> hôm qua, năm ngoái.', '昨日 (きのう), 昨年 (さくねん)' FROM kanji_entries WHERE character_text = '昨';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 15, 'Bước chân 止 qua mùa gặt mỗi năm -> tuổi tác, năm tháng.', '何歳 (なんさい), 〜歳 (さい)' FROM kanji_entries WHERE character_text = '歳';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 16, 'Nóc cao dựng cờ vải 巾 luôn treo cố định -> bình thường, thường xuyên.', '日常 (にちじょう), 非常口 (ひじょうぐち)' FROM kanji_entries WHERE character_text = '常';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 17, 'Dấu chân thú thú 釆 trên ruộng 田 đổi lượt canh -> số thứ tự, lượt trực.', '一番 (いちばん), 番号 (ばんごう)' FROM kanji_entries WHERE character_text = '番';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 18, 'Cây 木 có nét ngang dài ở ngọn trên cùng -> phần cuối cùng, cuối tháng/năm.', '週末 (しゅうまつ), 年末 (ねんまつ)' FROM kanji_entries WHERE character_text = '末';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 19, 'Cây lúa 禾 + 呈 -> mức độ cân đo vừa phải -> mức độ, lịch trình.', '程度 (ていど), 日程 (にってい)' FROM kanji_entries WHERE character_text = '程';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 20, 'Hình cây ná đơn giản có hai mắt lưới -> đơn giản, đơn chiếc, đơn vị.', '簡単 (かんたん), 単語 (たんご)' FROM kanji_entries WHERE character_text = '単';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 21, 'Cây 木 có nét ngắn trên ngọn chưa mọc tới đỉnh -> vẫn chưa hoàn thiện, tương lai.', '未来 (みらい), 未成年 (みせいねん)' FROM kanji_entries WHERE character_text = '未';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 22, 'Bàn tay chỉnh đổi lại đồng hồ -> càng thêm, đổi mới, thức khuya.', '変更 (へんこう), さらに (mở rộng)' FROM kanji_entries WHERE character_text = '更';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 23, 'Mặt trời 日 lặn xuống giữa đám cỏ 艹 -> buổi chiều tối, sinh sống qua ngày.', '暮らし (くらし), 暮らす (くらす)' FROM kanji_entries WHERE character_text = '暮';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 24, 'Nhiều lớp ngày 日 chồng lên thành quá khứ xa xôi -> ngày xưa, cổ tích.', '昔 (むかし), 昔話 (むかしばなし)' FROM kanji_entries WHERE character_text = '昔';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 91, id, 25, 'Mặt trời 日 khuất dần lúc muộn chiều -> buổi tối, muộn.', '今晩 (こんばん), 晩ご飯 (ばんごはん)' FROM kanji_entries WHERE character_text = '晩';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 1, 'Bộ 木 (cây) + 嬰 -> loài cây nở hoa trang sức tuyệt đẹp của Nhật -> hoa anh đào.', '桜 (さくら), 桜並木 (さくらなみき)' FROM kanji_entries WHERE character_text = '桜';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 2, 'Dưới vách đá 厂 có dòng suối 泉 tuôn trào -> nguồn gốc, cánh đồng nguyên thủy.', '原因 (げんいん), 原則 (げんそく)' FROM kanji_entries WHERE character_text = '原';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 3, 'Bộ 氵 (nước) + 永 (dài lâu) -> bơi lội nhịp nhàng trong làn nước.', '泳ぐ (およぐ), 水泳 (すいえい)' FROM kanji_entries WHERE character_text = '泳';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 4, 'Bộ 氵 (nước) + 㐬 -> dòng nước chảy xiết xuôi dòng -> trôi chảy, lưu hành.', '流れる (ながれる), 流行 (りゅうこう)' FROM kanji_entries WHERE character_text = '流';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 5, 'Bộ 氵 (nước) + 孚 -> nhẹ nhàng nổi lềnh bềnh trên mặt nước -> trôi nổi, nảy ra ý tưởng.', '浮く (うく), 浮かぶ (うかぶ)' FROM kanji_entries WHERE character_text = '浮';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 6, 'Bộ 冫 (hai giọt băng) + 令 -> lạnh buốt như băng giá -> lạnh nhạt, làm mát.', '冷たい (つめたい), 冷蔵庫 (れいぞうこ)' FROM kanji_entries WHERE character_text = '冷';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 7, 'Phía dưới là 4 chấm lửa 灬 đang nung nóng -> nhiệt độ, cơn sốt, nhiệt tình.', '熱 (ねつ), 熱い (あつい)' FROM kanji_entries WHERE character_text = '熱';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 8, 'Bộ 日 (mặt trời) + 青 (xanh trong) -> bầu trời xanh quang đãng trời nắng đẹp.', '晴れる (はれる), 晴天 (せいてん)' FROM kanji_entries WHERE character_text = '晴';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 9, 'Ánh nắng 日 chiếu xuống tòa lầu cao 京 -> phong cảnh, bối cảnh kinh tế.', '景色 (けしき), 風景 (ふうけい)' FROM kanji_entries WHERE character_text = '景';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 10, 'Bậc đồi 阝 đón mặt trời 日 rực sáng -> ánh dương, mặt trời, tính vui vẻ.', '太陽 (たいよう), 陽気 (ようき)' FROM kanji_entries WHERE character_text = '陽';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 11, 'Ngọn lửa nhỏ tỏa sáng trên đầu người 儿 -> ánh sáng, tia sáng, vinh quang.', '光 (ひかり), 観光 (かんこう)' FROM kanji_entries WHERE character_text = '光';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 12, 'Viên đá tròn nằm dưới vách đá 厂 -> cục đá, tảng đá.', '石 (いし), 石油 (せきゆ)' FROM kanji_entries WHERE character_text = '石';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 13, 'Bộ 艹 (cỏ lá) + 洛 -> lá rụng rơi xuống dòng nước -> rơi xuống, trượt thi.', '落ちる (おちる), 落とす (おとす)' FROM kanji_entries WHERE character_text = '落';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 14, 'Bộ 艹 (cỏ) + 世 + 木 -> lá xanh trên cành cây, mở rộng thành từ ngữ.', '葉 (は), 言葉 (ことば)' FROM kanji_entries WHERE character_text = '葉';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 15, 'Bộ 禾 (lúa) + 重 (trĩu nặng) -> hạt giống lúa nặng trĩu -> hạt giống, chủng loại.', '種類 (しゅるい), 種 (たね)' FROM kanji_entries WHERE character_text = '種';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 16, 'Bộ 艹 (cỏ) + 早 -> cỏ non mọc nhanh từ sáng sớm -> cỏ cây, thảo mộc.', '草 (くさ), 雑草 (ざっそう)' FROM kanji_entries WHERE character_text = '草';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 17, 'Hỏa 火 đốt cỏ phát quang thửa ruộng 田 làm nương -> ruộng cạn, nương rẫy.', '畑 (はたけ), 花畑 (はなばたけ)' FROM kanji_entries WHERE character_text = '畑';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 18, 'Hình con ngựa với bờm và bốn vó chạy -> con ngựa.', '馬 (うま), 競馬 (けいば)' FROM kanji_entries WHERE character_text = '馬';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 19, 'Bộ 犭 (thú bốn chân) + 苗 (cây non) -> con thú nhỏ canh ruộng bắt chuột chính là con mèo.', '猫 (ねこ), 子猫 (こねこ)' FROM kanji_entries WHERE character_text = '猫';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 20, 'Bộ 舟 (thuyền) + 㕣 -> con thuyền gỗ chở hàng trên sông biển.', '船 (ふね), 船便 (ふなびん)' FROM kanji_entries WHERE character_text = '船';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 21, 'Bộ 氵 (nước) + 罙 (hang sâu) -> dòng nước thăm thẳm sâu hút -> sâu sắc, đêm khuya.', '深い (ふかい), 深夜 (しんや)' FROM kanji_entries WHERE character_text = '深';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 22, 'Bộ 氵 (nước) + 肖 -> dội nước tắt lửa biến mất -> tắt đi, xóa sạch, tiêu thụ.', '消す (けす), 消える (きえる)' FROM kanji_entries WHERE character_text = '消';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 23, 'Bên trái 青 (xanh thanh) + 争 -> bầu không khí lắng dịu tĩnh lặng.', '静か (しずか), 冷静 (れいせい)' FROM kanji_entries WHERE character_text = '静';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 92, id, 24, 'Thịt chó 肉 + 犭 nướng trên lửa 灬 -> trạng thái tự nhiên vốn có.', '自然 (しぜん), 突然 (とつぜん)' FROM kanji_entries WHERE character_text = '然';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 1, 'Chiếc lều vải căng ở bãi chợ xưa -> khu chợ, thành phố trực thuộc.', '市場 (いちば), 市民 (しみん)' FROM kanji_entries WHERE character_text = '市';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 2, 'Bốn hạt thóc tỏa quanh hình chữ thập -> hạt gạo, đất nước Mỹ, mét.', 'お米 (おこめ), 米国 (べいこく)' FROM kanji_entries WHERE character_text = '米';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 3, 'Cây gỗ 木 bị thắt dây 口 buộc chặt -> bó lại, giao ước lời hứa.', '約束 (やくそく), 花束 (はなたば)' FROM kanji_entries WHERE character_text = '束';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 4, 'Áo mặc bên ngoài 毛 + 衣 -> mặt ngoài, biểu hiện, bảng biểu.', '表現 (ひょうげん), 発表 (はっぴょう)' FROM kanji_entries WHERE character_text = '表';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 5, 'Bộ 糸 (sợi tơ) + 勺 -> sợi dây buộc gọn ước định -> lời hứa, khoảng chừng.', '約束 (やくそく), 予約 (よやく)' FROM kanji_entries WHERE character_text = '約';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 6, 'Hình khuôn mặt đóng khung rõ mắt -> gương mặt, bề mặt, thú vị.', '面 (めん), 面白い (おもしろい)' FROM kanji_entries WHERE character_text = '面';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 7, 'Bộ 糸 (sợi tơ) + 売 -> nối dài sợi tơ không đứt -> tiếp tục, liên tục.', '続ける (つづける), 続く (つづく)' FROM kanji_entries WHERE character_text = '続';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 8, 'Bộ 糸 (sợi thêu) + 会 (hội tụ) -> thêu kết sắc màu tạo nên bức tranh hội họa.', '絵 (え), 絵画 (かいが)' FROM kanji_entries WHERE character_text = '絵';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 9, 'Bộ 糸 (sợi tơ) + 者 -> đầu mối sợi tơ gắn kết nhiều người -> cùng nhau, tâm trạng.', '一緒 (いっしょ), 情緒 (じょうちょ)' FROM kanji_entries WHERE character_text = '緒';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 10, 'Bộ 糸 (sợi tơ) + 色 -> cắt đứt phăng sợi tơ không thể nối -> tuyệt đối, chấm dứt.', '絶対 (ぜったい), 絶望 (ぜつぼう)' FROM kanji_entries WHERE character_text = '絶';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 11, 'Mắt 目 đứng trên bệ gỗ nâng đồ vật -> dụng cụ, công cụ, nguyên liệu cụ thể.', '道具 (どうぐ), 家具 (かぐ)' FROM kanji_entries WHERE character_text = '具';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 12, 'Bộ 米 (hạt gạo) + 青 (tinh khiết) -> gạo giã trắng tinh túy nhất -> tinh thần, chính xác.', '精神 (せいしん), 精一杯 (せいいっぱい)' FROM kanji_entries WHERE character_text = '精';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 13, 'Bộ 竹 (tre đan) + 相 -> chiếc hộp đan bằng tre gỗ -> cái hộp, thùng.', '箱 (はこ), ゴミ箱 (ごみばこ)' FROM kanji_entries WHERE character_text = '箱';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 14, 'Bộ 米 (phấn gạo) + 庄 -> phấn trắng trang điểm làm đẹp khuôn mặt.', '化粧 (けしょう), 化粧品 (けしょうひん)' FROM kanji_entries WHERE character_text = '粧';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 15, 'Bộ 革 (da thuộc) + 化 -> vật làm từ da uốn dáng chân -> đôi giày.', '靴 (くつ), 靴下 (くつした)' FROM kanji_entries WHERE character_text = '靴';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 16, 'Bộ 氵 (nước) + 寅 -> dòng chảy diễn xuất tuôn trào trên sân khấu -> biểu diễn, diễn giảng.', '演奏 (えんそう), 講演 (こうえん)' FROM kanji_entries WHERE character_text = '演';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 17, 'Hai bàn tay và bước chân nhảy múa đối xứng -> nhảy múa, sân khấu.', '舞台 (ぶたい), お見舞い (おみまい)' FROM kanji_entries WHERE character_text = '舞';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 18, 'Bộ 王 (ngọc) + 求 (cầu tròn) -> viên ngọc tròn lăn -> quả bóng, địa cầu.', '野球 (やきゅう), 地球 (ちきゅう)' FROM kanji_entries WHERE character_text = '球';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 19, 'Bộ 礻 (bàn thờ) + 申 -> đấng thần linh thiêng liêng -> thần thánh, tinh thần.', '神社 (じんじゃ), 神様 (かみさま)' FROM kanji_entries WHERE character_text = '神';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 20, 'Bộ 礻 (tế lễ) + 畐 (bình đầy) -> trời ban đầy đủ sung túc -> hạnh phúc, phúc lộc.', '幸福 (こうふく), 福祉 (ふくし)' FROM kanji_entries WHERE character_text = '福';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 21, 'Đôi tai lắng nghe nhạc cụ đá ngân vang -> giọng nói, âm thanh.', '声 (こえ), 音声 (おんせい)' FROM kanji_entries WHERE character_text = '声';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 22, 'Chín 九 nhánh gỗ tụ cùng chim 隹 -> pha trộn nhiều thứ -> tạp chí, phức tạp, lộn xộn.', '雑誌 (ざっし), 複雑 (ふくざつ)' FROM kanji_entries WHERE character_text = '雑';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 23, 'Trên 米 + 犬 + 頁 -> phân loại giống loài chung đặc điểm -> chủng loại, nhân loại.', '種類 (しゅるい), 人類 (じんるい)' FROM kanji_entries WHERE character_text = '類';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 93, id, 24, 'Khung cong uốn lượn chứa âm thanh -> bẻ cong, khúc nhạc.', '曲 (きょく), 曲がる (まがる)' FROM kanji_entries WHERE character_text = '曲';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 1, 'Người đứng 亻 + người xoay ngược 匕 -> biến hóa thay hình đổi dạng -> biến đổi, văn hóa.', '文化 (ぶんか), 変化 (へんか)' FROM kanji_entries WHERE character_text = '化';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 2, 'Trên lời nói đổi thay + 夂 (bước chân) -> thay đổi khác thường -> thay đổi, kỳ lạ.', '変える (かえる), 変わる (かわる)' FROM kanji_entries WHERE character_text = '変';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 3, 'Chữ 文 đối ứng với 寸 (bàn tay) -> đối diện, đối lập, phản đối.', '反対 (はんたい), 対象 (たいしょう)' FROM kanji_entries WHERE character_text = '対';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 4, 'Bộ 木 (cây) + 目 (mắt) -> quan sát đối diện lẫn nhau -> lẫn nhau, bàn bạc, thủ tướng.', '相談 (そうだん), 相手 (あいて)' FROM kanji_entries WHERE character_text = '相';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 5, 'Hai nét vắt chéo qua nhau -> giao thoa, trao đổi, giao thông.', '交通 (こうつう), 交換 (こうかん)' FROM kanji_entries WHERE character_text = '交';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 6, 'Cây cung 弓 kéo căng dây -> kéo về, rút lui, giảm giá.', '引く (ひく), 引っ越す (ひっこす)' FROM kanji_entries WHERE character_text = '引';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 7, 'Hình chiếc áo da quý xưa ai cũng tìm kiếm -> tìm kiếm, yêu cầu.', '求める (もとめる), 要求 (ようきゅう)' FROM kanji_entries WHERE character_text = '求';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 8, 'Bộ 角 (sừng) + 刀 + 牛 -> dùng dao mổ tách rạch ròi từng phần -> giải quyết, hiểu.', '解決 (かいけつ), 理解 (りかい)' FROM kanji_entries WHERE character_text = '解';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 9, 'Bộ 言 (lời) + 周 (chu vi) -> hỏi han khắp lượt để điều tra, điều chỉnh hài hòa.', '調べる (しらべる), 調整 (ちょうせい)' FROM kanji_entries WHERE character_text = '調';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 10, 'Bộ 禾 (lúa) + 責 -> gom bó lúa chất chồng cao -> tích lũy, chất đống, tích cực.', '積極的 (せっきょくてき), 面積 (めんせき)' FROM kanji_entries WHERE character_text = '積';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 11, 'Bên trái 束 + 頁 (cái đầu) -> cúi đầu tin tưởng gửi gắm nhờ cậy -> nhờ vả, tin cậy.', '頼む (たのむ), 信頼 (しんらい)' FROM kanji_entries WHERE character_text = '頼';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 12, 'Bộ 罒 (lưới) + 直 (thẳng) -> đặt ngay ngắn đúng chỗ -> đặt để, bố trí.', '置く (おく), 位置 (いち)' FROM kanji_entries WHERE character_text = '置';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 13, 'Bộ 亻 (người) + 寸 (tay) -> đưa tận tay gắn chặt vào -> gắn vào, đi kèm, tiếp nhận.', '受付 (うけつけ), 片付ける (かたづける)' FROM kanji_entries WHERE character_text = '付';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 14, 'Dấu vết đứng chân trên ruộng 田 -> lưu giữ dừng lại một nơi -> lưu học, ở lại.', '留学 (りゅうがく), 留守 (るす)' FROM kanji_entries WHERE character_text = '留';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 15, 'Người 𠂊 cúi gánh vỏ sò 貝 -> gánh vác nặng nề, chịu thua, số âm.', '負ける (まける), 負担 (ふたん)' FROM kanji_entries WHERE character_text = '負';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 16, 'Vật tuột rơi khỏi tay đang cầm -> đánh mất, thất bại, thất lễ.', '失礼 (しつれい), 失敗 (しっぱい)' FROM kanji_entries WHERE character_text = '失';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 17, 'Hai chữ 夫 nâng đỡ 貝 -> tán thưởng, đồng tình ủng hộ.', '賛成 (さんせい), 賛否 (さんぴ)' FROM kanji_entries WHERE character_text = '賛';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 18, 'Cây 木 bị nhốt kín trong hộp 囗 không lớn nổi -> khốn khó, bối rối rắc rối.', '困る (こまる), 困難 (こんなん)' FROM kanji_entries WHERE character_text = '困';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 19, 'Bàn tay 才 bảo bọc con cái 子 -> còn sống, tồn tại, lưu giữ.', '存在 (そんざい), 保存 (ほぞん)' FROM kanji_entries WHERE character_text = '存';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 20, 'Người đứng cheo leo mép vách đá 厄 -> nguy hiểm, bất an.', '危険 (きけん), 危ない (あぶない)' FROM kanji_entries WHERE character_text = '危';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 21, 'Vũ khí 戈 + lá chắn 単 -> cầm vũ khí đối đầu trên chiến trường -> chiến đấu, thi đấu.', '戦争 (せんそう), 挑戦 (ちょうせん)' FROM kanji_entries WHERE character_text = '戦';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 22, 'Hình bắp tay gồng sức mạnh -> sức mạnh, năng lực, nỗ lực.', '力 (ちから), 努力 (どりょく)' FROM kanji_entries WHERE character_text = '力';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 23, 'Ngã tư đường 行 + cây mọc ở giữa -> bí quyết khéo léo -> kỹ thuật, mỹ thuật, phẫu thuật.', '技術 (ぎじゅつ), 美術 (びじゅつ)' FROM kanji_entries WHERE character_text = '術';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 94, id, 24, 'Bộ 禾 (lúa) + 斗 (đấu đong) -> đo lường phân loại rõ ràng thành từng môn khoa học.', '科学 (かがく), 教科書 (きょうかしょ)' FROM kanji_entries WHERE character_text = '科';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 1, 'Nét khuôn mẫu + ba vạch 彡 vẽ bóng -> hình dáng, hình thức.', '形 (かたち), 形式 (けいしき)' FROM kanji_entries WHERE character_text = '形';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 2, 'Ngọn lửa nhỏ 灬 thắp dưới vật -> chấm điểm, điểm số, địa điểm, bật đèn.', '点 (てん), 欠点 (けってん)' FROM kanji_entries WHERE character_text = '点';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 3, 'Mẹ 女 ôm con 子 trong lòng -> yêu thương, yêu thích, tốt đẹp.', '好き (すき), 好み (このみ)' FROM kanji_entries WHERE character_text = '好';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 4, 'Bộ 王 (ngọc) + 見 (nhìn) -> viên ngọc phát sáng hiện rõ trước mắt -> hiện tại, thể hiện.', '現在 (げんざい), 表現 (ひょうげん)' FROM kanji_entries WHERE character_text = '現';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 5, 'Ba chùm tinh tú tụ hàng ngay ngắn -> tham gia, đến (khiêm nhường).', '参加 (さんか), 参考 (さんこう)' FROM kanji_entries WHERE character_text = '参';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 6, 'Quả tròn trên cành cây 木 -> trái cây, kết quả đạt được.', '果物 (くだもの), 結果 (けっか)' FROM kanji_entries WHERE character_text = '果';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 7, 'Bộ 木 (khung gỗ) + 各 -> khung chuẩn mực đo giá trị -> tính cách, tư cách, giá cả.', '性格 (せいかく), 合格 (ごうかく)' FROM kanji_entries WHERE character_text = '格';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 8, 'Cây gậy gõ miệng 口 gật đầu ưng thuận -> có thể, chấp nhận.', '可能 (かのう), 許可 (きょか)' FROM kanji_entries WHERE character_text = '可';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 9, 'Mảnh gỗ ghép cạnh chữ 犬 -> hình dạng, trạng thái, thiệp báo.', '状態 (じょうたい), 年賀状 (ねんがじょう)' FROM kanji_entries WHERE character_text = '状';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 10, 'Chim quý kêu râm ran mùa hạn hán -> khó khăn, gian nan.', '難しい (むずかしい), 避難 (ひなん)' FROM kanji_entries WHERE character_text = '難';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 11, 'Lúa trổ không đều tay thợ 工 -> độ chênh lệch khác biệt, đưa ra.', '差 (さ), 交差点 (こうさてん)' FROM kanji_entries WHERE character_text = '差';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 12, 'Bộ 艹 (cỏ non) + 右 -> chồi non mới nhú xanh tươi -> trẻ tuổi, nếu giả sử.', '若い (わかい), 若者 (わかもの)' FROM kanji_entries WHERE character_text = '若';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 13, 'Con dê 羊 béo mập to lớn 大 -> vẻ đẹp hài hòa, mỹ thuật, ngon miệng.', '美しい (うつくしい), 美術館 (びじゅつかん)' FROM kanji_entries WHERE character_text = '美';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 14, 'Hai cánh chim quay lưng trái chiều nhau -> sai trái, phủ định, khẩn cấp.', '非常に (ひじょうに), 非常 (ひじょう)' FROM kanji_entries WHERE character_text = '非';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 15, 'Bộ 木 (thanh gỗ) + 黄 -> thanh gỗ đặt ngang -> chiều ngang, bên cạnh.', '横 (よこ), 横断 (おうだん)' FROM kanji_entries WHERE character_text = '横';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 16, 'Bộ 木 (cây) + 羊 + 水 -> dáng vẻ khuôn mẫu đẹp, kính xưng lịch sự.', '様子 (ようす), 様々 (さまざま)' FROM kanji_entries WHERE character_text = '様';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 17, 'Vẻ tinh khiết trong sáng hoàn hảo -> tốt đẹp, lương thiện.', '良い (よい), 改良 (かいりょう)' FROM kanji_entries WHERE character_text = '良';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 18, 'Ánh nắng 日 đổi chiếu qua thằn lằn -> dễ dàng, thay đổi, trao đổi mậu dịch.', '貿易 (ぼうえき), 容易 (ようい)' FROM kanji_entries WHERE character_text = '易';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 19, 'Thoát khỏi gông cùm trở nên may mắn bình an -> hạnh phúc, may mắn.', '幸せ (しあわせ), 幸福 (こうふく)' FROM kanji_entries WHERE character_text = '幸';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 20, 'Bộ 竹 (thẻ tre) + 寺 -> thẻ tre xếp đều nhau trong phủ -> bình đẳng, vân vân.', '平等 (びょうどう), 〜等 (など)' FROM kanji_entries WHERE character_text = '等';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 21, 'Hai móc khóa đan lồng vào nhau cân bằng -> lẫn nhau, tương hỗ.', 'お互い (おたがい), 相互 (そうご)' FROM kanji_entries WHERE character_text = '互';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 22, 'Bộ 亻 (người) + 以 -> hai người trông giống hệt nhau -> giống nhau, hợp với.', '似る (にる), 似合う (にあう)' FROM kanji_entries WHERE character_text = '似';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 23, 'Hai người 比 đứng dưới ánh sáng 白 cùng hô vang -> tất cả mọi người.', '皆さん (みなさん), 皆様 (みなさま)' FROM kanji_entries WHERE character_text = '皆';
INSERT INTO jlpt_topic_kanji_items (topic_id, kanji_entry_id, display_order, mnemonic_note, sample_words)
SELECT 95, id, 24, 'Sợi tơ nhỏ đếm từng chút một -> bao nhiêu, mấy phần, gần như.', '幾つ (いくつ), 幾何 (きか)' FROM kanji_entries WHERE character_text = '幾';

-- ========================================================
-- 5. Seed 70 JLPT N3 Grammar Points (IDs 91..160), 140 Examples & 50 Quiz Questions
-- ========================================================
INSERT INTO jlpt_grammar_points (id, topic_id, code, jlpt_level, pattern, structure, meaning, explanation, common_mistakes, display_order) VALUES
(91, 101, 'N3_GR_01_UCHINI', 'N3', 'V-る / V-ている / V-ない / A / Nの + うちに', 'Thể thông thường (Aな+な / N+の) + うちに', 'Trong lúc (trạng thái hiện tại vẫn còn, trước khi đổi khác)...', 'Diễn tả việc tranh thủ thực hiện hành động trước khi một trạng thái thuận lợi thay đổi, hoặc một biến đổi tự nhiên diễn ra trong suốt quá trình đó.', 'Phân biệt với 〜間に: うちに nhấn mạnh yếu tố "kẻo lỡ/trước khi đổi khác" (VD: 若いうちに = lúc còn trẻ), còn 間に chỉ đơn thuần khoảng thời gian cố định.', 1),
(92, 101, 'N3_GR_01_AIDA_NI', 'N3', 'V-ている / Nの + 間 / 間に', 'V-ている / A / Nの + 間 (suốt) / 間に (một lúc nào đó trong khoảng)', 'Trong suốt khoảng thời gian... / Trong lúc đang...', '〜間 (suốt khoảng) đi với hành động kéo dài suốt thời gian đó; 〜間に đi với hành động xảy ra dứt điểm tại một thời điểm nằm trong khoảng đó.', 'Rất hay bị bẫy chia cặp câu trong đề N3: "Trong lúc con ngủ, mẹ nấu cơm suốt 1 tiếng" -> 間; "Trong lúc con ngủ, chuông cửa reo 1 cái" -> 間に.', 2),
(93, 101, 'N3_GR_01_SAICHUU_NI', 'N3', 'V-ている / Nの + 最中に', 'V-ている + 最中に / N(danh động từ) + の + 最中に', 'Đúng ngay lúc đang... (thì có sự việc xen vào)', 'Nhấn mạnh hành động đang diễn ra ở thời điểm cao trào nhất thì có sự việc bất ngờ (thường gây gián đoạn) xảy đến.', 'Khác với うちに/間に ở sắc thái cao trào ("đúng giữa lúc đang...") và vế sau thường là sự cố ngoài ý muốn.', 3),
(94, 101, 'N3_GR_01_TE_KARA_DE_NAI_TO', 'N3', 'V-てからでないと / V-てからでなければ', 'Động từ thể て + からでないと / からでなければ + (Phủ định)', 'Nếu chưa... xong thì không thể (không làm)...', 'Nhấn mạnh điều kiện tiên quyết theo trình tự thời gian: bước A phải hoàn thành trước rồi mới làm được bước B.', 'Vế sau hầu như luôn mang nghĩa phủ định (〜ない, 〜られない, 〜無理だ).', 4),
(95, 101, 'N3_GR_01_SAI_NI', 'N3', 'V-る / V-た / Nの + 際に', 'V(từ điển / た) / N + の + 際(に)', 'Khi, vào dịp... (cách nói trang trọng của 時)', 'Dùng thay thế lịch sự/trang trọng cho 時 trong thông báo công cộng, hướng dẫn sử dụng, văn bản công việc hoặc hội thoại kính trọng.', 'Vế sau không dùng diễn tả chuyện lặt vặt hằng ngày hay thói quen cá nhân xuồng xã.', 5),
(96, 101, 'N3_GR_01_TABI_NI', 'N3', 'V-る / Nの + たびに', 'V(từ điển) / N + の + たびに', 'Cứ mỗi lần... thì lại...', 'Diễn tả hễ một sự kiện A lặp lại lần nào thì sự kiện/cảm xúc B cũng luôn luôn xảy ra theo lần ấy.', 'Không dùng cho các thói quen lặp lại tự nhiên mỗi ngày (VD: "cứ mỗi sáng đánh răng" không dùng たびに mà dùng 毎日).', 6),
(97, 101, 'N3_GR_01_TSUIDE_NI', 'N3', 'V-る / V-た / Nの + ついでに', 'V(từ điển / た) / N + の + ついでに', 'Tiện thể, nhân tiện lúc làm việc chính thì làm luôn việc phụ', 'Nhấn mạnh việc tranh thủ làm thêm hành động B (việc nhỏ) ngay trong khi thực hiện hành động A (mục đích chính).', 'Khác với ながら (2 hành động diễn ra song song cùng lúc), ついでに chỉ sự tận dụng cơ hội/quãng đường.', 7),
(98, 102, 'N3_GR_02_OKAGE_DE', 'N3', 'Thể thông thường / Nの + おかげで', 'V / Aい / Aな+な / N+の + おかげで(お陰で)', 'Nhờ có... mà (kết quả tốt đẹp)', 'Biểu thị lòng biết ơn đối với nguyên nhân (người, vật, sự việc) mang lại kết quả tích cực cho bản thân hoặc người khác.', 'Tuyệt đối không nhầm với せいで: おかげで chỉ dùng cho kết quả TỐT (trừ câu mỉa mai cố ý).', 1),
(99, 102, 'N3_GR_02_SEI_DE', 'N3', 'Thể thông thường / Nの + せいで', 'V / Aい / Aな+な / N+の + せいで / せいか', 'Tại vì..., do lỗi của... mà (kết quả xấu)', 'Diễn tả nguyên nhân dẫn đến kết quả tiêu cực, hỏng hóc hoặc điều người nói không mong muốn; dạng せいか là "không biết có phải tại... không".', 'Cặp hay nhầm kinh điển với おかげで: kết quả xấu/đổ lỗi dùng せいで.', 2),
(100, 102, 'N3_GR_02_NI_YOTTE', 'N3', 'N + によって / により / による', 'N + によって (cách thức/tác nhân/nguyên nhân) / によっては (tùy trường hợp)', 'Bằng cách... / Tùy theo... / Do... (bị động trang trọng)', 'Mẫu câu đa năng bậc N3 chỉ: (1) phương tiện/biện pháp; (2) nguyên nhân khách quan; (3) tác nhân câu bị động sáng tác; (4) "tùy theo mỗi...".', 'Chú ý nghĩa số 4: "国によって習慣が違う" (Tùy theo từng nước mà phong tục khác nhau) thường xuyên xuất hiện trong đọc hiểu N3.', 3),
(101, 102, 'N3_GR_02_KOTO_KARA', 'N3', 'Thể thông thường + ことから', 'V / Aい / Aな+な(である) / N+である + ことから', 'Từ việc... nên đã (suy ra nhận định / đặt tên)', 'Giải thích căn cứ, dấu hiệu hoặc lý do dẫn đến một nhận định, tên gọi hoặc sự thật khách quan được mọi người công nhận.', 'Khác với から thông thường: ことから nhấn mạnh căn cứ khách quan/nguồn gốc tên gọi, chủ yếu dùng trong văn viết.', 4),
(102, 102, 'N3_GR_02_AMARI', 'N3', 'V-る / V-た / Aな+な / Nの + あまり', 'Thể từ điển / V-た / N+の + あまり(に)', 'Vì quá... đến mức mà (dẫn tới hành động khác thường)', 'Mức độ cảm xúc hoặc trạng thái quá mãnh liệt (mừng quá, lo quá, tức quá, vội quá) dẫn đến một kết quả ngoài tầm kiểm soát.', 'Vế trước thường là từ chỉ tâm lý/trạng thái cực độ (嬉しさ, 緊張, 忙しさ, 驚く).', 5),
(103, 102, 'N3_GR_02_NI_TSUKI', 'N3', 'N + につき', 'Danh từ + につき (văn viết/thông báo)', 'Vì lý do... (thông báo) / Trên mỗi (đơn vị)...', 'Dùng trên bảng thông báo công cộng để nêu lý do ("Vì đang sửa chữa nên...") hoặc chỉ đơn giá/tỷ lệ ("Mỗi 1 người giá...").', 'Chỉ dùng với Danh từ ngắn gọn trên biển báo hoặc hóa đơn, không ghép sau mệnh đề động từ dài.', 6),
(104, 102, 'N3_GR_02_KOTO_NI_NATTA', 'N3', 'V-る / V-ない + ことになった・ことになっている', 'V(từ điển / ない) + ことになった (được quyết định) / ことになっている (quy định/lệ thường)', 'Đã được quyết định là... / Theo quy định thì...', 'ことになった diễn tả quyết định từ tập thể/cấp trên hoặc hoàn cảnh đưa đẩy; ことになっている diễn tả nội quy, quy tắc cố định hoặc kế hoạch đã ấn định.', 'Phân biệt rõ với ことにした (tự cá nhân mình chủ động quyết định làm).', 7),
(105, 103, 'N3_GR_03_TOSHITARA', 'N3', 'Thể thông thường + としたら / とすれば / とすると', 'Thể thông thường + としたら / とすれば / とすると', 'Giả sử như nếu... thì...', 'Đặt ra một tình huống giả định (thường chưa xảy ra hoặc không có thật ở hiện tại) để bàn luận khả năng hay hệ quả tiếp theo.', 'Phân biệt với たら thông thường: としたら thuần túy mang tính giả thiết ("giả sử rằng").', 1),
(106, 103, 'N3_GR_03_SAE_BA', 'N3', 'Nさえ〜ば / V(ます)さえすれば', '[N + (trợ từ) + さえ + Vば/Aければ] | [V(bỏ ます) + さえ + すれば]', 'Chỉ cần... thôi thì (mọi thứ khác đều ổn)...', 'Nhấn mạnh một điều kiện tối thiểu duy nhất: chỉ cần thỏa mãn điều kiện đó là đủ đạt được kết quả mong muốn.', 'Đi với danh từ bỏ が/を; đi với tính từ đổi Aい -> Aく + さえあれば / Aな -> Aで + さえあれば.', 2),
(107, 103, 'N3_GR_03_NAI_KOTO_NI_WA', 'N3', 'V-ない / Aくない + ことには + (Phủ định)', 'Thể ない + ことには + (Vế sau phủ định / không thể)', 'Nếu không... thì không thể (khó mà)...', 'Nhấn mạnh rằng chừng nào chưa làm bước điều kiện V thì kết quả ở vế sau hoàn toàn không thể tiến triển.', 'Vế sau luôn là câu mang nghĩa phủ định hoặc bất khả năng.', 3),
(108, 103, 'N3_GR_03_TATOE_TEMO', 'N3', 'たとえ〜ても / たとえ〜でも', 'たとえ + Thể thông thường (chia て) + も / ても / でも', 'Cho dù... đi chăng nữa thì vẫn...', 'Nhấn mạnh mức độ giả định cực đoan: ngay cả khi tình huống xấu/khó nhất xảy ra đi nữa thì ý chí hoặc kết quả vẫn không đổi.', 'Phó từ たとえ ở đầu câu hay đi cặp với ても / でも ở cuối vế điều kiện.', 4),
(109, 103, 'N3_GR_03_NI_SHITEMO', 'N3', 'Thể thông thường + にしても / としても', 'V / A / N(bỏ だ) + にしても / としても', 'Dù cho là... / Ngay cả nếu tính là... đi nữa thì...', 'Tạm thừa nhận một tình huống/lập trường giả định làm tiền đề rồi nêu đánh giá khách quan rằng điều gì đó vẫn đáng lưu ý.', 'Thường dùng cặp: AにしてもBにしても (Dù là A hay B đi nữa thì đều...).', 5),
(110, 103, 'N3_GR_03_MONONO', 'N3', 'Thể thông thường + ものの', 'V / Aい / Aな+な(である) / N+である + ものの', 'Tuy rằng..., nhưng thực tế thì lại...', 'Công nhận vế trước đúng là đã làm/tồn tại nhưng thực tế vế sau chưa đạt kỳ vọng hoặc xảy ra điều ngược lại.', 'Văn viết trang trọng hơn けれど/のに, hay dùng trong bài bình luận hoặc kể chuyện nhật ký.', 6),
(111, 103, 'N3_GR_03_TEWA_NAKUTEWA', 'N3', 'V-ては / V-なくては (Đánh giá điều kiện)', 'V-ては + (kết quả xấu) | V-なくては + (không ổn / phải)', 'Nếu cứ làm thế thì... / Nếu không làm thế thì không được...', 'V-ては đưa ra tình huống không nên lặp lại dẫn đến hậu quả không tốt; V-なくては diễn tả sự cần thiết bắt buộc.', 'Trong khẩu ngữ V-ては hay rút gọn thành ちゃ (寝ちゃダメ), V-なくては thành なくちゃ.', 7),
(112, 104, 'N3_GR_04_HODO', 'N3', 'V / A / N + ほど / 〜ば〜ほど', 'Thể thông thường / N + ほど | [Aば/Vば + V/A + ほど]', 'Đến mức... / Càng... lại càng...', 'ほど diễn tả mức độ cao (đến mức muốn khóc, không gì bằng...); cấu trúc 〜ば〜ほど diễn tả sự tỷ lệ thuận giữa hai biến đổi.', 'Chú ý chia đúng trước ほど: động từ giữ thể ngắn, với cụm 〜ば〜ほど phải lặp lại cùng từ (VD: 読めば読むほど).', 1),
(113, 104, 'N3_GR_04_KURAI_GURAI', 'N3', 'Thể thông thường / N + くらい・ぐらい', 'V / A / N + くらい (cũng có thể... / đến độ...)', 'Tới mức..., ít nhất cỡ... (đánh giá mức độ nhẹ hoặc cao)', 'Diễn tả mức độ ví von ("đến độ...") hoặc giảm nhẹ sự việc ("ít ra chuyện cỡ như thế thì...").', 'Trong nhiều câu mức độ có thể thay thế cho ほど, nhưng chỉ くらい mới dùng hạ thấp mức độ ("ít nhất mỗi lời cảm ơn cũng...").', 2),
(114, 104, 'N3_GR_04_IPPOU_DA', 'N3', 'V-る + 一方だ', 'Động từ biến đổi (体 từ điển: 増える, 減る, 悪化する...) + 一方だ', 'Càng ngày càng..., liên tục theo một chiều hướng...', 'Nhấn mạnh một khuynh hướng biến đổi liên tục tăng hoặc giảm không có dấu hiệu dừng lại (thường thiên về cảnh báo tiêu cực hoặc biến đổi mạnh).', 'Chỉ đi với động từ mang tính biến đổi theo thời gian (増える, 減る, 上がる, 下がる, 悪くなる...).', 3),
(115, 104, 'N3_GR_04_TSUTSU_ARU', 'N3', 'V(bỏ ます) + つつある', 'Động từ bỏ ます (mang nghĩa thay đổi) + つつある', 'Đang dần dần (biến chuyển từng bước...)', 'Cách nói văn viết/bản tin trang trọng của 〜てきている, diễn tả một sự biến đổi đang tiến triển rõ rệt tại thời điểm nói.', 'Thường dùng trong báo chí, tin tức kinh tế - xã hội, không dùng cho hành động thường ngày như "Tôi đang ăn cơm".', 4),
(116, 104, 'N3_GR_04_KIRU_KIRENAI', 'N3', 'V(bỏ ます) + きる / きれる / きれない', 'Động từ bỏ ます + きる (làm hết sạch) / きれる (đủ sức) / きれない (không xuể)', 'Làm trọn vẹn tới cuối / Không thể làm hết xuể được...', 'Gắn sau gốc động từ thể ます để chỉ sự hoàn tất tuyệt đối (読みきる = đọc hết) hoặc không thể giải quyết hết số lượng quá nhiều (数えきれない).', 'Không dùng V-きらない mà hay dùng dạng khả năng phủ định V-きれない (nhiều đến mức không hết).', 5),
(117, 104, 'N3_GR_04_DAKE', 'N3', 'Thể thông thường / N + だけ / できるだけ', 'V / A / N + だけ (mức độ tối đa hoặc chỉ giới hạn)', 'Chỉ... / Hết mức có thể... / Bao nhiêu thì...', 'Ngoài nghĩa "chỉ..." ở N5, N3 học できるだけ (hết sức có thể) và V-たいだけ (muốn bao nhiêu tùy thích) hoặc V-るだけ + Kết quả.', 'Cần phân biệt だけ (chỉ giới hạn) với ばかり (toàn là... - chê nhiều).', 6),
(118, 104, 'N3_GR_04_BAKARI_DE_NAKU', 'N3', 'Thể thông thường / N + だけでなく / ばかりでなく', '[Thể thông thường / N] + だけでなく / ばかりでなく〜も', 'Không chỉ A mà còn cả B nữa...', 'Nối hai vế cùng chiều để nhấn mạnh ngoài điều hiển nhiên A còn mở rộng thêm phạm vi B.', 'Vế sau rất hay kết hợp cùng trợ từ も hoặc liên từ さらに・しかも.', 7),
(119, 105, 'N3_GR_05_HAZU_GA_NAI', 'N3', 'Thể thông thường / Nの + はずがない', 'V / Aい / Aな+な / N+の + はずがない / はずはありません', 'Chắc chắn không thể nào có chuyện... được', 'Phủ định mạnh mẽ dựa trên suy luận logic hoặc bằng chứng thực tế sẵn có (người nói tin 99% điều đó vô lý).', 'Phân biệt với わけがない: はずがない nghiêng về tính toán logic thực tế; わけがない phủ định quyết liệt dựa theo lý lẽ hiển nhiên.', 1),
(120, 105, 'N3_GR_05_WAKE_DA_DEWA_NAI', 'N3', 'Thể thông thường + わけだ / わけではない', 'V / Aい / Aな+な / N+な・の + わけだ / わけではない', 'Thảo nào, hèn gì... / Không hẳn là... đâu', 'わけだ biểu thị sự vỡ lẽ logic từ thông tin vừa nghe ("hèn gì..."); わけではない phủ định một phần ("tuy nhiên không hẳn là hoàn toàn như thế").', 'Rất dễ nhầm cặp: わけではない (không hẳn thế — phủ định nhẹ 1 phần) vs わけがない (hoàn toàn vô lý — phủ định 100%).', 2),
(121, 105, 'N3_GR_05_WAKE_NIWA_IKANAI', 'N3', 'V-る / V-ない + わけにはいかない / わけがない', 'V(từ điển / ない) + わけにはいかない | Thể thông thường + わけがない', 'Không thể nào làm vậy được (vì lý do đạo đức/quy định) / Làm gì có chuyện...', 'わけにはいかない chỉ dù muốn nhưng vì hoàn cảnh, trách nhiệm, hứa hẹn mà "không thể làm thế" (hoặc V-ないわけにはいかない = bắt buộc phải làm).', 'Chú ý nghĩa kép: 休むわけにはいかない (không thể nghỉ được) và 行かないわけにはいかない (không thể không đi = phải đi).', 3),
(122, 105, 'N3_GR_05_NI_CHIGAINAI', 'N3', 'Thể thông thường (N・Aな bỏ だ) + に違いない', 'V / Aい / Aな / N + に違いない / に相違ない', 'Chắc chắn là..., nhất định không sai vào đâu được...', 'Diễn đạt suy đoán có độ chắc chắn rất cao (khoảng 90%+) dựa vào dấu hiệu thực tế người nói trực tiếp nhìn/cảm nhận thấy.', 'Mang sắc thái suy đoán chủ quan nhưng tự tin của người nói (hạn chế dùng cho kế hoạch tương lai chắc chắn kiểu lịch tàu).', 4),
(123, 105, 'N3_GR_05_OSORE_GA_ARU', 'N3', 'V-る / Nの + 恐れがある', 'V(từ điển) / N + の + 恐れがある', 'Có nguy cơ là..., e rằng sẽ xảy ra (chuyện xấu)...', 'Cảnh báo trang trọng trong tin tức, thời tiết, hướng dẫn y tế về một rủi ro hoặc tác hại xấu có khả năng xảy ra.', 'Chỉ dùng cho sự việc TIÊU CỰC (bão đổ bộ, sạt lở, rò rỉ dữ liệu...), không bao giờ dùng cho việc may mắn!', 5),
(124, 105, 'N3_GR_05_BEKI_DA', 'N3', 'V-る / する -> すべき + べきだ・べきではない', 'Động từ thể từ điển (する -> するべき / すべき) + べきだ', 'Nên..., đáng lẽ phải (theo đạo đức, quy chuẩn xã hội)...', 'Khẳng định điều cần làm hoặc không nên làm theo lẽ phải, trách nhiệm xã hội hay chuẩn mực chung.', 'Thể phủ định là 〜べきではない; quá khứ べきだった diễn tả hối tiếc ("đáng lẽ nên làm..."). Động từ する hay viết là すべき.', 6),
(125, 105, 'N3_GR_05_TOWA_KAGIRANAI', 'N3', 'Thể thông thường + とは限らない', 'V / Aい / Aな(だ) / N(だ) + とは限らない', 'Không hẳn lúc nào cũng..., chưa chắc đã...', 'Phủ định một suy nghĩ khuôn mẫu hay quy luật phổ biến ("không phải cứ X là nhất định Y").', 'Cực hay đi cùng cặp phó từ 必ずしも / いつも / 誰でも ở đầu câu để giảm tính khẳng định tuyệt đối.', 7),
(126, 106, 'N3_GR_06_TSUMORI_DE', 'N3', 'Nの / V-た / V-ない + つもりで', 'N + の + つもりで / V-た + つもりで', 'Cứ coi như là..., với tâm thế như thể là...', 'Khác với 〜つもりです ở N4 ("dự định"), ở N3 Nのつもりで / Vたつもりで mang nghĩa "tự nhủ/tưởng tượng bản thân ở vị trí đó" để hành động.', 'Hay gặp trong lời khuyên khích lệ: 本番のつもりで練習する (Luyện tập với tâm thế như đang thi thật).', 1),
(127, 106, 'N3_GR_06_FURI_O_SURU', 'N3', 'V-る / V-た / V-ている / Nの + ふりをする', 'Thể thông thường (N+の / Aな+な) + ふりをする', 'Giả vờ làm như..., làm bộ...', 'Diễn tả hành vi cố ý giả bộ bên ngoài khác với sự thật bên trong (giả vờ ngủ, giả vờ không biết, giả vờ bận).', 'Chú ý cách nối danh từ: 知らないふり (giả vờ không biết), 眠ったふり (giả vờ ngủ).', 2),
(128, 106, 'N3_GR_06_GACHI', 'N3', 'V(bỏ ます) / N + がち', 'V(bỏ ます) / N + がちだ / がちなN / がちに', 'Hay có xu hướng..., dễ mắc phải (thường theo hướng tiêu cực)...', 'Nói về một khuynh hướng lặp lại khá thường xuyên (hay quên, dễ ốm, dễ lười, hay có nhiều mưa/mây).', 'Hạn chế dùng cho thói quen tốt; chủ yếu dùng cho nhược điểm, bệnh vặt hoặc thời tiết âm u (曇りがち).', 3),
(129, 106, 'N3_GR_06_PPOI', 'N3', 'N / A(bỏ い) / V(bỏ ます) + っぽい', 'N / V(bỏ ます) / A(bỏ い) + っぽい (chia như tính từ い)', 'Có vẻ..., giống như..., hay dễ nổi... (sắc thái khẩu ngữ)', 'Diễn tả đặc tính nhìn/cảm nhận thấy bên ngoài giống với đối tượng nào đó (trẻ con, người lớn) hoặc tính cách hay dễ xảy ra (hay quên, nóng tính).', 'Cụm cực hay gặp trong N3: 子供っぽい (trẻ con), 忘れっぽい (hay quên), 怒りっぽい (hay cáu).', 4),
(130, 106, 'N3_GR_06_RASHII', 'N3', 'Thể thông thường + らしい / N + らしい', 'Thể thông thường -> Nghe nói... | N + らしい -> Rất ra dáng, đúng chất N...', 'Nghe nói là... / Mang đúng nét đặc trưng tiêu biểu của...', 'Hai cách dùng trọng tâm N3: (1) truyền đạt thông tin nghe được có cơ sở; (2) đánh giá đúng chuẩn mực ("ra dáng mùa xuân", "đúng phong cách anh ấy").', 'Phân biệt Nっぽい (hơi giống/nhiều khi chê giống trẻ con) vs Nらしい (khen đúng chuẩn mực/đặc trưng đẹp của N).', 5),
(131, 106, 'N3_GR_06_YOUNI_MIERU', 'N3', 'V / A / Nの + ように見える / と言われる', 'Thể thông thường (N+の / Aな+な) + ように見える / と言われている', 'Trông có vẻ như là... / Được người ta nói rằng là...', '〜ように見える miêu tả nhận xét từ vẻ ngoài nhìn thấy; 〜と言われている truyền đạt nhận định chung được lưu truyền rộng rãi.', 'Cần chú ý chia danh từ trước ように見える luôn có の (VD: 学生のように見える).', 6),
(132, 106, 'N3_GR_06_YOU_GA_NAI', 'N3', 'V(bỏ ます) + ようがない', 'Động từ bỏ ます + ようがない / ようもない', 'Không còn cách nào để..., bó tay không thể làm sao được...', 'Nhấn mạnh tình trạng hoàn toàn bế tắc về phương pháp thực hiện dù muốn làm.', 'Khác với 〜られない (năng lực không đủ); 〜ようがない nhấn mạnh "không tồn tại bất kỳ cách nào để xử lý".', 7),
(133, 107, 'N3_GR_07_NI_TAISHITE', 'N3', 'N + に対して / V-るの + に対して', 'N + に対して(は) | Mệnh đề thể thông thường + の + に対して', 'Đối với (đối tượng hướng tới) / Trái ngược với A thì B lại...', 'Mang 2 nghĩa chính: (1) thái độ, hành xử đối với ai/cái gì; (2) đối chiếu hai sự vật tương phản nhau rõ rệt.', 'Khi đặt giữa 2 mệnh đề để đối chiếu, động từ/tính từ vế đầu phải thêm の trước に対して.', 1),
(134, 107, 'N3_GR_07_IPPOU_DE', 'N3', 'Thể thông thường + 一方(で)', 'V / Aい / Aな+な(である) / N+である + 一方で', 'Một mặt thì..., nhưng mặt khác thì lại...', 'Trình bày hai mặt song song hoặc đối lập của cùng một sự vật, con người hoặc hiện tượng xã hội.', 'Phân biệt kỹ với 〜一方だ ("càng ngày càng...") nằm ở cuối câu, còn 一方で đứng nối giữa hai vế.', 2),
(135, 107, 'N3_GR_07_HANMEN', 'N3', 'Thể thông thường + 反面', 'V / Aい / Aな+な(である) / N+の・である + 反面', 'Mặt khác, trái lại thì... (nhấn mạnh 2 mặt đối lập của cùng sự việc)', 'Nhìn nhận song song mặt tích cực và mặt tiêu cực cùng tồn tại trong một đối tượng duy nhất.', 'Chủ yếu dùng cho cùng một chủ thể có 2 mặt đối lập (lợi vs hại), không dùng nối 2 người khác nhau (dùng に対して).', 3),
(136, 107, 'N3_GR_07_KUSE_NI', 'N3', 'V / A / Nの + くせに', 'Thể thông thường (Aな+な / N+の) + くせに', 'Thế mà lại..., rõ ràng là... vậy mà... (chê trách, mỉa mai)', 'Phê phán hoặc trách móc nhẹ đối phương có lời nói/hành động trái ngược với năng lực, tuổi tác hoặc hoàn cảnh thực tế của họ.', 'KHÔNG BAO GIỜ dùng cho chính bản thân mình để khen hay nói trang trọng, vì mang sắc thái trách móc/coi thường.', 4),
(137, 107, 'N3_GR_07_WARI_NI', 'N3', 'Thể thông thường + わりに(は)', 'V / Aい / Aな+な / N+の + わりに(は)', 'Tuy là... nhưng so với mức đó thì... (bất ngờ vượt/kém tiêu chuẩn)', 'So sánh thực tế với tiêu chuẩn thông thường suy ra từ vế trước (VD: rẻ mà lại ngon bất ngờ, hoặc học nhiều mà kết quả lại thấp).', 'Khác với くせに (chỉ trách móc người), わりに dùng trung tính cho cả đồ vật, giá cả, thời tiết và khen ngợi.', 5),
(138, 107, 'N3_GR_07_NIMO_KAKAWARAZU', 'N3', 'Thể thông thường / N + にもかかわらず', 'V / A / N(bỏ だ) + にもかかわらず', 'Mặc dù vậy mà vẫn... (trang trọng hơn のに)', 'Văn viết trang trọng biểu thị kết quả hoàn toàn trái ngược với điều kiện khó khăn hay cảnh báo ở vế trước.', 'Danh từ nối TRỰC TIẾP với にもかかわらず (KHÔNG chèn の hay だ!).', 6),
(139, 107, 'N3_GR_07_MUSHIRO', 'N3', 'N・V + より（は）、むしろ〜', '(〜より) むしろ + Nhận định tốt hơn / đúng bản chất hơn', 'Đúng hơn là..., thà là... còn hơn', 'Đưa ra phương án hoặc đánh giá sát nghĩa/phù hợp hơn khi so sánh hai sự lựa chọn hay hai cách hiểu.', 'Hay đi cặp với より(は): Aというより、むしろB (Nói là A thì thà nói B đúng hơn).', 7),
(140, 108, 'N3_GR_08_NI_TSUITE_KANSHITE', 'N3', 'N + について / に関して（は）', 'N + について(のN) / N + に関して(のN)', 'Về..., liên quan đến chủ đề/vấn đề...', 'Nêu chủ đề trọng tâm của cuộc thảo luận, bài nghiên cứu hoặc thông báo; に関して mang sắc thái trang trọng và phạm vi rộng hơn について.', 'Khi đứng trước danh từ để bổ nghĩa dùng についての / に関する + Danh từ.', 1),
(141, 108, 'N3_GR_08_NI_TOTTE', 'N3', 'N(người / tổ chức) + にとって', 'N + にとって(は) / にとっての + N', 'Đối với (đứng từ lập trường, góc nhìn của)...', 'Đưa ra đánh giá tính chất (quan trọng, khó khăn, quý giá, có lợi...) nhìn từ góc độ của một đối tượng cụ thể.', 'Phân biệt với に対して (hướng hành động/thái độ về phía ai): にとって nêu "đứng trên lập trường của N thì thấy như thế nào".', 2),
(142, 108, 'N3_GR_08_TO_SHITE', 'N3', 'N + として（は） / としての + N', 'N + として(は) / としての + N', 'Với tư cách là..., dưới danh nghĩa/vai trò là...', 'Xác định vai trò, nghề nghiệp, mục đích hoặc vị thế của chủ thể khi thực hiện hành động hay đưa ra đánh giá.', 'Chú ý: muốn bổ nghĩa cho danh từ phía sau bắt buộc thêm の -> としての (VD: 親としての責任).', 3),
(143, 108, 'N3_GR_08_NI_YORU_TO', 'N3', 'N(nguồn tin) + によると / によれば', 'Nguồn tin + によると / によれば + 〜そうだ・ということだ', 'Theo như (tin tức, báo cáo, lời ai đó)... thì...', 'Dẫn nguồn thông tin trước khi truyền đạt lại nội dung ở cuối câu (cuối câu phải có đuôi truyền đạt そうだ / ということだ / らしい).', 'Không dùng cho suy đoán chủ quan của bản thân, và không quên đuôi truyền đạt thông tin ở cuối câu.', 4),
(144, 108, 'N3_GR_08_TO_IU_KOTO_DA', 'N3', 'Thể thông thường + ということだ / とのことだ', 'Thể thông thường + ということだ / とのことだ', 'Có nghĩa là... / Nghe nói rằng là...', 'Hai sắc thái N3: (1) truyền đạt tin tức lịch sự (gần giống そうだ); (2) diễn giải tóm tắt lại ý nghĩa ("tức là...").', 'Hay đi cùng với つまり ở đầu câu khi tóm tắt nội dung đọc hiểu: つまり〜ということだ.', 5),
(145, 108, 'N3_GR_08_TE_MIRU_TO_HAJIMETE', 'N3', 'V-てみると / V-てはじめて', 'V-てみると (thử xong mới thấy) / V-てはじめて (sau khi làm mới lần đầu nhận ra)', 'Thử làm thì mới nhận ra... / Phải đến khi trải qua mới hiểu được...', 'V-てみると nêu phát hiện bất ngờ sau khi thử; V-てはじめて nhấn mạnh sự thức tỉnh sau một trải nghiệm cụ thể.', 'Vế trước là hành động trực tiếp trải nghiệm thực tế, vế sau là sự nhận thức.', 6),
(146, 108, 'N3_GR_08_YOUNI_IU', 'N3', 'V-る / V-ない + ように言う・伝える・注意する', 'V(từ điển / ない) + ように + 言う / 頼む / 注意する', 'Nhắn bảo / dặn dò / yêu cầu ai đó hãy làm (hoặc đừng làm)...', 'Chuyển lời đề nghị, khuyên nhủ hoặc mệnh lệnh gián tiếp sang câu tường thuật.', 'Cần đổi thể mệnh lệnh/nhờ vả (てください -> V-るように; ないでください -> V-ないように).', 7),
(147, 109, 'N3_GR_09_TE_TAMARANAI', 'N3', 'A-くて / Aなで / V-て + たまらない・てならない', 'Aい->くて / Aな->で / V-て + たまらない (quá không chịu nổi) / てならない (tự nhiên dâng trào)', 'Quá mức... đến không chịu nổi / Vô cùng...', 'Diễn tả cảm xúc tự nhiên, cơn đau hay sự nóng ruột dâng lên tột độ không kiềm chế được (rất nhớ, rất buồn, nóng quá, hồi hộp quá).', 'Thường chỉ dùng cho cảm giác tự phát của ngôi thứ 1 (bản thân), KHÔNG dùng với mệnh lệnh hoặc mong cầu ý chí.', 1),
(148, 109, 'N3_GR_09_TE_HOSHII', 'N3', 'Nに + V-てほしい / V-てもらいたい', 'Người (に) + V-てほしい / V-てもらいたい / V-ないでほしい', 'Muốn ai đó làm (hoặc đừng làm) điều gì cho mình...', 'Thể hiện mong muốn trực tiếp hướng tới hành động của người khác; 〜てもらいたい / 〜ていただきたい lịch sự hơn 〜てほしい.', 'Dạng phủ định muốn ai đừng làm là V-ないでほしい (KHÔNG nói V-てほしくない khi khuyên người khác dừng hành động).', 2),
(149, 109, 'N3_GR_09_ZUNI_NAIDE', 'N3', 'V(chia ない, bỏ ない) + ずに / V-ないで', 'V(ない bỏ ない; する -> せず) + ずに (văn viết/trang trọng hơn ないで)', 'Không làm A mà đã làm B / Thay vì A lại làm B', 'Thực hiện hành động B trong trạng thái bỏ qua hành động A (như ra ngoài không mang ô, ngủ quên không tắt đèn).', 'Nhớ ngoại lệ duy nhất hay ra thi: する -> せずに (KHÔNG viết しずに!).', 3),
(150, 109, 'N3_GR_09_PPANASHI', 'N3', 'V(bỏ ます) + っぱなし', 'Động từ bỏ ます + っぱなし(だ / にする)', 'Cứ để mặc nguyên trạng thái đó mà không dọn/tắt/đóng lại', 'Thường mang sắc thái phàn nàn hành động sau khi thực hiện lẽ ra phải thu dọn/đóng lại nhưng lại bỏ mặc bừa bãi.', 'Khác với 〜てある (có mục đích bày sẵn gọn gàng), っぱなし mang ý thiếu trách nhiệm/quên thu dọn.', 4),
(151, 109, 'N3_GR_09_KAKERU_KAKE', 'N3', 'V(bỏ ます) + かける / かけだ / かけのN', 'Động từ bỏ ます + かける / かけの + N', 'Làm dở dang giữa chừng / Suýt chút nữa thì (bắt đầu chuyển sang trạng thái)...', 'Chỉ hành động bắt đầu làm nhưng còn dở dang chưa xong (uống dở, đọc dở) hoặc khoảnh khắc sắp xảy ra (chết lịm, suýt quên).', 'Khi bổ nghĩa danh từ dùng かけのN: 読みかけの本 (cuốn sách đang đọc dở).', 5),
(152, 109, 'N3_GR_09_MUKI_MUKE', 'N3', 'N + 向き / N + 向け', 'Danh từ (đối tượng) + 向け (làm riêng cho ai) / 向き (tình cờ hợp với ai)', 'Dành riêng cho (đối tượng)... / Thích hợp với...', 'N向け chỉ sản phẩm được thiết kế có chủ đích cho đối tượng N; N向き chỉ tính chất tự nhiên vốn phù hợp với N (dù không làm riêng cho N).', 'Cặp phân biệt cực kỳ điển hình ở N3: Sách viết riêng cho trẻ em -> 子供向け; Phim nhẹ nhàng hợp cho cả trẻ em -> 子供向き.', 6),
(153, 109, 'N3_GR_09_NUKU', 'N3', 'V(bỏ ます) + 抜く', 'Động từ bỏ ます + 抜く (ぬく)', 'Làm đến tận cùng, cố gắng vượt mọi khó khăn tới giây phút cuối', 'Nhấn mạnh ý chí kiên cường hoàn thành công việc khó nhọc tới tận đích (suy nghĩ nát óc 考え抜く, chạy tới đích 走り抜く).', 'Khác với 〜きる (chỉ hoàn thành hết về số lượng/độ dài), 〜抜く nhấn mạnh tinh thần nỗ lực vượt khó.', 7),
(154, 110, 'N3_GR_10_TE_MISERU', 'N3', 'V-て + みせる', 'Động từ thể て + みせる', 'Quyết tâm làm cho mọi người nhìn thấy / Làm thử cho người khác xem', 'Hai ý nghĩa: (1) biểu diễn/làm mẫu cho ai xem; (2) thề quyết tâm nhất định sẽ chứng minh bản thân thành công.', 'Phân biệt với 〜てみる (bản thân làm thử xem kết quả ra sao), 〜てみせる hướng tới người xem hoặc khẳng định quyết tâm.', 1),
(155, 110, 'N3_GR_10_YOU_TO_SURU', 'N3', 'V(ý chí: よう/おう) + とする', 'Thể ý chí (V-よう / V-おう) + とする・としている', 'Đang định làm..., đang cố làm... / Đúng khoảnh khắc sắp sửa...', 'Diễn tả (1) khoảnh khắc ngay trước khi bắt đầu hành động; (2) nỗ lực cố gắng nhưng có thể chưa thành công (V-ようとしても〜ない).', 'Nếu kết hợp V-ようとする + ときに: đúng lúc sắp sửa làm thì xảy ra việc khác.', 2),
(156, 110, 'N3_GR_10_KOTO_GA_ARU', 'N3', 'V-る / V-ない + ことがある', 'Động từ thể từ điển / thể ない + ことがある', 'Thỉnh thoảng có lúc làm (hoặc không làm)...', 'Khác hẳn với N5 (V-たことがある = "đã từng có kinh nghiệm"): khi đi với hiện tại V-る/V-ない, mẫu này nói về tần suất "đôi khi có lúc xảy ra".', 'Hay xuất hiện câu bẫy chia thì trong N3: "Đôi khi tôi bỏ bữa sáng" -> 食べないことがある (KHÔNG dùng 食べた!).', 3),
(157, 110, 'N3_GR_10_KOTO_WA_NAI', 'N3', 'V-る + ことはない', 'Động từ thể từ điển + ことはない / こともない', 'Không cần thiết phải làm... đến thế đâu', 'Dùng để trấn an hoặc khuyên nhủ người đối diện rằng không cần thiết phải lo lắng hay vất vả làm điều gì.', 'Sắc thái nhẹ nhàng khích lệ (khác với V-てはいけない = cấm).', 4),
(158, 110, 'N3_GR_10_CASUAL_CONTRACTION', 'N3', '〜てる / 〜とく / 〜ちゃう (Rút gọn hội thoại)', 'V-ている -> V-てる | V-ておく -> V-とく | V-てしまう -> V-ちゃう・じゃう', 'Dạng nói rút gọn tự nhiên trong giao tiếp thân mật tiếng Nhật', 'Các biến âm cực phổ biến trong anime, đời sống và phần nghe hiểu JLPT N3 để tăng tốc độ giao tiếp thân mật.', 'Tuyệt đối KHÔNG dùng các dạng rút gọn này trong email công ty, báo cáo hay khi nói chuyện với sếp/khách hàng.', 5),
(159, 110, 'N3_GR_10_KEIGO_POLITE_REQUEST', 'N3', 'お・ご + V / Danh từ + くださる / いただく (N3)', 'おV(ます) + ください / くださいます | ごN + いただく・いただけますか', 'Kính ngữ giao tiếp lịch sự (Xin vui lòng... / Rất cảm kích được quý vị...)', 'Mẫu kính ngữ thực chiến dùng ở công sở Nhật, dịch vụ khách hàng và email xin phép/cảm ơn trang trọng.', 'Nhớ phân biệt tiền tố お (thuần Nhật: お名前, お待ちください) với ご (Hán Nhật: ご連絡, ご案内, ご協力).', 6),
(160, 110, 'N3_GR_10_KOTO_WA_GA', 'N3', 'V / A + ことは + (lặp lại) + が', '[V-る / Aい / Aな] + ことは + [lặp lại từ đó] + が〜', 'Công nhận là có... thật đấy, nhưng mà...', 'Thừa nhận một sự thật hay ưu điểm ở vế đầu rồi chuyển sang nêu hạn chế, băn khoăn hoặc điều đáng tiếc ở vế sau.', 'Phải lặp lại đúng động từ hoặc tính từ ở hai bên ことは (VD: 美味しいことは美味しいが, 読めることは読めるが).', 7);

INSERT INTO jlpt_grammar_examples (grammar_point_id, japanese_text, reading_text, vietnamese_translation, display_order) VALUES
(91, '温かい（　）、どうぞスープを召し上がってください。', 'あたたかいうちに、どうぞスープをめしあがってください。', 'Trong lúc súp còn nóng, xin mời bạn dùng ngay đi ạ.', 1),
(91, '日本語のニュースを毎日聞いているうちに、少しずつ分かるようになりました。', 'にほんごのニュースをまいにちきいているうちに、すこしずつわかるようになりました。', 'Trong lúc nghe tin tức tiếng Nhật mỗi ngày, tôi đã dần dần hiểu được.', 2),
(92, '夏休みの間、毎日アルバイトをしていました。', 'なつやすみのあいだ、まいにちアルバイトをしていました。', 'Suốt kỳ nghỉ hè, ngày nào tôi cũng đi làm thêm.', 1),
(92, '電車に乗っている間に、うっかり寝てしまいました。', 'でんしゃにのっているあいだに、うっかりねてしまいました。', 'Trong lúc đang ngồi trên tàu, tôi đã lỡ ngủ quên mất.', 2),
(93, '大切な会議の最中に、携帯電話が鳴ってしまいました。', 'たいせつなかいぎのさいちゅうに、けいたいでんわがなってしまいました。', 'Đúng giữa lúc cuộc họp quan trọng đang diễn ra thì điện thoại lại reo.', 1),
(93, 'シャワーを浴びている最中に、玄関のチャイムが鳴りました。', 'シャワーをあびているさいちゅうに、げんかんのチャイムがなりました。', 'Đúng lúc tôi đang tắm vòi sen thì chuông cửa nhà kêu.', 2),
(94, 'よく説明を聞いてからでないと、正確な判断はできません。', 'よくせつめいをきいてからでないと、せいかくなはんだんはできません。', 'Nếu chưa nghe giải thích kỹ thì không thể phán đoán chính xác được.', 1),
(94, '宿題を終えてからでなければ、ゲームをしてはいけません。', 'しゅくだいをおえてからでなければ、ゲームをしてはいけません。', 'Nếu chưa làm xong bài tập thì không được phép chơi game.', 2),
(95, '電車から降りる際は、足元にご注意ください。', 'でんしゃからおりるさいは、あしもとにごちゅういください。', 'Khi xuống tàu, xin quý khách vui lòng chú ý bước chân.', 1),
(95, '日本へ留学した際に、多くの親切な人々に出会いました。', 'にほんへりゅうがくしたさいに、おおくのしんせつなひとびとにであいました。', 'Vào dịp sang Nhật du học, tôi đã gặp gỡ rất nhiều người tốt bụng.', 2),
(96, 'この古い写真を見るたびに、大学時代の思い出が蘇ります。', 'このふるいしゃしんをみるたびに、だいがくじだいのおもいでがよみがえります。', 'Cứ mỗi lần xem tấm ảnh cũ này, kỷ niệm thời đại học lại ùa về.', 1),
(96, '出張のたびに、家族へお土産を買って帰ります。', 'しゅっちょうのたびに、かぞくへおみやげをかってかえります。', 'Cứ mỗi lần đi công tác là tôi lại mua quà về cho gia đình.', 2),
(97, '郵便局へ行くついでに、この手紙も出してもらえませんか。', 'ゆうびんきょくへいくついでに、このてがみもだしてもらえませんか。', 'Nhân tiện ra bưu điện, bạn gửi giúp mình luôn lá thư này được không?', 1),
(97, '銀行へ寄ったついでに、近くのスーパーで買い物をしてきました。', 'ぎんこうへよったついでに、ちかくのスーパーでかいものをしてきました。', 'Tiện thể ghé ngân hàng, tôi đã đi mua sắm ở siêu thị gần đó luôn.', 2),
(98, '先生の丁寧な指導のおかげで、無事にN3に合格できました。', 'せんせいのていねいなしどうのおかげで、ぶじにエヌさんにごうかくできました。', 'Nhờ sự chỉ dẫn tận tình của thầy, tôi đã đỗ N3 thuận lợi.', 1),
(98, '新しいアプリを使ったおかげで、単語が早く覚えられます。', 'あたらしいアプリをつかったおかげで、たんごがはやくおぼえられます。', 'Nhờ dùng ứng dụng mới mà tôi nhớ từ vựng rất nhanh.', 2),
(99, '昨夜遅くまでスマホを見ていたせいで、寝坊してしまいました。', 'さくやおそくまでスマホをみていたせいで、ねぼうしてしまいました。', 'Tại tối qua xem điện thoại muộn quá nên tôi đã ngủ quên mất.', 1),
(99, '雨が降ったせいで、楽しみにしていた試合が中止になりました。', 'あめがふったせいで、たのしみにしていたしあいがちゅうしになりました。', 'Tại trời mưa nên trận đấu mà tôi mong chờ đã bị hủy mất.', 2),
(100, '人によって考え方や感じ方はまったく異なります。', 'ひとによってかんがえかたやかんじかたはまったくことなります。', 'Tùy từng người mà cách nghĩ và cảm nhận hoàn toàn khác nhau.', 1),
(100, '地震によって多くの建物や道路が大きな被害を受けました。', 'じしんによっておおくのたてものやどうろがおおきなひがいをうけました。', 'Do trận động đất mà nhiều tòa nhà và con đường bị thiệt hại nặng.', 2),
(101, '形が富士山に似ていることから、この山は郷土富士と呼ばれています。', 'かたちがふじさんににていることから、このやまはきょうどふじとよばれています。', 'Từ việc hình dáng giống núi Phú Sĩ nên ngọn núi này được gọi là Phú Sĩ quê hương.', 1),
(101, '道が濡れていることから、昨夜遅くに雨が降ったことが分かります。', 'みちがぬれていることから、さくやおそくにあめがふったことがわかります。', 'Từ việc mặt đường bị ướt có thể biết đêm muộn hôm qua trời đã mưa.', 2),
(102, '合格を知った時、嬉しさのあまり涙が出てしまいました。', 'ごうかくをしったとき、うれしさのあまりなみだがでてしまいました。', 'Khi biết tin đỗ, vì quá vui mừng mà nước mắt tôi cứ thế tuôn rơi.', 1),
(102, '面接で緊張したあまり、準備していた言葉を忘れてしまいました。', 'めんせつできんちょうしたあまり、じゅんびしていたことばをわすれてしまいました。', 'Vì quá căng thẳng trong buổi phỏng vấn nên tôi quên sạch lời đã chuẩn bị.', 2),
(103, '現在工事中につき、この通路はご通行できません。', 'げんざいこうじちゅうにつき、このつうろはごつうこうできません。', 'Hiện nay vì đang thi công, quý khách vui lòng không đi qua lối này.', 1),
(103, '入館料はお一人様につき千円となっております。', 'にゅうかんりょうはおひとりさまにつきせんえんとなっております。', 'Phí vào cửa được quy định là 1.000 yên cho mỗi khách.', 2),
(104, '来月から大阪支社へ転勤することになりました。', 'らいげつからおおさかししゃへてんきんすることになりました。', 'Theo quyết định của công ty, từ tháng sau tôi sẽ chuyển công tác sang chi nhánh Osaka.', 1),
(104, 'この図書館では館内で食事をしてはいけないことになっています。', 'このとしょかんではかんないでしょくじをしてはいけないことになっています。', 'Ở thư viện này theo quy định là không được ăn uống trong tòa nhà.', 2),
(105, 'もし宝くじで一億円当たったとしたら、何に使いますか。', 'もしたからくじでいちおくえんあたったとしたら、なににつかいますか。', 'Giả sử nếu trúng xổ số 100 triệu yên thì bạn sẽ dùng làm gì?', 1),
(105, '噂が本当だとすれば、かなり大きなニュースになりますね。', 'うわさがほんとうだとすれば、かなりおおきなニュースになりますね。', 'Giả sử tin đồn là thật thì chắc chắn sẽ thành tin tức rất lớn đấy.', 2),
(106, '体が健康でさえあれば、どんな仕事でも頑張れます。', 'からだがけんこうでさえあれば、どんなしごとでもがんばれます。', 'Chỉ cần cơ thể khỏe mạnh thì công việc nào tôi cũng có thể cố gắng được.', 1),
(106, '毎日三十分でも練習さえすれば、必ず上達しますよ。', 'まいにちさんじゅっぷんでもれんしゅうさえすれば、かならずじょうたつしますよ。', 'Chỉ cần mỗi ngày luyện tập dù chỉ 30 phút thôi thì chắc chắn sẽ tiến bộ.', 2),
(107, '実際にやってみないことには、できるかどうか分かりません。', 'じっさいにやってみないことには、できるかどうかわかりません。', 'Nếu không thử làm trên thực tế thì không biết được có làm nổi hay không.', 1),
(107, '全員が集まらないことには、会議を始められません。', 'ぜんいんがあつまらないことには、かいぎをはじめられません。', 'Nếu mọi người chưa có mặt đủ thì chưa thể bắt đầu cuộc họp được.', 2),
(108, 'たとえ失敗しても、挑戦した経験は決して無駄になりません。', 'たとえしっぱいしても、ちょうせんしたけいけんはけっしてむだになりません。', 'Cho dù có thất bại đi nữa thì trải nghiệm từng dấn thân cũng không bao giờ vô ích.', 1),
(108, 'たとえ雨が降っても、明日のイベントは予定通り実施します。', 'たとえあめがふっても、あしたのイベントはよていどおりじっしします。', 'Cho dù trời có mưa đi chăng nữa, sự kiện ngày mai vẫn tổ chức đúng kế hoạch.', 2),
(109, '冗談にしても、人を傷つけるような言い方はよくありません。', 'じょうだんにしても、ひとをきずつけるようないいかたはよくありません。', 'Dù có là nói đùa đi nữa thì cách nói làm tổn thương người khác cũng không hay.', 1),
(109, '忙しいにしても、連絡の一本くらい入れられたはずです。', 'いそがしいにしても、れんらくのいっぽんくらいいれられたはずです。', 'Dù có bận đến mấy đi nữa thì đáng lẽ cũng phải nhắn được một tin chứ.', 2),
(110, '高い参考書を買ったものの、まだ最初の十ページしか読んでいません。', 'たかいさんこうしょをかったものの、まださいしょのじゅっページしかよんでいません。', 'Tuy đã mua sách tham khảo đắt tiền rồi nhưng thực ra tôi mới đọc có 10 trang đầu.', 1),
(110, '春になったものの、朝晩はまだコートが手放せない寒さです。', 'はるになったものの、あさばんはまだコートがてばなせないさむさです。', 'Tuy đã sang xuân rồi nhưng sáng tối vẫn lạnh đến mức chưa bỏ áo khoác ra được.', 2),
(111, 'そんなにお金を使ってばかりいては、貯金がなくなってしまいますよ。', 'そんなにおかねをつかってばかりいては、ちょきんがなくなってしまいますよ。', 'Nếu cứ tiêu tiền suốt như thế thì tiền tiết kiệm sẽ hết sạch đấy.', 1),
(111, '健康を守るためには、野菜もバランスよく食べなくてはいけません。', 'けんこうをまもるためには、やさいもバランスよくたべなくてはいけません。', 'Để giữ gìn sức khỏe thì phải ăn cả rau củ cân đối nữa.', 2),
(112, '日本語は勉強すればするほど、奥深くて面白くなります。', 'にほんごはべんきょうすればするほど、おくぶかくておもしろくなります。', 'Tiếng Nhật càng học càng thấy sâu sắc và thú vị hơn.', 1),
(112, 'お腹が痛くて、立ち上がれないほど辛かったです。', 'おなかがいたくて、たちあがれないほどつらかったです。', 'Đau bụng tới mức khó chịu đến độ không đứng dậy nổi.', 2),
(113, '自分の部屋くらい、自分で掃除したらどうですか。', 'じぶんのへやくらい、じぶんでそうじしたらどうですか。', 'Ít ra cái phòng của chính mình thì bạn tự dọn đi xem nào.', 1),
(113, '涙が出るくらい笑って、ストレスが一気に吹き飛びました。', 'なみだがでるくらいわらって、ストレスがいっきにふきとびました。', 'Tôi đã cười tới mức chảy nước mắt, căng thẳng bay biến hết cả.', 2),
(114, '最近の物価は上がる一方で、生活が厳しくなっています。', 'さいきんのぶっかはあがるいっぽうで、せいかつがきびしくなっています。', 'Giá cả gần đây chỉ có tăng lên mãi khiến cuộc sống ngày càng chật vật.', 1),
(114, '交通量が増える一方なので、新しい橋の建設が決まりました。', 'こうつうりょうがふえるいっぽうなので、あたらしいはしのけんせつがきまりました。', 'Vì lưu lượng xe cộ cứ tăng liên tục nên người ta đã quyết định xây cầu mới.', 2),
(115, 'キャッシュレス決済が日本社会にも急速に広がりつつあります。', 'キャッシュレスけっさいがにほんしゃかいにもきゅうそくにひろがりつつあります。', 'Thanh toán không tiền mặt đang dần lan rộng nhanh chóng cả trong xã hội Nhật.', 1),
(115, '医療技術の進歩により、昔は治らなかった病気も治りつつあります。', 'いりょうぎじゅつのしんぽにより、むかしはなおらなかったびょうきもなおりつつあります。', 'Nhờ tiến bộ y học, những căn bệnh xưa từng nan y nay đang dần chữa trị được.', 2),
(116, 'こんなにたくさんのケーキは一人では食べきれません。', 'こんなにたくさんのケーキはひとりではたべきれません。', 'Nhiều bánh kem thế này một mình tôi ăn không hết nổi đâu.', 1),
(116, '大変なマラソンでしたが、最後まで諦めずに走りきりました。', 'たいへんなマラソンでしたが、さいごまであきらめずにはしりきりました。', 'Tuy là chặng marathon vất vả nhưng cậu ấy đã chạy trọn vẹn tới đích không bỏ cuộc.', 2),
(117, '時間に限りがあるので、できるだけ手短に説明してください。', 'じかんにかぎりがあるので、できるだけてみじかにせつめいしてください。', 'Vì thời gian có hạn nên xin hãy giải thích ngắn gọn hết mức có thể.', 1),
(117, 'バイキングでは好きなものを好きなだけ食べられます。', 'バイキングではすきなものをすきなだけたべられます。', 'Ở tiệc buffet bạn có thể ăn món mình thích bao nhiêu tùy thích.', 2),
(118, '彼女は英語だけでなく、中国語と日本語も流暢に話せます。', 'かのじょはえいごだけでなく、ちゅうごくごとにほんごもりゅうちょうにはなせます。', 'Cô ấy không chỉ tiếng Anh mà còn nói trôi chảy cả tiếng Trung và tiếng Nhật.', 1),
(118, 'この公園は春に桜が綺麗なばかりでなく、秋の紅葉も素晴らしいです。', 'このこうえんははるにさくらがきれいなばかりでなく、あきのこうようもすばらしいです。', 'Công viên này không chỉ hoa anh đào mùa xuân đẹp mà lá đỏ mùa thu cũng tuyệt vời.', 2),
(119, 'さっき食事したばかりなのに、もうお腹が空くはずがありません。', 'さっきしょくじしたばかりなのに、もうおなかがすくはずがありません。', 'Mới vừa ăn cơm xong ban nãy thì làm sao mà đói bụng ngay được chứ.', 1),
(119, '真面目な彼が約束を忘れて無断欠席するはずがないと思います。', 'まじめなかれがやくそくをわすれてむだんけっせきするはずがないとおもいます。', 'Tôi nghĩ người nghiêm túc như anh ấy chắc chắn không thể nào quên hẹn mà nghỉ không phép.', 2),
(120, '彼女は十年も日本に住んでいたのか。日本語が上手なわけだ。', 'かのじょはじゅうねんもにほんにすんでいたのか。にほんごがじょうずなわけだ。', 'Thì ra cô ấy sống ở Nhật tận 10 năm rồi à. Thảo nào tiếng Nhật giỏi thế.', 1),
(120, '甘いものが嫌いなわけではないが、ダイエット中で控えています。', 'あまいものがきらいなわけではないが、ダイエットちゅうでひかえています。', 'Không hẳn là tôi ghét đồ ngọt đâu, chỉ là đang ăn kiêng nên kiềm chế thôi.', 2),
(121, '明日は大事なテストがあるので、今夜は遊ぶわけにはいきません。', 'あしたはだいじなテストがあるので、こんやはあそぶわけにはいきません。', 'Ngày mai có bài kiểm tra quan trọng nên tối nay tôi không thể đi chơi được.', 1),
(121, '一週間で漢字を千個覚えるなんて、そんなことができるわけがありません。', 'いっしゅうかんでかんじをせんこおぼえるなんて、そんなことができるわけがありません。', 'Nhớ 1.000 chữ Hán trong một tuần thì làm gì có chuyện làm được thế chứ.', 2),
(122, '玄関の電気が消えているから、まだ誰も帰っていないに違いありません。', 'げんかんのでんきがきえているから、まだだれもかえっていないにちがいありません。', 'Đèn cửa ra vào đang tắt nên chắc chắn là vẫn chưa có ai về cả.', 1),
(122, 'こんなに毎日練習しているのだから、今度の試合は勝つに違いない。', 'こんなにまいにちれんしゅうしているのだから、こんどのしあいはかつにちがいない。', 'Ngày nào cũng tập chăm thế này thì trận tới nhất định sẽ thắng.', 2),
(123, '台風の影響で、今夜から大雨が降る恐れがあります。', 'たいふうのえいきょうで、こんやからおおあめがふるおそれがあります。', 'Do ảnh hưởng của bão, từ tối nay có nguy cơ sẽ xảy ra mưa lớn.', 1),
(123, 'パスワードが簡単すぎると、第三者に悪用される恐れがあります。', 'パスワードがかんたんすぎると、だいさんしゃにあくようされるおそれがあります。', 'Nếu mật khẩu quá đơn giản thì có nguy cơ bị người thứ ba lợi dụng.', 2),
(124, '借りたお金は、約束の期日までにきちんと返すべきです。', 'かりたおかねは、やくそくのきじつまでにきちんとかえすべきです。', 'Tiền đã vay thì đáng lẽ phải trả đàng hoàng đúng hẹn.', 1),
(124, '人の悪口を軽々しくSNSに書くべきではありません。', 'ひとのわるぐちをかるがるしくSNSにかくべきではありません。', 'Không nên tùy tiện viết lời nói xấu người khác lên mạng xã hội.', 2),
(125, '高いレストランが必ずしも美味しいとは限りません。', 'たかいレストランがかならずしもおいしいとはかぎりません。', 'Nhà hàng đắt tiền không phải lúc nào cũng chắc chắn ngon.', 1),
(125, 'みんなが賛成しているからといって、それが正しいとは限らない。', 'みんながさんせいしているからといって、それがただしいとはかぎらない。', 'Không phải cứ mọi người đều đồng ý thì điều đó nhất định đúng.', 2),
(126, '本番のつもりで、時間を測って過去問を解いてみましょう。', 'ほんばんのつもりで、じかんをはかってかこもんをといてみましょう。', 'Hãy thử bấm giờ giải đề năm trước với tâm thế như đang thi thật xem sao.', 1),
(126, '旅行に行ったつもりで、その分のお金を貯金しました。', 'りょこうにいったつもりで、そのぶんのおかねをちょきんしました。', 'Tôi tự coi như mình đã đi du lịch rồi và bỏ khoản tiền đó vào tiết kiệm.', 2),
(127, '電車で苦手な人を見かけて、思わず寝ているふりをしました。', 'でんしゃでにがてなひとをみかけて、おもわずねているふりをしました。', 'Thấy người mình ngại gặp trên tàu, tôi bất giác giả vờ đang ngủ.', 1),
(127, '本当は知っているのに、何も知らないふりをして聞いていました。', 'ほんとうはしっているのに、なにもしらないふりをしてきいていました。', 'Dù thực sự biết rồi nhưng cậu ta cứ giả bộ như không biết gì mà lắng nghe.', 2),
(128, '一人暮らしをすると、野菜不足になりがちです。', 'ひとりぐらしをすると、やさいぶそくになりがちです。', 'Khi sống một mình thì thường hay rơi vào tình trạng thiếu rau xanh.', 1),
(128, '冬は日が短く、気分が落ち込みがちになる人もいます。', 'ふゆはひがみじかく、きぶんがおちこみがちになるひともいます。', 'Mùa đông ngày ngắn nên cũng có người dễ rơi vào tâm trạng u buồn.', 2),
(129, '彼もう三十歳なのに、話し方がまだ少し子供っぽいです。', 'かれもうさんじゅっさいなのに、はなしかたがまだすこしこどもっぽいです。', 'Anh ấy đã 30 tuổi rồi mà cách nói chuyện vẫn còn hơi trẻ con.', 1),
(129, '最近忙しくて疲れが溜まっているせいか、とても忘れっぽくなりました。', 'さいきんいそがしくてつかれがたまっているせいか、とてもわすれっぽくなりました。', 'Chắc tại dạo này bận mệt tích tụ nên tôi trở nên rất hay quên.', 2),
(130, '今日は風も暖かくて、ようやく春らしい天気になりましたね。', 'きょうはかぜもあたたかくて、ようやくはるらしいてんきになりましたね。', 'Hôm nay gió cũng ấm áp, cuối cùng đã thành thời tiết ra dáng mùa xuân rồi nhé.', 1),
(130, '駅前のラーメン屋さんは来週閉店するらしいですよ。', 'えきまえのラーメンやさんはらいしゅうへいてんするらしいですよ。', 'Nghe nói quán mì ramen trước ga tuần sau sẽ đóng cửa đấy.', 2),
(131, '田中さんは静かに見えますが、実はとても活発な人です。', 'たなかさんはしずかにみえますが、じつはとてもかっぱつなひとです。', 'Anh Tanaka nhìn bề ngoài trông trầm tính vậy thôi chứ thật ra rất năng động.', 1),
(131, 'このお寺は今から五百年以上前に建てられたと言われています。', 'このおてらはいまからごひゃくねんいじょうまえにたてられたといわれています。', 'Ngôi chùa này được lưu truyền rằng đã được xây dựng từ hơn 500 năm trước.', 2),
(132, '電話番号も住所も分からないのでは、連絡のしようがありません。', 'でんわばんごうもじゅうしょもわからないのでは、れんらくのしようがありません。', 'Số điện thoại lẫn địa chỉ đều không biết thì chẳng có cách nào để liên lạc được.', 1),
(132, 'ここまでデータが壊れてしまうと、もう直しようがないですね。', 'ここまでデータがこわれてしまうと、もうなおしようがないですね。', 'Dữ liệu đã hỏng tới mức này rồi thì đúng là bó tay không thể sửa nổi nữa.', 2),
(133, '兄がスポーツ好きなのに対して、弟は読書や絵が好きです。', 'あにがスポーツずきなのにたいして、おとうとはどくしょやえがすきです。', 'Trái ngược với anh trai thích thể thao, em trai lại thích đọc sách và vẽ tranh.', 1),
(133, 'お客様に対しては、常に誠実で丁寧な言葉遣いを心がけています。', 'おきゃくさまにたいしては、つねにせいじつでていねいなことばづかいをこころがけています。', 'Đối với khách hàng, tôi luôn chú ý dùng lời lẽ chân thành và lịch sự.', 2),
(134, 'インターネットは便利な一方で、個人情報の流出などの危険もあります。', 'インターネットはべんりないっぽうで、こじんじょうほうのりゅうしゅつなどのきけんもあります。', 'Internet một mặt rất tiện lợi nhưng mặt khác cũng tiềm ẩn nguy cơ lộ thông tin cá nhân.', 1),
(134, '彼女は仕事に厳しい一方で、部下の悩みをよく聞く優しい上司です。', 'かのじょはしごとにきびしいいっぽうで、ぶかのなやみをよくきくやさしいじょうしです。', 'Cô ấy một mặt nghiêm khắc trong công việc nhưng mặt khác là sếp hiền luôn lắng nghe cấp dưới.', 2),
(135, '都会の生活は交通が便利な反面、物価や家賃が高いのが難点です。', 'とかいのせいかつはこうつうがべんりなはんめん、ぶっかややちんがたかいのがなんてんです。', 'Cuộc sống thành thị giao thông tiện lợi nhưng trái lại giá cả và tiền nhà đắt là điểm trừ.', 1),
(135, '自由な時間が増える反面、自分で責任を持たなければなりません。', 'じゆうなじかんがふえるはんめん、じぶんでせきにんをもたなければなりません。', 'Mặt trái của việc có nhiều thời gian tự do là bạn phải tự chịu trách nhiệm lấy.', 2),
(136, '自分では何も手伝わないくせに、文句ばかり言っています。', 'じぶんではなにもてつだわないくせに、もんくばかりいっています。', 'Bản thân thì chẳng phụ giúp gì vậy mà cứ kêu ca phàn nàn suốt.', 1),
(136, 'もう大学生になったくせに、まだ一人で起きられないの？', 'もうだいがくせいになったくせに、まだひとりでおきられないの？', 'Đã thành sinh viên đại học rồi thế mà vẫn chưa tự dậy nổi sao?', 2),
(137, 'このレストランは駅前のわりには値段がとてもリーズナブルです。', 'このレストランはえきまえのわりにはねだんがとてもリーズナブルです。', 'Nhà hàng này nằm ngay trước nhà ga mà giá cả khá phải chăng bất ngờ.', 1),
(137, '彼はよく食べるわりに、まったく太らないから羨ましいです。', 'かれはよくたべるわりに、まったくふとらないからうらやましいです。', 'Cậu ấy ăn nhiều vậy mà chẳng béo lên chút nào, thật đáng ghen tị.', 2),
(138, '大雨にもかかわらず、会場にはたくさんの観客が集まりました。', 'おおあめにもかかわらず、かいじょうにはたくさんのかんきゃくがあつまりました。', 'Mặc dù trời mưa tầm tã nhưng đông đảo khán giả vẫn tụ họp tại hội trường.', 1),
(138, '何度も注意したにもかかわらず、同じミスが繰り返されました。', 'なんどもちゅういしたにもかかわらず、おなじミスがくりかえされました。', 'Mặc dù đã nhắc nhở bao nhiêu lần nhưng lỗi sai y hệt vẫn lặp lại.', 2),
(139, '休日に人混みへ出かけるより、むしろ家でゆっくり読書したいです。', 'きゅうじつにひとごみへでかけるより、むしろいえでゆっくりどくしょしたいです。', 'Ngày nghỉ thay vì ra chốn đông người, tôi thà ở nhà thong thả đọc sách còn hơn.', 1),
(139, '彼は厳しいというより、むしろ責任感が強い先生なのです。', 'かれはきびしいというより、むしろせきにんかんがつよいせんせいなのです。', 'Thầy ấy nói nghiêm khắc thì đúng hơn là một giáo viên có tinh thần trách nhiệm cao.', 2),
(140, '日本の伝統文化について発表するために図書館で調べました。', 'にほんのでんとうぶんかについてはっぴょうするためにとしょかんでしらべました。', 'Để thuyết trình về văn hóa truyền thống Nhật Bản, tôi đã tra cứu ở thư viện.', 1),
(140, '新しい規則に関する詳しい質問は人事部までお問い合わせください。', 'あたらしいきそくにかんするくわしいしつもんはじんじぶまでおといあわせください。', 'Mọi thắc mắc chi tiết liên quan đến quy định mới xin vui lòng liên hệ phòng nhân sự.', 2),
(141, '外国人にとって、日本語の敬語を覚えるのはなかなか難しいです。', 'がいこくじんにとって、にほんごのけいごをおぼえるのはなかなかむずかしいです。', 'Đối với người nước ngoài, việc ghi nhớ kính ngữ tiếng Nhật khá là khó.', 1),
(141, '家族と過ごす時間は私にとって何よりも大切な宝物です。', 'かぞくとすごすじかんはわたしにとってなによりもたいせつなたからものです。', 'Thời gian bên gia đình đối với tôi là báu vật quý giá hơn bất cứ điều gì.', 2),
(142, '私は留学生として日本の大学で経済学を学んでいます。', 'わたしはりゅうがくせいとしてにほんのだいがくでけいざいがくをまなんでいます。', 'Tôi đang theo học kinh tế học ở đại học Nhật Bản với tư cách là du học sinh.', 1),
(142, 'この公園は市民の憩いの場として多くの人に利用されています。', 'このこうえんはしみんのいこいのばとしておおくのひとにりようされています。', 'Công viên này được đông đảo người dân sử dụng với vai trò nơi thư giãn công cộng.', 2),
(143, '天気予報によると、明日の午後は雪が降るそうです。', 'てんきよほうによると、あしたのごごはゆきがふるそうです。', 'Theo như dự báo thời tiết, nghe nói chiều mai tuyết sẽ rơi.', 1),
(143, '今朝の新聞によれば、新しい駅ビルが来春完成するとのことです。', 'けさのしんぶんによれば、あたらしいえきビルがらいしゅんかんせいするとのことです。', 'Theo tờ báo sáng nay, tòa nhà nhà ga mới sẽ hoàn thành vào mùa xuân tới.', 2),
(144, '佐藤さんから、今日は少し遅れて参加するとのことでした。', 'さとうさんから、きょうはすこしおくれてさんかするとのことでした。', 'Nghe tin từ anh Sato báo lại là hôm nay anh ấy sẽ tham gia muộn một chút.', 1),
(144, '全員が賛成したということは、この案で進めてよいということですね。', 'ぜんいんがさんせいしたということは、このあんですすめてよいということですね。', 'Việc mọi người đều đồng ý có nghĩa là mình có thể triển khai theo phương án này nhỉ.', 2),
(145, '実際に日本へ来てみてはじめて、言葉の壁の大きさを知りました。', 'じっさいににほんへきてみてはじめて、ことばのかべのおおきさをしりました。', 'Phải đến khi thực sự đặt chân sang Nhật, tôi mới thấm thía rào cản ngôn ngữ lớn nhường nào.', 1),
(145, '一人で暮らしてみると、親のありがたみがよく分かります。', 'ひとりでくらしてみると、おやのありがたみがよくわかります。', 'Thử sống tự lập một mình rồi mới thấu hiểu được sự đáng quý của bố mẹ.', 2),
(146, '医者から「無理をしないように」と言われました。', 'いしゃからむりをしないようにといわれました。', 'Bác sĩ dặn dò tôi là đừng làm việc quá sức.', 1),
(146, '部長が会議に遅れないように全社員に連絡しておいてください。', 'ぶちょうがかいぎにおくれないようにぜんしゃいんにれんらくしておいてください。', 'Hãy nhắn trước cho toàn nhân viên nhớ đừng đến muộn cuộc họp trưởng phòng nhé.', 2),
(147, '長く外国にいると、時々家族に会いたくてたまらなくなります。', 'ながくがいこくにいると、ときどきかぞくにあいたくてたまらなくなります。', 'Ở nước ngoài lâu ngày, thỉnh thoảng tôi nhớ muốn gặp gia đình không chịu nổi.', 1),
(147, '明日初めての一人暮らしが始まるので、楽しみでなりません。', 'あしたはじめてのひとりぐらしがはじまるので、たのしみでなりません。', 'Ngày mai bắt đầu cuộc sống tự lập lần đầu nên lòng tôi cứ háo hức mãi không thôi.', 2),
(148, '日本の文化を実際に体験して、もっと好きになってほしいです。', 'にほんのぶんかをじっさいにたいけんして、もっとすきになってほしいです。', 'Tôi mong bạn trải nghiệm thực tế văn hóa Nhật và yêu thích nó hơn nữa.', 1),
(148, '忙しいのは分かりますが、もう少し家族との時間を大切にしてもらいたいです。', 'いそがしいのはわかりますが、もうすこしかぞくとのじかんをたいせつにしてもらいたいです。', 'Dù biết bạn bận nhưng tôi mong bạn trân trọng thời gian bên gia đình thêm chút nữa.', 2),
(149, '今朝は急いでいたので、朝ご飯を食べずに会社へ行きました。', 'けさはいそいでいたので、あさごはんをたべずにかいしゃへいきました。', 'Sáng nay vì vội nên tôi đã không ăn sáng mà đi làm luôn.', 1),
(149, '辞書を使わずに、文脈から言葉の意味を推測して読んでみましょう。', 'じしょをつかわずに、ぶんみゃくからことばのいみをすいそくしてよんでみましょう。', 'Hãy thử không dùng từ điển mà đoán nghĩa từ qua ngữ cảnh để đọc nhé.', 2),
(150, '電気やエアコンをつけっぱなしにして外出してしまいました。', 'でんきやエアコンをつけっぱなしにしてがいしゅつしてしまいました。', 'Tôi cứ để nguyên đèn và điều hòa bật như thế mà đi ra ngoài mất.', 1),
(150, '脱いだ靴を玄関に出しっぱなしにしないで、靴箱にしまってください。', 'ぬいだくつをげんかんにだしっぱなしにしないで、くつばこにしまってください。', 'Đừng vứt giày đã cởi bừa ngay lối cửa ra vào mà hãy cất vào tủ giày đi.', 2),
(151, '机の上に飲みかけのコーヒーが置いたままになっています。', 'つくえのうえにのみかけのコーヒーがおいたままになっています。', 'Trên bàn vẫn đang để nguyên cốc cà phê mới uống dở.', 1),
(151, '言いかけてやめた言葉が気になって仕方ありません。', 'いいかけてやめたことばがきになってしかたありません。', 'Lời nói mới mở lời dở dang rồi lại thôi ấy khiến tôi tò mò mãi không yên.', 2),
(152, 'このテキストは日本語を始めたばかりの初心者向けに作られました。', 'このテキストはにほんごをはじめたばかりのしょしんしゃむけにつくられました。', 'Giáo trình này được biên soạn dành riêng cho người mới bắt đầu học tiếng Nhật.', 1),
(152, 'この穏やかな仕事は細かい作業が得意な人向きの仕事ですね。', 'このおだやかなしごとはこまかいさぎょうがとくいなひとむきのしごとですね。', 'Công việc điềm tĩnh này rất hợp với người giỏi việc tỉ mỉ đấy nhỉ.', 2),
(153, 'どんなに辛い練習でも、チームを信じて最後までやり抜きました。', 'どんなにつらいれんしゅうでも、チームをしんじてさいごまでやりぬきました。', 'Dù tập luyện gian khổ thế nào, chúng tôi vẫn tin tưởng đội mình và làm đến cùng.', 1),
(153, '一晩中考え抜いた末に、ようやく良いアイデアが浮かびました。', 'ひとばんじゅうかんがえぬいたすえに、ようやくよいアイデアがうかびました。', 'Sau một đêm vắt óc suy nghĩ thấu đáo, cuối cùng một ý tưởng hay đã lóe lên.', 2),
(154, '次のテストでは絶対に良い点を取ってみせます！', 'つぎのテストではぜったいにいいてんをとってみせます！', 'Bài kiểm tra tới nhất định tôi sẽ giành điểm cao cho mọi người thấy!', 1),
(154, 'やり方が分からないなら、一度私がやってみせますね。', 'やりかたがわからないなら、いちどわたしがやってみせますね。', 'Nếu bạn chưa biết cách làm thì để tôi làm thử mẫu một lần cho xem nhé.', 2),
(155, '家を出ようとしたちょうどその時、急に雨が降り出しました。', 'いえをでようとしたちょうどそのとき、きゅうにあめがふりだしました。', 'Đúng khoảnh khắc tôi chuẩn bị bước chân ra khỏi nhà thì trời đổ mưa.', 1),
(155, '何度蓋を開けようとしても、固くてびくともしません。', 'なんどふたをあけようとしても、かたくてびくともしません。', 'Dù tôi cố mở nắp bao nhiêu lần đi nữa nhưng nó cứng chẳng nhúc nhích.', 2),
(156, '仕事が忙しい日は、夜遅くまで会社に残ることがあります。', 'しごとがいそがしいひは、よるおそくまでかいしゃにのこることがあります。', 'Những hôm bận việc, thỉnh thoảng có khi tôi ở lại công ty đến tối muộn.', 1),
(156, '休日はどこへも出かけず、一日中家にいることもあります。', 'きゅうじつはどこへもでかけず、いちにちじゅういえにいることもあります。', 'Ngày nghỉ cũng có lúc tôi chẳng đi đâu mà ở lì trong nhà cả ngày.', 2),
(157, 'まだ時間は十分あるから、そんなに慌てることはありませんよ。', 'まだじかんはじゅうぶんあるから、そんなにあわてることはありませんよ。', 'Vẫn còn dư dả thời gian nên không việc gì phải hốt hoảng thế đâu nhé.', 1),
(157, '簡単な風邪ですから、わざわざ会社を休むことはないと思います。', 'かんたんなかぜですから、わざわざかいしゃをやすむことはないとおもいます。', 'Chỉ là cảm nhẹ thôi nên tôi nghĩ không cần phải nghỉ làm đâu.', 2),
(158, 'テストがあるから、今のうちにしっかり復習しとこう！', 'テストがあるから、いまのうちにしっかりふくしゅうしとこう！', 'Vì sắp có bài kiểm tra nên tranh thủ ôn tập kỹ sẵn từ giờ đi nào!', 1),
(158, 'うっかり財布を家に忘れちゃったから、取りに戻ってくるね。', 'うっかりさいふをいえにわすれちゃったから、とりにもどってくるね。', 'Mình lỡ quên ví ở nhà mất rồi, để chạy về lấy lại chút nhé.', 2),
(159, 'お忙しいところ、お時間を割いていただきありがとうございます。', 'おいそがしいところ、おじかんをさいていただきありがとうございます。', 'Xin trân trọng cảm ơn quý anh chị đã dành thời gian giữa lúc bận rộn.', 1),
(159, '恐れ入りますが、こちらの書類にご記入くださいますようお願いします。', 'おそれいりますが、こちらのしょるいにごきにゅうくださいますようおねがいします。', 'Xin thất lễ, vui lòng điền thông tin vào mẫu giấy tờ này giúp tôi ạ.', 2),
(160, 'この靴は履きやすいことは履きやすいですが、少し値段が高いですね。', 'このくつははきやすいことははきやすいですが、すこしねだんがたかいですね。', 'Đôi giày này đúng là dễ đi thật đấy, nhưng giá hơi đắt một chút nhỉ.', 1),
(160, '彼の言っている意味は分かることは分かるが、すぐには賛成できません。', 'かれのいっているいみはわかることはわかるが、すぐにはさんせいできません。', 'Ý anh ấy nói thì tôi hiểu là hiểu đấy, nhưng chưa thể đồng tình ngay được.', 2);

INSERT INTO jlpt_quiz_questions (topic_id, question_text, question_reading, option_a, option_b, option_c, option_d, correct_option, explanation, display_order) VALUES
(101, '暗くならない（　）、早く家に帰りましょう。', 'くらくならない（　）、はやくいえにかえりましょう。', 'うちに', 'あいだに', 'たびに', 'さいちゅうに', 0, 'Mẫu 「〜うちに」 diễn tả tranh thủ làm gì khi trạng thái thuận lợi hiện tại chưa biến đổi (trước khi trời tối).', 1),
(101, 'テストの（　）、急に体調が悪くなってしまいました。', 'テストの（　）、きゅうにたいちょうがわるくなってしまいました。', 'ついでに', '最中に', 'たびに', 'あとに', 1, 'Mẫu 「Nの + 最中に」 diễn tả đúng ngay lúc cao trào đang diễn ra việc gì thì có sự cố bất ngờ xen vào.', 2),
(101, 'パスポートを確認して（　）、飛行機のチケットは予約できません。', 'パスポートをかくにんして（　）、ひこうきのチケットはよやくできません。', 'からでないと', 'ついでに', 'うちに', 'たびに', 0, '「V-てからでないと + phủ định」 nhấn mạnh trình tự điều kiện tiên quyết: chưa xác nhận hộ chiếu xong thì không thể đặt vé.', 3),
(101, '駅へ行く（　）、この荷物をポストに入れてきてくれませんか。', 'えきへいく（　）、このにもつをポストにいれてきてくれませんか。', 'さいちゅうに', 'からでないと', 'ついでに', 'あいだに', 2, '「V-る + ついでに」 diễn tả việc nhân tiện lúc đi làm việc chính (ra ga) thì làm thêm việc phụ.', 4),
(101, 'この歌を聞く（　）、楽しかった高校時代のことを思い出します。', 'このうたをきく（　）、たのしかったこうこうじだいのことをおもいだします。', '最中に', 'うちに', '間に', 'たびに', 3, '「V-る + たびに」 biểu thị cứ mỗi lần việc A lặp lại thì cảm xúc/hành động B lại xảy ra theo.', 5),
(102, '先輩が親切に教えてくれた（　）、仕事に早く慣れることができました。', 'せんぱいがしんせつにおしえてくれた（　）、しごとにはやくなれることができました。', 'せいで', 'おかげで', 'あまり', 'につき', 1, 'Kết quả mang tính TÍCH CỰC và biết ơn dùng 「〜おかげで」.', 1),
(102, '台風で電車が遅れた（　）、大切な面接に間に合いませんでした。', 'たいふうででんしゃがおくれた（　）、たいせつなめんせつにまにあいませんでした。', 'おかげで', 'ことによって', 'せいで', 'ことから', 2, 'Nguyên nhân dẫn đến kết quả TIÊU CỰC, đáng tiếc dùng 「〜せいで」.', 2),
(102, '国や地域（　）、食事のマナーや挨拶の仕方は大きく異なります。', 'くにやちいき（　）、しょくじのマナーやあいさつのしかたはおおきくことなります。', 'によって', 'ことから', 'あまり', 'せいで', 0, 'Mẫu 「Nによって」 biểu thị sự đa dạng khác biệt tùy thuộc vào từng đối tượng (tùy từng nước/vùng).', 3),
(102, '合格した（　）、その場で飛び上がって喜んでしまいました。', 'ごうかくした（　）、そのばでとびあがってよろこんでしまいました。', 'つき', 'ことになり', 'おかげで', 'あまり', 3, '「V-た / Nの + あまり」 diễn tả cảm xúc quá mãnh liệt dẫn đến hành động bộc phát.', 4),
(102, '来月から新しいプロジェクトのリーダーを担当する（　）。', 'らいげつからあたらしいプロジェクトのリーダーをたんとうする（　）。', 'せいだ', 'ことになった', 'ことからだ', 'あまりだ', 1, 'Thông báo quyết định khách quan do tập thể/công ty phân công dùng 「〜ことになった」.', 5),
(103, '毎日少しでも声に出して練習（　）、きっと上手に話せるようになります。', 'まいにちすこしでもこえにだしてれんしゅう（　）、きっとじょうずにはなせるようになります。', 'ものの', 'にしても', 'さえすれば', 'ないことには', 2, '「V(ます) + さえすれば」 diễn tả điều kiện tối thiểu: chỉ cần luyện đọc to mỗi ngày là đủ tiến bộ.', 1),
(103, '実際にその料理を食べてみ（　）、美味しいかどうか分かりません。', 'じっさいにそのりょうりをたべてみ（　）、おいしいかどうかわかりません。', 'ないことには', 'さえすれば', 'としたら', 'ものの', 0, '「V-ないことには + phủ định」 diễn tả nếu chưa làm A thì vế sau chưa thể biết/thực hiện được.', 2),
(103, 'もしタイムマシンに乗って過去に戻れる（　）、いつの時代に行きたいですか。', 'もしタイムマシンにのってかこにもどれる（　）、いつのじだいにいきたいですか。', 'ものの', 'としたら', 'くせに', 'わりに', 1, 'Giả thiết tình huống không có thật mang tính giả sử dùng 「〜としたら」.', 3),
(103, '新しいパソコンを買った（　）、使い方が難しくてまだあまり使っていません。', 'あたらしいパソコンをかった（　）、つかいかたがむずかしくてまだあまりつかっていません。', 'さえ', 'としたら', 'ことには', 'ものの', 3, '「V-た + ものの」 diễn tả tuy rằng đã làm A nhưng thực tế B chưa được như mong đợi.', 4),
(103, '（　）雨が降っても、明日の試合は予定通り行われます。', 'あめがふっても、あしたのしあいはよていどおりおこなわれます。', 'たとえ', 'もしも', 'なぜなら', 'つまり', 0, 'Phó từ 「たとえ」 luôn đi cặp với 「〜ても / 〜でも」 với nghĩa "cho dù... đi chăng nữa".', 5),
(104, 'この仕事は考えれば（　）ほど、新しい発見があって面白いです。', 'このしごとはかんがえれば（　）ほど、あたらしいはっけんがあっておもしろいです。', '考える', '考えた', '考えて', '考えよう', 0, 'Cấu trúc 「V-ば + V(thể từ điển) + ほど」 lặp lại đúng động từ thể từ điển (考えれば考えるほど).', 1),
(104, '最近の都市部では、一人で暮らす人の数が年々増える（　）。', 'さいきんのとしぶでは、ひとりでくらすひとのかずがねんねんふえる（　）。', 'ばかりでなく', 'だけだ', '一方だ', 'きれない', 2, '「V-る + 一方だ」 diễn tả xu hướng biến đổi một chiều liên tục không dừng (ngày càng tăng).', 2),
(104, 'ネットの普及によって、昔ながらの手紙の文化は少しずつ消え（　）あります。', 'ネットのふきゅうによって、むかしながらのてがみのぶんかはすこしずつきえ（　）あります。', 'きる', 'つつ', '一方', 'ほど', 1, '「V(bỏ ます) + つつある」 trong văn viết chỉ sự biến đổi đang diễn ra dần dần từng bước.', 3),
(104, 'この箱には数え（　）ほどのたくさんの写真が入っています。', 'このはこにはかぞえ（　）ほどのたくさんのしゃしんがはいっています。', 'つつある', '一方だ', 'すぎない', 'きれない', 3, '「V(bỏ ます) + きれない」 mang nghĩa nhiều quá đến mức không thể đếm/làm hết nổi (数えきれない).', 4),
(104, '彼は料理が上手な（　）、お菓子作りもプロ並みです。', 'かれはりょうりがじょうずな（　）、おかしづくりもプロなみです。', 'ばかりでなく', '一方だ', 'ほど', 'くらい', 0, '「〜だけでなく / 〜ばかりでなく」 nối 2 ý cùng chiều "không chỉ giỏi nấu ăn mà còn...".', 5),
(105, '鍵は自分で閉めたはずだから、誰かが勝手に部屋に入れる（　）。', 'かぎはじぶんでしめたはずだから、だれかがかってにへやにはいれる（　）。', 'わけだ', 'はずがない', 'にちがいない', 'べきだ', 1, 'Suy luận logic tin chắc điều đó không thể xảy ra dùng 「〜はずがない」.', 1),
(105, '日本料理が嫌いな（　）が、生魚だけは少し苦手なんです。', 'にほんりょうりがきらいな（　）が、なまざかなだけはすこしにがてなんです。', 'わけではない', 'はずがない', 'わけにはいかない', 'おそれがある', 0, 'Phủ định một phần theo kiểu "không hẳn là ghét hết đâu, chỉ là..." dùng 「〜わけではない」.', 2),
(105, '明日は朝一で重要な会議があるので、今夜遅くまで飲む（　）。', 'あしたはあさいちでじゅうようなかいぎがあるので、こんやおそくまでのむ（　）。', 'に違いない', 'わけだ', 'わけにはいかない', 'おそれがある', 2, 'Vì trách nhiệm/hoàn cảnh ràng buộc nên không thể làm việc gì dùng 「〜わけにはいかない」.', 3),
(105, 'こんな夜遅くに部屋が明るいのは、もう家族が帰ってきている（　）。', 'こんなよるおそくにへやがあかるいのは、もうかぞくがかえってきている（　）。', 'はずがない', 'わけではない', 'べきではない', 'に違いない', 3, 'Suy đoán chắc chắn (90%+) từ dấu hiệu nhìn thấy trước mắt dùng 「〜に違いない」.', 4),
(105, '値段が高いからといって、品質が良い（　）。', 'ねだんがたかいからといって、ひんしつがよい（　）。', 'とは限らない', 'べきだ', 'わけだ', 'に違いない', 0, 'Cặp cố định 「〜からといって、〜とは限らない」: Không phải cứ đắt là chắc chắn chất lượng tốt.', 5),
(106, '会議の時はいつも（　）つもりで、しっかり意見を述べるようにしています。', 'かいぎのときはいつも（　）つもりで、しっかりいけんをのべるようにしています。', '社長', '社長な', '社長の', '社長に', 2, 'Mẫu 「N + の + つもりで」 ("với tâm thế như thể là giám đốc") cần trợ từ の nối danh từ.', 1),
(106, '眠くなかったのに、話しかけられたくなくて寝ている（　）をしました。', 'ねむくなかったのに、はなしかけられたくなくてねている（　）をしました。', 'ふり', 'がち', 'っぽい', 'よう', 0, '「〜ふりをする」 diễn tả hành động giả vờ bên ngoài (giả bộ đang ngủ).', 2),
(106, '試験が近づくと、緊張してお腹が痛くなり（　）です。', 'しけんがちかづくと、きんちょうしておなかがいたくなり（　）です。', 'ふり', 'がち', 'らしい', 'ようがない', 1, '「V(bỏ ます) + がちだ」 chỉ khuynh hướng hay dễ bị điều gì (không tốt) khi gặp điều kiện nào đó.', 3),
(106, '今日の空は雲一つなくて、まさに秋（　）爽やかな一日ですね。', 'きょうのそらはくもひとつなくて、まさにあき（　）さわやかないちにちですね。', 'っぽい', 'がち', 'ふり', 'らしい', 3, '「N + らしい」 mang nghĩa khen mang đúng vẻ đẹp đặc trưng tiêu biểu của danh từ đó ("đúng chất mùa thu").', 4),
(106, '道も分からず地図も持っていないのでは、探し（　）がありません。', 'みちもわからずちずももっていないのでは、さがし（　）がありません。', 'がち', 'ふり', 'よう', 'らしく', 2, '「V(bỏ ます) + ようがない」 mang nghĩa hoàn toàn không có cách nào để làm.', 5),
(107, '兄はよく話すの（　）、弟はとても無口で静かです。', 'あにはよくはなすの（　）、おとうとはとてもむくちでしずかです。', 'にとって', 'に対して', 'わりに', 'くせに', 1, 'Đối chiếu hai đối tượng tương phản nhau (anh trai vs em trai) dùng 「Vの + に対して」.', 1),
(107, '一人暮らしは自由な（　）、家事を全部自分でしなければなりません。', 'ひとりぐらしはじゆうな（　）、かじをぜんぶじぶんでしなければなりません。', '反面', 'くせに', 'に対して', 'おかげで', 0, 'Hai mặt lợi - bất lợi cùng tồn tại trong một sự việc dùng 「〜反面」.', 2),
(107, 'まだ漢字を少ししか知らない（　）、難しい小説ばかり読もうとします。', 'まだかんじをすこししかしらない（　）、むずかしいしょうせつばかりよもうとします。', 'わりに', '反面', 'くせに', '一方で', 2, 'Sắc thái chê trách, mỉa mai khi năng lực chưa tới mà làm việc trái khoáy dùng 「〜くせに」.', 3),
(107, 'このカバンは値段が安い（　）、とても丈夫で長持ちします。', 'このカバンはねだんがやすい（　）、とてもじょうぶでながもちします。', 'くせに', 'にもかかわらず', 'せいで', 'わりに', 3, '「〜わりに」 diễn tả sự bất ngờ vượt mong đợi khi đối chiếu với mặt bằng chung (rẻ mà bền lạ).', 4),
(107, '体調が悪かった（　）、彼は休まずに発表をやり遂げました。', 'たいちょうがわるかった（　）、かれはやすまずにはっぴょうをやりとげました。', 'にもかかわらず', 'くせに', '一方で', 'よりむしろ', 0, 'Mẫu văn viết trang trọng chỉ nghịch lý "Mặc dù vậy nhưng vẫn..." dùng 「〜にもかかわらず」.', 5),
(108, '私（　）、日本のアニメは日本語を学ぶ一番のきっかけでした。', 'わたし（　）、にほんのアニメはにほんごをまなぶいちばんのきっかけでした。', 'に対して', 'について', 'にとって', 'として', 2, 'Đánh giá sự việc đứng từ góc độ/lập trường của bản thân dùng 「〜にとって」.', 1),
(108, '彼はボランティア（　）、毎週末地域の清掃活動に参加しています。', 'かれはボランティア（　）、まいしゅうまつちいきのせいそうかつどうにさんかしています。', 'として', 'にとって', 'について', 'によれば', 0, 'Nêu vai trò, tư cách tham gia một hoạt động dùng 「N + として」.', 2),
(108, '今朝の天気予報（　）、午後は急に冷え込むそうです。', 'けさのてんきよほう（　）、ごごはきゅうにひえこむそうです。', 'として', 'にとって', 'によれば', 'に関して', 2, 'Dẫn nguồn tin tức (cùng đuôi そうだ ở cuối câu) dùng 「N + によると / によれば」.', 3),
(108, '新しい計画に（　）ご質問があれば、メールでお送りください。', 'あたらしいけいかくに（　）ごしつもんがあれば、メールでおおくりください。', 'とって', '関する', 'よって', '対する', 1, 'Trước danh từ ご質問 dùng 「Nに関する + Danh từ」 ("câu hỏi liên quan tới kế hoạch mới").', 4),
(108, '実際に海外で生活して（　）、自国の良さにも気づくことができました。', 'じっさいにかいがいでせいかつして（　）、じこくのよさにもきづくことができました。', 'みないと', 'はじめて', 'ばかりで', 'ように', 1, '「V-てはじめて」 nhấn mạnh sau khi tự mình trải qua bước A thì mới lần đầu tiên thấu hiểu điều B.', 5),
(109, '久しぶりのふるさと料理が懐かしくて、嬉しくて（　）。', 'ひさしぶりのふるさとりょうりがなつかしくて、うれしくて（　）。', 'なりません', 'ほしいです', 'っぱなしです', 'かけます', 0, 'Cảm xúc dâng trào không kìm được dùng 「A-くて + たまらない / てならない」.', 1),
(109, '急いでいたので、朝はコーヒーを飲ま（　）家を出ました。', 'いそいでいたので、あさはコーヒーをのま（　）いえをでました。', 'ないでいて', 'ずに', 'っぱなしで', 'かけて', 1, 'Thực hiện hành động tiếp theo trong trạng thái không làm V dùng 「V(chia ない, bỏ ない) + ずに」 (のま -> のまずに).', 2),
(109, '使ったハサミをテーブルに出し（　）にしないで、元の場所へ片付けて。', 'つかったハサミをテーブルにだし（　）にしないで、もとのばしょへかたづけて。', 'かけて', 'ぬいて', 'っぱなし', 'すぎて', 2, 'Trách móc việc dùng xong để mặc bừa bãi không thu dọn dùng 「V(bỏ ます) + っぱなし」.', 3),
(109, 'この小説はもうすぐ読み終わりますが、まだ読み（　）のまま机にあります。', 'このしょうせつはもうすぐよみおわりますが、まだよみ（　）のままつくえにあります。', 'かけ', 'ぬき', 'っぱなし', 'むき', 0, '「V(bỏ ます) + かけの / かけだ」 chỉ vật đang dùng/đọc dở dang chưa hoàn tất.', 4),
(109, 'この絵本はひらがなだけで書かれており、小さな子ども（　）の本です。', 'このえほんはひらがなだけでかかれており、ちいさなこども（　）のほんです。', 'ぬき', '向け', 'かけ', 'ずに', 1, 'Sách được biên soạn dành riêng cho đối tượng trẻ nhỏ dùng 「N + 向け」.', 5),
(110, '必ず約束を守ると言ったからには、絶対にやり遂げて（　）。', 'かならずやくそくをまもるといったからには、ぜったいにやりとげて（　）。', 'みます', 'みせます', 'おきます', 'しまいます', 1, 'Thề quyết tâm nhất định sẽ làm được cho mọi người thấy dùng 「V-て + みせます」.', 1),
(110, '電車に乗ろうと（　）時、ちょうどドアが閉まってしまいました。', 'でんしゃにのろうと（　）とき、ちょうどドアがしまってしまいました。', 'した', 'する', 'いる', 'みる', 0, 'Khoảnh khắc sắp sửa thực hiện động tác thì việc khác xảy đến dùng 「V-ようとした時」.', 2),
(110, '普段は真面目な彼でも、疲れている時はミスを（　）ことがあります。', 'ふだんはまじめなかれでも、つかれているときはミスを（　）ことがあります。', 'した', 'して', 'する', 'しよう', 2, 'Diễn tả tần suất "đôi khi có lúc làm thế" dùng động từ thể từ điển 「V-る + ことがある」.', 3),
(110, '手続きはとても簡単ですから、そんなに心配する（　）。', 'てつづきはとてもかんたんですから、そんなにしんぱいする（　）。', 'わけがありません', 'に違いありません', 'べきです', 'ことはありません', 3, 'Khuyên nhủ không cần thiết phải lo lắng thái quá dùng 「V-る + ことはありません」.', 4),
(110, 'お忙しいところ（　）、もう少しだけお話を伺えますでしょうか。', 'おいそがしいところ（　）、もうすこしだけおはなしをうかがえますでしょうか。', 'すみません', '恐縮ですが', 'ありがたいし', 'おっしゃって', 1, 'Câu mở đầu kính ngữ trang trọng nơi công sở: 「お忙しいところ恐縮ですが...」 (Thật áy náy khi làm phiền lúc quý vị đang bận...).', 5);
