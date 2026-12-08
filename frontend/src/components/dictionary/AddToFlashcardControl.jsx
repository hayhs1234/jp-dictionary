import { useCallback, useEffect, useRef, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import AuthModal from '../auth/AuthModal.jsx';
import { useAuth } from '../../contexts/AuthContext.jsx';
import { extractApiError } from '../../services/authService.js';
import flashcardService from '../../services/flashcardService.js';

export default function AddToFlashcardControl({
  word = null,
  kanji = null,
  itemType = 'WORD',
  compact = false,
  align = 'right',
}) {
  const { isAuthenticated, isLoading: authLoading } = useAuth();
  const containerRef = useRef(null);

  const [menuOpen, setMenuOpen] = useState(false);
  const [authModalOpen, setAuthModalOpen] = useState(false);
  const [decks, setDecks] = useState([]);
  const [loadingDecks, setLoadingDecks] = useState(false);
  const [loadError, setLoadError] = useState('');
  const [pendingDeckId, setPendingDeckId] = useState(null);
  const [statusMessage, setStatusMessage] = useState('');
  const [actionError, setActionError] = useState('');
  const [lastSavedDeckName, setLastSavedDeckName] = useState('');

  const [creatingMode, setCreatingMode] = useState(false);
  const [newDeckName, setNewDeckName] = useState('');
  const [newDeckDescription, setNewDeckDescription] = useState('');
  const [creatingDeck, setCreatingDeck] = useState(false);
  const [createError, setCreateError] = useState('');

  const isKanji = itemType === 'KANJI' || (!word && Boolean(kanji));
  const targetId = isKanji ? (kanji?.id ?? kanji?.itemId ?? null) : (word?.id ?? null);
  const targetLabel = isKanji
    ? (kanji?.character || kanji?.hanViet || '')
    : (word?.kanji || word?.hiragana || '');
  const containsField = isKanji ? 'containsKanji' : 'containsWord';
  const itemNoun = isKanji ? 'chữ Hán' : 'từ vựng';

  useEffect(() => {
    setMenuOpen(false);
    setCreatingMode(false);
    setNewDeckName('');
    setNewDeckDescription('');
    setCreateError('');
    setActionError('');
    setStatusMessage('');
    setLastSavedDeckName('');
    setDecks([]);
  }, [isKanji, targetId]);

  useEffect(() => {
    if (!isAuthenticated) {
      setMenuOpen(false);
      setDecks([]);
      setLastSavedDeckName('');
      setStatusMessage('');
    }
  }, [isAuthenticated]);

  useEffect(() => {
    if (!menuOpen) {
      return undefined;
    }

    function handleClickOutside(event) {
      if (containerRef.current && !containerRef.current.contains(event.target)) {
        setMenuOpen(false);
      }
    }

    function handleEscape(event) {
      if (event.key === 'Escape') {
        setMenuOpen(false);
      }
    }

    document.addEventListener('mousedown', handleClickOutside);
    document.addEventListener('keydown', handleEscape);
    return () => {
      document.removeEventListener('mousedown', handleClickOutside);
      document.removeEventListener('keydown', handleEscape);
    };
  }, [menuOpen]);

  const handleUnauthorizedError = useCallback((err) => {
    if (err?.response?.status === 401) {
      setMenuOpen(false);
      setAuthModalOpen(true);
      return true;
    }
    return false;
  }, []);

  const loadDecks = useCallback(async () => {
    if (!targetId) {
      setLoadError(`Không xác định được mã ${itemNoun} để lưu.`);
      return;
    }
    setLoadingDecks(true);
    setLoadError('');
    try {
      const list = isKanji
        ? await flashcardService.getMyDecks({ kanjiEntryId: targetId })
        : await flashcardService.getMyDecks(targetId);
      setDecks(Array.isArray(list) ? list : []);
    } catch (err) {
      if (!handleUnauthorizedError(err)) {
        setLoadError(extractApiError(err, 'Không thể tải danh sách bộ thẻ của bạn.'));
      }
    } finally {
      setLoadingDecks(false);
    }
  }, [targetId, isKanji, itemNoun, handleUnauthorizedError]);

  const handleTriggerClick = () => {
    if (authLoading || !targetId) {
      return;
    }
    if (!isAuthenticated) {
      setAuthModalOpen(true);
      return;
    }
    const nextOpen = !menuOpen;
    setMenuOpen(nextOpen);
    setActionError('');
    if (nextOpen) {
      loadDecks();
    }
  };

  const handleSelectDeck = async (deck) => {
    if (!targetId || pendingDeckId !== null) {
      return;
    }
    if (deck[containsField]) {
      setActionError('');
      setStatusMessage(
        `${isKanji ? 'Chữ Hán' : 'Từ'} này đã có trong bộ thẻ "${deck.name}".`
      );
      setLastSavedDeckName(deck.name);
      return;
    }

    setPendingDeckId(deck.id);
    setActionError('');
    setStatusMessage('');
    try {
      if (isKanji) {
        await flashcardService.addKanjiToDeck(deck.id, targetId);
      } else {
        await flashcardService.addWordToDeck(deck.id, targetId);
      }
      setDecks((prev) =>
        prev.map((item) =>
          item.id === deck.id
            ? { ...item, [containsField]: true, cardCount: (item.cardCount || 0) + 1 }
            : item
        )
      );
      setLastSavedDeckName(deck.name);
      setStatusMessage('');
      setMenuOpen(false);
    } catch (err) {
      if (!handleUnauthorizedError(err)) {
        setActionError(extractApiError(err, `Không thể lưu ${itemNoun} vào bộ thẻ.`));
      }
    } finally {
      setPendingDeckId(null);
    }
  };

  const handleRemoveFromDeck = async (event, deck) => {
    event.stopPropagation();
    if (!targetId || pendingDeckId !== null) {
      return;
    }

    setPendingDeckId(deck.id);
    setActionError('');
    setStatusMessage('');
    try {
      if (isKanji) {
        await flashcardService.removeKanjiFromDeck(deck.id, targetId);
      } else {
        await flashcardService.removeWordFromDeck(deck.id, targetId);
      }
      setDecks((prev) =>
        prev.map((item) =>
          item.id === deck.id
            ? {
                ...item,
                [containsField]: false,
                cardCount: Math.max(0, (item.cardCount || 1) - 1),
              }
            : item
        )
      );
      if (lastSavedDeckName === deck.name) {
        setLastSavedDeckName('');
      }
      setStatusMessage(`Đã gỡ khỏi bộ thẻ "${deck.name}".`);
    } catch (err) {
      if (!handleUnauthorizedError(err)) {
        setActionError(extractApiError(err, `Không thể gỡ ${itemNoun} khỏi bộ thẻ.`));
      }
    } finally {
      setPendingDeckId(null);
    }
  };

  const handleCreateDeckAndSave = async (event) => {
    event.preventDefault();
    const cleanName = newDeckName.trim();
    if (!cleanName) {
      setCreateError('Vui lòng nhập tên bộ thẻ.');
      return;
    }
    if (!targetId) {
      setCreateError(`Không xác định được ${itemNoun} hiện tại.`);
      return;
    }

    setCreatingDeck(true);
    setCreateError('');
    setActionError('');
    try {
      const createdDeck = await flashcardService.createDeck({
        name: cleanName,
        description: newDeckDescription.trim(),
      });
      setDecks((prev) => [{ ...createdDeck, [containsField]: false, cardCount: 0 }, ...prev]);
      setCreatingMode(false);
      setNewDeckName('');
      setNewDeckDescription('');

      try {
        if (isKanji) {
          await flashcardService.addKanjiToDeck(createdDeck.id, targetId);
        } else {
          await flashcardService.addWordToDeck(createdDeck.id, targetId);
        }
        setDecks((prev) =>
          prev.map((item) =>
            item.id === createdDeck.id
              ? { ...item, [containsField]: true, cardCount: 1 }
              : item
          )
        );
        setLastSavedDeckName(createdDeck.name);
        setStatusMessage('');
        setMenuOpen(false);
      } catch (addErr) {
        if (!handleUnauthorizedError(addErr)) {
          setActionError(
            extractApiError(
              addErr,
              `Đã tạo bộ thẻ "${createdDeck.name}" nhưng chưa lưu được ${itemNoun}.`
            )
          );
        }
      }
    } catch (err) {
      if (!handleUnauthorizedError(err)) {
        setCreateError(extractApiError(err, 'Không thể tạo bộ thẻ mới.'));
      }
    } finally {
      setCreatingDeck(false);
    }
  };

  const isDisabled = authLoading || !targetId;
  const alignmentClass = align === 'left' ? 'left-0' : 'left-0 md:left-auto md:right-0';
  const containerAlignClass = align === 'left' ? 'items-start' : 'items-start md:items-end';

  return (
    <div className={`flex flex-col ${containerAlignClass} space-y-1.5`} ref={containerRef}>
      <div className="relative inline-flex rounded-lg shadow-sm">
        <button
          type="button"
          onClick={handleTriggerClick}
          disabled={isDisabled}
          title={
            !targetId && isKanji
              ? 'Chữ Hán này chưa có dữ liệu chi tiết trong kho để lưu Flashcard'
              : undefined
          }
          className={`bg-primary hover:bg-primary-container text-on-primary rounded-l-lg font-semibold flex items-center whitespace-nowrap transition-colors cursor-pointer disabled:opacity-50 disabled:cursor-not-allowed ${
            compact
              ? 'px-2 py-1 text-xs space-x-1'
              : 'px-space-md py-2 text-label-md font-label-md space-x-1.5'
          }`}
        >
          <Icon name="bookmark_add" className={compact ? 'text-base' : 'text-lg'} />
          <span>{compact ? '+ Flashcard' : '+ Thêm vào Flashcard'}</span>
        </button>

        <button
          type="button"
          onClick={handleTriggerClick}
          disabled={isDisabled}
          aria-expanded={menuOpen}
          aria-haspopup="menu"
          title="Chọn bộ thẻ"
          className={`bg-tertiary-container hover:bg-primary text-on-primary rounded-r-lg border-l border-primary-fixed/20 flex items-center transition-colors cursor-pointer disabled:opacity-50 disabled:cursor-not-allowed ${
            compact ? 'px-1.5 py-1.5' : 'px-2 py-2'
          }`}
        >
          <Icon name="arrow_drop_down" className={compact ? 'text-base' : 'text-lg'} />
        </button>

        {menuOpen && (
          <div
            className={`absolute ${alignmentClass} top-full mt-1.5 w-72 bg-surface-container-lowest border border-surface-container-high rounded-xl shadow-xl py-1.5 z-30`}
          >
            <div className="px-3 py-2 border-b border-surface-container-high flex items-center justify-between">
              <span className="text-xs text-outline font-bold uppercase tracking-wider">
                Chọn bộ thẻ lưu trữ
              </span>
              <Link
                to="/decks"
                onClick={() => setMenuOpen(false)}
                className="text-xs font-semibold text-primary hover:underline"
              >
                Quản lý bộ thẻ
              </Link>
            </div>

            {actionError && (
              <div className="mx-2.5 mt-2 px-2.5 py-1.5 rounded-lg bg-error-container/50 text-error text-xs font-medium">
                {actionError}
              </div>
            )}

            {loadingDecks ? (
              <div className="px-3 py-4 text-center text-body-sm text-on-surface-variant">
                Đang tải danh sách bộ thẻ...
              </div>
            ) : loadError ? (
              <div className="px-3 py-3 space-y-2 text-center">
                <p className="text-xs text-error">{loadError}</p>
                <button
                  type="button"
                  onClick={loadDecks}
                  className="text-xs font-semibold text-primary hover:underline cursor-pointer"
                >
                  Thử lại
                </button>
              </div>
            ) : (
              <div className="max-h-56 overflow-y-auto py-1">
                {decks.length === 0 ? (
                  <p className="px-3 py-3 text-body-sm text-on-surface-variant text-center">
                    Bạn chưa có bộ thẻ nào. Hãy tạo bộ thẻ đầu tiên bên dưới!
                  </p>
                ) : (
                  decks.map((deck) => {
                    const isBusy = pendingDeckId === deck.id;
                    const isSaved = Boolean(deck[containsField]);
                    return (
                      <div
                        key={deck.id}
                        className="flex items-center justify-between px-2 py-0.5 hover:bg-surface-container-low transition-colors"
                      >
                        <button
                          type="button"
                          disabled={isBusy}
                          onClick={() => handleSelectDeck(deck)}
                          className="flex-1 text-left px-2 py-1.5 rounded-lg flex items-center justify-between gap-2 min-w-0 cursor-pointer disabled:opacity-60"
                        >
                          <div className="min-w-0">
                            <p className="text-label-sm font-semibold text-on-surface truncate">
                              {deck.name}
                            </p>
                            <p className="text-[11px] text-outline">
                              {deck.cardCount || 0} thẻ
                            </p>
                          </div>
                          {isBusy ? (
                            <span className="text-[11px] text-primary font-semibold shrink-0">
                              Đang xử lý...
                            </span>
                          ) : isSaved ? (
                            <span className="text-[11px] font-bold text-primary bg-primary-fixed/60 px-1.5 py-0.5 rounded shrink-0">
                              ✓ Đã lưu
                            </span>
                          ) : (
                            <span className="text-[11px] text-outline shrink-0">+ Lưu</span>
                          )}
                        </button>

                        {isSaved && !isBusy && (
                          <button
                            type="button"
                            onClick={(e) => handleRemoveFromDeck(e, deck)}
                            title={`Gỡ khỏi ${deck.name}`}
                            aria-label={`Gỡ khỏi ${deck.name}`}
                            className="p-1 text-outline hover:text-error rounded transition-colors shrink-0 cursor-pointer"
                          >
                            <Icon name="close" className="text-sm" />
                          </button>
                        )}
                      </div>
                    );
                  })
                )}
              </div>
            )}

            <div className="border-t border-surface-container-high mt-1 pt-1.5 px-2.5 pb-1">
              {!creatingMode ? (
                <button
                  type="button"
                  onClick={() => {
                    setCreatingMode(true);
                    setCreateError('');
                  }}
                  className="w-full px-2.5 py-1.5 rounded-lg text-label-sm font-semibold text-primary hover:bg-primary-fixed/30 flex items-center space-x-1.5 transition-colors cursor-pointer"
                >
                  <Icon name="add_circle" className="text-base" />
                  <span>Tạo bộ thẻ mới</span>
                </button>
              ) : (
                <form onSubmit={handleCreateDeckAndSave} className="space-y-2 py-1">
                  <input
                    type="text"
                    value={newDeckName}
                    onChange={(e) => setNewDeckName(e.target.value)}
                    maxLength={150}
                    placeholder={
                      isKanji
                        ? 'Tên bộ thẻ (vd: Kanji N4)'
                        : 'Tên bộ thẻ (vd: Từ vựng N3)'
                    }
                    className="w-full px-2.5 py-1.5 bg-surface-container-low border border-outline-variant focus:border-primary rounded-lg text-body-sm text-on-surface"
                  />
                  <input
                    type="text"
                    value={newDeckDescription}
                    onChange={(e) => setNewDeckDescription(e.target.value)}
                    maxLength={2000}
                    placeholder="Mô tả ngắn (không bắt buộc)"
                    className="w-full px-2.5 py-1.5 bg-surface-container-low border border-outline-variant focus:border-primary rounded-lg text-body-sm text-on-surface"
                  />
                  {createError && <p className="text-xs text-error">{createError}</p>}
                  <div className="flex items-center justify-end gap-1.5">
                    <button
                      type="button"
                      onClick={() => {
                        setCreatingMode(false);
                        setCreateError('');
                      }}
                      className="px-2.5 py-1 rounded-lg text-xs font-medium text-on-surface-variant hover:bg-surface-container-low cursor-pointer"
                    >
                      Hủy
                    </button>
                    <button
                      type="submit"
                      disabled={creatingDeck}
                      className="px-3 py-1 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-xs font-bold disabled:opacity-60 cursor-pointer"
                    >
                      {creatingDeck
                        ? 'Đang tạo...'
                        : isKanji
                          ? 'Tạo & Lưu Hán tự'
                          : 'Tạo & Lưu từ'}
                    </button>
                  </div>
                </form>
              )}
            </div>
          </div>
        )}
      </div>

      {lastSavedDeckName && (
        <span className="text-label-sm font-label-sm text-outline">
          Đã lưu vào:{' '}
          <Link to="/decks" className="text-primary font-semibold hover:underline">
            {lastSavedDeckName}
          </Link>
        </span>
      )}

      {!lastSavedDeckName && statusMessage && (
        <span className="text-label-sm font-label-sm text-on-surface-variant">
          {statusMessage}
        </span>
      )}

      <AuthModal
        isOpen={authModalOpen}
        onClose={() => setAuthModalOpen(false)}
        wordLabel={isKanji ? '' : targetLabel}
        subtitle={
          isKanji ? 'Lưu Hán tự vào bộ thẻ cá nhân' : 'Lưu từ vựng vào bộ thẻ cá nhân'
        }
        message={
          isKanji && targetLabel
            ? `Bạn cần đăng nhập tài khoản để thêm chữ Hán "${targetLabel}" vào bộ thẻ Flashcard cá nhân.`
            : ''
        }
      />
    </div>
  );
}
