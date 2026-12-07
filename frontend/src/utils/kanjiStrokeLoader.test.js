import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import {
  clearKanjiStrokeCache,
  extractUniqueKanji,
  fetchKanjiStrokeSequence,
  isKanjiChar,
  parseKanjiVgSvg,
  toKanjiVgHex,
} from './kanjiStrokeLoader.js';

describe('kanjiStrokeLoader', () => {
  test('isKanjiChar identifies kanji and rejects kana/latin', () => {
    assert.equal(isKanjiChar('苺'), true);
    assert.equal(isKanjiChar('木'), true);
    assert.equal(isKanjiChar('あ'), false);
    assert.equal(isKanjiChar('ア'), false);
    assert.equal(isKanjiChar('a'), false);
    assert.equal(isKanjiChar(''), false);
  });

  test('extractUniqueKanji preserves order and deduplicates', () => {
    assert.deepEqual(extractUniqueKanji('木漏れ日'), ['木', '漏', '日']);
    assert.deepEqual(extractUniqueKanji('日々食べる'), ['日', '食']);
    assert.deepEqual(extractUniqueKanji('ひらがな abc'), []);
  });

  test('toKanjiVgHex encodes kanji as 5-char lowercase hex', () => {
    assert.equal(toKanjiVgHex('木'), '06728');
    assert.equal(toKanjiVgHex('苺'), '082fa');
    assert.equal(toKanjiVgHex(''), '');
  });

  test('parseKanjiVgSvg extracts path d attributes cleanly', () => {
    const sampleSvg = `
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 109 109">
        <g id="kvg:StrokePaths_06728">
          <path id="kvg:06728-s1" d="M19.5,40.5c2.25,0.5,4.5,0.5,6.5,0.25"/>
          <path id="kvg:06728-s2" d='M52.75,11.5c1.1,1.1,1.75,2.75,1.75,4.5'/>
        </g>
        <g id="kvg:StrokeNumbers_06728">
          <text transform="matrix(1 0 0 1 12.5 41.5)">1</text>
        </g>
      </svg>
    `;
    assert.deepEqual(parseKanjiVgSvg(sampleSvg), [
      'M19.5,40.5c2.25,0.5,4.5,0.5,6.5,0.25',
      'M52.75,11.5c1.1,1.1,1.75,2.75,1.75,4.5',
    ]);
    assert.deepEqual(parseKanjiVgSvg(''), []);
  });

  test('fetchKanjiStrokeSequence fetches, caches, and falls back gracefully', async () => {
    clearKanjiStrokeCache();
    let calls = 0;
    const mockFetch = async (url) => {
      calls += 1;
      assert.ok(url.endsWith('/082fa.svg'));
      return {
        ok: true,
        text: async () => '<svg><path d="M10,20 L80,20"/><path d="M40,10 L40,90"/></svg>',
      };
    };

    const first = await fetchKanjiStrokeSequence('苺', mockFetch);
    assert.deepEqual(first, [{ char: '苺', strokes: ['M10,20 L80,20', 'M40,10 L40,90'] }]);
    assert.equal(calls, 1);

    const second = await fetchKanjiStrokeSequence('苺', mockFetch);
    assert.deepEqual(second, first);
    assert.equal(calls, 1);

    const failed = await fetchKanjiStrokeSequence('兎', async () => ({ ok: false }));
    assert.deepEqual(failed, []);
  });
});

