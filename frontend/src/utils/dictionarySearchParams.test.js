import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import {
  parseDictionarySearchParams,
  buildDictionarySearchParams,
  buildDictionarySearchPath,
  hasActiveDictionaryCriteria,
  serializeSearchKey,
} from './dictionarySearchParams.js';

describe('dictionarySearchParams helpers', () => {
  test('parseDictionarySearchParams normalizes query, jlpt, and type from URLSearchParams or string', () => {
    const parsed = parseDictionarySearchParams(new URLSearchParams('q=%20%E9%A3%9F%E3%81%B9%E3%82%8B%20&jlpt=n5&type=VERB'));
    assert.deepEqual(parsed, {
      q: '食べる',
      jlpt: 'N5',
      type: 'verb',
    });

    const invalid = parseDictionarySearchParams('?q=&jlpt=N9&type=unknown');
    assert.deepEqual(invalid, {
      q: '',
      jlpt: 'all',
      type: 'all',
    });

    const empty = parseDictionarySearchParams(null);
    assert.deepEqual(empty, {
      q: '',
      jlpt: 'all',
      type: 'all',
    });
  });

  test('buildDictionarySearchParams omits blank q and default all filters', () => {
    assert.deepEqual(buildDictionarySearchParams({ q: '  ', jlpt: 'all', type: 'all' }), {});
    assert.deepEqual(buildDictionarySearchParams({ q: ' 食べる ', jlpt: 'n5', type: 'all' }), {
      q: '食べる',
      jlpt: 'N5',
    });
    assert.deepEqual(buildDictionarySearchParams({ q: '', jlpt: 'all', type: 'ADVERB' }), {
      type: 'adverb',
    });
  });

  test('buildDictionarySearchPath constructs clean /search URLs', () => {
    assert.equal(buildDictionarySearchPath({ q: '', jlpt: 'all', type: 'all' }), '/search');
    assert.equal(buildDictionarySearchPath({ q: '食べる', jlpt: 'N5', type: 'all' }), '/search?q=%E9%A3%9F%E3%81%B9%E3%82%8B&jlpt=N5');
    assert.equal(buildDictionarySearchPath({ q: '', jlpt: 'N4', type: 'adj' }), '/search?jlpt=N4&type=adj');
  });

  test('hasActiveDictionaryCriteria detects whether query or any filter is active', () => {
    assert.equal(hasActiveDictionaryCriteria({ q: '', jlpt: 'all', type: 'all' }), false);
    assert.equal(hasActiveDictionaryCriteria({ q: '   ', jlpt: 'all', type: 'all' }), false);
    assert.equal(hasActiveDictionaryCriteria({ q: '本', jlpt: 'all', type: 'all' }), true);
    assert.equal(hasActiveDictionaryCriteria({ q: '', jlpt: 'N5', type: 'all' }), true);
    assert.equal(hasActiveDictionaryCriteria({ q: '', jlpt: 'all', type: 'noun' }), true);
  });

  test('serializeSearchKey returns canonical key for deduplicating URL sync', () => {
    assert.equal(
      serializeSearchKey({ q: ' 食べる ', jlpt: 'n5', type: 'VERB' }),
      '食べる|N5|verb'
    );
    assert.equal(
      serializeSearchKey({ q: '', jlpt: 'invalid', type: '' }),
      '|all|all'
    );
  });
});

