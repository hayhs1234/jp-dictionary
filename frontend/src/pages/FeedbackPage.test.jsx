import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { cleanup, fireEvent, render, screen, waitFor, within } from '@testing-library/react';
import { MemoryRouter } from 'react-router-dom';

const { mockFeedbackService } = vi.hoisted(() => ({
  mockFeedbackService: {
    createFeedback: vi.fn(),
    listMyFeedbacks: vi.fn(),
    getMyFeedbackDetail: vi.fn(),
  },
}));

vi.mock('../services/feedbackService.js', () => ({
  default: mockFeedbackService,
  feedbackService: mockFeedbackService,
  extractFeedbackError: (err, fallback) => err?.response?.data?.message || err?.message || fallback,
}));

import FeedbackPage from './FeedbackPage.jsx';

function makePage(items = [], overrides = {}) {
  return {
    items,
    page: 0,
    size: 10,
    totalItems: items.length,
    totalPages: items.length > 0 ? 1 : 0,
    ...overrides,
  };
}

beforeEach(() => {
  mockFeedbackService.createFeedback.mockReset();
  mockFeedbackService.listMyFeedbacks.mockReset();
  mockFeedbackService.getMyFeedbackDetail.mockReset();
});

afterEach(() => {
  cleanup();
});

describe('FeedbackPage', () => {
  it('prefills pageUrl from router state, lets user clear it, and submits new feedback', async () => {
    mockFeedbackService.listMyFeedbacks
      .mockResolvedValueOnce(makePage([]))
      .mockResolvedValueOnce(
        makePage([
          {
            id: 10,
            category: 'BUG',
            title: 'Lỗi nút lưu',
            content: 'Bấm không phản hồi',
            status: 'PENDING',
            createdAt: '2027-01-02T09:00:00',
          },
        ])
      );
    mockFeedbackService.createFeedback.mockResolvedValueOnce({ id: 10 });

    render(
      <MemoryRouter initialEntries={[{ pathname: '/feedback', state: { fromUrl: '/search?q=猫' } }]}>
        <FeedbackPage />
      </MemoryRouter>
    );

    const pageUrlInput = screen.getByLabelText(/Trang liên quan/i);
    expect(pageUrlInput.value).toBe('/search?q=猫');

    fireEvent.click(screen.getByRole('button', { name: 'Xóa đường dẫn trang' }));
    expect(pageUrlInput.value).toBe('');

    fireEvent.change(screen.getByLabelText(/Tiêu đề/i), { target: { value: 'Lỗi nút lưu' } });
    fireEvent.change(screen.getByLabelText(/Nội dung chi tiết/i), {
      target: { value: 'Bấm không phản hồi' },
    });
    fireEvent.click(screen.getByRole('button', { name: /Gửi góp ý/i }));

    await waitFor(() => {
      expect(mockFeedbackService.createFeedback).toHaveBeenCalledWith({
        category: 'BUG',
        title: 'Lỗi nút lưu',
        content: 'Bấm không phản hồi',
        pageUrl: '',
      });
    });

    expect(await screen.findByText(/Cảm ơn bạn! Góp ý đã được gửi/i)).toBeTruthy();
    expect(await screen.findByText('Lỗi nút lưu')).toBeTruthy();
  });

  it('opens detail modal showing reply from Quản trị viên', async () => {
    mockFeedbackService.listMyFeedbacks.mockResolvedValueOnce(
      makePage([
        {
          id: 42,
          category: 'DATA_ERROR',
          title: 'Sai nghĩa từ',
          content: 'Nghĩa tiếng Việt chưa đúng',
          pageUrl: '/search?q=日',
          status: 'RESOLVED',
          adminReply: 'Đã cập nhật lại nghĩa.',
          repliedByLabel: 'Quản trị viên',
          repliedAt: '2027-01-02T10:00:00',
          createdAt: '2027-01-02T09:00:00',
        },
      ])
    );

    render(
      <MemoryRouter initialEntries={['/feedback']}>
        <FeedbackPage />
      </MemoryRouter>
    );

    fireEvent.click(await screen.findByText('Sai nghĩa từ'));

    const dialog = await screen.findByRole('dialog', { name: 'Chi tiết góp ý' });
    expect(within(dialog).getByText('Đã cập nhật lại nghĩa.')).toBeTruthy();
    expect(within(dialog).getByText(/Phản hồi từ Quản trị viên/i)).toBeTruthy();
  });

  it('handles deep-link ?selected=42 and shows friendly error on 404', async () => {
    mockFeedbackService.listMyFeedbacks.mockResolvedValueOnce(makePage([]));
    mockFeedbackService.getMyFeedbackDetail.mockRejectedValueOnce({
      response: { status: 404 },
    });

    render(
      <MemoryRouter initialEntries={['/feedback?selected=999']}>
        <FeedbackPage />
      </MemoryRouter>
    );

    expect(
      await screen.findByText('Feedback này không còn tồn tại hoặc đã bị xóa.')
    ).toBeTruthy();
    expect(mockFeedbackService.getMyFeedbackDetail).toHaveBeenCalledWith(999);
  });
});
