import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import { isKanjiCard } from '../../utils/flashcardCardHelpers.js';

export default function FlashcardFlipCard({
  card,
  flipped,
  onFlip,
  direction = 'jp-to-vi',
  onSpeak,
}) {
  if (!card) {
    return null;
  }

  const kanjiMode = isKanjiCard(card);
  const displayTerm = card.kanji || card.hiragana || '';
  const showJapaneseFirst = direction === 'jp-to-vi';
  const statusLabel =
    card.repetitions > 0
      ? `Đã ôn ${card.repetitions} lần • Chu kỳ ${card.intervalDays} ngày`
      : 'Thẻ mới';

  const handleAudioClick = (event) => {
    event.stopPropagation();
    if (onSpeak && displayTerm) {
      onSpeak(displayTerm);
    }
  };

  const renderJapaneseFront = () => (
    <div className="flex flex-col items-center justify-center text-center h-full min-h-[280px] gap-4">
      <div className="flex items-center gap-2">
        <span
          className={`px-2.5 py-0.5 rounded-full text-xs font-bold ${
            kanjiMode
              ? 'bg-secondary-fixed text-on-secondary-fixed-variant'
              : 'bg-primary-fixed text-primary'
          }`}
        >
          {kanjiMode ? 'Hán tự' : 'Từ vựng'}
        </span>
        {card.jlptLevel && card.jlptLevel !== 'N/A' && (
          <span className="px-2.5 py-0.5 rounded-full bg-surface-container-highest text-on-surface text-xs font-bold">
            {card.jlptLevel}
          </span>
        )}
      </div>

      <p
        className={`font-kanji-headline font-bold text-on-surface leading-tight break-words max-w-full ${
          kanjiMode ? 'text-7xl sm:text-8xl' : 'text-4xl sm:text-6xl'
        }`}
      >
        {displayTerm}
      </p>

      <div className="flex items-center gap-3">
        <button
          type="button"
          onClick={handleAudioClick}
          className="inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-full border border-surface-container-high bg-surface-container-low hover:border-primary text-secondary hover:text-primary text-label-md font-semibold transition-colors cursor-pointer"
        >
          <Icon name="volume_up" className="text-lg" />
          <span>Nghe (A)</span>
        </button>
      </div>

      <p className="text-label-sm text-outline mt-2">
        Nhấn vào thẻ hoặc phím <kbd className="px-1.5 py-0.5 rounded bg-surface-container text-on-surface font-mono text-xs">Space</kbd> để xem đáp án
      </p>
    </div>
  );

  const renderVietnameseFront = () => (
    <div className="flex flex-col items-center justify-center text-center h-full min-h-[280px] gap-4">
      <div className="flex items-center gap-2">
        <span className="px-2.5 py-0.5 rounded-full bg-surface-container-highest text-on-surface text-xs font-bold">
          Nghĩa tiếng Việt
        </span>
        <span
          className={`px-2.5 py-0.5 rounded-full text-xs font-bold ${
            kanjiMode
              ? 'bg-secondary-fixed text-on-secondary-fixed-variant'
              : 'bg-primary-fixed text-primary'
          }`}
        >
          {kanjiMode ? 'Hán tự' : 'Từ vựng'}
        </span>
        {card.jlptLevel && card.jlptLevel !== 'N/A' && (
          <span className="px-2.5 py-0.5 rounded-full bg-surface-container text-on-surface-variant text-xs font-bold">
            {card.jlptLevel}
          </span>
        )}
      </div>

      <p className="text-2xl sm:text-3xl font-bold text-on-surface leading-snug max-w-xl">
        {card.primaryMeaning || 'Chưa có giải nghĩa'}
      </p>

      <p className="text-label-sm text-outline mt-2">
        Nhớ lại {kanjiMode ? 'chữ Hán' : 'từ tiếng Nhật'} rồi nhấn <kbd className="px-1.5 py-0.5 rounded bg-surface-container text-on-surface font-mono text-xs">Space</kbd> để kiểm tra
      </p>
    </div>
  );

  const renderBackContent = () => (
    <div className="flex flex-col justify-between h-full min-h-[280px] gap-4">
      <div className="flex flex-wrap items-center justify-between gap-2 pb-3 border-b border-surface-container-high">
        <div className="flex items-center gap-2">
          <span
            className={`px-2.5 py-0.5 rounded-full text-xs font-bold ${
              kanjiMode
                ? 'bg-secondary-fixed text-on-secondary-fixed-variant'
                : 'bg-primary-fixed text-primary'
            }`}
          >
            {kanjiMode ? 'Hán tự' : 'Từ vựng'}
          </span>
          {card.jlptLevel && card.jlptLevel !== 'N/A' && (
            <span className="px-2 py-0.5 rounded bg-surface-container-highest text-on-surface text-xs font-bold">
              {card.jlptLevel}
            </span>
          )}
          <span className="text-label-sm text-outline">{statusLabel}</span>
        </div>

        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={handleAudioClick}
            className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg border border-surface-container-high bg-surface-container-low hover:border-primary text-secondary hover:text-primary text-label-sm font-semibold transition-colors cursor-pointer"
          >
            <Icon name="volume_up" className="text-base" />
            <span>Nghe</span>
          </button>
          {kanjiMode && displayTerm && (
            <Link
              to={`/kanji?char=${encodeURIComponent(displayTerm)}`}
              onClick={(event) => event.stopPropagation()}
              className="px-2.5 py-1 rounded-lg border border-surface-container-high bg-surface-container-low hover:border-primary text-label-sm font-semibold text-on-surface hover:text-primary transition-colors"
            >
              Luyện viết
            </Link>
          )}
        </div>
      </div>

      <div className="flex flex-col items-center text-center gap-2.5 my-auto">
        <p
          className={`font-kanji-headline font-bold text-primary leading-tight ${
            kanjiMode ? 'text-5xl sm:text-6xl' : 'text-3xl sm:text-5xl'
          }`}
        >
          {displayTerm}
        </p>

        {!kanjiMode ? (
          <>
            <div className="flex flex-wrap items-center justify-center gap-2">
              {card.hiragana && card.hiragana !== displayTerm && (
                <span className="text-title-md font-semibold text-on-surface">
                  【{card.hiragana}】
                </span>
              )}
              {card.romaji && (
                <span className="text-body-md text-outline">({card.romaji})</span>
              )}
            </div>
            <p className="text-xl sm:text-2xl font-bold text-on-surface mt-1 max-w-xl">
              {card.primaryMeaning || 'Chưa có giải nghĩa'}
            </p>
          </>
        ) : (
          <>
            {card.hanViet && (
              <p className="text-title-md font-bold text-on-surface">
                Hán Việt: {card.hanViet}
              </p>
            )}
            <div className="flex flex-wrap items-center justify-center gap-3 text-body-sm text-on-surface-variant">
              <span>On: {card.onReadings || '-'}</span>
              <span>•</span>
              <span>Kun: {card.kunReadings || '-'}</span>
              {card.strokeCount > 0 && (
                <>
                  <span>•</span>
                  <span>{card.strokeCount} nét</span>
                </>
              )}
              {card.radicals && (
                <>
                  <span>•</span>
                  <span>Bộ {card.radicals}</span>
                </>
              )}
            </div>
            <p className="text-lg sm:text-xl font-bold text-on-surface mt-1 max-w-xl">
              {card.primaryMeaning || 'Chưa có giải nghĩa'}
            </p>
          </>
        )}
      </div>

      <p className="text-center text-label-sm text-outline">
        Nhấn vào thẻ hoặc <kbd className="px-1.5 py-0.5 rounded bg-surface-container text-on-surface font-mono text-xs">Space</kbd> để lật lại
      </p>
    </div>
  );

  return (
    <div
      role="button"
      tabIndex={0}
      aria-pressed={flipped}
      aria-label="Lật thẻ ghi nhớ"
      onClick={onFlip}
      onKeyDown={(event) => {
        if (event.key === 'Enter') {
          event.preventDefault();
          onFlip();
        }
      }}
      className="flashcard-perspective w-full cursor-pointer select-none focus:outline-none"
    >
      <div className={`flashcard-inner ${flipped ? 'is-flipped' : ''}`}>
        <div
          className={`flashcard-face bg-surface-container-lowest border border-outline-variant rounded-2xl p-6 sm:p-8 shadow-md ${
            flipped ? 'pointer-events-none absolute inset-0' : 'relative'
          }`}
        >
          {showJapaneseFirst ? renderJapaneseFront() : renderVietnameseFront()}
        </div>

        <div
          className={`flashcard-face flashcard-face-back bg-surface-container-lowest border-2 border-primary/40 rounded-2xl p-6 sm:p-8 shadow-md ${
            flipped ? 'relative' : 'pointer-events-none absolute inset-0'
          }`}
        >
          {renderBackContent()}
        </div>
      </div>
    </div>
  );
}
