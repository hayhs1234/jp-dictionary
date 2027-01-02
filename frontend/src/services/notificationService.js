import axiosClient from './api/axiosClient.js';

function unwrapData(res) {
  return res?.data !== undefined ? res.data : res;
}

export const notificationService = {
  async listNotifications({ page = 0, size = 15 } = {}) {
    const res = await axiosClient.get('/notifications', {
      params: { page, size },
    });
    return unwrapData(res);
  },

  async getUnreadCount() {
    const res = await axiosClient.get('/notifications/unread-count');
    return unwrapData(res);
  },

  async markAsRead(notificationId) {
    const res = await axiosClient.patch(`/notifications/${notificationId}/read`);
    return unwrapData(res);
  },

  async markAllAsRead() {
    const res = await axiosClient.patch('/notifications/read-all');
    return unwrapData(res);
  },
};

export default notificationService;

