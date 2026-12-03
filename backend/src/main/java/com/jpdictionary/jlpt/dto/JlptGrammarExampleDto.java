package com.jpdictionary.jlpt.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class JlptGrammarExampleDto {

    private Long id;
    private String japaneseText;
    private String readingText;
    private String vietnameseTranslation;
    private int displayOrder;
}

