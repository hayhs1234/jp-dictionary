package com.jpdictionary.jlpt.entity;

import com.jpdictionary.dictionary.entity.KanjiEntry;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Entity
@Table(
        name = "jlpt_topic_kanji_items",
        uniqueConstraints = {
                @UniqueConstraint(
                        name = "uk_jlpt_topic_kanji",
                        columnNames = {"topic_id", "kanji_entry_id"}
                )
        }
)
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class JlptTopicKanjiItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "topic_id", nullable = false)
    private JlptTopic topic;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "kanji_entry_id", nullable = false)
    private KanjiEntry kanjiEntry;

    @Builder.Default
    @Column(name = "display_order", nullable = false)
    private Integer displayOrder = 0;

    @Column(name = "mnemonic_note", length = 500)
    private String mnemonicNote;

    @Column(name = "sample_words", length = 255)
    private String sampleWords;
}

