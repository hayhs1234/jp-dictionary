import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import StrokeOrderPlayer from '../common/StrokeOrderPlayer.jsx';
import StrokeWritingCanvas from '../common/StrokeWritingCanvas.jsx';
import AddToFlashcardControl from '../dictionary/AddToFlashcardControl.jsx';
import dictionaryService from '../../services/dictionaryService.js';
import { fetchKanjiStrokeSequence } from '../../utils/kanjiStrokeLoader.js';
import { speakJapanese } from '../../utils/speech.js';

export default function KanjiDetailPanel({
  kanji,
  isLoading = false,
  onClose = null,
}) {
  const [practiceTab, setPracticeTab] = useState('stroke'); // 'stroke' | 'canvas'
  const [strokeSequences, setStrokeSequences] = useState([]);
  const [isStrokeLoading, setIsStrokeLoading] = useState(false);
  const [relatedWords, setRelatedWords] = useState([]);
  const [isWordsLoading, setIsWordsLoading] = useState(false);

  const char = kanji?.character || '';

  useEffect(() => {
    if (!char) {
      setStrokeSequences([]);
      setIsStrokeLoading(false);
      return undefined;
    }

    let cancelled = false;
    setIsStrokeLoading(true);
    fetchKanjiStrokeSequence(char)
      .then((sequences) => {
        if (!cancelled) {
          setStrokeSequences(sequences);
        }
      })
      .finally(() => {
        if (!cancelled) {
          setIsStrokeLoading(false);
        }
      });

    return () => {
      cancelled = true;
    };
  }, [char]);

  useEffect(() => {
    if (!char) {
      setRelatedWords([]);
      setIsWordsLoading(false);
      return undefined;
    }

    let cancelled = false;
    setIsWordsLoading(true);
    dictionaryService
      .search({ q: char })
      .then((results) => {
        if (cancelled) return;
        const list = Array.isArray(results?.items) ? results.items : [];
        const containing = list.filter((w) => w.kanji && w.kanji.includes(char));
        setRelatedWords((containing.length > 0 ? containing : list).slice(0, 5));
      })
      .catch(() => {
        if (!cancelled) {
          setRelatedWords([]);
        }
      })
      .finally(() => {
        if (!cancelled) {
          setIsWordsLoading(false);
        }
      });

    return () => {
      cancelled = true;
    };
  }, [char]);

  if (isLoading) {
    return (
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-4 animate-pulse">
        <div className="flex items-center gap-4">
          <div className="w-20 h-20 rounded-2xl bg-surface-container" />
          <div className="space-y-2 flex-1">
            <div className="h-6 w-40 bg-surface-container rounded" />
            <div className="h-4 w-28 bg-surface-container-low rounded" />
          </div>
        </div>
        <div className="h-48 rounded-xl bg-surface-container-low" />
      </div>
    );
  }

  if (!kanji) {
    return (
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl text-center space-y-2 shadow-sm">
        <Icon name="draw" className="text-3xl text-outline" />
        <p className="text-body-md font-medium text-on-surface">
          Chọn một chữ Hán trong danh sách hoặc nhập ký tự Kanji ở ô tìm kiếm để xem nét viết và luyện tập.
        </p>
      </div>
    );
  }

  const isExternalAutoCached = Boolean(
    kanji.externalSynced || (kanji.hanViet && kanji.hanViet.startsWith('HÁN TỰ ('))
  );

  return (
    <article className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
      {/* Header */}
      <div className="flex items-start justify-between gap-3 border-b border-surface-container-high pb-space-md">
        <div className="flex items-start gap-4 min-w-0">
          <div className="w-20 h-20 rounded-2xl bg-primary-fixed/35 border border-outline-variant kanji-grid-bg flex items-center justify-center shrink-0">
            <span className="font-kanji-headline text-5xl font-bold text-primary leading-none">
              {kanji.character}
            </span>
          </div>

          <div className="space-y-1.5 min-w-0">
            <div className="flex items-center gap-2 flex-wrap">
              <h2 className="text-headline-sm font-headline-sm font-bold text-on-surface">
                {kanji.hanViet || kanji.character}
              </h2>
              <button
                type="button"
                onClick={() => speakJapanese(kanji.character)}
                className="inline-flex items-center gap-1 px-2.5 py-1 rounded-full bg-primary-fixed hover:bg-primary-fixed-dim text-primary text-label-sm font-bold cursor-pointer transition-colors"
                title={`Nghe phát âm ${kanji.character}`}
              >
                <Icon name="volume_up" className="text-base" />
                <span>Nghe</span>
              </button>
            </div>

            <div className="flex flex-wrap items-center gap-1.5 text-label-sm">
              {kanji.jlptLevel && (
                <span className="px-2 py-0.5 rounded bg-secondary-fixed text-on-secondary-fixed-variant font-bold">
                  {kanji.jlptLevel}
                </span>
              )}
              <span className="px-2 py-0.5 rounded bg-surface-container text-on-surface font-semibold">
                {kanji.strokeCount ? `${kanji.strokeCount} nét` : 'Chưa rõ số nét'}
              </span>
              {kanji.radicals && (
                <span className="px-2 py-0.5 rounded bg-surface-container-low border border-surface-container-high text-on-surface-variant">
                  Bộ: {kanji.radicals}
                </span>
              )}
              {isExternalAutoCached && (
                <span className="px-2 py-0.5 rounded bg-primary-fixed/40 border border-outline-variant text-primary font-semibold">
                  Đã đồng bộ từ kanjiapi.dev
                </span>
              )}
            </div>
          </div>
        </div>

        {onClose && (
          <button
            type="button"
            onClick={onClose}
            className="p-1.5 rounded-lg text-on-surface-variant hover:text-on-surface hover:bg-surface-container-low cursor-pointer shrink-0"
            aria-label="Đóng chi tiết Kanji"
          >
            <Icon name="close" className="text-xl" />
          </button>
        )}
      </div>

      {/* Readings & Meaning */}
      <div className="flex flex-wrap items-center justify-between gap-3">
        <AddToFlashcardControl itemType="KANJI" kanji={kanji} align="left" />
      </div>

      <div className="p-3.5 rounded-xl bg-surface-container-low border border-surface-container-high space-y-1.5 text-body-sm">
        <p className="text-on-surface-variant">
          <strong className="text-on-surface">Âm On (音読み):</strong>{' '}
          {kanji.onReadings || '-'}
        </p>
        <p className="text-on-surface-variant">
          <strong className="text-on-surface">Âm Kun (訓読み):</strong>{' '}
          {kanji.kunReadings || '-'}
        </p>
        <p className="text-on-surface-variant">
          <strong className="text-primary">Nghĩa:</strong>{' '}
          <span className="font-medium text-on-surface">{kanji.meaning || '-'}</span>
        </p>
      </div>

      {/* Practice Tabs: Stroke Order & Writing Canvas */}
      <div className="space-y-3">
        <div className="flex items-center justify-between gap-2">
          <div className="inline-flex p-1 rounded-xl bg-surface-container border border-surface-container-high">
            <button
              type="button"
              onClick={() => setPracticeTab('stroke')}
              className={`px-3 py-1.5 rounded-lg text-label-sm font-bold transition-colors cursor-pointer flex items-center gap-1.5 ${
                practiceTab === 'stroke'
                  ? 'bg-primary text-on-primary shadow-xs'
                  : 'text-on-surface-variant hover:text-on-surface'
              }`}
            >
              <Icon name="animation" className="text-base" />
              <span>Thứ tự nét</span>
            </button>

            <button
              type="button"
              onClick={() => setPracticeTab('canvas')}
              className={`px-3 py-1.5 rounded-lg text-label-sm font-bold transition-colors cursor-pointer flex items-center gap-1.5 ${
                practiceTab === 'canvas'
                  ? 'bg-primary text-on-primary shadow-xs'
                  : 'text-on-surface-variant hover:text-on-surface'
              }`}
            >
              <Icon name="draw" className="text-base" />
              <span>Tự luyện viết</span>
            </button>
          </div>

          <Link
            to={`/search?q=${encodeURIComponent(kanji.character)}`}
            className="text-label-sm font-semibold text-secondary hover:text-primary inline-flex items-center gap-1"
          >
            <span>Tra từ ghép</span>
            <Icon name="arrow_forward" className="text-base" />
          </Link>
        </div>

        {practiceTab === 'stroke' ? (
          <StrokeOrderPlayer
            char={kanji.character}
            sequences={strokeSequences}
            isLoading={isStrokeLoading}
            emptyMessage="Chưa tải được dữ liệu nét viết KanjiVG cho chữ này. Bạn vẫn có thể chuyển sang tab Tự luyện viết."
          />
        ) : (
          <StrokeWritingCanvas char={kanji.character} />
        )}
      </div>

      {/* Related Vocabulary */}
      <div className="pt-space-sm border-t border-surface-container-high space-y-2.5">
        <div className="flex items-center justify-between">
          <h3 className="text-label-md font-bold text-on-surface flex items-center gap-1.5">
            <Icon name="menu_book" className="text-base text-secondary" />
            <span>Từ vựng chứa 「{kanji.character}」</span>
          </h3>
        </div>

        {isWordsLoading ? (
          <div className="space-y-2 animate-pulse">
            <div className="h-10 bg-surface-container-low rounded-lg" />
            <div className="h-10 bg-surface-container-low rounded-lg" />
          </div>
        ) : relatedWords.length === 0 ? (
          <p className="text-body-sm text-outline italic">
            Chưa có từ ghép mẫu chứa 「{kanji.character}」 trong từ điển nội bộ.
          </p>
        ) : (
          <div className="space-y-1.5">
            {relatedWords.map((word) => (
              <div
                key={word.id}
                className="flex items-center justify-between gap-2 px-3 py-2 rounded-lg bg-surface-container-low border border-surface-container-high/80 hover:border-outline-variant transition-colors"
              >
                <Link
                  to={`/search?q=${encodeURIComponent(word.kanji)}`}
                  className="min-w-0 flex-1"
                >
                  <div className="flex items-baseline gap-2 flex-wrap">
                    <span className="font-kanji-headline text-base font-bold text-primary">
                      {word.kanji}
                    </span>
                    {word.hiragana && word.hiragana !== word.kanji && (
                      <span className="text-label-sm text-on-surface-variant">
                        【{word.hiragana}】
                      </span>
                    )}
                    {word.jlptLevel && word.jlptLevel !== 'N/A' && (
                      <span className="px-1.5 py-0.5 rounded bg-surface-container text-[10px] font-bold text-outline">
                        {word.jlptLevel}
                      </span>
                    )}
                  </div>
                  <p className="text-body-sm text-on-surface truncate">
                    {word.primaryMeaning}
                  </p>
                </Link>

                <button
                  type="button"
                  onClick={() => speakJapanese(word.kanji || word.hiragana)}
                  className="p-1.5 rounded-full text-on-surface-variant hover:text-primary hover:bg-surface-container cursor-pointer shrink-0"
                  title={`Phát âm ${word.kanji}`}
                >
                  <Icon name="volume_up" className="text-lg" />
                </button>
              </div>
            ))}
          </div>
        )}
      </div>
    </article>
  );
}

