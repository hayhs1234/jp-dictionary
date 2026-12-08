import { test, describe, afterEach } from 'node:test';
import assert from 'node:assert/strict';
import axiosClient from './api/axiosClient.js';
import flashcardService from './flashcardService.js';

describe('flashcardService unit tests', () => {
  const originalGet = axiosClient.get;
  const originalPost = axiosClient.post;
  const originalPatch = axiosClient.patch;
  const originalDelete = axiosClient.delete;

  afterEach(() => {
    axiosClient.get = originalGet;
    axiosClient.post = originalPost;
    axiosClient.patch = originalPatch;
    axiosClient.delete = originalDelete;
  });

  test('getMyDecks passes optional entryId param and unwraps ApiResponse data', async () => {
    const calls = [];
    axiosClient.get = async (url, config) => {
      calls.push({ url, config });
      return {
        success: true,
        data: [{ id: 10, name: 'Từ vựng N2', cardCount: 3, containsWord: true }],
      };
    };

    const allDecks = await flashcardService.getMyDecks();
    assert.equal(allDecks.length, 1);
    assert.deepEqual(calls[0], { url: '/decks', config: undefined });

    const withEntry = await flashcardService.getMyDecks(28);
    assert.equal(withEntry[0].containsWord, true);
    assert.deepEqual(calls[1], { url: '/decks', config: { params: { entryId: 28 } } });

    const withKanji = await flashcardService.getMyDecks({ kanjiEntryId: 45 });
    assert.equal(withKanji[0].containsWord, true);
    assert.deepEqual(calls[2], { url: '/decks', config: { params: { kanjiEntryId: 45 } } });
  });

  test('addKanjiToDeck and removeKanjiFromDeck call kanji flashcard endpoints', async () => {
    const postCalls = [];
    const deleteCalls = [];

    axiosClient.post = async (url, body) => {
      postCalls.push({ url, body });
      return {
        success: true,
        data: { id: 108, deckId: 12, cardType: 'KANJI', kanjiEntryId: body.kanjiEntryId, kanji: '桜' },
      };
    };
    axiosClient.delete = async (url) => {
      deleteCalls.push(url);
      return { success: true, message: 'OK' };
    };

    const card = await flashcardService.addKanjiToDeck(12, 45);
    assert.equal(card.cardType, 'KANJI');
    assert.equal(card.kanji, '桜');

    await flashcardService.removeKanjiFromDeck(12, 45);

    assert.deepEqual(postCalls, [
      { url: '/decks/12/flashcards/kanji', body: { kanjiEntryId: 45 } },
    ]);
    assert.deepEqual(deleteCalls, ['/decks/12/flashcards/kanji/45']);
  });

  test('createDeck, updateDeckVisibility, and addWordToDeck call expected endpoints', async () => {
    const postCalls = [];
    const patchCalls = [];
    axiosClient.post = async (url, body) => {
      postCalls.push({ url, body });
      if (url === '/decks') {
        return { success: true, data: { id: 12, name: body.name, cardCount: 0, isPublic: false } };
      }
      return {
        success: true,
        data: { id: 99, deckId: 12, dictionaryEntryId: body.dictionaryEntryId, kanji: '木漏れ日' },
      };
    };
    axiosClient.patch = async (url, body) => {
      patchCalls.push({ url, body });
      return { success: true, data: { id: 12, isPublic: body.isPublic } };
    };

    const deck = await flashcardService.createDeck({
      name: 'Từ mới hôm nay',
      description: 'Ôn tập JLPT',
    });
    assert.equal(deck.id, 12);

    const card = await flashcardService.addWordToDeck(12, 28);
    assert.equal(card.kanji, '木漏れ日');

    const updated = await flashcardService.updateDeckVisibility(12, true);
    assert.equal(updated.isPublic, true);

    assert.deepEqual(postCalls, [
      { url: '/decks', body: { name: 'Từ mới hôm nay', description: 'Ôn tập JLPT' } },
      { url: '/decks/12/flashcards', body: { dictionaryEntryId: 28 } },
    ]);
    assert.deepEqual(patchCalls, [
      { url: '/decks/12/visibility', body: { isPublic: true } },
    ]);
  });

  test('getDeckFlashcards, removeWordFromDeck, and deleteDeck call expected endpoints', async () => {
    const getCalls = [];
    const deleteCalls = [];

    axiosClient.get = async (url) => {
      getCalls.push(url);
      return { success: true, data: [{ id: 1, dictionaryEntryId: 28 }] };
    };
    axiosClient.delete = async (url) => {
      deleteCalls.push(url);
      return { success: true, message: 'OK' };
    };

    const cards = await flashcardService.getDeckFlashcards(10);
    assert.equal(cards.length, 1);
    assert.deepEqual(getCalls, ['/decks/10/flashcards']);

    await flashcardService.removeWordFromDeck(10, 28);
    await flashcardService.deleteDeck(10);
    assert.deepEqual(deleteCalls, ['/decks/10/flashcards/entries/28', '/decks/10']);
  });

  test('getPublicDecks, getPublicDeckDetail, and clonePublicDeck work as expected', async () => {
    const getCalls = [];
    const postCalls = [];

    axiosClient.get = async (url, config) => {
      getCalls.push({ url, config });
      if (url === '/public-decks') {
        return {
          success: true,
          data: { items: [{ id: 10, name: 'N2 Nature' }], page: 0, size: 12, totalItems: 1, totalPages: 1 },
        };
      }
      return {
        success: true,
        data: { deck: { id: 10, name: 'N2 Nature' }, flashcards: [{ id: 1, kanji: '桜' }] },
      };
    };
    axiosClient.post = async (url, body) => {
      postCalls.push({ url, body });
      return { success: true, data: { id: 44, name: 'N2 Nature', sourceDeckId: 10 } };
    };

    const list = await flashcardService.getPublicDecks({ q: '  N2 ', sort: 'newest', page: 1, size: 6 });
    assert.equal(list.items.length, 1);
    assert.deepEqual(getCalls[0], {
      url: '/public-decks',
      config: { params: { q: 'N2', sort: 'newest', page: 1, size: 6 } },
    });

    const detail = await flashcardService.getPublicDeckDetail(10);
    assert.equal(detail.flashcards[0].kanji, '桜');
    assert.deepEqual(getCalls[1], { url: '/public-decks/10', config: undefined });

    const cloned = await flashcardService.clonePublicDeck(10);
    assert.equal(cloned.id, 44);
    assert.deepEqual(postCalls[0], { url: '/public-decks/10/clone', body: undefined });
  });

  test('getReviewOverview, getReviewSession, and submitFlashcardReview call SRS endpoints', async () => {
    const getCalls = [];
    const postCalls = [];

    axiosClient.get = async (url, config) => {
      getCalls.push({ url, config });
      if (url === '/decks/review-overview') {
        return { success: true, data: { totalCards: 20, dueCount: 5, newCount: 3, reviewedTodayCount: 2 } };
      }
      return {
        success: true,
        data: {
          deckId: 10,
          deckName: 'Từ vựng N2',
          cards: [{ flashcard: { id: 100, kanji: '桜' }, intervalPreviews: { GOOD: '1 ngày' } }],
        },
      };
    };

    axiosClient.post = async (url, body) => {
      postCalls.push({ url, body });
      return { success: true, data: { rating: body.rating, nextIntervalDays: 1 } };
    };

    const overview = await flashcardService.getReviewOverview();
    assert.equal(overview.dueCount, 5);
    assert.deepEqual(getCalls[0], { url: '/decks/review-overview', config: undefined });

    const session = await flashcardService.getReviewSession(10, {
      includeNew: false,
      dueLimit: 30,
      newLimit: 0,
    });
    assert.equal(session.deckName, 'Từ vựng N2');
    assert.deepEqual(getCalls[1], {
      url: '/decks/10/review-session',
      config: { params: { includeNew: false, dueLimit: 30, newLimit: 0 } },
    });

    const result = await flashcardService.submitFlashcardReview(10, 100, {
      rating: 'GOOD',
      responseTimeMs: 1234.6,
    });
    assert.equal(result.nextIntervalDays, 1);
    assert.deepEqual(postCalls[0], {
      url: '/decks/10/flashcards/100/review',
      body: { rating: 'GOOD', responseTimeMs: 1235 },
    });
  });
});
