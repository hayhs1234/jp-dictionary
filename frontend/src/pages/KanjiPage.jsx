import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { useSearchParams } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import Modal from '../components/common/Modal.jsx';
import DictionaryModeTabs from '../components/dictionary/DictionaryModeTabs.jsx';
import KanjiDetailPanel from '../components/kanji/KanjiDetailPanel.jsx';
import KanjiGrid from '../components/kanji/KanjiGrid.jsx';
import dictionaryService from '../services/dictionaryService.js';
import { extractUniqueKanji, isKanjiChar } from '../utils/kanjiStrokeLoader.js';
import { speakJapanese } from '../utils/speech.js';

const JLPT_FILTERS = [
  { id: 'all', label: 'Tất cả' },
  { id: 'N5', label: 'N5' },
  { id: 'N4', label: 'N4' },
  { id: 'N3', label: 'N3' },
  { id: 'N2', label: 'N2' },
  { id: 'N1', label: 'N1' },
  { id: 'other', label: 'Ngoài JLPT' },
];

const PAGE_SIZE = 24;

function normalizeJlptParam(value) {
  const clean = String(value || '').trim();
  if (!clean) return 'all';
  if (clean === 'Ngoài JLPT' || clean.toLowerCase() === 'other') return 'other';
  const upper = clean.toUpperCase();
  if (['N5', 'N4', 'N3', 'N2', 'N1'].includes(upper)) return upper;
  return 'all';
}

export default function KanjiPage() {
  const [searchParams, setSearchParams] = useSearchParams();

  const urlChar = searchParams.get('char') || '';
  const urlJlpt = normalizeJlptParam(searchParams.get('jlpt'));
  const urlQuery = searchParams.get('q') || '';
  const urlPage = Math.max(0, Number.parseInt(searchParams.get('page') || '0', 10) || 0);

  const [inputValue, setInputValue] = useState(urlQuery || urlChar);
  const [pageData, setPageData] = useState({
    items: [],
    page: 0,
    size: PAGE_SIZE,
    totalItems: 0,
    totalPages: 0,
  });
  const [isGridLoading, setIsGridLoading] = useState(true);
  const [selectedKanji, setSelectedKanji] = useState(null);
  const [isDetailLoading, setIsDetailLoading] = useState(false);
  const [lookupBanner, setLookupBanner] = useState(null);
  const [mobileModalOpen, setMobileModalOpen] = useState(false);

  const listSeqRef = useRef(0);
  const detailSeqRef = useRef(0);

  const inputKanjiChars = useMemo(() => extractUniqueKanji(inputValue), [inputValue]);

  const syncParams = useCallback(
    (next = {}) => {
      const merged = {
        char: next.char !== undefined ? next.char : urlChar,
        jlpt: next.jlpt !== undefined ? next.jlpt : urlJlpt,
        q: next.q !== undefined ? next.q : urlQuery,
        page: next.page !== undefined ? next.page : urlPage,
      };
      const params = {};
      if (merged.char) params.char = merged.char;
      if (merged.jlpt && merged.jlpt !== 'all') params.jlpt = merged.jlpt;
      if (merged.q) params.q = merged.q;
      if (merged.page > 0) params.page = String(merged.page);
      setSearchParams(params, { replace: true });
    },
    [urlChar, urlJlpt, urlQuery, urlPage, setSearchParams]
  );

  const loadKanjiList = useCallback(async (q, jlpt, page) => {
    const seq = ++listSeqRef.current;
    setIsGridLoading(true);
    try {
      const data = await dictionaryService.searchKanji({
        q,
        jlpt,
        page,
        size: PAGE_SIZE,
      });
      if (seq !== listSeqRef.current) return null;
      setPageData(data);
      return data;
    } finally {
      if (seq === listSeqRef.current) {
        setIsGridLoading(false);
      }
    }
  }, []);

  const loadKanjiByChar = useCallback(async (char, { openMobile = false, showSyncNotice = false } = {}) => {
    const cleanChar = Array.from(String(char || '').trim())[0];
    if (!cleanChar || !isKanjiChar(cleanChar)) {
      return null;
    }
    const seq = ++detailSeqRef.current;
    setIsDetailLoading(true);
    if (openMobile && typeof window !== 'undefined' && window.innerWidth < 1024) {
      setMobileModalOpen(true);
    }

    try {
      const detail = await dictionaryService.getKanji(cleanChar);
      if (seq !== detailSeqRef.current) return null;
      if (detail) {
        setSelectedKanji(detail);
        if (showSyncNotice) {
          const isExternal = Boolean(
            detail.externalSynced || (detail.hanViet && detail.hanViet.startsWith('HÁN TỰ ('))
          );
          setLookupBanner({
            type: 'success',
            message: isExternal
              ? `Đã tra cứu & đồng bộ chữ Hán 「${detail.character}」 vào cơ sở dữ liệu.`
              : `Đã tải chi tiết chữ Hán 「${detail.character}」 từ cơ sở dữ liệu.`,
          });
        }
      } else {
        setLookupBanner({
          type: 'error',
          message: `Không tìm thấy dữ liệu cho chữ Hán 「${cleanChar}」 từ cơ sở dữ liệu lẫn API ngoài.`,
        });
      }
      return detail;
    } finally {
      if (seq === detailSeqRef.current) {
        setIsDetailLoading(false);
      }
    }
  }, []);

  useEffect(() => {
    loadKanjiList(urlQuery, urlJlpt, urlPage).then((data) => {
      if (!urlChar && data?.items?.length > 0) {
        setSelectedKanji((prev) => prev || data.items[0]);
      }
    });
  }, [urlQuery, urlJlpt, urlPage, loadKanjiList]);

  useEffect(() => {
    if (urlChar && isKanjiChar(urlChar)) {
      loadKanjiByChar(urlChar);
    }
  }, [urlChar, loadKanjiByChar]);

  const handleSelectKanjiItem = (item) => {
    if (!item?.character) return;
    setLookupBanner(null);
    setSelectedKanji(item);
    speakJapanese(item.character);
    syncParams({ char: item.character });
    if (typeof window !== 'undefined' && window.innerWidth < 1024) {
      setMobileModalOpen(true);
    }
  };

  const handleDirectLookup = async (targetChar) => {
    const cleanChar = Array.from(String(targetChar || '').trim())[0];
    if (!cleanChar || !isKanjiChar(cleanChar)) {
      return;
    }
    setLookupBanner(null);
    syncParams({ char: cleanChar, q: cleanChar, page: 0 });
    const detail = await loadKanjiByChar(cleanChar, {
      openMobile: true,
      showSyncNotice: true,
    });
    if (detail) {
      // Refresh the list after getKanji so newly cached external Kanji appears immediately in DB results
      await loadKanjiList(cleanChar, urlJlpt, 0);
    }
  };

  const handleSearchSubmit = async (event) => {
    event.preventDefault();
    const trimmed = inputValue.trim();
    setLookupBanner(null);

    if (!trimmed) {
      syncParams({ q: '', page: 0 });
      return;
    }

    const kanjiChars = extractUniqueKanji(trimmed);
    if (kanjiChars.length > 0) {
      const targetChar = kanjiChars[0];
      syncParams({ q: targetChar, char: targetChar, page: 0 });
      const detail = await loadKanjiByChar(targetChar, {
        openMobile: true,
        showSyncNotice: true,
      });
      if (detail) {
        await loadKanjiList(targetChar, urlJlpt, 0);
      }
      return;
    }

    syncParams({ q: trimmed, page: 0 });
  };

  const handleFilterChange = (nextJlpt) => {
    setLookupBanner(null);
    syncParams({ jlpt: nextJlpt, page: 0 });
  };

  const handleResetFilters = () => {
    setInputValue('');
    setLookupBanner(null);
    syncParams({ q: '', jlpt: 'all', page: 0 });
  };

  return (
    <div className="space-y-space-lg">
      {/* Header & Direct Kanji Search */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
        <div className="flex flex-wrap items-center justify-between gap-space-sm">
          <DictionaryModeTabs activeTab="kanji" />
        </div>

        <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
          <div>
            <div className="flex items-center gap-2 text-label-sm font-bold uppercase tracking-wider text-primary">
              <Icon name="draw" className="text-base" />
              <span>Tra cứu &amp; Luyện viết Hán tự</span>
            </div>
            <h1 className="text-headline-md font-headline-md font-bold text-on-surface mt-1">
              Từ điển Kanji &amp; Luyện viết theo nét
            </h1>
            <p className="text-body-sm text-on-surface-variant mt-1">
              Duyệt chữ Hán theo cấp độ JLPT hoặc nhập trực tiếp một chữ Hán bất kỳ (hỗ trợ tự động tải &amp; lưu chữ mới vào cơ sở dữ liệu).
            </p>
          </div>
        </div>

        <form onSubmit={handleSearchSubmit} className="flex flex-col sm:flex-row gap-2.5">
          <div className="relative flex-1">
            <Icon
              name="search"
              className="text-xl text-outline absolute left-3.5 top-1/2 -translate-y-1/2 pointer-events-none"
            />
            <input
              type="text"
              value={inputValue}
              onChange={(e) => setInputValue(e.target.value)}
              placeholder="Nhập chữ Hán (vd: 木, 苺, 兎), âm Hán Việt, On/Kun hoặc nghĩa..."
              aria-label="Tìm kiếm hoặc tra cứu Kanji"
              className="w-full pl-10 pr-10 py-2.5 rounded-xl bg-surface-container-low border border-outline-variant focus:border-primary focus:ring-2 focus:ring-primary/20 text-body-md text-on-surface outline-none transition-all"
            />
            {inputValue && (
              <button
                type="button"
                onClick={handleResetFilters}
                className="absolute right-3 top-1/2 -translate-y-1/2 text-outline hover:text-on-surface cursor-pointer"
                aria-label="Xóa từ khóa tìm kiếm Kanji"
              >
                <Icon name="close" className="text-lg" />
              </button>
            )}
          </div>

          <button
            type="submit"
            className="px-5 py-2.5 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-label-md font-semibold flex items-center justify-center gap-1.5 shadow-sm cursor-pointer transition-colors shrink-0"
          >
            <Icon name="search" className="text-lg" />
            <span>Tra cứu Kanji</span>
          </button>
        </form>

        {/* Quick selector chips when user types multi-kanji input */}
        {inputKanjiChars.length > 1 && (
          <div className="flex flex-wrap items-center gap-2 text-label-sm">
            <span className="text-on-surface-variant font-medium">Chọn từng chữ Hán:</span>
            {inputKanjiChars.map((ch) => (
              <button
                key={ch}
                type="button"
                onClick={() => handleDirectLookup(ch)}
                className={`px-2.5 py-1 rounded-lg border font-kanji-headline text-base font-bold cursor-pointer transition-colors ${
                  selectedKanji?.character === ch
                    ? 'bg-primary text-on-primary border-primary'
                    : 'bg-surface-container-low text-on-surface border-outline-variant hover:border-primary'
                }`}
              >
                {ch}
              </button>
            ))}
          </div>
        )}

        {/* JLPT Filters */}
        <div className="flex flex-wrap items-center justify-between gap-3 pt-2 border-t border-surface-container-high">
          <div className="flex flex-wrap items-center gap-1.5">
            {JLPT_FILTERS.map((f) => {
              const isActive = urlJlpt === f.id;
              return (
                <button
                  key={f.id}
                  type="button"
                  onClick={() => handleFilterChange(f.id)}
                  aria-pressed={isActive}
                  className={`px-3 py-1.5 rounded-lg text-label-md font-semibold transition-colors cursor-pointer ${
                    isActive
                      ? 'bg-primary-fixed text-primary border border-outline-variant font-bold'
                      : 'bg-surface-container-low text-on-surface-variant border border-surface-container-high hover:text-on-surface'
                  }`}
                >
                  {f.label}
                </button>
              );
            })}
          </div>

          <span className="text-label-sm text-outline">
            Tìm thấy <strong>{pageData.totalItems}</strong> chữ Hán
          </span>
        </div>

        {lookupBanner && (
          <div
            className={`px-3.5 py-2.5 rounded-xl border text-body-sm flex items-center justify-between gap-2 ${
              lookupBanner.type === 'error'
                ? 'bg-error-container/40 border-error/40 text-error'
                : 'bg-secondary-container/30 border-secondary/35 text-on-surface'
            }`}
          >
            <div className="flex items-center gap-2">
              <Icon
                name={lookupBanner.type === 'error' ? 'error' : 'check_circle'}
                className={`text-lg ${lookupBanner.type === 'error' ? 'text-error' : 'text-secondary'}`}
              />
              <span>{lookupBanner.message}</span>
            </div>
            <button
              type="button"
              onClick={() => setLookupBanner(null)}
              className="p-1 text-outline hover:text-on-surface cursor-pointer"
              aria-label="Đóng thông báo"
            >
              <Icon name="close" className="text-base" />
            </button>
          </div>
        )}
      </section>

      {/* Main Content: 2-Column Layout */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-lg items-start">
        <section className="lg:col-span-7 bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
          <KanjiGrid
            items={pageData.items}
            selectedChar={selectedKanji?.character || ''}
            isLoading={isGridLoading}
            page={pageData.page}
            totalPages={pageData.totalPages}
            totalItems={pageData.totalItems}
            emptyQuery={urlQuery || inputValue}
            onSelectKanji={handleSelectKanjiItem}
            onPageChange={(nextPage) => syncParams({ page: nextPage })}
            onLookupDirect={handleDirectLookup}
          />
        </section>

        <aside className="hidden lg:block lg:col-span-5 lg:sticky lg:top-20">
          <KanjiDetailPanel kanji={selectedKanji} isLoading={isDetailLoading} />
        </aside>
      </div>

      {/* Mobile Detail Modal */}
      <Modal
        isOpen={mobileModalOpen && (Boolean(selectedKanji) || isDetailLoading)}
        onClose={() => setMobileModalOpen(false)}
        maxWidth="max-w-lg"
        ariaLabel={selectedKanji ? `Chi tiết chữ Hán ${selectedKanji.character}` : 'Chi tiết chữ Hán'}
      >
        <div className="max-h-[85vh] overflow-y-auto">
          <KanjiDetailPanel
            kanji={selectedKanji}
            isLoading={isDetailLoading}
            onClose={() => setMobileModalOpen(false)}
          />
        </div>
      </Modal>
    </div>
  );
}
