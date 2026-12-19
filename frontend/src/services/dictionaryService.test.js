import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import axiosClient from './api/axiosClient.js';
import dictionaryService, { formatDictionaryError } from './dictionaryService.js';

describe('Frontend dictionaryService unit tests', () => {
  test('search normalizes legacy array response from backend API', async () => {
    const originalGet = axiosClient.get;
    try {
      axiosClient.get = async (url, config) => {
        assert.equal(url, '/dictionary/search');
        assert.deepEqual(config.params, { q: 'taberu', page: 0, size: 2 });
        return {
          data: [
            { id: 1, kanji: '食べる', hiragana: 'たべる', primaryMeaning: 'ăn' },
            { id: 2, kanji: '飲む', hiragana: 'のむ', primaryMeaning: 'uống' },
            { id: 3, kanji: '書く', hiragana: 'かく', primaryMeaning: 'viết' },
          ],
        };
      };

      const page = await dictionaryService.search({ q: 'taberu', page: 0, size: 2 });
      assert.equal(page.items.length, 3);
      assert.equal(page.page, 0);
      assert.equal(page.size, 2);
      assert.equal(page.totalItems, 3);
      assert.equal(page.totalPages, 2);
      assert.equal(page.items[0].kanji, '食べる');
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('search returns empty page instead of fallback words on error or invalid payload when throwOnError is false', async () => {
    const originalGet = axiosClient.get;
    try {
      axiosClient.get = async () => {
        throw new Error('Network Error');
      };

      const failedPage = await dictionaryService.search({ q: 'taberu', page: 1, size: 10 });
      assert.deepEqual(failedPage, {
        items: [],
        page: 1,
        size: 10,
        totalItems: 0,
        totalPages: 0,
      });

      axiosClient.get = async () => ({ data: { invalid: true } });
      const invalidPage = await dictionaryService.search({ q: 'taberu', page: 0, size: 5 });
      assert.deepEqual(invalidPage, {
        items: [],
        page: 0,
        size: 5,
        totalItems: 0,
        totalPages: 0,
      });
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('search clamps negative or zero page and size safely on fallback empty page', async () => {
    const originalGet = axiosClient.get;
    try {
      axiosClient.get = async () => {
        throw new Error('Network Error');
      };

      const page = await dictionaryService.search({ q: 'test', page: -2, size: 0 });
      assert.deepEqual(page, {
        items: [],
        page: 0,
        size: 20,
        totalItems: 0,
        totalPages: 0,
      });
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('getSuggestions skips blank queries, returns API suggestions, and returns empty array on error', async () => {
    const originalGet = axiosClient.get;
    let calls = 0;
    try {
      axiosClient.get = async (url, config) => {
        calls++;
        assert.equal(url, '/dictionary/suggest');
        assert.deepEqual(config.params, { q: 'nhật' });
        return {
          data: [{ id: 6, term: '日本語', reading: 'にほんご', meaning: 'tiếng Nhật' }],
        };
      };

      const blankSuggestions = await dictionaryService.getSuggestions('   ');
      assert.deepEqual(blankSuggestions, []);
      assert.equal(calls, 0);

      const suggestions = await dictionaryService.getSuggestions('nhật');
      assert.equal(calls, 1);
      assert.equal(suggestions.length, 1);
      assert.equal(suggestions[0].term, '日本語');

      axiosClient.get = async () => {
        throw new Error('Network Error');
      };
      const failedSuggestions = await dictionaryService.getSuggestions('nhật');
      assert.deepEqual(failedSuggestions, []);

      axiosClient.get = async () => ({ data: { invalid: true } });
      const invalidSuggestions = await dictionaryService.getSuggestions('nhật');
      assert.deepEqual(invalidSuggestions, []);
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('getWordDetail returns API detail and returns null instead of fallback word on error or invalid payload', async () => {
    const originalGet = axiosClient.get;
    try {
      axiosClient.get = async (url) => {
        assert.equal(url, '/dictionary/words/100');
        return {
          data: {
            id: 100,
            kanji: '木漏れ日',
            senses: [{ senseOrder: 1, meaning: 'Ánh nắng lọt qua kẽ lá' }],
            kanjiBreakdown: [{ character: '木' }, { character: '漏' }, { character: '日' }],
            examples: [{ id: 1, japaneseText: '木漏れ日が美しい。' }],
          },
        };
      };

      const word = await dictionaryService.getWordDetail(100);
      assert.ok(word);
      assert.equal(word.kanji, '木漏れ日');
      assert.equal(word.kanjiBreakdown.length, 3);
      assert.equal(word.senses.length, 1);

      axiosClient.get = async () => {
        throw new Error('Network Error');
      };
      const failedWord = await dictionaryService.getWordDetail(100);
      assert.equal(failedWord, null);

      axiosClient.get = async () => ({ data: { id: 100 } });
      const invalidWord = await dictionaryService.getWordDetail(100);
      assert.equal(invalidWord, null);
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('getTrendingKanji returns API list and returns empty array on error or empty response', async () => {
    const originalGet = axiosClient.get;
    try {
      axiosClient.get = async (url) => {
        assert.equal(url, '/dictionary/trending');
        return {
          data: [{ character: '山', jlptLevel: 'N5', strokeCount: 3 }],
        };
      };

      const items = await dictionaryService.getTrendingKanji();
      assert.equal(items.length, 1);
      assert.equal(items[0].character, '山');

      axiosClient.get = async () => ({ data: [] });
      assert.deepEqual(await dictionaryService.getTrendingKanji(), []);

      axiosClient.get = async () => {
        throw new Error('Network Error');
      };
      assert.deepEqual(await dictionaryService.getTrendingKanji(), []);
    } finally {
      axiosClient.get = originalGet;
    }
  });

  test('search unwraps paginated WordPageDto response from backend API', async () => {
    const originalGet = axiosClient.get;
    try {
      axiosClient.get = async (url, config) => {
        assert.equal(url, '/dictionary/search');
        assert.deepEqual(config.params, { q: '食べ', jlpt: 'N5', page: 1, size: 10 });
        return {
          data: {
            items: [{ id: 1, kanji: '食べる' }],
            page: 1,
            size: 10,
            totalItems: 11,
            totalPages: 2,
          },
        };
      };

      const page = await dictionaryService.search(
        { q: '食べ', jlpt: 'N5', page: 1, size: 10 },
        { throwOnError: true }
      );
      assert.equal(page.items.length, 1);
      assert.equal(page.page, 1);
      assert.equal(page.size, 10);
      assert.equal(page.totalItems, 11);
      assert.equal(page.totalPages, 2);
    } finally {
      axiosClient.get = originalGet;
    }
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
        assert.equal(typeof config?.timeout, 'number');
        assert.ok(config.timeout > 0 && config.timeout <= 10000);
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

