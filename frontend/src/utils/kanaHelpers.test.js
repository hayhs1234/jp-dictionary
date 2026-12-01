import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import {
  findKanaEntry,
  getDefaultKanaEntry,
  getStrokeSequencesForKana,
  highlightKanaSegments,
  normalizeGroup,
  normalizeScript,
  parseSvgStartPoint,
} from './kanaHelpers.js';
import { speakJapanese } from './speech.js';

describe('kanaHelpers', () => {
  test('normalizeScript and normalizeGroup fall back safely', () => {
    assert.equal(normalizeScript('katakana'), 'katakana');
    assert.equal(normalizeScript('unknown'), 'hiragana');
    assert.equal(normalizeGroup('yoon'), 'yoon');
    assert.equal(normalizeGroup('rules'), 'rules');
    assert.equal(normalizeGroup('invalid'), 'basic');
  });

  test('findKanaEntry locates characters across groups and scripts', () => {
    const shi = findKanaEntry('シ', 'katakana');
    assert.equal(shi?.romaji, 'shi');
    assert.equal(shi?.counterpart, 'し');
    assert.equal(shi?.group, 'basic');

    const kyo = findKanaEntry('きょ', 'hiragana');
    assert.equal(kyo?.romaji, 'kyo');
    assert.equal(kyo?.group, 'yoon');

    // Falls back to the other script if preferredScript doesn't match
    const cross = findKanaEntry('ア', 'hiragana');
    assert.equal(cross?.script, 'katakana');
    assert.equal(cross?.romaji, 'a');

    assert.equal(findKanaEntry('漢字'), null);
  });

  test('getDefaultKanaEntry returns first character for script and group', () => {
    assert.equal(getDefaultKanaEntry('hiragana', 'basic')?.char, 'あ');
    assert.equal(getDefaultKanaEntry('katakana', 'dakuten')?.char, 'ガ');
    assert.equal(getDefaultKanaEntry('katakana', 'yoon')?.char, 'キャ');
  });

  test('highlightKanaSegments splits text around target character', () => {
    assert.deepEqual(highlightKanaSegments('さくら', 'さ'), [
      { text: 'さ', isMatch: true },
      { text: 'くら', isMatch: false },
    ]);

    assert.deepEqual(highlightKanaSegments('きゅうきゅうしゃ', 'きゅ'), [
      { text: 'きゅ', isMatch: true },
      { text: 'う', isMatch: false },
      { text: 'きゅ', isMatch: true },
      { text: 'うしゃ', isMatch: false },
    ]);

    assert.deepEqual(highlightKanaSegments('あめ', ''), [{ text: 'あめ', isMatch: false }]);
    assert.deepEqual(highlightKanaSegments('', 'あ'), []);
  });

  test('getStrokeSequencesForKana resolves single and compound kana', () => {
    const single = getStrokeSequencesForKana('あ');
    assert.equal(single.length, 1);
    assert.equal(single[0].strokes.length, 3);

    const compound = getStrokeSequencesForKana('きゃ');
    assert.equal(compound.length, 2);
    assert.equal(compound[0].char, 'き');
    assert.equal(compound[1].char, 'ゃ');
  });

  test('parseSvgStartPoint extracts M coordinates', () => {
    assert.deepEqual(parseSvgStartPoint('M25.5,31.25c1.5,0.5'), { x: 25.5, y: 31.25 });
    assert.deepEqual(parseSvgStartPoint('M 10 42 L 50 42'), { x: 10, y: 42 });
    assert.deepEqual(parseSvgStartPoint('invalid'), { x: 20, y: 20 });
  });
});

describe('speech utility', () => {
  test('returns false safely when window.speechSynthesis is unavailable', () => {
    assert.equal(speakJapanese('あ'), false);
    assert.equal(speakJapanese(''), false);
  });
});

