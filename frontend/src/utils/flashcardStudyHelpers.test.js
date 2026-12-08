import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import {
  buildCramSessionCards,
  formatDurationMs,
  requeueCardInSession,
  shuffleCards,
  summarizeStudyHistory,
} from './flashcardStudyHelpers.js';

describe('flashcardStudyHelpers', () => {
  test('shuffleCards returns a new array without mutating input', () => {
    const original = [1, 2, 3, 4];
    const shuffled = shuffleCards(original, () => 0);

    assert.deepEqual(original, [1, 2, 3, 4]);
    assert.deepEqual(shuffled, [2, 3, 4, 1]);
  });

  test('requeueCardInSession inserts repeated card after delaySlots or at end', () => {
    const c1 = { flashcard: { id: 1 } };
    const c2 = { flashcard: { id: 2 } };
    const c3 = { flashcard: { id: 3 } };
    const c4 = { flashcard: { id: 4 } };

    const afterDelay = requeueCardInSession([c2, c3, c4], c1, 2);
    assert.deepEqual(
      afterDelay.map((item) => item.flashcard.id),
      [2, 3, 1, 4]
    );

    const shortQueue = requeueCardInSession([c2], c1, 5);
    assert.deepEqual(
      shortQueue.map((item) => item.flashcard.id),
      [2, 1]
    );
  });

  test('buildCramSessionCards wraps raw cards consistently', () => {
    const wrapped = buildCramSessionCards([{ id: 10, kanji: '木' }]);
    assert.deepEqual(wrapped, [{ flashcard: { id: 10, kanji: '木' }, intervalPreviews: null }]);
  });

  test('summarizeStudyHistory counts SRS ratings and cram outcomes', () => {
    const stats = summarizeStudyHistory([
      { rating: 'AGAIN' },
      { rating: 'GOOD' },
      { rating: 'GOOD' },
      { rating: 'EASY' },
      { outcome: 'STILL_LEARNING' },
      { outcome: 'KNOW' },
    ]);

    assert.equal(stats.totalAttempts, 6);
    assert.equal(stats.AGAIN, 1);
    assert.equal(stats.HARD, 0);
    assert.equal(stats.GOOD, 2);
    assert.equal(stats.EASY, 1);
    assert.equal(stats.stillLearningCount, 1);
    assert.equal(stats.knowCount, 1);
  });

  test('formatDurationMs formats seconds and minutes in Vietnamese', () => {
    assert.equal(formatDurationMs(42000), '42 giây');
    assert.equal(formatDurationMs(120000), '2 phút');
    assert.equal(formatDurationMs(135000), '2 phút 15 giây');
  });
});

