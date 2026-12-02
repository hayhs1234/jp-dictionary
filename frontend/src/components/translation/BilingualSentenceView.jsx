import Icon from '../common/Icon.jsx';
import InteractiveJapaneseSentence from './InteractiveJapaneseSentence.jsx';
import { speakJapanese } from '../../utils/speech.js';

export default function BilingualSentenceView({
  result,
  viewMode = 'split',
  showFurigana = true,
  hoveredSentenceIdx,
  onHoverSentence,
  selectedToken,
  onSelectToken,
}) {
  const sentences = result?.sentences || [];
  const isSourceJapanese = result?.sourceLang === 'ja';

  if (sentences.length === 0) {
    return null;
  }

  const renderJapaneseBlock = (sentence) => (
    <InteractiveJapaneseSentence
      tokens={sentence.tokens}
      fallbackText={isSourceJapanese ? sentence.sourceText : sentence.translatedText}
      showFurigana={showFurigana}
      selectedToken={selectedToken}
      onSelectToken={(token) => onSelectToken?.({ ...token, sentenceContext: sentence })}
    />
  );

  if (viewMode === 'interlinear') {
    return (
      <div className="space-y-3">
        {sentences.map((sentence) => {
          const isHovered = hoveredSentenceIdx === sentence.index;
          return (
            <div
              key={sentence.index}
              onMouseEnter={() => onHoverSentence?.(sentence.index)}
              onMouseLeave={() => onHoverSentence?.(null)}
              className={`p-space-md rounded-xl border transition-colors ${
                isHovered
                  ? 'bg-primary-fixed/20 border-primary/40'
                  : 'bg-surface-container-lowest border-surface-container-high'
              }`}
            >
              <div className="flex items-start justify-between gap-3">
                <div className="flex-1 text-body-lg text-on-surface">
                  {isSourceJapanese ? renderJapaneseBlock(sentence) : (
                    <p className="leading-relaxed">{sentence.sourceText}</p>
                  )}
                </div>
                <button
                  type="button"
                  onClick={() =>
                    speakJapanese(isSourceJapanese ? sentence.sourceText : sentence.translatedText)
                  }
                  className="p-1.5 rounded-lg text-on-surface-variant hover:text-primary hover:bg-surface-container-low transition-colors shrink-0"
                  title="Phát âm câu tiếng Nhật"
                >
                  <Icon name="volume_up" className="text-lg" />
                </button>
              </div>
              <div className="mt-2 pt-2 border-t border-surface-container-high/70 text-body-md text-on-surface-variant leading-relaxed">
                {isSourceJapanese ? (
                  <p>{sentence.translatedText}</p>
                ) : (
                  renderJapaneseBlock(sentence)
                )}
              </div>
            </div>
          );
        })}
      </div>
    );
  }

  // Split / Parallel column view with sentence-level hover alignment
  return (
    <div className="grid grid-cols-1 lg:grid-cols-2 gap-space-md">
      {/* Left: Source Sentences */}
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md space-y-2">
        <div className="flex items-center justify-between text-label-sm font-bold text-on-surface-variant pb-2 border-b border-surface-container-high">
          <span>{isSourceJapanese ? 'Văn bản tiếng Nhật (Bấm từ để tra)' : 'Văn bản tiếng Việt'}</span>
          <span className="text-outline font-normal">{sentences.length} câu</span>
        </div>
        <div className="space-y-1.5">
          {sentences.map((sentence) => {
            const isHovered = hoveredSentenceIdx === sentence.index;
            return (
              <div
                key={`src-${sentence.index}`}
                onMouseEnter={() => onHoverSentence?.(sentence.index)}
                onMouseLeave={() => onHoverSentence?.(null)}
                className={`p-2 rounded-lg transition-colors flex items-start justify-between gap-2 ${
                  isHovered ? 'bg-primary-fixed/35' : 'hover:bg-surface-container-low/70'
                }`}
              >
                <div className="text-body-lg text-on-surface flex-1">
                  {isSourceJapanese ? renderJapaneseBlock(sentence) : (
                    <span className="leading-relaxed">{sentence.sourceText}</span>
                  )}
                </div>
                {isSourceJapanese && (
                  <button
                    type="button"
                    onClick={() => speakJapanese(sentence.sourceText)}
                    className="p-1 rounded text-outline hover:text-primary shrink-0"
                    title="Phát âm câu này"
                  >
                    <Icon name="volume_up" className="text-base" />
                  </button>
                )}
              </div>
            );
          })}
        </div>
      </div>

      {/* Right: Target Sentences */}
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md space-y-2">
        <div className="flex items-center justify-between text-label-sm font-bold text-on-surface-variant pb-2 border-b border-surface-container-high">
          <span>{isSourceJapanese ? 'Bản dịch tiếng Việt' : 'Bản dịch tiếng Nhật (Bấm từ để tra)'}</span>
          {result?.cached && (
            <span className="text-xs px-2 py-0.5 rounded bg-surface-container text-secondary font-semibold">
              Từ bộ nhớ đệm
            </span>
          )}
        </div>
        <div className="space-y-1.5">
          {sentences.map((sentence) => {
            const isHovered = hoveredSentenceIdx === sentence.index;
            return (
              <div
                key={`tgt-${sentence.index}`}
                onMouseEnter={() => onHoverSentence?.(sentence.index)}
                onMouseLeave={() => onHoverSentence?.(null)}
                className={`p-2 rounded-lg transition-colors flex items-start justify-between gap-2 ${
                  isHovered ? 'bg-primary-fixed/35' : 'hover:bg-surface-container-low/70'
                }`}
              >
                <div className="text-body-lg text-on-surface flex-1">
                  {isSourceJapanese ? (
                    <span className="leading-relaxed">{sentence.translatedText}</span>
                  ) : (
                    renderJapaneseBlock(sentence)
                  )}
                </div>
                {!isSourceJapanese && (
                  <button
                    type="button"
                    onClick={() => speakJapanese(sentence.translatedText)}
                    className="p-1 rounded text-outline hover:text-primary shrink-0"
                    title="Phát âm câu này"
                  >
                    <Icon name="volume_up" className="text-base" />
                  </button>
                )}
              </div>
            );
          })}
        </div>
      </div>
    </div>
  );
}

