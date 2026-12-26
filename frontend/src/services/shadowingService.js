import axiosClient from './api/axiosClient.js';
import { tokenUtils } from '../utils/token.js';

const API_BASE_URL =
  (typeof import.meta !== 'undefined' && import.meta.env?.VITE_API_BASE_URL) || '/api';

export const shadowingService = {
  async listVideos({ jlptLevel = '', featured, q = '', page = 0, size = 12 } = {}) {
    const params = { page, size };
    if (jlptLevel) {
      params.jlptLevel = jlptLevel;
    }
    if (typeof featured === 'boolean') {
      params.featured = featured;
    }
    if (q && q.trim()) {
      params.q = q.trim();
    }
    const response = await axiosClient.get('/shadowing/videos', { params });
    return response?.data ?? response;
  },

  async getVideoDetail(videoId) {
    const response = await axiosClient.get(`/shadowing/videos/${videoId}`);
    return response?.data ?? response;
  },

  async analyzeSegment(videoId, segmentId) {
    const response = await axiosClient.get(
      `/shadowing/videos/${videoId}/segments/${segmentId}/analysis`
    );
    return response?.data ?? response;
  },

  async importFromYouTube(youtubeUrl) {
    const response = await axiosClient.post('/shadowing/videos/import', {
      youtubeUrl: (youtubeUrl || '').trim(),
    });
    return response?.data ?? response;
  },

  async importFromSubtitleFile({ youtubeUrl, title = '', file }) {
    const formData = new FormData();
    formData.append('youtubeUrl', (youtubeUrl || '').trim());
    if (title && title.trim()) {
      formData.append('title', title.trim());
    }
    formData.append('file', file);
    const response = await axiosClient.post('/shadowing/videos/import-file', formData, {
      headers: { 'Content-Type': 'multipart/form-data' },
    });
    return response?.data ?? response;
  },

  async translateVideo(videoId) {
    const response = await axiosClient.post(`/shadowing/videos/${videoId}/translate`);
    return response?.data ?? response;
  },

  async listHistory({ page = 0, size = 12 } = {}) {
    const response = await axiosClient.get('/shadowing/history', {
      params: { page, size },
    });
    return response?.data ?? response;
  },

  async updateHistory(videoId, lastPositionMs) {
    const response = await axiosClient.put(`/shadowing/history/${videoId}`, {
      lastPositionMs: Math.max(0, Math.floor(Number(lastPositionMs) || 0)),
    });
    return response?.data ?? response;
  },

  updateHistoryKeepalive(videoId, lastPositionMs) {
    if (typeof window === 'undefined' || typeof window.fetch !== 'function') {
      return Promise.resolve();
    }
    const token = tokenUtils.getToken();
    if (!token) {
      return Promise.resolve();
    }
    const payload = JSON.stringify({
      lastPositionMs: Math.max(0, Math.floor(Number(lastPositionMs) || 0)),
    });
    return window
      .fetch(`${API_BASE_URL}/shadowing/history/${videoId}`, {
        method: 'PUT',
        keepalive: true,
        headers: {
          'Content-Type': 'application/json',
          Authorization: `Bearer ${token}`,
        },
        body: payload,
      })
      .catch(() => {});
  },

  async listAdminVideos({ page = 0, size = 20 } = {}) {
    const response = await axiosClient.get('/admin/shadowing/videos', {
      params: { page, size },
    });
    return response?.data ?? response;
  },

  async updateAdminVideo(videoId, payload) {
    const response = await axiosClient.patch(`/admin/shadowing/videos/${videoId}`, payload);
    return response?.data ?? response;
  },

  async deleteAdminVideo(videoId) {
    const response = await axiosClient.delete(`/admin/shadowing/videos/${videoId}`);
    return response?.data ?? response;
  },
};

export function extractShadowingError(error) {
  const status = error?.response?.status || 0;
  const rawPayload = error?.response?.data;
  const payload = rawPayload && typeof rawPayload === 'object' ? rawPayload : null;
  const errorCode = payload?.data?.errorCode || null;
  let fallbackMessage = '';
  if (status === 413) {
    fallbackMessage = 'Dung lượng file phụ đề vượt quá giới hạn 2 MB.';
  } else if (status === 504) {
    fallbackMessage = 'Yêu cầu xử lý quá lâu và đã hết thời gian chờ (504). Vui lòng thử lại sau.';
  }
  const message =
    payload?.message ||
    fallbackMessage ||
    error?.message ||
    'Đã xảy ra lỗi khi xử lý video shadowing.';
  return { errorCode, message, status };
}

export default shadowingService;

