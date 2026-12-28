import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { cleanup, fireEvent, render, screen, waitFor } from '@testing-library/react';
import { MemoryRouter, useLocation } from 'react-router-dom';

const { mockAuthState, mockShadowingService } = vi.hoisted(() => ({
  mockAuthState: {
    isAuthenticated: true,
    isLoading: false,
  },
  mockShadowingService: {
    listVideos: vi.fn(),
    listHistory: vi.fn(),
  },
}));

vi.mock('../contexts/AuthContext.jsx', () => ({
  useAuth: () => mockAuthState,
}));

vi.mock('../services/shadowingService.js', () => ({
  default: mockShadowingService,
  shadowingService: mockShadowingService,
  extractShadowingError: (err) => ({ message: err?.message || 'Lỗi tải dữ liệu.' }),
}));

import ShadowingLibraryPage from './ShadowingLibraryPage.jsx';

function makeVideo(id, title = `Video ${id}`) {
  return {
    id,
    title,
    channelName: 'Channel JP',
    thumbnailUrl: '',
    durationSeconds: 120,
    jlptLevel: 'N3',
    transcriptSource: 'YOUTUBE_MANUAL',
    viTranslationStatus: 'NONE',
    featured: false,
    segmentCount: 10,
    lastPositionMs: null,
  };
}

function makePageResponse(items, { page = 0, size = 12, totalItems = items.length, totalPages } = {}) {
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

function LocationDisplay() {
  const location = useLocation();
  return <div data-testid="location-search">{location.search}</div>;
}

function renderLibrary(initialEntry = '/shadowing') {
  return render(
    <MemoryRouter initialEntries={[initialEntry]}>
      <ShadowingLibraryPage />
      <LocationDisplay />
    </MemoryRouter>
  );
}

beforeEach(() => {
  mockAuthState.isAuthenticated = true;
  mockAuthState.isLoading = false;
  mockShadowingService.listVideos.mockReset();
  mockShadowingService.listHistory.mockReset();
});

afterEach(() => {
  cleanup();
  delete Element.prototype.scrollIntoView;
});

describe('ShadowingLibraryPage pagination & URL sync', () => {
  it('loads page 0 with size 12 by default and renders Pagination summary & controls', async () => {
    mockShadowingService.listVideos.mockResolvedValueOnce(
      makePageResponse([makeVideo(1, 'Bài 1')], { page: 0, size: 12, totalItems: 26, totalPages: 3 })
    );

    renderLibrary('/shadowing');

    expect(await screen.findByText('Bài 1')).toBeTruthy();
    expect(mockShadowingService.listVideos).toHaveBeenCalledWith({
      jlptLevel: '',
      featured: undefined,
      q: '',
      page: 0,
      size: 12,
    });
    expect(screen.getByText(/Tổng:/).textContent).toContain('26 video');
    expect(screen.getByRole('button', { name: 'Trang 2' })).toBeTruthy();
    expect(screen.getByTestId('location-search').textContent).toBe('');
  });

  it('updates URL to 1-based ?page=2, fetches page 1, and scrolls list into view on page click', async () => {
    const scrollIntoView = vi.fn();
    Element.prototype.scrollIntoView = scrollIntoView;

    mockShadowingService.listVideos
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(1, 'Video Trang 1')], {
          page: 0,
          size: 12,
          totalItems: 26,
          totalPages: 3,
        })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(13, 'Video Trang 2')], {
          page: 1,
          size: 12,
          totalItems: 26,
          totalPages: 3,
        })
      );

    renderLibrary('/shadowing');

    expect(await screen.findByText('Video Trang 1')).toBeTruthy();
    fireEvent.click(screen.getByRole('button', { name: 'Trang 2' }));

    expect(await screen.findByText('Video Trang 2')).toBeTruthy();
    expect(screen.getByTestId('location-search').textContent).toBe('?page=2');
    expect(mockShadowingService.listVideos).toHaveBeenLastCalledWith({
      jlptLevel: '',
      featured: undefined,
      q: '',
      page: 1,
      size: 12,
    });
    expect(scrollIntoView).toHaveBeenCalledWith({ behavior: 'smooth', block: 'start' });
  });

  it('hydrates tab, jlpt, search input, and 0-based page from initial URL query params', async () => {
    mockShadowingService.listVideos.mockResolvedValueOnce(
      makePageResponse([makeVideo(20, 'Video N3')], {
        page: 1,
        size: 12,
        totalItems: 20,
        totalPages: 2,
      })
    );

    renderLibrary('/shadowing?tab=featured&jlpt=N3&q=nh%E1%BA%ADt&page=2');

    expect(await screen.findByText('Video N3')).toBeTruthy();
    expect(mockShadowingService.listVideos).toHaveBeenCalledWith({
      jlptLevel: 'N3',
      featured: true,
      q: 'nhật',
      page: 1,
      size: 12,
    });
    expect(screen.getByPlaceholderText('Tìm tiêu đề video...').value).toBe('nhật');
    expect(screen.getByRole('combobox').value).toBe('N3');
  });

  it('resets page to 0 (removes page param) when changing tab, JLPT filter, or submitting search', async () => {
    mockShadowingService.listVideos.mockImplementation(async ({ page }) =>
      makePageResponse([makeVideo(page + 1, `Item P${page + 1}`)], {
        page,
        size: 12,
        totalItems: 24,
        totalPages: 2,
      })
    );

    renderLibrary('/shadowing?page=2');
    expect(await screen.findByText('Item P2')).toBeTruthy();

    // Change JLPT filter -> resets page
    fireEvent.change(screen.getByRole('combobox'), { target: { value: 'N4' } });
    await waitFor(() => {
      expect(screen.getByTestId('location-search').textContent).toBe('?jlpt=N4');
    });

    // Go to page 2 again, then switch tab -> resets page
    fireEvent.click(await screen.findByRole('button', { name: 'Trang 2' }));
    await waitFor(() => {
      expect(screen.getByTestId('location-search').textContent).toBe('?jlpt=N4&page=2');
    });

    fireEvent.click(screen.getByRole('button', { name: 'Bài mẫu chọn lọc' }));
    await waitFor(() => {
      expect(screen.getByTestId('location-search').textContent).toBe('?tab=featured&jlpt=N4');
    });

    // Go to page 2 again, then submit search -> resets page
    fireEvent.click(await screen.findByRole('button', { name: 'Trang 2' }));
    await waitFor(() => {
      expect(screen.getByTestId('location-search').textContent).toBe('?tab=featured&jlpt=N4&page=2');
    });

    fireEvent.change(screen.getByPlaceholderText('Tìm tiêu đề video...'), {
      target: { value: 'kaiwa' },
    });
    fireEvent.click(screen.getByRole('button', { name: 'Tìm' }));

    await waitFor(() => {
      expect(screen.getByTestId('location-search').textContent).toBe(
        '?tab=featured&jlpt=N4&q=kaiwa'
      );
    });
  });

  it('paginates history tab via listHistory with size 12 and 1-based URL', async () => {
    mockShadowingService.listHistory
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(1, 'History P1')], {
          page: 0,
          size: 12,
          totalItems: 15,
          totalPages: 2,
        })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(13, 'History P2')], {
          page: 1,
          size: 12,
          totalItems: 15,
          totalPages: 2,
        })
      );

    renderLibrary('/shadowing?tab=history');

    expect(await screen.findByText('History P1')).toBeTruthy();
    expect(mockShadowingService.listHistory).toHaveBeenCalledWith({ page: 0, size: 12 });

    fireEvent.click(screen.getByRole('button', { name: 'Trang 2' }));

    expect(await screen.findByText('History P2')).toBeTruthy();
    expect(mockShadowingService.listHistory).toHaveBeenLastCalledWith({ page: 1, size: 12 });
    expect(screen.getByTestId('location-search').textContent).toBe('?tab=history&page=2');
  });

  it('waits while authLoading and redirects unauthenticated ?tab=history to all without calling listHistory', async () => {
    mockAuthState.isAuthenticated = false;
    mockAuthState.isLoading = true;
    mockShadowingService.listVideos.mockResolvedValue(
      makePageResponse([makeVideo(1, 'Public Video')], { page: 0, size: 12, totalItems: 1, totalPages: 1 })
    );

    const { rerender } = render(
      <MemoryRouter initialEntries={['/shadowing?tab=history&page=2']}>
        <ShadowingLibraryPage />
        <LocationDisplay />
      </MemoryRouter>
    );

    expect(mockShadowingService.listHistory).not.toHaveBeenCalled();
    expect(mockShadowingService.listVideos).not.toHaveBeenCalled();
    expect(screen.getByTestId('location-search').textContent).toBe('?tab=history&page=2');

    mockAuthState.isLoading = false;
    rerender(
      <MemoryRouter initialEntries={['/shadowing?tab=history&page=2']}>
        <ShadowingLibraryPage />
        <LocationDisplay />
      </MemoryRouter>
    );

    expect(await screen.findByText('Public Video')).toBeTruthy();
    expect(mockShadowingService.listHistory).not.toHaveBeenCalled();
    expect(screen.getByTestId('location-search').textContent).toBe('');
  });

  it('clamps out-of-range ?page=99 to the last valid page without looping', async () => {
    mockShadowingService.listVideos
      .mockResolvedValueOnce(
        makePageResponse([], { page: 98, size: 12, totalItems: 14, totalPages: 2 })
      )
      .mockResolvedValueOnce(
        makePageResponse([makeVideo(13, 'Last Page Video')], {
          page: 1,
          size: 12,
          totalItems: 14,
          totalPages: 2,
        })
      );

    renderLibrary('/shadowing?page=99');

    expect(await screen.findByText('Last Page Video')).toBeTruthy();
    expect(screen.getByTestId('location-search').textContent).toBe('?page=2');
    expect(mockShadowingService.listVideos).toHaveBeenCalledTimes(2);
    expect(mockShadowingService.listVideos).toHaveBeenNthCalledWith(1, {
      jlptLevel: '',
      featured: undefined,
      q: '',
      page: 98,
      size: 12,
    });
    expect(mockShadowingService.listVideos).toHaveBeenNthCalledWith(2, {
      jlptLevel: '',
      featured: undefined,
      q: '',
      page: 1,
      size: 12,
    });
  });

  it('ignores stale out-of-order responses when filter changes rapidly', async () => {
    const firstReq = createDeferred();
    const secondReq = createDeferred();

    mockShadowingService.listVideos
      .mockReturnValueOnce(firstReq.promise)
      .mockReturnValueOnce(secondReq.promise);

    renderLibrary('/shadowing');

    fireEvent.click(screen.getByRole('button', { name: 'Bài mẫu chọn lọc' }));

    secondReq.resolve(
      makePageResponse([makeVideo(2, 'Fresh Featured Video')], {
        page: 0,
        size: 12,
        totalItems: 1,
        totalPages: 1,
      })
    );
    expect(await screen.findByText('Fresh Featured Video')).toBeTruthy();

    firstReq.resolve(
      makePageResponse([makeVideo(1, 'Stale All Video')], {
        page: 0,
        size: 12,
        totalItems: 1,
        totalPages: 1,
      })
    );
    await waitFor(() => {
      expect(screen.getByText('Fresh Featured Video')).toBeTruthy();
    });
    expect(screen.queryByText('Stale All Video')).toBeNull();
  });
});
