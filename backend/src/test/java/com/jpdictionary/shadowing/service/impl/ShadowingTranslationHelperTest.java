package com.jpdictionary.shadowing.service.impl;

import com.jpdictionary.shadowing.config.ShadowingProperties;
import com.jpdictionary.shadowing.entity.ShadowingSegment;
import com.jpdictionary.translation.provider.TranslationProvider;
import com.jpdictionary.translation.provider.TranslationProvider.ProviderTranslationResult;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.Mockito;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

class ShadowingTranslationHelperTest {

    private TranslationProvider translationProvider;
    private ShadowingTranslationHelper helper;

    @BeforeEach
    void setUp() {
        translationProvider = Mockito.mock(TranslationProvider.class);
        ShadowingProperties props = new ShadowingProperties();
        props.setTranslationBatchSize(20);
        props.setMaxTranslationBatchChars(1500);
        helper = new ShadowingTranslationHelper(translationProvider, props);
    }

    @Test
    void translatesMissingSegmentsInBatchAndSkipsExisting() {
        ShadowingSegment s1 = ShadowingSegment.builder().seqIndex(0).textJa("おはよう。").textVi("Chào buổi sáng.").build();
        ShadowingSegment s2 = ShadowingSegment.builder().seqIndex(1).textJa("ありがとう。").build();
        ShadowingSegment s3 = ShadowingSegment.builder().seqIndex(2).textJa("さようなら。").build();

        when(translationProvider.translate("ありがとう。\nさようなら。", "ja", "vi", "default"))
                .thenReturn(new ProviderTranslationResult("Cảm ơn.\nTạm biệt.", List.of()));

        int count = helper.translateMissingSegments(List.of(s1, s2, s3));

        assertThat(count).isEqualTo(2);
        assertThat(s1.getTextVi()).isEqualTo("Chào buổi sáng.");
        assertThat(s2.getTextVi()).isEqualTo("Cảm ơn.");
        assertThat(s3.getTextVi()).isEqualTo("Tạm biệt.");
    }

    @Test
    void fallsBackToIndividualCallsWhenBatchLineCountMismatches() {
        ShadowingSegment s1 = ShadowingSegment.builder().seqIndex(0).textJa("一つ目。").build();
        ShadowingSegment s2 = ShadowingSegment.builder().seqIndex(1).textJa("二つ目。").build();

        when(translationProvider.translate("一つ目。\n二つ目。", "ja", "vi", "default"))
                .thenReturn(new ProviderTranslationResult("Chỉ một dòng", List.of()));
        when(translationProvider.translate("一つ目。", "ja", "vi", "default"))
                .thenReturn(new ProviderTranslationResult("Thứ nhất.", List.of()));
        when(translationProvider.translate("二つ目。", "ja", "vi", "default"))
                .thenReturn(new ProviderTranslationResult("Thứ hai.", List.of()));

        int count = helper.translateMissingSegments(List.of(s1, s2));

        assertThat(count).isEqualTo(2);
        assertThat(s1.getTextVi()).isEqualTo("Thứ nhất.");
        assertThat(s2.getTextVi()).isEqualTo("Thứ hai.");
        verify(translationProvider).translate(eq("一つ目。"), anyString(), anyString(), anyString());
    }
}

