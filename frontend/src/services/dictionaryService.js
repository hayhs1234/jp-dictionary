import axiosClient from './api/axiosClient.js';
import { extractApiError } from './authService.js';

const DICTIONARY_REQUEST_TIMEOUT_MS = 10000;
const KANJI_REQUEST_TIMEOUT_MS = 5000;

export function formatDictionaryError(
  error,
  fallback = 'Không thể kết nối tới máy chủ từ điển. Vui lòng thử lại.'
) {
  if (!error) {
    return fallback;
  }

  const message = String(error.message || '').toLowerCase();
  if (error.code === 'ECONNABORTED' || message.includes('timeout')) {
    return 'Yêu cầu tra cứu quá thời gian chờ. Vui lòng thử lại.';
  }

  if (!error.response) {
    return 'Không thể kết nối tới máy chủ từ điển. Vui lòng kiểm tra kết nối mạng hoặc thử lại sau.';
  }

  return extractApiError(error, fallback);
}

function normalizeWordPage(data, fallbackPage = 0, fallbackSize = 20) {
  if (data && Array.isArray(data.items)) {
    const size = Number.isFinite(data.size) && data.size > 0 ? data.size : fallbackSize;
    const totalItems = Number.isFinite(data.totalItems) ? data.totalItems : data.items.length;
    const totalPages = Number.isFinite(data.totalPages)
      ? data.totalPages
      : totalItems > 0
        ? Math.ceil(totalItems / size)
        : 0;
    return {
      items: data.items,
      page: Number.isFinite(data.page) ? data.page : fallbackPage,
      size,
      totalItems,
      totalPages,
    };
  }
  if (Array.isArray(data)) {
    const totalItems = data.length;
    return {
      items: data,
      page: fallbackPage,
      size: fallbackSize,
      totalItems,
      totalPages: totalItems > 0 ? Math.ceil(totalItems / fallbackSize) : 0,
    };
  }
  return null;
}

function emptyWordPage(page = 0, size = 20) {
  return { items: [], page, size, totalItems: 0, totalPages: 0 };
}

export const dictionaryService = {
  /**
   * Search for vocabulary words matching query and filters
   */
  async search(params = {}, { throwOnError = false } = {}) {
    const safePage = Math.max(0, Number.parseInt(params.page ?? 0, 10) || 0);
    const safeSize = Math.max(1, Number.parseInt(params.size ?? 20, 10) || 20);
    try {
      const res = await axiosClient.get('/dictionary/search', {
        params,
        timeout: DICTIONARY_REQUEST_TIMEOUT_MS,
      });
      const data = res?.data !== undefined ? res.data : res;
      const normalized = normalizeWordPage(data, safePage, safeSize);
      if (normalized) {
        return normalized;
      }
      if (throwOnError) {
        throw new Error('Phản hồi từ máy chủ tra cứu không hợp lệ.');
      }
      return emptyWordPage(safePage, safeSize);
    } catch (err) {
      if (throwOnError) {
        throw err;
      }
      return emptyWordPage(safePage, safeSize);
    }
  },

  /**
   * Get suggestions for search autocomplete
   */
  async getSuggestions(query = '', { throwOnError = false } = {}) {
    if (!query.trim()) return [];
    try {
      const res = await axiosClient.get('/dictionary/suggest', {
        params: { q: query },
        timeout: DICTIONARY_REQUEST_TIMEOUT_MS,
      });
      const data = res?.data !== undefined ? res.data : res;
      if (Array.isArray(data)) {
        return data;
      }
      if (throwOnError) {
        throw new Error('Phản hồi gợi ý không hợp lệ.');
      }
      return [];
    } catch (err) {
      if (throwOnError) {
        throw err;
      }
      return [];
    }
  },

  /**
   * Get detail of a specific word by ID
   */
  async getWordDetail(id, { throwOnError = false } = {}) {
    try {
      const res = await axiosClient.get(`/dictionary/words/${id}`, {
        timeout: DICTIONARY_REQUEST_TIMEOUT_MS,
      });
      const data = res?.data !== undefined ? res.data : res;
      if (data && data.kanji) {
        return data;
      }
      if (throwOnError) {
        throw new Error('Invalid word detail response');
      }
      return null;
    } catch (err) {
      if (throwOnError) {
        throw err;
      }
      return null;
    }
  },

  /**
   * Search & paginate Kanji entries in local DB
   */
  async searchKanji({ q = '', jlpt = 'all', page = 0, size = 24 } = {}) {
    try {
      const res = await axiosClient.get('/dictionary/kanji', {
        params: {
          q: q.trim(),
          jlpt,
          page,
          size,
        },
      });
      const data = res?.data !== undefined ? res.data : res;
      if (data && Array.isArray(data.items)) {
        return data;
      }
    } catch {
      // fall back to empty page below
    }
    return emptyWordPage(0, size);
  },

  /**
   * Get kanji breakdown details for a single character (auto-fetches & caches if missing)
   */
  async getKanji(char) {
    const clean = String(char || '').trim();
    if (!clean) return null;
    try {
      const res = await axiosClient.get(`/dictionary/kanji/${encodeURIComponent(clean)}`, {
        timeout: KANJI_REQUEST_TIMEOUT_MS,
      });
      const data = res?.data !== undefined ? res.data : res;
      if (data && data.character) {
        return data;
      }
      return null;
    } catch {
      return null;
    }
  },

  /**
   * Get trending kanji of the day
   */
  async getTrendingKanji() {
    try {
      const res = await axiosClient.get('/dictionary/trending');
      const data = res?.data !== undefined ? res.data : res;
      if (Array.isArray(data) && data.length > 0) {
        return data;
      }
    } catch {
      // ignore
    }
    return [];
  },
};

export default dictionaryService;
