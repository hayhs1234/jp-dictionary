import { useCallback, useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import AuthModal from '../components/auth/AuthModal.jsx';
import Icon from '../components/common/Icon.jsx';
import { useAuth } from '../contexts/AuthContext.jsx';
import { extractApiError } from '../services/authService.js';
import flashcardService from '../services/flashcardService.js';
import { formatCardCountLabel } from '../utils/flashcardCardHelpers.js';

const SORT_OPTIONS = [
  { value: 'popular', label: 'Phổ biến nhất' },
  { value: 'newest', label: 'Mới cập nhật' },
  { value: 'cards', label: 'Nhiều thẻ nhất' },
];

function getAuthorInitials(deck) {
  const source = (deck?.authorDisplayName || deck?.authorUsername || 'U').trim();
  const parts = source.split(/\s+/).filter(Boolean);
  if (parts.length >= 2) {
    return `${parts[0][0]}${parts[parts.length - 1][0]}`.toUpperCase();
  }
  return source.slice(0, 2).toUpperCase();
}

export default function PublicDecksPage() {
  const { isAuthenticated, isLoading: authLoading } = useAuth();

  const [searchInput, setSearchInput] = useState('');
  const [activeQuery, setActiveQuery] = useState('');
  const [sort, setSort] = useState('popular');
  const [page, setPage] = useState(0);

  const [pageData, setPageData] = useState({
    items: [],
    page: 0,
    size: 12,
    totalItems: 0,
    totalPages: 0,
  });
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState('');

  const [cloningDeckId, setCloningDeckId] = useState(null);
  const [cloneBanner, setCloneBanner] = useState(null);
  const [cloneError, setCloneError] = useState('');
  const [authModalOpen, setAuthModalOpen] = useState(false);
  const [pendingDeckName, setPendingDeckName] = useState('');

  const loadPublicDecks = useCallback(async () => {
    setLoading(true);
    setErrorMsg('');
    try {
      const data = await flashcardService.getPublicDecks({
        q: activeQuery,
        sort,
        page,
        size: 12,
      });
      setPageData({
        items: Array.isArray(data?.items) ? data.items : [],
        page: data?.page ?? page,
        size: data?.size ?? 12,
        totalItems: data?.totalItems ?? 0,
        totalPages: data?.totalPages ?? 0,
      });
    } catch (err) {
      setErrorMsg(extractApiError(err, 'Không thể tải danh sách bộ thẻ cộng đồng.'));
    } finally {
      setLoading(false);
    }
  }, [activeQuery, sort, page]);

  useEffect(() => {
    if (!authLoading) {
      loadPublicDecks();
    }
  }, [loadPublicDecks, authLoading, isAuthenticated]);

  const handleSearchSubmit = (event) => {
    event.preventDefault();
    setPage(0);
    setActiveQuery(searchInput.trim());
  };

  const handleClearSearch = () => {
    setSearchInput('');
    setActiveQuery('');
    setPage(0);
  };

  const handleCloneDeck = async (deck) => {
    if (authLoading || cloningDeckId !== null) {
      return;
    }
    if (!isAuthenticated) {
      setPendingDeckName(deck.name);
      setAuthModalOpen(true);
      return;
    }

    setCloningDeckId(deck.id);
    setCloneError('');
    setCloneBanner(null);
    try {
      const cloned = await flashcardService.clonePublicDeck(deck.id);
      setPageData((prev) => ({
        ...prev,
        items: prev.items.map((item) =>
          item.id === deck.id
            ? {
                ...item,
                alreadyCloned: true,
                clonedDeckId: cloned.id,
                cloneCount: (item.cloneCount || 0) + 1,
              }
            : item
        ),
      }));
      setCloneBanner({ deckId: cloned.id, deckName: cloned.name });
    } catch (err) {
      if (err?.response?.status === 401) {
        setPendingDeckName(deck.name);
        setAuthModalOpen(true);
      } else {
        setCloneError(extractApiError(err, 'Không thể sao lưu bộ thẻ này.'));
      }
    } finally {
      setCloningDeckId(null);
    }
  };

  return (
    <div className="space-y-space-lg">
      {/* Header Banner */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm flex flex-col md:flex-row md:items-center justify-between gap-space-md relative overflow-hidden">
        <div className="absolute -right-4 -bottom-6 select-none pointer-events-none opacity-5 font-kanji-headline text-[110px] text-on-surface">
          集
        </div>

        <div className="flex items-center space-x-space-md relative z-10">
          <div className="w-14 h-14 rounded-2xl bg-primary-fixed text-primary border border-outline-variant flex items-center justify-center shrink-0">
            <Icon name="public" className="text-3xl" />
          </div>
          <div className="space-y-1">
            <h1 className="text-headline-md font-headline-md font-bold text-on-surface">
              Kho bộ thẻ cộng đồng
            </h1>
            <p className="text-body-sm text-on-surface-variant max-w-2xl">
              Khám phá các bộ thẻ từ vựng &amp; Hán tự được chia sẻ công khai và sao lưu về bộ sưu tập cá nhân
              để học theo tiến độ riêng của bạn.
            </p>
          </div>
        </div>

        <div className="flex flex-wrap items-center gap-2 relative z-10">
          {isAuthenticated ? (
            <Link
              to="/decks"
              className="px-4 py-2 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold flex items-center space-x-1.5 shadow-sm transition-colors"
            >
              <Icon name="style" className="text-lg" />
              <span>Bộ thẻ của tôi</span>
            </Link>
          ) : (
            <Link
              to="/login"
              className="px-4 py-2 rounded-xl border border-outline-variant text-primary hover:bg-primary-fixed/40 text-body-sm font-bold flex items-center space-x-1.5 transition-colors"
            >
              <Icon name="login" className="text-lg" />
              <span>Đăng nhập để sao lưu</span>
            </Link>
          )}
        </div>
      </section>

      {/* Search & Sort Controls */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md shadow-sm flex flex-col md:flex-row md:items-center justify-between gap-space-md">
        <form onSubmit={handleSearchSubmit} className="flex-1 flex items-center gap-2">
          <div className="relative flex-1">
            <Icon
              name="search"
              className="text-xl text-outline absolute left-3 top-1/2 -translate-y-1/2 pointer-events-none"
            />
            <input
              type="text"
              value={searchInput}
              onChange={(e) => setSearchInput(e.target.value)}
              placeholder="Tìm theo tên bộ thẻ, mô tả hoặc tác giả..."
              className="w-full pl-10 pr-9 py-2.5 bg-surface-container-low border border-outline-variant focus:border-primary rounded-xl text-body-md text-on-surface"
            />
            {searchInput && (
              <button
                type="button"
                onClick={handleClearSearch}
                aria-label="Xóa từ khóa"
                className="absolute right-2.5 top-1/2 -translate-y-1/2 p-1 text-outline hover:text-on-surface cursor-pointer"
              >
                <Icon name="close" className="text-base" />
              </button>
            )}
          </div>
          <button
            type="submit"
            className="px-4 py-2.5 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold transition-colors cursor-pointer shrink-0"
          >
            Tìm kiếm
          </button>
        </form>

        <div className="flex flex-wrap items-center gap-1.5 shrink-0">
          {SORT_OPTIONS.map((opt) => (
            <button
              key={opt.value}
              type="button"
              onClick={() => {
                setSort(opt.value);
                setPage(0);
              }}
              className={`px-3 py-1.5 rounded-lg text-label-sm font-bold transition-colors cursor-pointer ${
                sort === opt.value
                  ? 'bg-primary text-on-primary shadow-xs'
                  : 'bg-surface-container-low text-on-surface-variant hover:bg-surface-container'
              }`}
            >
              {opt.label}
            </button>
          ))}
        </div>
      </section>

      {cloneBanner && (
        <div className="p-space-md rounded-xl bg-primary-fixed/40 border border-primary/30 text-on-surface flex flex-col sm:flex-row sm:items-center justify-between gap-2">
          <div className="flex items-center space-x-2 text-body-sm font-medium">
            <Icon name="check_circle" className="text-xl text-primary shrink-0" />
            <span>
              Đã sao lưu bộ thẻ <strong>{cloneBanner.deckName}</strong> về bộ sưu tập cá nhân!
            </span>
          </div>
          <Link
            to={`/decks?deckId=${cloneBanner.deckId}`}
            className="px-3.5 py-1.5 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-label-sm font-bold self-start sm:self-auto"
          >
            Mở bộ thẻ vừa lưu
          </Link>
        </div>
      )}

      {cloneError && (
        <div className="p-space-md rounded-xl bg-error-container/50 border border-error/30 text-error text-body-sm">
          {cloneError}
        </div>
      )}

      {errorMsg && (
        <div className="p-space-md rounded-xl bg-error-container/50 border border-error/30 text-error text-body-sm flex items-center justify-between">
          <span>{errorMsg}</span>
          <button
            type="button"
            onClick={loadPublicDecks}
            className="font-bold underline cursor-pointer"
          >
            Thử lại
          </button>
        </div>
      )}

      {/* Grid */}
      {loading ? (
        <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-space-md animate-pulse">
          {[1, 2, 3, 4, 5, 6].map((idx) => (
            <div
              key={idx}
              className="h-52 bg-surface-container-lowest border border-surface-container-high rounded-xl"
            />
          ))}
        </div>
      ) : pageData.items.length === 0 ? (
        <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl text-center space-y-3">
          <div className="w-14 h-14 mx-auto rounded-full bg-surface-container text-outline flex items-center justify-center">
            <Icon name="search_off" className="text-3xl" />
          </div>
          <h2 className="text-title-md font-bold text-on-surface">
            {activeQuery
              ? `Không tìm thấy bộ thẻ công khai nào cho "${activeQuery}"`
              : 'Chưa có bộ thẻ công khai nào'}
          </h2>
          <p className="text-body-sm text-on-surface-variant max-w-md mx-auto">
            {activeQuery
              ? 'Hãy thử từ khóa khác hoặc xóa bộ lọc tìm kiếm.'
              : 'Bạn có thể tạo bộ thẻ cá nhân và bật chế độ công khai để chia sẻ với mọi người.'}
          </p>
          {activeQuery && (
            <button
              type="button"
              onClick={handleClearSearch}
              className="px-4 py-2 rounded-xl bg-primary text-on-primary text-body-sm font-bold cursor-pointer"
            >
              Xem tất cả bộ thẻ
            </button>
          )}
        </section>
      ) : (
        <>
          <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-space-md">
            {pageData.items.map((deck) => {
              const isCloning = cloningDeckId === deck.id;
              return (
                <article
                  key={deck.id}
                  className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md shadow-sm hover:border-outline-variant transition-all flex flex-col justify-between space-y-space-md"
                >
                  <div className="space-y-3">
                    {/* Author & Status Badge */}
                    <div className="flex items-center justify-between gap-2">
                      <div className="flex items-center space-x-2 min-w-0">
                        <div className="w-8 h-8 rounded-[9999px] bg-primary-fixed text-primary font-bold text-xs flex items-center justify-center shrink-0 overflow-hidden border border-outline-variant">
                          {deck.authorAvatarUrl ? (
                            <img
                              src={deck.authorAvatarUrl}
                              alt={deck.authorDisplayName || deck.authorUsername}
                              className="w-full h-full object-cover"
                            />
                          ) : (
                            <span>{getAuthorInitials(deck)}</span>
                          )}
                        </div>
                        <div className="min-w-0">
                          <p className="text-label-sm font-bold text-on-surface truncate">
                            {deck.authorDisplayName || deck.authorUsername}
                          </p>
                          <p className="text-[11px] text-outline truncate">
                            @{deck.authorUsername}
                          </p>
                        </div>
                      </div>

                      {deck.isOwner ? (
                        <span className="px-2 py-0.5 rounded bg-secondary-fixed text-on-secondary-fixed-variant text-[11px] font-bold shrink-0">
                          Của bạn
                        </span>
                      ) : deck.alreadyCloned ? (
                        <span className="px-2 py-0.5 rounded bg-primary-fixed text-primary text-[11px] font-bold shrink-0">
                          ✓ Đã sao lưu
                        </span>
                      ) : null}
                    </div>

                    {/* Deck Name & Description */}
                    <div>
                      <Link
                        to={`/community-decks/${deck.id}`}
                        className="text-title-md font-bold text-on-surface hover:text-primary transition-colors line-clamp-1"
                      >
                        {deck.name}
                      </Link>
                      <p className="text-body-sm text-on-surface-variant line-clamp-2 mt-1 min-h-[2.5rem]">
                        {deck.description || 'Bộ thẻ học tiếng Nhật chia sẻ bởi cộng đồng.'}
                      </p>
                    </div>
                  </div>

                  <div className="space-y-3 pt-2 border-t border-surface-container-high">
                    <div className="flex items-center justify-between text-label-sm text-outline">
                      <span className="font-semibold text-primary">
                        {formatCardCountLabel(deck.cardCount)}
                      </span>
                      <span className="flex items-center space-x-1">
                        <Icon name="content_copy" className="text-sm" />
                        <span>{deck.cloneCount || 0} lượt sao lưu</span>
                      </span>
                    </div>

                    <div className="flex items-center gap-2">
                      <Link
                        to={`/community-decks/${deck.id}`}
                        className="flex-1 text-center px-3 py-2 rounded-xl border border-surface-container-high hover:bg-surface-container-low text-label-sm font-bold text-on-surface transition-colors"
                      >
                        Xem thẻ
                      </Link>

                      {deck.isOwner ? (
                        <Link
                          to={`/decks?deckId=${deck.id}`}
                          className="flex-1 text-center px-3 py-2 rounded-xl bg-surface-container hover:bg-surface-container-high text-label-sm font-bold text-on-surface transition-colors"
                        >
                          Quản lý
                        </Link>
                      ) : deck.alreadyCloned && deck.clonedDeckId ? (
                        <Link
                          to={`/decks?deckId=${deck.clonedDeckId}`}
                          className="flex-1 text-center px-3 py-2 rounded-xl bg-primary-fixed hover:bg-primary hover:text-on-primary text-primary text-label-sm font-bold transition-colors"
                        >
                          Mở bản sao
                        </Link>
                      ) : (
                        <button
                          type="button"
                          disabled={isCloning}
                          onClick={() => handleCloneDeck(deck)}
                          className="flex-1 px-3 py-2 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-label-sm font-bold flex items-center justify-center space-x-1 shadow-xs transition-colors disabled:opacity-60 cursor-pointer"
                        >
                          <Icon name="bookmark_added" className="text-base" />
                          <span>{isCloning ? 'Đang sao lưu...' : 'Sao lưu'}</span>
                        </button>
                      )}
                    </div>
                  </div>
                </article>
              );
            })}
          </div>

          {pageData.totalPages > 1 && (
            <div className="flex items-center justify-center gap-3 pt-2">
              <button
                type="button"
                disabled={pageData.page <= 0}
                onClick={() => setPage((prev) => Math.max(0, prev - 1))}
                className="px-4 py-2 rounded-xl border border-surface-container-high bg-surface-container-lowest text-body-sm font-semibold text-on-surface disabled:opacity-40 cursor-pointer disabled:cursor-not-allowed"
              >
                Trang trước
              </button>
              <span className="text-body-sm font-medium text-on-surface-variant">
                Trang {pageData.page + 1} / {pageData.totalPages}
              </span>
              <button
                type="button"
                disabled={pageData.page + 1 >= pageData.totalPages}
                onClick={() => setPage((prev) => prev + 1)}
                className="px-4 py-2 rounded-xl border border-surface-container-high bg-surface-container-lowest text-body-sm font-semibold text-on-surface disabled:opacity-40 cursor-pointer disabled:cursor-not-allowed"
              >
                Trang sau
              </button>
            </div>
          )}
        </>
      )}

      <AuthModal
        isOpen={authModalOpen}
        onClose={() => setAuthModalOpen(false)}
        subtitle="Sao lưu bộ thẻ từ cộng đồng"
        message={
          pendingDeckName
            ? `Bạn cần đăng nhập tài khoản để sao lưu bộ thẻ "${pendingDeckName}" về bộ sưu tập cá nhân của mình.`
            : 'Bạn cần đăng nhập tài khoản để sao lưu bộ thẻ công khai về bộ sưu tập cá nhân.'
        }
      />
    </div>
  );
}

