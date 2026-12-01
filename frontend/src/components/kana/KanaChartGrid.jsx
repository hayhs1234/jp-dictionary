import { KANA_COLUMN_HEADERS } from '../../data/kanaData.js';

export default function KanaChartGrid({
  rows = [],
  columns = 5,
  selectedChar = '',
  onSelectChar,
}) {
  const headers = KANA_COLUMN_HEADERS[columns] || [];
  const gridColsClass = columns === 3 ? 'grid-cols-3' : 'grid-cols-5';

  return (
    <div className="space-y-space-sm">
      {/* Column vowel headers */}
      <div className="flex items-center gap-2">
        <div className="hidden sm:block w-10 shrink-0" />
        <div className={`grid ${gridColsClass} gap-2 flex-1`}>
          {headers.map((head) => (
            <div
              key={head}
              className="text-center text-label-sm font-label-sm font-bold uppercase tracking-wider text-outline py-1"
            >
              {head}
            </div>
          ))}
        </div>
      </div>

      {/* Rows */}
      <div className="space-y-2">
        {rows.map((row) => (
          <div key={row.rowLabel} className="flex items-center gap-2">
            {/* Row label on sm+ */}
            <div
              className="hidden sm:flex w-10 h-10 shrink-0 items-center justify-center rounded-lg bg-surface-container-low text-label-sm font-bold text-on-surface-variant border border-surface-container-high"
              title={`Hàng ${row.rowLabel}`}
            >
              {row.rowLabel}
            </div>

            <div className={`grid ${gridColsClass} gap-2 flex-1`}>
              {row.items.map((item, idx) => {
                if (!item) {
                  return (
                    <div
                      key={`${row.rowLabel}-empty-${idx}`}
                      aria-hidden="true"
                      className="h-16 sm:h-20 rounded-xl border border-dashed border-surface-container-high bg-surface-container-low/40"
                    />
                  );
                }

                const isSelected = selectedChar === item.char;
                const hasNote = Boolean(
                  item.pronunciationTip || (item.confusableWith && item.confusableWith.length > 0)
                );

                return (
                  <button
                    key={item.char}
                    type="button"
                    onClick={() => onSelectChar?.(item)}
                    aria-pressed={isSelected}
                    className={`relative h-16 sm:h-20 rounded-xl border flex flex-col items-center justify-center transition-all duration-150 cursor-pointer focus:outline-none focus:ring-2 focus:ring-primary/30 ${
                      isSelected
                        ? 'border-primary bg-primary-fixed/40 text-primary shadow-sm ring-2 ring-primary/20'
                        : 'border-surface-container-high bg-surface-container-lowest text-on-surface hover:border-outline-variant hover:bg-surface-container-low/70'
                    }`}
                  >
                    {hasNote && (
                      <span
                        className="absolute top-1.5 right-1.5 w-1.5 h-1.5 rounded-full bg-secondary"
                        title="Có mẹo phát âm hoặc cảnh báo dễ nhầm"
                      />
                    )}
                    <span
                      className={`font-kanji-headline font-bold leading-none ${
                        item.char.length > 1 ? 'text-xl sm:text-2xl' : 'text-2xl sm:text-3xl'
                      }`}
                    >
                      {item.char}
                    </span>
                    <span
                      className={`mt-1 text-label-sm font-label-sm font-semibold ${
                        isSelected ? 'text-primary' : 'text-on-surface-variant'
                      }`}
                    >
                      {item.romaji}
                    </span>
                  </button>
                );
              })}
            </div>
          </div>
        ))}
      </div>
    </div>
  );
}

