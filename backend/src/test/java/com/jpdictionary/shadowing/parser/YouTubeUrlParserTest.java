package com.jpdictionary.shadowing.parser;

import com.jpdictionary.common.exception.BadRequestException;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;
import org.junit.jupiter.params.provider.ValueSource;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class YouTubeUrlParserTest {

    @ParameterizedTest
    @CsvSource({
            "https://www.youtube.com/watch?v=dQw4w9WgXcQ, dQw4w9WgXcQ",
            "https://youtube.com/watch?t=12&v=dQw4w9WgXcQ&list=PL123, dQw4w9WgXcQ",
            "https://youtu.be/dQw4w9WgXcQ?t=45, dQw4w9WgXcQ",
            "https://www.youtube.com/shorts/dQw4w9WgXcQ, dQw4w9WgXcQ",
            "https://www.youtube.com/embed/dQw4w9WgXcQ?rel=0, dQw4w9WgXcQ",
            "https://m.youtube.com/watch?v=AbCdEfGh_1-, AbCdEfGh_1-",
            "youtu.be/dQw4w9WgXcQ, dQw4w9WgXcQ",
            "dQw4w9WgXcQ, dQw4w9WgXcQ"
    })
    void extractsVideoIdFromSupportedUrls(String url, String expectedId) {
        assertThat(YouTubeUrlParser.extractVideoId(url)).isEqualTo(expectedId);
    }

    @ParameterizedTest
    @ValueSource(strings = {
            "",
            "   ",
            "https://evil-youtube.com/watch?v=dQw4w9WgXcQ",
            "https://www.youtube.com/playlist?list=PL123456",
            "https://www.youtube.com/watch?v=short",
            "https://vimeo.com/123456789"
    })
    void rejectsInvalidUrls(String invalidUrl) {
        assertThatThrownBy(() -> YouTubeUrlParser.extractVideoId(invalidUrl))
                .isInstanceOf(BadRequestException.class);
    }

    @Test
    void rejectsNullInput() {
        assertThatThrownBy(() -> YouTubeUrlParser.extractVideoId(null))
                .isInstanceOf(BadRequestException.class);
    }
}

