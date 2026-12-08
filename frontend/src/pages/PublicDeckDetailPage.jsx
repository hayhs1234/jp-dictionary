import { useCallback, useEffect, useState } from 'react';
import { Link, useParams } from 'react-router-dom';
import AuthModal from '../components/auth/AuthModal.jsx';
import Icon from '../components/common/Icon.jsx';
import { useAuth } from '../contexts/AuthContext.jsx';
import { extractApiError } from '../services/authService.js';
import flashcardService from '../services/flashcardService.js';
import { formatCardCountLabel, isKanjiCard } from '../utils/flashcardCardHelpers.js';
import { speakJapanese } from '../utils/speech.js';

export default function PublicDeckDetailPage() {
  const { deckId } = useParams();
  const { isAuthenticated, isLoading: authLoading } = useAuth();

  const [detail, setDetail] = useState(null);
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState('');

  const [cloning, setCloning] = useState(false);
  const [cloneError, setCloneError] = useState('');
  const [clonedDeckResult, setClonedDeckResult] = useState(null);
  const [authModalOpen, setAuthModalOpen] = useState(false);

  const loadDetail = useCallback(async () => {
    setLoading(true);
    setErrorMsg('');
    try {
      const data = await flashcardService.getPublicDeckDetail(deckId);
      setDetail(data);
    } catch (err) {
      setErrorMsg(
        extractApiError(
          err,
          'Bộ thẻ này không tồn tại hoặc đã được chuyển về chế độ riêng tư.'
        )
      );
    } finally {
      setLoading(false);
    }
  }, [deckId]);

  useEffect(() => {
    if (!authLoading) {
      loadDetail();
    }
  }, [loadDetail, authLoading, isAuthenticated]);

  const handleClone = async () => {
    if (authLoading || cloning || !detail?.deck) {
      return;
    }
    if (!isAuthenticated) {
      setAuthModalOpen(true);
      return;
    }

    setCloning(true);
    setCloneError('');
    try {
      const cloned = await flashcardService.clonePublicDeck(detail.deck.id);
      setClonedDeckResult(cloned);
      setDetail((prev) =>
        prev
          ? {
              ...prev,
              deck: {
                ...prev.deck,
                alreadyCloned: true,
                clonedDeckId: cloned.id,
                cloneCount: (prev.deck.cloneCount || 0) + 1,
              },
            }
          : prev
      );
    } catch (err) {
      if (err?.response?.status === 401) {
        setAuthModalOpen(true);
      } else {
        setCloneError(extractApiError(err, 'Không thể sao lưu bộ thẻ này.'));
      }
    } finally {
      setCloning(false);
    }
  };

  if (loading) {
    return (
      <div className="space-y-space-md animate-pulse">
        <div className="h-36 bg-surface-container-lowest border border-surface-container-high rounded-xl" />
        <div className="h-64 bg-surface-container-lowest border border-surface-container-high rounded-xl" />
      </div>
    );
  }

  if (errorMsg || !detail?.deck) {
    return (
      <section className="max-w-xl mx-auto bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl text-center space-y-space-md">
        <div className="w-14 h-14 mx-auto rounded-full bg-error-container text-error flex items-center justify-center">
          <Icon name="lock" className="text-3xl" />
        </div>
        <div className="space-y-1">
          <h1 className="text-headline-sm font-bold text-on-surface">
            Không thể hiển thị bộ thẻ
          </h1>
          <p className="text-body-md text-on-surface-variant">{errorMsg}</p>
        </div>
        <Link
          to="/community-decks"
          className="inline-flex items-center space-x-1.5 px-4 py-2 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold transition-colors"
        >
          <Icon name="arrow_back" className="text-base" />
          <span>Quay lại kho bộ thẻ công khai</span>
        </Link>
      </section>
    );
  }

  const { deck, flashcards = [] } = detail;
  const effectiveClonedId = clonedDeckResult?.id || deck.clonedDeckId;

  return (
    <div className="space-y-space-lg">
      <div>
        <Link
          to="/community-decks"
          className="inline-flex items-center space-x-1.5 text-body-sm font-semibold text-secondary hover:text-primary transition-colors"
        >
          <Icon name="arrow_back" className="text-base" />
          <span>Quay lại kho bộ thẻ công khai</span>
        </Link>
      </div>

      {/* Deck Summary */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm flex flex-col md:flex-row md:items-center justify-between gap-space-md">
        <div className="space-y-2">
          <div className="flex flex-wrap items-center gap-2">
            <span className="px-2.5 py-0.5 rounded bg-primary-fixed text-primary text-xs font-bold border border-outline-variant">
              Công khai
            </span>
            <span className="text-label-sm text-outline">
              Tác giả: <strong className="text-on-surface">{deck.authorDisplayName || deck.authorUsername}</strong> (@{deck.authorUsername})
            </span>
          </div>

          <h1 className="text-headline-md font-headline-md font-bold text-on-surface">
            {deck.name}
          </h1>

          {deck.description && (
            <p className="text-body-md text-on-surface-variant max-w-2xl">
              {deck.description}
            </p>
          )}

          <div className="flex flex-wrap items-center gap-4 text-label-sm text-outline pt-1">
            <span className="font-bold text-primary">
              {formatCardCountLabel(deck.cardCount || flashcards.length)}
            </span>
            <span>•</span>
            <span>{deck.cloneCount || 0} lượt sao lưu</span>
          </div>
        </div>

        <div className="flex flex-wrap items-center gap-2 shrink-0">
          {deck.isOwner ? (
            <Link
              to={`/decks?deckId=${deck.id}`}
              className="px-5 py-2.5 rounded-xl bg-surface-container hover:bg-surface-container-high text-on-surface text-body-sm font-bold flex items-center space-x-1.5 transition-colors"
            >
              <Icon name="edit" className="text-lg" />
              <span>Quản lý bộ thẻ của bạn</span>
            </Link>
          ) : deck.alreadyCloned && effectiveClonedId ? (
            <Link
              to={`/decks?deckId=${effectiveClonedId}`}
              className="px-5 py-2.5 rounded-xl bg-primary-fixed hover:bg-primary hover:text-on-primary text-primary text-body-sm font-bold flex items-center space-x-1.5 transition-colors"
            >
              <Icon name="check_circle" className="text-lg" />
              <span>Đã sao lưu • Mở trong Bộ thẻ của tôi</span>
            </Link>
          ) : (
            <button
              type="button"
              disabled={cloning}
              onClick={handleClone}
              className="px-5 py-2.5 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold flex items-center space-x-1.5 shadow-sm transition-colors disabled:opacity-60 cursor-pointer"
            >
              <Icon name="bookmark_added" className="text-lg" />
              <span>{cloning ? 'Đang sao lưu...' : 'Sao lưu về bộ thẻ của tôi'}</span>
            </button>
          )}
        </div>
      </section>

      {clonedDeckResult && (
        <div className="p-space-md rounded-xl bg-primary-fixed/40 border border-primary/30 text-on-surface flex flex-col sm:flex-row sm:items-center justify-between gap-2">
          <span className="text-body-sm font-medium">
            Đã sao lưu thành công bộ thẻ <strong>{clonedDeckResult.name}</strong> về bộ sưu tập cá nhân!
          </span>
          <Link
            to={`/decks?deckId=${clonedDeckResult.id}`}
            className="px-3.5 py-1.5 rounded-lg bg-primary text-on-primary text-label-sm font-bold self-start sm:self-auto"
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

      {/* Flashcards Preview */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
        <h2 className="text-title-md font-bold text-on-surface">
          Danh sách thẻ trong bộ thẻ ({flashcards.length})
        </h2>

        <div className="space-y-3">
          {flashcards.map((card) => {
            const kanjiMode = isKanjiCard(card);
            const displayTerm = card.kanji || card.hiragana;

            if (kanjiMode) {
              return (
                <article
                  key={card.id}
                  className="p-space-md rounded-xl border border-surface-container-high bg-surface-container-low flex flex-col sm:flex-row sm:items-center justify-between gap-3"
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
                          <span className="text-label-sm text-outline">• Bộ {card.radicals}</span>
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
                      Xem Hán tự
                    </Link>
                  </div>
                </article>
              );
            }

            return (
              <article
                key={card.id}
                className="p-space-md rounded-xl border border-surface-container-high bg-surface-container-low flex flex-col sm:flex-row sm:items-center justify-between gap-3"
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
                      <span className="text-body-sm text-outline">({card.romaji})</span>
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
                    Tra từ này
                  </Link>
                </div>
              </article>
            );
          })}
        </div>
      </section>

      <AuthModal
        isOpen={authModalOpen}
        onClose={() => setAuthModalOpen(false)}
        subtitle="Sao lưu bộ thẻ từ cộng đồng"
        message={`Bạn cần đăng nhập tài khoản để sao lưu bộ thẻ "${deck.name}" về bộ sưu tập cá nhân của mình.`}
      />
    </div>
  );
}

