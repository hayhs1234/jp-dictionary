import { useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import KanjiCard from './KanjiCard.jsx';
import AddToFlashcardControl from './AddToFlashcardControl.jsx';
import { extractUniqueKanji } from '../../utils/kanjiStrokeLoader.js';
import {
  looksLikeSentenceQuery,
  buildTranslateBridgePath,
} from '../../utils/dictionaryQueryHelpers.js';
import {
  extractAlternativeVariants,
  resolveSynonymSearchTarget,
} from '../../utils/dictionaryWordVariants.js';
import { buildWordConjugations } from '../../utils/japaneseConjugator.js';
import { speakJapanese } from '../../utils/speech.js';

export default function WordCard({
  word,
  isLoading = false,
  searchQuery = '',
  error = '',
  detailError = '',
  onRetry = null,
  onRetryDetail = null,
}) {
  const [showConjugations, setShowConjugations] = useState(false);
  const [showExampleFurigana, setShowExampleFurigana] = useState(true);

  const handleSpeak = (text) => {
    speakJapanese(text);
  };

  // 1. Loading Skeleton State
  if (isLoading) {
    return (
      <article className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-lg animate-pulse">
        <div className="flex justify-between items-start">
          <div className="space-y-3">
            <div className="h-10 w-48 bg-surface-container rounded-lg" />
            <div className="flex gap-2">
              <div className="h-5 w-24 bg-surface-container rounded" />
              <div className="h-5 w-28 bg-surface-container rounded" />
            </div>
          </div>
          <div className="h-9 w-36 bg-surface-container rounded-lg" />
        </div>
        <div className="space-y-2 py-4">
          <div className="h-4 w-32 bg-surface-container rounded" />
          <div className="h-16 w-full bg-surface-container-low rounded-lg" />
        </div>
        <div className="grid grid-cols-1 md:grid-cols-3 gap-space-md">
          <div className="h-32 bg-surface-container-low rounded-xl" />
          <div className="h-32 bg-surface-container-low rounded-xl" />
          <div className="h-32 bg-surface-container-low rounded-xl" />
        </div>
      </article>
    );
  }

  // 2. Connection / API Error State
  if (!word && error) {
    return (
      <article className="bg-surface-container-lowest border border-error/30 rounded-xl p-space-xl shadow-sm text-center space-y-space-md">
        <div className="w-16 h-16 mx-auto rounded-full bg-error-container/40 flex items-center justify-center text-error">
          <Icon name="cloud_off" className="text-3xl" />
        </div>
        <div className="space-y-1">
          <h2 className="text-headline-sm font-headline-sm text-on-surface font-bold">
            Không thể kết nối máy chủ từ điển
          </h2>
          <p className="text-body-md text-on-surface-variant max-w-md mx-auto">
            {error}
          </p>
        </div>
        {typeof onRetry === 'function' && (
          <div className="pt-1">
            <button
              type="button"
              onClick={onRetry}
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-label-md font-semibold transition-colors cursor-pointer"
            >
              <Icon name="refresh" className="text-lg" />
              <span>Thử lại</span>
            </button>
          </div>
        )}
      </article>
    );
  }

  // 3. Empty / Not Found State
  if (!word) {
    const queryKanji = extractUniqueKanji(searchQuery);
    const isSentenceLike = looksLikeSentenceQuery(searchQuery);
    return (
      <article className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl shadow-sm text-center space-y-space-md">
        <div className="w-16 h-16 mx-auto rounded-full bg-surface-container-high flex items-center justify-center text-outline">
          <Icon name="search_off" className="text-3xl" />
        </div>
        <div className="space-y-1">
          <h2 className="text-headline-sm font-headline-sm text-on-surface font-bold">
            Không tìm thấy từ vựng phù hợp
          </h2>
          <p className="text-body-md text-on-surface-variant max-w-md mx-auto">
            {isSentenceLike
              ? 'Ô tra từ điển hiện chỉ tìm từng từ đơn. Bạn có thể chuyển câu vừa nhập sang trang Dịch câu & Đoạn văn.'
              : 'Vui lòng kiểm tra lại chính tả hoặc thử tìm kiếm bằng chữ Hán, Hiragana, Romaji hoặc nghĩa tiếng Việt.'}
          </p>
        </div>
        {(isSentenceLike || queryKanji.length > 0) && (
          <div className="pt-2 flex flex-wrap justify-center gap-2">
            {isSentenceLike && (
              <Link
                to={buildTranslateBridgePath(searchQuery)}
                className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-secondary hover:bg-secondary/90 text-on-secondary text-label-md font-semibold transition-colors"
              >
                <Icon name="g_translate" className="text-lg" />
                <span>Dịch câu này tại trang Dịch câu &amp; Đoạn văn</span>
              </Link>
            )}
            {queryKanji.map((ch) => (
              <Link
                key={ch}
                to={`/kanji?char=${encodeURIComponent(ch)}`}
                className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-label-md font-semibold transition-colors"
              >
                <Icon name="draw" className="text-lg" />
                <span>Tra cứu &amp; lưu chữ Hán 「{ch}」 tại trang Kanji</span>
              </Link>
            ))}
          </div>
        )}
      </article>
    );
  }

  const {
    kanji = '',
    hiragana = '',
    romaji = '',
    hanViet = '',
    pitchAccent = null,
    jlptLevel = 'N5',
    partOfSpeech = 'Từ vựng',
    primaryMeaning = '',
    detailedMeaning = '',
    senses = [],
    furiganaSegments = [],
    kanjiBreakdown = [],
    examples = [],
    synonyms = [],
  } = word;
  const { alternativeForms, alternativeReadings } = extractAlternativeVariants(word);
  const conjugationData = buildWordConjugations(word);

  return (
    <article className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm relative">
      {detailError && (
        <div className="mb-space-md px-space-md py-2.5 rounded-lg bg-error-container/30 border border-error/30 text-error text-body-sm flex flex-wrap items-center justify-between gap-2">
          <div className="flex items-center gap-2">
            <Icon name="warning" className="text-base shrink-0" />
            <span>{detailError}</span>
          </div>
          {typeof (onRetryDetail || onRetry) === 'function' && (
            <button
              type="button"
              onClick={onRetryDetail || onRetry}
              className="inline-flex items-center gap-1 px-2.5 py-1 rounded bg-surface-container-lowest border border-error/30 text-error font-semibold hover:bg-error-container/40 transition-colors cursor-pointer"
            >
              <Icon name="refresh" className="text-sm" />
              <span>Tải lại chi tiết</span>
            </button>
          )}
        </div>
      )}

      {/* Subtle Japanese Watermark Kanji in Corner */}
      <div className="absolute inset-0 overflow-hidden rounded-xl pointer-events-none select-none">
        <div className="absolute -right-6 -bottom-8 opacity-5 font-kanji-headline text-[130px] text-on-surface">
          {kanji || hiragana}
        </div>
      </div>

      {/* Header & Kanji Meta */}
      <div className="flex flex-col md:flex-row md:items-start justify-between gap-space-md border-b border-surface-container-high pb-space-lg">
        <div>
          {/* Big Kanji Display with Furigana */}
          <div className="flex items-baseline space-x-space-md">
            <h1 className="font-kanji-headline text-kanji-headline text-on-surface tracking-wide">
              {furiganaSegments && furiganaSegments.length > 0 ? (
                furiganaSegments.map((seg, idx) => (
                  <ruby key={idx} className="mr-0.5">
                    {seg.ruby}
                    {seg.rt && <rt>{seg.rt}</rt>}
                  </ruby>
                ))
              ) : (
                <ruby>
                  {kanji}
                  {hiragana && <rt>{hiragana}</rt>}
                </ruby>
              )}
            </h1>
            {/* Native Audio Pronunciation Button */}
            <button
              type="button"
              onClick={() => handleSpeak(kanji || hiragana)}
              className="w-10 h-10 rounded-full bg-surface-container-low hover:bg-primary-fixed border border-outline-variant text-primary flex items-center justify-center transition-transform active:scale-95 shadow-xs"
              title="Phát âm chuẩn Tokyo"
            >
              <Icon name="volume_up" className="text-2xl" />
            </button>
          </div>

          {/* Sub-readings: Romaji, Hán Việt, Pitch Accent */}
          <div className="flex flex-wrap items-center gap-space-md mt-2 text-body-sm font-body-sm text-on-surface-variant">
            {romaji && (
              <span className="bg-surface-container px-2.5 py-0.5 rounded text-on-surface font-medium">
                Romaji: <strong className="text-primary">{romaji}</strong>
              </span>
            )}
            {hanViet && (
              <span className="bg-surface-container px-2.5 py-0.5 rounded text-on-surface font-medium">
                Hán Việt: <strong className="text-on-surface">{hanViet}</strong>
              </span>
            )}
            {pitchAccent && (
              <span className="flex items-center space-x-1 text-label-sm font-label-sm text-secondary">
                <Icon name="graphic_eq" className="text-base" />
                <span>Âm điệu: {pitchAccent}</span>
              </span>
            )}
          </div>

          {(alternativeForms.length > 0 || alternativeReadings.length > 0) && (
            <div className="mt-3 space-y-1.5 text-body-sm">
              {alternativeForms.length > 0 && (
                <div className="flex flex-wrap items-center gap-1.5">
                  <span className="text-label-sm font-semibold text-on-surface-variant">
                    Cách viết khác:
                  </span>
                  {alternativeForms.map((item) => (
                    <span
                      key={item.writtenForm}
                      className="px-2 py-0.5 rounded bg-surface-container-low border border-surface-container-high font-kanji-headline text-on-surface font-medium"
                    >
                      {item.writtenForm}
                    </span>
                  ))}
                </div>
              )}

              {alternativeReadings.length > 0 && (
                <div className="flex flex-wrap items-center gap-1.5">
                  <span className="text-label-sm font-semibold text-on-surface-variant">
                    Cách đọc khác:
                  </span>
                  {alternativeReadings.map((item) => (
                    <span
                      key={item.reading}
                      className="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded bg-surface-container-low border border-surface-container-high text-on-surface"
                    >
                      <span className="font-medium text-primary">{item.reading}</span>
                      {item.romaji && (
                        <span className="text-label-sm text-outline italic">({item.romaji})</span>
                      )}
                      {item.pitchAccent && (
                        <span className="text-[11px] text-secondary font-medium">
                          • {item.pitchAccent}
                        </span>
                      )}
                      <button
                        type="button"
                        onClick={() => handleSpeak(item.reading)}
                        className="p-0.5 rounded-full text-secondary hover:text-primary hover:bg-primary-fixed/40 transition-colors cursor-pointer"
                        title={`Nghe cách đọc ${item.reading}`}
                        aria-label={`Nghe cách đọc ${item.reading}`}
                      >
                        <Icon name="volume_up" className="text-sm" />
                      </button>
                    </span>
                  ))}
                </div>
              )}
            </div>
          )}
        </div>

        {/* Primary CTAs & Deck selector */}
        <div className="flex flex-col items-start md:items-end space-y-space-sm shrink-0">
          <div className="flex items-center space-x-2">
            {jlptLevel && (
              <span className="bg-surface-container-highest text-on-surface px-2.5 py-1 rounded text-label-sm font-label-sm font-bold">
                {jlptLevel}
              </span>
            )}
            {partOfSpeech && (
              <span className="bg-secondary-fixed text-on-secondary-fixed-variant px-2.5 py-1 rounded text-label-sm font-label-sm font-bold">
                {partOfSpeech}
              </span>
            )}
          </div>

          {/* Add to Flashcard Control */}
          <AddToFlashcardControl word={word} />
        </div>
      </div>

      {/* Meaning & Vietnamese Definition */}
      <div className="py-space-md space-y-space-sm">
        <div className="flex items-center justify-between">
          <h2 className="text-label-md font-label-md text-primary font-bold uppercase tracking-wider flex items-center space-x-1.5">
            <Icon name="menu_book" className="text-lg" />
            <span>Ý nghĩa &amp; Định nghĩa chi tiết</span>
          </h2>
          {senses && senses.length > 1 && (
            <span className="bg-primary/10 text-primary border border-primary/20 px-2.5 py-0.5 rounded-full text-label-sm font-bold flex items-center gap-1">
              <Icon name="auto_stories" className="text-sm" />
              <span>{senses.length} nét nghĩa</span>
            </span>
          )}
        </div>

        {senses && senses.length > 0 ? (
          <div className="space-y-3">
            {senses.map((sense, index) => {
              const order = sense.senseOrder || index + 1;
              const hasEnglish = sense.englishGlosses && sense.englishGlosses.length > 0;
              return (
                <div
                  key={index}
                  className="p-space-md bg-surface-container-low rounded-xl border border-surface-container-high hover:border-primary/40 transition-colors space-y-1.5"
                >
                  <div className="flex items-center gap-2 flex-wrap">
                    <span className="w-6 h-6 rounded-full bg-primary text-on-primary flex items-center justify-center text-xs font-bold shrink-0">
                      {order}
                    </span>
                    {sense.partOfSpeech && (
                      <span className="bg-secondary-fixed text-on-secondary-fixed-variant px-2 py-0.5 rounded text-[11px] font-bold">
                        {sense.partOfSpeech}
                      </span>
                    )}
                    <h3 className="text-title-md font-bold text-on-surface leading-snug">
                      {sense.meaning || primaryMeaning}
                    </h3>
                  </div>

                  {sense.detailedMeaning && sense.detailedMeaning !== sense.meaning && (
                    <p className="text-body-md font-body-md text-on-surface-variant pl-8 leading-normal">
                      {sense.detailedMeaning}
                    </p>
                  )}

                  {hasEnglish && (
                    <div className="pl-8 pt-0.5 flex items-center gap-1.5 text-body-sm text-outline">
                      <Icon name="language" className="text-sm shrink-0" />
                      <span className="italic">
                        Tiếng Anh: {sense.englishGlosses.join(', ')}
                      </span>
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        ) : (
          <div className="p-space-md bg-surface-container-low rounded-lg border-l-4 border-primary">
            <p className="text-headline-sm font-headline-sm text-on-surface font-semibold leading-relaxed">
              {primaryMeaning || 'Đang cập nhật định nghĩa...'}
            </p>
            {detailedMeaning && (
              <p className="text-body-md font-body-md text-on-surface-variant mt-1 leading-normal">
                {detailedMeaning}
              </p>
            )}
          </div>
        )}
      </div>

      {/* KANJI BREAKDOWN SECTION */}
      {kanjiBreakdown && kanjiBreakdown.length > 0 && (
        <div className="pt-space-md border-t border-surface-container-high">
          <h3 className="text-label-md font-label-md text-secondary font-bold mb-space-md flex items-center space-x-1.5">
            <Icon name="draw" className="text-lg" />
            <span>Phân tích cấu tạo chữ Hán (Hán tự cấu thành)</span>
          </h3>
          <div className="grid grid-cols-1 md:grid-cols-3 gap-space-md">
            {kanjiBreakdown.map((kanjiItem) => (
              <KanjiCard
                key={kanjiItem.character}
                id={kanjiItem.id}
                character={kanjiItem.character}
                strokeCount={kanjiItem.strokeCount}
                jlptLevel={kanjiItem.jlptLevel}
                hanViet={kanjiItem.hanViet}
                onReadings={kanjiItem.onReadings}
                kunReadings={kanjiItem.kunReadings}
                meaning={kanjiItem.meaning}
                pendingEnrichment={Boolean(kanjiItem.pendingEnrichment)}
              />
            ))}
          </div>
        </div>
      )}

      {/* EXAMPLE SENTENCES WITH FURIGANA & AUDIO */}
      {examples && examples.length > 0 && (
        <div className="mt-space-lg pt-space-md border-t border-surface-container-high">
          <div className="flex flex-wrap items-center justify-between gap-2 mb-space-md">
            <h3 className="text-label-md font-label-md text-primary font-bold flex items-center space-x-1.5">
              <Icon name="format_quote" className="text-lg" />
              <span>Ví dụ thực tế trong ngữ cảnh (例文)</span>
            </h3>
            {examples.some((ex) => Array.isArray(ex.furiganaSegments) && ex.furiganaSegments.length > 0) && (
              <button
                type="button"
                onClick={() => setShowExampleFurigana((prev) => !prev)}
                className={`inline-flex items-center gap-1 px-2.5 py-1 rounded-full border text-label-sm font-semibold transition-colors cursor-pointer ${
                  showExampleFurigana
                    ? 'bg-primary-fixed/40 border-primary/40 text-primary'
                    : 'bg-surface-container-low border-surface-container-high text-on-surface-variant'
                }`}
              >
                <Icon name="translate" className="text-sm" />
                <span>Furigana: {showExampleFurigana ? 'Bật' : 'Tắt'}</span>
              </button>
            )}
          </div>
          <div className="space-y-space-md">
            {examples.map((ex) => {
              const hasFurigana = Array.isArray(ex.furiganaSegments) && ex.furiganaSegments.length > 0;
              return (
                <div
                  key={ex.id || ex.japaneseText}
                  className="p-space-md bg-surface-container-lowest border border-surface-container-high rounded-xl hover:border-outline-variant transition-colors"
                >
                  <div className="flex items-start justify-between gap-space-sm">
                    <div className="space-y-1">
                      <div className="text-body-lg font-body-lg text-on-surface font-medium leading-[2.1]">
                        {hasFurigana ? (
                          ex.furiganaSegments.map((seg, segIdx) => (
                            <ruby key={segIdx}>
                              {seg.ruby}
                              {showExampleFurigana && seg.rt && (
                                <rt className="text-[0.62em] text-on-surface-variant font-normal select-none">
                                  {seg.rt}
                                </rt>
                              )}
                            </ruby>
                          ))
                        ) : (
                          ex.japaneseText
                        )}
                      </div>
                      {!hasFurigana && ex.reading && ex.reading !== ex.japaneseText && (
                        <p className="text-body-sm font-body-sm text-outline font-medium">
                          {ex.reading}
                        </p>
                      )}
                      <p className="text-body-md font-body-md text-on-surface-variant font-medium">
                        {ex.translation}
                      </p>
                    </div>
                    <button
                      type="button"
                      onClick={() => handleSpeak(ex.japaneseText)}
                      className="shrink-0 p-2 text-secondary hover:text-primary hover:bg-surface-container rounded-lg transition-colors cursor-pointer"
                      title="Nghe câu ví dụ"
                    >
                      <Icon name="volume_up" className="text-xl" />
                    </button>
                  </div>
                  {(ex.context || ex.level) && (
                    <div className="mt-2 flex items-center space-x-2 text-label-sm font-label-sm text-outline">
                      {ex.context && (
                        <span className="bg-surface-container-low px-2 py-0.5 rounded">
                          Ngữ cảnh: {ex.context}
                        </span>
                      )}
                      {ex.context && ex.level && <span>•</span>}
                      {ex.level && <span>Trình độ: {ex.level}</span>}
                    </div>
                  )}
                </div>
              );
            })}
          </div>
        </div>
      )}

      {/* CONJUGATION TABLE SECTION (VERBS & ADJECTIVES) */}
      {conjugationData && (
        <div className="mt-space-lg pt-space-md border-t border-surface-container-high">
          <div className="flex flex-wrap items-center justify-between gap-2">
            <button
              type="button"
              onClick={() => setShowConjugations((prev) => !prev)}
              aria-expanded={showConjugations}
              className="inline-flex items-center gap-2 text-label-md font-label-md text-primary font-bold hover:underline cursor-pointer"
            >
              <Icon name="table_chart" className="text-lg" />
              <span>Bảng chia thể ({conjugationData.categoryLabel})</span>
              <Icon
                name={showConjugations ? 'expand_less' : 'expand_more'}
                className="text-lg"
              />
            </button>
            <span className="text-label-sm text-on-surface-variant">
              Thể gốc: <strong className="text-on-surface">{conjugationData.baseWord}</strong>
            </span>
          </div>

          {showConjugations && (
            <div className="mt-space-sm grid grid-cols-1 sm:grid-cols-2 gap-2">
              {conjugationData.forms.map((item) => (
                <div
                  key={item.key}
                  className="p-2.5 rounded-lg border border-surface-container-high bg-surface-container-low flex items-center justify-between gap-2"
                >
                  <div className="min-w-0">
                    <div className="flex items-center gap-1.5 text-label-sm text-on-surface-variant">
                      <span className="font-semibold text-on-surface">{item.label}</span>
                      <span className="text-[11px] text-outline">({item.jpLabel})</span>
                    </div>
                    <div className="flex items-baseline gap-2 mt-0.5 flex-wrap">
                      <span className="font-kanji-headline text-base font-bold text-primary">
                        {item.surface}
                      </span>
                      {item.reading && item.reading !== item.surface && (
                        <span className="text-body-sm text-on-surface-variant">
                          【{item.reading}】
                        </span>
                      )}
                    </div>
                  </div>
                  <button
                    type="button"
                    onClick={() => handleSpeak(item.surface || item.reading)}
                    className="p-1.5 rounded-lg text-secondary hover:text-primary hover:bg-surface-container transition-colors shrink-0 cursor-pointer"
                    title={`Nghe ${item.surface}`}
                    aria-label={`Nghe ${item.surface}`}
                  >
                    <Icon name="volume_up" className="text-lg" />
                  </button>
                </div>
              ))}
            </div>
          )}
        </div>
      )}

      {/* RELATED SYNONYMS & GRAMMAR SECTION */}
      {synonyms && synonyms.length > 0 && (
        <div className="mt-space-lg pt-space-md border-t border-surface-container-high">
          <h3 className="text-label-md font-label-md text-secondary font-bold mb-space-sm flex items-center space-x-1.5">
            <Icon name="hub" className="text-lg" />
            <span>Từ đồng nghĩa &amp; Mẫu ngữ pháp liên quan</span>
          </h3>
          <div className="flex flex-wrap gap-space-sm">
            {synonyms.map((item, idx) => {
              const targetPath = resolveSynonymSearchTarget(item);
              if (targetPath) {
                return (
                  <Link
                    key={idx}
                    to={targetPath}
                    className="p-2.5 rounded-lg border border-surface-container-high bg-surface-bright hover:border-primary/50 hover:bg-surface-container-low flex items-center space-x-2 transition-colors group"
                    title={`Tra cứu "${item.word}"`}
                  >
                    <span className="font-bold text-primary group-hover:underline">
                      {item.word}
                    </span>
                    <span className="text-label-sm font-label-sm text-on-surface-variant">
                      {item.meaning}
                    </span>
                    <Icon
                      name="search"
                      className="text-sm text-outline group-hover:text-primary transition-colors"
                    />
                  </Link>
                );
              }
              return (
                <div
                  key={idx}
                  className="p-2.5 rounded-lg border border-surface-container-high bg-surface-bright flex items-center space-x-2"
                >
                  <span
                    className={`font-bold ${
                      item.type === 'grammar' ? 'text-secondary' : 'text-primary'
                    }`}
                  >
                    {item.word}
                  </span>
                  <span className="text-label-sm font-label-sm text-on-surface-variant">
                    {item.meaning}
                  </span>
                </div>
              );
            })}
          </div>
        </div>
      )}
    </article>
  );
}
