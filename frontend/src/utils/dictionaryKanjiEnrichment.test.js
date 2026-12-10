import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import {
  extractPendingKanjiChars,
  mergeEnrichedKanjiIntoWord,
} from './dictionaryKanjiEnrichment.js';

describe('dictionaryKanjiEnrichment', () => {
  test('extractPendingKanjiChars returns unique pending or un-stroked kanji capped at maxChars', () => {
    assert.deepEqual(extractPendingKanjiChars(null), []);
    assert.deepEqual(extractPendingKanjiChars({ kanjiBreakdown: [] }), []);

    const word = {
      kanjiBreakdown: [
        { character: '食', strokeCount: 9, pendingEnrichment: false },
        { character: '兎', strokeCount: null, pendingEnrichment: true },
        { character: '苺', strokeCount: null },
        { character: '兎', strokeCount: null, pendingEnrichment: true },
      ],
    };
    assert.deepEqual(extractPendingKanjiChars(word), ['兎', '苺']);

    const many = {
      kanjiBreakdown: ['一', '二', '三', '四', '五', '六', '七', '八'].map((c) => ({
        character: c,
        strokeCount: null,
        pendingEnrichment: true,
      })),
    };
    assert.deepEqual(extractPendingKanjiChars(many, 4), ['一', '二', '三', '四']);
  });

  test('mergeEnrichedKanjiIntoWord updates resolved kanji and clears pendingEnrichment on failed lookups', () => {
    const word = {
      id: 50,
      kanji: '兎苺',
      hanViet: '',
      kanjiBreakdown: [
        {
          character: '兎',
          strokeCount: null,
          pendingEnrichment: true,
          hanViet: '',
          meaning: '',
        },
        {
          character: '苺',
          strokeCount: null,
          pendingEnrichment: true,
          hanViet: '',
          meaning: '',
        },
        {
          character: '木',
          strokeCount: 4,
          pendingEnrichment: false,
          hanViet: 'MỘC',
          meaning: 'Cây',
        },
      ],
    };

    const resolvedMap = new Map([
      [
        '兎',
        {
          id: 99,
          character: '兎',
          strokeCount: 8,
          jlptLevel: 'Ngoài JLPT',
          hanViet: '',
          onReadings: 'ト',
          kunReadings: 'うさぎ',
          meaning: 'rabbit',
          externalSynced: true,
        },
      ],
      ['苺', null],
    ]);

    const merged = mergeEnrichedKanjiIntoWord(word, resolvedMap);
    assert.equal(merged.id, 50);
    assert.equal(merged.kanjiBreakdown.length, 3);

    assert.equal(merged.kanjiBreakdown[0].id, 99);
    assert.equal(merged.kanjiBreakdown[0].strokeCount, 8);
    assert.equal(merged.kanjiBreakdown[0].pendingEnrichment, false);
    assert.equal(merged.kanjiBreakdown[0].externalSynced, true);

    assert.equal(merged.kanjiBreakdown[1].character, '苺');
    assert.equal(merged.kanjiBreakdown[1].strokeCount, null);
    assert.equal(merged.kanjiBreakdown[1].pendingEnrichment, false);

    assert.equal(merged.kanjiBreakdown[2].character, '木');
    assert.equal(merged.kanjiBreakdown[2].strokeCount, 4);
  });
});

