package com.jpdictionary.jlpt.service.impl;

import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.jlpt.dto.JlptQuizAnswerItemRequest;
import com.jpdictionary.jlpt.dto.JlptQuizQuestionDto;
import com.jpdictionary.jlpt.dto.JlptQuizQuestionFeedbackDto;
import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.entity.JlptTopicKanjiItem;
import com.jpdictionary.jlpt.enums.JlptSkillType;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

class JlptQuizBuilderTest {

        @Test
        void buildKanjiQuestionsShouldDisambiguateDuplicateHanVietAndHandleKokuji() {
                JlptTopic topic = JlptTopic.builder()
                                .id(81L)
                                .code("N3_KANJI_01")
                                .jlptLevel("N3")
                                .skillType(JlptSkillType.KANJI)
                                .title("Chính trị & Tổ chức")
                                .build();

                KanjiEntry kanGuan = KanjiEntry.builder()
                                .id(420L)
                                .characterText("関")
                                .hanViet("QUAN")
                                .meaning("cửa ải; quan hệ, liên quan (connection, barrier)")
                                .build();
                KanjiEntry kanOfficial = KanjiEntry.builder()
                                .id(467L)
                                .characterText("官")
                                .hanViet("QUAN")
                                .meaning("quan chức, cơ quan nhà nước (government, organ)")
                                .build();
                KanjiEntry kanHatake = KanjiEntry.builder()
                                .id(673L)
                                .characterText("畑")
                                .hanViet("-")
                                .meaning("ruộng cạn, nương rẫy (farm, field) (kokuji)")
                                .build();
                KanjiEntry kanSun = KanjiEntry.builder()
                                .id(2L)
                                .characterText("日")
                                .hanViet("NHẬT (Mặt trời, ngày)")
                                .meaning("Mặt trời, ban ngày")
                                .build();

                List<JlptTopicKanjiItem> items = List.of(
                                JlptTopicKanjiItem.builder().id(1L).topic(topic).kanjiEntry(kanGuan).displayOrder(1)
                                                .build(),
                                JlptTopicKanjiItem.builder().id(2L).topic(topic).kanjiEntry(kanOfficial).displayOrder(2)
                                                .build(),
                                JlptTopicKanjiItem.builder().id(3L).topic(topic).kanjiEntry(kanHatake).displayOrder(3)
                                                .build(),
                                JlptTopicKanjiItem.builder().id(4L).topic(topic).kanjiEntry(kanSun).displayOrder(4)
                                                .build());

                List<String> levelPool = List.of(
                                "QUAN (cửa ải, quan hệ)",
                                "QUAN (quan chức, cơ quan nhà nước)",
                                "Quốc tự (ruộng cạn, nương rẫy)",
                                "NHẬT (Mặt trời, ngày)");
                List<JlptQuizQuestionDto> questions = JlptQuizBuilder.buildKanjiQuestions(items, levelPool);
                assertEquals(4, questions.size());

                Map<String, JlptQuizQuestionDto> byKey = questions.stream()
                                .collect(Collectors.toMap(JlptQuizQuestionDto::getQuestionKey, q -> q));

                List<String> guanOptions = byKey.get("K-420").getOptions();
                assertEquals(4, guanOptions.size());
                assertEquals(4, guanOptions.stream().distinct().count());
                assertTrue(guanOptions.contains("QUAN (cửa ải, quan hệ)"));
                assertTrue(guanOptions.contains("QUAN (quan chức, cơ quan nhà nước)"));
                assertTrue(guanOptions.contains("Quốc tự (ruộng cạn, nương rẫy)"));
                assertTrue(guanOptions.contains("NHẬT (Mặt trời, ngày)"));

                List<JlptQuizQuestionFeedbackDto> feedback = JlptQuizBuilder.gradeKanjiAnswers(
                                List.of(
                                                new JlptQuizAnswerItemRequest("K-420", "QUAN (cửa ải, quan hệ)"),
                                                new JlptQuizAnswerItemRequest("K-673",
                                                                "Quốc tự (ruộng cạn, nương rẫy)")),
                                items);
                assertEquals(2, feedback.size());
                assertTrue(feedback.get(0).isCorrect());
                assertTrue(feedback.get(1).isCorrect());

                KanjiEntry kanBoth = KanjiEntry.builder()
                                .id(473L)
                                .characterText("両")
                                .hanViet("LƯỠNG, LƯỢNG")
                                .meaning("hai, cả hai (both, counter for carriages (e.g., in a train), two)")
                                .build();
                assertEquals("LƯỠNG, LƯỢNG (hai, cả hai)", JlptQuizBuilder.formatKanjiQuizAnswer(kanBoth));
        }

        @Test
        void buildKanjiQuestionsShouldSupportN2MixedLegacyAndCuratedKanjiWithoutDuplicates() {
                JlptTopic n2Topic = JlptTopic.builder()
                                .id(141L)
                                .code("N2_KANJI_01")
                                .jlptLevel("N2")
                                .skillType(JlptSkillType.KANJI)
                                .title("Chính trị, Nhà nước & Pháp quyền")
                                .build();

                KanjiEntry kanElephant = KanjiEntry.builder()
                                .id(248L)
                                .characterText("象")
                                .hanViet("TƯỢNG (Hình tượng, con voi)")
                                .meaning("Hình ảnh, hiện tượng, con voi.")
                                .build();
                KanjiEntry kanStatue = KanjiEntry.builder()
                                .id(252L)
                                .characterText("像")
                                .hanViet("TƯỢNG (Hình tượng, bức tượng)")
                                .meaning("Bức tượng, hình ảnh, tưởng tượng.")
                                .build();
                KanjiEntry kanOrder = KanjiEntry.builder()
                                .id(701L)
                                .characterText("律")
                                .hanViet("LUẬT")
                                .meaning("luật lệ, quy luật, nhịp điệu")
                                .build();
                KanjiEntry kanMeasure = JlptQuizBuilderTest.buildKanji(
                                702L, "憲", "HIẾN", "hiến pháp, pháp điển");

                List<JlptTopicKanjiItem> items = List.of(
                                JlptTopicKanjiItem.builder().id(11L).topic(n2Topic)
                                                .kanjiEntry(kanElephant).displayOrder(1).build(),
                                JlptTopicKanjiItem.builder().id(12L).topic(n2Topic)
                                                .kanjiEntry(kanStatue).displayOrder(2).build(),
                                JlptTopicKanjiItem.builder().id(13L).topic(n2Topic)
                                                .kanjiEntry(kanOrder).displayOrder(3).build(),
                                JlptTopicKanjiItem.builder().id(14L).topic(n2Topic)
                                                .kanjiEntry(kanMeasure).displayOrder(4).build());

                List<JlptQuizQuestionDto> questions = JlptQuizBuilder.buildKanjiQuestions(items, List.of());
                assertEquals(4, questions.size());
                for (JlptQuizQuestionDto q : questions) {
                        assertEquals(4, q.getOptions().size());
                        assertEquals(4, q.getOptions().stream().distinct().count());
                }
                assertEquals("LUẬT (luật lệ, quy luật)", JlptQuizBuilder.formatKanjiQuizAnswer(kanOrder));
                assertEquals("HIẾN (hiến pháp, pháp điển)", JlptQuizBuilder.formatKanjiQuizAnswer(kanMeasure));
        }

        @Test
        void buildKanjiQuestionsShouldSupportN1MixedLegacyAndCuratedKanjiWithoutDuplicates() {
                JlptTopic n1Topic = JlptTopic.builder()
                                .id(201L)
                                .code("N1_KANJI_01")
                                .jlptLevel("N1")
                                .skillType(JlptSkillType.KANJI)
                                .title("Triết học, Tư duy & Lập luận")
                                .build();

                KanjiEntry kanAmbiguous = KanjiEntry.builder()
                                .id(54L)
                                .characterText("曖")
                                .hanViet("ÁI (Mập mờ)")
                                .meaning("Tối tăm, mơ hồ, không rõ ràng.")
                                .build();
                KanjiEntry kanObscure = KanjiEntry.builder()
                                .id(55L)
                                .characterText("昧")
                                .hanViet("MUỘI (U ám, mơ hồ)")
                                .meaning("U mê, tăm tối, mập mờ.")
                                .build();
                KanjiEntry kanManifest = JlptQuizBuilderTest.buildKanji(
                                1101L, "顕", "HIỂN", "rõ rệt, hiển hiện");
                KanjiEntry kanEntangle = JlptQuizBuilderTest.buildKanji(
                                1102L, "葛", "CÁT", "sắn dây, rắc rối giằng xé");

                List<JlptTopicKanjiItem> items = List.of(
                                JlptTopicKanjiItem.builder().id(21L).topic(n1Topic)
                                                .kanjiEntry(kanAmbiguous).displayOrder(1).build(),
                                JlptTopicKanjiItem.builder().id(22L).topic(n1Topic)
                                                .kanjiEntry(kanObscure).displayOrder(2).build(),
                                JlptTopicKanjiItem.builder().id(23L).topic(n1Topic)
                                                .kanjiEntry(kanManifest).displayOrder(3).build(),
                                JlptTopicKanjiItem.builder().id(24L).topic(n1Topic)
                                                .kanjiEntry(kanEntangle).displayOrder(4).build());

                List<JlptQuizQuestionDto> questions = JlptQuizBuilder.buildKanjiQuestions(
                                items,
                                List.of("HIỂN (rõ rệt, hiển hiện)"));
                assertEquals(4, questions.size());
                for (JlptQuizQuestionDto q : questions) {
                        assertEquals(4, q.getOptions().size());
                        assertEquals(4, q.getOptions().stream().distinct().count());
                }
                assertEquals("HIỂN (rõ rệt, hiển hiện)", JlptQuizBuilder.formatKanjiQuizAnswer(kanManifest));
                assertEquals("CÁT (sắn dây, rắc rối giằng xé)", JlptQuizBuilder.formatKanjiQuizAnswer(kanEntangle));
        }

        @Test
        void buildVocabQuestionsShouldMergeLevelPoolAndFallbackToTopicItems() {
                JlptTopic topic = JlptTopic.builder()
                                .id(1L)
                                .code("N5_VOCAB_01")
                                .jlptLevel("N5")
                                .skillType(JlptSkillType.VOCAB)
                                .title("Động từ")
                                .build();
                com.jpdictionary.dictionary.entity.DictionaryEntry e1 = buildVocabEntry(1L, "食べる", "たべる");
                com.jpdictionary.dictionary.entity.DictionaryEntry e2 = buildVocabEntry(2L, "飲む", "のむ");
                com.jpdictionary.dictionary.entity.DictionaryEntry e3 = buildVocabEntry(3L, "行く", "いく");
                com.jpdictionary.dictionary.entity.DictionaryEntry e4 = buildVocabEntry(4L, "来る", "くる");

                List<com.jpdictionary.jlpt.entity.JlptTopicVocabItem> items = List.of(
                                buildVocabItem(1L, topic, e1, "ăn"),
                                buildVocabItem(2L, topic, e2, "uống"),
                                buildVocabItem(3L, topic, e3, "đi"),
                                buildVocabItem(4L, topic, e4, "đến"));

                List<JlptQuizQuestionDto> fromFallback = JlptQuizBuilder.buildVocabQuestions(
                                items, List.of("  ăn  ", ""));
                assertEquals(4, fromFallback.size());
                for (JlptQuizQuestionDto q : fromFallback) {
                        assertEquals(4, q.getOptions().size());
                        assertEquals(4, q.getOptions().stream().distinct().count());
                }

                List<JlptQuizQuestionDto> fromPool = JlptQuizBuilder.buildVocabQuestions(
                                List.of(items.get(0)), List.of("ngủ", "chạy", "đọc", "ăn"));
                assertEquals(1, fromPool.size());
                assertEquals(4, fromPool.get(0).getOptions().size());
                assertEquals(4, fromPool.get(0).getOptions().stream().distinct().count());
                assertTrue(fromPool.get(0).getOptions().contains("ăn"));
        }

        private static com.jpdictionary.dictionary.entity.DictionaryEntry buildVocabEntry(
                        Long id, String written, String reading) {
                com.jpdictionary.dictionary.entity.DictionaryEntry entry =
                                com.jpdictionary.dictionary.entity.DictionaryEntry.builder().id(id).build();
                entry.setForms(List.of(com.jpdictionary.dictionary.entity.DictionaryForm.builder()
                                .entry(entry).writtenForm(written).isPrimary(true).displayOrder(1).build()));
                entry.setReadings(List.of(com.jpdictionary.dictionary.entity.DictionaryReading.builder()
                                .entry(entry).reading(reading).isPrimary(true).displayOrder(1).build()));
                return entry;
        }

        private static com.jpdictionary.jlpt.entity.JlptTopicVocabItem buildVocabItem(
                        Long id,
                        JlptTopic topic,
                        com.jpdictionary.dictionary.entity.DictionaryEntry entry,
                        String meaning) {
                return com.jpdictionary.jlpt.entity.JlptTopicVocabItem.builder()
                                .id(id)
                                .topic(topic)
                                .dictionaryEntry(entry)
                                .coreMeaningVi(meaning)
                                .displayOrder(id.intValue())
                                .build();
        }

        private static KanjiEntry buildKanji(Long id, String ch, String hv, String meaning) {
                return KanjiEntry.builder()
                                .id(id)
                                .characterText(ch)
                                .hanViet(hv)
                                .meaning(meaning)
                                .build();
        }
}
