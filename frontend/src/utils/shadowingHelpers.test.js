import test from 'node:test';
import assert from 'node:assert/strict';
import {
  extractYouTubeId,
  formatTimestamp,
  findActiveSegmentIndex,
  tokensToRomaji,
  isNearVideoEnd,
  normalizeResumePosition,
  computeResumeProgress,
  shouldFetchSegmentAnalysis,
  MAX_SUBTITLE_FILE_BYTES,
  validateSubtitleFile,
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

test('isNearVideoEnd handles short, standard, long, and unknown duration videos', () => {
  assert.equal(isNearVideoEnd(3_700, 4), false);
  assert.equal(isNearVideoEnd(3_800, 4), true);
  assert.equal(isNearVideoEnd(54_000, 60), false);
  assert.equal(isNearVideoEnd(55_000, 60), true);
  assert.equal(isNearVideoEnd(569_000, 600), false);
  assert.equal(isNearVideoEnd(570_000, 600), true);
  assert.equal(isNearVideoEnd(50_000, 0), false);
});

test('normalizeResumePosition filters tiny positions and resets near end', () => {
  assert.equal(normalizeResumePosition(0, 120), null);
  assert.equal(normalizeResumePosition(500, 120), null);
  assert.equal(normalizeResumePosition(0, 120, { forceZero: true }), 0);
  assert.equal(normalizeResumePosition(1_250.9, 120), 1_250);
  assert.equal(normalizeResumePosition(116_000, 120), 0);
  assert.equal(normalizeResumePosition(-10, 120), 0);
});

test('computeResumeProgress returns progress metadata only for active mid-video positions', () => {
  assert.deepEqual(computeResumeProgress(0, 120), { shouldShow: false, percent: 0, label: '' });
  assert.deepEqual(computeResumeProgress(500, 120), { shouldShow: false, percent: 0, label: '' });
  assert.deepEqual(computeResumeProgress(116_000, 120), { shouldShow: false, percent: 0, label: '' });
  assert.deepEqual(computeResumeProgress(30_000, 0), { shouldShow: false, percent: 0, label: '' });

  const mid = computeResumeProgress(65_000, 130);
  assert.equal(mid.shouldShow, true);
  assert.equal(mid.percent, 50);
  assert.equal(mid.label, 'Tiếp tục từ 01:05');
});

test('shouldFetchSegmentAnalysis guards empty, loaded, failed, and in-flight segments', () => {
  assert.equal(shouldFetchSegmentAnalysis(null), false);
  assert.equal(shouldFetchSegmentAnalysis(undefined), false);
  assert.equal(shouldFetchSegmentAnalysis(''), false);
  assert.equal(shouldFetchSegmentAnalysis(0), true);
  assert.equal(shouldFetchSegmentAnalysis(10), true);

  const loadedIds = new Set([1]);
  const failedIds = new Set([2]);
  const inFlightIds = new Set([3]);

  assert.equal(
    shouldFetchSegmentAnalysis(1, { loadedIds, inFlightIds, failedIds }),
    false
  );
  assert.equal(
    shouldFetchSegmentAnalysis(2, { loadedIds, inFlightIds, failedIds }),
    false
  );
  assert.equal(
    shouldFetchSegmentAnalysis(2, { loadedIds, inFlightIds, failedIds, force: true }),
    true
  );
  assert.equal(
    shouldFetchSegmentAnalysis(3, { loadedIds, inFlightIds, failedIds }),
    false
  );
  assert.equal(
    shouldFetchSegmentAnalysis(3, { loadedIds, inFlightIds, failedIds, force: true }),
    false
  );
  assert.equal(
    shouldFetchSegmentAnalysis(4, { loadedIds, inFlightIds, failedIds }),
    true
  );
});

test('validateSubtitleFile enforces presence, extension, non-empty, and 2 MiB limit', () => {
  assert.equal(MAX_SUBTITLE_FILE_BYTES, 2 * 1024 * 1024);

  assert.deepEqual(validateSubtitleFile(null), {
    valid: false,
    error: 'Vui lòng chọn file phụ đề .srt hoặc .vtt.',
  });
  assert.deepEqual(validateSubtitleFile(undefined), {
    valid: false,
    error: 'Vui lòng chọn file phụ đề .srt hoặc .vtt.',
  });
  assert.deepEqual(validateSubtitleFile({ name: 'lesson.txt', size: 120 }), {
    valid: false,
    error: 'Chỉ hỗ trợ file phụ đề định dạng .srt hoặc .vtt.',
  });
  assert.deepEqual(validateSubtitleFile({ name: 'sub.ass', size: 120 }), {
    valid: false,
    error: 'Chỉ hỗ trợ file phụ đề định dạng .srt hoặc .vtt.',
  });
  assert.deepEqual(validateSubtitleFile({ name: 'noext', size: 120 }), {
    valid: false,
    error: 'Chỉ hỗ trợ file phụ đề định dạng .srt hoặc .vtt.',
  });
  assert.deepEqual(validateSubtitleFile({ name: 'empty.srt', size: 0 }), {
    valid: false,
    error: 'File phụ đề rỗng.',
  });
  assert.deepEqual(
    validateSubtitleFile({ name: 'oversized.vtt', size: MAX_SUBTITLE_FILE_BYTES + 1 }),
    {
      valid: false,
      error: 'File phụ đề vượt quá giới hạn 2 MB.',
    }
  );

  assert.deepEqual(validateSubtitleFile({ name: 'lesson.srt', size: 1024 }), {
    valid: true,
    error: null,
  });
  assert.deepEqual(validateSubtitleFile({ name: 'lesson.vtt', size: MAX_SUBTITLE_FILE_BYTES }), {
    valid: true,
    error: null,
  });
  assert.deepEqual(validateSubtitleFile({ name: 'LESSON.SRT', size: MAX_SUBTITLE_FILE_BYTES }), {
    valid: true,
    error: null,
  });
  assert.deepEqual(validateSubtitleFile({ name: 'CAPTION.VTT', size: 1 }), {
    valid: true,
    error: null,
  });
});

