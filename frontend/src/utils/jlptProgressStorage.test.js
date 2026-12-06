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

  test('isolates guest progress per JLPT level across N5 and N4 on overview', () => {
    mockLocalStorage();

    setGuestItemLearned('VOCAB', 1001, 1, true, 'N5');
    setGuestItemLearned('VOCAB', 8187, 31, true, 'N4');
    setGuestItemLearned('KANJI', 150, 41, true, 'N4');
    setGuestItemLearned('GRAMMAR', 43, 51, true, 'N4');

    const overview = applyGuestProgressToOverview([
      { level: 'N5', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N4', available: true, totalVocab: 2, totalKanji: 2, totalGrammar: 2 },
      { level: 'N3', available: false },
    ]);

    assert.equal(overview[0].learnedVocab, 1);
    assert.equal(overview[0].learnedKanji, 0);
    assert.equal(overview[0].learnedGrammar, 0);
    assert.equal(overview[0].completionPercent, 25);

    assert.equal(overview[1].learnedVocab, 1);
    assert.equal(overview[1].learnedKanji, 1);
    assert.equal(overview[1].learnedGrammar, 1);
    assert.equal(overview[1].completionPercent, 50);

    assert.equal(overview[2].available, false);
  });

  test('isolates N5, N4, N3 progress and infers N3 level from topic ids 61..120', () => {
    mockLocalStorage();

    setGuestItemLearned('VOCAB', 1001, 1, true);
    setGuestItemLearned('VOCAB', 8187, 31, true);
    setGuestItemLearned('VOCAB', 9001, 61, true);
    setGuestItemLearned('KANJI', 420, 81, true, 'N3');
    setGuestItemLearned('GRAMMAR', 91, 101, true);

    const overview = applyGuestProgressToOverview([
      { level: 'N5', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N4', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N3', available: true, totalVocab: 4, totalKanji: 4, totalGrammar: 2 },
      { level: 'N2', available: false },
    ]);

    assert.equal(overview[0].learnedVocab, 1);
    assert.equal(overview[1].learnedVocab, 1);
    assert.equal(overview[2].learnedVocab, 1);
    assert.equal(overview[2].learnedKanji, 1);
    assert.equal(overview[2].learnedGrammar, 1);
    assert.equal(overview[2].completionPercent, 30);
    assert.equal(overview[3].available, false);
  });

  test('isolates N5, N4, N3, N2 progress and infers N2 level from topic ids 121..180', () => {
    mockLocalStorage();

    setGuestItemLearned('VOCAB', 1001, 1, true);
    setGuestItemLearned('VOCAB', 8187, 31, true);
    setGuestItemLearned('VOCAB', 9001, 61, true);
    setGuestItemLearned('VOCAB', 181, 121, true);
    setGuestItemLearned('KANJI', 700, 141, true);
    setGuestItemLearned('GRAMMAR', 161, 161, true, 'N2');

    const overview = applyGuestProgressToOverview([
      { level: 'N5', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N4', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N3', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N2', available: true, totalVocab: 4, totalKanji: 4, totalGrammar: 2 },
      { level: 'N1', available: false },
    ]);

    assert.equal(overview[0].learnedVocab, 1);
    assert.equal(overview[1].learnedVocab, 1);
    assert.equal(overview[2].learnedVocab, 1);
    assert.equal(overview[3].learnedVocab, 1);
    assert.equal(overview[3].learnedKanji, 1);
    assert.equal(overview[3].learnedGrammar, 1);
    assert.equal(overview[3].completionPercent, 30);
    assert.equal(overview[4].available, false);
  });

  test('isolates N5 through N1 progress and infers N1 level from topic ids 181..240', () => {
    mockLocalStorage();

    setGuestItemLearned('VOCAB', 1001, 1, true);
    setGuestItemLearned('VOCAB', 8187, 31, true);
    setGuestItemLearned('VOCAB', 9001, 61, true);
    setGuestItemLearned('VOCAB', 181, 121, true);
    setGuestItemLearned('VOCAB', 199, 181, true);
    setGuestItemLearned('KANJI', 1100, 201, true);
    setGuestItemLearned('GRAMMAR', 259, 221, true, 'N1');

    const overview = applyGuestProgressToOverview([
      { level: 'N5', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N4', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N3', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N2', available: true, totalVocab: 2, totalKanji: 1, totalGrammar: 1 },
      { level: 'N1', available: true, totalVocab: 4, totalKanji: 4, totalGrammar: 2 },
    ]);

    assert.equal(overview[0].learnedVocab, 1);
    assert.equal(overview[1].learnedVocab, 1);
    assert.equal(overview[2].learnedVocab, 1);
    assert.equal(overview[3].learnedVocab, 1);
    assert.equal(overview[4].learnedVocab, 1);
    assert.equal(overview[4].learnedKanji, 1);
    assert.equal(overview[4].learnedGrammar, 1);
    assert.equal(overview[4].completionPercent, 30);
  });
});

