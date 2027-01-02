import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import {
  formatDateTime,
  formatRelativeTime,
  formatUnreadBadge,
  getFeedbackCategoryLabel,
  getFeedbackStatusLabel,
  normalizeFeedbackFromUrl,
  sanitizeFeedbackPageUrlForLink,
  sanitizeNotificationTargetUrl,
} from './feedbackHelpers.js';

describe('feedbackHelpers', () => {
  test('maps category and status labels with safe fallbacks', () => {
    assert.equal(getFeedbackCategoryLabel('BUG'), 'Lỗi giao diện / chức năng');
    assert.equal(getFeedbackCategoryLabel('DATA_ERROR'), 'Sai dữ liệu từ điển / JLPT');
    assert.equal(getFeedbackCategoryLabel('UNKNOWN'), 'Khác');

    assert.equal(getFeedbackStatusLabel('PENDING'), 'Chờ xử lý');
    assert.equal(getFeedbackStatusLabel('IN_PROGRESS'), 'Đang xử lý');
    assert.equal(getFeedbackStatusLabel('RESOLVED'), 'Đã xử lý');
    assert.equal(getFeedbackStatusLabel('UNKNOWN'), 'Chờ xử lý');
  });

  test('normalizeFeedbackFromUrl accepts internal paths except /feedback and blocks unsafe URLs', () => {
    assert.equal(normalizeFeedbackFromUrl(' /search?q=猫 '), '/search?q=猫');
    assert.equal(normalizeFeedbackFromUrl('/feedback'), '');
    assert.equal(normalizeFeedbackFromUrl('/feedback?selected=1'), '');
    assert.equal(normalizeFeedbackFromUrl('//evil.example/a'), '');
    assert.equal(normalizeFeedbackFromUrl('javascript:alert(1)'), '');
    assert.equal(normalizeFeedbackFromUrl('https://evil.example'), '');
    assert.equal(normalizeFeedbackFromUrl(''), '');
  });

  test('sanitizeNotificationTargetUrl only permits single-slash internal routes', () => {
    assert.equal(
      sanitizeNotificationTargetUrl('/admin?tab=feedback&feedbackId=12'),
      '/admin?tab=feedback&feedbackId=12'
    );
    assert.equal(sanitizeNotificationTargetUrl('/feedback?selected=42'), '/feedback?selected=42');
    assert.equal(sanitizeNotificationTargetUrl('//evil.example'), '');
    assert.equal(sanitizeNotificationTargetUrl('https://evil.example'), '');
    assert.equal(sanitizeNotificationTargetUrl('javascript:alert(1)'), '');
  });

  test('sanitizeFeedbackPageUrlForLink permits internal paths and http(s) URLs only', () => {
    assert.deepEqual(sanitizeFeedbackPageUrlForLink('/decks/1'), {
      href: '/decks/1',
      isExternal: false,
    });
    assert.deepEqual(sanitizeFeedbackPageUrlForLink('https://example.com/page'), {
      href: 'https://example.com/page',
      isExternal: true,
    });
    assert.equal(sanitizeFeedbackPageUrlForLink('javascript:alert(1)'), null);
    assert.equal(sanitizeFeedbackPageUrlForLink('//evil.example'), null);
    assert.equal(sanitizeFeedbackPageUrlForLink('data:text/html,hi'), null);
    assert.equal(sanitizeFeedbackPageUrlForLink('   '), null);
  });

  test('formatUnreadBadge formats counts and caps above 9', () => {
    assert.equal(formatUnreadBadge(0), '');
    assert.equal(formatUnreadBadge(-2), '');
    assert.equal(formatUnreadBadge(1), '1');
    assert.equal(formatUnreadBadge(9), '9');
    assert.equal(formatUnreadBadge(10), '9+');
    assert.equal(formatUnreadBadge(120), '9+');
  });

  test('formatRelativeTime and formatDateTime format timestamps cleanly', () => {
    const base = new Date(2027, 0, 2, 10, 0, 0).getTime();
    assert.equal(formatRelativeTime(new Date(base - 20_000).toISOString(), base), 'Vừa xong');
    assert.equal(formatRelativeTime(new Date(base - 5 * 60_000).toISOString(), base), '5 phút trước');
    assert.equal(formatRelativeTime(new Date(base - 3 * 3600_000).toISOString(), base), '3 giờ trước');
    assert.equal(formatRelativeTime(new Date(base - 2 * 86400_000).toISOString(), base), '2 ngày trước');
    assert.equal(formatDateTime(new Date(2027, 0, 2, 9, 5, 0)), '02/01/2027 09:05');
    assert.equal(formatRelativeTime('invalid-date', base), '');
  });
});

