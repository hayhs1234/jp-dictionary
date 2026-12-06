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
    itemLevels: {},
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
    itemLevels: raw.itemLevels && typeof raw.itemLevels === 'object' ? raw.itemLevels : {},
    quizzes: raw.quizzes && typeof raw.quizzes === 'object' ? raw.quizzes : {},
  };
}

function saveGuestProgress(progress) {
  storage.set(GUEST_PROGRESS_KEY, progress);
}

function inferLegacyLevel(topicId) {
  const num = Number(topicId);
  if (num >= 1 && num <= 26) {
    return 'N5';
  }
  if (num >= 31 && num <= 57) {
    return 'N4';
  }
  if (num >= 61 && num <= 120) {
    return 'N3';
  }
  if (num >= 121 && num <= 180) {
    return 'N2';
  }
  if (num >= 181 && num <= 240) {
    return 'N1';
  }
  return null;
}

export function setGuestItemLearned(skillType, itemId, topicId, learned, jlptLevel = null) {
  const progress = loadGuestProgress();
  const bucket = progress.items[skillType] || {};
  const idKey = String(itemId);
  const mapKey = `${skillType}:${idKey}`;

  if (learned) {
    bucket[idKey] = 'LEARNED';
    if (topicId) {
      progress.itemTopics[mapKey] = Number(topicId);
    }
    const resolvedLevel = jlptLevel
      ? String(jlptLevel).trim().toUpperCase()
      : inferLegacyLevel(topicId);
    if (resolvedLevel) {
      progress.itemLevels[mapKey] = resolvedLevel;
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

function countLearnedBySkillAndLevel(progress, skillType, levelCode) {
  const bucket = progress.items[skillType] || {};
  const targetLevel = String(levelCode || '').toUpperCase();
  let count = 0;

  for (const [idKey, status] of Object.entries(bucket)) {
    if (status !== 'LEARNED') {
      continue;
    }
    const mapKey = `${skillType}:${idKey}`;
    const storedLevel =
      progress.itemLevels[mapKey] || inferLegacyLevel(progress.itemTopics[mapKey]);
    if (String(storedLevel || '').toUpperCase() === targetLevel) {
      count += 1;
    }
  }
  return count;
}

export function applyGuestProgressToTopicDetail(topicDetail) {
  if (!topicDetail?.topic) {
    return topicDetail;
  }
  const progress = loadGuestProgress();
  const skillType = topicDetail.topic.skillType;
  const topicLevel = topicDetail.topic.jlptLevel
    ? String(topicDetail.topic.jlptLevel).toUpperCase()
    : inferLegacyLevel(topicDetail.topic.id);
  const bucket = progress.items[skillType] || {};

  const mapItems = (items = []) =>
    items.map((item) => {
      const idKey = String(item.itemId);
      const mapKey = `${skillType}:${idKey}`;
      const isLearned = bucket[idKey] === 'LEARNED';
      if (isLearned) {
        progress.itemTopics[mapKey] = topicDetail.topic.id;
        if (topicLevel) {
          progress.itemLevels[mapKey] = topicLevel;
        }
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

  return overviews.map((level) => {
    if (!level.available) {
      return level;
    }
    const learnedVocab = countLearnedBySkillAndLevel(progress, 'VOCAB', level.level);
    const learnedKanji = countLearnedBySkillAndLevel(progress, 'KANJI', level.level);
    const learnedGrammar = countLearnedBySkillAndLevel(progress, 'GRAMMAR', level.level);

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

