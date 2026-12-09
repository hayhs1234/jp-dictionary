package com.jpdictionary.dictionary.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class WordPageDto {
    private List<WordSummaryDto> items;
    private int page;
    private int size;
    private long totalItems;
    private int totalPages;
}

