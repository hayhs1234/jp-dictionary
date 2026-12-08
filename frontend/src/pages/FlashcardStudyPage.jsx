import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Link, useParams, useSearchParams } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import FlashcardFlipCard from '../components/flashcard/FlashcardFlipCard.jsx';
import { extractApiError } from '../services/authService.js';
import flashcardService from '../services/flashcardService.js';
import {
  buildCramSessionCards,
  formatDurationMs,
  requeueCardInSession,
  shuffleCards,
  summarizeStudyHistory,
} from '../utils/flashcardStudyHelpers.js';
import { speakJapanese } from '../utils/speech.js';

const SRS_RATING_OPTIONS = [
  {
    rating: 'AGAIN',
    keyHint: '1',
    label: 'Quên',
    className:
      'border-error/40 bg-error-container/30 text-error hover:bg-error-container/60',
  },
  {
    rating: 'HARD',
    keyHint: '2',
    label: 'Khó',
    className:
      'border-outline-variant bg-surface-container text-on-surface hover:border-primary',
  },
  {
    rating: 'GOOD',
    keyHint: '3',
    label: 'Nhớ',
    className:
      'border-primary/40 bg-primary-fixed/50 text-primary hover:bg-primary-fixed',
  },
  {
    rating: 'EASY',
    keyHint: '4',
    label: 'Dễ',
    className:
      'border-secondary/40 bg-secondary-fixed/60 text-on-secondary-fixed-variant hover:bg-secondary-fixed',
  },
];

export default function FlashcardStudyPage() {
  const { deckId } = useParams();
  const [searchParams, setSearchParams] = useSearchParams();
  const initialMode = searchParams.get('mode') === 'cram' ? 'cram' : 'srs';

  const [mode, setMode] = useState(initialMode);
  const [includeNew, setIncludeNew] = useState(true);
  const [direction, setDirection] = useState('jp-to-vi');

  const [deckMeta, setDeckMeta] = useState({
    deckName: 'Bộ thẻ Flashcard',
    totalCards: 0,
    dueCount: 0,
    newCount: 0,
    reviewedTodayCount: 0,
  });
  const [queue, setQueue] = useState([]);
  const [completedUniqueCount, setCompletedUniqueCount] = useState(0);
  const [initialQueueSize, setInitialQueueSize] = useState(0);
  const [history, setHistory] = useState([]);
  const [flipped, setFlipped] = useState(false);

  const [loading, setLoading] = useState(true);
  const [error, setError] = useState('');
  const [submitting, setSubmitting] = useState(false);
  const [sessionFinishedAt, setSessionFinishedAt] = useState(null);

  const cardShownAtRef = useRef(Date.now());
  const sessionStartedAtRef = useRef(Date.now());

  const currentItem = queue[0] || null;
  const currentCard = currentItem?.flashcard || null;
  const stats = useMemo(() => summarizeStudyHistory(history), [history]);

  const loadStudyQueue = useCallback(
    async (targetMode = mode, shouldIncludeNew = includeNew) => {
      setLoading(true);
      setError('');
      setFlipped(false);
      setHistory([]);
      setCompletedUniqueCount(0);
      setSessionFinishedAt(null);

      try {
        const srsSession = await flashcardService.getReviewSession(deckId, {
          includeNew: shouldIncludeNew,
          dueLimit: 50,
          newLimit: shouldIncludeNew ? 20 : 0,
        });

        setDeckMeta({
          deckName: srsSession.deckName || 'Bộ thẻ Flashcard',
          totalCards: srsSession.totalCards || 0,
          dueCount: srsSession.dueCount || 0,
          newCount: srsSession.newCount || 0,
          reviewedTodayCount: srsSession.reviewedTodayCount || 0,
        });

        if (targetMode === 'cram') {
          const allCards = await flashcardService.getDeckFlashcards(deckId);
          const cramItems = buildCramSessionCards(allCards);
          setQueue(cramItems);
          setInitialQueueSize(cramItems.length);
        } else {
          const srsItems = Array.isArray(srsSession.cards) ? srsSession.cards : [];
          setQueue(srsItems);
          setInitialQueueSize(srsItems.length);
        }

        const now = Date.now();
        sessionStartedAtRef.current = now;
        cardShownAtRef.current = now;
      } catch (err) {
        setError(extractApiError(err, 'Không thể tải phiên ôn tập cho bộ thẻ này.'));
      } finally {
        setLoading(false);
      }
    },
    [deckId, mode, includeNew]
  );

  useEffect(() => {
    loadStudyQueue(mode, includeNew);
  }, [loadStudyQueue, mode, includeNew]);

  const handleModeChange = (nextMode) => {
    if (nextMode === mode) {
      return;
    }
    setMode(nextMode);
    setSearchParams(nextMode === 'cram' ? { mode: 'cram' } : {});
  };

  const handleFlip = useCallback(() => {
    if (!currentCard || submitting) {
      return;
    }
    setFlipped((prev) => !prev);
  }, [currentCard, submitting]);

  const handleShuffle = () => {
    if (queue.length <= 1 || submitting) {
      return;
    }
    setQueue((prev) => shuffleCards(prev));
    setFlipped(false);
    cardShownAtRef.current = Date.now();
  };

  const handleSrsRating = useCallback(
    async (rating) => {
      if (!currentItem || !currentCard || submitting || mode !== 'srs') {
        return;
      }
      setSubmitting(true);
      setError('');
      const responseTimeMs = Math.max(0, Date.now() - cardShownAtRef.current);

      try {
        const result = await flashcardService.submitFlashcardReview(
          deckId,
          currentCard.id,
          { rating, responseTimeMs }
        );

        setHistory((prev) => [...prev, { cardId: currentCard.id, rating }]);
        setDeckMeta((prev) => ({
          ...prev,
          reviewedTodayCount: prev.reviewedTodayCount + 1,
        }));

        const remaining = queue.slice(1);
        if (rating === 'AGAIN') {
          const updatedItem = {
            flashcard: result.flashcard || currentCard,
            intervalPreviews: result.intervalPreviews || currentItem.intervalPreviews,
          };
          setQueue(requeueCardInSession(remaining, updatedItem, 3));
        } else {
          setQueue(remaining);
          setCompletedUniqueCount((prev) => prev + 1);
          if (remaining.length === 0) {
            setSessionFinishedAt(Date.now());
          }
        }

        setFlipped(false);
        cardShownAtRef.current = Date.now();
      } catch (err) {
        setError(extractApiError(err, 'Không thể lưu kết quả ôn tập. Vui lòng thử lại.'));
      } finally {
        setSubmitting(false);
      }
    },
    [currentCard, currentItem, deckId, mode, queue, submitting]
  );

  const handleCramChoice = useCallback(
    (outcome) => {
      if (!currentItem || !currentCard || submitting || mode !== 'cram') {
        return;
      }
      setHistory((prev) => [...prev, { cardId: currentCard.id, outcome }]);
      const remaining = queue.slice(1);
      if (outcome === 'STILL_LEARNING') {
        setQueue(requeueCardInSession(remaining, currentItem, 3));
      } else {
        setQueue(remaining);
        setCompletedUniqueCount((prev) => prev + 1);
        if (remaining.length === 0) {
          setSessionFinishedAt(Date.now());
        }
      }
      setFlipped(false);
      cardShownAtRef.current = Date.now();
    },
    [currentCard, currentItem, mode, queue, submitting]
  );

  useEffect(() => {
    const handleKeyDown = (event) => {
      if (
        event.metaKey ||
        event.ctrlKey ||
        event.altKey ||
        ['INPUT', 'TEXTAREA', 'SELECT'].includes(event.target?.tagName)
      ) {
        return;
      }

      if (event.code === 'Space') {
        event.preventDefault();
        handleFlip();
        return;
      }

      if (event.code === 'KeyA' && currentCard) {
        event.preventDefault();
        speakJapanese(currentCard.kanji || currentCard.hiragana);
        return;
      }

      if (!flipped || !currentCard || submitting) {
        return;
      }

      if (mode === 'srs') {
        const ratingMap = {
          Digit1: 'AGAIN',
          Numpad1: 'AGAIN',
          Digit2: 'HARD',
          Numpad2: 'HARD',
          Digit3: 'GOOD',
          Numpad3: 'GOOD',
          Digit4: 'EASY',
          Numpad4: 'EASY',
        };
        if (ratingMap[event.code]) {
          event.preventDefault();
          handleSrsRating(ratingMap[event.code]);
        }
      } else {
        if (event.code === 'Digit1' || event.code === 'Numpad1') {
          event.preventDefault();
          handleCramChoice('STILL_LEARNING');
        } else if (event.code === 'Digit2' || event.code === 'Numpad2') {
          event.preventDefault();
          handleCramChoice('KNOW');
        }
      }
    };

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [
    currentCard,
    flipped,
    handleCramChoice,
    handleFlip,
    handleSrsRating,
    mode,
    submitting,
  ]);

  const progressPercent =
    initialQueueSize > 0
      ? Math.min(100, Math.round((completedUniqueCount / initialQueueSize) * 100))
      : 0;

  return (
    <div className="max-w-4xl mx-auto space-y-space-lg">
      {/* Top Bar */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md sm:p-space-lg shadow-sm space-y-4">
        <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3">
          <div className="space-y-1 min-w-0">
            <Link
              to={`/decks?deckId=${deckId}`}
              className="inline-flex items-center gap-1 text-label-md font-semibold text-primary hover:underline"
            >
              <Icon name="arrow_back" className="text-base" />
              <span>Quay lại bộ thẻ</span>
            </Link>
            <h1 className="text-headline-sm font-bold text-on-surface truncate">
              {deckMeta.deckName}
            </h1>
            <div className="flex flex-wrap items-center gap-2 text-label-sm">
              <span className="px-2 py-0.5 rounded bg-surface-container text-on-surface-variant">
                Tổng: {deckMeta.totalCards} thẻ
              </span>
              <span className="px-2 py-0.5 rounded bg-primary-fixed text-primary font-semibold">
                Đến hạn: {deckMeta.dueCount}
              </span>
              <span className="px-2 py-0.5 rounded bg-secondary-fixed text-on-secondary-fixed-variant font-semibold">
                Thẻ mới: {deckMeta.newCount}
              </span>
              <span className="px-2 py-0.5 rounded bg-surface-container-high text-on-surface">
                Đã ôn hôm nay: {deckMeta.reviewedTodayCount}
              </span>
            </div>
          </div>

          <div className="inline-flex items-center p-1 rounded-xl bg-surface-container-low border border-surface-container-high shrink-0 self-start">
            <button
              type="button"
              onClick={() => handleModeChange('srs')}
              className={`px-3 py-1.5 rounded-lg text-label-md font-bold transition-colors cursor-pointer ${
                mode === 'srs'
                  ? 'bg-primary text-on-primary shadow-xs'
                  : 'text-on-surface-variant hover:text-on-surface'
              }`}
            >
              Ôn tập SRS
            </button>
            <button
              type="button"
              onClick={() => handleModeChange('cram')}
              className={`px-3 py-1.5 rounded-lg text-label-md font-bold transition-colors cursor-pointer ${
                mode === 'cram'
                  ? 'bg-primary text-on-primary shadow-xs'
                  : 'text-on-surface-variant hover:text-on-surface'
              }`}
            >
              Học tự do
            </button>
          </div>
        </div>

        {/* Options Toolbar */}
        <div className="flex flex-wrap items-center justify-between gap-2 pt-3 border-t border-surface-container-high">
          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={() =>
                setDirection((prev) => (prev === 'jp-to-vi' ? 'vi-to-jp' : 'jp-to-vi'))
              }
              className="px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-low hover:border-primary text-label-sm font-semibold text-on-surface inline-flex items-center gap-1.5 transition-colors cursor-pointer"
            >
              <Icon name="swap_horiz" className="text-base text-primary" />
              <span>
                {direction === 'jp-to-vi' ? 'Mặt trước: Tiếng Nhật' : 'Mặt trước: Tiếng Việt'}
              </span>
            </button>

            <button
              type="button"
              disabled={queue.length <= 1 || submitting}
              onClick={handleShuffle}
              className="px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-low hover:border-primary text-label-sm font-semibold text-on-surface inline-flex items-center gap-1.5 transition-colors cursor-pointer disabled:opacity-50"
            >
              <Icon name="shuffle" className="text-base text-primary" />
              <span>Trộn thẻ</span>
            </button>

            {mode === 'srs' && (
              <label className="inline-flex items-center gap-2 px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-low text-label-sm font-semibold text-on-surface cursor-pointer">
                <input
                  type="checkbox"
                  checked={includeNew}
                  onChange={(e) => setIncludeNew(e.target.checked)}
                  className="accent-primary"
                />
                <span>Bao gồm thẻ mới</span>
              </label>
            )}
          </div>

          {initialQueueSize > 0 && (
            <span className="text-label-md font-bold text-primary">
              Hoàn thành {completedUniqueCount}/{initialQueueSize} thẻ ({queue.length} thẻ còn lại)
            </span>
          )}
        </div>

        {initialQueueSize > 0 && (
          <div className="w-full h-2 rounded-full bg-surface-container overflow-hidden">
            <div
              className="h-full bg-primary transition-all duration-300"
              style={{ width: `${progressPercent}%` }}
            />
          </div>
        )}
      </section>

      {error && (
        <div className="p-space-md rounded-xl bg-error-container/50 border border-error/30 text-error text-body-sm flex items-center justify-between">
          <span>{error}</span>
          <button
            type="button"
            onClick={() => loadStudyQueue(mode, includeNew)}
            className="font-bold underline cursor-pointer"
          >
            Tải lại
          </button>
        </div>
      )}

      {/* Study Stage */}
      {loading ? (
        <div className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-8 h-80 animate-pulse flex flex-col justify-center items-center gap-4">
          <div className="w-40 h-8 bg-surface-container rounded-lg" />
          <div className="w-64 h-12 bg-surface-container rounded-xl" />
          <div className="w-48 h-6 bg-surface-container rounded-lg" />
        </div>
      ) : deckMeta.totalCards === 0 ? (
        <div className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-10 text-center space-y-4">
          <Icon name="style" className="text-5xl text-outline mx-auto" />
          <h2 className="text-title-lg font-bold text-on-surface">
            Bộ thẻ này chưa có thẻ nào để ôn tập
          </h2>
          <p className="text-body-md text-on-surface-variant max-w-md mx-auto">
            Hãy tra cứu từ vựng hoặc Hán tự và lưu vào bộ thẻ này trước khi bắt đầu phiên học.
          </p>
          <div className="flex flex-wrap justify-center gap-2">
            <Link
              to="/"
              className="px-4 py-2 rounded-xl bg-primary text-on-primary text-body-sm font-bold"
            >
              Tra từ vựng
            </Link>
            <Link
              to="/kanji"
              className="px-4 py-2 rounded-xl border border-outline-variant text-primary text-body-sm font-bold"
            >
              Tra Hán tự
            </Link>
          </div>
        </div>
      ) : !currentCard ? (
        <div className="bg-surface-container-lowest border border-outline-variant rounded-2xl p-8 sm:p-10 text-center space-y-5 shadow-sm">
          <div className="w-16 h-16 mx-auto rounded-full bg-primary-fixed text-primary flex items-center justify-center">
            <Icon name="task_alt" className="text-4xl" />
          </div>
          <div className="space-y-1.5">
            <h2 className="text-headline-sm font-bold text-on-surface">
              {history.length > 0
                ? 'Tuyệt vời! Bạn đã hoàn thành phiên học'
                : mode === 'srs'
                  ? 'Không còn thẻ nào đến hạn ôn tập lúc này'
                  : 'Bạn đã ôn hết toàn bộ thẻ trong bộ thẻ'}
            </h2>
            <p className="text-body-md text-on-surface-variant">
              {history.length > 0
                ? `Bạn đã thực hiện ${stats.totalAttempts} lượt ôn trong ${formatDurationMs(
                    (sessionFinishedAt || Date.now()) - sessionStartedAtRef.current
                  )}.`
                : 'Tất cả thẻ đều đã được lên lịch cho các ngày tiếp theo. Bạn vẫn có thể luyện lại bằng chế độ Học tự do.'}
            </p>
          </div>

          {history.length > 0 && (
            <div className="grid grid-cols-2 sm:grid-cols-4 gap-3 max-w-xl mx-auto">
              {mode === 'srs' ? (
                <>
                  <div className="p-3 rounded-xl bg-error-container/30 border border-error/20">
                    <p className="text-xs text-error font-semibold">Quên</p>
                    <p className="text-title-lg font-bold text-error">{stats.AGAIN}</p>
                  </div>
                  <div className="p-3 rounded-xl bg-surface-container border border-surface-container-high">
                    <p className="text-xs text-on-surface-variant font-semibold">Khó</p>
                    <p className="text-title-lg font-bold text-on-surface">{stats.HARD}</p>
                  </div>
                  <div className="p-3 rounded-xl bg-primary-fixed/40 border border-primary/20">
                    <p className="text-xs text-primary font-semibold">Nhớ</p>
                    <p className="text-title-lg font-bold text-primary">{stats.GOOD}</p>
                  </div>
                  <div className="p-3 rounded-xl bg-secondary-fixed/60 border border-secondary/20">
                    <p className="text-xs text-on-secondary-fixed-variant font-semibold">Dễ</p>
                    <p className="text-title-lg font-bold text-on-secondary-fixed-variant">
                      {stats.EASY}
                    </p>
                  </div>
                </>
              ) : (
                <>
                  <div className="col-span-1 sm:col-span-2 p-3 rounded-xl bg-error-container/30 border border-error/20">
                    <p className="text-xs text-error font-semibold">Lượt bấm Chưa thuộc</p>
                    <p className="text-title-lg font-bold text-error">
                      {stats.stillLearningCount}
                    </p>
                  </div>
                  <div className="col-span-1 sm:col-span-2 p-3 rounded-xl bg-primary-fixed/40 border border-primary/20">
                    <p className="text-xs text-primary font-semibold">Thẻ Đã biết</p>
                    <p className="text-title-lg font-bold text-primary">{stats.knowCount}</p>
                  </div>
                </>
              )}
            </div>
          )}

          <div className="flex flex-wrap items-center justify-center gap-3 pt-2">
            <button
              type="button"
              onClick={() => handleModeChange('cram')}
              className="px-4 py-2.5 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold inline-flex items-center gap-1.5 transition-colors cursor-pointer"
            >
              <Icon name="replay" className="text-lg" />
              <span>{mode === 'cram' ? 'Học lại từ đầu' : 'Học tự do toàn bộ thẻ'}</span>
            </button>
            {mode === 'cram' && (
              <button
                type="button"
                onClick={() => loadStudyQueue('cram', includeNew)}
                className="px-4 py-2.5 rounded-xl border border-outline-variant bg-surface-container-low text-primary text-body-sm font-bold inline-flex items-center gap-1.5 cursor-pointer"
              >
                <Icon name="refresh" className="text-lg" />
                <span>Ôn lại vòng mới</span>
              </button>
            )}
            <Link
              to={`/decks?deckId=${deckId}`}
              className="px-4 py-2.5 rounded-xl border border-surface-container-high hover:bg-surface-container-low text-on-surface text-body-sm font-semibold"
            >
              Quay lại bộ thẻ
            </Link>
          </div>
        </div>
      ) : (
        <div className="space-y-space-md">
          <FlashcardFlipCard
            card={currentCard}
            flipped={flipped}
            onFlip={handleFlip}
            direction={direction}
            onSpeak={(text) => speakJapanese(text)}
          />

          {/* Action Controls */}
          {!flipped ? (
            <div className="flex justify-center">
              <button
                type="button"
                onClick={handleFlip}
                className="w-full sm:w-auto min-w-[240px] px-6 py-3 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-md font-bold shadow-sm transition-colors cursor-pointer"
              >
                Xem đáp án (Space)
              </button>
            </div>
          ) : mode === 'srs' ? (
            <div className="space-y-2">
              <div className="grid grid-cols-2 sm:grid-cols-4 gap-3">
                {SRS_RATING_OPTIONS.map((option) => {
                  const previewLabel =
                    currentItem?.intervalPreviews?.[option.rating] || '';
                  return (
                    <button
                      key={option.rating}
                      type="button"
                      disabled={submitting}
                      onClick={() => handleSrsRating(option.rating)}
                      className={`p-3 rounded-xl border-2 text-center transition-all cursor-pointer disabled:opacity-60 ${option.className}`}
                    >
                      <div className="flex items-center justify-center gap-1.5">
                        <span className="px-1.5 py-0.5 rounded bg-surface-container-lowest/80 text-[11px] font-mono font-bold">
                          {option.keyHint}
                        </span>
                        <span className="text-body-md font-bold">{option.label}</span>
                      </div>
                      {previewLabel && (
                        <p className="text-label-sm opacity-85 mt-1">{previewLabel}</p>
                      )}
                    </button>
                  );
                })}
              </div>
              <p className="text-center text-label-sm text-outline">
                Phím tắt: <strong>1–4</strong> để chấm mức độ nhớ • <strong>A</strong> để nghe phát âm
              </p>
            </div>
          ) : (
            <div className="space-y-2">
              <div className="grid grid-cols-2 gap-3 max-w-xl mx-auto">
                <button
                  type="button"
                  onClick={() => handleCramChoice('STILL_LEARNING')}
                  className="p-3.5 rounded-xl border-2 border-error/40 bg-error-container/30 hover:bg-error-container/60 text-error font-bold text-body-md transition-colors cursor-pointer"
                >
                  <span className="px-1.5 py-0.5 rounded bg-surface-container-lowest/80 text-xs font-mono mr-2">
                    1
                  </span>
                  Chưa thuộc (lặp lại)
                </button>
                <button
                  type="button"
                  onClick={() => handleCramChoice('KNOW')}
                  className="p-3.5 rounded-xl border-2 border-primary/40 bg-primary-fixed/50 hover:bg-primary-fixed text-primary font-bold text-body-md transition-colors cursor-pointer"
                >
                  <span className="px-1.5 py-0.5 rounded bg-surface-container-lowest/80 text-xs font-mono mr-2">
                    2
                  </span>
                  Đã biết
                </button>
              </div>
              <p className="text-center text-label-sm text-outline">
                Chế độ Học tự do không làm thay đổi lịch SRS của thẻ.
              </p>
            </div>
          )}
        </div>
      )}
    </div>
  );
}

