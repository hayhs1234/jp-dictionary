package com.jpdictionary.shadowing.provider;

import com.jpdictionary.shadowing.enums.TranscriptSource;

import java.util.List;

public interface TranscriptProvider {

    String getName();

    TranscriptResult fetch(String youtubeVideoId);

    record CaptionCue(int startMs, int endMs, String text) {
    }

    record TranscriptResult(
            String youtubeVideoId,
            String title,
            String channelName,
            String thumbnailUrl,
            int durationSeconds,
            TranscriptSource transcriptSource,
            List<CaptionCue> japaneseCues,
            List<CaptionCue> vietnameseCues
    ) {
    }
}

