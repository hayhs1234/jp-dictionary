package com.jpdictionary.jlpt.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(name = "jlpt_grammar_examples")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class JlptGrammarExample {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "grammar_point_id", nullable = false)
    private JlptGrammarPoint grammarPoint;

    @Column(name = "japanese_text", nullable = false, columnDefinition = "TEXT")
    private String japaneseText;

    @Column(name = "reading_text", columnDefinition = "TEXT")
    private String readingText;

    @Column(name = "vietnamese_translation", nullable = false, columnDefinition = "TEXT")
    private String vietnameseTranslation;

    @Builder.Default
    @Column(name = "display_order", nullable = false)
    private Integer displayOrder = 0;
}

