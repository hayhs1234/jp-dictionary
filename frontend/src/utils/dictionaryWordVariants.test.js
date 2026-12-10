import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import {
  extractAlternativeVariants,
  resolveSynonymSearchTarget,
} from './dictionaryWordVariants.js';

describe('dictionaryWordVariants', () => {
  test('extractAlternativeVariants filters out primary kanji/hiragana and deduplicates variants', () => {
    assert.deepEqual(extractAlternativeVariants(null), {
      alternativeForms: [],
      alternativeReadings: [],
    });

    const word = {
      kanji: '見る',
      hiragana: 'みる',
      forms: [
        { writtenForm: '見る', formType: 'KANJI', primary: true },
        { writtenForm: '観る', formType: 'KANJI', primary: false },
        { writtenForm: '診る', formType: 'KANJI', primary: false },
        { writtenForm: '観る', formType: 'KANJI', primary: false },
        { writtenForm: 'みる', formType: 'KANA', primary: false },
        { writtenForm: '   ', formType: 'OTHER', primary: false },
      ],
      readings: [
        { reading: 'みる', romaji: 'miru', pitchAccent: '[1] 頭高 (Atamadaka)', primary: true },
        { reading: 'みーる', romaji: 'miiru', pitchAccent: null, primary: false },
        { reading: 'みーる', romaji: 'miiru', pitchAccent: null, primary: false },
      ],
    };

    const result = extractAlternativeVariants(word);
    assert.deepEqual(result.alternativeForms, [
      { writtenForm: '観る', formType: 'KANJI', primary: false },
      { writtenForm: '診る', formType: 'KANJI', primary: false },
    ]);
    assert.deepEqual(result.alternativeReadings, [
      { reading: 'みーる', romaji: 'miiru', pitchAccent: null, primary: false },
    ]);
  });

  test('extractAlternativeVariants handles missing forms/readings gracefully', () => {
    assert.deepEqual(extractAlternativeVariants({ kanji: '本', hiragana: 'ほん' }), {
      alternativeForms: [],
      alternativeReadings: [],
    });
  });

  test('resolveSynonymSearchTarget builds /search path for synonyms and returns null for grammar patterns', () => {
    assert.equal(
      resolveSynonymSearchTarget({ word: '食事する (しょくじする)', type: 'synonym' }),
      '/search?q=%E9%A3%9F%E4%BA%8B%E3%81%99%E3%82%8B'
    );
    assert.equal(
      resolveSynonymSearchTarget({ word: '日光（にっこう）', type: 'synonym' }),
      '/search?q=%E6%97%A5%E5%85%89'
    );
    assert.equal(resolveSynonymSearchTarget({ word: '〜てみる', type: 'grammar' }), null);
    assert.equal(resolveSynonymSearchTarget({ word: '〜ながら (Vừa... vừa)', type: 'grammar' }), null);
    assert.equal(resolveSynonymSearchTarget(null), null);
  });
});

