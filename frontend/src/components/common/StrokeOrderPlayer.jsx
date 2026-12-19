import { useEffect, useMemo, useState } from 'react';
import Icon from './Icon.jsx';
import { parseSvgStartPoint } from '../../utils/svgPathHelpers.js';

const STROKE_DURATION_MS = 550;

function clampCoord(val, min = 10, max = 99) {
  return Math.max(min, Math.min(max, val));
}

export default function StrokeOrderPlayer({
  char,
  sequences = [],
  isLoading = false,
  emptyMessage = 'Chưa có dữ liệu nét viết cho ký tự này.',
}) {
  const totalStrokes = useMemo(
    () => sequences.reduce((sum, seq) => sum + (seq?.strokes?.length || 0), 0),
    [sequences]
  );

  const [completedCount, setCompletedCount] = useState(totalStrokes);
  const [activeProgress, setActiveProgress] = useState(0);
  const [isPlaying, setIsPlaying] = useState(true);

  useEffect(() => {
    setCompletedCount(0);
    setActiveProgress(0);
    setIsPlaying(totalStrokes > 0);
  }, [char, totalStrokes]);

  useEffect(() => {
    if (!isPlaying || totalStrokes === 0) {
      return undefined;
    }
    if (completedCount >= totalStrokes) {
      setIsPlaying(false);
      return undefined;
    }

    let frameId;
    const startTime = performance.now();

    const tick = (now) => {
      const elapsed = now - startTime;
      const ratio = Math.min(1, elapsed / STROKE_DURATION_MS);
      setActiveProgress(ratio);

      if (ratio < 1) {
        frameId = requestAnimationFrame(tick);
      } else {
        setActiveProgress(0);
        setCompletedCount((prev) => prev + 1);
      }
    };

    frameId = requestAnimationFrame(tick);
    return () => cancelAnimationFrame(frameId);
  }, [isPlaying, completedCount, totalStrokes]);

  const handleReplay = () => {
    setCompletedCount(0);
    setActiveProgress(0);
    setIsPlaying(true);
  };

  const handleTogglePlay = () => {
    if (completedCount >= totalStrokes) {
      handleReplay();
      return;
    }
    setIsPlaying((prev) => !prev);
  };

  const handlePrevStep = () => {
    setIsPlaying(false);
    setActiveProgress(0);
    setCompletedCount((prev) => Math.max(0, prev - 1));
  };

  const handleNextStep = () => {
    setIsPlaying(false);
    setActiveProgress(0);
    setCompletedCount((prev) => Math.min(totalStrokes, prev + 1));
  };

  if (isLoading) {
    return (
      <div className="flex justify-center">
        <div className="w-44 h-44 sm:w-48 sm:h-48 rounded-xl border border-outline-variant bg-surface-container-low kanji-grid-bg flex flex-col items-center justify-center gap-2 text-on-surface-variant animate-pulse">
          <Icon name="hourglass_top" className="text-2xl text-primary" />
          <span className="text-label-sm font-medium">Đang tải thứ tự nét...</span>
        </div>
      </div>
    );
  }

  if (totalStrokes === 0) {
    return (
      <div className="p-4 rounded-xl bg-surface-container-low border border-surface-container-high text-center text-body-sm text-on-surface-variant">
        {emptyMessage}
      </div>
    );
  }

  let runningOffset = 0;

  return (
    <div className="space-y-3">
      <div className="flex flex-wrap items-center justify-center gap-3">
        {sequences.map((seq, boxIdx) => {
          const boxStartIndex = runningOffset;
          runningOffset += seq.strokes.length;
          const isSmallBox = sequences.length > 1 && boxIdx === 1;

          return (
            <div
              key={`${char}-seq-${boxIdx}`}
              className={`relative rounded-xl border border-outline-variant bg-surface-container-lowest kanji-grid-bg dashed-crosshair overflow-hidden shadow-xs ${
                isSmallBox ? 'w-36 h-36 sm:w-40 sm:h-40' : 'w-44 h-44 sm:w-48 sm:h-48'
              }`}
            >
              <svg
                viewBox="0 0 109 109"
                className="w-full h-full"
                role="img"
                aria-label={`Thứ tự nét viết chữ ${seq.char}`}
              >
                {/* Faint guide strokes */}
                <g fill="none" stroke="#d7dbd6" strokeWidth="4.5" strokeLinecap="round" strokeLinejoin="round">
                  {seq.strokes.map((d, idx) => (
                    <path key={`guide-${idx}`} d={d} />
                  ))}
                </g>

                {/* Animated / completed strokes */}
                <g fill="none" strokeLinecap="round" strokeLinejoin="round">
                  {seq.strokes.map((d, idx) => {
                    const globalIdx = boxStartIndex + idx;
                    const isDone = globalIdx < completedCount;
                    const isActive = globalIdx === completedCount && isPlaying;

                    if (!isDone && !isActive) {
                      return null;
                    }

                    const dashOffset = isDone ? 0 : Math.max(0, 100 - activeProgress * 100);
                    return (
                      <path
                        key={`stroke-${idx}`}
                        d={d}
                        pathLength={100}
                        stroke={isActive ? '#990f12' : '#181d1a'}
                        strokeWidth={isActive ? '5.5' : '4.5'}
                        strokeDasharray="100"
                        strokeDashoffset={dashOffset}
                      />
                    );
                  })}
                </g>

                {/* Stroke order numbers */}
                <g>
                  {seq.strokes.map((d, idx) => {
                    const globalIdx = boxStartIndex + idx;
                    const isReached = globalIdx <= completedCount;
                    const pt = parseSvgStartPoint(d);
                    const cx = clampCoord(pt.x - 5, 10, 99);
                    const cy = clampCoord(pt.y - 5, 11, 99);

                    return (
                      <g key={`num-${idx}`} opacity={isReached ? 1 : 0.45}>
                        <circle
                          cx={cx}
                          cy={cy}
                          r="6.2"
                          fill={globalIdx === completedCount ? '#990f12' : '#455f87'}
                        />
                        <text
                          x={cx}
                          y={cy + 2.4}
                          textAnchor="middle"
                          fontSize="7"
                          fontWeight="700"
                          fill="#ffffff"
                        >
                          {globalIdx + 1}
                        </text>
                      </g>
                    );
                  })}
                </g>
              </svg>
            </div>
          );
        })}
      </div>

      {/* Playback controls */}
      <div className="flex flex-wrap items-center justify-between gap-2 bg-surface-container-low border border-surface-container-high rounded-xl px-3 py-2">
        <span className="text-label-sm font-bold text-on-surface-variant">
          Nét {Math.min(completedCount + (isPlaying ? 1 : 0), totalStrokes)} / {totalStrokes}
        </span>

        <div className="flex items-center gap-1.5">
          <button
            type="button"
            onClick={handlePrevStep}
            disabled={completedCount === 0}
            className="p-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest text-on-surface hover:border-primary hover:text-primary disabled:opacity-40 disabled:cursor-not-allowed cursor-pointer transition-colors"
            title="Lùi 1 nét"
            aria-label="Lùi 1 nét"
          >
            <Icon name="chevron_left" className="text-lg" />
          </button>

          <button
            type="button"
            onClick={handleTogglePlay}
            className="px-2.5 py-1 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-label-sm font-semibold flex items-center gap-1 cursor-pointer transition-colors"
          >
            <Icon name={isPlaying ? 'pause' : 'play_arrow'} className="text-base" />
            <span>{isPlaying ? 'Tạm dừng' : completedCount >= totalStrokes ? 'Xem lại' : 'Tiếp tục'}</span>
          </button>

          <button
            type="button"
            onClick={handleNextStep}
            disabled={completedCount >= totalStrokes}
            className="p-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest text-on-surface hover:border-primary hover:text-primary disabled:opacity-40 disabled:cursor-not-allowed cursor-pointer transition-colors"
            title="Tiến 1 nét"
            aria-label="Tiến 1 nét"
          >
            <Icon name="chevron_right" className="text-lg" />
          </button>

          <button
            type="button"
            onClick={handleReplay}
            className="p-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest text-on-surface hover:border-primary hover:text-primary cursor-pointer transition-colors"
            title="Phát lại từ đầu"
            aria-label="Phát lại từ đầu"
          >
            <Icon name="replay" className="text-lg" />
          </button>
        </div>
      </div>
    </div>
  );
}

