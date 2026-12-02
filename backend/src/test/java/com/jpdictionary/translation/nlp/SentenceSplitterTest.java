package com.jpdictionary.translation.nlp;

import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class SentenceSplitterTest {

    private final SentenceSplitter splitter = new SentenceSplitter();

    @Test
    void shouldReturnEmptyListForBlankInput() {
        assertTrue(splitter.split(null).isEmpty());
        assertTrue(splitter.split("   \n  ").isEmpty());
    }

    @Test
    void shouldSplitJapaneseSentencesAndPreserveQuotes() {
        String input = "森を散策すると、心地よい木漏れ日が降り注ぐ。「とても綺麗だね！」と友人が言った。\n静かですね。";
        List<String> result = splitter.split(input);

        assertEquals(3, result.size());
        assertEquals("森を散策すると、心地よい木漏れ日が降り注ぐ。", result.get(0));
        assertEquals("「とても綺麗だね！」と友人が言った。", result.get(1));
        assertEquals("静かですね。", result.get(2));
    }

    @Test
    void shouldSplitVietnameseSentencesWithoutBreakingDecimals() {
        String input = "Phiên bản 3.5 đã ra mắt. Bạn có muốn thử không? Rất nhanh!";
        List<String> result = splitter.split(input);

        assertEquals(3, result.size());
        assertEquals("Phiên bản 3.5 đã ra mắt.", result.get(0));
        assertEquals("Bạn có muốn thử không?", result.get(1));
        assertEquals("Rất nhanh!", result.get(2));
    }
}

