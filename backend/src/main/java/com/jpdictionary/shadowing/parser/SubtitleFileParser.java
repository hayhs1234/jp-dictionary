package com.jpdictionary.shadowing.parser;

import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.shadowing.provider.TranscriptProvider.CaptionCue;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class SubtitleFileParser {

    private static final Pattern TIMESTAMP_PATTERN = Pattern.compile(
            "(?:(\\d{1,2}):)?(\\d{2}):(\\d{2})[,.](\\d{3})\\s*-->\\s*(?:(\\d{1,2}):)?(\\d{2}):(\\d{2})[,.](\\d{3})"
    );
    private static final Pattern TAG_PATTERN = Pattern.compile("<[^>]+>");
    private static final Pattern MULTI_SPACE_PATTERN = Pattern.compile("[ \\t]+");

    private SubtitleFileParser() {
    }

    public static List<CaptionCue> parse(String content, int maxSegments) {
        if (content == null || content.isBlank()) {
            throw new BadRequestException("File phụ đề rỗng.");
        }
        String normalized = stripBomAndNormalize(content);
        String[] blocks = normalized.split("\\n{2,}");
        List<CaptionCue> cues = new ArrayList<>();
        for (String block : blocks) {
            CaptionCue cue = parseBlock(block);
            if (cue != null) {
                cues.add(cue);
            }
        }
        if (cues.isEmpty()) {
            throw new BadRequestException("Không tìm thấy dòng phụ đề hợp lệ trong file .srt/.vtt.");
        }
        if (cues.size() > maxSegments) {
            throw new BadRequestException("Số dòng phụ đề vượt quá giới hạn tối đa (" + maxSegments + " dòng).");
        }
        cues.sort(Comparator.comparingInt(CaptionCue::startMs).thenComparingInt(CaptionCue::endMs));
        return cues;
    }

    private static String stripBomAndNormalize(String content) {
        String cleaned = content.startsWith("\uFEFF") ? content.substring(1) : content;
        return cleaned.replace("\r\n", "\n").replace('\r', '\n').trim();
    }

    private static CaptionCue parseBlock(String block) {
        String[] lines = block.split("\n");
        int timeLineIdx = findTimestampLineIndex(lines);
        if (timeLineIdx < 0) {
            return null;
        }
        Matcher matcher = TIMESTAMP_PATTERN.matcher(lines[timeLineIdx]);
        if (!matcher.find()) {
            return null;
        }
        int startMs = toMillis(matcher.group(1), matcher.group(2), matcher.group(3), matcher.group(4));
        int endMs = toMillis(matcher.group(5), matcher.group(6), matcher.group(7), matcher.group(8));
        if (endMs <= startMs) {
            return null;
        }
        String text = joinCueText(lines, timeLineIdx + 1);
        return text.isEmpty() ? null : new CaptionCue(startMs, endMs, text);
    }

    private static int findTimestampLineIndex(String[] lines) {
        for (int i = 0; i < lines.length; i++) {
            String trimmed = lines[i].trim();
            if (trimmed.startsWith("WEBVTT") || trimmed.startsWith("NOTE") || trimmed.startsWith("STYLE")) {
                return -1;
            }
            if (trimmed.contains("-->")) {
                return i;
            }
        }
        return -1;
    }

    private static String joinCueText(String[] lines, int startIndex) {
        StringBuilder sb = new StringBuilder();
        for (int i = startIndex; i < lines.length; i++) {
            String cleaned = cleanLine(lines[i]);
            if (cleaned.isEmpty()) {
                continue;
            }
            if (!sb.isEmpty()) {
                sb.append(' ');
            }
            sb.append(cleaned);
        }
        return sb.toString().trim();
    }

    private static String cleanLine(String line) {
        String withoutTags = TAG_PATTERN.matcher(line).replaceAll("");
        String unescaped = withoutTags
                .replace("&amp;", "&")
                .replace("&lt;", "<")
                .replace("&gt;", ">")
                .replace("&nbsp;", " ");
        return MULTI_SPACE_PATTERN.matcher(unescaped).replaceAll(" ").trim();
    }

    private static int toMillis(String hoursStr, String minsStr, String secsStr, String msStr) {
        int hours = hoursStr == null ? 0 : Integer.parseInt(hoursStr);
        int mins = Integer.parseInt(minsStr);
        int secs = Integer.parseInt(secsStr);
        int ms = Integer.parseInt(msStr);
        return (((hours * 60) + mins) * 60 + secs) * 1000 + ms;
    }
}

