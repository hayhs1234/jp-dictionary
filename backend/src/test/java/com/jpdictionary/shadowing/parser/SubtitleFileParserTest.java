package com.jpdictionary.shadowing.parser;

import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class SubtitleFileParserTest {

    @Test
    void parsesSrtWithBomHtmlTagsAndCrLf() {
        String srt = "\uFEFF1\r\n"
                + "00:00:01,200 --> 00:00:03,500\r\n"
                + "<i>こんにちは</i>\r\n"
                + "皆さん\r\n\r\n"
                + "2\r\n"
                + "00:01:02,000 --> 00:01:05,250\r\n"
                + "今日は &amp; いい天気ですね。\r\n";

        List<CaptionCue> cues = SubtitleFileParser.parse(srt, 100);

        assertThat(cues).hasSize(2);
        assertThat(cues.get(0)).isEqualTo(new CaptionCue(1200, 3500, "こんにちは 皆さん"));
        assertThat(cues.get(1)).isEqualTo(new CaptionCue(62000, 65250, "今日は & いい天気ですね。"));
    }

    @Test
    void parsesWebVttAndIgnoresHeaderNotes() {
        String vtt = """
                WEBVTT

                NOTE comment block

                00:00.500 --> 00:02.000 align:start
                <c.ja>おはようございます。</c>

                00:03.000 --> 00:05.000
                お元気ですか？
                """;

        List<CaptionCue> cues = SubtitleFileParser.parse(vtt, 100);

        assertThat(cues).hasSize(2);
        assertThat(cues.get(0)).isEqualTo(new CaptionCue(500, 2000, "おはようございます。"));
        assertThat(cues.get(1)).isEqualTo(new CaptionCue(3000, 5000, "お元気ですか？"));
    }

    @Test
    void rejectsEmptyOrOverflowingFiles() {
        assertThatThrownBy(() -> SubtitleFileParser.parse("   ", 10))
                .isInstanceOf(BadRequestException.class);

        String twoCues = """
                1
                00:00:01,000 --> 00:00:02,000
                一つ目

                2
                00:00:02,500 --> 00:00:03,500
                二つ目
                """;
        assertThatThrownBy(() -> SubtitleFileParser.parse(twoCues, 1))
                .isInstanceOf(BadRequestException.class);
    }
}

