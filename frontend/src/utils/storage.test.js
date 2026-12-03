import { test, describe, afterEach } from 'node:test';
import assert from 'node:assert/strict';
import { storage } from './storage.js';

function mockLocalStorage(initialEntries = {}) {
  const store = new Map(Object.entries(initialEntries));
  globalThis.window = {
    localStorage: {
      getItem: (key) => (store.has(key) ? store.get(key) : null),
      setItem: (key, value) => store.set(key, String(value)),
      removeItem: (key) => store.delete(key),
    },
  };
  return store;
}

describe('storage tests', () => {
  afterEach(() => {
    delete globalThis.window;
  });

  test('returns defaultValue safely when window is undefined', () => {
    delete globalThis.window;
    assert.deepEqual(storage.get('missing', []), []);
    assert.doesNotThrow(() => storage.set('k', { a: 1 }));
    assert.doesNotThrow(() => storage.remove('k'));
  });

  test('serializes and parses arrays/objects cleanly', () => {
    const store = mockLocalStorage();
    const history = [{ id: '1', sourceLang: 'ja', targetLang: 'vi', sourceText: '猫', translatedText: 'Mèo' }];

    storage.set('jp_dict_translate_history_v1', history);
    assert.equal(typeof store.get('jp_dict_translate_history_v1'), 'string');
    assert.deepEqual(storage.get('jp_dict_translate_history_v1', []), history);

    storage.remove('jp_dict_translate_history_v1');
    assert.deepEqual(storage.get('jp_dict_translate_history_v1', []), []);
  });

  test('falls back to defaultValue when localStorage contains corrupt or empty values', () => {
    mockLocalStorage({
      corrupt: '[object Object]',
      empty: '',
    });

    assert.deepEqual(storage.get('corrupt', []), []);
    assert.deepEqual(storage.get('empty', []), []);
    assert.deepEqual(storage.get('nonexistent', []), []);
  });
});

