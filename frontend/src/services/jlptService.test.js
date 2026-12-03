import { test, describe, afterEach } from 'node:test';
import assert from 'node:assert/strict';
import axiosClient from './api/axiosClient.js';
import jlptService from './jlptService.js';

describe('jlptService unit tests', () => {
  const originalGet = axiosClient.get;
  const originalPost = axiosClient.post;
  const originalPut = axiosClient.put;

  afterEach(() => {
    axiosClient.get = originalGet;
    axiosClient.post = originalPost;
    axiosClient.put = originalPut;
  });

  test('getRoadmapOverview, getLevelDetail, getTopicDetail, and getTopicQuiz unwrap data cleanly', async () => {
    const calls = [];
    axiosClient.get = async (url) => {
      calls.push(url);
      return { success: true, data: { ok: true, url } };
    };

    const overview = await jlptService.getRoadmapOverview();
    const level = await jlptService.getLevelDetail('N5');
    const topic = await jlptService.getTopicDetail(1);
    const quiz = await jlptService.getTopicQuiz(1);

    assert.equal(overview.ok, true);
    assert.equal(level.url, '/jlpt/levels/N5');
    assert.equal(topic.url, '/jlpt/topics/1');
    assert.equal(quiz.url, '/jlpt/topics/1/quiz');
    assert.deepEqual(calls, [
      '/jlpt/roadmap',
      '/jlpt/levels/N5',
      '/jlpt/topics/1',
      '/jlpt/topics/1/quiz',
    ]);
  });

  test('submitTopicQuiz, updateItemProgress, and saveTopicToFlashcardDeck send expected payloads', async () => {
    const postCalls = [];
    const putCalls = [];

    axiosClient.post = async (url, body) => {
      postCalls.push({ url, body });
      return { success: true, data: { url, body } };
    };
    axiosClient.put = async (url, body) => {
      putCalls.push({ url, body });
      return { success: true, data: { learned: true } };
    };

    await jlptService.submitTopicQuiz(21, [{ questionKey: 'G-1', selectedAnswer: 'は' }]);
    await jlptService.updateItemProgress({ itemType: 'VOCAB', itemId: 1001, status: 'LEARNED' });
    await jlptService.saveTopicToFlashcardDeck(1, { deckName: '  N5 Chào hỏi  ' });

    assert.deepEqual(postCalls, [
      {
        url: '/jlpt/topics/21/quiz/submit',
        body: { answers: [{ questionKey: 'G-1', selectedAnswer: 'は' }] },
      },
      {
        url: '/jlpt/topics/1/flashcard-deck',
        body: { deckName: 'N5 Chào hỏi' },
      },
    ]);
    assert.deepEqual(putCalls, [
      {
        url: '/jlpt/progress/items',
        body: { itemType: 'VOCAB', itemId: 1001, status: 'LEARNED' },
      },
    ]);
  });
});

