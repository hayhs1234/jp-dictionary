package com.jpdictionary.jlpt.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class JlptTopicDetailDto {

    private JlptTopicSummaryDto topic;
    private List<JlptVocabItemDto> vocabItems;
    private List<JlptKanjiItemDto> kanjiItems;
    private List<JlptGrammarItemDto> grammarItems;
}

