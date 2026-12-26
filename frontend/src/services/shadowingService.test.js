import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import { extractShadowingError } from './shadowingService.js';

describe('shadowingService extractShadowingError', () => {
  test('prefers backend JSON message and errorCode even on HTTP 413', () => {
    const parsed = extractShadowingError({
      response: {
        status: 413,
        data: {
          message: 'Dung lượng file hoặc dữ liệu tải lên vượt quá giới hạn cho phép.',
          data: { errorCode: null },
        },
      },
      message: 'Request failed with status code 413',
    });

    assert.deepEqual(parsed, {
      errorCode: null,
      message: 'Dung lượng file hoặc dữ liệu tải lên vượt quá giới hạn cho phép.',
      status: 413,
    });
  });

  test('preserves errorCode from backend JSON error response', () => {
    const parsed = extractShadowingError({
      response: {
        status: 422,
        data: {
          message: 'Video chưa có phụ đề tiếng Nhật.',
          data: { errorCode: 'NO_SUBTITLES_AVAILABLE' },
        },
      },
    });

    assert.deepEqual(parsed, {
      errorCode: 'NO_SUBTITLES_AVAILABLE',
      message: 'Video chưa có phụ đề tiếng Nhật.',
      status: 422,
    });
  });

  test('maps Nginx HTML 413 response to friendly Vietnamese message', () => {
    const parsed = extractShadowingError({
      response: {
        status: 413,
        data: '<html><head><title>413 Request Entity Too Large</title></head></html>',
      },
      message: 'Request failed with status code 413',
    });

    assert.deepEqual(parsed, {
      errorCode: null,
      message: 'Dung lượng file phụ đề vượt quá giới hạn 2 MB.',
      status: 413,
    });
  });

  test('maps Nginx HTML 504 response to friendly Vietnamese message', () => {
    const parsed = extractShadowingError({
      response: {
        status: 504,
        data: '<html><head><title>504 Gateway Time-out</title></head></html>',
      },
      message: 'Request failed with status code 504',
    });

    assert.deepEqual(parsed, {
      errorCode: null,
      message: 'Yêu cầu xử lý quá lâu và đã hết thời gian chờ (504). Vui lòng thử lại sau.',
      status: 504,
    });
  });

  test('falls back to error message or generic text on network errors', () => {
    assert.deepEqual(extractShadowingError({ message: 'Network Error' }), {
      errorCode: null,
      message: 'Network Error',
      status: 0,
    });

    assert.deepEqual(extractShadowingError({}), {
      errorCode: null,
      message: 'Đã xảy ra lỗi khi xử lý video shadowing.',
      status: 0,
    });
  });
});

