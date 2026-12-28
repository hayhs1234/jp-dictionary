import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { cleanup, fireEvent, render, screen, waitFor } from '@testing-library/react';
import { MemoryRouter } from 'react-router-dom';

const { mockShadowingService } = vi.hoisted(() => ({
  mockShadowingService: {
    listAdminVideos: vi.fn(),
    updateAdminVideo: vi.fn(),
    deleteAdminVideo: vi.fn(),
  },
}));

vi.mock('../../services/shadowingService.js', () => ({
  default: mockShadowingService,
  shadowingService: mockShadowingService,
  extractShadowingError: (err) => ({ message: err?.message || 'Lỗi xử lý admin shadowing.' }),
}));

import AdminShadowingSection from './AdminShadowingSection.jsx';

function makeVideo(id, overrides = {}) {
  return {
    id,
    title: `Admin Video ${id}`,
    durationSeconds: 180,
    segmentCount: 15,
    transcriptSource: 'YOUTUBE_MANUAL',
    jlptLevel: 'N4',
    featured: false,
    hidden: false,
    ...overrides,
  };
}

function makePageResponse(items, { page = 0, size = 20, totalItems = items.length, totalPages } = {}) {
  const computedTotalPages =
    totalPages !== undefined ? totalPages : totalItems > 0 ? Math.ceil(totalItems / size) : 0;
  return { items, page, size, totalItems, totalPages: computedTotalPages };
}

function createDeferred() {
  let resolve;
  let reject;
  const promise = new Promise((res, rej) => {
    resolve = res;
    reject = rej;
  });
  return { promise, resolve, reject };
}

function renderAdminSection() {
  return render(
    <MemoryRouter>
      <AdminShadowingSection />
    </MemoryRouter>
  );
}

beforeEach(() => {
  mockShadowingService.listAdminVideos.mockReset();
  mockShadowingService.updateAdminVideo.mockReset();
  mockShadowingService.deleteAdminVideo.mockReset();
  vi.spyOn(window, 'confirm').mockReturnValue(true);
});

afterEach(() => {
  cleanup();
  vi.restoreAllMocks();
});

describe('AdminShadowingSection pagination & mutations', () => {
  it('loads page 0 with size 20 by default and renders Pagination', async () => {
    mockShadowingService.listAdminVideos.mockResolvedValueOnce(
      makePageResponse([makeVideo(1)], { page: 0, size: 20, totalItems: 42, totalPages: 3 })
    );

    renderAdminSection();

    expect(await screen.findByText('Admin Video 1')).toBeTruthy();
    expect(mockShadowingService.listAdminVideos).toHaveBeenCalledWith({ page: 0, size: 20 });
    expect(screen.getByText(/Tổng:/).textContent).toContain('42 video');
    expect(screen.getByRole('button', { name: 'Trang 2' })).toBeTruthy();
    expect(screen.getByRole('button', { name: 'Trang 3' })).toBeTruthy();
  });

  it('fetches the requested page when clicking next page or a page number', async () => {
    mockShadowingService.listAdminVideos
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(1)], { page: 0, size: 20, totalItems: 45, totalPages: 3 })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(21)], { page: 1, size: 20, totalItems: 45, totalPages: 3 })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(41)], { page: 2, size: 20, totalItems: 45, totalPages: 3 })
      );

    renderAdminSection();

    expect(await screen.findByText('Admin Video 1')).toBeTruthy();
    fireEvent.click(screen.getByRole('button', { name: /Trang sau/i }));

    expect(await screen.findByText('Admin Video 21')).toBeTruthy();
    expect(mockShadowingService.listAdminVideos).toHaveBeenLastCalledWith({ page: 1, size: 20 });

    fireEvent.click(screen.getByRole('button', { name: 'Trang 3' }));
    expect(await screen.findByText('Admin Video 41')).toBeTruthy();
    expect(mockShadowingService.listAdminVideos).toHaveBeenLastCalledWith({ page: 2, size: 20 });
  });

  it('updates JLPT, featured, and hidden in place without refetching', async () => {
    mockShadowingService.listAdminVideos.mockResolvedValueOnce(
      makePageResponse([makeVideo(1, { jlptLevel: 'N5', featured: false, hidden: false })], {
        page: 0,
        size: 20,
        totalItems: 1,
        totalPages: 1,
      })
    );
    mockShadowingService.updateAdminVideo.mockResolvedValue({});

    renderAdminSection();
    expect(await screen.findByText('Admin Video 1')).toBeTruthy();

    fireEvent.change(screen.getByRole('combobox'), { target: { value: 'N2' } });
    await waitFor(() => {
      expect(mockShadowingService.updateAdminVideo).toHaveBeenCalledWith(1, { jlptLevel: 'N2' });
    });
    expect(screen.getByRole('combobox').value).toBe('N2');

    fireEvent.click(screen.getByRole('button', { name: 'Ghim mẫu' }));
    await waitFor(() => {
      expect(mockShadowingService.updateAdminVideo).toHaveBeenCalledWith(1, { featured: true });
    });
    expect(screen.getByRole('button', { name: 'Đã ghim' })).toBeTruthy();

    fireEvent.click(screen.getByRole('button', { name: 'Công khai' }));
    await waitFor(() => {
      expect(mockShadowingService.updateAdminVideo).toHaveBeenCalledWith(1, { hidden: true });
    });
    expect(screen.getByRole('button', { name: 'Đang ẩn' })).toBeTruthy();

    expect(mockShadowingService.listAdminVideos).toHaveBeenCalledTimes(1);
  });

  it('refetches current page after deleting a video when multiple items remain on the page', async () => {
    mockShadowingService.listAdminVideos
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(1)], { page: 0, size: 20, totalItems: 22, totalPages: 2 })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(21), makeVideo(22)], {
          page: 1,
          size: 20,
          totalItems: 22,
          totalPages: 2,
        })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(22)], {
          page: 1,
          size: 20,
          totalItems: 21,
          totalPages: 2,
        })
      );
    mockShadowingService.deleteAdminVideo.mockResolvedValueOnce(null);

    renderAdminSection();
    expect(await screen.findByText('Admin Video 1')).toBeTruthy();

    fireEvent.click(screen.getByRole('button', { name: 'Trang 2' }));
    expect(await screen.findByText('Admin Video 21')).toBeTruthy();
    expect(screen.getByText('Admin Video 22')).toBeTruthy();

    const deleteButtons = screen.getAllByTitle('Xóa video');
    fireEvent.click(deleteButtons[0]);

    await waitFor(() => {
      expect(mockShadowingService.deleteAdminVideo).toHaveBeenCalledWith(21);
      expect(mockShadowingService.listAdminVideos).toHaveBeenCalledTimes(3);
    });
    expect(mockShadowingService.listAdminVideos).toHaveBeenLastCalledWith({ page: 1, size: 20 });
    expect(await screen.findByText('Admin Video 22')).toBeTruthy();
    expect(screen.queryByText('Admin Video 21')).toBeNull();
    expect(screen.getByText(/Tổng:/).textContent).toContain('21 video');
  });

  it('decrements to page - 1 when deleting the sole remaining video on page > 0', async () => {
    mockShadowingService.listAdminVideos
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(1)], { page: 0, size: 20, totalItems: 21, totalPages: 2 })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(21)], { page: 1, size: 20, totalItems: 21, totalPages: 2 })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(1)], { page: 0, size: 20, totalItems: 20, totalPages: 1 })
      );
    mockShadowingService.deleteAdminVideo.mockResolvedValueOnce(null);

    renderAdminSection();
    expect(await screen.findByText('Admin Video 1')).toBeTruthy();

    fireEvent.click(screen.getByRole('button', { name: 'Trang 2' }));
    expect(await screen.findByText('Admin Video 21')).toBeTruthy();

    fireEvent.click(screen.getByTitle('Xóa video'));

    await waitFor(() => {
      expect(mockShadowingService.deleteAdminVideo).toHaveBeenCalledWith(21);
      expect(mockShadowingService.listAdminVideos).toHaveBeenCalledTimes(3);
    });
    expect(mockShadowingService.listAdminVideos).toHaveBeenLastCalledWith({ page: 0, size: 20 });
    expect(await screen.findByText('Admin Video 1')).toBeTruthy();
    expect(screen.getByText(/Tổng:/).textContent).toContain('20 video');
  });

  it('recovers automatically if server returns out-of-range page (totalPages > 0 and page >= totalPages)', async () => {
    mockShadowingService.listAdminVideos
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(1)], { page: 0, size: 20, totalItems: 42, totalPages: 3 })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(41), makeVideo(42)], {
          page: 2,
          size: 20,
          totalItems: 42,
          totalPages: 3,
        })
      )
      .mockResolvedValueOnce(
        makePageResponse([], { page: 2, size: 20, totalItems: 20, totalPages: 1 })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(20)], { page: 0, size: 20, totalItems: 20, totalPages: 1 })
      );
    mockShadowingService.deleteAdminVideo.mockResolvedValueOnce(null);

    renderAdminSection();
    expect(await screen.findByText('Admin Video 1')).toBeTruthy();

    fireEvent.click(screen.getByRole('button', { name: 'Trang 3' }));
    expect(await screen.findByText('Admin Video 41')).toBeTruthy();

    fireEvent.click(screen.getAllByTitle('Xóa video')[0]);

    expect(await screen.findByText('Admin Video 20')).toBeTruthy();
    expect(mockShadowingService.listAdminVideos).toHaveBeenCalledTimes(4);
    expect(mockShadowingService.listAdminVideos).toHaveBeenLastCalledWith({ page: 0, size: 20 });
    expect(screen.getByText(/Tổng:/).textContent).toContain('20 video');
  });

  it('ignores stale out-of-order response when unmount happens before request settles', async () => {
    const deferred = createDeferred();
    const errorSpy = vi.spyOn(console, 'error').mockImplementation(() => {});
    mockShadowingService.listAdminVideos.mockReturnValueOnce(deferred.promise);

    const { unmount } = renderAdminSection();
    unmount();

    deferred.resolve(
      makePageResponse([makeVideo(1)], { page: 0, size: 20, totalItems: 1, totalPages: 1 })
    );
    await Promise.resolve();
    expect(errorSpy).not.toHaveBeenCalled();
  });

  it('shows empty state and hides Pagination when deleting the very last video on page 0', async () => {
    mockShadowingService.listAdminVideos
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(1)], { page: 0, size: 20, totalItems: 1, totalPages: 1 })
      )
      .mockResolvedValueOnce(
        makePageResponse([], { page: 0, size: 20, totalItems: 0, totalPages: 0 })
      );
    mockShadowingService.deleteAdminVideo.mockResolvedValueOnce(null);

    renderAdminSection();
    expect(await screen.findByText('Admin Video 1')).toBeTruthy();

    fireEvent.click(screen.getByTitle('Xóa video'));

    expect(
      await screen.findByText(/Chưa có video shadowing nào trong hệ thống/i)
    ).toBeTruthy();
    expect(screen.queryByText(/Tổng:/)).toBeNull();
    expect(mockShadowingService.listAdminVideos).toHaveBeenLastCalledWith({ page: 0, size: 20 });
  });
});
