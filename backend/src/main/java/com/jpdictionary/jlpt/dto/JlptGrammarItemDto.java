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
public class JlptGrammarItemDto {

    private Long itemId;
    private String code;
    private int displayOrder;
    private String pattern;
    private String structure;
    private String meaning;
    private String explanation;
    private String commonMistakes;
    private List<JlptGrammarExampleDto> examples;
    private boolean learned;
    private String status;
}

