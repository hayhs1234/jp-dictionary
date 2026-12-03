import { storage } from './storage.js';

const GUEST_PROGRESS_KEY = 'komorebi_jlpt_guest_progress_v1';

function createEmptyProgress() {
  return {
    items: {
      VOCAB: {},
      KANJI: {},
      GRAMMAR: {},
    },
    itemTopics: {},
    quizzes: {},
  };
}

export function loadGuestProgress() {
  const raw = storage.get(GUEST_PROGRESS_KEY, null);
  if (!raw || typeof raw !== 'object') {
    return createEmptyProgress();
  }
  return {
    items: {
      VOCAB: raw.items?.VOCAB || {},
      KANJI: raw.items?.KANJI || {},
      GRAMMAR: raw.items?.GRAMMAR || {},
    },
    itemTopics: raw.itemTopics && typeof raw.itemTopics === 'object' ? raw.itemTopics : {},
    quizzes: raw.quizzes && typeof raw.quizzes === 'object' ? raw.quizzes : {},
  };
}

function saveGuestProgress(progress) {
  storage.set(GUEST_PROGRESS_KEY, progress);
}

export function setGuestItemLearned(skillType, itemId, topicId, learned) {
  const progress = loadGuestProgress();
  const bucket = progress.items[skillType] || {};
  const idKey = String(itemId);
  const mapKey = `${skillType}:${idKey}`;

  if (learned) {
    bucket[idKey] = 'LEARNED';
    if (topicId) {
      progress.itemTopics[mapKey] = Number(topicId);
    }
  } else {
    delete bucket[idKey];
  }

  progress.items[skillType] = bucket;
  saveGuestProgress(progress);
  return progress;
}

export function recordGuestQuizResult(topicId, score, totalQuestions, passed) {
  const progress = loadGuestProgress();
  const key = String(topicId);
  const previous = progress.quizzes[key];

  progress.quizzes[key] = {
    bestScore: Math.max(previous?.bestScore || 0, Number(score) || 0),
    totalQuestions: Number(totalQuestions) || 0,
    passed: Boolean(previous?.passed || passed),
  };

  saveGuestProgress(progress);
  return progress;
}

function computePercent(part, total) {
  if (!total || total <= 0) {
    return 0;
  }
  return Math.round((part * 100) / total);
}

function countLearnedInTopic(progress, skillType, topicId) {
  const bucket = progress.items[skillType] || {};
  let count = 0;
  for (const [idKey, status] of Object.entries(bucket)) {
    if (status === 'LEARNED' && Number(progress.itemTopics[`${skillType}:${idKey}`]) === Number(topicId)) {
      count += 1;
    }
  }
  return count;
}

function countLearnedBySkill(progress, skillType) {
  return Object.values(progress.items[skillType] || {}).filter((status) => status === 'LEARNED').length;
}

export function applyGuestProgressToTopicDetail(topicDetail) {
  if (!topicDetail?.topic) {
    return topicDetail;
  }
  const progress = loadGuestProgress();
  const skillType = topicDetail.topic.skillType;
  const bucket = progress.items[skillType] || {};

  const mapItems = (items = []) =>
    items.map((item) => {
      const idKey = String(item.itemId);
      const isLearned = bucket[idKey] === 'LEARNED';
      if (isLearned) {
        progress.itemTopics[`${skillType}:${idKey}`] = topicDetail.topic.id;
      }
      return {
        ...item,
        learned: isLearned,
        status: isLearned ? 'LEARNED' : null,
      };
    });

  const vocabItems = skillType === 'VOCAB' ? mapItems(topicDetail.vocabItems) : topicDetail.vocabItems || [];
  const kanjiItems = skillType === 'KANJI' ? mapItems(topicDetail.kanjiItems) : topicDetail.kanjiItems || [];
  const grammarItems =
    skillType === 'GRAMMAR' ? mapItems(topicDetail.grammarItems) : topicDetail.grammarItems || [];

  const activeItems =
    skillType === 'VOCAB' ? vocabItems : skillType === 'KANJI' ? kanjiItems : grammarItems;
  const learnedCount = activeItems.filter((item) => item.learned).length;
  const totalItems = activeItems.length;
  const quiz = progress.quizzes[String(topicDetail.topic.id)];

  saveGuestProgress(progress);

  return {
    ...topicDetail,
    topic: {
      ...topicDetail.topic,
      totalItems,
      learnedItems: learnedCount,
      completionPercent: computePercent(learnedCount, totalItems),
      quizPassed: Boolean(quiz?.passed),
      bestQuizScore: quiz?.bestScore ?? null,
      totalQuizQuestions: quiz?.totalQuestions ?? null,
    },
    vocabItems,
    kanjiItems,
    grammarItems,
  };
}

export function applyGuestProgressToLevelDetail(levelDetail) {
  if (!levelDetail || !levelDetail.available) {
    return levelDetail;
  }
  const progress = loadGuestProgress();

  const enrichTopics = (topics = [], skillType) =>
    topics.map((topic) => {
      const learnedItems = Math.min(topic.totalItems, countLearnedInTopic(progress, skillType, topic.id));
      const quiz = progress.quizzes[String(topic.id)];
      return {
        ...topic,
        learnedItems,
        completionPercent: computePercent(learnedItems, topic.totalItems),
        quizPassed: Boolean(quiz?.passed),
        bestQuizScore: quiz?.bestScore ?? null,
        totalQuizQuestions: quiz?.totalQuestions ?? null,
      };
    });

  const vocabTopics = enrichTopics(levelDetail.vocabTopics, 'VOCAB');
  const kanjiTopics = enrichTopics(levelDetail.kanjiTopics, 'KANJI');
  const grammarTopics = enrichTopics(levelDetail.grammarTopics, 'GRAMMAR');

  const learnedVocab = vocabTopics.reduce((sum, t) => sum + t.learnedItems, 0);
  const learnedKanji = kanjiTopics.reduce((sum, t) => sum + t.learnedItems, 0);
  const learnedGrammar = grammarTopics.reduce((sum, t) => sum + t.learnedItems, 0);
  const totalItems =
    (levelDetail.totalVocab || 0) + (levelDetail.totalKanji || 0) + (levelDetail.totalGrammar || 0);
  const totalLearned = learnedVocab + learnedKanji + learnedGrammar;

  const allTopics = [...vocabTopics, ...kanjiTopics, ...grammarTopics];
  const recommendedNextTopic =
    allTopics.find((t) => t.totalItems > 0 && t.learnedItems < t.totalItems) || null;

  return {
    ...levelDetail,
    learnedVocab,
    learnedKanji,
    learnedGrammar,
    completionPercent: computePercent(totalLearned, totalItems),
    recommendedNextTopic,
    vocabTopics,
    kanjiTopics,
    grammarTopics,
  };
}

export function applyGuestProgressToOverview(overviews = []) {
  const progress = loadGuestProgress();
  const learnedVocab = countLearnedBySkill(progress, 'VOCAB');
  const learnedKanji = countLearnedBySkill(progress, 'KANJI');
  const learnedGrammar = countLearnedBySkill(progress, 'GRAMMAR');

  return overviews.map((level) => {
    if (!level.available || level.level !== 'N5') {
      return level;
    }
    const cappedVocab = Math.min(level.totalVocab || 0, learnedVocab);
    const cappedKanji = Math.min(level.totalKanji || 0, learnedKanji);
    const cappedGrammar = Math.min(level.totalGrammar || 0, learnedGrammar);
    const total = (level.totalVocab || 0) + (level.totalKanji || 0) + (level.totalGrammar || 0);
    const learned = cappedVocab + cappedKanji + cappedGrammar;

    return {
      ...level,
      learnedVocab: cappedVocab,
      learnedKanji: cappedKanji,
      learnedGrammar: cappedGrammar,
      completionPercent: computePercent(learned, total),
    };
  });
}

