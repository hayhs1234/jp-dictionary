import { useCallback, useEffect, useRef, useState } from 'react';
import Icon from '../common/Icon.jsx';

const CANVAS_SIZE = 240;

export default function KanaWritingCanvas({ char }) {
  const canvasRef = useRef(null);
  const isDrawingRef = useRef(false);
  const currentStrokeRef = useRef([]);

  const [strokes, setStrokes] = useState([]);
  const [showGuide, setShowGuide] = useState(true);

  const redrawCanvas = useCallback((strokeList, activeStroke = null) => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const dpr = window.devicePixelRatio || 1;
    const targetWidth = CANVAS_SIZE * dpr;
    if (canvas.width !== targetWidth || canvas.height !== targetWidth) {
      canvas.width = targetWidth;
      canvas.height = targetWidth;
    }

    ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
    ctx.clearRect(0, 0, CANVAS_SIZE, CANVAS_SIZE);

    ctx.lineCap = 'round';
    ctx.lineJoin = 'round';
    ctx.strokeStyle = '#181d1a';
    ctx.lineWidth = 8;

    const allStrokes = activeStroke ? [...strokeList, activeStroke] : strokeList;
    for (const points of allStrokes) {
      if (!points || points.length === 0) continue;
      ctx.beginPath();
      ctx.moveTo(points[0].x, points[0].y);
      if (points.length === 1) {
        ctx.lineTo(points[0].x + 0.1, points[0].y + 0.1);
      } else {
        for (let i = 1; i < points.length - 1; i++) {
          const midX = (points[i].x + points[i + 1].x) / 2;
          const midY = (points[i].y + points[i + 1].y) / 2;
          ctx.quadraticCurveTo(points[i].x, points[i].y, midX, midY);
        }
        const last = points[points.length - 1];
        ctx.lineTo(last.x, last.y);
      }
      ctx.stroke();
    }
  }, []);

  // Reset canvas whenever selected character changes
  useEffect(() => {
    isDrawingRef.current = false;
    currentStrokeRef.current = [];
    setStrokes([]);
    redrawCanvas([]);
  }, [char, redrawCanvas]);

  useEffect(() => {
    redrawCanvas(strokes);
  }, [strokes, redrawCanvas]);

  const getRelativePoint = (event) => {
    const canvas = canvasRef.current;
    if (!canvas) return { x: 0, y: 0 };
    const rect = canvas.getBoundingClientRect();
    return {
      x: ((event.clientX - rect.left) / rect.width) * CANVAS_SIZE,
      y: ((event.clientY - rect.top) / rect.height) * CANVAS_SIZE,
    };
  };

  const handlePointerDown = (event) => {
    event.preventDefault();
    const canvas = canvasRef.current;
    if (canvas && canvas.setPointerCapture) {
      canvas.setPointerCapture(event.pointerId);
    }
    const point = getRelativePoint(event);
    isDrawingRef.current = true;
    currentStrokeRef.current = [point];
    redrawCanvas(strokes, currentStrokeRef.current);
  };

  const handlePointerMove = (event) => {
    if (!isDrawingRef.current) return;
    const point = getRelativePoint(event);
    currentStrokeRef.current.push(point);
    redrawCanvas(strokes, currentStrokeRef.current);
  };

  const finishStroke = (event) => {
    if (!isDrawingRef.current) return;
    isDrawingRef.current = false;
    if (canvasRef.current && canvasRef.current.releasePointerCapture) {
      try {
        canvasRef.current.releasePointerCapture(event.pointerId);
      } catch {
        // ignore if pointer already released
      }
    }
    const finished = currentStrokeRef.current;
    currentStrokeRef.current = [];
    if (finished.length > 0) {
      setStrokes((prev) => [...prev, finished]);
    }
  };

  const handleUndo = () => {
    setStrokes((prev) => prev.slice(0, -1));
  };

  const handleClear = () => {
    setStrokes([]);
  };

  return (
    <div className="space-y-3">
      <div className="flex justify-center">
        <div className="relative w-56 h-56 sm:w-60 sm:h-60 rounded-xl border border-outline-variant bg-surface-container-lowest kanji-grid-bg dashed-crosshair overflow-hidden shadow-xs select-none">
          {showGuide && (
            <div
              aria-hidden="true"
              className="absolute inset-0 flex items-center justify-center pointer-events-none select-none"
            >
              <span
                className={`font-kanji-headline font-bold text-on-surface/15 leading-none ${
                  char.length > 1 ? 'text-[104px]' : 'text-[148px]'
                }`}
              >
                {char}
              </span>
            </div>
          )}

          <canvas
            ref={canvasRef}
            onPointerDown={handlePointerDown}
            onPointerMove={handlePointerMove}
            onPointerUp={finishStroke}
            onPointerCancel={finishStroke}
            className="relative z-10 w-full h-full cursor-crosshair touch-none"
            aria-label={`Khung tập viết chữ ${char}`}
          />

          {strokes.length === 0 && (
            <div className="absolute bottom-2 inset-x-0 text-center pointer-events-none">
              <span className="text-label-sm text-outline bg-surface-container-lowest/85 px-2 py-0.5 rounded">
                Dùng chuột hoặc ngón tay để tô nét
              </span>
            </div>
          )}
        </div>
      </div>

      <div className="flex flex-wrap items-center justify-between gap-2 bg-surface-container-low border border-surface-container-high rounded-xl px-3 py-2">
        <button
          type="button"
          onClick={() => setShowGuide((prev) => !prev)}
          className="px-2.5 py-1 rounded-lg border border-surface-container-high bg-surface-container-lowest text-label-sm font-medium text-on-surface hover:border-primary hover:text-primary flex items-center gap-1 cursor-pointer transition-colors"
        >
          <Icon name={showGuide ? 'visibility' : 'visibility_off'} className="text-base" />
          <span>{showGuide ? 'Ẩn chữ mẫu' : 'Hiện chữ mẫu'}</span>
        </button>

        <div className="flex items-center gap-1.5">
          <button
            type="button"
            onClick={handleUndo}
            disabled={strokes.length === 0}
            className="px-2.5 py-1 rounded-lg border border-surface-container-high bg-surface-container-lowest text-label-sm font-medium text-on-surface hover:border-primary hover:text-primary disabled:opacity-40 disabled:cursor-not-allowed flex items-center gap-1 cursor-pointer transition-colors"
          >
            <Icon name="undo" className="text-base" />
            <span>Hoàn tác</span>
          </button>

          <button
            type="button"
            onClick={handleClear}
            disabled={strokes.length === 0}
            className="px-2.5 py-1 rounded-lg border border-surface-container-high bg-surface-container-lowest text-label-sm font-medium text-error hover:bg-error-container/30 disabled:opacity-40 disabled:cursor-not-allowed flex items-center gap-1 cursor-pointer transition-colors"
          >
            <Icon name="delete_sweep" className="text-base" />
            <span>Xóa</span>
          </button>
        </div>
      </div>
    </div>
  );
}

