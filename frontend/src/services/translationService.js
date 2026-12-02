import axiosClient from './api/axiosClient.js';

export const MAX_TRANSLATE_LENGTH = 5000;

export function normalizeTranslatePayload({
  text,
  sourceLang = 'ja',
  targetLang = 'vi',
  tone = 'default',
  includeAnalysis = true,
}) {
  return {
    text: typeof text === 'string' ? text.trim() : '',
    sourceLang: sourceLang === 'vi' ? 'vi' : 'ja',
    targetLang: targetLang === 'ja' ? 'ja' : 'vi',
    tone: tone || 'default',
    includeAnalysis: Boolean(includeAnalysis),
  };
}

export const translationService = {
  async translate(params) {
    const payload = normalizeTranslatePayload(params || {});
    if (!payload.text) {
      throw new Error('Vui lòng nhập câu hoặc đoạn văn cần dịch.');
    }
    if (payload.sourceLang === payload.targetLang) {
      throw new Error('Ngôn ngữ nguồn và ngôn ngữ đích phải khác nhau.');
    }
    const response = await axiosClient.post('/translate', payload);
    return response?.data ?? response;
  },

  async getStatus() {
    const response = await axiosClient.get('/translate/status');
    return response?.data ?? response;
  },
};

export default translationService;

