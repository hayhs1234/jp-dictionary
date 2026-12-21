package com.jpdictionary.shadowing.provider;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.jpdictionary.shadowing.config.ShadowingProperties;
import com.jpdictionary.shadowing.enums.TranscriptSource;
import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;
import com.jpdictionary.shadowing.provider.TranscriptProvider.TranscriptResult;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

import java.util.Map;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

class YouTubeTranscriptProviderTest {

    private YouTubeTranscriptProvider provider;

    @BeforeEach
    void setUp() {
        ShadowingProperties props = new ShadowingProperties();
        props.setMaxDurationSeconds(1800);
        provider = new YouTubeTranscriptProvider(new ObjectMapper(), props);
    }

    @Test
    void prefersManualJapaneseAndIncludesOptionalVietnamese() {
        String html = "<script>var ytInitialPlayerResponse = {"
                + "\"playabilityStatus\":{\"status\":\"OK\",\"playableInEmbed\":true},"
                + "\"videoDetails\":{\"title\":\"会話練習\",\"author\":\"JP Channel\","
                + "\"lengthSeconds\":\"120\",\"isLiveContent\":false},"
                + "\"captions\":{\"playerCaptionsTracklistRenderer\":{\"captionTracks\":["
                + "{\"baseUrl\":\"https://example/ja-auto\",\"languageCode\":\"ja\",\"kind\":\"asr\"},"
                + "{\"baseUrl\":\"https://example/ja-manual\",\"languageCode\":\"ja\"},"
                + "{\"baseUrl\":\"https://example/vi-manual\",\"languageCode\":\"vi\"}"
                + "]}}};</script>";

        Map<String, String> responses = Map.of(
                "https://example/ja-manual",
                "<transcript><text start=\"0.5\" dur=\"2.0\">こんにちは。</text></transcript>",
                "https://example/vi-manual",
                "<transcript><text start=\"0.5\" dur=\"2.0\">Xin chào.</text></transcript>"
        );

        TranscriptResult result = provider.parseFromWatchHtml("abcdefghijk", html, responses::get);

        assertThat(result.title()).isEqualTo("会話練習");
        assertThat(result.transcriptSource()).isEqualTo(TranscriptSource.YOUTUBE_MANUAL);
        assertThat(result.japaneseCues()).containsExactly(new CaptionCue(500, 2500, "こんにちは。"));
        assertThat(result.vietnameseCues()).containsExactly(new CaptionCue(500, 2500, "Xin chào."));
    }

    @Test
    void fallsBackToAutoCaptionAndMergesFragments() {
        String html = "<script>var ytInitialPlayerResponse = {"
                + "\"playabilityStatus\":{\"status\":\"OK\",\"playableInEmbed\":true},"
                + "\"videoDetails\":{\"title\":\"Auto Test\",\"lengthSeconds\":\"60\",\"isLiveContent\":false},"
                + "\"captions\":{\"playerCaptionsTracklistRenderer\":{\"captionTracks\":["
                + "{\"baseUrl\":\"https://example/ja-auto\",\"languageCode\":\"ja\",\"kind\":\"asr\"}"
                + "]}}};</script>";

        String xml = "<transcript>"
                + "<text start=\"0.0\" dur=\"1.0\">今日は</text>"
                + "<text start=\"1.1\" dur=\"1.5\">いい天気ですね。</text>"
                + "</transcript>";

        TranscriptResult result = provider.parseFromWatchHtml("abcdefghijk", html, url -> xml);

        assertThat(result.transcriptSource()).isEqualTo(TranscriptSource.YOUTUBE_AUTO);
        assertThat(result.japaneseCues()).containsExactly(new CaptionCue(0, 2600, "今日はいい天気ですね。"));
    }

    @Test
    void throwsStructuredErrorWhenNoJapaneseSubtitlesOrTooLong() {
        String noSubHtml = "<script>var ytInitialPlayerResponse = {"
                + "\"playabilityStatus\":{\"status\":\"OK\",\"playableInEmbed\":true},"
                + "\"videoDetails\":{\"title\":\"No Sub\",\"lengthSeconds\":\"60\",\"isLiveContent\":false}"
                + "};</script>";

        assertThatThrownBy(() -> provider.parseFromWatchHtml("abcdefghijk", noSubHtml, url -> ""))
                .isInstanceOf(TranscriptFetchException.class)
                .hasFieldOrPropertyWithValue("errorCode", "NO_SUBTITLES_AVAILABLE");

        String tooLongHtml = "<script>var ytInitialPlayerResponse = {"
                + "\"playabilityStatus\":{\"status\":\"OK\",\"playableInEmbed\":true},"
                + "\"videoDetails\":{\"title\":\"Long\",\"lengthSeconds\":\"2000\",\"isLiveContent\":false}"
                + "};</script>";

        assertThatThrownBy(() -> provider.parseFromWatchHtml("abcdefghijk", tooLongHtml, url -> ""))
                .isInstanceOf(TranscriptFetchException.class)
                .hasFieldOrPropertyWithValue("errorCode", "VIDEO_TOO_LONG");
    }

    @Test
    void parsesTimedTextFormat3WithParagraphAndNestedSpanTags() {
        String xml = "<?xml version=\"1.0\" encoding=\"utf-8\" ?>"
                + "<timedtext format=\"3\"><body>"
                + "<p t=\"680\" d=\"3324\">こんにちは。</p>"
                + "<p t=\"4100\" d=\"1200\"><s>今日は</s><s>いい天気ですね。</s></p>"
                + "<p t=\"5500\" d=\"200\"></p>"
                + "</body></timedtext>";

        assertThat(provider.parseTimedTextXml(xml)).containsExactly(
                new CaptionCue(680, 4004, "こんにちは。"),
                new CaptionCue(4100, 5300, "今日はいい天気ですね。")
        );
    }
}

