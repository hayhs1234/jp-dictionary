import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import {
  getNextSuggestionIndex,
  containsVietnameseDiacritics,
  shouldConvertKanaInput,
} from './searchBarHelpers.js';

describe('searchBarHelpers', () => {
  test('getNextSuggestionIndex cycles safely on ArrowDown and ArrowUp', () => {
    assert.equal(getNextSuggestionIndex(-1, 'ArrowDown', 0), -1);
    assert.equal(getNextSuggestionIndex(-1, 'ArrowDown', 3), 0);
    assert.equal(getNextSuggestionIndex(0, 'ArrowDown', 3), 1);
    assert.equal(getNextSuggestionIndex(2, 'ArrowDown', 3), 0);

    assert.equal(getNextSuggestionIndex(-1, 'ArrowUp', 3), 2);
    assert.equal(getNextSuggestionIndex(0, 'ArrowUp', 3), 2);
    assert.equal(getNextSuggestionIndex(2, 'ArrowUp', 3), 1);
    assert.equal(getNextSuggestionIndex(1, 'Escape', 3), 1);
  });

  test('containsVietnameseDiacritics detects Vietnamese letters and tone marks', () => {
    assert.equal(containsVietnameseDiacritics('ăn cơm'), true);
    assert.equal(containsVietnameseDiacritics('đi học'), true);
    assert.equal(containsVietnameseDiacritics('Ánh nắng'), true);
    assert.equal(containsVietnameseDiacritics('taberu'), false);
    assert.equal(containsVietnameseDiacritics('たべる'), false);
    assert.equal(containsVietnameseDiacritics('食べる'), false);
  });

  test('shouldConvertKanaInput avoids corrupting Vietnamese text while keeping Romaji-to-Kana working', () => {
    assert.equal(shouldConvertKanaInput('taberu'), true);
    assert.equal(shouldConvertKanaInput('nihongo'), true);
    assert.equal(shouldConvertKanaInput('たべru'), true);
    assert.equal(shouldConvertKanaInput(''), true);

    assert.equal(shouldConvertKanaInput('ăn'), false);
    assert.equal(shouldConvertKanaInput('đẹp'), false);
    assert.equal(shouldConvertKanaInput('ăn cơm'), false);
    assert.equal(shouldConvertKanaInput('an com'), false);
    assert.equal(shouldConvertKanaInput('xin chao'), false);
  });
});

