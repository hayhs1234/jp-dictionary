package com.jpdictionary.translation.nlp;

import com.atilika.kuromoji.ipadic.Token;
import com.atilika.kuromoji.ipadic.Tokenizer;
import com.jpdictionary.dictionary.dto.FuriganaSegmentDto;
import com.jpdictionary.dictionary.service.util.JapaneseFuriganaBuilder;
import com.jpdictionary.dictionary.service.util.JapaneseKanaNormalizer;
import com.jpdictionary.translation.dto.ParticleNoteDto;
import com.jpdictionary.translation.dto.TranslatedTokenDto;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@Component
public class JapaneseTextAnalyzer {

    private static final Map<String, PosMapping> POS_MAP = Map.ofEntries(
            Map.entry("名詞", new PosMapping("NOUN", "Danh từ")),
            Map.entry("動詞", new PosMapping("VERB", "Động từ")),
            Map.entry("形容詞", new PosMapping("ADJECTIVE", "Tính từ -i")),
            Map.entry("副詞", new PosMapping("ADVERB", "Phó từ")),
            Map.entry("助詞", new PosMapping("PARTICLE", "Trợ từ")),
            Map.entry("助動詞", new PosMapping("AUXILIARY", "Trợ động từ")),
            Map.entry("接続詞", new PosMapping("CONJUNCTION", "Liên từ")),
            Map.entry("感動詞", new PosMapping("INTERJECTION", "Thán từ")),
            Map.entry("連体詞", new PosMapping("PRENOUN", "Định từ")),
            Map.entry("接頭詞", new PosMapping("PREFIX", "Tiền tố")),
            Map.entry("記号", new PosMapping("PUNCTUATION", "Ký hiệu")),
            Map.entry("フィラー", new PosMapping("FILLER", "Từ đệm"))
    );

    private static final Map<String, String> PARTICLE_HINTS = Map.ofEntries(
            Map.entry("は", "Đánh dấu chủ đề câu"),
            Map.entry("が", "Đánh dấu chủ ngữ / đối tượng"),
            Map.entry("を", "Đánh dấu tân ngữ / không gian di chuyển"),
            Map.entry("に", "Chỉ thời điểm, địa điểm tồn tại hoặc đích đến"),
            Map.entry("で", "Chỉ nơi hành động diễn ra hoặc phương tiện"),
            Map.entry("へ", "Chỉ phương hướng di chuyển"),
            Map.entry("と", "Nối danh từ ('và'), trích dẫn hoặc điều kiện ('hễ/khi')"),
            Map.entry("から", "Điểm xuất phát ('từ') hoặc nguyên nhân ('vì')"),
            Map.entry("まで", "Giới hạn điểm kết thúc ('đến')"),
            Map.entry("より", "So sánh hơn ('hơn là') hoặc điểm xuất phát trang trọng"),
            Map.entry("も", "Bao hàm tương tự ('cũng')"),
            Map.entry("の", "Sở hữu / bổ nghĩa danh từ ('của')"),
            Map.entry("か", "Câu hỏi hoặc lựa chọn ('hay là')"),
            Map.entry("よ", "Nhấn mạnh thông tin mới cho người nghe"),
            Map.entry("ね", "Xác nhận, tìm sự đồng cảm ('nhỉ/nhé')"),
            Map.entry("や", "Liệt kê không đầy đủ ('và... vân vân')"),
            Map.entry("て", "Nối động từ / trình tự hành động"),
            Map.entry("ば", "Điều kiện giả định ('nếu')"),
            Map.entry("ながら", "Hai hành động song song ('vừa... vừa...')"),
            Map.entry("ので", "Nguyên nhân khách quan ('vì/nên')"),
            Map.entry("のに", "Tương phản ngoài mong đợi ('mặc dù')"),
            Map.entry("けど", "Nối ý tương phản nhẹ / dẫn dắt ('nhưng')"),
            Map.entry("けれど", "Nối ý tương phản ('tuy nhiên')")
    );

    private final Tokenizer tokenizer = new Tokenizer();

    public List<TranslatedTokenDto> analyze(String japaneseText) {
        if (japaneseText == null || japaneseText.isBlank()) {
            return List.of();
        }

        List<Token> rawTokens = tokenizer.tokenize(japaneseText);
        List<TranslatedTokenDto> result = new ArrayList<>(rawTokens.size());
        for (Token token : rawTokens) {
            if (token.getSurface().isBlank()) {
                continue;
            }
            result.add(mapToken(token));
        }
        return result;
    }

    public List<FuriganaSegmentDto> extractSentenceFurigana(String japaneseText) {
        if (japaneseText == null || japaneseText.isEmpty()) {
            return List.of();
        }
        List<Token> rawTokens = tokenizer.tokenize(japaneseText);
        List<FuriganaSegmentDto> segments = new ArrayList<>(rawTokens.size());
        for (Token token : rawTokens) {
            String surface = token.getSurface();
            if (surface.isBlank()) {
                segments.add(new FuriganaSegmentDto(surface, ""));
                continue;
            }
            String hiraganaReading = resolveHiraganaReading(token.getReading(), surface);
            segments.addAll(JapaneseFuriganaBuilder.build(surface, hiraganaReading));
        }
        return segments;
    }

    public List<ParticleNoteDto> extractKeyParticles(List<TranslatedTokenDto> tokens) {
        if (tokens == null || tokens.isEmpty()) {
            return List.of();
        }
        Map<String, String> collected = new LinkedHashMap<>();
        for (TranslatedTokenDto token : tokens) {
            if (token.isParticle() && token.getParticleHint() != null) {
                collected.putIfAbsent(token.getSurface(), token.getParticleHint());
            }
        }
        List<ParticleNoteDto> notes = new ArrayList<>(collected.size());
        collected.forEach((particle, meaning) -> notes.add(
                ParticleNoteDto.builder().particle(particle).meaning(meaning).build()
        ));
        return notes;
    }

    private TranslatedTokenDto mapToken(Token token) {
        String surface = token.getSurface();
        String baseForm = normalizeBaseForm(token.getBaseForm(), surface);
        String hiraganaReading = resolveHiraganaReading(token.getReading(), surface);
        PosMapping pos = POS_MAP.getOrDefault(
                token.getPartOfSpeechLevel1(),
                new PosMapping("OTHER", "Khác")
        );
        boolean isParticle = "PARTICLE".equals(pos.code());
        String particleHint = isParticle ? PARTICLE_HINTS.get(surface) : null;

        return TranslatedTokenDto.builder()
                .surface(surface)
                .reading(hiraganaReading)
                .lemma(baseForm)
                .partOfSpeech(pos.code())
                .partOfSpeechLabel(pos.label())
                .particle(isParticle)
                .particleHint(particleHint)
                .furigana(JapaneseFuriganaBuilder.build(surface, hiraganaReading))
                .build();
    }

    private String normalizeBaseForm(String baseForm, String fallbackSurface) {
        if (baseForm == null || baseForm.isBlank() || "*".equals(baseForm)) {
            return fallbackSurface;
        }
        return baseForm;
    }

    private String resolveHiraganaReading(String rawReading, String fallbackSurface) {
        if (rawReading == null || rawReading.isBlank() || "*".equals(rawReading)) {
            return katakanaToHiragana(fallbackSurface);
        }
        return katakanaToHiragana(rawReading);
    }

    static String katakanaToHiragana(String input) {
        return JapaneseKanaNormalizer.toHiragana(input);
    }

    private record PosMapping(String code, String label) {
    }
}

