import { useCallback, useEffect, useState } from 'react';
import translationService from '../services/translationService.js';
import { extractApiError } from '../services/authService.js';
import { storage } from '../utils/storage.js';

const HISTORY_STORAGE_KEY = 'jp_dict_translate_history_v1';
const MAX_HISTORY_ITEMS = 12;

function loadInitialHistory() {
  const saved = storage.get(HISTORY_STORAGE_KEY, []);
  if (!Array.isArray(saved)) {
    return [];
  }
  return saved.filter((item) => item && typeof item === 'object');
}

export default function useTranslation() {
  const [sourceLang, setSourceLang] = useState('ja');
  const [targetLang, setTargetLang] = useState('vi');
  const [inputText, setInputText] = useState('');
  const [result, setResult] = useState(null);
  const [isLoading, setIsLoading] = useState(false);
  const [error, setError] = useState('');
  const [showFurigana, setShowFurigana] = useState(true);
  const [viewMode, setViewMode] = useState('split');
  const [hoveredSentenceIdx, setHoveredSentenceIdx] = useState(null);
  const [selectedToken, setSelectedToken] = useState(null);
  const [historyItems, setHistoryItems] = useState(loadInitialHistory);

  useEffect(() => {
    storage.set(HISTORY_STORAGE_KEY, historyItems);
  }, [historyItems]);

  const swapLanguages = useCallback(() => {
    setSourceLang((prev) => {
      const nextSource = prev === 'ja' ? 'vi' : 'ja';
      setTargetLang(nextSource === 'ja' ? 'vi' : 'ja');
      return nextSource;
    });
    if (result?.translatedText) {
      setInputText(result.translatedText);
      setResult(null);
      setSelectedToken(null);
    }
    setError('');
  }, [result]);

  const pushHistory = useCallback((entry) => {
    setHistoryItems((prev) => {
      const filtered = prev.filter(
        (item) => !(item.sourceText === entry.sourceText && item.sourceLang === entry.sourceLang)
      );
      return [entry, ...filtered].slice(0, MAX_HISTORY_ITEMS);
    });
  }, []);

  const translate = useCallback(
    async (overrideText, overrideOptions = {}) => {
      const textToTranslate = typeof overrideText === 'string' ? overrideText : inputText;
      const trimmed = textToTranslate.trim();
      if (!trimmed) {
        setError('Vui lòng nhập câu hoặc đoạn văn cần dịch.');
        return null;
      }

      const hasOverrideSource =
        overrideOptions?.sourceLang === 'ja' || overrideOptions?.sourceLang === 'vi';
      const effectiveSource = hasOverrideSource ? overrideOptions.sourceLang : sourceLang;
      const effectiveTarget =
        overrideOptions?.targetLang === 'ja' || overrideOptions?.targetLang === 'vi'
          ? overrideOptions.targetLang
          : hasOverrideSource
            ? effectiveSource === 'ja'
              ? 'vi'
              : 'ja'
            : targetLang;

      if (hasOverrideSource) {
        setSourceLang(effectiveSource);
        setTargetLang(effectiveTarget);
      }

      setIsLoading(true);
      setError('');
      setSelectedToken(null);

      try {
        const data = await translationService.translate({
          text: trimmed,
          sourceLang: effectiveSource,
          targetLang: effectiveTarget,
          tone: 'default',
          includeAnalysis: true,
        });
        setResult(data);
        pushHistory({
          id: `${Date.now()}`,
          sourceLang: effectiveSource,
          targetLang: effectiveTarget,
          sourceText: trimmed,
          translatedText: data.translatedText,
          createdAt: new Date().toISOString(),
        });
        return data;
      } catch (err) {
        setError(extractApiError(err, 'Không thể dịch văn bản lúc này. Vui lòng thử lại.'));
        return null;
      } finally {
        setIsLoading(false);
      }
    },
    [inputText, sourceLang, targetLang, pushHistory]
  );

  const clearAll = useCallback(() => {
    setInputText('');
    setResult(null);
    setError('');
    setSelectedToken(null);
    setHoveredSentenceIdx(null);
  }, []);

  const clearHistory = useCallback(() => {
    setHistoryItems([]);
  }, []);

  const loadFromHistory = useCallback((item) => {
    setSourceLang(item.sourceLang);
    setTargetLang(item.targetLang);
    setInputText(item.sourceText);
    setError('');
    setSelectedToken(null);
  }, []);

  return {
    sourceLang,
    targetLang,
    inputText,
    setInputText,
    result,
    isLoading,
    error,
    showFurigana,
    setShowFurigana,
    viewMode,
    setViewMode,
    hoveredSentenceIdx,
    setHoveredSentenceIdx,
    selectedToken,
    setSelectedToken,
    historyItems,
    swapLanguages,
    translate,
    clearAll,
    clearHistory,
    loadFromHistory,
  };
}

