import { useState } from 'react';
import Icon from '../common/Icon.jsx';
import KanaStrokePlayer from './KanaStrokePlayer.jsx';
import KanaWritingCanvas from './KanaWritingCanvas.jsx';
import KanaExampleWords from './KanaExampleWords.jsx';
import { speakJapanese } from '../../utils/speech.js';

export default function KanaDetailPanel({
  entry,
  onSelectChar,
  onClose = null,
}) {
  const [practiceTab, setPracticeTab] = useState('stroke'); // 'stroke' | 'canvas'

  if (!entry) {
    return (
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl text-center space-y-2 shadow-sm">
        <Icon name="touch_app" className="text-3xl text-outline" />
        <p className="text-body-md font-medium text-on-surface">
          Chọn một chữ cái trong bảng để xem cách viết, phát âm và ví dụ.
        </p>
      </div>
    );
  }

  const counterpartLabel = entry.script === 'hiragana' ? 'Katakana' : 'Hiragana';

  return (
    <article className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
      {/* Header: Character + Romaji + Audio + Counterpart */}
      <div className="flex items-start justify-between gap-3 border-b border-surface-container-high pb-space-md">
        <div className="flex items-center gap-4">
          <div className="w-20 h-20 rounded-2xl bg-primary-fixed/35 border border-outline-variant flex items-center justify-center shrink-0">
            <span
              className={`font-kanji-headline font-bold text-primary leading-none ${
                entry.char.length > 1 ? 'text-3xl' : 'text-5xl'
              }`}
            >
              {entry.char}
            </span>
          </div>

          <div className="space-y-1">
            <div className="flex items-center gap-2 flex-wrap">
              <span className="text-headline-md font-headline-md font-bold text-on-surface">
                {entry.romaji}
              </span>
              <button
                type="button"
                onClick={() => speakJapanese(entry.char)}
                className="inline-flex items-center gap-1 px-2.5 py-1 rounded-full bg-primary-fixed hover:bg-primary-fixed-dim text-primary text-label-sm font-bold cursor-pointer transition-colors"
                title={`Nghe phát âm ${entry.char}`}
                aria-label={`Nghe phát âm ${entry.char}`}
              >
                <Icon name="volume_up" className="text-base" />
                <span>Nghe</span>
              </button>
            </div>

            <p className="text-label-sm text-outline font-medium">
              {entry.script === 'hiragana' ? 'Hiragana' : 'Katakana'} • Hàng {entry.rowLabel}
            </p>
          </div>
        </div>

        <div className="flex items-center gap-2">
          {entry.counterpart && (
            <button
              type="button"
              onClick={() => onSelectChar?.(entry.counterpart)}
              className="px-3 py-1.5 rounded-xl bg-surface-container-low border border-surface-container-high hover:border-primary hover:bg-primary-fixed/20 text-left transition-colors cursor-pointer"
              title={`Chuyển sang chữ ${counterpartLabel} tương ứng`}
            >
              <span className="block text-[10px] uppercase tracking-wider font-bold text-outline">
                {counterpartLabel}
              </span>
              <span className="font-kanji-headline text-xl font-bold text-secondary leading-tight">
                {entry.counterpart}
              </span>
            </button>
          )}

          {onClose && (
            <button
              type="button"
              onClick={onClose}
              className="p-1.5 rounded-lg text-on-surface-variant hover:text-on-surface hover:bg-surface-container-low cursor-pointer"
              aria-label="Đóng chi tiết"
            >
              <Icon name="close" className="text-xl" />
            </button>
          )}
        </div>
      </div>

      {/* Vietnamese Pronunciation Tip */}
      {entry.pronunciationTip && (
        <div className="p-3 rounded-xl bg-secondary-fixed/40 border border-secondary-container text-body-sm text-on-secondary-fixed-variant flex items-start gap-2">
          <Icon name="record_voice_over" className="text-lg text-secondary shrink-0 mt-0.5" />
          <div>
            <span className="font-bold">Mẹo phát âm: </span>
            <span>{entry.pronunciationTip}</span>
          </div>
        </div>
      )}

      {/* Confusable Character Warnings */}
      {entry.confusableWith && entry.confusableWith.length > 0 && (
        <div className="p-3 rounded-xl bg-tertiary-fixed/40 border border-outline-variant space-y-2">
          <div className="flex items-center gap-1.5 text-label-md font-bold text-tertiary">
            <Icon name="warning_amber" className="text-lg" />
            <span>Dễ nhầm lẫn với:</span>
          </div>
          <div className="space-y-1.5">
            {entry.confusableWith.map((item) => (
              <div key={item.char} className="flex items-start gap-2 text-body-sm text-on-surface">
                <button
                  type="button"
                  onClick={() => onSelectChar?.(item.char)}
                  className="px-2 py-0.5 rounded-md bg-surface-container-lowest border border-outline-variant hover:border-primary font-kanji-headline font-bold text-primary shrink-0 cursor-pointer transition-colors"
                  title={`Xem chữ ${item.char} (${item.romaji})`}
                >
                  {item.char} ({item.romaji})
                </button>
                <span className="text-on-surface-variant leading-snug">{item.hint}</span>
              </div>
            ))}
          </div>
        </div>
      )}

      {/* Stroke Order Animation vs Writing Canvas */}
      <div className="space-y-3">
        <div className="flex items-center justify-between gap-2">
          <h3 className="text-label-md font-label-md font-bold text-on-surface flex items-center gap-1.5">
            <Icon name="draw" className="text-lg text-primary" />
            <span>Cách viết &amp; Tập viết</span>
          </h3>

          <div className="flex bg-surface-container p-0.5 rounded-lg text-label-sm">
            <button
              type="button"
              onClick={() => setPracticeTab('stroke')}
              className={`px-2.5 py-1 rounded-md font-semibold transition-colors cursor-pointer ${
                practiceTab === 'stroke'
                  ? 'bg-surface-container-lowest text-primary shadow-xs'
                  : 'text-on-surface-variant hover:text-on-surface'
              }`}
            >
              Thứ tự nét
            </button>
            <button
              type="button"
              onClick={() => setPracticeTab('canvas')}
              className={`px-2.5 py-1 rounded-md font-semibold transition-colors cursor-pointer ${
                practiceTab === 'canvas'
                  ? 'bg-surface-container-lowest text-primary shadow-xs'
                  : 'text-on-surface-variant hover:text-on-surface'
              }`}
            >
              Tập viết tay
            </button>
          </div>
        </div>

        {practiceTab === 'stroke' ? (
          <KanaStrokePlayer char={entry.char} />
        ) : (
          <KanaWritingCanvas char={entry.char} />
        )}
      </div>

      {/* Example Words */}
      <KanaExampleWords char={entry.char} examples={entry.examples} />
    </article>
  );
}

