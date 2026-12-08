import { useCallback, useEffect, useMemo, useState } from 'react';
import { Link, useSearchParams } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import { extractApiError } from '../services/authService.js';
import flashcardService from '../services/flashcardService.js';
import {
  countFlashcardsByType,
  filterFlashcardsByType,
  formatCardCountLabel,
  isKanjiCard,
} from '../utils/flashcardCardHelpers.js';
import { speakJapanese } from '../utils/speech.js';

export default function DecksPage() {
  const [searchParams] = useSearchParams();
  const requestedDeckId = Number(searchParams.get('deckId')) || null;

  const [decks, setDecks] = useState([]);
  const [selectedDeckId, setSelectedDeckId] = useState(null);
  const [cards, setCards] = useState([]);

  const [loadingDecks, setLoadingDecks] = useState(true);
  const [loadingCards, setLoadingCards] = useState(false);
  const [decksError, setDecksError] = useState('');
  const [cardsError, setCardsError] = useState('');

  const [showCreateForm, setShowCreateForm] = useState(false);
  const [newDeckName, setNewDeckName] = useState('');
  const [newDeckDesc, setNewDeckDesc] = useState('');
  const [creatingDeck, setCreatingDeck] = useState(false);
  const [createError, setCreateError] = useState('');

  const [confirmDeleteDeckId, setConfirmDeleteDeckId] = useState(null);
  const [deletingDeckId, setDeletingDeckId] = useState(null);
  const [removingCardId, setRemovingCardId] = useState(null);
  const [cardTypeFilter, setCardTypeFilter] = useState('all');
  const [togglingVisibility, setTogglingVisibility] = useState(false);
  const [visibilityError, setVisibilityError] = useState('');
  const [reviewOverview, setReviewOverview] = useState(null);

  const selectedDeck = decks.find((deck) => deck.id === selectedDeckId) || null;
  const cardCounts = useMemo(() => countFlashcardsByType(cards), [cards]);
  const visibleCards = useMemo(
    () => filterFlashcardsByType(cards, cardTypeFilter),
    [cards, cardTypeFilter]
  );

  const loadCards = useCallback(async (deckId) => {
    if (!deckId) {
      setCards([]);
      return;
    }
    setLoadingCards(true);
    setCardsError('');
    try {
      const list = await flashcardService.getDeckFlashcards(deckId);
      setCards(Array.isArray(list) ? list : []);
    } catch (err) {
      setCardsError(extractApiError(err, 'Không thể tải danh sách thẻ trong bộ thẻ này.'));
    } finally {
      setLoadingCards(false);
    }
  }, []);

  const loadDecks = useCallback(async () => {
    setLoadingDecks(true);
    setDecksError('');
    try {
      const [list, overview] = await Promise.all([
        flashcardService.getMyDecks(),
        flashcardService.getReviewOverview().catch(() => null),
      ]);
      const safeList = Array.isArray(list) ? list : [];
      setDecks(safeList);
      setReviewOverview(overview);
      setSelectedDeckId((prev) => {
        if (requestedDeckId && safeList.some((item) => item.id === requestedDeckId)) {
          return requestedDeckId;
        }
        if (prev && safeList.some((item) => item.id === prev)) {
          return prev;
        }
        return safeList.length > 0 ? safeList[0].id : null;
      });
    } catch (err) {
      setDecksError(extractApiError(err, 'Không thể tải danh sách bộ thẻ cá nhân.'));
    } finally {
      setLoadingDecks(false);
    }
  }, [requestedDeckId]);

  useEffect(() => {
    loadDecks();
  }, [loadDecks]);

  useEffect(() => {
    setCardTypeFilter('all');
    if (selectedDeckId) {
      loadCards(selectedDeckId);
    } else {
      setCards([]);
    }
  }, [selectedDeckId, loadCards]);

  const handleCreateDeck = async (event) => {
    event.preventDefault();
    const cleanName = newDeckName.trim();
    if (!cleanName) {
      setCreateError('Tên bộ thẻ không được để trống.');
      return;
    }

    setCreatingDeck(true);
    setCreateError('');
    try {
      const created = await flashcardService.createDeck({
        name: cleanName,
        description: newDeckDesc.trim(),
      });
      setDecks((prev) => [created, ...prev]);
      setSelectedDeckId(created.id);
      setNewDeckName('');
      setNewDeckDesc('');
      setShowCreateForm(false);
    } catch (err) {
      setCreateError(extractApiError(err, 'Không thể tạo bộ thẻ mới.'));
    } finally {
      setCreatingDeck(false);
    }
  };

  const handleDeleteDeck = async (deckId) => {
    setDeletingDeckId(deckId);
    setDecksError('');
    try {
      await flashcardService.deleteDeck(deckId);
      const remaining = decks.filter((item) => item.id !== deckId);
      setDecks(remaining);
      setConfirmDeleteDeckId(null);
      if (selectedDeckId === deckId) {
        setSelectedDeckId(remaining.length > 0 ? remaining[0].id : null);
      }
    } catch (err) {
      setDecksError(extractApiError(err, 'Không thể xóa bộ thẻ.'));
    } finally {
      setDeletingDeckId(null);
    }
  };

  const handleRemoveCard = async (card) => {
    if (!selectedDeckId || !card) {
      return;
    }
    const kanjiMode = isKanjiCard(card);
    setRemovingCardId(card.id);
    setCardsError('');
    try {
      if (kanjiMode) {
        await flashcardService.removeKanjiFromDeck(selectedDeckId, card.kanjiEntryId);
      } else {
        await flashcardService.removeWordFromDeck(selectedDeckId, card.dictionaryEntryId);
      }
      setCards((prev) => prev.filter((item) => item.id !== card.id));
      setDecks((prev) =>
        prev.map((deck) => {
          if (deck.id !== selectedDeckId) {
            return deck;
          }
          const nextCount = Math.max(0, (deck.cardCount || 1) - 1);
          return {
            ...deck,
            cardCount: nextCount,
            isPublic: nextCount === 0 ? false : deck.isPublic,
          };
        })
      );
    } catch (err) {
      setCardsError(
        extractApiError(
          err,
          `Không thể gỡ ${kanjiMode ? 'chữ Hán' : 'từ vựng'} khỏi bộ thẻ.`
        )
      );
    } finally {
      setRemovingCardId(null);
    }
  };

  const handleToggleVisibility = async (deck) => {
    if (!deck || togglingVisibility) {
      return;
    }
    setTogglingVisibility(true);
    setVisibilityError('');
    try {
      const updated = await flashcardService.updateDeckVisibility(deck.id, !deck.isPublic);
      setDecks((prev) => prev.map((item) => (item.id === updated.id ? updated : item)));
    } catch (err) {
      setVisibilityError(extractApiError(err, 'Không thể cập nhật trạng thái công khai.'));
    } finally {
      setTogglingVisibility(false);
    }
  };

  return (
    <div className="space-y-space-lg">
      {/* Header Summary Card */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm flex flex-col md:flex-row md:items-center justify-between gap-space-md relative overflow-hidden">
        <div className="absolute -right-4 -bottom-6 select-none pointer-events-none opacity-5 font-kanji-headline text-[110px] text-on-surface">
          単
        </div>

        <div className="flex items-center space-x-space-md relative z-10">
          <div className="w-14 h-14 rounded-2xl bg-primary-fixed text-primary border border-outline-variant flex items-center justify-center shrink-0">
            <Icon name="style" className="text-3xl" />
          </div>
          <div className="space-y-1">
            <h1 className="text-headline-md font-headline-md font-bold text-on-surface">
              Bộ thẻ Flashcard cá nhân
            </h1>
            <p className="text-body-sm text-on-surface-variant">
              Quản lý các bộ thẻ từ vựng và Hán tự tiếng Nhật bạn đã tạo và lưu từ từ điển.
            </p>
            {reviewOverview && reviewOverview.totalCards > 0 && (
              <div className="flex flex-wrap items-center gap-2 pt-1 text-label-sm">
                <span className="px-2.5 py-0.5 rounded-full bg-primary-fixed text-primary font-bold">
                  Cần ôn SRS: {(reviewOverview.dueCount || 0) + (reviewOverview.newCount || 0)} thẻ
                </span>
                <span className="px-2.5 py-0.5 rounded-full bg-surface-container text-on-surface-variant font-semibold">
                  Đã ôn hôm nay: {reviewOverview.reviewedTodayCount || 0} lượt
                </span>
              </div>
            )}
          </div>
        </div>

        <div className="flex flex-wrap items-center gap-2 relative z-10">
          <Link
            to="/community-decks"
            className="px-4 py-2 rounded-xl border border-outline-variant bg-surface-container-low hover:bg-primary-fixed/30 text-body-sm font-semibold text-primary flex items-center space-x-1.5 transition-colors"
          >
            <Icon name="public" className="text-lg" />
            <span>Kho bộ thẻ công khai</span>
          </Link>
          <Link
            to="/"
            className="px-4 py-2 rounded-xl border border-surface-container-high hover:bg-surface-container-low text-body-sm font-semibold text-on-surface flex items-center space-x-1.5 transition-colors"
          >
            <Icon name="search" className="text-lg text-primary" />
            <span>Tra từ để thêm</span>
          </Link>
          <button
            type="button"
            onClick={() => {
              setShowCreateForm((prev) => !prev);
              setCreateError('');
            }}
            className="px-4 py-2 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold flex items-center space-x-1.5 shadow-sm transition-colors cursor-pointer"
          >
            <Icon name="add_circle" className="text-lg" />
            <span>Tạo bộ thẻ mới</span>
          </button>
        </div>
      </section>

      {/* Create Deck Form */}
      {showCreateForm && (
        <section className="bg-surface-container-lowest border border-outline-variant rounded-xl p-space-lg shadow-sm">
          <form onSubmit={handleCreateDeck} className="space-y-space-md">
            <div className="flex items-center justify-between">
              <h2 className="text-title-md font-bold text-on-surface">Tạo bộ thẻ mới</h2>
              <button
                type="button"
                onClick={() => setShowCreateForm(false)}
                className="text-body-sm text-outline hover:text-on-surface cursor-pointer"
              >
                Đóng
              </button>
            </div>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-space-md">
              <div className="space-y-1">
                <label
                  htmlFor="deck-name-input"
                  className="block text-label-md font-semibold text-on-surface"
                >
                  Tên bộ thẻ <span className="text-error">*</span>
                </label>
                <input
                  id="deck-name-input"
                  type="text"
                  value={newDeckName}
                  onChange={(e) => setNewDeckName(e.target.value)}
                  maxLength={150}
                  placeholder="Ví dụ: Từ vựng N3 - Giao tiếp"
                  className="w-full px-3.5 py-2.5 bg-surface-container-low border border-outline-variant focus:border-primary rounded-xl text-body-md text-on-surface"
                />
              </div>
              <div className="space-y-1">
                <label
                  htmlFor="deck-desc-input"
                  className="block text-label-md font-semibold text-on-surface"
                >
                  Mô tả (không bắt buộc)
                </label>
                <input
                  id="deck-desc-input"
                  type="text"
                  value={newDeckDesc}
                  onChange={(e) => setNewDeckDesc(e.target.value)}
                  maxLength={2000}
                  placeholder="Ghi chú chủ đề hoặc mục tiêu ôn tập"
                  className="w-full px-3.5 py-2.5 bg-surface-container-low border border-outline-variant focus:border-primary rounded-xl text-body-md text-on-surface"
                />
              </div>
            </div>
            {createError && (
              <p className="text-body-sm text-error font-medium">{createError}</p>
            )}
            <div className="flex justify-end gap-2">
              <button
                type="button"
                onClick={() => setShowCreateForm(false)}
                className="px-4 py-2 rounded-xl border border-surface-container-high text-body-sm font-semibold text-on-surface-variant hover:bg-surface-container-low cursor-pointer"
              >
                Hủy
              </button>
              <button
                type="submit"
                disabled={creatingDeck}
                className="px-5 py-2 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold disabled:opacity-60 cursor-pointer"
              >
                {creatingDeck ? 'Đang tạo...' : 'Lưu bộ thẻ'}
              </button>
            </div>
          </form>
        </section>
      )}

      {decksError && (
        <div className="p-space-md rounded-xl bg-error-container/50 border border-error/30 text-error text-body-sm flex items-center justify-between">
          <span>{decksError}</span>
          <button
            type="button"
            onClick={loadDecks}
            className="font-bold underline cursor-pointer"
          >
            Thử lại
          </button>
        </div>
      )}

      {/* Main Master-Detail Grid */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-lg items-start">
        {/* Left: User's Decks List */}
        <aside className="lg:col-span-4 bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md shadow-sm space-y-space-sm">
          <div className="flex items-center justify-between pb-2 border-b border-surface-container-high">
            <h2 className="text-title-sm font-bold text-on-surface flex items-center space-x-1.5">
              <Icon name="folder_special" className="text-primary text-xl" />
              <span>Danh sách bộ thẻ ({decks.length})</span>
            </h2>
          </div>

          {loadingDecks ? (
            <div className="space-y-2 py-2 animate-pulse">
              <div className="h-14 bg-surface-container rounded-lg" />
              <div className="h-14 bg-surface-container rounded-lg" />
            </div>
          ) : decks.length === 0 ? (
            <div className="py-8 text-center space-y-3">
              <p className="text-body-sm text-on-surface-variant">
                Bạn chưa tạo bộ thẻ nào.
              </p>
              <button
                type="button"
                onClick={() => setShowCreateForm(true)}
                className="px-4 py-2 rounded-lg bg-primary-fixed text-primary font-semibold text-label-md hover:bg-primary hover:text-on-primary transition-colors cursor-pointer"
              >
                + Tạo bộ thẻ đầu tiên
              </button>
            </div>
          ) : (
            <div className="space-y-2">
              {decks.map((deck) => {
                const isSelected = deck.id === selectedDeckId;
                const isConfirmingDelete = confirmDeleteDeckId === deck.id;
                return (
                  <div
                    key={deck.id}
                    className={`rounded-xl border p-3 transition-all ${
                      isSelected
                        ? 'border-primary bg-primary-fixed/20 ring-1 ring-primary'
                        : 'border-surface-container-high bg-surface-container-low hover:border-outline-variant'
                    }`}
                  >
                    <div className="flex items-start justify-between gap-2">
                      <button
                        type="button"
                        onClick={() => {
                          setSelectedDeckId(deck.id);
                          setConfirmDeleteDeckId(null);
                          setVisibilityError('');
                        }}
                        className="flex-1 text-left min-w-0 cursor-pointer"
                      >
                        <div className="flex items-center gap-2">
                          <p className="text-body-md font-bold text-on-surface truncate">
                            {deck.name}
                          </p>
                          <span
                            className={`px-1.5 py-0.5 rounded text-[10px] font-bold shrink-0 ${
                              deck.isPublic
                                ? 'bg-primary-fixed text-primary border border-outline-variant'
                                : 'bg-surface-container text-outline'
                            }`}
                          >
                            {deck.isPublic ? 'Công khai' : 'Riêng tư'}
                          </span>
                        </div>
                        {deck.description && (
                          <p className="text-body-sm text-on-surface-variant line-clamp-2 mt-0.5">
                            {deck.description}
                          </p>
                        )}
                        <div className="flex flex-wrap items-center gap-2 mt-1.5 text-label-sm">
                          <span className="font-semibold text-primary">
                            {formatCardCountLabel(deck.cardCount)}
                          </span>
                          {(deck.dueCount || 0) + (deck.newCount || 0) > 0 && (
                            <span className="px-1.5 py-0.5 rounded bg-primary-fixed/70 text-primary text-[11px] font-bold">
                              Cần ôn {(deck.dueCount || 0) + (deck.newCount || 0)}
                            </span>
                          )}
                          {deck.cloneCount > 0 && (
                            <span className="text-outline">• {deck.cloneCount} sao lưu</span>
                          )}
                          {deck.sourceDeckName && (
                            <span className="text-[11px] text-secondary truncate">
                              • Bản sao từ: {deck.sourceDeckName}
                            </span>
                          )}
                        </div>
                      </button>

                      {!isConfirmingDelete ? (
                        <button
                          type="button"
                          onClick={() => setConfirmDeleteDeckId(deck.id)}
                          title="Xóa bộ thẻ"
                          aria-label={`Xóa bộ thẻ ${deck.name}`}
                          className="p-1.5 text-outline hover:text-error rounded-lg hover:bg-surface-container-lowest transition-colors cursor-pointer"
                        >
                          <Icon name="delete" className="text-lg" />
                        </button>
                      ) : (
                        <div className="flex items-center space-x-1 shrink-0">
                          <button
                            type="button"
                            disabled={deletingDeckId === deck.id}
                            onClick={() => handleDeleteDeck(deck.id)}
                            className="px-2 py-1 rounded bg-error text-on-error text-xs font-bold cursor-pointer disabled:opacity-60"
                          >
                            Xóa
                          </button>
                          <button
                            type="button"
                            onClick={() => setConfirmDeleteDeckId(null)}
                            className="px-2 py-1 rounded bg-surface-container text-on-surface text-xs font-medium cursor-pointer"
                          >
                            Hủy
                          </button>
                        </div>
                      )}
                    </div>
                  </div>
                );
              })}
            </div>
          )}
        </aside>

        {/* Right: Flashcards Inside Selected Deck */}
        <section className="lg:col-span-8 bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
          {!selectedDeck ? (
            <div className="py-12 text-center space-y-3">
              <div className="w-14 h-14 mx-auto rounded-full bg-surface-container text-outline flex items-center justify-center">
                <Icon name="layers" className="text-3xl" />
              </div>
              <h2 className="text-title-md font-bold text-on-surface">
                Chọn hoặc tạo bộ thẻ để xem từ vựng đã lưu
              </h2>
              <p className="text-body-sm text-on-surface-variant max-w-md mx-auto">
                Khi tra cứu một từ mới trên từ điển, bạn có thể bấm nút{' '}
                <strong>+ Thêm vào Flashcard</strong> để lưu nhanh vào bộ thẻ cá nhân.
              </p>
            </div>
          ) : (
            <>
              <div className="flex flex-col sm:flex-row sm:items-start justify-between gap-3 pb-3 border-b border-surface-container-high">
                <div className="space-y-1 min-w-0">
                  <div className="flex flex-wrap items-center gap-2">
                    <h2 className="text-headline-sm font-bold text-on-surface">
                      {selectedDeck.name}
                    </h2>
                    <span
                      className={`px-2 py-0.5 rounded text-xs font-bold ${
                        selectedDeck.isPublic
                          ? 'bg-primary-fixed text-primary border border-outline-variant'
                          : 'bg-surface-container text-outline'
                      }`}
                    >
                      {selectedDeck.isPublic ? 'Công khai' : 'Riêng tư'}
                    </span>
                  </div>
                  {selectedDeck.description && (
                    <p className="text-body-sm text-on-surface-variant">
                      {selectedDeck.description}
                    </p>
                  )}
                  {selectedDeck.sourceDeckName && (
                    <p className="text-label-sm text-secondary">
                      Sao lưu từ: <strong>{selectedDeck.sourceDeckName}</strong>
                      {selectedDeck.sourceAuthorName
                        ? ` (${selectedDeck.sourceAuthorName})`
                        : ''}
                    </p>
                  )}
                </div>

                <div className="flex flex-wrap items-center gap-2 shrink-0">
                  {(selectedDeck.cardCount || cards.length) > 0 && (
                    <>
                      <Link
                        to={`/decks/${selectedDeck.id}/study`}
                        className="px-3.5 py-1.5 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-label-sm font-bold flex items-center space-x-1.5 shadow-xs transition-colors"
                      >
                        <Icon name="school" className="text-base" />
                        <span>
                          Ôn tập SRS
                          {(selectedDeck.dueCount || 0) + (selectedDeck.newCount || 0) > 0
                            ? ` (${(selectedDeck.dueCount || 0) + (selectedDeck.newCount || 0)})`
                            : ''}
                        </span>
                      </Link>
                      <Link
                        to={`/decks/${selectedDeck.id}/study?mode=cram`}
                        className="px-3 py-1.5 rounded-lg border border-outline-variant bg-surface-container-low hover:border-primary text-label-sm font-semibold text-on-surface hover:text-primary flex items-center space-x-1 transition-colors"
                      >
                        <Icon name="style" className="text-base text-primary" />
                        <span>Học tự do</span>
                      </Link>
                    </>
                  )}

                  {selectedDeck.isPublic && (
                    <Link
                      to={`/community-decks/${selectedDeck.id}`}
                      className="px-3 py-1.5 rounded-lg border border-surface-container-high text-label-sm font-semibold text-primary hover:bg-surface-container-low flex items-center space-x-1 transition-colors"
                    >
                      <Icon name="open_in_new" className="text-base" />
                      <span>Xem công khai</span>
                    </Link>
                  )}

                  {!selectedDeck.sourceDeckId && (
                    <button
                      type="button"
                      disabled={
                        togglingVisibility ||
                        (!selectedDeck.isPublic && (selectedDeck.cardCount || 0) === 0)
                      }
                      onClick={() => handleToggleVisibility(selectedDeck)}
                      title={
                        !selectedDeck.isPublic && (selectedDeck.cardCount || 0) === 0
                          ? 'Thêm ít nhất 1 thẻ để công khai bộ thẻ'
                          : ''
                      }
                      className={`px-3 py-1.5 rounded-lg text-label-sm font-bold flex items-center space-x-1.5 transition-colors cursor-pointer disabled:opacity-50 disabled:cursor-not-allowed ${
                        selectedDeck.isPublic
                          ? 'border border-outline-variant text-on-surface hover:bg-surface-container-low'
                          : 'bg-primary hover:bg-primary-container text-on-primary shadow-xs'
                      }`}
                    >
                      <Icon
                        name={selectedDeck.isPublic ? 'lock' : 'public'}
                        className="text-base"
                      />
                      <span>
                        {togglingVisibility
                          ? 'Đang cập nhật...'
                          : selectedDeck.isPublic
                            ? 'Đặt riêng tư'
                            : 'Công khai bộ thẻ'}
                      </span>
                    </button>
                  )}

                  <span className="px-3 py-1 rounded-full bg-primary-fixed text-primary text-label-sm font-bold">
                    {formatCardCountLabel(cards.length)}
                  </span>
                </div>
              </div>

              {selectedDeck.sourceDeckId && (
                <p className="text-xs text-outline">
                  Bộ thẻ được sao lưu từ cộng đồng luôn giữ ở chế độ riêng tư cho bạn tự học.
                </p>
              )}

              {!selectedDeck.sourceDeckId &&
                !selectedDeck.isPublic &&
                (selectedDeck.cardCount || 0) === 0 && (
                  <p className="text-xs text-outline">
                    Thêm ít nhất 1 thẻ vào bộ thẻ này trước khi chuyển sang chế độ công khai.
                  </p>
                )}

              {visibilityError && (
                <div className="p-3 rounded-lg bg-error-container/50 text-error text-body-sm">
                  {visibilityError}
                </div>
              )}

              {cardsError && (
                <div className="p-3 rounded-lg bg-error-container/50 text-error text-body-sm">
                  {cardsError}
                </div>
              )}

              {loadingCards ? (
                <div className="space-y-3 animate-pulse">
                  <div className="h-20 bg-surface-container rounded-xl" />
                  <div className="h-20 bg-surface-container rounded-xl" />
                </div>
              ) : cards.length === 0 ? (
                <div className="py-10 text-center space-y-3">
                  <p className="text-body-md text-on-surface-variant">
                    Bộ thẻ <strong>{selectedDeck.name}</strong> chưa có thẻ nào.
                  </p>
                  <div className="flex flex-wrap items-center justify-center gap-2">
                    <Link
                      to="/"
                      className="inline-flex items-center space-x-1.5 px-4 py-2 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold transition-colors"
                    >
                      <Icon name="search" className="text-lg" />
                      <span>Tra từ vựng ngay</span>
                    </Link>
                    <Link
                      to="/kanji"
                      className="inline-flex items-center space-x-1.5 px-4 py-2 rounded-xl border border-outline-variant bg-surface-container-low hover:border-primary text-primary text-body-sm font-bold transition-colors"
                    >
                      <Icon name="draw" className="text-lg" />
                      <span>Tra Hán tự ngay</span>
                    </Link>
                  </div>
                </div>
              ) : (
                <div className="space-y-3">
                  <div className="flex flex-wrap items-center justify-between gap-2">
                    <div className="inline-flex items-center gap-1 p-1 rounded-lg bg-surface-container-low border border-surface-container-high">
                      {[
                        { id: 'all', label: `Tất cả (${cardCounts.total})` },
                        { id: 'word', label: `Từ vựng (${cardCounts.wordCount})` },
                        { id: 'kanji', label: `Hán tự (${cardCounts.kanjiCount})` },
                      ].map((tab) => (
                        <button
                          key={tab.id}
                          type="button"
                          onClick={() => setCardTypeFilter(tab.id)}
                          className={`px-3 py-1 rounded-md text-label-sm font-semibold transition-colors cursor-pointer ${
                            cardTypeFilter === tab.id
                              ? 'bg-surface-container-lowest text-primary shadow-xs'
                              : 'text-on-surface-variant hover:text-on-surface'
                          }`}
                        >
                          {tab.label}
                        </button>
                      ))}
                    </div>
                  </div>

                  {visibleCards.length === 0 ? (
                    <div className="py-8 text-center text-body-sm text-on-surface-variant border border-dashed border-surface-container-high rounded-xl">
                      Không có thẻ nào khớp bộ lọc hiện tại.
                    </div>
                  ) : (
                    visibleCards.map((card) => {
                      const kanjiMode = isKanjiCard(card);
                      const displayTerm = card.kanji || card.hiragana;
                      const isRemoving = removingCardId === card.id;

                      if (kanjiMode) {
                        return (
                          <article
                            key={card.id}
                            className="p-space-md rounded-xl border border-surface-container-high bg-surface-container-low hover:border-outline-variant transition-colors flex flex-col sm:flex-row sm:items-center justify-between gap-3"
                          >
                            <div className="flex items-start gap-3.5 min-w-0">
                              <div className="w-14 h-14 rounded-xl bg-surface-container-lowest border border-outline-variant kanji-grid-bg flex items-center justify-center shrink-0">
                                <span className="font-kanji-headline text-3xl font-bold text-primary">
                                  {displayTerm}
                                </span>
                              </div>
                              <div className="space-y-1 min-w-0">
                                <div className="flex flex-wrap items-center gap-2">
                                  <span className="px-2 py-0.5 rounded bg-secondary-fixed text-on-secondary-fixed-variant text-[11px] font-bold">
                                    Hán tự
                                  </span>
                                  {card.hanViet && (
                                    <span className="text-title-sm font-bold text-on-surface">
                                      {card.hanViet}
                                    </span>
                                  )}
                                  {card.jlptLevel && card.jlptLevel !== 'N/A' && (
                                    <span className="px-2 py-0.5 rounded bg-surface-container-highest text-on-surface text-xs font-bold">
                                      {card.jlptLevel}
                                    </span>
                                  )}
                                  {card.strokeCount > 0 && (
                                    <span className="text-label-sm text-outline font-medium">
                                      {card.strokeCount} nét
                                    </span>
                                  )}
                                  {card.radicals && (
                                    <span className="text-label-sm text-outline">
                                      • Bộ {card.radicals}
                                    </span>
                                  )}
                                </div>
                                {(card.onReadings || card.kunReadings) && (
                                  <p className="text-body-sm text-on-surface-variant">
                                    On: {card.onReadings || '-'} • Kun: {card.kunReadings || '-'}
                                  </p>
                                )}
                                <p className="text-body-md text-on-surface font-medium">
                                  {card.primaryMeaning || 'Chưa có giải nghĩa'}
                                </p>
                                <p className="text-label-sm text-outline">
                                  Trạng thái:{' '}
                                  {card.repetitions > 0
                                    ? `Đã ôn ${card.repetitions} lần • Chu kỳ ${card.intervalDays} ngày`
                                    : 'Thẻ mới'}
                                </p>
                              </div>
                            </div>

                            <div className="flex items-center space-x-2 shrink-0">
                              <button
                                type="button"
                                onClick={() => speakJapanese(displayTerm)}
                                title="Nghe phát âm"
                                className="p-2 rounded-lg border border-surface-container-high bg-surface-container-lowest text-secondary hover:text-primary transition-colors cursor-pointer"
                              >
                                <Icon name="volume_up" className="text-lg" />
                              </button>
                              <Link
                                to={`/kanji?char=${encodeURIComponent(displayTerm)}`}
                                className="px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest text-label-sm font-semibold text-on-surface hover:text-primary transition-colors"
                              >
                                Luyện viết
                              </Link>
                              <button
                                type="button"
                                disabled={isRemoving}
                                onClick={() => handleRemoveCard(card)}
                                className="px-3 py-1.5 rounded-lg border border-error/30 text-error hover:bg-error-container/40 text-label-sm font-semibold transition-colors disabled:opacity-60 cursor-pointer"
                              >
                                {isRemoving ? 'Đang gỡ...' : 'Gỡ'}
                              </button>
                            </div>
                          </article>
                        );
                      }

                      return (
                        <article
                          key={card.id}
                          className="p-space-md rounded-xl border border-surface-container-high bg-surface-container-low hover:border-outline-variant transition-colors flex flex-col sm:flex-row sm:items-center justify-between gap-3"
                        >
                          <div className="space-y-1 min-w-0">
                            <div className="flex flex-wrap items-baseline gap-2">
                              <span className="px-2 py-0.5 rounded bg-primary-fixed text-primary text-[11px] font-bold">
                                Từ vựng
                              </span>
                              <span className="font-kanji-headline text-2xl font-bold text-on-surface">
                                {displayTerm}
                              </span>
                              {card.hiragana && card.hiragana !== displayTerm && (
                                <span className="text-body-md text-primary font-medium">
                                  【{card.hiragana}】
                                </span>
                              )}
                              {card.romaji && (
                                <span className="text-body-sm text-outline">
                                  ({card.romaji})
                                </span>
                              )}
                              {card.jlptLevel && card.jlptLevel !== 'N/A' && (
                                <span className="px-2 py-0.5 rounded bg-surface-container-highest text-on-surface text-xs font-bold">
                                  {card.jlptLevel}
                                </span>
                              )}
                            </div>
                            <p className="text-body-md text-on-surface-variant font-medium">
                              {card.primaryMeaning || 'Chưa có giải nghĩa'}
                            </p>
                            <p className="text-label-sm text-outline">
                              Trạng thái:{' '}
                              {card.repetitions > 0
                                ? `Đã ôn ${card.repetitions} lần • Chu kỳ ${card.intervalDays} ngày`
                                : 'Thẻ mới'}
                            </p>
                          </div>

                          <div className="flex items-center space-x-2 shrink-0">
                            <button
                              type="button"
                              onClick={() => speakJapanese(displayTerm)}
                              title="Nghe phát âm"
                              className="p-2 rounded-lg border border-surface-container-high bg-surface-container-lowest text-secondary hover:text-primary transition-colors cursor-pointer"
                            >
                              <Icon name="volume_up" className="text-lg" />
                            </button>
                            <Link
                              to={`/search?q=${encodeURIComponent(displayTerm)}`}
                              className="px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest text-label-sm font-semibold text-on-surface hover:text-primary transition-colors"
                            >
                              Chi tiết
                            </Link>
                            <button
                              type="button"
                              disabled={isRemoving}
                              onClick={() => handleRemoveCard(card)}
                              className="px-3 py-1.5 rounded-lg border border-error/30 text-error hover:bg-error-container/40 text-label-sm font-semibold transition-colors disabled:opacity-60 cursor-pointer"
                            >
                              {isRemoving ? 'Đang gỡ...' : 'Gỡ'}
                            </button>
                          </div>
                        </article>
                      );
                    })
                  )}
                </div>
              )}
            </>
          )}
        </section>
      </div>
    </div>
  );
}

