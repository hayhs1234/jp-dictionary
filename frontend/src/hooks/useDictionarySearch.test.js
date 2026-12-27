import { beforeEach, describe, expect, it, vi } from 'vitest';
import { act, renderHook, waitFor } from '@testing-library/react';
import dictionaryService from '../services/dictionaryService.js';
import useDictionarySearch from './useDictionarySearch.js';

vi.mock('../services/dictionaryService.js', () => ({
  default: {
    search: vi.fn(),
    getWordDetail: vi.fn(),
    getKanji: vi.fn(),
  },
  formatDictionaryError: vi.fn((err, fallback) => err?.message || fallback || 'Lỗi tra cứu'),
}));

function createDeferred() {
  let resolve;
  let reject;
  const promise = new Promise((res, rej) => {
    resolve = res;
    reject = rej;
  });
  return { promise, resolve, reject };
}

describe('useDictionarySearch', () => {
  beforeEach(() => {
    localStorage.clear();
    vi.clearAllMocks();
  });

  it('loads initial history safely from localStorage and clears history', () => {
    localStorage.setItem('jp_dict_history', 'not-valid-json');
    const defaultHistory = [{ id: 1, term: '桜', tag: 'N3' }];

    const { result } = renderHook(() => useDictionarySearch({ defaultHistory }));
    expect(result.current.historyItems).toEqual(defaultHistory);

    act(() => {
      result.current.clearHistory();
    });
    expect(result.current.historyItems).toEqual([]);
    expect(localStorage.getItem('jp_dict_history')).toBeNull();
  });

  it('searches, syncs URL params, loads & caches word detail, and enriches pending kanji', async () => {
    const onSyncUrlParams = vi.fn();
    const summaryItem = { id: 101, kanji: '桜', jlptLevel: 'N3' };
    const fullDetail = {
      id: 101,
      kanji: '桜',
      jlptLevel: 'N3',
      senses: [{ meaning: 'hoa anh đào' }],
      kanjiBreakdown: [{ character: '桜', meaning: '', strokeCount: null, pendingEnrichment: true }],
    };

    dictionaryService.search.mockResolvedValue({
      items: [summaryItem],
      page: 0,
      size: 20,
      totalItems: 1,
      totalPages: 1,
    });
    dictionaryService.getWordDetail.mockResolvedValue(fullDetail);
    dictionaryService.getKanji.mockResolvedValue({
      character: '桜',
      meaning: 'Anh đào',
      hanViet: 'ANH',
      strokeCount: 10,
    });

    const { result } = renderHook(() => useDictionarySearch({ onSyncUrlParams }));

    await act(async () => {
      await result.current.handleSearch('桜', { jlpt: 'N3', type: 'noun' });
    });

    expect(onSyncUrlParams).toHaveBeenCalledWith('桜', 'N3', 'noun', 0);
    expect(result.current.searchResults).toEqual([summaryItem]);
    expect(result.current.pagination.totalItems).toBe(1);
    expect(result.current.historyItems[0].term).toBe('桜');

    await waitFor(() => {
      expect(result.current.currentWord?.kanjiBreakdown?.[0]?.meaning).toBe('Anh đào');
    });

    // Selecting the same item again uses detailCacheRef without re-fetching getWordDetail
    await act(async () => {
      result.current.handleSelectIndex(0);
    });
    expect(dictionaryService.getWordDetail).toHaveBeenCalledTimes(1);
    expect(dictionaryService.getKanji).toHaveBeenCalledTimes(1);
  });

  it('ignores stale out-of-order search responses (race condition guard)', async () => {
    const first = createDeferred();
    const second = createDeferred();

    dictionaryService.search
      .mockReturnValueOnce(first.promise)
      .mockReturnValueOnce(second.promise);

    const { result } = renderHook(() => useDictionarySearch());

    let p1;
    let p2;
    act(() => {
      p1 = result.current.handleSearch('first', { skipUrlSync: true });
      p2 = result.current.handleSearch('second', { skipUrlSync: true });
    });

    await act(async () => {
      second.resolve({
        items: [{ id: 2, kanji: '新しい', senses: [{ meaning: 'mới' }] }],
        page: 0,
        size: 20,
        totalItems: 1,
        totalPages: 1,
      });
      await p2;
    });

    await act(async () => {
      first.resolve({
        items: [{ id: 1, kanji: '古い', senses: [{ meaning: 'cũ' }] }],
        page: 0,
        size: 20,
        totalItems: 1,
        totalPages: 1,
      });
      await p1;
    });

    expect(result.current.searchResults[0].kanji).toBe('新しい');
    expect(result.current.currentWord.kanji).toBe('新しい');
  });

  it('handles search error with retrySearch, detail error fallback with retryWordDetail, and filter/page handlers', async () => {
    dictionaryService.search.mockRejectedValueOnce(new Error('Mất kết nối'));

    const { result } = renderHook(() => useDictionarySearch());

    await act(async () => {
      await result.current.handleSearch('日本');
    });
    expect(result.current.searchError).toBe('Mất kết nối');
    expect(result.current.searchResults).toEqual([]);

    const summary = { id: 50, kanji: '日本', jlptLevel: 'N5' };
    dictionaryService.search.mockResolvedValue({
      items: [summary],
      page: 0,
      size: 20,
      totalItems: 1,
      totalPages: 2,
    });
    dictionaryService.getWordDetail
      .mockRejectedValueOnce(new Error('Lỗi tải chi tiết'))
      .mockResolvedValueOnce({ ...summary, senses: [{ meaning: 'Nhật Bản' }] });

    await act(async () => {
      await result.current.retrySearch();
    });
    expect(result.current.searchError).toBe('');
    expect(result.current.currentWord).toEqual(summary);
    expect(result.current.detailError).toBe('Lỗi tải chi tiết');

    await act(async () => {
      await result.current.retryWordDetail();
    });
    expect(result.current.detailError).toBe('');
    expect(result.current.currentWord.senses).toEqual([{ meaning: 'Nhật Bản' }]);

    await act(async () => {
      result.current.handleJlptChange('N4');
      result.current.handleTypeChange('verb');
      await result.current.handlePageChange(1);
    });
    expect(result.current.selectedJlpt).toBe('N4');
    expect(result.current.selectedType).toBe('verb');

    act(() => {
      result.current.syncCriteriaState({ q: '猫', jlpt: 'N5', type: 'noun', page: 2 });
      result.current.clearResults();
    });
    expect(result.current.searchTerm).toBe('猫');
    expect(result.current.searchResults).toEqual([]);
    expect(result.current.currentWord).toBeNull();
  });
});
