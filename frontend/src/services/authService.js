import axiosClient from './api/axiosClient.js';

function unwrapData(res) {
  return res?.data !== undefined ? res.data : res;
}

export function extractApiError(error, fallback = 'Đã xảy ra lỗi, vui lòng thử lại.') {
  const backendMessage = error?.response?.data?.message;
  if (backendMessage) return backendMessage;

  const fieldErrors = error?.response?.data?.data;
  if (fieldErrors && typeof fieldErrors === 'object') {
    const firstMsg = Object.values(fieldErrors)[0];
    if (typeof firstMsg === 'string' && firstMsg.trim()) return firstMsg;
  }

  return error?.message || fallback;
}

export const authService = {
  async register({ username, email, password, displayName, jlptTarget }) {
    const res = await axiosClient.post('/auth/register', {
      username,
      email,
      password,
      displayName,
      jlptTarget,
    });
    return unwrapData(res);
  },

  async verifyRegistrationOtp({ email, otp }) {
    const res = await axiosClient.post('/auth/register/verify-otp', { email, otp });
    return unwrapData(res);
  },

  async resendRegistrationOtp({ email }) {
    const res = await axiosClient.post('/auth/register/resend-otp', { email });
    return unwrapData(res);
  },

  async requestPasswordResetOtp({ email }) {
    const res = await axiosClient.post('/auth/forgot-password', { email });
    return unwrapData(res);
  },

  async resendPasswordResetOtp({ email }) {
    const res = await axiosClient.post('/auth/forgot-password/resend-otp', { email });
    return unwrapData(res);
  },

  async verifyPasswordResetOtp({ email, otp }) {
    const res = await axiosClient.post('/auth/forgot-password/verify-otp', { email, otp });
    return unwrapData(res);
  },

  async resetPassword({ email, resetToken, newPassword }) {
    const res = await axiosClient.post('/auth/forgot-password/reset', {
      email,
      resetToken,
      newPassword,
    });
    return unwrapData(res);
  },

  async login({ identifier, password }) {
    const res = await axiosClient.post('/auth/login', { identifier, password });
    return unwrapData(res);
  },

  async logout() {
    const res = await axiosClient.post('/auth/logout');
    return unwrapData(res);
  },

  async getCurrentUser() {
    const res = await axiosClient.get('/auth/me');
    return unwrapData(res);
  },

  async updateProfile(payload) {
    const res = await axiosClient.patch('/auth/me', payload);
    return unwrapData(res);
  },

  async getAdminUsers({ page = 0, size = 20 } = {}) {
    const res = await axiosClient.get('/admin/users', {
      params: { page, size },
    });
    return unwrapData(res);
  },
};

export default authService;
