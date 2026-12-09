import { useEffect, useRef, useState } from 'react';
import { useSearchParams } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import DictionaryModeTabs from '../components/dictionary/DictionaryModeTabs.jsx';
import BilingualSentenceView from '../components/translation/BilingualSentenceView.jsx';
import ParticlesAnalysisBox from '../components/translation/ParticlesAnalysisBox.jsx';
import TokenLookupDrawer from '../components/translation/TokenLookupDrawer.jsx';
import useTranslation from '../hooks/useTranslation.js';
import { MAX_TRANSLATE_LENGTH } from '../services/translationService.js';
import { detectTranslateSourceLang } from '../utils/dictionaryQueryHelpers.js';
import { speakJapanese } from '../utils/speech.js';

const SAMPLE_PARAGRAPHS = [
  {
    label: 'Văn học / Thiên nhiên',
    sourceLang: 'ja',
    text: '森を散策すると、心地よい木漏れ日が降り注ぐ。小鳥の声を聞きながら、静かな時間を過ごした。',
  },
  {
    label: 'Hội thoại đời sống',
    sourceLang: 'ja',
    text: '明日の会議は午前十時から始まります。資料を準備しておいてくださいね。',
  },
  {
    label: 'Việt → Nhật',
    sourceLang: 'vi',
    text: 'Hôm nay thời tiết rất đẹp. Tôi muốn đi dạo trong công viên và uống cà phê cùng bạn.',
  },
];

export default function TranslatePage() {
  const {
    sourceLang,
    targetLang,
    inputText,
    setInputText,
    result,
    isLoading,
    error,
    showFurigana,
    setShowFurigana,
    viewMode,
    setViewMode,
    hoveredSentenceIdx,
    setHoveredSentenceIdx,
    selectedToken,
    setSelectedToken,
    historyItems,
    swapLanguages,
    translate,
    clearAll,
    clearHistory,
    loadFromHistory,
  } = useTranslation();

  const [copied, setCopied] = useState(false);
  const [speechRate, setSpeechRate] = useState(0.85);
  const [searchParams] = useSearchParams();
  const lastAutoTranslatedKeyRef = useRef('');

  useEffect(() => {
    const rawText = searchParams.get('text') || '';
    const trimmed = rawText.trim();
    if (!trimmed) {
      return;
    }

    const rawSl = searchParams.get('sl');
    const resolvedSource =
      rawSl === 'ja' || rawSl === 'vi' ? rawSl : detectTranslateSourceLang(trimmed);
    const resolvedTarget = resolvedSource === 'ja' ? 'vi' : 'ja';
    const bridgeKey = `${resolvedSource}|${trimmed}`;

    if (lastAutoTranslatedKeyRef.current === bridgeKey) {
      return;
    }

    lastAutoTranslatedKeyRef.current = bridgeKey;
    setInputText(trimmed);
    translate(trimmed, {
      sourceLang: resolvedSource,
      targetLang: resolvedTarget,
    });
  }, [searchParams, setInputText, translate]);

  const handleSubmit = (event) => {
    event.preventDefault();
    translate();
  };

  const handleCopyResult = async () => {
    if (!result?.translatedText) {
      return;
    }
    try {
      await navigator.clipboard?.writeText(result.translatedText);
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    } catch {
      setCopied(false);
    }
  };

  const handleSpeakJapanese = () => {
    if (!result) {
      return;
    }
    const jpText = result.sourceLang === 'ja' ? result.sourceText : result.translatedText;
    speakJapanese(jpText, { rate: speechRate });
  };

  const handleSampleClick = (sample) => {
    if (sample.sourceLang !== sourceLang) {
      swapLanguages();
    }
    setInputText(sample.text);
  };

  const charCount = inputText.length;
  const isOverLimit = charCount > MAX_TRANSLATE_LENGTH;

  return (
    <div className="space-y-space-lg">
      {/* Page Header */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-space-lg shadow-sm space-y-space-md">
        <div className="flex flex-wrap items-center justify-between gap-space-sm">
          <DictionaryModeTabs activeTab="translate" />
        </div>

        <div className="flex flex-col md:flex-row md:items-center justify-between gap-space-md">
          <div className="space-y-1">
            <div className="flex items-center space-x-2">
              <Icon name="g_translate" className="text-2xl text-primary" />
              <h1 className="text-headline-md font-headline-md font-bold text-on-surface">
                Dịch câu &amp; đoạn văn Nhật – Việt
              </h1>
            </div>
            <p className="text-body-sm text-on-surface-variant">
              Dịch nhanh bằng NMT kết hợp tách từ Kuromoji: xem Furigana, đối chiếu từng câu và bấm trực tiếp vào từ để tra từ điển hoặc lưu Flashcard.
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-2">
            {SAMPLE_PARAGRAPHS.map((sample) => (
              <button
                key={sample.label}
                type="button"
                onClick={() => handleSampleClick(sample)}
                className="px-3 py-1.5 rounded-lg bg-surface-container-low hover:bg-primary-fixed/50 border border-outline-variant text-label-sm font-semibold text-on-surface hover:text-primary transition-colors cursor-pointer"
              >
                Mẫu: {sample.label}
              </button>
            ))}
          </div>
        </div>
      </section>

      {/* Input & Controls Card */}
      <form
        onSubmit={handleSubmit}
        className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-space-lg shadow-sm space-y-space-md"
      >
        {/* Top Control Bar */}
        <div className="flex flex-wrap items-center justify-between gap-3 border-b border-surface-container-high pb-space-sm">
          {/* Language Direction */}
          <div className="flex items-center space-x-2">
            <span className="px-3 py-1 rounded-lg bg-primary-fixed text-primary text-label-md font-bold">
              {sourceLang === 'ja' ? 'Tiếng Nhật' : 'Tiếng Việt'}
            </span>
            <button
              type="button"
              onClick={swapLanguages}
              className="p-2 rounded-lg bg-surface-container-low hover:bg-surface-container border border-outline-variant text-secondary hover:text-primary transition-colors cursor-pointer"
              title="Đổi chiều ngôn ngữ"
            >
              <Icon name="sync_alt" className="text-lg" />
            </button>
            <span className="px-3 py-1 rounded-lg bg-secondary-fixed text-on-secondary-fixed-variant text-label-md font-bold">
              {targetLang === 'vi' ? 'Tiếng Việt' : 'Tiếng Nhật'}
            </span>
          </div>

          {/* Reading / Display Options */}
          <div className="flex flex-wrap items-center gap-2">
            <button
              type="button"
              onClick={() => setShowFurigana((prev) => !prev)}
              className={`px-3 py-1.5 rounded-lg border text-label-sm font-semibold transition-colors cursor-pointer ${
                showFurigana
                  ? 'bg-primary-fixed/70 border-primary/40 text-primary'
                  : 'bg-surface-container-low border-outline-variant text-on-surface-variant'
              }`}
            >
              Furigana: {showFurigana ? 'Bật' : 'Tắt'}
            </button>

            <div className="inline-flex rounded-lg border border-outline-variant overflow-hidden bg-surface-container-low">
              <button
                type="button"
                onClick={() => setViewMode('split')}
                className={`px-3 py-1.5 text-label-sm font-semibold transition-colors cursor-pointer ${
                  viewMode === 'split'
                    ? 'bg-primary text-on-primary'
                    : 'text-on-surface-variant hover:text-primary'
                }`}
              >
                Song song
              </button>
              <button
                type="button"
                onClick={() => setViewMode('interlinear')}
                className={`px-3 py-1.5 text-label-sm font-semibold transition-colors cursor-pointer ${
                  viewMode === 'interlinear'
                    ? 'bg-primary text-on-primary'
                    : 'text-on-surface-variant hover:text-primary'
                }`}
              >
                Xen kẽ từng câu
              </button>
            </div>
          </div>
        </div>

        {/* Textarea Input */}
        <div className="space-y-2">
          <textarea
            rows={5}
            value={inputText}
            onChange={(e) => setInputText(e.target.value)}
            placeholder={
              sourceLang === 'ja'
                ? 'Nhập câu hoặc dán đoạn văn tiếng Nhật tại đây...'
                : 'Nhập câu hoặc đoạn văn tiếng Việt để dịch sang tiếng Nhật...'
            }
            className="w-full p-space-md rounded-xl bg-surface-container-low border border-surface-container-high focus:border-primary focus:ring-2 focus:ring-primary/20 text-body-lg text-on-surface placeholder:text-outline resize-y outline-none transition-all"
          />

          <div className="flex flex-wrap items-center justify-between gap-2 text-label-sm">
            <div className="flex items-center gap-3">
              <span className={isOverLimit ? 'text-error font-bold' : 'text-outline'}>
                {charCount} / {MAX_TRANSLATE_LENGTH} ký tự
              </span>
              {inputText && (
                <button
                  type="button"
                  onClick={clearAll}
                  className="text-outline hover:text-error font-medium cursor-pointer"
                >
                  Xóa nội dung
                </button>
              )}
            </div>

            <div className="flex items-center gap-2">
              <span className="text-xs text-outline hidden sm:inline">
                Chế độ: Tiêu chuẩn (Google NMT)
              </span>
              <button
                type="submit"
                disabled={isLoading || !inputText.trim() || isOverLimit}
                className="px-5 py-2.5 rounded-xl bg-primary hover:bg-primary-container disabled:opacity-50 disabled:cursor-not-allowed text-on-primary font-semibold text-label-md flex items-center space-x-2 shadow-sm transition-colors cursor-pointer"
              >
                <Icon name={isLoading ? 'hourglass_top' : 'translate'} className="text-lg" />
                <span>{isLoading ? 'Đang dịch...' : 'Dịch câu / đoạn văn'}</span>
              </button>
            </div>
          </div>
        </div>

        {error && (
          <div className="p-3 rounded-xl bg-error-container/50 border border-error/40 text-error text-body-sm font-medium flex items-center space-x-2">
            <Icon name="error_outline" className="text-lg shrink-0" />
            <span>{error}</span>
          </div>
        )}
      </form>

      {/* Translation Results Section */}
      {result && (
        <section className="space-y-space-lg">
          {/* Action Summary Bar */}
          <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl px-space-md py-3 flex flex-wrap items-center justify-between gap-3 shadow-xs">
            <div className="flex items-center gap-2 text-label-sm text-on-surface-variant">
              <Icon name="check_circle" className="text-lg text-primary" />
              <span>
                Đã dịch <strong>{result.sentences?.length || 1}</strong> câu • Di chuột lên từng câu để đối chiếu song ngữ
              </span>
            </div>

            <div className="flex flex-wrap items-center gap-2">
              <div className="inline-flex items-center rounded-lg border border-outline-variant bg-surface-container-low px-2 py-1 text-label-sm">
                <button
                  type="button"
                  onClick={handleSpeakJapanese}
                  className="flex items-center space-x-1 text-primary font-semibold hover:opacity-80 cursor-pointer pr-2 border-r border-outline-variant"
                  title="Phát âm toàn bộ phần tiếng Nhật"
                >
                  <Icon name="volume_up" className="text-base" />
                  <span>Nghe tiếng Nhật</span>
                </button>
                <button
                  type="button"
                  onClick={() => setSpeechRate((r) => (r === 0.85 ? 0.65 : 0.85))}
                  className="pl-2 text-on-surface-variant hover:text-primary font-medium cursor-pointer"
                  title="Đổi tốc độ đọc"
                >
                  {speechRate === 0.85 ? '1.0x' : '0.75x'}
                </button>
              </div>

              <button
                type="button"
                onClick={handleCopyResult}
                className="px-3 py-1.5 rounded-lg border border-outline-variant bg-surface-container-low hover:bg-surface-container text-label-sm font-semibold text-on-surface flex items-center space-x-1 cursor-pointer"
              >
                <Icon name="content_copy" className="text-base" />
                <span>{copied ? 'Đã sao chép' : 'Sao chép bản dịch'}</span>
              </button>
            </div>
          </div>

          {/* Main Grid: Bilingual Breakdown + Token Lookup Drawer */}
          <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-lg items-start">
            <div className={`${selectedToken ? 'lg:col-span-8' : 'lg:col-span-12'} space-y-space-lg`}>
              <BilingualSentenceView
                result={result}
                viewMode={viewMode}
                showFurigana={showFurigana}
                hoveredSentenceIdx={hoveredSentenceIdx}
                onHoverSentence={setHoveredSentenceIdx}
                selectedToken={selectedToken}
                onSelectToken={setSelectedToken}
              />

              <ParticlesAnalysisBox keyParticles={result.keyParticles} />
            </div>

            {selectedToken && (
              <div className="lg:col-span-4 lg:sticky lg:top-20">
                <TokenLookupDrawer
                  token={selectedToken}
                  onClose={() => setSelectedToken(null)}
                />
              </div>
            )}
          </div>
        </section>
      )}

      {/* Recent Translation History */}
      {historyItems.length > 0 && (
        <section className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-space-md shadow-sm space-y-space-sm">
          <div className="flex items-center justify-between">
            <div className="flex items-center space-x-2">
              <Icon name="history" className="text-lg text-primary" />
              <h2 className="text-label-lg font-bold text-on-surface">Lịch sử dịch gần đây</h2>
            </div>
            <button
              type="button"
              onClick={clearHistory}
              className="text-label-sm text-outline hover:text-error cursor-pointer"
            >
              Xóa lịch sử
            </button>
          </div>
          <div className="grid grid-cols-1 md:grid-cols-2 gap-2.5">
            {historyItems.map((item) => (
              <button
                key={item.id}
                type="button"
                onClick={() => loadFromHistory(item)}
                className="text-left p-3 rounded-xl bg-surface-container-low hover:bg-surface-container border border-surface-container-high transition-colors cursor-pointer space-y-1"
              >
                <div className="flex items-center justify-between text-xs text-outline">
                  <span className="font-bold text-secondary uppercase">
                    {item.sourceLang} → {item.targetLang}
                  </span>
                </div>
                <p className="text-body-sm font-semibold text-on-surface line-clamp-1">
                  {item.sourceText}
                </p>
                <p className="text-body-sm text-on-surface-variant line-clamp-1">
                  {item.translatedText}
                </p>
              </button>
            ))}
          </div>
        </section>
      )}
    </div>
  );
}

