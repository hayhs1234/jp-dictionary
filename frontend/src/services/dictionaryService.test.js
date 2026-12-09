import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import axiosClient from './api/axiosClient.js';
import dictionaryService, { formatDictionaryError } from './dictionaryService.js';

describe('Frontend dictionaryService unit tests', () => {
  test('search returns matching fallback words when query matches', async () => {
    const results = await dictionaryService.search({ q: 'taberu' });
    assert.ok(Array.isArray(results));
    assert.ok(results.length > 0);
    assert.equal(results[0].kanji, '食べる');
    assert.equal(results[0].hiragana, 'たべる');
    assert.equal(results[0].pitchAccent, '[2] 中高 (Nakadaka)');
    assert.equal(results[0].primaryMeaning, 'ăn, dùng bữa');
  });

  test('search returns empty array when query does not match any word', async () => {
    const results = await dictionaryService.search({ q: 'nonexistentword999' });
    assert.ok(Array.isArray(results));
    assert.equal(results.length, 0);
  });

  test('search filters by JLPT level correctly', async () => {
    const results = await dictionaryService.search({ q: '', jlpt: 'N5' });
    assert.ok(Array.isArray(results));
    assert.ok(results.every((w) => w.jlptLevel === 'N5'));
  });

  test('getSuggestions returns autocomplete items matching query', async () => {
    const suggestions = await dictionaryService.getSuggestions('nhật');
    assert.ok(Array.isArray(suggestions));
    assert.ok(suggestions.length > 0);
    assert.ok(suggestions.some((s) => s.term === '日本語'));
  });

  test('getWordDetail returns complete word detail with breakdown and examples', async () => {
    const word = await dictionaryService.getWordDetail(100);
    assert.ok(word);
    assert.equal(word.kanji, '木漏れ日');
    assert.ok(Array.isArray(word.kanjiBreakdown));
    assert.equal(word.kanjiBreakdown.length, 3);
    assert.ok(Array.isArray(word.examples));
    assert.ok(word.examples.length >= 2);
    assert.ok(Array.isArray(word.senses));
    assert.equal(word.senses.length, 1);
  });

  test('search and getWordDetail return multiple senses for polysemous words', async () => {
    const results = await dictionaryService.search({ q: '直す' });
    assert.ok(Array.isArray(results));
    assert.ok(results.length > 0);
    const word = results[0];
    assert.equal(word.kanji, '直す');
    assert.ok(Array.isArray(word.senses));
    assert.equal(word.senses.length, 4);
    assert.equal(word.senses[0].senseOrder, 1);
    assert.equal(word.senses[0].meaning, 'sửa chữa, chỉnh sửa (đồ vật hỏng)');
    assert.equal(word.senses[1].senseOrder, 2);
    assert.equal(word.senses[1].meaning, 'đính chính, sửa lỗi sai, chữa trị');
    assert.equal(word.primaryMeaning, 'sửa chữa, chỉnh sửa');
  });

  test('search filters by POS type correctly (noun, verb, adj)', async () => {
    const verbs = await dictionaryService.search({ q: '', type: 'verb' });
    assert.ok(Array.isArray(verbs));
    assert.ok(verbs.length > 0);
    assert.ok(verbs.every((w) => w.partOfSpeech.includes('Động từ') || w.partOfSpeech.includes('動')));

    const nouns = await dictionaryService.search({ q: '', type: 'noun' });
    assert.ok(Array.isArray(nouns));
    assert.ok(nouns.length > 0);
    assert.ok(nouns.every((w) => w.partOfSpeech.includes('Danh từ') || w.partOfSpeech.includes('名')));

    const adjs = await dictionaryService.search({ q: '', type: 'adj' });
    assert.ok(Array.isArray(adjs));
    assert.ok(adjs.length > 0);
    assert.ok(adjs.every((w) => w.partOfSpeech.includes('Tính từ') || w.partOfSpeech.includes('形')));

    const adverbs = await dictionaryService.search({ q: '', type: 'adverb' });
    assert.ok(Array.isArray(adverbs));
    assert.ok(!adverbs.some((w) => w.kanji === '食べる'));

    const others = await dictionaryService.search({ q: '', type: 'other' });
    assert.ok(Array.isArray(others));
    assert.equal(others.length, 0);
  });

  test('searchKanji and getKanji call expected endpoints and unwrap ApiResponse data', async () => {
    const originalGet = axiosClient.get;
    try {
      axiosClient.get = async (url, config) => {
        if (url === '/dictionary/kanji') {
          assert.deepEqual(config, {
            params: { q: '苺', jlpt: 'other', page: 0, size: 24 },
          });
          return {
            data: {
              items: [{ character: '苺', strokeCount: 8 }],
              page: 0,
              size: 24,
              totalItems: 1,
              totalPages: 1,
            },
          };
        }
        assert.equal(url, `/dictionary/kanji/${encodeURIComponent('苺')}`);
        return {
          data: {
            character: '苺',
            strokeCount: 8,
            jlptLevel: 'Cấp độ Ngoài JLPT',
          },
        };
      };

      const page = await dictionaryService.searchKanji({ q: ' 苺 ', jlpt: 'other' });
      assert.equal(page.items.length, 1);
      assert.equal(page.items[0].character, '苺');

      const detail = await dictionaryService.getKanji(' 苺 ');
      assert.equal(detail.character, '苺');
      assert.equal(detail.strokeCount, 8);
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('search with throwOnError rethrows API errors instead of returning fallback words', async () => {
    const originalGet = axiosClient.get;
    try {
      let capturedConfig = null;
      axiosClient.get = async (_url, config) => {
        capturedConfig = config;
        const err = new Error('Network Error');
        throw err;
      };

      await assert.rejects(
        () => dictionaryService.search({ q: '食べる' }, { throwOnError: true }),
        (err) => err instanceof Error && err.message === 'Network Error'
      );
      assert.equal(capturedConfig?.timeout, 10000);
      assert.deepEqual(capturedConfig?.params, { q: '食べる' });
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('getSuggestions with throwOnError rethrows API errors and passes timeout', async () => {
    const originalGet = axiosClient.get;
    try {
      let capturedConfig = null;
      axiosClient.get = async (url, config) => {
        assert.equal(url, '/dictionary/suggest');
        capturedConfig = config;
        throw { response: { status: 500, data: { message: 'Lỗi máy chủ tìm kiếm' } } };
      };

      await assert.rejects(
        () => dictionaryService.getSuggestions('たべ', { throwOnError: true }),
        (err) => err?.response?.status === 500
      );
      assert.equal(capturedConfig?.timeout, 10000);
      assert.deepEqual(capturedConfig?.params, { q: 'たべ' });
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('getWordDetail with throwOnError rethrows API errors and rejects missing kanji payload', async () => {
    const originalGet = axiosClient.get;
    try {
      axiosClient.get = async (_url, config) => {
        assert.equal(config?.timeout, 10000);
        throw { code: 'ECONNABORTED', message: 'timeout of 10000ms exceeded' };
      };

      await assert.rejects(
        () => dictionaryService.getWordDetail(1, { throwOnError: true }),
        (err) => err?.code === 'ECONNABORTED'
      );

      axiosClient.get = async () => ({ data: null });
      await assert.rejects(
        () => dictionaryService.getWordDetail(1, { throwOnError: true }),
        /Invalid word detail response/
      );
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('formatDictionaryError formats timeout, network, backend, and default errors', () => {
    assert.match(
      formatDictionaryError({ code: 'ECONNABORTED', message: 'timeout of 10000ms exceeded' }),
      /quá thời gian/i
    );
    assert.match(
      formatDictionaryError(new Error('Network Error')),
      /Không thể kết nối/i
    );
    assert.equal(
      formatDictionaryError({ response: { status: 500, data: { message: 'Dịch vụ tạm ngưng' } } }),
      'Dịch vụ tạm ngưng'
    );
    assert.equal(formatDictionaryError(null, 'Lỗi mặc định'), 'Lỗi mặc định');
  });
});

