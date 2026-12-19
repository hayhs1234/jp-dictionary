import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import { isChunkLoadError } from './errorBoundaryHelpers.js';

describe('errorBoundaryHelpers', () => {
  test('detects explicit ChunkLoadError name', () => {
    const err = new Error('Some chunk failed');
    err.name = 'ChunkLoadError';
    assert.equal(isChunkLoadError(err), true);
  });

  test('detects Vite/Chrome, Safari, and generic dynamic import errors', () => {
    assert.equal(
      isChunkLoadError(
        new TypeError('Failed to fetch dynamically imported module: https://app.local/assets/KanaPage-abc.js')
      ),
      true
    );
    assert.equal(
      isChunkLoadError(new TypeError('Importing a module script failed.')),
      true
    );
    assert.equal(isChunkLoadError(new Error('Loading chunk 12 failed.')), true);
    assert.equal(isChunkLoadError(new Error('Loading CSS chunk 3 failed.')), true);
  });

  test('returns false for regular runtime errors and empty values', () => {
    assert.equal(isChunkLoadError(new TypeError('Cannot read properties of undefined')), false);
    assert.equal(isChunkLoadError(new Error('Unexpected render error')), false);
    assert.equal(isChunkLoadError(null), false);
    assert.equal(isChunkLoadError(undefined), false);
  });
});

