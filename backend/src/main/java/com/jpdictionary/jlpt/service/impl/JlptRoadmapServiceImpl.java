package com.jpdictionary.jlpt.service.impl;

import com.jpdictionary.auth.entity.User;
import com.jpdictionary.auth.repository.UserRepository;
import com.jpdictionary.common.exception.BadRequestException;
import com.jpdictionary.common.exception.ResourceNotFoundException;
import com.jpdictionary.dictionary.entity.DictionaryEntry;
import com.jpdictionary.flashcard.entity.Deck;
import com.jpdictionary.flashcard.entity.Flashcard;
import com.jpdictionary.flashcard.enums.FlashcardType;
import com.jpdictionary.flashcard.repository.DeckRepository;
import com.jpdictionary.flashcard.repository.FlashcardRepository;
import com.jpdictionary.jlpt.dto.JlptGrammarItemDto;
import com.jpdictionary.jlpt.dto.JlptItemProgressDto;
import com.jpdictionary.jlpt.dto.JlptKanjiItemDto;
import com.jpdictionary.jlpt.dto.JlptLevelDetailDto;
import com.jpdictionary.jlpt.dto.JlptLevelOverviewDto;
import com.jpdictionary.jlpt.dto.JlptQuizQuestionDto;
import com.jpdictionary.jlpt.dto.JlptQuizQuestionFeedbackDto;
import com.jpdictionary.jlpt.dto.JlptQuizResultDto;
import com.jpdictionary.jlpt.dto.JlptTopicDetailDto;
import com.jpdictionary.jlpt.dto.JlptTopicQuizDto;
import com.jpdictionary.jlpt.dto.JlptTopicSummaryDto;
import com.jpdictionary.jlpt.dto.JlptVocabItemDto;
import com.jpdictionary.jlpt.dto.SaveTopicToFlashcardRequest;
import com.jpdictionary.jlpt.dto.SaveTopicToFlashcardResponse;
import com.jpdictionary.jlpt.dto.SubmitJlptQuizRequest;
import com.jpdictionary.jlpt.dto.UpdateItemProgressRequest;
import com.jpdictionary.jlpt.entity.JlptGrammarPoint;
import com.jpdictionary.jlpt.entity.JlptTopic;
import com.jpdictionary.jlpt.entity.JlptTopicKanjiItem;
import com.jpdictionary.jlpt.entity.JlptTopicVocabItem;
import com.jpdictionary.jlpt.entity.UserJlptItemProgress;
import com.jpdictionary.jlpt.entity.UserJlptTopicQuizResult;
import com.jpdictionary.jlpt.enums.JlptLevel;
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
import com.jpdictionary.jlpt.service.JlptRoadmapService;
import lombok.RequiredArgsConstructor;
import org.springframework.security.access.AccessDeniedException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.EnumMap;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class JlptRoadmapServiceImpl implements JlptRoadmapService {

    private static final BigDecimal DEFAULT_EASE_FACTOR = new BigDecimal("2.50");
    private static final String RESET_STATUS = "RESET";

    private final JlptTopicRepository topicRepository;
    private final JlptTopicVocabItemRepository vocabItemRepository;
    private final JlptTopicKanjiItemRepository kanjiItemRepository;
    private final JlptGrammarPointRepository grammarPointRepository;
    private final JlptQuizQuestionRepository quizQuestionRepository;
    private final UserJlptItemProgressRepository itemProgressRepository;
    private final UserJlptTopicQuizResultRepository quizResultRepository;
    private final UserRepository userRepository;
    private final DeckRepository deckRepository;
    private final FlashcardRepository flashcardRepository;

    @Override
    @Transactional(readOnly = true)
    public List<JlptLevelOverviewDto> getRoadmapOverview(String userIdentifier) {
        List<JlptTopic> allTopics = topicRepository.findAllByPublishedTrueOrderByDisplayOrderAscIdAsc();
        Map<String, List<JlptTopic>> topicsByLevel = allTopics.stream()
                .collect(Collectors.groupingBy(JlptTopic::getJlptLevel));

        UserProgressSnapshot snapshot = loadUserProgressSnapshot(userIdentifier);
        List<JlptLevelOverviewDto> overviews = new ArrayList<>(JlptLevel.values().length);

        for (JlptLevel level : JlptLevel.values()) {
            List<JlptTopic> levelTopics = topicsByLevel.getOrDefault(level.getCode(), Collections.emptyList());
            overviews.add(buildLevelOverview(level, levelTopics, snapshot));
        }
        return overviews;
    }

    @Override
    @Transactional(readOnly = true)
    public JlptLevelDetailDto getLevelDetail(String levelCode, String userIdentifier) {
        JlptLevel level = JlptLevel.fromCode(levelCode);
        if (level == null) {
            throw new ResourceNotFoundException("Không tìm thấy cấp độ JLPT: " + levelCode);
        }

        List<JlptTopic> topics = topicRepository
                .findAllByJlptLevelAndPublishedTrueOrderBySkillTypeAscDisplayOrderAscIdAsc(level.getCode());
        if (topics.isEmpty()) {
            return JlptLevelDetailDto.builder()
                    .level(level.getCode())
                    .title(level.getTitle())
                    .description(level.getDescription())
                    .available(false)
                    .vocabTopics(Collections.emptyList())
                    .kanjiTopics(Collections.emptyList())
                    .grammarTopics(Collections.emptyList())
                    .build();
        }

        UserProgressSnapshot snapshot = loadUserProgressSnapshot(userIdentifier);
        LevelTopicBuckets buckets = buildLevelTopicBuckets(level.getCode(), topics, snapshot);

        return JlptLevelDetailDto.builder()
                .level(level.getCode())
                .title(level.getTitle())
                .description(level.getDescription())
                .available(true)
                .totalVocab(buckets.totalVocab)
                .learnedVocab(buckets.learnedVocab)
                .totalKanji(buckets.totalKanji)
                .learnedKanji(buckets.learnedKanji)
                .totalGrammar(buckets.totalGrammar)
                .learnedGrammar(buckets.learnedGrammar)
                .completionPercent(computePercent(
                        buckets.learnedVocab + buckets.learnedKanji + buckets.learnedGrammar,
                        buckets.totalVocab + buckets.totalKanji + buckets.totalGrammar
                ))
                .recommendedNextTopic(buckets.resolveRecommendedNextTopic())
                .vocabTopics(buckets.vocabTopics)
                .kanjiTopics(buckets.kanjiTopics)
                .grammarTopics(buckets.grammarTopics)
                .build();
    }

    @Override
    @Transactional(readOnly = true)
    public JlptTopicDetailDto getTopicDetail(Long topicId, String userIdentifier) {
        JlptTopic topic = resolveTopic(topicId);
        User user = resolveOptionalUser(userIdentifier);
        Map<Long, JlptProgressStatus> itemStatusMap = loadStatusMapForSkill(user, topic.getSkillType());
        UserJlptTopicQuizResult quizResult = user == null
                ? null
                : quizResultRepository.findByUserIdAndTopicId(user.getId(), topic.getId()).orElse(null);

        if (topic.getSkillType() == JlptSkillType.VOCAB) {
            return buildVocabTopicDetail(topic, itemStatusMap, quizResult);
        }
        if (topic.getSkillType() == JlptSkillType.KANJI) {
            return buildKanjiTopicDetail(topic, itemStatusMap, quizResult);
        }
        return buildGrammarTopicDetail(topic, itemStatusMap, quizResult);
    }

    @Override
    @Transactional(readOnly = true)
    public JlptTopicQuizDto getTopicQuiz(Long topicId) {
        JlptTopic topic = resolveTopic(topicId);
        List<JlptQuizQuestionDto> questions;
        if (topic.getSkillType() == JlptSkillType.GRAMMAR) {
            questions = JlptQuizBuilder.buildGrammarQuestions(
                    quizQuestionRepository.findAllByTopicIdOrderByDisplayOrderAscIdAsc(topicId)
            );
        } else if (topic.getSkillType() == JlptSkillType.VOCAB) {
            questions = JlptQuizBuilder.buildVocabQuestions(
                    vocabItemRepository.findAllWithEntryByTopicId(topicId),
                    vocabItemRepository.findAllWithEntryByLevel(topic.getJlptLevel())
            );
        } else {
            questions = JlptQuizBuilder.buildKanjiQuestions(
                    kanjiItemRepository.findAllWithKanjiByTopicId(topicId),
                    kanjiItemRepository.findAllWithKanjiByLevel(topic.getJlptLevel())
            );
        }

        return JlptTopicQuizDto.builder()
                .topicId(topic.getId())
                .topicTitle(topic.getTitle())
                .jlptLevel(topic.getJlptLevel())
                .skillType(topic.getSkillType().name())
                .passThresholdPercent(JlptQuizBuilder.PASS_THRESHOLD_PERCENT)
                .questions(questions)
                .build();
    }

    @Override
    @Transactional
    public JlptQuizResultDto submitTopicQuiz(
            Long topicId,
            SubmitJlptQuizRequest request,
            String userIdentifier
    ) {
        JlptTopic topic = resolveTopic(topicId);
        List<JlptQuizQuestionFeedbackDto> feedback = gradeTopicAnswers(topic, request);
        if (feedback.isEmpty()) {
            throw new BadRequestException("Không có câu trả lời hợp lệ cho bài kiểm tra này");
        }

        int score = (int) feedback.stream().filter(JlptQuizQuestionFeedbackDto::isCorrect).count();
        int total = feedback.size();
        int scorePercent = computePercent(score, total);
        boolean passed = scorePercent >= JlptQuizBuilder.PASS_THRESHOLD_PERCENT;

        User user = resolveOptionalUser(userIdentifier);
        boolean persisted = false;
        if (user != null) {
            persistQuizResult(user, topic, score, total, passed);
            persisted = true;
        }

        return JlptQuizResultDto.builder()
                .topicId(topic.getId())
                .score(score)
                .totalQuestions(total)
                .scorePercent(scorePercent)
                .passed(passed)
                .persisted(persisted)
                .feedback(feedback)
                .build();
    }

    @Override
    @Transactional
    public JlptItemProgressDto updateItemProgress(String userIdentifier, UpdateItemProgressRequest request) {
        User user = resolveRequiredUser(userIdentifier);
        validateItemExists(request.getItemType(), request.getItemId());
        String rawStatus = request.getStatus().trim().toUpperCase(Locale.ROOT);

        var existingOpt = itemProgressRepository.findByUserIdAndItemTypeAndItemId(
                user.getId(),
                request.getItemType(),
                request.getItemId()
        );

        if (RESET_STATUS.equals(rawStatus)) {
            existingOpt.ifPresent(itemProgressRepository::delete);
            return JlptItemProgressDto.builder()
                    .itemType(request.getItemType().name())
                    .itemId(request.getItemId())
                    .status(null)
                    .learned(false)
                    .build();
        }

        JlptProgressStatus targetStatus = parseProgressStatus(rawStatus);
        UserJlptItemProgress entity = existingOpt.orElseGet(() -> UserJlptItemProgress.builder()
                .user(user)
                .itemType(request.getItemType())
                .itemId(request.getItemId())
                .build());
        entity.setStatus(targetStatus);
        itemProgressRepository.save(entity);

        return JlptItemProgressDto.builder()
                .itemType(request.getItemType().name())
                .itemId(request.getItemId())
                .status(targetStatus.name())
                .learned(targetStatus == JlptProgressStatus.LEARNED)
                .build();
    }

    @Override
    @Transactional
    public SaveTopicToFlashcardResponse saveTopicToFlashcardDeck(
            String userIdentifier,
            Long topicId,
            SaveTopicToFlashcardRequest request
    ) {
        User user = resolveRequiredUser(userIdentifier);
        JlptTopic topic = resolveTopic(topicId);
        if (topic.getSkillType() == JlptSkillType.GRAMMAR) {
            throw new BadRequestException("Chỉ có thể lưu chủ đề Từ vựng hoặc Hán tự vào bộ thẻ Flashcard");
        }
        if (topic.getSkillType() == JlptSkillType.KANJI) {
            return saveKanjiTopicToFlashcardDeck(user, topic, request);
        }

        List<JlptTopicVocabItem> vocabItems = vocabItemRepository.findAllWithEntryByTopicId(topic.getId());
        if (vocabItems.isEmpty()) {
            throw new BadRequestException("Chủ đề này chưa có từ vựng để lưu");
        }

        DeckTarget target = resolveOrCreateTargetDeck(user, topic, request);
        List<Flashcard> existingCards =
                flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(target.deck.getId());
        List<Flashcard> newCards = buildNewVocabCards(target.deck, vocabItems, existingCards);
        if (!newCards.isEmpty()) {
            flashcardRepository.saveAll(newCards);
        }

        int skippedCount = vocabItems.size() - newCards.size();
        return SaveTopicToFlashcardResponse.builder()
                .deckId(target.deck.getId())
                .deckName(target.deck.getName())
                .createdNewDeck(target.createdNew)
                .addedCount(newCards.size())
                .skippedCount(skippedCount)
                .totalCardsInTopic(vocabItems.size())
                .build();
    }

    private SaveTopicToFlashcardResponse saveKanjiTopicToFlashcardDeck(
            User user,
            JlptTopic topic,
            SaveTopicToFlashcardRequest request
    ) {
        List<JlptTopicKanjiItem> kanjiItems = kanjiItemRepository.findAllWithKanjiByTopicId(topic.getId());
        if (kanjiItems.isEmpty()) {
            throw new BadRequestException("Nhóm này chưa có chữ Hán để lưu");
        }

        DeckTarget target = resolveOrCreateTargetDeck(user, topic, request);
        List<Flashcard> existingCards =
                flashcardRepository.findAllByDeckIdOrderByCreatedAtDescIdDesc(target.deck.getId());
        List<Flashcard> newCards = buildNewKanjiCards(target.deck, kanjiItems, existingCards);
        if (!newCards.isEmpty()) {
            flashcardRepository.saveAll(newCards);
        }

        int skippedCount = kanjiItems.size() - newCards.size();
        return SaveTopicToFlashcardResponse.builder()
                .deckId(target.deck.getId())
                .deckName(target.deck.getName())
                .createdNewDeck(target.createdNew)
                .addedCount(newCards.size())
                .skippedCount(skippedCount)
                .totalCardsInTopic(kanjiItems.size())
                .build();
    }

    private List<Flashcard> buildNewVocabCards(
            Deck deck,
            List<JlptTopicVocabItem> vocabItems,
            List<Flashcard> existingCards
    ) {
        Set<Long> existingEntryIds = existingCards.stream()
                .map(Flashcard::getDictionaryEntry)
                .filter(java.util.Objects::nonNull)
                .map(DictionaryEntry::getId)
                .collect(Collectors.toSet());

        List<Flashcard> newCards = new ArrayList<>();
        for (JlptTopicVocabItem item : vocabItems) {
            DictionaryEntry entry = item.getDictionaryEntry();
            if (existingEntryIds.contains(entry.getId())) {
                continue;
            }
            existingEntryIds.add(entry.getId());
            newCards.add(Flashcard.builder()
                    .deck(deck)
                    .cardType(FlashcardType.WORD)
                    .dictionaryEntry(entry)
                    .intervalDays(0)
                    .easeFactor(DEFAULT_EASE_FACTOR)
                    .repetitions(0)
                    .nextReviewAt(null)
                    .build());
        }
        return newCards;
    }

    private List<Flashcard> buildNewKanjiCards(
            Deck deck,
            List<JlptTopicKanjiItem> kanjiItems,
            List<Flashcard> existingCards
    ) {
        Set<Long> existingKanjiIds = existingCards.stream()
                .map(Flashcard::getKanjiEntry)
                .filter(java.util.Objects::nonNull)
                .map(com.jpdictionary.dictionary.entity.KanjiEntry::getId)
                .collect(Collectors.toSet());

        List<Flashcard> newCards = new ArrayList<>();
        for (JlptTopicKanjiItem item : kanjiItems) {
            com.jpdictionary.dictionary.entity.KanjiEntry kanji = item.getKanjiEntry();
            if (existingKanjiIds.contains(kanji.getId())) {
                continue;
            }
            existingKanjiIds.add(kanji.getId());
            newCards.add(Flashcard.builder()
                    .deck(deck)
                    .cardType(FlashcardType.KANJI)
                    .kanjiEntry(kanji)
                    .intervalDays(0)
                    .easeFactor(DEFAULT_EASE_FACTOR)
                    .repetitions(0)
                    .nextReviewAt(null)
                    .build());
        }
        return newCards;
    }

    private JlptLevelOverviewDto buildLevelOverview(
            JlptLevel level,
            List<JlptTopic> topics,
            UserProgressSnapshot snapshot
    ) {
        if (topics.isEmpty()) {
            return JlptLevelOverviewDto.builder()
                    .level(level.getCode())
                    .title(level.getTitle())
                    .description(level.getDescription())
                    .available(false)
                    .build();
        }

        LevelTopicBuckets buckets = buildLevelTopicBuckets(level.getCode(), topics, snapshot);
        int totalItems = buckets.totalVocab + buckets.totalKanji + buckets.totalGrammar;
        int learnedItems = buckets.learnedVocab + buckets.learnedKanji + buckets.learnedGrammar;

        return JlptLevelOverviewDto.builder()
                .level(level.getCode())
                .title(level.getTitle())
                .description(level.getDescription())
                .available(true)
                .totalVocab(buckets.totalVocab)
                .learnedVocab(buckets.learnedVocab)
                .totalKanji(buckets.totalKanji)
                .learnedKanji(buckets.learnedKanji)
                .totalGrammar(buckets.totalGrammar)
                .learnedGrammar(buckets.learnedGrammar)
                .totalTopics(topics.size())
                .completedTopics(buckets.completedTopics)
                .completionPercent(computePercent(learnedItems, totalItems))
                .recommendedNextTopic(buckets.resolveRecommendedNextTopic())
                .build();
    }

    private LevelTopicBuckets buildLevelTopicBuckets(
            String levelCode,
            List<JlptTopic> topics,
            UserProgressSnapshot snapshot
    ) {
        Map<Long, List<Long>> vocabMap = groupTopicItems(vocabItemRepository.findTopicItemPairsByLevel(levelCode));
        Map<Long, List<Long>> kanjiMap = groupTopicItems(kanjiItemRepository.findTopicItemPairsByLevel(levelCode));
        Map<Long, List<Long>> grammarMap = groupTopicItems(grammarPointRepository.findTopicItemPairsByLevel(levelCode));

        LevelTopicBuckets buckets = new LevelTopicBuckets();
        for (JlptTopic topic : topics) {
            List<Long> itemIds = resolveItemIdsForTopic(topic, vocabMap, kanjiMap, grammarMap);
            Set<Long> learnedSet = snapshot.learnedBySkill.getOrDefault(topic.getSkillType(), Collections.emptySet());
            int learnedCount = (int) itemIds.stream().filter(learnedSet::contains).count();
            UserJlptTopicQuizResult quizResult = snapshot.quizByTopicId.get(topic.getId());

            JlptTopicSummaryDto summary = JlptEntryMapper.toTopicSummaryDto(
                    topic,
                    itemIds.size(),
                    learnedCount,
                    quizResult
            );
            buckets.addTopic(topic.getSkillType(), summary, itemIds.size(), learnedCount);
        }
        return buckets;
    }

    private List<Long> resolveItemIdsForTopic(
            JlptTopic topic,
            Map<Long, List<Long>> vocabMap,
            Map<Long, List<Long>> kanjiMap,
            Map<Long, List<Long>> grammarMap
    ) {
        if (topic.getSkillType() == JlptSkillType.VOCAB) {
            return vocabMap.getOrDefault(topic.getId(), Collections.emptyList());
        }
        if (topic.getSkillType() == JlptSkillType.KANJI) {
            return kanjiMap.getOrDefault(topic.getId(), Collections.emptyList());
        }
        return grammarMap.getOrDefault(topic.getId(), Collections.emptyList());
    }

    private Map<Long, List<Long>> groupTopicItems(List<JlptTopicItemProjection> pairs) {
        if (pairs == null || pairs.isEmpty()) {
            return Collections.emptyMap();
        }
        Map<Long, List<Long>> grouped = new HashMap<>();
        for (JlptTopicItemProjection pair : pairs) {
            grouped.computeIfAbsent(pair.getTopicId(), k -> new ArrayList<>()).add(pair.getItemId());
        }
        return grouped;
    }

    private JlptTopicDetailDto buildVocabTopicDetail(
            JlptTopic topic,
            Map<Long, JlptProgressStatus> statusMap,
            UserJlptTopicQuizResult quizResult
    ) {
        List<JlptTopicVocabItem> items = vocabItemRepository.findAllWithEntryByTopicId(topic.getId());
        List<JlptVocabItemDto> dtos = items.stream()
                .map(item -> JlptEntryMapper.toVocabItemDto(
                        item,
                        statusMap.get(item.getDictionaryEntry().getId())
                ))
                .toList();
        int learnedCount = (int) dtos.stream().filter(JlptVocabItemDto::isLearned).count();

        return JlptTopicDetailDto.builder()
                .topic(JlptEntryMapper.toTopicSummaryDto(topic, dtos.size(), learnedCount, quizResult))
                .vocabItems(dtos)
                .kanjiItems(Collections.emptyList())
                .grammarItems(Collections.emptyList())
                .build();
    }

    private JlptTopicDetailDto buildKanjiTopicDetail(
            JlptTopic topic,
            Map<Long, JlptProgressStatus> statusMap,
            UserJlptTopicQuizResult quizResult
    ) {
        List<JlptTopicKanjiItem> items = kanjiItemRepository.findAllWithKanjiByTopicId(topic.getId());
        List<JlptKanjiItemDto> dtos = items.stream()
                .map(item -> JlptEntryMapper.toKanjiItemDto(
                        item,
                        statusMap.get(item.getKanjiEntry().getId())
                ))
                .toList();
        int learnedCount = (int) dtos.stream().filter(JlptKanjiItemDto::isLearned).count();

        return JlptTopicDetailDto.builder()
                .topic(JlptEntryMapper.toTopicSummaryDto(topic, dtos.size(), learnedCount, quizResult))
                .vocabItems(Collections.emptyList())
                .kanjiItems(dtos)
                .grammarItems(Collections.emptyList())
                .build();
    }

    private JlptTopicDetailDto buildGrammarTopicDetail(
            JlptTopic topic,
            Map<Long, JlptProgressStatus> statusMap,
            UserJlptTopicQuizResult quizResult
    ) {
        List<JlptGrammarPoint> points = grammarPointRepository.findAllWithExamplesByTopicId(topic.getId());
        List<JlptGrammarItemDto> dtos = points.stream()
                .map(point -> JlptEntryMapper.toGrammarItemDto(point, statusMap.get(point.getId())))
                .toList();
        int learnedCount = (int) dtos.stream().filter(JlptGrammarItemDto::isLearned).count();

        return JlptTopicDetailDto.builder()
                .topic(JlptEntryMapper.toTopicSummaryDto(topic, dtos.size(), learnedCount, quizResult))
                .vocabItems(Collections.emptyList())
                .kanjiItems(Collections.emptyList())
                .grammarItems(dtos)
                .build();
    }

    private List<JlptQuizQuestionFeedbackDto> gradeTopicAnswers(JlptTopic topic, SubmitJlptQuizRequest request) {
        if (topic.getSkillType() == JlptSkillType.GRAMMAR) {
            return JlptQuizBuilder.gradeGrammarAnswers(
                    request.getAnswers(),
                    quizQuestionRepository.findAllByTopicIdOrderByDisplayOrderAscIdAsc(topic.getId())
            );
        }
        if (topic.getSkillType() == JlptSkillType.VOCAB) {
            return JlptQuizBuilder.gradeVocabAnswers(
                    request.getAnswers(),
                    vocabItemRepository.findAllWithEntryByTopicId(topic.getId())
            );
        }
        return JlptQuizBuilder.gradeKanjiAnswers(
                request.getAnswers(),
                kanjiItemRepository.findAllWithKanjiByTopicId(topic.getId())
        );
    }

    private void persistQuizResult(User user, JlptTopic topic, int score, int total, boolean passed) {
        UserJlptTopicQuizResult record = quizResultRepository.findByUserIdAndTopicId(user.getId(), topic.getId())
                .orElseGet(() -> UserJlptTopicQuizResult.builder()
                        .user(user)
                        .topic(topic)
                        .bestScore(0)
                        .totalQuestions(total)
                        .passed(false)
                        .build());

        record.setBestScore(Math.max(record.getBestScore(), score));
        record.setTotalQuestions(total);
        record.setPassed(record.isPassed() || passed);
        record.setLastAttemptedAt(LocalDateTime.now());
        quizResultRepository.save(record);
    }

    private DeckTarget resolveOrCreateTargetDeck(
            User user,
            JlptTopic topic,
            SaveTopicToFlashcardRequest request
    ) {
        if (request != null && request.getTargetDeckId() != null) {
            Deck deck = deckRepository.findById(request.getTargetDeckId())
                    .orElseThrow(() -> new ResourceNotFoundException(
                            "Không tìm thấy bộ thẻ với id: " + request.getTargetDeckId()
                    ));
            if (!deck.getUser().getId().equals(user.getId())) {
                throw new AccessDeniedException("Bạn không có quyền thêm thẻ vào bộ thẻ này");
            }
            return new DeckTarget(deck, false);
        }

        String requestedName = request != null && request.getDeckName() != null
                ? request.getDeckName().trim()
                : "";
        String baseName = requestedName.isEmpty()
                ? "JLPT " + topic.getJlptLevel() + " • " + topic.getTitle()
                : requestedName;
        String uniqueName = resolveUniqueDeckName(user.getId(), baseName);
        String description = resolveDeckDescription(topic, request);

        Deck created = deckRepository.save(Deck.builder()
                .user(user)
                .name(uniqueName)
                .description(description)
                .isPublic(false)
                .cloneCount(0)
                .build());
        return new DeckTarget(created, true);
    }

    private String resolveDeckDescription(JlptTopic topic, SaveTopicToFlashcardRequest request) {
        if (request != null && request.getDeckDescription() != null && !request.getDeckDescription().isBlank()) {
            return request.getDeckDescription().trim();
        }
        String defaultPrefix = topic.getSkillType() == JlptSkillType.KANJI
                ? "Bộ thẻ Hán tự lộ trình "
                : "Bộ thẻ từ vựng lộ trình ";
        return defaultPrefix + topic.getJlptLevel() + " - " + topic.getTitle();
    }

    private String resolveUniqueDeckName(Long userId, String baseName) {
        if (!deckRepository.existsByUserIdAndNameIgnoreCase(userId, baseName)) {
            return baseName;
        }
        int suffix = 2;
        while (deckRepository.existsByUserIdAndNameIgnoreCase(userId, baseName + " (" + suffix + ")")) {
            suffix++;
        }
        return baseName + " (" + suffix + ")";
    }

    private JlptTopic resolveTopic(Long topicId) {
        return topicRepository.findByIdAndPublishedTrue(topicId)
                .orElseThrow(() -> new ResourceNotFoundException("Không tìm thấy chủ đề JLPT với id: " + topicId));
    }

    private void validateItemExists(JlptSkillType itemType, Long itemId) {
        boolean exists = switch (itemType) {
            case VOCAB -> vocabItemRepository.existsByDictionaryEntryId(itemId);
            case KANJI -> kanjiItemRepository.existsByKanjiEntryId(itemId);
            case GRAMMAR -> grammarPointRepository.existsById(itemId);
        };
        if (!exists) {
            throw new ResourceNotFoundException(
                    "Không tìm thấy mục học JLPT " + itemType.name() + " với id: " + itemId
            );
        }
    }

    private User resolveOptionalUser(String identifier) {
        if (identifier == null || identifier.isBlank()) {
            return null;
        }
        String clean = identifier.trim();
        return userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(clean, clean).orElse(null);
    }

    private User resolveRequiredUser(String identifier) {
        String clean = identifier == null ? "" : identifier.trim();
        return userRepository.findByEmailIgnoreCaseOrUsernameIgnoreCase(clean, clean)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Không tìm thấy tài khoản người dùng: " + clean
                ));
    }

    private UserProgressSnapshot loadUserProgressSnapshot(String userIdentifier) {
        User user = resolveOptionalUser(userIdentifier);
        if (user == null) {
            return UserProgressSnapshot.empty();
        }
        Map<JlptSkillType, Set<Long>> learnedBySkill = new EnumMap<>(JlptSkillType.class);
        for (UserJlptItemProgress item : itemProgressRepository.findAllByUserId(user.getId())) {
            if (item.getStatus() == JlptProgressStatus.LEARNED) {
                learnedBySkill.computeIfAbsent(item.getItemType(), k -> new HashSet<>()).add(item.getItemId());
            }
        }
        Map<Long, UserJlptTopicQuizResult> quizByTopicId = quizResultRepository.findAllByUserId(user.getId())
                .stream()
                .collect(Collectors.toMap(r -> r.getTopic().getId(), r -> r, (a, b) -> a));
        return new UserProgressSnapshot(learnedBySkill, quizByTopicId);
    }

    private Map<Long, JlptProgressStatus> loadStatusMapForSkill(User user, JlptSkillType skillType) {
        if (user == null) {
            return Collections.emptyMap();
        }
        return itemProgressRepository.findAllByUserIdAndItemType(user.getId(), skillType)
                .stream()
                .collect(Collectors.toMap(
                        UserJlptItemProgress::getItemId,
                        UserJlptItemProgress::getStatus,
                        (a, b) -> a
                ));
    }

    private JlptProgressStatus parseProgressStatus(String rawStatus) {
        try {
            return JlptProgressStatus.valueOf(rawStatus);
        } catch (IllegalArgumentException ex) {
            throw new BadRequestException("Trạng thái tiến độ không hợp lệ: " + rawStatus);
        }
    }

    private int computePercent(int part, int total) {
        if (total <= 0) {
            return 0;
        }
        return (int) Math.round((part * 100.0) / total);
    }

    private record DeckTarget(Deck deck, boolean createdNew) {
    }

    private record UserProgressSnapshot(
            Map<JlptSkillType, Set<Long>> learnedBySkill,
            Map<Long, UserJlptTopicQuizResult> quizByTopicId
    ) {
        static UserProgressSnapshot empty() {
            return new UserProgressSnapshot(Collections.emptyMap(), Collections.emptyMap());
        }
    }

    private static final class LevelTopicBuckets {
        private final List<JlptTopicSummaryDto> vocabTopics = new ArrayList<>();
        private final List<JlptTopicSummaryDto> kanjiTopics = new ArrayList<>();
        private final List<JlptTopicSummaryDto> grammarTopics = new ArrayList<>();
        private int totalVocab;
        private int learnedVocab;
        private int totalKanji;
        private int learnedKanji;
        private int totalGrammar;
        private int learnedGrammar;
        private int completedTopics;

        private void addTopic(JlptSkillType skillType, JlptTopicSummaryDto summary, int total, int learned) {
            if (total > 0 && learned >= total) {
                completedTopics++;
            }
            if (skillType == JlptSkillType.VOCAB) {
                vocabTopics.add(summary);
                totalVocab += total;
                learnedVocab += learned;
            } else if (skillType == JlptSkillType.KANJI) {
                kanjiTopics.add(summary);
                totalKanji += total;
                learnedKanji += learned;
            } else {
                grammarTopics.add(summary);
                totalGrammar += total;
                learnedGrammar += learned;
            }
        }

        private JlptTopicSummaryDto resolveRecommendedNextTopic() {
            JlptTopicSummaryDto next = findFirstUnfinished(vocabTopics);
            if (next != null) {
                return next;
            }
            next = findFirstUnfinished(kanjiTopics);
            return next != null ? next : findFirstUnfinished(grammarTopics);
        }

        private JlptTopicSummaryDto findFirstUnfinished(List<JlptTopicSummaryDto> topics) {
            for (JlptTopicSummaryDto topic : topics) {
                if (topic.getTotalItems() > 0 && topic.getLearnedItems() < topic.getTotalItems()) {
                    return topic;
                }
            }
            return null;
        }
    }
}
