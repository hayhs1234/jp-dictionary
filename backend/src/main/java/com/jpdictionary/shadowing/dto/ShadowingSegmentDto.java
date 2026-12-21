package com.jpdictionary.shadowing.dto;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ShadowingSegmentDto {

    private Long id;
    private int seqIndex;
    private int startMs;
    private int endMs;
    private String textJa;
    private String textVi;
}

