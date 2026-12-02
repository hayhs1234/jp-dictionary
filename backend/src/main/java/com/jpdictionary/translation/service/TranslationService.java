package com.jpdictionary.translation.service;

import com.jpdictionary.translation.dto.TranslateRequestDto;
import com.jpdictionary.translation.dto.TranslateResponseDto;

import java.util.Map;

public interface TranslationService {

    TranslateResponseDto translate(TranslateRequestDto request);

    Map<String, Object> getStatus();
}

