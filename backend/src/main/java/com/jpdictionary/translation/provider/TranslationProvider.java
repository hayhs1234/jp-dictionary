package com.jpdictionary.translation.provider;

import java.util.List;

public interface TranslationProvider {

    String getName();

    boolean supports(String sourceLang, String targetLang);

    ProviderTranslationResult translate(String text, String sourceLang, String targetLang, String tone);

    record AlignedPair(String sourceText, String translatedText) {
    }

    record ProviderTranslationResult(String fullTranslatedText, List<AlignedPair> sentences) {
    }
}

