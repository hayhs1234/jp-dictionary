import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import { KANA_DATA, KANA_SPECIAL_RULES } from './kanaData.js';
import { KANA_STROKES } from './kanaStrokes.js';
import { getAllKanaEntries, getStrokeSequencesForKana } from '../utils/kanaHelpers.js';

describe('Kana Dataset Integrity', () => {
  test('has exact expected character counts for Hiragana and Katakana', () => {
    for (const script of ['hiragana', 'katakana']) {
      const basicCount = KANA_DATA[script].basic.flatMap((r) => r.items).filter(Boolean).length;
      const dakutenCount = KANA_DATA[script].dakuten.flatMap((r) => r.items).filter(Boolean).length;
      const yoonCount = KANA_DATA[script].yoon.flatMap((r) => r.items).filter(Boolean).length;

      assert.equal(basicCount, 46, `${script} basic should have 46 characters`);
      assert.equal(dakutenCount, 25, `${script} dakuten should have 25 characters`);
      assert.equal(yoonCount, 33, `${script} yoon should have 33 characters`);
    }
  });

  test('every kana entry has unique char, romaji, bidirectional counterpart, and valid examples', () => {
    const hiraEntries = getAllKanaEntries('hiragana');
    const kataEntries = getAllKanaEntries('katakana');

    const hiraMap = new Map(hiraEntries.map((e) => [e.char, e]));
    const kataMap = new Map(kataEntries.map((e) => [e.char, e]));

    assert.equal(hiraMap.size, hiraEntries.length, 'hiragana chars must be unique');
    assert.equal(kataMap.size, kataEntries.length, 'katakana chars must be unique');

    for (const entry of hiraEntries) {
      assert.ok(entry.romaji, `missing romaji for ${entry.char}`);
      const pair = kataMap.get(entry.counterpart);
      assert.ok(pair, `missing katakana counterpart ${entry.counterpart} for ${entry.char}`);
      assert.equal(
        pair.counterpart,
        entry.char,
        `counterpart mismatch between ${entry.char} and ${pair.char}`
      );
      assert.ok(entry.examples.length >= 2, `${entry.char} should have at least 2 examples`);
      for (const example of entry.examples) {
        assert.ok(
          example.reading.includes(entry.char),
          `example reading "${example.reading}" for ${entry.char} should contain ${entry.char}`
        );
        assert.ok(example.meaning, `missing meaning for example ${example.word}`);
      }
    }

    for (const entry of kataEntries) {
      assert.ok(entry.romaji, `missing romaji for ${entry.char}`);
      const pair = hiraMap.get(entry.counterpart);
      assert.ok(pair, `missing hiragana counterpart ${entry.counterpart} for ${entry.char}`);
      assert.ok(entry.examples.length >= 1, `${entry.char} should have at least 1 example`);
      for (const example of entry.examples) {
        assert.ok(
          example.reading.includes(entry.char),
          `example reading "${example.reading}" for ${entry.char} should contain ${entry.char}`
        );
      }
    }
  });

  test('every kana entry has valid KanjiVG stroke data', () => {
    for (const script of ['hiragana', 'katakana']) {
      for (const entry of getAllKanaEntries(script)) {
        const sequences = getStrokeSequencesForKana(entry.char);
        assert.ok(sequences.length >= 1, `missing stroke sequence for ${entry.char}`);
        for (const seq of sequences) {
          assert.ok(
            Array.isArray(seq.strokes) && seq.strokes.length >= 1,
            `empty strokes for ${seq.char}`
          );
        }
      }
    }
    assert.ok(KANA_STROKES['ー']?.length === 1, 'Katakana long vowel mark should have stroke data');
  });

  test('special rules cover sokuon and chouon with examples', () => {
    const ids = KANA_SPECIAL_RULES.map((r) => r.id);
    assert.deepEqual(ids, ['sokuon', 'chouon']);
    for (const rule of KANA_SPECIAL_RULES) {
      assert.ok(rule.examples.length >= 2);
    }
  });
});

