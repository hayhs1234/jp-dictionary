import { afterEach, describe, test } from 'node:test';
import assert from 'node:assert/strict';
import axiosClient from './api/axiosClient.js';
import shadowingService, { extractShadowingError } from './shadowingService.js';

describe('shadowingService API methods', () => {
  const originalGet = axiosClient.get;
  const originalPost = axiosClient.post;
  const originalPut = axiosClient.put;
  const originalPatch = axiosClient.patch;
  const originalDelete = axiosClient.delete;
  const hadWindow = Object.prototype.hasOwnProperty.call(globalThis, 'window');
  const originalWindow = globalThis.window;

  afterEach(() => {
    axiosClient.get = originalGet;
    axiosClient.post = originalPost;
    axiosClient.put = originalPut;
    axiosClient.patch = originalPatch;
    axiosClient.delete = originalDelete;
    if (hadWindow) {
      globalThis.window = originalWindow;
    } else {
      delete globalThis.window;
    }
  });

  test('listVideos builds query params with defaults, boolean featured, and trimmed q', async () => {
    const calls = [];
    axiosClient.get = async (url, config) => {
      calls.push({ url, config });
      return { success: true, data: { items: [], page: config.params.page } };
    };

    const defaultRes = await shadowingService.listVideos();
    const filteredRes = await shadowingService.listVideos({
      jlptLevel: 'N3',
      featured: false,
      q: '  あいさつ  ',
      page: 2,
      size: 24,
    });
    await shadowingService.listVideos({ jlptLevel: '', featured: undefined, q: '   ' });

    assert.deepEqual(defaultRes, { items: [], page: 0 });
    assert.deepEqual(filteredRes, { items: [], page: 2 });
    assert.deepEqual(calls, [
      { url: '/shadowing/videos', config: { params: { page: 0, size: 12 } } },
      {
        url: '/shadowing/videos',
        config: {
          params: { page: 2, size: 24, jlptLevel: 'N3', featured: false, q: 'あいさつ' },
        },
      },
      { url: '/shadowing/videos', config: { params: { page: 0, size: 12 } } },
    ]);
  });

  test('getVideoDetail, analyzeSegment, and translateVideo hit expected endpoints and unwrap data', async () => {
    const getCalls = [];
    const postCalls = [];
    axiosClient.get = async (url) => {
      getCalls.push(url);
      return { success: true, data: { url } };
    };
    axiosClient.post = async (url) => {
      postCalls.push(url);
      return { direct: true, url };
    };

    const detail = await shadowingService.getVideoDetail(10);
    const analysis = await shadowingService.analyzeSegment(10, 101);
    const translated = await shadowingService.translateVideo(10);

    assert.deepEqual(detail, { url: '/shadowing/videos/10' });
    assert.deepEqual(analysis, { url: '/shadowing/videos/10/segments/101/analysis' });
    assert.deepEqual(translated, { direct: true, url: '/shadowing/videos/10/translate' });
    assert.deepEqual(getCalls, [
      '/shadowing/videos/10',
      '/shadowing/videos/10/segments/101/analysis',
    ]);
    assert.deepEqual(postCalls, ['/shadowing/videos/10/translate']);
  });

  test('importFromYouTube trims youtubeUrl and handles empty inputs', async () => {
    const calls = [];
    axiosClient.post = async (url, body) => {
      calls.push({ url, body });
      return { success: true, data: { id: 1 } };
    };

    const res = await shadowingService.importFromYouTube('  https://youtu.be/dQw4w9WgXcQ  ');
    await shadowingService.importFromYouTube(null);

    assert.deepEqual(res, { id: 1 });
    assert.deepEqual(calls, [
      { url: '/shadowing/videos/import', body: { youtubeUrl: 'https://youtu.be/dQw4w9WgXcQ' } },
      { url: '/shadowing/videos/import', body: { youtubeUrl: '' } },
    ]);
  });

  test('importFromSubtitleFile sends multipart FormData with trimmed fields and optional title', async () => {
    const calls = [];
    axiosClient.post = async (url, body, config) => {
      calls.push({ url, body, config });
      return { success: true, data: { id: 30 } };
    };

    const file = new Blob(['1\n00:00:00,000 --> 00:00:01,000\nこんにちは\n'], { type: 'text/plain' });
    const res = await shadowingService.importFromSubtitleFile({
      youtubeUrl: ' https://youtu.be/sub12345678 ',
      title: '  Bài hội thoại  ',
      file,
    });
    await shadowingService.importFromSubtitleFile({
      youtubeUrl: 'https://youtu.be/sub12345678',
      title: '   ',
      file,
    });

    assert.deepEqual(res, { id: 30 });
    assert.equal(calls.length, 2);
    assert.equal(calls[0].url, '/shadowing/videos/import-file');
    assert.deepEqual(calls[0].config, { headers: { 'Content-Type': 'multipart/form-data' } });
    assert.ok(calls[0].body instanceof FormData);
    assert.equal(calls[0].body.get('youtubeUrl'), 'https://youtu.be/sub12345678');
    assert.equal(calls[0].body.get('title'), 'Bài hội thoại');
    assert.ok(calls[0].body.get('file') instanceof Blob);

    assert.equal(calls[1].body.has('title'), false);
  });

  test('listHistory and updateHistory clamp lastPositionMs to non-negative integer', async () => {
    const getCalls = [];
    const putCalls = [];
    axiosClient.get = async (url, config) => {
      getCalls.push({ url, config });
      return { success: true, data: { items: [] } };
    };
    axiosClient.put = async (url, body) => {
      putCalls.push({ url, body });
      return { success: true, data: null };
    };

    await shadowingService.listHistory();
    await shadowingService.listHistory({ page: 1, size: 6 });
    await shadowingService.updateHistory(10, 1234.9);
    await shadowingService.updateHistory(10, -50);
    await shadowingService.updateHistory(10, 'invalid');

    assert.deepEqual(getCalls, [
      { url: '/shadowing/history', config: { params: { page: 0, size: 12 } } },
      { url: '/shadowing/history', config: { params: { page: 1, size: 6 } } },
    ]);
    assert.deepEqual(putCalls, [
      { url: '/shadowing/history/10', body: { lastPositionMs: 1234 } },
      { url: '/shadowing/history/10', body: { lastPositionMs: 0 } },
      { url: '/shadowing/history/10', body: { lastPositionMs: 0 } },
    ]);
  });

  test('updateHistoryKeepalive skips without window/token, sends keepalive PUT with Bearer token, and swallows errors', async () => {
    delete globalThis.window;
    await shadowingService.updateHistoryKeepalive(10, 5000);

    const fetchCalls = [];
    globalThis.window = {
      localStorage: {
        getItem: () => null,
      },
      fetch: async (url, options) => {
        fetchCalls.push({ url, options });
        return { ok: true };
      },
    };
    await shadowingService.updateHistoryKeepalive(10, 5000);
    assert.equal(fetchCalls.length, 0);

    globalThis.window.localStorage.getItem = (key) => (key === 'access_token' ? 'jwt-abc' : null);
    await shadowingService.updateHistoryKeepalive(10, 4567.8);
    assert.deepEqual(fetchCalls, [
      {
        url: '/api/shadowing/history/10',
        options: {
          method: 'PUT',
          keepalive: true,
          headers: {
            'Content-Type': 'application/json',
            Authorization: 'Bearer jwt-abc',
          },
          body: JSON.stringify({ lastPositionMs: 4567 }),
        },
      },
    ]);

    globalThis.window.fetch = async () => {
      throw new Error('Network down');
    };
    await assert.doesNotReject(() => shadowingService.updateHistoryKeepalive(10, -10));
  });

  test('listAdminVideos, updateAdminVideo, and deleteAdminVideo call admin endpoints', async () => {
    const calls = [];
    axiosClient.get = async (url, config) => {
      calls.push({ method: 'GET', url, config });
      return { success: true, data: { items: [{ id: 10 }] } };
    };
    axiosClient.patch = async (url, payload) => {
      calls.push({ method: 'PATCH', url, payload });
      return { success: true, data: { id: 10, ...payload } };
    };
    axiosClient.delete = async (url) => {
      calls.push({ method: 'DELETE', url });
      return { success: true, data: null };
    };

    const list = await shadowingService.listAdminVideos();
    const updated = await shadowingService.updateAdminVideo(10, { featured: true, hidden: false });
    const deleted = await shadowingService.deleteAdminVideo(10);

    assert.deepEqual(list, { items: [{ id: 10 }] });
    assert.deepEqual(updated, { id: 10, featured: true, hidden: false });
    assert.deepEqual(deleted, { success: true, data: null });
    assert.deepEqual(calls, [
      { method: 'GET', url: '/admin/shadowing/videos', config: { params: { page: 0, size: 20 } } },
      { method: 'PATCH', url: '/admin/shadowing/videos/10', payload: { featured: true, hidden: false } },
      { method: 'DELETE', url: '/admin/shadowing/videos/10' },
    ]);
  });
});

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

