import { useEffect, useCallback } from 'react';
import { useNavigate } from 'react-router-dom';
import SearchBar from '../components/dictionary/SearchBar.jsx';
import WordCard from '../components/dictionary/WordCard.jsx';
import SearchResultsList from '../components/dictionary/SearchResultsList.jsx';
import SidebarWidgets from '../components/dictionary/SidebarWidgets.jsx';
import dictionaryService from '../services/dictionaryService.js';
import useDictionarySearch from '../hooks/useDictionarySearch.js';
import {
  buildDictionarySearchPath,
  hasActiveDictionaryCriteria,
} from '../utils/dictionarySearchParams.js';

const DEFAULT_HOME_HISTORY = [
  { id: 1, term: '木漏れ日', tag: 'N2' },
  { id: 2, term: '食べる', tag: 'N5' },
  { id: 3, term: '日本語', tag: 'N5' },
  { id: 4, term: '親切', tag: 'N4' },
];

export default function HomePage() {
  const navigate = useNavigate();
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
    retrySearch,
    retryWordDetail,
    handleSelectIndex,
  } = useDictionarySearch({
    initialQuery: '木漏れ日',
    defaultHistory: DEFAULT_HOME_HISTORY,
  });

  const navigateToSearch = useCallback(
    (nextQuery, nextJlpt = selectedJlpt, nextType = selectedType) => {
      const criteria = {
        q: nextQuery ?? '',
        jlpt: nextJlpt ?? 'all',
        type: nextType ?? 'all',
      };
      if (hasActiveDictionaryCriteria(criteria)) {
        navigate(buildDictionarySearchPath(criteria));
      }
    },
    [navigate, selectedJlpt, selectedType]
  );

  // Initial load
  useEffect(() => {
    handleSearch('木漏れ日');
    dictionaryService.getTrendingKanji().then((data) => {
      if (data && data.length > 0) {
        setTrendingKanji(data);
      }
    });
  }, []);

  return (
    <>
      {/* 1. HERO SEARCH & INPUT CONTROL SECTION */}
      <SearchBar
        searchTerm={searchTerm}
        onSearchChange={setSearchTerm}
        onSearchSubmit={(term, filters) =>
          navigateToSearch(
            term,
            filters?.jlpt ?? selectedJlpt,
            filters?.type ?? selectedType
          )
        }
        selectedJlpt={selectedJlpt}
        onJlptChange={(lvl) => navigateToSearch(searchTerm, lvl, selectedType)}
        selectedType={selectedType}
        onTypeChange={(t) => navigateToSearch(searchTerm, selectedJlpt, t)}
        isLoading={isLoading}
      />

      {/* 2 & 3. MAIN CONTENT: 12-COLUMN ASYMMETRIC BENTO GRID */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-lg items-start">
        {/* LEFT & CENTER VIEW (8 COLS): RICH DETAILED DEFINITION */}
        <section className="lg:col-span-8 flex flex-col space-y-space-lg">
          {/* Multi-result selector */}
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

        {/* RIGHT COLUMN (4 COLS): SEARCH RADAR */}
        <aside className="lg:col-span-4 flex flex-col space-y-space-lg">
          <SidebarWidgets
            historyItems={historyItems}
            onSelectHistory={(term) => navigateToSearch(term, 'all', 'all')}
            onClearHistory={clearHistory}
            trendingKanji={trendingKanji}
            currentWord={currentWord}
          />
        </aside>
      </div>
    </>
  );
}
