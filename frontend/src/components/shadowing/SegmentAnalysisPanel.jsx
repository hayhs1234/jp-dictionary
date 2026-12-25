import { useEffect, useState } from 'react';
import Icon from '../common/Icon.jsx';
import InteractiveJapaneseSentence from '../translation/InteractiveJapaneseSentence.jsx';
import ParticlesAnalysisBox from '../translation/ParticlesAnalysisBox.jsx';
import { tokensToRomaji } from '../../utils/shadowingHelpers.js';

export default function SegmentAnalysisPanel({
  analysis,
  isLoading,
  error,
  showFurigana,
  showRomaji,
  selectedToken,
  onSelectToken,
  onRetry,
}) {
  const [showPosList, setShowPosList] = useState(false);

  useEffect(() => {
    setShowPosList(false);
  }, [analysis?.segmentId]);

  if (isLoading) {
    return (
      <div className="mt-2 p-3 rounded-xl bg-surface-container-low border border-surface-container-high space-y-2 animate-pulse">
        <div className="h-4 w-2/3 bg-surface-container rounded" />
        <div className="h-3 w-1/2 bg-surface-container rounded" />
      </div>
    );
  }

  if (error) {
    return (
      <div
        onClick={(e) => e.stopPropagation()}
        className="mt-2 p-3 rounded-xl bg-error-container/50 border border-error/30 text-body-sm text-on-error-container flex flex-wrap items-center justify-between gap-2"
      >
        <span className="min-w-0 flex-1">{error}</span>
        {typeof onRetry === 'function' && (
          <button
            type="button"
            onClick={onRetry}
            className="shrink-0 inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-surface-container-lowest border border-error/30 text-error hover:bg-error-container/60 text-label-sm font-semibold transition-colors cursor-pointer"
          >
            <Icon name="refresh" className="text-base" />
            <span>Thử lại</span>
          </button>
        )}
      </div>
    );
  }

  if (!analysis) {
    return null;
  }

  const romaji = tokensToRomaji(analysis.tokens);
  const wordTokens = (analysis.tokens || []).filter(
    (token) => token.partOfSpeech !== 'PUNCTUATION'
  );

  return (
    <div
      className="mt-2.5 p-3.5 rounded-xl bg-surface-container-low border border-primary/25 space-y-3"
      onClick={(e) => e.stopPropagation()}
    >
      <div className="space-y-1">
        <div className="flex items-center justify-between gap-2 text-label-sm text-outline">
          <span>Bấm vào từng từ để tra từ điển &amp; lưu Flashcard</span>
          <button
            type="button"
            onClick={() => setShowPosList((prev) => !prev)}
            className="text-primary font-semibold hover:underline inline-flex items-center gap-0.5"
          >
            <Icon name={showPosList ? 'expand_less' : 'expand_more'} className="text-base" />
            <span>{showPosList ? 'Ẩn từ loại' : 'Xem từ loại'}</span>
          </button>
        </div>
        <div className="text-body-lg text-on-surface bg-surface-container-lowest rounded-lg px-3 py-2 border border-surface-container-high">
          <InteractiveJapaneseSentence
            tokens={analysis.tokens}
            fallbackText={analysis.textJa}
            showFurigana={showFurigana}
            selectedToken={selectedToken}
            onSelectToken={onSelectToken}
          />
        </div>
        {showRomaji && romaji && (
          <p className="text-body-sm text-primary font-medium px-1">{romaji}</p>
        )}
      </div>

      {showPosList && wordTokens.length > 0 && (
        <div className="flex flex-wrap gap-1.5">
          {wordTokens.map((token, idx) => (
            <button
              key={`${token.surface}-${idx}`}
              type="button"
              onClick={() => onSelectToken?.({ ...token, _sentenceTokenIdx: idx })}
              className="px-2 py-1 rounded-lg bg-surface-container-lowest border border-surface-container-high hover:border-primary/40 text-left text-label-sm transition-colors"
            >
              <span className="font-bold text-on-surface">{token.surface}</span>
              {token.reading && token.reading !== token.surface && (
                <span className="text-on-surface-variant ml-1">({token.reading})</span>
              )}
              <span className="block text-[11px] text-outline">
                {token.partOfSpeechLabel || token.partOfSpeech}
              </span>
            </button>
          ))}
        </div>
      )}

      <ParticlesAnalysisBox keyParticles={analysis.keyParticles} />
    </div>
  );
}

