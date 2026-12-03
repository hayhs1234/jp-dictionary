package com.jpdictionary.jlpt.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.enums.Role;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.dictionary.entity.DictionaryForm;
import com.jpdictionary.dictionary.entity.DictionaryReading;
import com.jpdictionary.dictionary.entity.DictionarySense;
import com.jpdictionary.dictionary.entity.ExampleSentence;
import com.jpdictionary.dictionary.entity.ExampleTranslation;
import com.jpdictionary.dictionary.entity.KanjiEntry;
import com.jpdictionary.dictionary.entity.SenseGloss;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.jlpt.dto.JlptItemProgressDto;
import com.jpdictionary.jlpt.dto.JlptLevelDetailDto;
import com.jpdictionary.jlpt.dto.JlptLevelOverviewDto;
import com.jpdictionary.jlpt.dto.JlptQuizAnswerItemRequest;
import com.jpdictionary.jlpt.dto.JlptQuizQuestionDto;
import com.jpdictionary.jlpt.dto.JlptQuizResultDto;
import com.jpdictionary.jlpt.dto.JlptTopicDetailDto;
import com.jpdictionary.jlpt.dto.JlptTopicQuizDto;
import com.jpdictionary.jlpt.dto.SaveTopicToFlashcardRequest;
import com.jpdictionary.jlpt.dto.SaveTopicToFlashcardResponse;
import com.jpdictionary.jlpt.dto.SubmitJlptQuizRequest;
import com.jpdictionary.jlpt.dto.UpdateItemProgressRequest;
import com.jpdictionary.jlpt.entity.JlptGrammarExample;
import com.jpdictionary.jlpt.entity.JlptGrammarPoint;
import com.jpdictionary.jlpt.entity.JlptQuizQuestion;
import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.entity.JlptTopicKanjiItem;
import com.jpdictionary.jlpt.entity.JlptTopicVocabItem;
import com.jpdictionary.jlpt.entity.UserJlptItemProgress;
import com.jpdictionary.jlpt.entity.UserJlptTopicQuizResult;
import com.jpdictionary.jlpt.enums.JlptProgressStatus;
import com.jpdictionary.jlpt.enums.JlptSkillType;
import com.jpdictionary.jlpt.repository.JlptGrammarPointRepository;
import com.jpdictionary.jlpt.repository.JlptQuizQuestionRepository;
import com.jpdictionary.jlpt.repository.JlptTopicItemProjection;
import com.jpdictionary.jlpt.repository.JlptTopicKanjiItemRepository;
import com.jpdictionary.jlpt.repository.JlptTopicRepository;
import com.jpdictionary.jlpt.repository.JlptTopicVocabItemRepository;
import com.jpdictionary.jlpt.repository.UserJlptItemProgressRepository;
import com.jpdictionary.jlpt.repository.UserJlptTopicQuizResultRepository;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.security.access.AccessDeniedException;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class JlptRoadmapServiceImplTest {

    @Mock
    private JlptTopicRepository topicRepository;

    @Mock
    private JlptTopicVocabItemRepository vocabItemRepository;

    @Mock
    private JlptTopicKanjiItemRepository kanjiItemRepository;

    @Mock
    private JlptGrammarPointRepository grammarPointRepository;

    @Mock
    private JlptQuizQuestionRepository quizQuestionRepository;

    @Mock
    private UserJlptItemProgressRepository itemProgressRepository;

    @Mock
    private UserJlptTopicQuizResultRepository quizResultRepository;

    @Mock
    private UserRepository userRepository;

    @Mock
    private DeckRepository deckRepository;

    @Mock
    private FlashcardRepository flashcardRepository;

    @InjectMocks
    private JlptRoadmapServiceImpl jlptRoadmapService;

    private User learner;
    private JlptTopic vocabTopic;
    private JlptTopic kanjiTopic;
    private JlptTopic grammarTopic;
    private DictionaryEntry entryEat;
    private DictionaryEntry entryDrink;
    private DictionaryEntry entryGo;
    private DictionaryEntry entryCome;
    private KanjiEntry kanjiSun;
    private JlptGrammarPoint grammarPoint;

    @BeforeEach
    void setUp() {
        learner = User.builder()
                .id(1L)
                .username("komorebi_user")
                .email("user@komorebi.jp")
                .displayName("Minh Anh")
                .role(Role.USER)
                .active(true)
                .build();

        vocabTopic = JlptTopic.builder()
                .id(1L)
                .code("N5_VOCAB_01")
                .jlptLevel("N5")
                .skillType(JlptSkillType.VOCAB)
                .title("Chào hỏi & Giao tiếp")
                .description("Từ vựng giao tiếp nền tảng")
                .displayOrder(1)
                .estimatedMinutes(15)
                .published(true)
                .build();

        kanjiTopic = JlptTopic.builder()
                .id(11L)
                .code("N5_KANJI_01")
                .jlptLevel("N5")
                .skillType(JlptSkillType.KANJI)
                .title("Thời gian & Lịch")
                .description("Nhóm Kanji chỉ ngày tháng")
                .displayOrder(1)
                .estimatedMinutes(15)
                .published(true)
                .build();

        grammarTopic = JlptTopic.builder()
                .id(21L)
                .code("N5_GRAMMAR_01")
                .jlptLevel("N5")
                .skillType(JlptSkillType.GRAMMAR)
                .title("Cấu trúc câu cơ bản")
                .description("Mẫu câu danh từ N5")
                .displayOrder(1)
                .estimatedMinutes(20)
                .published(true)
                .build();

        entryEat = createSampleEntry(1L, "食べる", "たべる", "taberu", "2", "ăn", "毎朝パンを食べます。");
        entryDrink = createSampleEntry(2L, "飲む", "のむ", "nomu", "1", "uống", "お茶を飲みます。");
        entryGo = createSampleEntry(3L, "行く", "いく", "iku", "0", "đi", "学校へ行きます。");
        entryCome = createSampleEntry(4L, "来る", "くる", "kuru", "1", "đến", "友達が来ます。");

        kanjiSun = KanjiEntry.builder()
                .id(2L)
                .characterText("日")
                .strokeCount(4)
                .jlptLevel("N5")
                .hanViet("NHẬT (Mặt trời, ngày)")
                .onReadings("ニチ, ジツ")
                .kunReadings("ひ, -び")
                .meaning("Mặt trời, ban ngày")
                .radicals("日")
                .build();

        grammarPoint = JlptGrammarPoint.builder()
                .id(1L)
                .topic(grammarTopic)
                .code("N5_GR_WA_DESU")
                .jlptLevel("N5")
                .pattern("N1 は N2 です")
                .structure("Danh từ 1 + は + Danh từ 2 + です")
                .meaning("N1 là N2")
                .explanation("Mẫu câu giới thiệu cơ bản.")
                .commonMistakes("は đọc là wa.")
                .displayOrder(1)
                .examples(List.of(
                        JlptGrammarExample.builder()
                                .id(10L)
                                .japaneseText("私は学生です。")
                                .readingText("わたしはがくせいです。")
                                .vietnameseTranslation("Tôi là sinh viên.")
                                .displayOrder(1)
                                .build()
                ))
                .build();
    }

    @Test
    void getRoadmapOverviewShouldReturnAllFiveLevelsWithN5AvailableAndProgress() {
        when(topicRepository.findAllByPublishedTrueOrderByDisplayOrderAscIdAsc())
                .thenReturn(List.of(vocabTopic, kanjiTopic, grammarTopic));
        when(vocabItemRepository.findTopicItemPairsByLevel("N5"))
                .thenReturn(List.of(pair(1L, 1L), pair(1L, 2L)));
        when(kanjiItemRepository.findTopicItemPairsByLevel("N5"))
                .thenReturn(List.of(pair(11L, 2L)));
        when(grammarPointRepository.findTopicItemPairsByLevel("N5"))
                .thenReturn(List.of(pair(21L, 1L)));

        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        when(itemProgressRepository.findAllByUserId(1L)).thenReturn(List.of(
                UserJlptItemProgress.builder()
                        .user(learner).itemType(JlptSkillType.VOCAB).itemId(1L)
                        .status(JlptProgressStatus.LEARNED).build(),
                UserJlptItemProgress.builder()
                        .user(learner).itemType(JlptSkillType.KANJI).itemId(2L)
                        .status(JlptProgressStatus.LEARNED).build()
        ));
        when(quizResultRepository.findAllByUserId(1L)).thenReturn(List.of());

        List<JlptLevelOverviewDto> overview = jlptRoadmapService.getRoadmapOverview("user@komorebi.jp");

        assertEquals(5, overview.size());
        JlptLevelOverviewDto n5 = overview.get(0);
        assertEquals("N5", n5.getLevel());
        assertTrue(n5.isAvailable());
        assertEquals(2, n5.getTotalVocab());
        assertEquals(1, n5.getLearnedVocab());
        assertEquals(1, n5.getTotalKanji());
        assertEquals(1, n5.getLearnedKanji());
        assertEquals(1, n5.getTotalGrammar());
        assertEquals(0, n5.getLearnedGrammar());
        assertEquals(50, n5.getCompletionPercent());
        assertNotNull(n5.getRecommendedNextTopic());
        assertEquals(1L, n5.getRecommendedNextTopic().getId());

        JlptLevelOverviewDto n4 = overview.get(1);
        assertEquals("N4", n4.getLevel());
        assertFalse(n4.isAvailable());
    }

    @Test
    void getLevelDetailShouldReturnUnavailableForN4AndThrowForUnknownLevel() {
        when(topicRepository.findAllByJlptLevelAndPublishedTrueOrderBySkillTypeAscDisplayOrderAscIdAsc("N4"))
                .thenReturn(List.of());

        JlptLevelDetailDto n4Detail = jlptRoadmapService.getLevelDetail("n4", null);
        assertEquals("N4", n4Detail.getLevel());
        assertFalse(n4Detail.isAvailable());
        assertTrue(n4Detail.getVocabTopics().isEmpty());

        assertThrows(ResourceNotFoundException.class, () -> jlptRoadmapService.getLevelDetail("N9", null));
    }

    @Test
    void getTopicDetailShouldReturnCuratedVocabItemsWithUserLearnedFlag() {
        when(topicRepository.findByIdAndPublishedTrue(1L)).thenReturn(Optional.of(vocabTopic));
        when(vocabItemRepository.findAllWithEntryByTopicId(1L)).thenReturn(List.of(
                JlptTopicVocabItem.builder()
                        .id(101L)
                        .topic(vocabTopic)
                        .dictionaryEntry(entryEat)
                        .displayOrder(1)
                        .coreMeaningVi("ăn cơm")
                        .usageNote("Động từ nhóm 2")
                        .build()
        ));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        when(itemProgressRepository.findAllByUserIdAndItemType(1L, JlptSkillType.VOCAB))
                .thenReturn(List.of(
                        UserJlptItemProgress.builder()
                                .user(learner)
                                .itemType(JlptSkillType.VOCAB)
                                .itemId(1L)
                                .status(JlptProgressStatus.LEARNED)
                                .build()
                ));
        when(quizResultRepository.findByUserIdAndTopicId(1L, 1L)).thenReturn(Optional.empty());

        JlptTopicDetailDto detail = jlptRoadmapService.getTopicDetail(1L, "user@komorebi.jp");

        assertEquals("N5_VOCAB_01", detail.getTopic().getCode());
        assertEquals(1, detail.getVocabItems().size());
        assertEquals("ăn cơm", detail.getVocabItems().get(0).getCoreMeaningVi());
        assertEquals("食べる", detail.getVocabItems().get(0).getWrittenForm());
        assertTrue(detail.getVocabItems().get(0).isLearned());
    }

    @Test
    void getTopicQuizShouldGenerateFourDistinctOptionsForVocabTopic() {
        when(topicRepository.findByIdAndPublishedTrue(1L)).thenReturn(Optional.of(vocabTopic));
        List<JlptTopicVocabItem> topicItems = List.of(
                JlptTopicVocabItem.builder().id(101L).topic(vocabTopic).dictionaryEntry(entryEat)
                        .coreMeaningVi("ăn").displayOrder(1).build(),
                JlptTopicVocabItem.builder().id(102L).topic(vocabTopic).dictionaryEntry(entryDrink)
                        .coreMeaningVi("uống").displayOrder(2).build(),
                JlptTopicVocabItem.builder().id(103L).topic(vocabTopic).dictionaryEntry(entryGo)
                        .coreMeaningVi("đi").displayOrder(3).build(),
                JlptTopicVocabItem.builder().id(104L).topic(vocabTopic).dictionaryEntry(entryCome)
                        .coreMeaningVi("đến").displayOrder(4).build()
        );
        when(vocabItemRepository.findAllWithEntryByTopicId(1L)).thenReturn(topicItems);
        when(vocabItemRepository.findAllWithEntryByLevel("N5")).thenReturn(topicItems);

        JlptTopicQuizDto quiz = jlptRoadmapService.getTopicQuiz(1L);

        assertEquals(4, quiz.getQuestions().size());
        for (JlptQuizQuestionDto question : quiz.getQuestions()) {
            assertEquals(4, question.getOptions().size());
            assertEquals(4, question.getOptions().stream().distinct().count());
        }
    }

    @Test
    void submitTopicQuizShouldGradeGrammarQuestionsAndPersistBestScore() {
        when(topicRepository.findByIdAndPublishedTrue(21L)).thenReturn(Optional.of(grammarTopic));
        JlptQuizQuestion q1 = JlptQuizQuestion.builder()
                .id(501L).topic(grammarTopic)
                .questionText("わたし（　）学生です。")
                .optionA("は").optionB("を").optionC("へ").optionD("で")
                .correctOption((byte) 0).explanation("Dùng は đánh dấu chủ đề.")
                .displayOrder(1).build();
        JlptQuizQuestion q2 = JlptQuizQuestion.builder()
                .id(502L).topic(grammarTopic)
                .questionText("これ（　）本です。")
                .optionA("を").optionB("は").optionC("に").optionD("で")
                .correctOption((byte) 1).explanation("Dùng は.")
                .displayOrder(2).build();
        when(quizQuestionRepository.findAllByTopicIdOrderByDisplayOrderAscIdAsc(21L)).thenReturn(List.of(q1, q2));
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        when(quizResultRepository.findByUserIdAndTopicId(1L, 21L)).thenReturn(Optional.of(
                UserJlptTopicQuizResult.builder()
                        .id(9L).user(learner).topic(grammarTopic)
                        .bestScore(1).totalQuestions(2).passed(false)
                        .lastAttemptedAt(LocalDateTime.now().minusDays(1))
                        .build()
        ));

        SubmitJlptQuizRequest req = SubmitJlptQuizRequest.builder()
                .answers(List.of(
                        new JlptQuizAnswerItemRequest("G-501", "は"),
                        new JlptQuizAnswerItemRequest("G-502", "は")
                ))
                .build();

        JlptQuizResultDto result = jlptRoadmapService.submitTopicQuiz(21L, req, "user@komorebi.jp");

        assertEquals(2, result.getScore());
        assertEquals(100, result.getScorePercent());
        assertTrue(result.isPassed());
        assertTrue(result.isPersisted());

        ArgumentCaptor<UserJlptTopicQuizResult> captor = ArgumentCaptor.forClass(UserJlptTopicQuizResult.class);
        verify(quizResultRepository).save(captor.capture());
        assertEquals(2, captor.getValue().getBestScore());
        assertTrue(captor.getValue().isPassed());
    }

    @Test
    void updateItemProgressShouldSaveOrResetProgress() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        UserJlptItemProgress existing = UserJlptItemProgress.builder()
                .id(77L)
                .user(learner)
                .itemType(JlptSkillType.VOCAB)
                .itemId(1L)
                .status(JlptProgressStatus.LEARNING)
                .build();
        when(itemProgressRepository.findByUserIdAndItemTypeAndItemId(1L, JlptSkillType.VOCAB, 1L))
                .thenReturn(Optional.of(existing));

        JlptItemProgressDto updated = jlptRoadmapService.updateItemProgress(
                "user@komorebi.jp",
                new UpdateItemProgressRequest(JlptSkillType.VOCAB, 1L, "LEARNED")
        );
        assertTrue(updated.isLearned());
        assertEquals("LEARNED", updated.getStatus());
        verify(itemProgressRepository).save(existing);

        JlptItemProgressDto reset = jlptRoadmapService.updateItemProgress(
                "user@komorebi.jp",
                new UpdateItemProgressRequest(JlptSkillType.VOCAB, 1L, "RESET")
        );
        assertFalse(reset.isLearned());
        assertNull(reset.getStatus());
        verify(itemProgressRepository).delete(existing);
    }

    @Test
    void saveTopicToFlashcardDeckShouldCreateDeckAndSkipDuplicates() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        when(topicRepository.findByIdAndPublishedTrue(1L)).thenReturn(Optional.of(vocabTopic));
        when(vocabItemRepository.findAllWithEntryByTopicId(1L)).thenReturn(List.of(
                JlptTopicVocabItem.builder().id(101L).topic(vocabTopic).dictionaryEntry(entryEat).build(),
                JlptTopicVocabItem.builder().id(102L).topic(vocabTopic).dictionaryEntry(entryDrink).build()
        ));

        Deck newDeck = Deck.builder().id(88L).user(learner).name("JLPT N5 • Chào hỏi & Giao tiếp").build();
        when(deckRepository.existsByUserIdAndNameIgnoreCase(1L, "JLPT N5 • Chào hỏi & Giao tiếp"))
                .thenReturn(false);
        when(deckRepository.save(any(Deck.class))).thenReturn(newDeck);
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(88L)).thenReturn(List.of());

        SaveTopicToFlashcardResponse response = jlptRoadmapService.saveTopicToFlashcardDeck(
                "user@komorebi.jp",
                1L,
                new SaveTopicToFlashcardRequest()
        );

        assertEquals(88L, response.getDeckId());
        assertTrue(response.isCreatedNewDeck());
        assertEquals(2, response.getAddedCount());
        assertEquals(0, response.getSkippedCount());
        verify(flashcardRepository).saveAll(any());
    }

    @Test
    void saveTopicToFlashcardDeckShouldRejectNonVocabTopicAndUnownedTargetDeck() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        when(topicRepository.findByIdAndPublishedTrue(11L)).thenReturn(Optional.of(kanjiTopic));

        assertThrows(BadRequestException.class, () ->
                jlptRoadmapService.saveTopicToFlashcardDeck("user@komorebi.jp", 11L, null));

        User someoneElse = User.builder().id(99L).username("other").build();
        Deck otherDeck = Deck.builder().id(50L).user(someoneElse).name("Other Deck").build();
        when(topicRepository.findByIdAndPublishedTrue(1L)).thenReturn(Optional.of(vocabTopic));
        when(vocabItemRepository.findAllWithEntryByTopicId(1L)).thenReturn(List.of(
                JlptTopicVocabItem.builder().id(101L).topic(vocabTopic).dictionaryEntry(entryEat).build()
        ));
        when(deckRepository.findById(50L)).thenReturn(Optional.of(otherDeck));

        assertThrows(AccessDeniedException.class, () ->
                jlptRoadmapService.saveTopicToFlashcardDeck(
                        "user@komorebi.jp",
                        1L,
                        SaveTopicToFlashcardRequest.builder().targetDeckId(50L).build()
                ));
    }

    @Test
    void saveTopicToFlashcardDeckShouldAppendToExistingOwnedDeckAndSkipExistingCard() {
        when(userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase("user@komorebi.jp", "user@komorebi.jp"))
                .thenReturn(Optional.of(learner));
        when(topicRepository.findByIdAndPublishedTrue(1L)).thenReturn(Optional.of(vocabTopic));
        when(vocabItemRepository.findAllWithEntryByTopicId(1L)).thenReturn(List.of(
                JlptTopicVocabItem.builder().id(101L).topic(vocabTopic).dictionaryEntry(entryEat).build(),
                JlptTopicVocabItem.builder().id(102L).topic(vocabTopic).dictionaryEntry(entryDrink).build()
        ));
        Deck ownedDeck = Deck.builder().id(30L).user(learner).name("My N5 Deck").build();
        when(deckRepository.findById(30L)).thenReturn(Optional.of(ownedDeck));
        when(flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(30L)).thenReturn(List.of(
                Flashcard.builder().id(1L).deck(ownedDeck).dictionaryEntry(entryEat).build()
        ));

        SaveTopicToFlashcardResponse response = jlptRoadmapService.saveTopicToFlashcardDeck(
                "user@komorebi.jp",
                1L,
                SaveTopicToFlashcardRequest.builder().targetDeckId(30L).build()
        );

        assertFalse(response.isCreatedNewDeck());
        assertEquals(1, response.getAddedCount());
        assertEquals(1, response.getSkippedCount());
    }

    private JlptTopicItemProjection pair(Long topicId, Long itemId) {
        return new JlptTopicItemProjection() {
            @Override
            public Long getTopicId() {
                return topicId;
            }

            @Override
            public Long getItemId() {
                return itemId;
            }
        };
    }

    private DictionaryEntry createSampleEntry(
            Long id,
            String kanji,
            String reading,
            String romaji,
            String pitch,
            String meaningVi,
            String exampleJp
    ) {
        DictionaryEntry entry = DictionaryEntry.builder().id(id).jlptLevel((byte) 5).build();
        entry.setForms(List.of(
                DictionaryForm.builder().entry(entry).writtenForm(kanji).isPrimary(true).displayOrder(1).build()
        ));
        entry.setReadings(List.of(
                DictionaryReading.builder()
                        .entry(entry).reading(reading).romaji(romaji).pitchAccent(pitch)
                        .isPrimary(true).displayOrder(1).build()
        ));
        DictionarySense sense = DictionarySense.builder()
                .entry(entry).senseOrder(1).partOfSpeech("v1 (Động từ)").build();
        sense.setGlosses(List.of(
                SenseGloss.builder().sense(sense).languageCode("vi").meaning(meaningVi).displayOrder(1).build()
        ));
        entry.setSenses(List.of(sense));
        ExampleSentence example = ExampleSentence.builder()
                .entry(entry).japaneseText(exampleJp).reading(reading).build();
        example.setTranslations(List.of(
                ExampleTranslation.builder()
                        .exampleSentence(example).languageCode("vi").translatedText("Ví dụ " + meaningVi).build()
        ));
        entry.setExamples(List.of(example));
        return entry;
    }
}
