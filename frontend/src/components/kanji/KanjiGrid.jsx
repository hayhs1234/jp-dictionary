import Icon from '../common/Icon.jsx';
import { extractUniqueKanji } from '../../utils/kanjiStrokeLoader.js';

function formatShortJlpt(jlptLevel) {
  if (!jlptLevel) return 'Khác';
  return jlptLevel.replace(/^Cấp độ\s+/i, '');
}

export default function KanjiGrid({
  items = [],
  selectedChar = '',
  isLoading = false,
  page = 0,
  totalPages = 0,
  totalItems = 0,
  emptyQuery = '',
  onSelectKanji,
  onPageChange,
  onLookupDirect,
}) {
  const directKanjiCandidates = extractUniqueKanji(emptyQuery);

  if (isLoading) {
    return (
      <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-3">
        {Array.from({ length: 12 }).map((_, idx) => (
          <div
            key={idx}
            className="h-32 rounded-xl bg-surface-container-low border border-surface-container-high animate-pulse"
          />
        ))}
      </div>
    );
  }

  if (!items || items.length === 0) {
    return (
      <div className="bg-surface-container-low border border-surface-container-high rounded-xl p-space-xl text-center space-y-3">
        <Icon name="search_off" className="text-3xl text-outline" />
        <div className="space-y-1">
          <p className="text-body-md font-semibold text-on-surface">
            Chưa tìm thấy chữ Hán khớp trong danh sách đã lưu.
          </p>
          <p className="text-body-sm text-on-surface-variant">
            Thử đổi bộ lọc JLPT hoặc tra cứu trực tiếp ký tự Kanji để hệ thống tự tải từ API ngoài và lưu vào cơ sở dữ liệu.
          </p>
        </div>
        {directKanjiCandidates.length > 0 && onLookupDirect && (
          <div className="pt-1 flex flex-wrap justify-center gap-2">
            {directKanjiCandidates.map((ch) => (
              <button
                key={ch}
                type="button"
                onClick={() => onLookupDirect(ch)}
                className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-label-md font-semibold cursor-pointer transition-colors"
              >
                <Icon name="cloud_download" className="text-lg" />
                <span>Tra &amp; Lưu chữ 「{ch}」 ngay</span>
              </button>
            ))}
          </div>
        )}
      </div>
    );
  }

  return (
    <div className="space-y-space-md">
      <div className="grid grid-cols-2 sm:grid-cols-3 md:grid-cols-4 gap-3">
        {items.map((item) => {
          const isSelected = selectedChar === item.character;
          const shortJlpt = formatShortJlpt(item.jlptLevel);

          return (
            <button
              key={item.character}
              type="button"
              onClick={() => onSelectKanji?.(item)}
              aria-pressed={isSelected}
              className={`text-left p-3 rounded-xl border transition-all cursor-pointer flex flex-col justify-between gap-2 ${
                isSelected
                  ? 'border-primary bg-primary-fixed/30 ring-2 ring-primary/25 shadow-sm'
                  : 'border-surface-container-high bg-surface-bright hover:border-outline-variant hover:bg-surface-container-low'
              }`}
            >
              <div className="flex items-start justify-between gap-2">
                <span className="font-kanji-headline text-3xl font-bold text-primary leading-none">
                  {item.character}
                </span>
                <span className="px-1.5 py-0.5 rounded bg-surface-container text-[11px] font-bold text-on-surface-variant shrink-0">
                  {shortJlpt}
                </span>
              </div>

              <div className="space-y-0.5 min-w-0">
                <p className="text-label-md font-bold text-on-surface truncate">
                  {item.hanViet || item.character}
                </p>
                <p className="text-label-sm text-on-surface-variant truncate">
                  {item.meaning}
                </p>
              </div>

              <div className="flex items-center justify-between text-[11px] text-outline pt-1 border-t border-surface-container-high/60">
                <span>{item.strokeCount ? `${item.strokeCount} nét` : 'Chưa rõ nét'}</span>
                {item.radicals && <span>Bộ {item.radicals}</span>}
              </div>
            </button>
          );
        })}
      </div>

      {/* Pagination */}
      {totalPages > 1 && (
        <div className="flex flex-wrap items-center justify-between gap-3 pt-2 border-t border-surface-container-high">
          <span className="text-label-sm text-on-surface-variant">
            Trang <strong>{page + 1}</strong> / {totalPages} • Tổng {totalItems} chữ Hán
          </span>

          <div className="flex items-center gap-2">
            <button
              type="button"
              disabled={page <= 0}
              onClick={() => onPageChange?.(page - 1)}
              className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest text-label-sm font-semibold text-on-surface hover:border-primary hover:text-primary disabled:opacity-40 disabled:cursor-not-allowed cursor-pointer transition-colors"
            >
              <Icon name="chevron_left" className="text-base" />
              <span>Trước</span>
            </button>

            <button
              type="button"
              disabled={page + 1 >= totalPages}
              onClick={() => onPageChange?.(page + 1)}
              className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest text-label-sm font-semibold text-on-surface hover:border-primary hover:text-primary disabled:opacity-40 disabled:cursor-not-allowed cursor-pointer transition-colors"
            >
              <span>Sau</span>
              <Icon name="chevron_right" className="text-base" />
            </button>
          </div>
        </div>
      )}
    </div>
  );
}

