import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { cleanup, fireEvent, render, screen, waitFor } from '@testing-library/react';
import { MemoryRouter } from 'react-router-dom';

const { mockFeedbackService } = vi.hoisted(() => ({
  mockFeedbackService: {
    listAdminFeedbacks: vi.fn(),
    getAdminFeedbackDetail: vi.fn(),
    updateAdminFeedback: vi.fn(),
    deleteAdminFeedback: vi.fn(),
  },
}));

vi.mock('../../services/feedbackService.js', () => ({
  default: mockFeedbackService,
  feedbackService: mockFeedbackService,
  extractFeedbackError: (err, fallback) => err?.response?.data?.message || err?.message || fallback,
}));

import AdminFeedbackSection from './AdminFeedbackSection.jsx';

function makeItem(id, overrides = {}) {
  return {
    id,
    userId: 10,
    username: 'alice',
    displayName: 'Alice Nguyen',
    email: 'alice@example.com',
    category: 'BUG',
    title: `Lỗi ${id}`,
    content: `Chi tiết lỗi ${id}`,
    pageUrl: '/search?q=猫',
    status: 'PENDING',
    adminReply: null,
    createdAt: '2027-01-02T09:00:00',
    ...overrides,
  };
}

function makePage(items, { pendingCount = 1, page = 0, totalItems = items.length } = {}) {
  return {
    items,
    page,
    size: 20,
    totalItems,
    totalPages: totalItems > 0 ? Math.ceil(totalItems / 20) : 0,
    pendingCount,
  };
}

beforeEach(() => {
  mockFeedbackService.listAdminFeedbacks.mockReset();
  mockFeedbackService.getAdminFeedbackDetail.mockReset();
  mockFeedbackService.updateAdminFeedback.mockReset();
  mockFeedbackService.deleteAdminFeedback.mockReset();
  vi.spyOn(window, 'confirm').mockReturnValue(true);
});

afterEach(() => {
  cleanup();
  vi.restoreAllMocks();
});

describe('AdminFeedbackSection', () => {
  it('loads paginated feedbacks, reports pendingCount, and filters by status/category', async () => {
    const onPendingCountChange = vi.fn();
    mockFeedbackService.listAdminFeedbacks
      .mockResolvedValueOnce(makePage([makeItem(1)], { pendingCount: 3 }))
      .mockResolvedValueOnce(makePage([makeItem(2, { category: 'DATA_ERROR' })], { pendingCount: 2 }));

    render(
      <MemoryRouter>
        <AdminFeedbackSection onPendingCountChange={onPendingCountChange} />
      </MemoryRouter>
    );

    expect(await screen.findByText('Lỗi 1')).toBeTruthy();
    expect(onPendingCountChange).toHaveBeenCalledWith(3);

    fireEvent.change(screen.getByLabelText('Phân loại'), { target: { value: 'DATA_ERROR' } });

    expect(await screen.findByText('Lỗi 2')).toBeTruthy();
    expect(mockFeedbackService.listAdminFeedbacks).toHaveBeenLastCalledWith({
      status: '',
      category: 'DATA_ERROR',
      page: 0,
      size: 20,
    });
    expect(onPendingCountChange).toHaveBeenLastCalledWith(2);
  });

  it('defaults status to RESOLVED when typing first reply and saves update', async () => {
    mockFeedbackService.listAdminFeedbacks
      .mockResolvedValueOnce(makePage([makeItem(10)], { pendingCount: 1 }))
      .mockResolvedValueOnce(
        makePage([makeItem(10, { status: 'RESOLVED', adminReply: 'Đã sửa lỗi.' })], {
          pendingCount: 0,
        })
      );
    mockFeedbackService.updateAdminFeedback.mockResolvedValueOnce({});

    render(
      <MemoryRouter>
        <AdminFeedbackSection />
      </MemoryRouter>
    );

    fireEvent.click(await screen.findByRole('button', { name: 'Xem / Phản hồi' }));

    const statusSelect = screen.getByLabelText('Trạng thái xử lý');
    expect(statusSelect.value).toBe('PENDING');

    fireEvent.change(screen.getByLabelText('Phản hồi của Quản trị viên'), {
      target: { value: 'Đã sửa lỗi.' },
    });
    expect(statusSelect.value).toBe('RESOLVED');

    fireEvent.click(screen.getByRole('button', { name: 'Lưu cập nhật' }));

    await waitFor(() => {
      expect(mockFeedbackService.updateAdminFeedback).toHaveBeenCalledWith(10, {
        status: 'RESOLVED',
        adminReply: 'Đã sửa lỗi.',
      });
    });
  });

  it('opens detail modal from initialFeedbackId and deletes spam feedback', async () => {
    const onClearInitialFeedbackId = vi.fn();
    mockFeedbackService.listAdminFeedbacks
      .mockResolvedValueOnce(makePage([makeItem(7)], { pendingCount: 1 }))
      .mockResolvedValueOnce(makePage([], { pendingCount: 0 }));
    mockFeedbackService.getAdminFeedbackDetail.mockResolvedValueOnce(makeItem(7));
    mockFeedbackService.deleteAdminFeedback.mockResolvedValueOnce(null);

    render(
      <MemoryRouter>
        <AdminFeedbackSection
          initialFeedbackId="7"
          onClearInitialFeedbackId={onClearInitialFeedbackId}
        />
      </MemoryRouter>
    );

    expect(await screen.findByRole('dialog', { name: 'Chi tiết và phản hồi góp ý' })).toBeTruthy();
    expect(mockFeedbackService.getAdminFeedbackDetail).toHaveBeenCalledWith(7);

    fireEvent.click(screen.getByRole('button', { name: 'Xóa góp ý' }));

    await waitFor(() => {
      expect(mockFeedbackService.deleteAdminFeedback).toHaveBeenCalledWith(7);
      expect(onClearInitialFeedbackId).toHaveBeenCalled();
    });
  });
});

