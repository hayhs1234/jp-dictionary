import { afterEach, describe, test } from 'node:test';
import assert from 'node:assert/strict';
import axiosClient from './api/axiosClient.js';
import feedbackService from './feedbackService.js';

describe('feedbackService API methods', () => {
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

  test('createFeedback trims fields and sends null for blank pageUrl', async () => {
    const calls = [];
    axiosClient.post = async (url, body) => {
      calls.push({ url, body });
      return { success: true, data: { id: 1 } };
    };

    const res = await feedbackService.createFeedback({
      category: 'BUG',
      title: '  Lỗi nút bấm  ',
      content: '  Không hoạt động  ',
      pageUrl: '   ',
    });

    assert.deepEqual(res, { id: 1 });
    assert.deepEqual(calls, [
      {
        url: '/feedbacks',
        body: {
          category: 'BUG',
          title: 'Lỗi nút bấm',
          content: 'Không hoạt động',
          pageUrl: null,
        },
      },
    ]);
  });

  test('listMyFeedbacks and getMyFeedbackDetail hit user endpoints', async () => {
    const calls = [];
    axiosClient.get = async (url, config) => {
      calls.push({ url, config });
      return { success: true, data: { url } };
    };

    await feedbackService.listMyFeedbacks({ page: 1, size: 10 });
    await feedbackService.getMyFeedbackDetail(42);

    assert.deepEqual(calls, [
      { url: '/feedbacks/me', config: { params: { page: 1, size: 10 } } },
      { url: '/feedbacks/me/42', config: undefined },
    ]);
  });

  test('listAdminFeedbacks omits empty filters and update/delete hit admin endpoints', async () => {
    const calls = [];
    axiosClient.get = async (url, config) => {
      calls.push({ method: 'GET', url, config });
      return { success: true, data: { items: [], pendingCount: 0 } };
    };
    axiosClient.patch = async (url, body) => {
      calls.push({ method: 'PATCH', url, body });
      return { success: true, data: { id: 7 } };
    };
    axiosClient.delete = async (url) => {
      calls.push({ method: 'DELETE', url });
      return { success: true, data: null };
    };

    await feedbackService.listAdminFeedbacks({ status: 'PENDING', category: '', page: 0, size: 20 });
    await feedbackService.updateAdminFeedback(7, { status: 'RESOLVED', adminReply: 'Đã sửa.' });
    await feedbackService.updateAdminFeedback(7, { status: 'IN_PROGRESS' });
    await feedbackService.deleteAdminFeedback(7);

    assert.deepEqual(calls, [
      {
        method: 'GET',
        url: '/admin/feedbacks',
        config: { params: { page: 0, size: 20, status: 'PENDING' } },
      },
      {
        method: 'PATCH',
        url: '/admin/feedbacks/7',
        body: { status: 'RESOLVED', adminReply: 'Đã sửa.' },
      },
      {
        method: 'PATCH',
        url: '/admin/feedbacks/7',
        body: { status: 'IN_PROGRESS' },
      },
      {
        method: 'DELETE',
        url: '/admin/feedbacks/7',
      },
    ]);
  });
});

