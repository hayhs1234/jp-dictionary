import axiosClient from './api/axiosClient.js';
import { extractApiError } from './authService.js';

function unwrapData(res) {
  return res?.data !== undefined ? res.data : res;
}

export function extractFeedbackError(error, fallback = 'Không thể xử lý góp ý. Vui lòng thử lại.') {
  return extractApiError(error, fallback);
}

export const feedbackService = {
  async createFeedback({ category, title, content, pageUrl } = {}) {
    const cleanPageUrl = typeof pageUrl === 'string' ? pageUrl.trim() : '';
    const payload = {
      category,
      title: typeof title === 'string' ? title.trim() : '',
      content: typeof content === 'string' ? content.trim() : '',
      pageUrl: cleanPageUrl || null,
    };
    const res = await axiosClient.post('/feedbacks', payload);
    return unwrapData(res);
  },

  async listMyFeedbacks({ page = 0, size = 10 } = {}) {
    const res = await axiosClient.get('/feedbacks/me', {
      params: { page, size },
    });
    return unwrapData(res);
  },

  async getMyFeedbackDetail(feedbackId) {
    const res = await axiosClient.get(`/feedbacks/me/${feedbackId}`);
    return unwrapData(res);
  },

  async listAdminFeedbacks({ status = '', category = '', page = 0, size = 20 } = {}) {
    const params = { page, size };
    if (status) params.status = status;
    if (category) params.category = category;
    const res = await axiosClient.get('/admin/feedbacks', { params });
    return unwrapData(res);
  },

  async getAdminFeedbackDetail(feedbackId) {
    const res = await axiosClient.get(`/admin/feedbacks/${feedbackId}`);
    return unwrapData(res);
  },

  async updateAdminFeedback(feedbackId, { status, adminReply } = {}) {
    const payload = {};
    if (status !== undefined && status !== null && status !== '') {
      payload.status = status;
    }
    if (adminReply !== undefined && adminReply !== null) {
      payload.adminReply = adminReply;
    }
    const res = await axiosClient.patch(`/admin/feedbacks/${feedbackId}`, payload);
    return unwrapData(res);
  },

  async deleteAdminFeedback(feedbackId) {
    const res = await axiosClient.delete(`/admin/feedbacks/${feedbackId}`);
    return unwrapData(res);
  },
};

export default feedbackService;

