import { useEffect, useRef } from 'react';
import Icon from '../common/Icon.jsx';
import SegmentAnalysisPanel from './SegmentAnalysisPanel.jsx';
import { formatTimestamp, tokensToRomaji } from '../../utils/shadowingHelpers.js';

export default function TranscriptSegmentList({
  segments = [],
  activeIndex,
  showJapanese,
  showFurigana,
  showRomaji,
  showTranslation,
  transcriptSource,
  expandedSegmentId,
  analysisBySegmentId,
  analysisLoadingBySegmentId,
  analysisErrorBySegmentId,
  selectedToken,
  onSelectToken,
  onSeekSegment,
  onToggleAnalysis,
  onRetryAnalysis,
}) {
  const activeRef = useRef(null);

  useEffect(() => {
    if (activeRef.current) {
      activeRef.current.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
    }
  }, [activeIndex]);

  return (
    <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl shadow-sm overflow-hidden flex flex-col max-h-[68vh]">
      <div className="px-space-md py-3 border-b border-surface-container-high flex flex-wrap items-center justify-between gap-2 bg-surface-container-low/50">
        <div className="flex items-center gap-2">
          <Icon name="forum" className="text-primary text-lg" />
          <h2 className="text-label-lg font-bold text-on-surface">
            Hội thoại ({segments.length} câu)
          </h2>
        </div>
        {transcriptSource === 'YOUTUBE_AUTO' && (
          <span className="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-amber-100 text-amber-900 border border-amber-300 text-label-sm font-semibold">
            <Icon name="warning" className="text-sm" />
            <span>Phụ đề tự động</span>
          </span>
        )}
      </div>

      <div className="overflow-y-auto divide-y divide-surface-container-high p-2 space-y-1.5">
        {segments.map((segment, index) => {
          const isActive = index === activeIndex;
          const isExpanded = expandedSegmentId === segment.id;
          const analysis = analysisBySegmentId[segment.id];
          const romaji = showRomaji && analysis ? tokensToRomaji(analysis.tokens) : '';

          return (
            <div
              key={segment.id}
              ref={isActive ? activeRef : null}
              onClick={() => onSeekSegment(segment)}
              className={`p-3 rounded-xl border transition-colors cursor-pointer ${
                isActive
                  ? 'bg-primary-fixed/35 border-primary/50 shadow-sm'
                  : 'bg-surface-container-lowest border-transparent hover:bg-surface-container-low hover:border-surface-container-high'
              }`}
            >
              <div className="flex items-start justify-between gap-2">
                <div className="flex-1 min-w-0 space-y-1">
                  <div className="flex items-center gap-2">
                    <span
                      className={`text-label-sm font-mono font-semibold px-1.5 py-0.5 rounded ${
                        isActive
                          ? 'bg-primary text-on-primary'
                          : 'bg-surface-container text-on-surface-variant'
                      }`}
                    >
                      {formatTimestamp(segment.startMs)}
                    </span>
                    <span className="text-[11px] text-outline">#{index + 1}</span>
                  </div>

                  {showJapanese ? (
                    <p className="text-body-md font-medium text-on-surface leading-relaxed">
                      {analysis && showFurigana
                        ? analysis.tokens.map((token, tIdx) => {
                            const segs =
                              token.furigana && token.furigana.length > 0
                                ? token.furigana
                                : [{ ruby: token.surface, rt: null }];
                            return (
                              <span key={tIdx}>
                                {segs.map((f, fIdx) => (
                                  <ruby key={fIdx}>
                                    {f.ruby}
                                    {f.rt && (
                                      <rt className="text-[0.62em] text-on-surface-variant font-normal">
                                        {f.rt}
                                      </rt>
                                    )}
                                  </ruby>
                                ))}
                              </span>
                            );
                          })
                        : segment.textJa}
                    </p>
                  ) : (
                    <p className="text-body-sm italic text-outline">
                      (Đã ẩn phụ đề tiếng Nhật để luyện nghe chay)
                    </p>
                  )}

                  {showJapanese && showRomaji && romaji && (
                    <p className="text-body-sm text-primary/90">{romaji}</p>
                  )}

                  {showTranslation && segment.textVi && (
                    <p className="text-body-sm text-secondary font-medium">{segment.textVi}</p>
                  )}
                </div>

                <button
                  type="button"
                  onClick={(e) => {
                    e.stopPropagation();
                    onToggleAnalysis(segment);
                  }}
                  className={`shrink-0 px-2.5 py-1 rounded-lg text-label-sm font-semibold border transition-colors inline-flex items-center gap-1 ${
                    isExpanded
                      ? 'bg-primary text-on-primary border-primary'
                      : 'bg-surface-container-low text-on-surface-variant border-surface-container-high hover:text-primary'
                  }`}
                  title="Phân tích cách đọc, từ loại và trợ từ"
                >
                  <Icon name="analytics" className="text-base" />
                  <span>Phân tích</span>
                </button>
              </div>

              {isExpanded && (
                <SegmentAnalysisPanel
                  analysis={analysis}
                  isLoading={Boolean(analysisLoadingBySegmentId?.[segment.id])}
                  error={analysisErrorBySegmentId[segment.id]}
                  showFurigana={showFurigana}
                  showRomaji={showRomaji}
                  selectedToken={selectedToken}
                  onSelectToken={onSelectToken}
                  onRetry={onRetryAnalysis ? () => onRetryAnalysis(segment) : undefined}
                />
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
}

