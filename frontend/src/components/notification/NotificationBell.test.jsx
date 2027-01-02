import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { cleanup, fireEvent, render, screen, waitFor } from '@testing-library/react';
import { MemoryRouter, Route, Routes, useLocation } from 'react-router-dom';

const { mockNotificationService } = vi.hoisted(() => ({
  mockNotificationService: {
    listNotifications: vi.fn(),
    getUnreadCount: vi.fn(),
    markAsRead: vi.fn(),
    markAllAsRead: vi.fn(),
  },
}));

vi.mock('../../services/notificationService.js', () => ({
  default: mockNotificationService,
  notificationService: mockNotificationService,
}));

import NotificationBell from './NotificationBell.jsx';

function LocationProbe() {
  const location = useLocation();
  return <div data-testid="location">{`${location.pathname}${location.search}`}</div>;
}

function renderBell() {
  return render(
    <MemoryRouter initialEntries={['/']}>
      <NotificationBell />
      <Routes>
        <Route path="*" element={<LocationProbe />} />
      </Routes>
    </MemoryRouter>
  );
}

beforeEach(() => {
  mockNotificationService.listNotifications.mockReset();
  mockNotificationService.getUnreadCount.mockReset();
  mockNotificationService.markAsRead.mockReset();
  mockNotificationService.markAllAsRead.mockReset();
});

afterEach(() => {
  cleanup();
});

describe('NotificationBell', () => {
  it('shows unread badge capped at 9+ and hides badge when unreadCount is 0', async () => {
    mockNotificationService.getUnreadCount.mockResolvedValueOnce({ unreadCount: 12 });
    const { unmount } = renderBell();

    expect(await screen.findByTestId('notification-badge')).toBeTruthy();
    expect(screen.getByTestId('notification-badge').textContent).toBe('9+');
    unmount();

    mockNotificationService.getUnreadCount.mockResolvedValueOnce({ unreadCount: 0 });
    renderBell();
    await waitFor(() => {
      expect(mockNotificationService.getUnreadCount).toHaveBeenCalledTimes(2);
    });
    expect(screen.queryByTestId('notification-badge')).toBeNull();
  });

  it('loads first page on open, supports load more, and marks item read before navigating', async () => {
    mockNotificationService.getUnreadCount.mockResolvedValueOnce({ unreadCount: 2 });
    mockNotificationService.listNotifications
      .mockResolvedValueOnce({
        items: [
          {
            id: 1,
            type: 'FEEDBACK_REPLIED',
            title: 'Admin đã phản hồi',
            message: 'Lỗi tra từ',
            targetUrl: '/feedback?selected=42',
            read: false,
            createdAt: new Date().toISOString(),
          },
        ],
        page: 0,
        size: 15,
        totalItems: 2,
        totalPages: 2,
        unreadCount: 2,
      })
      .mockResolvedValueOnce({
        items: [
          {
            id: 2,
            type: 'FEEDBACK_NEW',
            title: 'Feedback mới',
            message: 'Góp ý mới',
            targetUrl: '/admin?tab=feedback&feedbackId=7',
            read: true,
            createdAt: new Date().toISOString(),
          },
        ],
        page: 1,
        size: 15,
        totalItems: 2,
        totalPages: 2,
        unreadCount: 2,
      });
    mockNotificationService.markAsRead.mockResolvedValueOnce({ id: 1, read: true });

    renderBell();
    expect(await screen.findByTestId('notification-badge')).toBeTruthy();

    fireEvent.click(screen.getByRole('button', { name: /Thông báo/i }));
    expect(await screen.findByText('Admin đã phản hồi')).toBeTruthy();

    fireEvent.click(screen.getByRole('button', { name: 'Tải thêm' }));
    expect(await screen.findByText('Feedback mới')).toBeTruthy();
    expect(mockNotificationService.listNotifications).toHaveBeenLastCalledWith({ page: 1, size: 15 });

    fireEvent.click(screen.getByText('Admin đã phản hồi'));

    await waitFor(() => {
      expect(mockNotificationService.markAsRead).toHaveBeenCalledWith(1);
      expect(screen.getByTestId('location').textContent).toBe('/feedback?selected=42');
    });
    expect(screen.getByTestId('notification-badge').textContent).toBe('1');
  });

  it('marks all notifications as read and closes on Escape', async () => {
    mockNotificationService.getUnreadCount.mockResolvedValueOnce({ unreadCount: 3 });
    mockNotificationService.listNotifications.mockResolvedValueOnce({
      items: [
        {
          id: 5,
          type: 'FEEDBACK_REPLIED',
          title: 'Phản hồi mới',
          message: 'Chi tiết',
          targetUrl: '/feedback?selected=5',
          read: false,
          createdAt: new Date().toISOString(),
        },
      ],
      page: 0,
      size: 15,
      totalItems: 1,
      totalPages: 1,
      unreadCount: 3,
    });
    mockNotificationService.markAllAsRead.mockResolvedValueOnce({ unreadCount: 0 });

    renderBell();
    expect(await screen.findByTestId('notification-badge')).toBeTruthy();

    fireEvent.click(screen.getByRole('button', { name: /Thông báo/i }));
    expect(await screen.findByText('Phản hồi mới')).toBeTruthy();

    fireEvent.click(screen.getByRole('button', { name: 'Đánh dấu tất cả đã đọc' }));
    await waitFor(() => {
      expect(mockNotificationService.markAllAsRead).toHaveBeenCalledTimes(1);
      expect(screen.queryByTestId('notification-badge')).toBeNull();
    });

    fireEvent.keyDown(document, { key: 'Escape' });
    expect(screen.queryByRole('menu')).toBeNull();
  });
});

