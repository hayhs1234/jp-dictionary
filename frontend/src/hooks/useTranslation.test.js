import { beforeEach, describe, expect, it, vi } from 'vitest';
import { act, renderHook } from '@testing-library/react';
import translationService from '../services/translationService.js';
import useTranslation from './useTranslation.js';

vi.mock('../services/translationService.js', () => ({
  default: {
    translate: vi.fn(),
  },
}));

describe('useTranslation', () => {
  beforeEach(() => {
    localStorage.clear();
    vi.clearAllMocks();
  });

  it('rejects empty/whitespace input without calling translationService', async () => {
    const { result } = renderHook(() => useTranslation());

    let response;
    await act(async () => {
      response = await result.current.translate('   ');
    });

    expect(response).toBeNull();
    expect(result.current.error).toContain('Vui lòng nhập câu hoặc đoạn văn cần dịch');
    expect(translationService.translate).not.toHaveBeenCalled();
  });

  it('translates text, deduplicates & persists history (max 12), and supports override language', async () => {
    translationService.translate.mockResolvedValue({
      translatedText: 'Xin chào',
      sentences: [],
    });

    const { result } = renderHook(() => useTranslation());

    act(() => {
      result.current.setInputText('  こんにちは  ');
    });

    await act(async () => {
      await result.current.translate();
    });

    expect(translationService.translate).toHaveBeenCalledWith({
      text: 'こんにちは',
      sourceLang: 'ja',
      targetLang: 'vi',
      tone: 'default',
      includeAnalysis: true,
    });
    expect(result.current.result).toEqual({ translatedText: 'Xin chào', sentences: [] });
    expect(result.current.historyItems).toHaveLength(1);
    expect(JSON.parse(localStorage.getItem('jp_dict_translate_history_v1'))).toHaveLength(1);

    // Translating same sourceText + sourceLang deduplicates history
    await act(async () => {
      await result.current.translate('こんにちは');
    });
    expect(result.current.historyItems).toHaveLength(1);

    // Override sourceLang auto-flips targetLang
    translationService.translate.mockResolvedValueOnce({ translatedText: 'おはよう' });
    await act(async () => {
      await result.current.translate('Chào buổi sáng', { sourceLang: 'vi' });
    });
    expect(result.current.sourceLang).toBe('vi');
    expect(result.current.targetLang).toBe('ja');
    expect(translationService.translate).toHaveBeenLastCalledWith({
      text: 'Chào buổi sáng',
      sourceLang: 'vi',
      targetLang: 'ja',
      tone: 'default',
      includeAnalysis: true,
    });
  });

  it('swaps languages, carries translatedText into inputText, loads history, and clears state', async () => {
    translationService.translate.mockResolvedValue({ translatedText: 'Tạm biệt' });

    const { result } = renderHook(() => useTranslation());

    await act(async () => {
      await result.current.translate('さようなら');
    });

    act(() => {
      result.current.swapLanguages();
    });
    expect(result.current.sourceLang).toBe('vi');
    expect(result.current.targetLang).toBe('ja');
    expect(result.current.inputText).toBe('Tạm biệt');
    expect(result.current.result).toBeNull();

    act(() => {
      result.current.loadFromHistory({
        sourceLang: 'ja',
        targetLang: 'vi',
        sourceText: 'ありがとう',
      });
    });
    expect(result.current.sourceLang).toBe('ja');
    expect(result.current.inputText).toBe('ありがとう');

    act(() => {
      result.current.clearAll();
      result.current.clearHistory();
    });
    expect(result.current.inputText).toBe('');
    expect(result.current.result).toBeNull();
    expect(result.current.historyItems).toEqual([]);
  });

  it('handles API failures cleanly using extractApiError', async () => {
    translationService.translate.mockRejectedValue({
      response: { data: { message: 'Dịch vụ dịch đang bận.' } },
    });

    const { result } = renderHook(() => useTranslation());

    let response;
    await act(async () => {
      response = await result.current.translate('テスト');
    });

    expect(response).toBeNull();
    expect(result.current.error).toBe('Dịch vụ dịch đang bận.');
    expect(result.current.isLoading).toBe(false);
  });
});

