import { useEffect, useCallback, useRef } from 'react';
import { useSearchParams } from 'react-router-dom';
import SearchBar from '../components/dictionary/SearchBar.jsx';
import WordCard from '../components/dictionary/WordCard.jsx';
import SearchResultsList from '../components/dictionary/SearchResultsList.jsx';
import SidebarWidgets from '../components/dictionary/SidebarWidgets.jsx';
import dictionaryService from '../services/dictionaryService.js';
import useDictionarySearch from '../hooks/useDictionarySearch.js';
import {
  parseDictionarySearchParams,
  buildDictionarySearchParams,
  hasActiveDictionaryCriteria,
  serializeSearchKey,
} from '../utils/dictionarySearchParams.js';

export default function SearchPage() {
  const [searchParams, setSearchParams] = useSearchParams();
  const initialCriteria = parseDictionarySearchParams(searchParams);
  const lastHandledKeyRef = useRef(null);

  const syncUrlParams = useCallback(
    (term, jlpt, type) => {
      const nextCriteria = { q: term, jlpt, type };
      const nextKey = serializeSearchKey(nextCriteria);
      const currentKey = serializeSearchKey(parseDictionarySearchParams(searchParams));
      if (nextKey === currentKey) {
        return;
      }
      lastHandledKeyRef.current = nextKey;
      setSearchParams(buildDictionarySearchParams(nextCriteria));
    },
    [searchParams, setSearchParams]
  );

  const {
    searchTerm,
    setSearchTerm,
    selectedJlpt,
    selectedType,
    searchResults,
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
  } = useDictionarySearch({
    initialQuery: initialCriteria.q,
    initialJlpt: initialCriteria.jlpt,
    initialType: initialCriteria.type,
    onSyncUrlParams: syncUrlParams,
  });

  useEffect(() => {
    dictionaryService.getTrendingKanji().then((data) => {
      if (data && data.length > 0) {
        setTrendingKanji(data);
      }
    });
  }, [setTrendingKanji]);

  useEffect(() => {
    const parsed = parseDictionarySearchParams(searchParams);
    const urlKey = serializeSearchKey(parsed);
    if (urlKey === lastHandledKeyRef.current) {
      return;
    }

    lastHandledKeyRef.current = urlKey;
    syncCriteriaState(parsed);

    if (hasActiveDictionaryCriteria(parsed)) {
      handleSearch(parsed.q, {
        jlpt: parsed.jlpt,
        type: parsed.type,
        skipUrlSync: true,
      });
    } else {
      clearResults();
    }
  }, [searchParams, syncCriteriaState, handleSearch, clearResults]);

  return (
    <div className="space-y-space-lg">
      <SearchBar
        searchTerm={searchTerm}
        onSearchChange={setSearchTerm}
        onSearchSubmit={(term, filters) => handleSearch(term, filters)}
        selectedJlpt={selectedJlpt}
        onJlptChange={handleJlptChange}
        selectedType={selectedType}
        onTypeChange={handleTypeChange}
        isLoading={isLoading}
      />

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-lg items-start">
        <section className="lg:col-span-8 flex flex-col space-y-space-lg">
          {!isLoading && searchResults.length > 1 && (
            <SearchResultsList
              results={searchResults}
              selectedIndex={selectedIndex}
              onSelectIndex={handleSelectIndex}
              searchTerm={searchTerm}
            />
          )}
          <WordCard
            word={currentWord}
            isLoading={isLoading || isDetailLoading}
            searchQuery={searchTerm}
            error={searchError}
            detailError={detailError}
            onRetry={retrySearch}
            onRetryDetail={retryWordDetail}
          />
        </section>

        <aside className="lg:col-span-4 flex flex-col space-y-space-lg">
          <SidebarWidgets
            historyItems={historyItems}
            onSelectHistory={(term) => {
              syncCriteriaState({ q: term, jlpt: 'all', type: 'all' });
              handleSearch(term, { jlpt: 'all', type: 'all' });
            }}
            onClearHistory={clearHistory}
            trendingKanji={trendingKanji}
            currentWord={currentWord}
          />
        </aside>
      </div>
    </div>
  );
}
