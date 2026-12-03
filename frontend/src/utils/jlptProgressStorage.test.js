import { test, describe, afterEach } from 'node:test';
import assert from 'node:assert/strict';
import {
  applyGuestProgressToLevelDetail,
  applyGuestProgressToOverview,
  applyGuestProgressToTopicDetail,
  loadGuestProgress,
  recordGuestQuizResult,
  setGuestItemLearned,
} from './jlptProgressStorage.js';

function mockLocalStorage() {
  const store = new Map();
  globalThis.window = {
    localStorage: {
      getItem: (key) => (store.has(key) ? store.get(key) : null),
      setItem: (key, value) => store.set(key, String(value)),
      removeItem: (key) => store.delete(key),
    },
  };
}

describe('jlptProgressStorage unit tests', () => {
  afterEach(() => {
    delete globalThis.window;
  });

  test('tracks learned items and quiz results in localStorage and enriches topic & level views', () => {
    mockLocalStorage();

    setGuestItemLearned('VOCAB', 1001, 1, true);
    setGuestItemLearned('KANJI', 5, 11, true);
    recordGuestQuizResult(1, 4, 5, true);
    recordGuestQuizResult(1, 2, 5, false);

    const saved = loadGuestProgress();
    assert.equal(saved.items.VOCAB['1001'], 'LEARNED');
    assert.equal(saved.quizzes['1'].bestScore, 4);
    assert.equal(saved.quizzes['1'].passed, true);

    const topicDetail = applyGuestProgressToTopicDetail({
      topic: { id: 1, skillType: 'VOCAB', totalItems: 2, learnedItems: 0 },
      vocabItems: [
        { itemId: 1001, writtenForm: 'おはようございます', learned: false },
        { itemId: 1002, writtenForm: 'こんにちは', learned: false },
      ],
    });
    assert.equal(topicDetail.topic.learnedItems, 1);
    assert.equal(topicDetail.topic.completionPercent, 50);
    assert.equal(topicDetail.topic.quizPassed, true);
    assert.equal(topicDetail.vocabItems[0].learned, true);
    assert.equal(topicDetail.vocabItems[1].learned, false);

    const levelDetail = applyGuestProgressToLevelDetail({
      level: 'N5',
      available: true,
      totalVocab: 2,
      totalKanji: 1,
      totalGrammar: 1,
      vocabTopics: [{ id: 1, totalItems: 2, learnedItems: 0 }],
      kanjiTopics: [{ id: 11, totalItems: 1, learnedItems: 0 }],
      grammarTopics: [{ id: 21, totalItems: 1, learnedItems: 0 }],
    });
    assert.equal(levelDetail.learnedVocab, 1);
    assert.equal(levelDetail.learnedKanji, 1);
    assert.equal(levelDetail.completionPercent, 50);
    assert.equal(levelDetail.recommendedNextTopic.id, 1);

    const overview = applyGuestProgressToOverview([
      { level: 'N5', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N4', available: false },
    ]);
    assert.equal(overview[0].completionPercent, 50);
    assert.equal(overview[1].available, false);

    setGuestItemLearned('VOCAB', 1001, 1, false);
    const afterReset = loadGuestProgress();
    assert.equal(afterReset.items.VOCAB['1001'], undefined);
  });
});

