import axiosClient from './api/axiosClient.js';

function unwrapData(res) {
  return res?.data !== undefined ? res.data : res;
}

export const jlptService = {
  async getRoadmapOverview() {
    const res = await axiosClient.get('/jlpt/roadmap');
    return unwrapData(res);
  },

  async getLevelDetail(level) {
    const cleanLevel = encodeURIComponent(String(level || '').trim());
    const res = await axiosClient.get(`/jlpt/levels/${cleanLevel}`);
    return unwrapData(res);
  },

  async getTopicDetail(topicId) {
    const res = await axiosClient.get(`/jlpt/topics/${topicId}`);
    return unwrapData(res);
  },

  async getTopicQuiz(topicId) {
    const res = await axiosClient.get(`/jlpt/topics/${topicId}/quiz`);
    return unwrapData(res);
  },

  async submitTopicQuiz(topicId, answers) {
    const res = await axiosClient.post(`/jlpt/topics/${topicId}/quiz/submit`, { answers });
    return unwrapData(res);
  },

  async updateItemProgress({ itemType, itemId, status }) {
    const res = await axiosClient.put('/jlpt/progress/items', {
      itemType,
      itemId,
      status,
    });
    return unwrapData(res);
  },

  async saveTopicToFlashcardDeck(topicId, payload = {}) {
    const body = {};
    if (payload?.targetDeckId) {
      body.targetDeckId = payload.targetDeckId;
    }
    if (typeof payload?.deckName === 'string' && payload.deckName.trim()) {
      body.deckName = payload.deckName.trim();
    }
    if (typeof payload?.deckDescription === 'string' && payload.deckDescription.trim()) {
      body.deckDescription = payload.deckDescription.trim();
    }
    const res = await axiosClient.post(`/jlpt/topics/${topicId}/flashcard-deck`, body);
    return unwrapData(res);
  },
};

export default jlptService;

