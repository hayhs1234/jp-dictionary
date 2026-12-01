export const KANA_SCRIPTS = [
  { id: 'hiragana', label: 'Hiragana', nativeLabel: 'ひらがな', sample: 'あ' },
  { id: 'katakana', label: 'Katakana', nativeLabel: 'カタカナ', sample: 'ア' },
];

export const KANA_GROUPS = [
  { id: 'basic', label: 'Thanh âm (46)', shortLabel: 'Thanh âm', columns: 5 },
  { id: 'dakuten', label: 'Biến âm (゛゜)', shortLabel: 'Biến âm', columns: 5 },
  { id: 'yoon', label: 'Âm ghép (ゃゅょ)', shortLabel: 'Âm ghép', columns: 3 },
  { id: 'rules', label: 'Quy tắc (っ・ー)', shortLabel: 'Quy tắc', columns: 1 },
];

export const KANA_COLUMN_HEADERS = {
  5: ['a', 'i', 'u', 'e', 'o'],
  3: ['ya', 'yu', 'yo'],
};

export const KANA_SPECIAL_RULES = [
  {
    id: 'sokuon',
    title: 'Âm ngắt (促音 - Sokuon)',
    symbols: ['っ', 'ッ'],
    subtitle: 'Chữ つ / ツ viết nhỏ, đứng trước phụ âm',
    description:
      'Không tự đọc thành tiếng mà tạo một nhịp ngắt hơi ngắn rồi gấp đôi phụ âm của chữ cái đứng ngay sau nó (k, s, t, p).',
    tip: 'Hãy giữ hơi đúng 1 nhịp trước khi bật âm tiếp theo — ví dụ "kitte" đọc là "kit-te" chứ không đọc liền "ki-te".',
    examples: [
      {
        word: '切手',
        reading: 'きって',
        romaji: 'kitte',
        meaning: 'Con tem',
        highlight: 'っ',
      },
      {
        word: '学校',
        reading: 'がっこう',
        romaji: 'gakkou',
        meaning: 'Trường học',
        highlight: 'っ',
      },
      {
        word: 'カップ',
        reading: 'カップ',
        romaji: 'kappu',
        meaning: 'Cái cốc / ly',
        highlight: 'ッ',
      },
      {
        word: 'チケット',
        reading: 'チケット',
        romaji: 'chiketto',
        meaning: 'Vé (tàu, xem phim)',
        highlight: 'ッ',
      },
    ],
  },
  {
    id: 'chouon',
    title: 'Trường âm (長音 - Chōon)',
    symbols: ['あいうえお', 'ー'],
    subtitle: 'Kéo dài nguyên âm thêm 1 nhịp (gấp đôi độ dài)',
    description:
      'Trong Hiragana, kéo dài âm bằng cách ghép nguyên âm phía sau (hàng a + あ, i + い, u + う, e + え/い, o + お/う). Trong Katakana, chỉ cần dùng dấu gạch ngang "ー".',
    tip: 'Thiếu hoặc thừa trường âm có thể làm đổi hẳn nghĩa của từ (ví dụ: おばさん = cô/dì, còn おばあさん = bà).',
    examples: [
      {
        word: 'お母さん',
        reading: 'おかあさん',
        romaji: 'okaasan',
        meaning: 'Mẹ',
        highlight: 'あ',
      },
      {
        word: '先生',
        reading: 'せんせい',
        romaji: 'sensei',
        meaning: 'Thầy / cô giáo',
        highlight: 'い',
      },
      {
        word: 'コーヒー',
        reading: 'コーヒー',
        romaji: 'koohii',
        meaning: 'Cà phê',
        highlight: 'ー',
      },
      {
        word: 'ケーキ',
        reading: 'ケーキ',
        romaji: 'keeki',
        meaning: 'Bánh ngọt',
        highlight: 'ー',
      },
    ],
  },
];

// Compact factory to keep paired Hiragana/Katakana metadata consistent
function item(
  char,
  romaji,
  counterpart,
  examples,
  { tip = '', confusable = [] } = {}
) {
  return {
    char,
    romaji,
    counterpart,
    pronunciationTip: tip,
    confusableWith: confusable,
    examples,
  };
}

function ex(word, reading, romaji, meaning) {
  return { word, reading, romaji, meaning };
}

function pair(char, romaji, hint) {
  return { char, romaji, hint };
}

export const KANA_DATA = {
  hiragana: {
    basic: [
      {
        rowLabel: 'あ',
        items: [
          item('あ', 'a', 'ア', [
            ex('朝', 'あさ', 'asa', 'Buổi sáng'),
            ex('雨', 'あめ', 'ame', 'Cơn mưa'),
            ex('赤', 'あか', 'aka', 'Màu đỏ'),
          ], {
            confusable: [pair('お', 'o', 'あ có nét cong vắt chéo ở giữa, còn お có dấu chấm phẩy rời bên phải.')],
          }),
          item('い', 'i', 'イ', [
            ex('犬', 'いぬ', 'inu', 'Con chó'),
            ex('家', 'いえ', 'ie', 'Ngôi nhà'),
            ex('椅子', 'いす', 'isu', 'Cái ghế'),
          ], {
            confusable: [pair('り', 'ri', 'い có hai nét cân bằng và nét trái móc lên rõ; り nét phải kéo dài xuống dưới.')],
          }),
          item('う', 'u', 'ウ', [
            ex('海', 'うみ', 'umi', 'Biển cả'),
            ex('歌', 'うた', 'uta', 'Bài hát'),
            ex('上', 'うえ', 'ue', 'Phía trên'),
          ], {
            tip: 'Không chu tròn môi như "u" tiếng Việt; thả lỏng môi và hơi đẩy nhẹ từ giữa khoang miệng.',
          }),
          item('え', 'e', 'エ', [
            ex('駅', 'えき', 'eki', 'Nhà ga'),
            ex('絵', 'え', 'e', 'Bức tranh'),
            ex('鉛筆', 'えんぴつ', 'enpitsu', 'Bút chì'),
          ]),
          item('お', 'o', 'オ', [
            ex('お茶', 'おちゃ', 'ocha', 'Trà'),
            ex('お金', 'おかね', 'okane', 'Tiền bạc'),
            ex('男', 'おとこ', 'otoko', 'Đàn ông'),
          ], {
            confusable: [pair('あ', 'a', 'お chỉ có một nét dọc xuyên xuống rồi vòng tròn, thêm dấu chấm bên phải.')],
          }),
        ],
      },
      {
        rowLabel: 'か',
        items: [
          item('か', 'ka', 'カ', [
            ex('傘', 'かさ', 'kasa', 'Cái ô / dù'),
            ex('川', 'かわ', 'kawa', 'Con sông'),
            ex('顔', 'かお', 'kao', 'Khuôn mặt'),
          ]),
          item('き', 'ki', 'キ', [
            ex('木', 'き', 'ki', 'Cái cây'),
            ex('切手', 'きって', 'kitte', 'Con tem'),
            ex('昨日', 'きのう', 'kinou', 'Hôm qua'),
          ], {
            confusable: [pair('さ', 'sa', 'き có 2 nét gạch ngang ở trên, còn さ chỉ có 1 nét gạch ngang.')],
          }),
          item('く', 'ku', 'ク', [
            ex('靴', 'くつ', 'kutsu', 'Đôi giày'),
            ex('口', 'くち', 'kuchi', 'Cái miệng'),
            ex('雲', 'くも', 'kumo', 'Đám mây'),
          ], {
            confusable: [pair('へ', 'he', 'く mở sang phải (<), còn へ mở xuống dưới (^).')],
          }),
          item('け', 'ke', 'ケ', [
            ex('今朝', 'けさ', 'kesa', 'Sáng nay'),
            ex('消しゴム', 'けしゴム', 'keshigomu', 'Cục tẩy'),
            ex('池', 'いけ', 'ike', 'Cái ao'),
          ]),
          item('こ', 'ko', 'コ', [
            ex('子供', 'こども', 'kodomo', 'Trẻ em'),
            ex('声', 'こえ', 'koe', 'Giọng nói'),
            ex('ここ', 'ここ', 'koko', 'Ở đây'),
          ], {
            confusable: [pair('に', 'ni', 'こ không có nét sổ đứng ở bên trái như に.')],
          }),
        ],
      },
      {
        rowLabel: 'さ',
        items: [
          item('さ', 'sa', 'サ', [
            ex('桜', 'さくら', 'sakura', 'Hoa anh đào'),
            ex('魚', 'さかな', 'sakana', 'Con cá'),
            ex('寒い', 'さむい', 'samui', 'Lạnh'),
          ], {
            confusable: [
              pair('き', 'ki', 'さ chỉ có 1 nét ngang, còn き có 2 nét ngang.'),
              pair('ち', 'chi', 'さ nét chéo nghiêng sang phải, vòng bụng dưới mở sang trái; ち ngược lại.'),
            ],
          }),
          item('し', 'shi', 'シ', [
            ex('塩', 'しお', 'shio', 'Muối'),
            ex('白', 'しろ', 'shiro', 'Màu trắng'),
            ex('仕事', 'しごと', 'shigoto', 'Công việc'),
          ], {
            tip: 'Đọc nhẹ giữa "s" và "sh" (giống âm "x" nhẹ hơi uốn nhẹ lưỡi), không đọc nặng như "s" cong lưỡi tiếng Việt.',
          }),
          item('す', 'su', 'ス', [
            ex('寿司', 'すし', 'sushi', 'Món Sushi'),
            ex('好き', 'すき', 'suki', 'Thích'),
            ex('涼しい', 'すずしい', 'suzushii', 'Mát mẻ'),
          ], {
            tip: 'Âm cuối giữ môi thả lỏng như "ư", tránh tròn môi thành "xư/xu".',
            confusable: [pair('む', 'mu', 'す có vòng tròn khép kín ở giữa rồi kéo thẳng xuống, không vắt đuôi sang phải như む.')],
          }),
          item('せ', 'se', 'セ', [
            ex('先生', 'せんせい', 'sensei', 'Giáo viên'),
            ex('世界', 'せかい', 'sekai', 'Thế giới'),
            ex('背中', 'せなか', 'senaka', 'Lưng'),
          ]),
          item('そ', 'so', 'ソ', [
            ex('空', 'そら', 'sora', 'Bầu trời'),
            ex('外', 'そと', 'soto', 'Bên ngoài'),
            ex('そこ', 'そこ', 'soko', 'Ở đó'),
          ]),
        ],
      },
      {
        rowLabel: 'た',
        items: [
          item('た', 'ta', 'タ', [
            ex('食べる', 'たべる', 'taberu', 'Ăn'),
            ex('高い', 'たかい', 'takai', 'Cao / Đắt'),
            ex('卵', 'たまご', 'tamago', 'Quả trứng'),
          ], {
            confusable: [pair('な', 'na', 'Bên phải của た giống chữ こ, còn bên phải な có nét chấm và vòng thắt nút.')],
          }),
          item('ち', 'chi', 'チ', [
            ex('地図', 'ちず', 'chizu', 'Bản đồ'),
            ex('父', 'ちち', 'chichi', 'Bố (của mình)'),
            ex('小さい', 'ちいさい', 'chiisai', 'Nhỏ bé'),
          ], {
            tip: 'Đọc giống "chi" trong tiếng Việt nhưng bật hơi nhẹ và gọn hơn.',
            confusable: [pair('さ', 'sa', 'ち giống số 5 có bụng mở sang phải; さ bụng mở sang trái.')],
          }),
          item('つ', 'tsu', 'ツ', [
            ex('月', 'つき', 'tsuki', 'Mặt trăng'),
            ex('机', 'つくえ', 'tsukue', 'Cái bàn'),
            ex('冷たい', 'つめたい', 'tsumetai', 'Lạnh (đồ vật)'),
          ], {
            tip: 'Đầu lưỡi chặn sau răng cửa trên tạo âm "t" rồi bật nhẹ qua khe răng thành "s" (t+s+ư), không đọc là "tu" hay "chư".',
          }),
          item('て', 'te', 'テ', [
            ex('手', 'て', 'te', 'Bàn tay'),
            ex('天気', 'てんき', 'tenki', 'Thời tiết'),
            ex('手紙', 'てがみ', 'tegami', 'Bức thư'),
          ]),
          item('と', 'to', 'ト', [
            ex('時計', 'とけい', 'tokei', 'Đồng hồ'),
            ex('友達', 'ともだち', 'tomodachi', 'Bạn bè'),
            ex('鳥', 'とり', 'tori', 'Con chim'),
          ]),
        ],
      },
      {
        rowLabel: 'な',
        items: [
          item('な', 'na', 'ナ', [
            ex('名前', 'なまえ', 'namae', 'Tên'),
            ex('夏', 'なつ', 'natsu', 'Mùa hè'),
            ex('七つ', 'ななつ', 'nanatsu', 'Bảy cái'),
          ], {
            confusable: [pair('た', 'ta', 'な có nét chấm ở phía trên bên phải và vòng thắt nút phía dưới.')],
          }),
          item('に', 'ni', 'ニ', [
            ex('肉', 'にく', 'niku', 'Thịt'),
            ex('日本', 'にほん', 'nihon', 'Nhật Bản'),
            ex('庭', 'にわ', 'niwa', 'Khu vườn'),
          ], {
            confusable: [pair('こ', 'ko', 'に có thêm 1 nét sổ thẳng bên trái chữ こ.')],
          }),
          item('ぬ', 'nu', 'ヌ', [
            ex('犬', 'いぬ', 'inu', 'Con chó'),
            ex('布', 'ぬの', 'nuno', 'Vải vóc'),
            ex('脱ぐ', 'ぬぐ', 'nugu', 'Cởi (giày, áo)'),
          ], {
            confusable: [pair('め', 'me', 'ぬ có vòng thắt nút tròn ở đuôi bên phải; め không có vòng thắt nút này.')],
          }),
          item('ね', 'ne', 'ネ', [
            ex('猫', 'ねこ', 'neko', 'Con mèo'),
            ex('寝る', 'ねる', 'neru', 'Ngủ'),
            ex('熱', 'ねつ', 'netsu', 'Cơn sốt / Nhiệt'),
          ], {
            confusable: [
              pair('れ', 're', 'ね có vòng thắt nút ở cuối nét phải; れ chỉ hất lên.'),
              pair('わ', 'wa', 'ね có thắt nút; わ vòng tròn to ở cuối nét phải.'),
            ],
          }),
          item('の', 'no', 'ノ', [
            ex('飲む', 'のむ', 'nomu', 'Uống'),
            ex('乗る', 'のる', 'noru', 'Lên xe'),
            ex('喉', 'のど', 'nodo', 'Cổ họng'),
          ]),
        ],
      },
      {
        rowLabel: 'は',
        items: [
          item('は', 'ha', 'ハ', [
            ex('花', 'はな', 'hana', 'Bông hoa'),
            ex('春', 'はる', 'haru', 'Mùa xuân'),
            ex('母', 'はは', 'haha', 'Mẹ (của mình)'),
          ], {
            tip: 'Khi làm trợ từ đứng sau danh từ trong câu, chữ は được đọc là "wa".',
            confusable: [pair('ほ', 'ho', 'は có 1 nét ngang bên phải; ほ có 2 nét ngang bên phải.')],
          }),
          item('ひ', 'hi', 'ヒ', [
            ex('人', 'ひと', 'hito', 'Người'),
            ex('左', 'ひだり', 'hidari', 'Bên trái'),
            ex('昼', 'ひる', 'hiru', 'Buổi trưa'),
          ]),
          item('ふ', 'fu', 'フ', [
            ex('冬', 'ふゆ', 'fuyu', 'Mùa đông'),
            ex('船', 'ふね', 'fune', 'Con thuyền'),
            ex('服', 'ふく', 'fuku', 'Quần áo'),
          ], {
            tip: 'Không cắn môi dưới như âm "f" tiếng Anh! Khép nhẹ hai môi rồi thổi hơi ra giữa (lai giữa "ph" và "h").',
          }),
          item('へ', 'he', 'ヘ', [
            ex('部屋', 'へや', 'heya', 'Căn phòng'),
            ex('下手', 'へた', 'heta', 'Kém / Không giỏi'),
            ex('辺', 'へん', 'hen', 'Khu vực quanh đây'),
          ], {
            tip: 'Chữ へ (Hiragana) và ヘ (Katakana) viết gần như giống hệt nhau. Khi làm trợ từ chỉ hướng thì đọc là "e".',
            confusable: [pair('く', 'ku', 'へ nằm ngang như mái nhà (^), còn く mở sang phải (<).')],
          }),
          item('ほ', 'ho', 'ホ', [
            ex('本', 'ほん', 'hon', 'Quyển sách'),
            ex('星', 'ほし', 'hoshi', 'Ngôi sao'),
            ex('欲しい', 'ほしい', 'hoshii', 'Muốn có'),
          ], {
            confusable: [
              pair('は', 'ha', 'ほ có 2 nét ngang bên phải (chạm đỉnh nét dọc), は chỉ có 1 nét ngang.'),
              pair('ま', 'ma', 'ま không có nét sổ dọc ở bên trái.'),
            ],
          }),
        ],
      },
      {
        rowLabel: 'ま',
        items: [
          item('ま', 'ma', 'マ', [
            ex('窓', 'まど', 'mado', 'Cửa sổ'),
            ex('町', 'まち', 'machi', 'Thị trấn / Phố'),
            ex('毎日', 'まいにち', 'mainichi', 'Mỗi ngày'),
          ], {
            confusable: [pair('ほ', 'ho', 'ま không có nét sổ dọc bên trái và nét dọc giữa nhô lên khỏi 2 nét ngang.')],
          }),
          item('み', 'mi', 'ミ', [
            ex('水', 'みず', 'mizu', 'Nước'),
            ex('耳', 'みみ', 'mimi', 'Cái tai'),
            ex('道', 'みち', 'michi', 'Con đường'),
          ]),
          item('む', 'mu', 'ム', [
            ex('虫', 'むし', 'mushi', 'Côn trùng'),
            ex('難しい', 'むずかしい', 'muzukashii', 'Khó'),
            ex('村', 'むら', 'mura', 'Ngôi làng'),
          ], {
            confusable: [pair('す', 'su', 'む kéo đuôi vòng sang phải và có dấu chấm trên đầu.')],
          }),
          item('め', 'me', 'メ', [
            ex('目', 'め', 'me', 'Con mắt'),
            ex('眼鏡', 'めがね', 'megane', 'Cái kính'),
            ex('雨', 'あめ', 'ame', 'Cơn mưa'),
          ], {
            confusable: [pair('ぬ', 'nu', 'め không có vòng thắt nút ở cuối nét.')],
          }),
          item('も', 'mo', 'モ', [
            ex('森', 'もり', 'mori', 'Khu rừng'),
            ex('物', 'もの', 'mono', 'Đồ vật'),
            ex('桃', 'もも', 'momo', 'Quả đào'),
          ]),
        ],
      },
      {
        rowLabel: 'や',
        items: [
          item('や', 'ya', 'ヤ', [
            ex('山', 'やま', 'yama', 'Ngọn núi'),
            ex('野菜', 'やさい', 'yasai', 'Rau củ'),
            ex('安い', 'やすい', 'yasui', 'Rẻ'),
          ]),
          null,
          item('ゆ', 'yu', 'ユ', [
            ex('雪', 'ゆき', 'yuki', 'Tuyết'),
            ex('夢', 'ゆめ', 'yume', 'Giấc mơ'),
            ex('有名', 'ゆうめい', 'yuumei', 'Nổi tiếng'),
          ]),
          null,
          item('よ', 'yo', 'ヨ', [
            ex('夜', 'よる', 'yoru', 'Ban đêm'),
            ex('読む', 'よむ', 'yomu', 'Đọc'),
            ex('良い', 'よい', 'yoi', 'Tốt'),
          ]),
        ],
      },
      {
        rowLabel: 'ら',
        items: [
          item('ら', 'ra', 'ラ', [
            ex('来年', 'らいねん', 'rainen', 'Năm sau'),
            ex('楽', 'らく', 'raku', 'Thoải mái / Dễ chịu'),
            ex('桜', 'さくら', 'sakura', 'Hoa anh đào'),
          ], {
            tip: 'Hàng R của tiếng Nhật không rung lưỡi như "r" Việt! Chạm nhẹ đầu lưỡi vào vòm lợi trên rồi bật ra (gần như lai giữa L và R).',
          }),
          item('り', 'ri', 'リ', [
            ex('りんご', 'りんご', 'ringo', 'Quả táo'),
            ex('料理', 'りょうり', 'ryouri', 'Món ăn / Nấu nướng'),
            ex('鳥', 'とり', 'tori', 'Con chim'),
          ], {
            tip: 'Đầu lưỡi chạm nhẹ lợi trên rồi bật ra nhanh, tránh đọc thành "ri" kéo dài hay "li" hoàn toàn.',
            confusable: [pair('い', 'i', 'り nét bên phải dài hơn nét bên trái và vuốt nhọn xuống dưới.')],
          }),
          item('る', 'ru', 'ル', [
            ex('車', 'くるま', 'kuruma', 'Xe ô tô'),
            ex('夜', 'よる', 'yoru', 'Ban đêm'),
            ex('見る', 'みる', 'miru', 'Xem / Nhìn'),
          ], {
            tip: 'Đầu lưỡi chạm nhẹ lợi trên; nguyên âm "u" thả lỏng môi.',
            confusable: [pair('ろ', 'ro', 'る có vòng tròn thắt nút ở cuối đuôi; ろ trơn giống số 3.')],
          }),
          item('れ', 're', 'レ', [
            ex('冷蔵庫', 'れいぞうこ', 'reizoko', 'Tủ lạnh'),
            ex('歴史', 'れきし', 'rekishi', 'Lịch sử'),
            ex('これ', 'これ', 'kore', 'Cái này'),
          ], {
            tip: 'Đầu lưỡi chạm nhẹ lợi trên trước khi bật âm "e".',
            confusable: [
              pair('ね', 'ne', 'れ hất đuôi sang phải chứ không cuộn thành vòng nút như ね.'),
              pair('わ', 'wa', 'わ có phần bụng cong tròn to bên phải chứ không hất nhọn như れ.'),
            ],
          }),
          item('ろ', 'ro', 'ロ', [
            ex('六', 'ろく', 'roku', 'Số 6'),
            ex('白', 'しろ', 'shiro', 'Màu trắng'),
            ex('風呂', 'ふろ', 'furo', 'Bồn tắm'),
          ], {
            tip: 'Chạm nhẹ đầu lưỡi lên lợi trên rồi mở miệng đọc "ô".',
            confusable: [pair('る', 'ru', 'ろ giống số 3, không có vòng xoắn nhỏ ở chân.')],
          }),
        ],
      },
      {
        rowLabel: 'わ・ん',
        items: [
          item('わ', 'wa', 'ワ', [
            ex('私', 'わたし', 'watashi', 'Tôi'),
            ex('川', 'かわ', 'kawa', 'Con sông'),
            ex('若い', 'わかい', 'wakai', 'Trẻ tuổi'),
          ], {
            confusable: [
              pair('れ', 're', 'わ uốn tròn khép vào trong; れ hất ra ngoài.'),
              pair('ね', 'ne', 'わ không có vòng thắt nút nhỏ ở đuôi.'),
            ],
          }),
          null,
          null,
          null,
          item('を', 'o (wo)', 'ヲ', [
            ex('本を読む', 'ほんをよむ', 'hon o yomu', 'Đọc sách (trợ từ を)'),
            ex('水を飲む', 'みずをのむ', 'mizu o nomu', 'Uống nước (trợ từ を)'),
          ], {
            tip: 'Trong tiếng Nhật hiện đại, を hầu như chỉ dùng làm trợ từ nối tân ngữ và thường phát âm là "o" (giống お).',
          }),
        ],
      },
      {
        rowLabel: 'ん',
        items: [
          item('ん', 'n', 'ン', [
            ex('本', 'ほん', 'hon', 'Quyển sách'),
            ex('先生', 'せんせい', 'sensei', 'Giáo viên'),
            ex('日本', 'にほん', 'nihon', 'Nhật Bản'),
          ], {
            tip: 'Âm mũi đứng cuối âm tiết (tính 1 nhịp riêng). Đứng trước b/p/m đọc gần như "m"; đứng trước t/d/n đọc gần như "n"; đứng cuối từ đọc gần như "ng" khép nhẹ.',
          }),
          null,
          null,
          null,
          null,
        ],
      },
    ],

    dakuten: [
      {
        rowLabel: 'が',
        items: [
          item('が', 'ga', 'ガ', [
            ex('学生', 'がくせい', 'gakusei', 'Học sinh / Sinh viên'),
            ex('学校', 'がっこう', 'gakkou', 'Trường học'),
          ]),
          item('ぎ', 'gi', 'ギ', [
            ex('銀行', 'ぎんこう', 'ginkou', 'Ngân hàng'),
            ex('鍵', 'かぎ', 'kagi', 'Chìa khóa'),
          ]),
          item('ぐ', 'gu', 'グ', [
            ex('すぐ', 'すぐ', 'sugu', 'Ngay lập tức'),
            ex('家具', 'かぐ', 'kagu', 'Đồ nội thất'),
          ]),
          item('げ', 'ge', 'ゲ', [
            ex('元気', 'げんき', 'genki', 'Khỏe mạnh'),
            ex('月曜日', 'げつようび', 'getsuyoubi', 'Thứ Hai'),
          ]),
          item('ご', 'go', 'ゴ', [
            ex('ご飯', 'ごはん', 'gohan', 'Cơm / Bữa ăn'),
            ex('午後', 'ごご', 'gogo', 'Buổi chiều (PM)'),
          ]),
        ],
      },
      {
        rowLabel: 'ざ',
        items: [
          item('ざ', 'za', 'ザ', [
            ex('雑誌', 'ざっし', 'zasshi', 'Tạp chí'),
            ex('ざっくり', 'ざっくり', 'zakkuri', 'Đại khái / Thô mộc'),
          ]),
          item('じ', 'ji', 'ジ', [
            ex('時間', 'じかん', 'jikan', 'Thời gian'),
            ex('辞書', 'じしょ', 'jisho', 'Từ điển'),
          ], {
            tip: 'Đọc giống "gi" trong tiếng Anh ("j" mềm), không đọc như "d/gi" tiếng Việt.',
            confusable: [pair('ぢ', 'ji', 'Hai chữ phát âm gần như nhau, nhưng じ được dùng phổ biến hơn rất nhiều.')],
          }),
          item('ず', 'zu', 'ズ', [
            ex('地図', 'ちず', 'chizu', 'Bản đồ'),
            ex('水', 'みず', 'mizu', 'Nước'),
          ], {
            confusable: [pair('づ', 'zu', 'Hai chữ đọc giống nhau, nhưng hầu hết từ vựng dùng ず.')],
          }),
          item('ぜ', 'ze', 'ゼ', [
            ex('風邪', 'かぜ', 'kaze', 'Cảm cúm'),
            ex('全部', 'ぜんぶ', 'zenbu', 'Toàn bộ'),
          ]),
          item('ぞ', 'zo', 'ゾ', [
            ex('家族', 'かぞく', 'kazoku', 'Gia đình'),
            ex('象', 'ぞう', 'zou', 'Con voi'),
          ]),
        ],
      },
      {
        rowLabel: 'だ',
        items: [
          item('だ', 'da', 'ダ', [
            ex('大学', 'だいがく', 'daigaku', 'Đại học'),
            ex('誰', 'だれ', 'dare', 'Ai'),
          ]),
          item('ぢ', 'ji', 'ヂ', [
            ex('鼻血', 'はなぢ', 'hanaji', 'Chảy máu cam'),
            ex('縮む', 'ちぢむ', 'chijimu', 'Co lại'),
          ], {
            tip: 'Phát âm giống じ (ji), thường chỉ xuất hiện khi ghép từ có âm gốc là ち (chi).',
          }),
          item('づ', 'zu', 'ヅ', [
            ex('続く', 'つづく', 'tsuzuku', 'Tiếp tục'),
            ex('三日月', 'みかづき', 'mikazuki', 'Trăng lưỡi liềm'),
          ], {
            tip: 'Phát âm giống ず (zu), thường xuất hiện khi ghép từ có âm gốc là つ (tsu).',
          }),
          item('で', 'de', 'デ', [
            ex('電話', 'でんわ', 'denwa', 'Điện thoại'),
            ex('電車', 'でんしゃ', 'densha', 'Tàu điện'),
          ]),
          item('ど', 'do', 'ド', [
            ex('窓', 'まど', 'mado', 'Cửa sổ'),
            ex('どこ', 'どこ', 'doko', 'Ở đâu'),
          ]),
        ],
      },
      {
        rowLabel: 'ば',
        items: [
          item('ば', 'ba', 'バ', [
            ex('鞄', 'かばん', 'kaban', 'Cái cặp / túi'),
            ex('晩ご飯', 'ばんごはん', 'bangohan', 'Bữa tối'),
          ]),
          item('び', 'bi', 'ビ', [
            ex('病院', 'びょういん', 'byouin', 'Bệnh viện'),
            ex('曜日', 'ようび', 'youbi', 'Thứ (trong tuần)'),
          ]),
          item('ぶ', 'bu', 'ブ', [
            ex('豚肉', 'ぶたにく', 'butaniku', 'Thịt lợn'),
            ex('全部', 'ぜんぶ', 'zenbu', 'Tất cả'),
          ]),
          item('べ', 'be', 'ベ', [
            ex('勉強', 'べんきょう', 'benkyou', 'Học tập'),
            ex('食べる', 'たべる', 'taberu', 'Ăn'),
          ]),
          item('ぼ', 'bo', 'ボ', [
            ex('帽子', 'ぼうし', 'boushi', 'Cái mũ'),
            ex('覚える', 'おぼえる', 'oboeru', 'Ghi nhớ'),
          ]),
        ],
      },
      {
        rowLabel: 'ぱ',
        items: [
          item('ぱ', 'pa', 'パ', [
            ex('いっぱい', 'いっぱい', 'ippai', 'Đầy / Nhiều'),
            ex('立派', 'りっぱ', 'rippa', 'Tuyệt vời / Khang trang'),
          ], {
            tip: 'Âm bật hơi rõ từ hai môi giống "p" tiếng Anh (khác với "b" rung dây thanh).',
          }),
          item('ぴ', 'pi', 'ピ', [
            ex('鉛筆', 'えんぴつ', 'enpitsu', 'Bút chì'),
            ex('ぴったり', 'ぴったり', 'pittari', 'Vừa khít'),
          ]),
          item('ぷ', 'pu', 'プ', [
            ex('天ぷら', 'てんぷら', 'tenpura', 'Món Tempura'),
            ex('切符', 'きっぷ', 'kippu', 'Vé'),
          ]),
          item('ぺ', 'pe', 'ペ', [
            ex('ぺこぺこ', 'ぺこぺこ', 'pekopeko', 'Đói meo (từ tượng hình)'),
            ex('ほっぺた', 'ほっぺた', 'hoppeta', 'Đôi má'),
          ]),
          item('ぽ', 'po', 'ポ', [
            ex('散歩', 'さんぽ', 'sanpo', 'Đi dạo'),
            ex('たんぽぽ', 'たんぽぽ', 'tanpopo', 'Hoa bồ công anh'),
          ]),
        ],
      },
    ],

    yoon: [
      {
        rowLabel: 'きゃ',
        items: [
          item('きゃ', 'kya', 'キャ', [
            ex('お客さん', 'おきゃくさん', 'okyakusan', 'Khách hàng'),
            ex('きゃべつ', 'きゃべつ', 'kyabetsu', 'Bắp cải'),
          ]),
          item('きゅ', 'kyu', 'キュ', [
            ex('九', 'きゅう', 'kyuu', 'Số 9'),
            ex('救急車', 'きゅうきゅうしゃ', 'kyuukyuusha', 'Xe cứu thương'),
          ]),
          item('きょ', 'kyo', 'キョ', [
            ex('今日', 'きょう', 'kyou', 'Hôm nay'),
            ex('教室', 'きょうしつ', 'kyoushitsu', 'Phòng học'),
          ]),
        ],
      },
      {
        rowLabel: 'しゃ',
        items: [
          item('しゃ', 'sha', 'シャ', [
            ex('写真', 'しゃしん', 'shashin', 'Bức ảnh'),
            ex('電車', 'でんしゃ', 'densha', 'Tàu điện'),
          ]),
          item('しゅ', 'shu', 'シュ', [
            ex('趣味', 'しゅみ', 'shumi', 'Sở thích'),
            ex('宿題', 'しゅくだい', 'shukudai', 'Bài tập về nhà'),
          ]),
          item('しょ', 'sho', 'ショ', [
            ex('図書館', 'としょかん', 'toshokan', 'Thư viện'),
            ex('醤油', 'しょうゆ', 'shouyu', 'Nước tương'),
          ]),
        ],
      },
      {
        rowLabel: 'ちゃ',
        items: [
          item('ちゃ', 'cha', 'チャ', [
            ex('お茶', 'おちゃ', 'ocha', 'Trà'),
            ex('茶色', 'ちゃいろ', 'chairo', 'Màu nâu'),
          ]),
          item('ちゅ', 'chu', 'チュ', [
            ex('中国', 'ちゅうごく', 'chuugoku', 'Trung Quốc'),
            ex('注意', 'ちゅうい', 'chuui', 'Chú ý'),
          ]),
          item('ちょ', 'cho', 'チョ', [
            ex('ちょっと', 'ちょっと', 'chotto', 'Một chút'),
            ex('貯金', 'ちょきん', 'chokin', 'Tiền tiết kiệm'),
          ]),
        ],
      },
      {
        rowLabel: 'にゃ',
        items: [
          item('にゃ', 'nya', 'ニャ', [
            ex('にゃあ', 'にゃあ', 'nyaa', 'Tiếng mèo kêu (meo)'),
            ex('こんにゃく', 'こんにゃく', 'konnyaku', 'Thạch Konnyaku'),
          ]),
          item('にゅ', 'nyu', 'ニュ', [
            ex('入学', 'にゅうがく', 'nyuugaku', 'Nhập học'),
            ex('牛乳', 'ぎゅうにゅう', 'gyuunyuu', 'Sữa bò'),
          ]),
          item('にょ', 'nyo', 'ニョ', [
            ex('にょきにょき', 'にょきにょき', 'nyokinyoki', 'Mọc lên tua tủa'),
            ex('女房', 'にょうぼう', 'nyoubou', 'Vợ'),
          ]),
        ],
      },
      {
        rowLabel: 'ひゃ',
        items: [
          item('ひゃ', 'hya', 'ヒャ', [
            ex('百', 'ひゃく', 'hyaku', 'Một trăm'),
            ex('百貨店', 'ひゃっかてん', 'hyakkaten', 'Trung tâm bách hóa'),
          ]),
          item('ひゅ', 'hyu', 'ヒュ', [
            ex('ひゅうひゅう', 'ひゅうひゅう', 'hyuuhyuu', 'Tiếng gió rít'),
            ex('ひゅっと', 'ひゅっと', 'hyutto', 'Vút qua nhanh'),
          ]),
          item('ひょ', 'hyo', 'ヒョ', [
            ex('ひょっとこ', 'ひょっとこ', 'hyottoko', 'Mặt nạ Hyottoko'),
            ex('ひょろひょろ', 'ひょろひょろ', 'hyorohyoro', 'Gầy nhẳng, lêu nghêu'),
          ]),
        ],
      },
      {
        rowLabel: 'みゃ',
        items: [
          item('みゃ', 'mya', 'ミャ', [
            ex('脈', 'みゃく', 'myaku', 'Mạch đập'),
            ex('山脈', 'さんみゃく', 'sanmyaku', 'Dãy núi'),
          ]),
          item('みゅ', 'myu', 'ミュ', [
            ex('みゅう', 'みゅう', 'myuu', 'Âm ghép "myu" (chủ yếu gặp ở Katakana)'),
            ex('みゅーじっく', 'みゅーじっく', 'myuujikku', 'Âm nhạc (phiên âm)'),
          ]),
          item('みょ', 'myo', 'ミョ', [
            ex('名字', 'みょうじ', 'myouji', 'Họ (tên họ)'),
            ex('奇妙', 'きみょう', 'kimyou', 'Kỳ lạ'),
          ]),
        ],
      },
      {
        rowLabel: 'りゃ',
        items: [
          item('りゃ', 'rya', 'リャ', [
            ex('省略', 'しょうりゃく', 'shouryaku', 'Lược bỏ'),
            ex('略語', 'りゃくご', 'ryakugo', 'Từ viết tắt'),
          ]),
          item('りゅ', 'ryu', 'リュ', [
            ex('留学', 'りゅうがく', 'ryuugaku', 'Du học'),
            ex('流行', 'りゅうこう', 'ryuukou', 'Thịnh hành / Xu hướng'),
          ]),
          item('りょ', 'ryo', 'リョ', [
            ex('旅行', 'りょこう', 'ryokou', 'Du lịch'),
            ex('料理', 'りょうり', 'ryouri', 'Nấu ăn / Món ăn'),
          ]),
        ],
      },
      {
        rowLabel: 'ぎゃ',
        items: [
          item('ぎゃ', 'gya', 'ギャ', [
            ex('逆', 'ぎゃく', 'gyaku', 'Ngược lại'),
            ex('ぎゃあぎゃあ', 'ぎゃあぎゃあ', 'gyaagyaa', 'Khóc/la inh ỏi'),
          ]),
          item('ぎゅ', 'gyu', 'ギュ', [
            ex('牛乳', 'ぎゅうにゅう', 'gyuunyuu', 'Sữa bò'),
            ex('牛肉', 'ぎゅうにく', 'gyuuniku', 'Thịt bò'),
          ]),
          item('ぎょ', 'gyo', 'ギョ', [
            ex('金魚', 'きんぎょ', 'kingyo', 'Cá vàng'),
            ex('人形', 'にんぎょう', 'ningyou', 'Búp bê'),
          ]),
        ],
      },
      {
        rowLabel: 'じゃ',
        items: [
          item('じゃ', 'ja', 'ジャ', [
            ex('じゃがいも', 'じゃがいも', 'jagaimo', 'Khoai tây'),
            ex('じゃあね', 'じゃあね', 'jaane', 'Tạm biệt nhé'),
          ]),
          item('じゅ', 'ju', 'ジュ', [
            ex('授業', 'じゅぎょう', 'jugyou', 'Giờ học'),
            ex('準備', 'じゅんび', 'junbi', 'Chuẩn bị'),
          ]),
          item('じょ', 'jo', 'ジョ', [
            ex('上手', 'じょうず', 'jouzu', 'Giỏi / Khéo'),
            ex('女性', 'じょせい', 'josei', 'Phụ nữ'),
          ]),
        ],
      },
      {
        rowLabel: 'びゃ',
        items: [
          item('びゃ', 'bya', 'ビャ', [
            ex('三百', 'さんびゃく', 'sanbyaku', 'Ba trăm (300)'),
            ex('白夜', 'びゃくや', 'byakuya', 'Đêm trắng'),
          ]),
          item('びゅ', 'byu', 'ビュ', [
            ex('びゅうびゅう', 'びゅうびゅう', 'byuubyuu', 'Gió thổi vù vù'),
            ex('ごびゅう', 'ごびゅう', 'gobyuu', 'Sai lầm / Ngụy biện'),
          ]),
          item('びょ', 'byo', 'ビョ', [
            ex('病院', 'びょういん', 'byouin', 'Bệnh viện'),
            ex('病気', 'びょうき', 'byouki', 'Bị ốm / Bệnh tật'),
          ]),
        ],
      },
      {
        rowLabel: 'ぴゃ',
        items: [
          item('ぴゃ', 'pya', 'ピャ', [
            ex('六百', 'ろっぴゃく', 'roppyaku', 'Sáu trăm (600)'),
            ex('八百', 'はっぴゃく', 'happyaku', 'Tám trăm (800)'),
          ]),
          item('ぴゅ', 'pyu', 'ピュ', [
            ex('ぴゅうぴゅう', 'ぴゅうぴゅう', 'pyuupyuu', 'Tiếng gió huýt sáo'),
            ex('ぴゅっと', 'ぴゅっと', 'pyutto', 'Bắn vọt ra'),
          ]),
          item('ぴょ', 'pyo', 'ピョ', [
            ex('発表', 'はっぴょう', 'happyou', 'Phát biểu / Công bố'),
            ex('ぴょんぴょん', 'ぴょんぴょん', 'pyonpyon', 'Nhảy tưng tưng'),
          ]),
        ],
      },
    ],
  },

  katakana: {
    basic: [
      {
        rowLabel: 'ア',
        items: [
          item('ア', 'a', 'あ', [
            ex('アイス', 'アイス', 'aisu', 'Kem'),
            ex('アニメ', 'アニメ', 'anime', 'Hoạt hình Anime'),
            ex('アメリカ', 'アメリカ', 'amerika', 'Nước Mỹ'),
          ], {
            confusable: [pair('マ', 'ma', 'ア có nét phẩy đi xuống sang trái; マ có nét gập ngắn rồi chấm.')],
          }),
          item('イ', 'i', 'い', [
            ex('インク', 'インク', 'inku', 'Mực in'),
            ex('イベント', 'イベント', 'ibento', 'Sự kiện'),
            ex('トイレ', 'トイレ', 'toire', 'Nhà vệ sinh'),
          ]),
          item('ウ', 'u', 'う', [
            ex('ウール', 'ウール', 'uuru', 'Len'),
            ex('ウイスキー', 'ウイスキー', 'uisukii', 'Rượu Whisky'),
            ex('マウス', 'マウス', 'mausu', 'Chuột máy tính'),
          ], {
            tip: 'Môi thả lỏng giống Hiragana う.',
            confusable: [
              pair('ワ', 'wa', 'ウ có nét chấm đứng thẳng ở đỉnh trên; ワ không có nét chấm trên đỉnh.'),
              pair('フ', 'fu', 'ウ có cả nét dọc bên trái và nét chấm trên đỉnh.'),
            ],
          }),
          item('エ', 'e', 'え', [
            ex('エアコン', 'エアコン', 'eakon', 'Máy điều hòa'),
            ex('エレベーター', 'エレベーター', 'erebeetaa', 'Thang máy'),
            ex('エコ', 'エコ', 'eko', 'Sinh thái / Tiết kiệm'),
          ], {
            confusable: [pair('工', 'kō (Kanji)', 'エ giống hệt chữ Hán 工 (Công).')],
          }),
          item('オ', 'o', 'お', [
            ex('オレンジ', 'オレンジ', 'orenji', 'Quả cam'),
            ex('オフィス', 'オフィス', 'ofisu', 'Văn phòng'),
            ex('タオル', 'タオル', 'taoru', 'Cái khăn'),
          ]),
        ],
      },
      {
        rowLabel: 'カ',
        items: [
          item('カ', 'ka', 'か', [
            ex('カメラ', 'カメラ', 'kamera', 'Máy ảnh'),
            ex('カフェ', 'カフェ', 'kafe', 'Quán cà phê'),
            ex('カード', 'カード', 'kaado', 'Thẻ'),
          ]),
          item('キ', 'ki', 'き', [
            ex('ケーキ', 'ケーキ', 'keeki', 'Bánh ngọt'),
            ex('キー', 'キー', 'kii', 'Chìa khóa / Phím'),
            ex('キロ', 'キロ', 'kiro', 'Ki-lô-mét / Ki-lô-gam'),
          ]),
          item('ク', 'ku', 'く', [
            ex('クラス', 'クラス', 'kurasu', 'Lớp học'),
            ex('クリスマス', 'クリスマス', 'kurisumasu', 'Giáng sinh'),
            ex('ミルク', 'ミルク', 'miruku', 'Sữa'),
          ], {
            confusable: [
              pair('ケ', 'ke', 'ク không có nét ngang xuyên qua bên phải như ケ.'),
              pair('タ', 'ta', 'ク không có nét chấm chéo bên trong như タ.'),
            ],
          }),
          item('ケ', 'ke', 'け', [
            ex('ケーキ', 'ケーキ', 'keeki', 'Bánh kem'),
            ex('ケチャップ', 'ケチャップ', 'kechappu', 'Tương cà'),
            ex('チケット', 'チケット', 'chiketto', 'Vé'),
          ], {
            confusable: [pair('ク', 'ku', 'ケ có 2 nét nối ở trên giống chữ K xoay nghiêng.')],
          }),
          item('コ', 'ko', 'こ', [
            ex('コーヒー', 'コーヒー', 'koohii', 'Cà phê'),
            ex('コピー', 'コピー', 'kopii', 'Bản sao / In ấn'),
            ex('パソコン', 'パソコン', 'pasokon', 'Máy tính cá nhân'),
          ], {
            confusable: [
              pair('ユ', 'yu', 'コ mở sang trái; ユ có nét đáy kéo dài thò ra hai bên.'),
              pair('ヨ', 'yo', 'コ có 2 nét ngang, ヨ có 3 nét ngang.'),
            ],
          }),
        ],
      },
      {
        rowLabel: 'サ',
        items: [
          item('サ', 'sa', 'さ', [
            ex('サラダ', 'サラダ', 'sarada', 'Món Salad'),
            ex('サッカー', 'サッカー', 'sakkaa', 'Bóng đá'),
            ex('サイズ', 'サイズ', 'saizu', 'Kích cỡ'),
          ]),
          item('シ', 'shi', 'し', [
            ex('シャツ', 'シャツ', 'shatsu', 'Áo sơ mi'),
            ex('シャワー', 'シャワー', 'shawaa', 'Vòi hoa sen'),
            ex('タクシー', 'タクシー', 'takushii', 'Xe taxi'),
          ], {
            tip: 'Cặp kinh điển hay nhầm với ツ (tsu)!',
            confusable: [
              pair('ツ', 'tsu', 'シ: 2 nét chấm xếp dọc, nét dài hất từ DƯỚI LÊN trên. ツ: 2 nét chấm xếp ngang, nét dài kéo từ TRÊN XUỐNG dưới.'),
            ],
          }),
          item('ス', 'su', 'す', [
            ex('スーパー', 'スーパー', 'suupaa', 'Siêu thị'),
            ex('スプーン', 'スプーン', 'supuun', 'Cái thìa'),
            ex('スポーツ', 'スポーツ', 'supootsu', 'Thể thao'),
          ], {
            confusable: [pair('ヌ', 'nu', 'ヌ có thêm 1 nét cắt chéo xuyên qua nét cong ở giữa.')],
          }),
          item('セ', 'se', 'せ', [
            ex('セーター', 'セーター', 'seetaa', 'Áo len'),
            ex('セット', 'セット', 'setto', 'Bộ / Combo'),
            ex('センター', 'センター', 'sentaa', 'Trung tâm'),
          ], {
            confusable: [pair('ヒ', 'hi', 'セ nét ngang nằm gần đỉnh và có móc ngắn; ヒ nét ngang cắt giữa nét thẳng.')],
          }),
          item('ソ', 'so', 'そ', [
            ex('ソファ', 'ソファ', 'sofa', 'Ghế sofa'),
            ex('ソフト', 'ソフト', 'sofuto', 'Phần mềm / Mềm'),
            ex('ソース', 'ソース', 'soosu', 'Nước sốt'),
          ], {
            tip: 'Cặp kinh điển hay nhầm với ン (n)!',
            confusable: [
              pair('ン', 'n', 'ソ: nét chấm ngắn đặt gần như thẳng đứng và nét dài kéo từ TRÊN XUỐNG. ン: nét chấm nằm ngang hơn và nét dài hất từ DƯỚI LÊN.'),
            ],
          }),
        ],
      },
      {
        rowLabel: 'タ',
        items: [
          item('タ', 'ta', 'た', [
            ex('タクシー', 'タクシー', 'takushii', 'Xe taxi'),
            ex('タオル', 'タオル', 'taoru', 'Khăn mặt'),
            ex('タイ', 'タイ', 'tai', 'Thái Lan / Cà vạt'),
          ], {
            confusable: [pair('ク', 'ku', 'タ có 1 nét chấm nằm vắt ngang ở chính giữa.')],
          }),
          item('チ', 'chi', 'ち', [
            ex('チーズ', 'チーズ', 'chiizu', 'Phô mai'),
            ex('チーム', 'チーム', 'chiimu', 'Đội nhóm'),
            ex('チェック', 'チェック', 'chekku', 'Kiểm tra / Kẻ ca rô'),
          ], {
            confusable: [pair('テ', 'te', 'チ nét trên nghiêng sang trái; テ có 2 nét ngang song song.')],
          }),
          item('ツ', 'tsu', 'つ', [
            ex('ツアー', 'ツアー', 'tsuaa', 'Tour du lịch'),
            ex('シャツ', 'シャツ', 'shatsu', 'Áo sơ mi'),
            ex('スポーツ', 'スポーツ', 'supootsu', 'Thể thao'),
          ], {
            confusable: [
              pair('シ', 'shi', 'ツ có 2 nét phẩy ngắn xếp hàng ngang và nét dài kéo từ trên xuống dưới.'),
            ],
          }),
          item('テ', 'te', 'て', [
            ex('テレビ', 'テレビ', 'terebi', 'Ti-vi'),
            ex('テーブル', 'テーブル', 'teeburu', 'Cái bàn'),
            ex('テスト', 'テスト', 'tesuto', 'Bài kiểm tra'),
          ], {
            confusable: [pair('チ', 'chi', 'テ có 2 nét ngang đều nhau, không vắt chéo từ trên xuống như チ.')],
          }),
          item('ト', 'to', 'と', [
            ex('トイレ', 'トイレ', 'toire', 'Nhà vệ sinh'),
            ex('トマト', 'トマト', 'tomato', 'Cà chua'),
            ex('ノート', 'ノート', 'nooto', 'Quyển vở'),
          ]),
        ],
      },
      {
        rowLabel: 'ナ',
        items: [
          item('ナ', 'na', 'な', [
            ex('ナイフ', 'ナイフ', 'naifu', 'Con dao'),
            ex('バナナ', 'バナナ', 'banana', 'Quả chuối'),
            ex('ツナ', 'ツナ', 'tsuna', 'Cá ngừ'),
          ]),
          item('ニ', 'ni', 'に', [
            ex('ニュース', 'ニュース', 'nyuusu', 'Tin tức'),
            ex('アニメ', 'アニメ', 'anime', 'Hoạt hình'),
            ex('テニス', 'テニス', 'tenisu', 'Quần vợt'),
          ]),
          item('ヌ', 'nu', 'ぬ', [
            ex('カヌー', 'カヌー', 'kanuu', 'Xuồng ca-nô'),
            ex('ヌードル', 'ヌードル', 'nuudoru', 'Mì sợi'),
            ex('イヌ', 'イヌ', 'inu', 'Con chó (viết Katakana)'),
          ], {
            confusable: [pair('ス', 'su', 'ヌ có nét phẩy cắt chéo xuyên qua thân; ス không có.')],
          }),
          item('ネ', 'ne', 'ね', [
            ex('ネクタイ', 'ネクタイ', 'nekutai', 'Cà vạt'),
            ex('ネット', 'ネット', 'netto', 'Mạng Internet / Lưới'),
            ex('パネル', 'パネル', 'paneru', 'Tấm bảng'),
          ]),
          item('ノ', 'no', 'の', [
            ex('ノート', 'ノート', 'nooto', 'Quyển vở'),
            ex('ピアノ', 'ピアノ', 'piano', 'Đàn Piano'),
            ex('モノ', 'モノ', 'mono', 'Đồ vật'),
          ], {
            confusable: [pair('メ', 'me', 'ノ chỉ có 1 nét phẩy duy nhất; メ có thêm nét cắt chéo chữ X.')],
          }),
        ],
      },
      {
        rowLabel: 'ハ',
        items: [
          item('ハ', 'ha', 'は', [
            ex('ハンカチ', 'ハンカチ', 'hankachi', 'Khăn tay'),
            ex('ハム', 'ハム', 'hamu', 'Giăm bông'),
            ex('ハワイ', 'ハワイ', 'hawai', 'Hawaii'),
          ]),
          item('ヒ', 'hi', 'ひ', [
            ex('ヒント', 'ヒント', 'hinto', 'Gợi ý'),
            ex('コーヒー', 'コーヒー', 'koohii', 'Cà phê'),
            ex('ヒーター', 'ヒーター', 'hiitaa', 'Máy sưởi'),
          ], {
            confusable: [pair('セ', 'se', 'ヒ nét ngang hơi chếch lên và không có móc ở đầu phải.')],
          }),
          item('フ', 'fu', 'ふ', [
            ex('フォーク', 'フォーク', 'fooku', 'Cái nĩa'),
            ex('フルーツ', 'フルーツ', 'furuutsu', 'Trái cây'),
            ex('ナイフ', 'ナイフ', 'naifu', 'Con dao'),
          ], {
            tip: 'Thổi nhẹ hơi giữa hai môi (giống Hiragana ふ).',
            confusable: [pair('ワ', 'wa', 'フ chỉ có 1 nét góc vuông mở xuống; ワ có thêm nét dọc bên trái.')],
          }),
          item('ヘ', 'he', 'へ', [
            ex('ヘルメット', 'ヘルメット', 'herumetto', 'Mũ bảo hiểm'),
            ex('ヘリコプター', 'ヘリコプター', 'herikoputaa', 'Trực thăng'),
            ex('ヘア', 'ヘア', 'hea', 'Tóc'),
          ], {
            tip: 'Viết gần giống hệt Hiragana へ nhưng nét cứng cáp hơn một chút.',
          }),
          item('ホ', 'ho', 'ほ', [
            ex('ホテル', 'ホテル', 'hoteru', 'Khách sạn'),
            ex('ホーム', 'ホーム', 'hoomu', 'Sân ga / Ngôi nhà'),
            ex('ホワイト', 'ホワイト', 'howaito', 'Màu trắng'),
          ]),
        ],
      },
      {
        rowLabel: 'マ',
        items: [
          item('マ', 'ma', 'ま', [
            ex('マスク', 'マスク', 'masuku', 'Khẩu trang'),
            ex('トマト', 'トマト', 'tomato', 'Cà chua'),
            ex('ママ', 'ママ', 'mama', 'Mẹ'),
          ], {
            confusable: [pair('ア', 'a', 'マ chỉ có 1 nét gập ngang ngắn + 1 nét chấm ngắn ở đáy.')],
          }),
          item('ミ', 'mi', 'み', [
            ex('ミルク', 'ミルク', 'miruku', 'Sữa'),
            ex('ミシン', 'ミシン', 'mishin', 'Máy khâu'),
            ex('サミット', 'サミット', 'samitto', 'Hội nghị thượng đỉnh'),
          ]),
          item('ム', 'mu', 'む', [
            ex('ゲーム', 'ゲーム', 'geemu', 'Trò chơi'),
            ex('チーム', 'チーム', 'chiimu', 'Đội nhóm'),
            ex('ハム', 'ハム', 'hamu', 'Thịt nguội'),
          ]),
          item('メ', 'me', 'め', [
            ex('メモ', 'メモ', 'memo', 'Ghi chú'),
            ex('メール', 'メール', 'meeru', 'Email / Thư điện tử'),
            ex('カメラ', 'カメラ', 'kamera', 'Máy ảnh'),
          ], {
            confusable: [pair('ナ', 'na', 'メ là 2 nét cắt chéo chữ X; ナ là nét ngang + nét dọc hơi cong.')],
          }),
          item('モ', 'mo', 'も', [
            ex('モデル', 'モデル', 'moderu', 'Người mẫu / Mô hình'),
            ex('モノレール', 'モノレール', 'monoreeru', 'Tàu một ray'),
            ex('メモ', 'メモ', 'memo', 'Ghi chú'),
          ]),
        ],
      },
      {
        rowLabel: 'ヤ',
        items: [
          item('ヤ', 'ya', 'や', [
            ex('タイヤ', 'タイヤ', 'taiya', 'Lốp xe'),
            ex('ダイヤ', 'ダイヤ', 'daiya', 'Kim cương / Lịch tàu'),
            ex('イヤホン', 'イヤホン', 'iyahon', 'Tai nghe'),
          ]),
          null,
          item('ユ', 'yu', 'ゆ', [
            ex('ユニフォーム', 'ユニフォーム', 'yunifoomu', 'Đồng phục'),
            ex('ユーザー', 'ユーザー', 'yuuzaa', 'Người dùng'),
            ex('ユニーク', 'ユニーク', 'yuniiku', 'Độc đáo'),
          ], {
            confusable: [pair('コ', 'ko', 'ユ có nét đáy kéo thò dài sang hai bên.')],
          }),
          null,
          item('ヨ', 'yo', 'よ', [
            ex('ヨーグルト', 'ヨーグルト', 'yooguruto', 'Sữa chua'),
            ex('ヨーロッパ', 'ヨーロッパ', 'yooroppa', 'Châu Âu'),
            ex('ヨット', 'ヨット', 'yotto', 'Thuyền buồm'),
          ], {
            confusable: [pair('コ', 'ko', 'ヨ có 3 nét ngang, còn コ có 2 nét ngang.')],
          }),
        ],
      },
      {
        rowLabel: 'ラ',
        items: [
          item('ラ', 'ra', 'ら', [
            ex('ラジオ', 'ラジオ', 'rajio', 'Đài Radio'),
            ex('ラーメン', 'ラーメン', 'raamen', 'Mì Ramen'),
            ex('カメラ', 'カメラ', 'kamera', 'Máy ảnh'),
          ], {
            tip: 'Chạm nhẹ đầu lưỡi lên lợi trên rồi bật ra (lai giữa L và R).',
            confusable: [pair('ウ', 'u', 'ラ chỉ có 1 nét ngang ngắn ở trên + nét gập dài, không có nét dọc trái như ウ.')],
          }),
          item('リ', 'ri', 'り', [
            ex('リボン', 'リボン', 'ribon', 'Dải ruy băng'),
            ex('リスト', 'リスト', 'risuto', 'Danh sách'),
            ex('アメリカ', 'アメリカ', 'amerika', 'Nước Mỹ'),
          ], {
            confusable: [pair('ル', 'ru', 'リ nét phải chỉ hơi cong xuống nhẹ; ル nét phải có móc hất rõ lên.')],
          }),
          item('ル', 'ru', 'る', [
            ex('ルール', 'ルール', 'ruuru', 'Quy tắc / Luật lệ'),
            ex('ホテル', 'ホテル', 'hoteru', 'Khách sạn'),
            ex('テーブル', 'テーブル', 'teeburu', 'Cái bàn'),
          ], {
            confusable: [pair('レ', 're', 'ル có 2 nét riêng rẽ; レ chỉ có 1 nét chữ V lệch.')],
          }),
          item('レ', 're', 'れ', [
            ex('レモン', 'レモン', 'remon', 'Quả chanh vàng'),
            ex('レストラン', 'レストラン', 'resutoran', 'Nhà hàng'),
            ex('テレビ', 'テレビ', 'terebi', 'Ti-vi'),
          ], {
            confusable: [pair('ル', 'ru', 'レ không có nét phẩy bên trái như ル.')],
          }),
          item('ロ', 'ro', 'ろ', [
            ex('ロボット', 'ロボット', 'robotto', 'Người máy Robot'),
            ex('ロビー', 'ロビー', 'robii', 'Sảnh chờ'),
            ex('キロ', 'キロ', 'kiro', 'Ki-lô'),
          ]),
        ],
      },
      {
        rowLabel: 'ワ・ン',
        items: [
          item('ワ', 'wa', 'わ', [
            ex('ワイン', 'ワイン', 'wain', 'Rượu vang'),
            ex('ワンピース', 'ワンピース', 'wanpiisu', 'Váy liền thân'),
            ex('タワー', 'タワー', 'tawaa', 'Tháp'),
          ], {
            confusable: [pair('ウ', 'u', 'ワ không có nét chấm ngắn ở trên đỉnh như ウ.')],
          }),
          null,
          null,
          null,
          item('ヲ', 'o (wo)', 'を', [
            ex('ヲタク', 'ヲタク', 'otaku', 'Otaku (cách viết nhấn mạnh)'),
          ], {
            tip: 'Rất hiếm gặp trong Katakana thông thường, phát âm giống オ (o).',
          }),
        ],
      },
      {
        rowLabel: 'ン',
        items: [
          item('ン', 'n', 'ん', [
            ex('パン', 'パン', 'pan', 'Bánh mì'),
            ex('ペン', 'ペン', 'pen', 'Cái bút'),
            ex('エアコン', 'エアコン', 'eakon', 'Điều hòa'),
          ], {
            tip: 'Âm mũi đứng cuối âm tiết. Nét dài của ン hất từ DƯỚI LÊN trên để phân biệt với ソ.',
            confusable: [pair('ソ', 'so', 'ン nét chấm nằm ngang hơn và nét dài hất từ DƯỚI LÊN; ソ kéo từ TRÊN XUỐNG.')],
          }),
          null,
          null,
          null,
          null,
        ],
      },
    ],

    dakuten: [
      {
        rowLabel: 'ガ',
        items: [
          item('ガ', 'ga', 'が', [
            ex('ガラス', 'ガラス', 'garasu', 'Thủy tinh / Kính'),
            ex('ガソリン', 'ガソリン', 'gasorin', 'Xăng dầu'),
          ]),
          item('ギ', 'gi', 'ぎ', [
            ex('ギター', 'ギター', 'gitaa', 'Đàn Guitar'),
            ex('ギフト', 'ギフト', 'gifuto', 'Quà tặng'),
          ]),
          item('グ', 'gu', 'ぐ', [
            ex('グループ', 'グループ', 'guruupu', 'Nhóm'),
            ex('グラス', 'グラス', 'gurasu', 'Cốc thủy tinh'),
          ]),
          item('ゲ', 'ge', 'げ', [
            ex('ゲーム', 'ゲーム', 'geemu', 'Trò chơi'),
            ex('ゲスト', 'ゲスト', 'gesuto', 'Khách mời'),
          ]),
          item('ゴ', 'go', 'ご', [
            ex('ゴミ', 'ゴミ', 'gomi', 'Rác'),
            ex('ゴルフ', 'ゴルフ', 'gorufu', 'Môn Golf'),
          ]),
        ],
      },
      {
        rowLabel: 'ザ',
        items: [
          item('ザ', 'za', 'ざ', [
            ex('ピザ', 'ピザ', 'piza', 'Bánh Pizza'),
            ex('デザイン', 'デザイン', 'dezain', 'Thiết kế'),
          ]),
          item('ジ', 'ji', 'じ', [
            ex('ジーンズ', 'ジーンズ', 'jiinzu', 'Quần Jeans'),
            ex('ラジオ', 'ラジオ', 'rajio', 'Đài Radio'),
          ]),
          item('ズ', 'zu', 'ず', [
            ex('ズボン', 'ズボン', 'zubon', 'Quần dài'),
            ex('チーズ', 'チーズ', 'chiizu', 'Phô mai'),
          ]),
          item('ゼ', 'ze', 'ぜ', [
            ex('ゼロ', 'ゼロ', 'zero', 'Số 0'),
            ex('プレゼント', 'プレゼント', 'purezento', 'Quà tặng'),
          ]),
          item('ゾ', 'zo', 'ぞ', [
            ex('ゾーン', 'ゾーン', 'zoon', 'Khu vực / Vùng'),
            ex('リゾート', 'リゾート', 'rizooto', 'Khu nghỉ dưỡng'),
          ]),
        ],
      },
      {
        rowLabel: 'ダ',
        items: [
          item('ダ', 'da', 'だ', [
            ex('ダンス', 'ダンス', 'dansu', 'Khiêu vũ / Nhảy'),
            ex('サラダ', 'サラダ', 'sarada', 'Món Salad'),
          ]),
          item('ヂ', 'ji', 'ぢ', [
            ex('ヂ', 'ヂ', 'ji', 'Katakana hiếm gặp (thường thay bằng ジ)'),
          ], {
            tip: 'Trong Katakana hiện đại hầu như dùng ジ thay cho ヂ.',
          }),
          item('ヅ', 'zu', 'づ', [
            ex('ヅ', 'ヅ', 'zu', 'Katakana hiếm gặp (thường thay bằng ズ)'),
          ], {
            tip: 'Trong Katakana hiện đại hầu như dùng ズ thay cho ヅ.',
          }),
          item('デ', 'de', 'で', [
            ex('デパート', 'デパート', 'depaato', 'Trung tâm thương mại'),
            ex('データ', 'データ', 'deeta', 'Dữ liệu'),
          ]),
          item('ド', 'do', 'ど', [
            ex('ドア', 'ドア', 'doa', 'Cánh cửa'),
            ex('ガイド', 'ガイド', 'gaido', 'Hướng dẫn viên'),
          ]),
        ],
      },
      {
        rowLabel: 'バ',
        items: [
          item('バ', 'ba', 'ば', [
            ex('バス', 'バス', 'basu', 'Xe buýt'),
            ex('バッグ', 'バッグ', 'baggu', 'Túi xách'),
          ]),
          item('ビ', 'bi', 'び', [
            ex('ビール', 'ビール', 'biiru', 'Bia'),
            ex('ビデオ', 'ビデオ', 'bideo', 'Video'),
          ]),
          item('ブ', 'bu', 'ぶ', [
            ex('ブログ', 'ブログ', 'burogu', 'Blog'),
            ex('テーブル', 'テーブル', 'teeburu', 'Cái bàn'),
          ]),
          item('ベ', 'be', 'べ', [
            ex('ベッド', 'ベッド', 'beddo', 'Giường ngủ'),
            ex('ベルト', 'ベルト', 'beruto', 'Thắt lưng'),
          ]),
          item('ボ', 'bo', 'ぼ', [
            ex('ボール', 'ボール', 'booru', 'Quả bóng'),
            ex('ボタン', 'ボタン', 'botan', 'Cái nút / Cúc áo'),
          ]),
        ],
      },
      {
        rowLabel: 'パ',
        items: [
          item('パ', 'pa', 'ぱ', [
            ex('パン', 'パン', 'pan', 'Bánh mì'),
            ex('パソコン', 'パソコン', 'pasokon', 'Máy tính cá nhân'),
          ]),
          item('ピ', 'pi', 'ぴ', [
            ex('ピアノ', 'ピアノ', 'piano', 'Đàn Piano'),
            ex('ピンク', 'ピンク', 'pinku', 'Màu hồng'),
          ]),
          item('プ', 'pu', 'ぷ', [
            ex('プール', 'プール', 'puuru', 'Bể bơi'),
            ex('プレゼント', 'プレゼント', 'purezento', 'Món quà'),
          ]),
          item('ペ', 'pe', 'ぺ', [
            ex('ペン', 'ペン', 'pen', 'Cái bút'),
            ex('ペット', 'ペット', 'petto', 'Thú cưng'),
          ]),
          item('ポ', 'po', 'ぽ', [
            ex('ポケット', 'ポケット', 'poketto', 'Túi áo / Túi quần'),
            ex('スポーツ', 'スポーツ', 'supootsu', 'Thể thao'),
          ]),
        ],
      },
    ],

    yoon: [
      {
        rowLabel: 'キャ',
        items: [
          item('キャ', 'kya', 'きゃ', [
            ex('キャンプ', 'キャンプ', 'kyanpu', 'Cắm trại'),
            ex('キャベツ', 'キャベツ', 'kyabetsu', 'Bắp cải'),
          ]),
          item('キュ', 'kyu', 'きゅ', [
            ex('キュート', 'キュート', 'kyuuto', 'Dễ thương'),
            ex('バーベキュー', 'バーベキュー', 'baabekyuu', 'Tiệc nướng BBQ'),
          ]),
          item('キョ', 'kyo', 'きょ', [
            ex('キョンシー', 'キョンシー', 'kyonshii', 'Cương thi'),
            ex('キョロキョロ', 'キョロキョロ', 'kyorokyoro', 'Ngó nghiêng xung quanh'),
          ]),
        ],
      },
      {
        rowLabel: 'シャ',
        items: [
          item('シャ', 'sha', 'しゃ', [
            ex('シャツ', 'シャツ', 'shatsu', 'Áo sơ mi'),
            ex('シャワー', 'シャワー', 'shawaa', 'Vòi hoa sen'),
          ]),
          item('シュ', 'shu', 'しゅ', [
            ex('シュート', 'シュート', 'shuuto', 'Cú sút (bóng đá)'),
            ex('シュークリーム', 'シュークリーム', 'shuukuriimu', 'Bánh su kem'),
          ]),
          item('ショ', 'sho', 'しょ', [
            ex('ショッピング', 'ショッピング', 'shoppingu', 'Mua sắm'),
            ex('ショック', 'ショック', 'shokku', 'Sốc / Bất ngờ'),
          ]),
        ],
      },
      {
        rowLabel: 'チャ',
        items: [
          item('チャ', 'cha', 'ちゃ', [
            ex('チャンス', 'チャンス', 'chansu', 'Cơ hội'),
            ex('チャンネル', 'チャンネル', 'channeru', 'Kênh (TV/YouTube)'),
          ]),
          item('チュ', 'chu', 'ちゅ', [
            ex('チューリップ', 'チューリップ', 'chuurippu', 'Hoa Tulip'),
            ex('シチュー', 'シチュー', 'shichuu', 'Món hầm'),
          ]),
          item('チョ', 'cho', 'ちょ', [
            ex('チョコレート', 'チョコレート', 'chokoreeto', 'Sô-cô-la'),
            ex('チョーク', 'チョーク', 'chooku', 'Phấn viết bảng'),
          ]),
        ],
      },
      {
        rowLabel: 'ニャ',
        items: [
          item('ニャ', 'nya', 'にゃ', [
            ex('ニャンコ', 'ニャンコ', 'nyanko', 'Chú mèo (cách gọi dễ thương)'),
            ex('ニャー', 'ニャー', 'nyaa', 'Tiếng mèo kêu'),
          ]),
          item('ニュ', 'nyu', 'にゅ', [
            ex('ニュース', 'ニュース', 'nyuusu', 'Tin tức'),
            ex('メニュー', 'メニュー', 'menyuu', 'Thực đơn'),
          ]),
          item('ニョ', 'nyo', 'にょ', [
            ex('ニョッキ', 'ニョッキ', 'nyokki', 'Món Gnocchi'),
            ex('ニョロニョロ', 'ニョロニョロ', 'nyoronyoro', 'Uốn lượn như rắn'),
          ]),
        ],
      },
      {
        rowLabel: 'ヒャ',
        items: [
          item('ヒャ', 'hya', 'ひゃ', [
            ex('ヒャッホー', 'ヒャッホー', 'hyahhoo', 'Tiếng reo vui sướng'),
          ]),
          item('ヒュ', 'hyu', 'ひゅ', [
            ex('ヒューズ', 'ヒューズ', 'hyuuzu', 'Cầu chì điện'),
            ex('ヒューマン', 'ヒューマン', 'hyuuman', 'Con người / Nhân văn'),
          ]),
          item('ヒョ', 'hyo', 'ひょ', [
            ex('ヒョウ', 'ヒョウ', 'hyou', 'Con báo'),
          ]),
        ],
      },
      {
        rowLabel: 'ミャ',
        items: [
          item('ミャ', 'mya', 'みゃ', [
            ex('ミャンマー', 'ミャンマー', 'myanmaa', 'Nước Myanmar'),
          ]),
          item('ミュ', 'myu', 'みゅ', [
            ex('ミュージック', 'ミュージック', 'myuujikku', 'Âm nhạc'),
            ex('ミュージアム', 'ミュージアム', 'myuujiamu', 'Bảo tàng'),
          ]),
          item('ミョ', 'myo', 'みょ', [
            ex('ミョウガ', 'ミョウガ', 'myouga', 'Gừng Nhật Myoga'),
          ]),
        ],
      },
      {
        rowLabel: 'リャ',
        items: [
          item('リャ', 'rya', 'りゃ', [
            ex('リャマ', 'リャマ', 'ryama', 'Lạc đà không bướu Llama'),
          ]),
          item('リュ', 'ryu', 'りゅ', [
            ex('リュック', 'リュック', 'ryukku', 'Ba lô'),
            ex('ボリューム', 'ボリューム', 'boryuumu', 'Âm lượng / Khối lượng'),
          ]),
          item('リョ', 'ryo', 'りょ', [
            ex('リョコウ', 'リョコウ', 'ryokou', 'Du lịch (viết Katakana)'),
          ]),
        ],
      },
      {
        rowLabel: 'ギャ',
        items: [
          item('ギャ', 'gya', 'ぎゃ', [
            ex('ギャグ', 'ギャグ', 'gyagu', 'Trò đùa / Mảng hài'),
            ex('ギャラリー', 'ギャラリー', 'gyararii', 'Phòng trưng bày'),
          ]),
          item('ギュ', 'gyu', 'ぎゅ', [
            ex('レギュラー', 'レギュラー', 'regyuraa', 'Tiêu chuẩn / Thường xuyên'),
            ex('フィギュア', 'フィギュア', 'figyua', 'Mô hình nhân vật'),
          ]),
          item('ギョ', 'gyo', 'ぎょ', [
            ex('ギョーザ', 'ギョーザ', 'gyooza', 'Há cảo chiên Gyoza'),
          ]),
        ],
      },
      {
        rowLabel: 'ジャ',
        items: [
          item('ジャ', 'ja', 'じゃ', [
            ex('ジャケット', 'ジャケット', 'jaketto', 'Áo khoác'),
            ex('ジャム', 'ジャム', 'jamu', 'Mứt'),
          ]),
          item('ジュ', 'ju', 'じゅ', [
            ex('ジュース', 'ジュース', 'juusu', 'Nước ép trái cây'),
            ex('スケジュール', 'スケジュール', 'sukejuuru', 'Lịch trình'),
          ]),
          item('ジョ', 'jo', 'じょ', [
            ex('ジョギング', 'ジョギング', 'jogingu', 'Chạy bộ'),
            ex('ジョーク', 'ジョーク', 'jooku', 'Câu nói đùa'),
          ]),
        ],
      },
      {
        rowLabel: 'ビャ',
        items: [
          item('ビャ', 'bya', 'びゃ', [
            ex('ビャクヤ', 'ビャクヤ', 'byakuya', 'Đêm trắng (Katakana)'),
          ]),
          item('ビュ', 'byu', 'びゅ', [
            ex('インタビュー', 'インタビュー', 'intabyuu', 'Phỏng vấn'),
            ex('レビュー', 'レビュー', 'rebyuu', 'Đánh giá / Review'),
          ]),
          item('ビョ', 'byo', 'びょ', [
            ex('ビョウイン', 'ビョウイン', 'byouin', 'Bệnh viện (Katakana)'),
          ]),
        ],
      },
      {
        rowLabel: 'ピャ',
        items: [
          item('ピャ', 'pya', 'ぴゃ', [
            ex('ピャオ', 'ピャオ', 'pyao', 'Âm ghép "pya"'),
          ]),
          item('ピュ', 'pyu', 'ぴゅ', [
            ex('コンピュータ', 'コンピュータ', 'konpyuuta', 'Máy tính'),
            ex('ピュア', 'ピュア', 'pyua', 'Thuần khiết'),
          ]),
          item('ピョ', 'pyo', 'ぴょ', [
            ex('ピョンピョン', 'ピョンピョン', 'pyonpyon', 'Nhảy lò cò'),
          ]),
        ],
      },
    ],
  },
};
