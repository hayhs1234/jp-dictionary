package com.jpdictionary.shadowing.service.impl;

import com.jpdictionary.shadowing.config.ShadowingProperties;
import com.jpdictionary.shadowing.entity.ShadowingSegment;
import com.jpdictionary.translation.provider.TranslationProvider;
import com.jpdictionary.translation.provider.TranslationProvider.ProviderTranslationResult;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.util.ArrayList;
import java.util.List;

@Component
@RequiredArgsConstructor
public class ShadowingTranslationHelper {

    private final TranslationProvider translationProvider;
    private final ShadowingProperties properties;

    public int translateMissingSegments(List<ShadowingSegment> segments) {
        List<ShadowingSegment> missing = segments.stream()
                .filter(seg -> seg.getTextVi() == null || seg.getTextVi().isBlank())
                .toList();
        if (missing.isEmpty()) {
            return 0;
        }
        int translated = 0;
        List<List<ShadowingSegment>> batches = partitionIntoBatches(missing);
        for (List<ShadowingSegment> batch : batches) {
            translated += translateBatch(batch);
        }
        return translated;
    }

    private List<List<ShadowingSegment>> partitionIntoBatches(List<ShadowingSegment> missing) {
        int maxCount = Math.max(1, properties.getTranslationBatchSize());
        int maxChars = Math.max(100, properties.getMaxTranslationBatchChars());
        List<List<ShadowingSegment>> batches = new ArrayList<>();
        List<ShadowingSegment> current = new ArrayList<>();
        int currentChars = 0;

        for (ShadowingSegment segment : missing) {
            int segLen = segment.getTextJa().length() + 1;
            if (!current.isEmpty() && (current.size() >= maxCount || currentChars + segLen > maxChars)) {
                batches.add(current);
                current = new ArrayList<>();
                currentChars = 0;
            }
            current.add(segment);
            currentChars += segLen;
        }
        if (!current.isEmpty()) {
            batches.add(current);
        }
        return batches;
    }

    private int translateBatch(List<ShadowingSegment> batch) {
        if (batch.size() == 1) {
            return translateSingle(batch.get(0));
        }
        String joined = batch.stream()
                .map(seg -> seg.getTextJa().replace('\n', ' ').trim())
                .reduce((a, b) -> a + "\n" + b)
                .orElse("");
        ProviderTranslationResult result = translationProvider.translate(joined, "ja", "vi", "default");
        String[] lines = splitLines(result != null ? result.fullTranslatedText() : "");
        if (lines.length != batch.size()) {
            return translateIndividually(batch);
        }
        int count = 0;
        for (int i = 0; i < batch.size(); i++) {
            String vi = lines[i].trim();
            if (!vi.isEmpty()) {
                batch.get(i).setTextVi(vi);
                count++;
            }
        }
        return count;
    }

    private int translateIndividually(List<ShadowingSegment> batch) {
        int count = 0;
        for (ShadowingSegment segment : batch) {
            count += translateSingle(segment);
        }
        return count;
    }

    private int translateSingle(ShadowingSegment segment) {
        ProviderTranslationResult result =
                translationProvider.translate(segment.getTextJa(), "ja", "vi", "default");
        String vi = result != null && result.fullTranslatedText() != null
                ? result.fullTranslatedText().trim()
                : "";
        if (!vi.isEmpty()) {
            segment.setTextVi(vi);
            return 1;
        }
        return 0;
    }

    private String[] splitLines(String text) {
        if (text == null || text.isBlank()) {
            return new String[0];
        }
        return text.replace("\r\n", "\n").replace('\r', '\n').trim().split("\n");
    }
}

