import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import { MAX_TRANSLATE_LENGTH } from '../services/translationService.js';
import {
  looksLikeSentenceQuery,
  detectTranslateSourceLang,
  buildTranslateBridgePath,
  buildKanjiDetailPath,
} from './dictionaryQueryHelpers.js';

describe('dictionaryQueryHelpers', () => {
  test('looksLikeSentenceQuery returns false for single words and short phrases', () => {
    assert.equal(looksLikeSentenceQuery(''), false);
    assert.equal(looksLikeSentenceQuery('   '), false);
    assert.equal(looksLikeSentenceQuery('食べる'), false);
    assert.equal(looksLikeSentenceQuery('木漏れ日'), false);
    assert.equal(looksLikeSentenceQuery('taberu'), false);
    assert.equal(looksLikeSentenceQuery('ánh nắng'), false);
    assert.equal(looksLikeSentenceQuery('đi bộ'), false);
  });

  test('looksLikeSentenceQuery returns true for punctuation, long Japanese clauses, or multi-word Latin sentences', () => {
    assert.equal(looksLikeSentenceQuery('食べますか？'), true);
    assert.equal(looksLikeSentenceQuery('今日は暑いです。'), true);
    assert.equal(looksLikeSentenceQuery('Hôm nay trời đẹp!'), true);
    assert.equal(looksLikeSentenceQuery('日本語を勉強しています'), true);
    assert.equal(looksLikeSentenceQuery('あしたはがっこうへいきます'), true);
    assert.equal(looksLikeSentenceQuery('tôi muốn đi ăn cơm'), true);
  });

  test('detectTranslateSourceLang identifies Japanese vs Vietnamese/Latin text', () => {
    assert.equal(detectTranslateSourceLang('今日はいい天気ですね'), 'ja');
    assert.equal(detectTranslateSourceLang('コンピューター'), 'ja');
    assert.equal(detectTranslateSourceLang('Hôm nay trời rất đẹp'), 'vi');
    assert.equal(detectTranslateSourceLang(''), 'ja');
  });

  test('buildTranslateBridgePath builds encoded /translate URL with sl and caps length', () => {
    assert.equal(buildTranslateBridgePath(''), '/translate');
    assert.equal(
      buildTranslateBridgePath(' 今日は暑いです。 '),
      '/translate?text=%E4%BB%8A%E6%97%A5%E3%81%AF%E6%9A%91%E3%81%84%E3%81%A7%E3%81%99%E3%80%82&sl=ja'
    );
    assert.equal(
      buildTranslateBridgePath('tôi muốn đi ăn cơm'),
      '/translate?text=t%C3%B4i+mu%E1%BB%91n+%C4%91i+%C4%83n+c%C6%A1m&sl=vi'
    );

    const longText = 'あ'.repeat(MAX_TRANSLATE_LENGTH + 200);
    const url = buildTranslateBridgePath(longText);
    const parsed = new URLSearchParams(url.split('?')[1]);
    assert.equal(parsed.get('text')?.length, MAX_TRANSLATE_LENGTH);
    assert.equal(parsed.get('sl'), 'ja');
  });

  test('buildKanjiDetailPath builds encoded /kanji URL for single kanji character', () => {
    assert.equal(buildKanjiDetailPath('桜'), '/kanji?char=%E6%A1%9C');
    assert.equal(buildKanjiDetailPath(' 雨 '), '/kanji?char=%E9%9B%A8');
    assert.equal(buildKanjiDetailPath('桜木'), '/kanji?char=%E6%A1%9C');
    assert.equal(buildKanjiDetailPath(''), '/kanji');
    assert.equal(buildKanjiDetailPath('   '), '/kanji');
    assert.equal(buildKanjiDetailPath(null), '/kanji');
    assert.equal(buildKanjiDetailPath(undefined), '/kanji');
  });
});

