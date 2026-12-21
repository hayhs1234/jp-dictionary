package com.jpdictionary.shadowing.parser;

import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

class AutoCaptionMergerTest {

    @Test
    void mergesShortFragmentsUntilSentenceEndingOrGap() {
        List<CaptionCue> raw = List.of(
                new CaptionCue(0, 1200, "今日は"),
                new CaptionCue(1300, 2600, "いい天気ですね。"),
                new CaptionCue(2800, 4000, "散歩に"),
                new CaptionCue(6500, 7800, "行きましょう")
        );

        List<CaptionCue> merged = AutoCaptionMerger.merge(raw, 1200, 70, 9000);

        assertThat(merged).containsExactly(
                new CaptionCue(0, 2600, "今日はいい天気ですね。"),
                new CaptionCue(2800, 4000, "散歩に"),
                new CaptionCue(6500, 7800, "行きましょう")
        );
    }

    @Test
    void removesRollingPrefixOverlapFromAutoCaptions() {
        List<CaptionCue> raw = List.of(
                new CaptionCue(0, 1500, "日本語を勉強"),
                new CaptionCue(1500, 3000, "勉強しています。")
        );

        List<CaptionCue> merged = AutoCaptionMerger.merge(raw, 1200, 70, 9000);

        assertThat(merged).containsExactly(
                new CaptionCue(0, 3000, "日本語を勉強しています。")
        );
    }

    @Test
    void splitsWhenExceedingMaxChars() {
        List<CaptionCue> raw = List.of(
                new CaptionCue(0, 1500, "私は昨日東京駅で"),
                new CaptionCue(1600, 3000, "友達に会いました")
        );

        List<CaptionCue> merged = AutoCaptionMerger.merge(raw, 1200, 12, 9000);

        assertThat(merged).hasSize(2);
    }
}

