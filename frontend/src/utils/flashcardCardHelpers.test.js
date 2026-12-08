import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import {
  countFlashcardsByType,
  filterFlashcardsByType,
  formatCardCountLabel,
  isKanjiCard,
} from './flashcardCardHelpers.js';

describe('flashcardCardHelpers unit tests', () => {
  const wordCard = { id: 1, cardType: 'WORD', dictionaryEntryId: 28, kanji: '木漏れ日' };
  const legacyWordCard = { id: 2, dictionaryEntryId: 1, kanji: '食べる' };
  const kanjiCard = { id: 3, cardType: 'KANJI', kanjiEntryId: 45, kanji: '桜' };
  const implicitKanjiCard = { id: 4, kanjiEntryId: 12, kanji: '本' };

  test('isKanjiCard identifies explicit and implicit kanji cards safely', () => {
    assert.equal(isKanjiCard(kanjiCard), true);
    assert.equal(isKanjiCard(implicitKanjiCard), true);
    assert.equal(isKanjiCard(wordCard), false);
    assert.equal(isKanjiCard(legacyWordCard), false);
    assert.equal(isKanjiCard(null), false);
  });

  test('countFlashcardsByType and filterFlashcardsByType separate word and kanji cards', () => {
    const cards = [wordCard, legacyWordCard, kanjiCard, implicitKanjiCard];
    assert.deepEqual(countFlashcardsByType(cards), {
      total: 4,
      wordCount: 2,
      kanjiCount: 2,
    });

    assert.deepEqual(filterFlashcardsByType(cards, 'all'), cards);
    assert.deepEqual(filterFlashcardsByType(cards, 'word'), [wordCard, legacyWordCard]);
    assert.deepEqual(filterFlashcardsByType(cards, 'kanji'), [kanjiCard, implicitKanjiCard]);
  });

  test('formatCardCountLabel formats Vietnamese count cleanly', () => {
    assert.equal(formatCardCountLabel(0), '0 thẻ');
    assert.equal(formatCardCountLabel(12), '12 thẻ');
    assert.equal(formatCardCountLabel(null), '0 thẻ');
  });
});

