package com.jpdictionary.shadowing.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "shadowing_segments")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ShadowingSegment {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "video_id", nullable = false)
    private Long videoId;

    @Column(name = "seq_index", nullable = false)
    private int seqIndex;

    @Column(name = "start_ms", nullable = false)
    private int startMs;

    @Column(name = "end_ms", nullable = false)
    private int endMs;

    @Column(name = "text_ja", nullable = false, columnDefinition = "TEXT")
    private String textJa;

    @Column(name = "text_vi", columnDefinition = "TEXT")
    private String textVi;
}

