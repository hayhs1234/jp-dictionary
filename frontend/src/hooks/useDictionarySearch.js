import { useState, useCallback, useRef } from 'react';
import dictionaryService, { formatDictionaryError } from '../services/dictionaryService.js';
import {
  extractPendingKanjiChars,
  mergeEnrichedKanjiIntoWord,
} from '../utils/dictionaryKanjiEnrichment.js';

const STORAGE_KEY = 'jp_dict_history';

function loadInitialHistory(defaultHistory) {
  try {
    const saved = localStorage.getItem(STORAGE_KEY);
    if (saved) return JSON.parse(saved);
  } catch {
    // ignore
  }
  return defaultHistory;
}

function isFullWordDetail(item) {
  return Boolean(item && Array.isArray(item.senses));
}

export default function useDictionarySearch({
  initialQuery = '',
  initialJlpt = 'all',
  initialType = 'all',
  initialPage = 0,
  pageSize = 20,
  defaultHistory = [],
  onSyncUrlParams = null,
} = {}) {
  const [searchTerm, setSearchTerm] = useState(initialQuery);
  const [selectedJlpt, setSelectedJlpt] = useState(initialJlpt);
  const [selectedType, setSelectedType] = useState(initialType);
  const [searchResults, setSearchResults] = useState([]);
  const [pagination, setPagination] = useState({
    page: Math.max(0, initialPage),
    size: pageSize,
    totalItems: 0,
    totalPages: 0,
  });
  const [selectedIndex, setSelectedIndex] = useState(0);
  const [currentWord, setCurrentWord] = useState(null);
  const [isLoading, setIsLoading] = useState(false);
  const [isDetailLoading, setIsDetailLoading] = useState(false);
  const [searchError, setSearchError] = useState('');
  const [detailError, setDetailError] = useState('');
  const [trendingKanji, setTrendingKanji] = useState([]);
  const [historyItems, setHistoryItems] = useState(() => loadInitialHistory(defaultHistory));

  const detailCacheRef = useRef(new Map());
  const kanjiCacheRef = useRef(new Map());
  const detailRequestSeqRef = useRef(0);
  const searchRequestSeqRef = useRef(0);
  const criteriaRef = useRef({ searchTerm, selectedJlpt, selectedType });
  criteriaRef.current = { searchTerm, selectedJlpt, selectedType };
  const onSyncUrlParamsRef = useRef(onSyncUrlParams);
  onSyncUrlParamsRef.current = onSyncUrlParams;
  const lastSearchRef = useRef({
    query: initialQuery,
    jlpt: initialJlpt,
    type: initialType,
    page: Math.max(0, initialPage),
  });

  const saveHistory = useCallback((term, tag = null) => {
    if (!term || !term.trim()) return;
    const clean = term.trim();
    setHistoryItems((prev) => {
      const filtered = prev.filter((item) => {
        const text = typeof item === 'string' ? item : item.term;
        return text !== clean;
      });
      const updated = [{ id: Date.now(), term: clean, tag: tag || 'Tra cứu' }, ...filtered].slice(
        0,
        10
      );
      try {
        localStorage.setItem(STORAGE_KEY, JSON.stringify(updated));
      } catch {
        // ignore
      }
      return updated;
    });
  }, []);

  const clearHistory = useCallback(() => {
    setHistoryItems([]);
    try {
      localStorage.removeItem(STORAGE_KEY);
    } catch {
      // ignore
    }
  }, []);

  const enrichPendingKanji = useCallback((wordDetail, seq) => {
    const pendingChars = extractPendingKanjiChars(wordDetail);
    if (pendingChars.length === 0) {
      return wordDetail;
    }

    const immediateMap = new Map();
    const charsToFetch = [];
    for (const ch of pendingChars) {
      if (kanjiCacheRef.current.has(ch)) {
        immediateMap.set(ch, kanjiCacheRef.current.get(ch));
      } else {
        charsToFetch.push(ch);
      }
    }

    const initialMerged =
      immediateMap.size > 0 ? mergeEnrichedKanjiIntoWord(wordDetail, immediateMap) : wordDetail;
    if (initialMerged !== wordDetail && wordDetail?.id) {
      detailCacheRef.current.set(wordDetail.id, initialMerged);
    }

    if (charsToFetch.length === 0) {
      return initialMerged;
    }

    Promise.allSettled(
      charsToFetch.map(async (ch) => {
        const resolved = await dictionaryService.getKanji(ch);
        if (resolved) {
          kanjiCacheRef.current.set(ch, resolved);
        }
        return [ch, resolved];
      })
    ).then((settled) => {
      const resolvedMap = new Map();
      for (const entry of settled) {
        if (entry.status === 'fulfilled' && Array.isArray(entry.value)) {
          const [ch, resolved] = entry.value;
          resolvedMap.set(ch, resolved || null);
        }
      }
      if (resolvedMap.size === 0) {
        return;
      }

      if (wordDetail?.id) {
        const cachedWord = detailCacheRef.current.get(wordDetail.id) || initialMerged;
        const nextCached = mergeEnrichedKanjiIntoWord(cachedWord, resolvedMap);
        detailCacheRef.current.set(wordDetail.id, nextCached);
      }

      if (seq !== detailRequestSeqRef.current) {
        return;
      }

      setCurrentWord((prev) => {
        if (!prev || prev.id !== wordDetail.id) {
          return prev;
        }
        return mergeEnrichedKanjiIntoWord(prev, resolvedMap);
      });
    });

    return initialMerged;
  }, []);

  const loadWordDetail = useCallback(
    async (summaryItem) => {
      const seq = ++detailRequestSeqRef.current;
      setDetailError('');
      if (!summaryItem) {
        setCurrentWord(null);
        setIsDetailLoading(false);
        return;
      }

      if (isFullWordDetail(summaryItem)) {
        detailCacheRef.current.set(summaryItem.id, summaryItem);
        const prepared = enrichPendingKanji(summaryItem, seq);
        setCurrentWord(prepared);
        setIsDetailLoading(false);
        return;
      }

      const cached = detailCacheRef.current.get(summaryItem.id);
      if (cached) {
        const prepared = enrichPendingKanji(cached, seq);
        setCurrentWord(prepared);
        setIsDetailLoading(false);
        return;
      }

      setIsDetailLoading(true);
      try {
        const detail = await dictionaryService.getWordDetail(summaryItem.id, {
          throwOnError: true,
        });
        if (seq !== detailRequestSeqRef.current) return;
        detailCacheRef.current.set(summaryItem.id, detail);
        const prepared = enrichPendingKanji(detail, seq);
        setCurrentWord(prepared);
      } catch (err) {
        if (seq === detailRequestSeqRef.current) {
          setCurrentWord(summaryItem);
          setDetailError(
            formatDictionaryError(
              err,
              'Không thể tải đầy đủ chi tiết từ vựng. Đang hiển thị thông tin tóm tắt.'
            )
          );
        }
      } finally {
        if (seq === detailRequestSeqRef.current) {
          setIsDetailLoading(false);
        }
      }
    },
    [enrichPendingKanji]
  );

  const handleSearch = useCallback(
    async (query, filters = {}) => {
      const currentCriteria = criteriaRef.current;
      const termToSearch = query !== undefined ? query : currentCriteria.searchTerm;
      const jlptToUse = filters.jlpt !== undefined ? filters.jlpt : currentCriteria.selectedJlpt;
      const typeToUse = filters.type !== undefined ? filters.type : currentCriteria.selectedType;
      const pageToUse = filters.page !== undefined ? Math.max(0, filters.page) : 0;

      lastSearchRef.current = {
        query: termToSearch,
        jlpt: jlptToUse,
        type: typeToUse,
        page: pageToUse,
      };

      if (onSyncUrlParamsRef.current && !filters.skipUrlSync) {
        onSyncUrlParamsRef.current(termToSearch, jlptToUse, typeToUse, pageToUse);
      }

      const searchSeq = ++searchRequestSeqRef.current;
      setSearchError('');
      setDetailError('');
      setIsLoading(true);
      try {
        const pageData = await dictionaryService.search(
          {
            q: termToSearch,
            jlpt: jlptToUse,
            type: typeToUse,
            page: pageToUse,
            size: pageSize,
          },
          { throwOnError: true }
        );

        if (searchSeq !== searchRequestSeqRef.current) return;

        const items = Array.isArray(pageData?.items) ? pageData.items : [];
        setPagination({
          page: pageData?.page ?? pageToUse,
          size: pageData?.size ?? pageSize,
          totalItems: pageData?.totalItems ?? items.length,
          totalPages: pageData?.totalPages ?? 0,
        });

        if (items.length > 0) {
          setSearchResults(items);
          setSelectedIndex(0);
          if (termToSearch.trim() && pageToUse === 0) {
            saveHistory(items[0].kanji || termToSearch, items[0].jlptLevel);
          }
          await loadWordDetail(items[0]);
        } else {
          detailRequestSeqRef.current++;
          setSearchResults([]);
          setSelectedIndex(0);
          setCurrentWord(null);
          setIsDetailLoading(false);
        }
      } catch (err) {
        if (searchSeq === searchRequestSeqRef.current) {
          detailRequestSeqRef.current++;
          setSearchResults([]);
          setPagination({ page: pageToUse, size: pageSize, totalItems: 0, totalPages: 0 });
          setSelectedIndex(0);
          setCurrentWord(null);
          setIsDetailLoading(false);
          setSearchError(formatDictionaryError(err));
        }
      } finally {
        if (searchSeq === searchRequestSeqRef.current) {
          setIsLoading(false);
        }
      }
    },
    [pageSize, saveHistory, loadWordDetail]
  );

  const syncCriteriaState = useCallback(({ q = '', jlpt = 'all', type = 'all', page = 0 } = {}) => {
    const safePage = Math.max(0, page);
    criteriaRef.current = { searchTerm: q, selectedJlpt: jlpt, selectedType: type };
    setSearchTerm(q);
    setSelectedJlpt(jlpt);
    setSelectedType(type);
    setPagination((prev) => ({ ...prev, page: safePage }));
    lastSearchRef.current = { query: q, jlpt, type, page: safePage };
  }, []);

  const clearResults = useCallback(() => {
    searchRequestSeqRef.current++;
    detailRequestSeqRef.current++;
    setSearchResults([]);
    setPagination({ page: 0, size: pageSize, totalItems: 0, totalPages: 0 });
    setSelectedIndex(0);
    setCurrentWord(null);
    setSearchError('');
    setDetailError('');
    setIsLoading(false);
    setIsDetailLoading(false);
  }, [pageSize]);

  const retrySearch = useCallback(() => {
    const { query, jlpt, type, page } = lastSearchRef.current;
    return handleSearch(query, { jlpt, type, page });
  }, [handleSearch]);

  const handlePageChange = useCallback(
    (nextPage) => {
      const safePage = Math.max(0, nextPage);
      const { query, jlpt, type } = lastSearchRef.current;
      return handleSearch(query, { jlpt, type, page: safePage });
    },
    [handleSearch]
  );

  const retryWordDetail = useCallback(() => {
    const selected = searchResults[selectedIndex] || currentWord;
    if (selected) {
      return loadWordDetail(selected);
    }
    return retrySearch();
  }, [searchResults, selectedIndex, currentWord, loadWordDetail, retrySearch]);

  const handleSelectIndex = useCallback(
    (index) => {
      setSelectedIndex(index);
      const selected = searchResults[index];
      if (selected) {
        saveHistory(selected.kanji || searchTerm, selected.jlptLevel);
        loadWordDetail(selected);
      }
    },
    [searchResults, searchTerm, saveHistory, loadWordDetail]
  );

  const handleJlptChange = useCallback(
    (lvl) => {
      const { searchTerm: q, selectedType: type } = criteriaRef.current;
      criteriaRef.current = { ...criteriaRef.current, selectedJlpt: lvl };
      setSelectedJlpt(lvl);
      handleSearch(q, { jlpt: lvl, type });
    },
    [handleSearch]
  );

  const handleTypeChange = useCallback(
    (t) => {
      const { searchTerm: q, selectedJlpt: jlpt } = criteriaRef.current;
      criteriaRef.current = { ...criteriaRef.current, selectedType: t };
      setSelectedType(t);
      handleSearch(q, { jlpt, type: t });
    },
    [handleSearch]
  );

  return {
    searchTerm,
    setSearchTerm,
    selectedJlpt,
    selectedType,
    searchResults,
    pagination,
    selectedIndex,
    currentWord,
    isLoading,
    isDetailLoading,
    searchError,
    detailError,
    trendingKanji,
    setTrendingKanji,
    historyItems,
    clearHistory,
    handleSearch,
    syncCriteriaState,
    clearResults,
    retrySearch,
    retryWordDetail,
    handleSelectIndex,
    handleJlptChange,
    handleTypeChange,
    handlePageChange,
  };
}

