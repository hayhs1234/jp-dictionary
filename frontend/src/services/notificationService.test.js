import { afterEach, describe, test } from 'node:test';
import assert from 'node:assert/strict';
import axiosClient from './api/axiosClient.js';
import notificationService from './notificationService.js';

describe('notificationService API methods', () => {
  const originalGet = axiosClient.get;
  const originalPatch = axiosClient.patch;

  afterEach(() => {
    axiosClient.get = originalGet;
    axiosClient.patch = originalPatch;
  });

  test('listNotifications and getUnreadCount call expected endpoints', async () => {
    const calls = [];
    axiosClient.get = async (url, config) => {
      calls.push({ url, config });
      return { success: true, data: { ok: true } };
    };

    await notificationService.listNotifications();
    await notificationService.listNotifications({ page: 2, size: 15 });
    await notificationService.getUnreadCount();

    assert.deepEqual(calls, [
      { url: '/notifications', config: { params: { page: 0, size: 15 } } },
      { url: '/notifications', config: { params: { page: 2, size: 15 } } },
      { url: '/notifications/unread-count', config: undefined },
    ]);
  });

  test('markAsRead and markAllAsRead call PATCH endpoints', async () => {
    const calls = [];
    axiosClient.patch = async (url) => {
      calls.push(url);
      return { success: true, data: { ok: true } };
    };

    await notificationService.markAsRead(9);
    await notificationService.markAllAsRead();

    assert.deepEqual(calls, ['/notifications/9/read', '/notifications/read-all']);
  });
});

