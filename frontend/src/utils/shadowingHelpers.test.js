import test from 'node:test';
import assert from 'node:assert/strict';
import {
  extractYouTubeId,
  formatTimestamp,
  findActiveSegmentIndex,
  tokensToRomaji,
} from './shadowingHelpers.js';

test('extractYouTubeId parses supported YouTube formats and rejects invalid hosts', () => {
  assert.equal(extractYouTubeId('https://www.youtube.com/watch?v=dQw4w9WgXcQ'), 'dQw4w9WgXcQ');
  assert.equal(extractYouTubeId('https://youtu.be/dQw4w9WgXcQ?t=10'), 'dQw4w9WgXcQ');
  assert.equal(extractYouTubeId('https://www.youtube.com/shorts/AbCdEfGh_1-'), 'AbCdEfGh_1-');
  assert.equal(extractYouTubeId('https://www.youtube.com/embed/dQw4w9WgXcQ'), 'dQw4w9WgXcQ');
  assert.equal(extractYouTubeId('dQw4w9WgXcQ'), 'dQw4w9WgXcQ');
  assert.equal(extractYouTubeId('https://evil-youtube.com/watch?v=dQw4w9WgXcQ'), null);
  assert.equal(extractYouTubeId(''), null);
});

test('formatTimestamp formats mm:ss and hh:mm:ss', () => {
  assert.equal(formatTimestamp(0), '00:00');
  assert.equal(formatTimestamp(65_000), '01:05');
  assert.equal(formatTimestamp(3_661_000), '1:01:01');
});

test('findActiveSegmentIndex locates active dialogue line by timestamp', () => {
  const segments = [
    { startMs: 0, endMs: 2000 },
    { startMs: 2500, endMs: 5000 },
    { startMs: 5500, endMs: 8000 },
  ];
  assert.equal(findActiveSegmentIndex(segments, 100), 0);
  assert.equal(findActiveSegmentIndex(segments, 3000), 1);
  assert.equal(findActiveSegmentIndex(segments, 7900), 2);
  assert.equal(findActiveSegmentIndex([], 1000), -1);
});

test('tokensToRomaji converts kana readings with spacing', () => {
  const romaji = tokensToRomaji([
    { surface: '今日', reading: 'きょう', partOfSpeech: 'NOUN' },
    { surface: 'は', reading: 'は', partOfSpeech: 'PARTICLE' },
    { surface: '。', reading: '。', partOfSpeech: 'PUNCTUATION' },
  ]);
  assert.equal(romaji, 'kyou ha');
});

