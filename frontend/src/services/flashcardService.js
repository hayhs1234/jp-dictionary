import axiosClient from './api/axiosClient.js';

function unwrapData(res) {
  return res?.data !== undefined ? res.data : res;
}

function buildGetDecksConfig(target = null) {
  if (!target) {
    return undefined;
  }
  if (typeof target === 'object') {
    const params = {};
    if (target.entryId) {
      params.entryId = target.entryId;
    }
    if (target.kanjiEntryId) {
      params.kanjiEntryId = target.kanjiEntryId;
    }
    return Object.keys(params).length > 0 ? { params } : undefined;
  }
  return { params: { entryId: target } };
}

export const flashcardService = {
  async getMyDecks(target = null) {
    const config = buildGetDecksConfig(target);
    const res = await axiosClient.get('/decks', config);
    return unwrapData(res);
  },

  async createDeck({ name, description = '' }) {
    const res = await axiosClient.post('/decks', { name, description });
    return unwrapData(res);
  },

  async updateDeckVisibility(deckId, isPublic) {
    const res = await axiosClient.patch(`/decks/${deckId}/visibility`, { isPublic });
    return unwrapData(res);
  },

  async deleteDeck(deckId) {
    const res = await axiosClient.delete(`/decks/${deckId}`);
    return unwrapData(res);
  },

  async getDeckFlashcards(deckId) {
    const res = await axiosClient.get(`/decks/${deckId}/flashcards`);
    return unwrapData(res);
  },

  async addWordToDeck(deckId, dictionaryEntryId) {
    const res = await axiosClient.post(`/decks/${deckId}/flashcards`, { dictionaryEntryId });
    return unwrapData(res);
  },

  async addKanjiToDeck(deckId, kanjiEntryId) {
    const res = await axiosClient.post(`/decks/${deckId}/flashcards/kanji`, { kanjiEntryId });
    return unwrapData(res);
  },

  async removeWordFromDeck(deckId, dictionaryEntryId) {
    const res = await axiosClient.delete(
      `/decks/${deckId}/flashcards/entries/${dictionaryEntryId}`
    );
    return unwrapData(res);
  },

  async removeKanjiFromDeck(deckId, kanjiEntryId) {
    const res = await axiosClient.delete(
      `/decks/${deckId}/flashcards/kanji/${kanjiEntryId}`
    );
    return unwrapData(res);
  },

  async getPublicDecks({ q = '', sort = 'popular', page = 0, size = 12 } = {}) {
    const params = { sort, page, size };
    if (q && q.trim()) {
      params.q = q.trim();
    }
    const res = await axiosClient.get('/public-decks', { params });
    return unwrapData(res);
  },

  async getPublicDeckDetail(deckId) {
    const res = await axiosClient.get(`/public-decks/${deckId}`);
    return unwrapData(res);
  },

  async clonePublicDeck(deckId, customName = '') {
    const cleanName = typeof customName === 'string' ? customName.trim() : '';
    const payload = cleanName ? { name: cleanName } : undefined;
    const res = await axiosClient.post(`/public-decks/${deckId}/clone`, payload);
    return unwrapData(res);
  },

  async getReviewOverview() {
    const res = await axiosClient.get('/decks/review-overview');
    return unwrapData(res);
  },

  async getReviewSession(
    deckId,
    { includeNew = true, dueLimit = 50, newLimit = 20 } = {}
  ) {
    const res = await axiosClient.get(`/decks/${deckId}/review-session`, {
      params: { includeNew, dueLimit, newLimit },
    });
    return unwrapData(res);
  },

  async submitFlashcardReview(deckId, flashcardId, { rating, responseTimeMs = null }) {
    const payload = { rating };
    if (responseTimeMs !== null && responseTimeMs !== undefined) {
      payload.responseTimeMs = Math.max(0, Math.round(responseTimeMs));
    }
    const res = await axiosClient.post(
      `/decks/${deckId}/flashcards/${flashcardId}/review`,
      payload
    );
    return unwrapData(res);
  },
};

export default flashcardService;
