import Icon from './Icon.jsx';
import { buildPaginationItems } from '../../utils/paginationHelpers.js';

export default function Pagination({
  page = 0,
  totalPages = 0,
  totalItems = 0,
  itemLabel = 'mục',
  disabled = false,
  onPageChange,
  className = '',
}) {
  const safeTotalItems = Number.isFinite(totalItems) ? Math.max(0, Math.floor(totalItems)) : 0;
  if (safeTotalItems === 0) {
    return null;
  }

  const safeTotalPages = Number.isFinite(totalPages) ? Math.max(0, Math.floor(totalPages)) : 0;
  const rawPage = Number.isFinite(page) ? Math.floor(page) : 0;
  const safePage = safeTotalPages > 0 ? Math.min(Math.max(0, rawPage), safeTotalPages - 1) : 0;

  if (safeTotalPages <= 1) {
    return (
      <div
        className={`flex items-center justify-between pt-4 border-t border-surface-container-high text-body-sm text-on-surface-variant ${className}`}
      >
        <span>
          Tổng: <strong className="text-on-surface">{safeTotalItems}</strong> {itemLabel}
        </span>
      </div>
    );
  }

  const pageItems = buildPaginationItems(safePage, safeTotalPages);

  const handleSelectPage = (nextPage) => {
    if (disabled || !onPageChange) return;
    if (nextPage === safePage || nextPage < 0 || nextPage >= safeTotalPages) return;
    onPageChange(nextPage);
  };

  return (
    <nav
      aria-label="Phân trang"
      className={`flex flex-wrap items-center justify-between gap-3 pt-4 border-t border-surface-container-high text-body-sm text-on-surface-variant ${className}`}
    >
      <span>
        Tổng: <strong className="text-on-surface">{safeTotalItems}</strong> {itemLabel}
      </span>

      <div className="flex items-center gap-1.5">
        <button
          type="button"
          aria-label="Trang trước"
          disabled={disabled || safePage <= 0}
          onClick={() => handleSelectPage(safePage - 1)}
          className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-low hover:bg-surface-container text-on-surface text-label-md font-medium disabled:opacity-40 disabled:cursor-not-allowed transition-colors"
        >
          <Icon name="chevron_left" className="text-base" />
          <span className="hidden sm:inline">Trang trước</span>
        </button>

        <span className="sm:hidden px-2 text-label-md font-medium text-on-surface whitespace-nowrap">
          Trang {safePage + 1} / {safeTotalPages}
        </span>

        <div className="hidden sm:flex items-center gap-1">
          {pageItems.map((item) => {
            if (item.type === 'ellipsis') {
              return (
                <span
                  key={item.key}
                  aria-hidden="true"
                  className="px-1.5 text-outline select-none"
                >
                  …
                </span>
              );
            }

            const isActive = item.page === safePage;
            return (
              <button
                key={item.page}
                type="button"
                aria-label={`Trang ${item.label}`}
                aria-current={isActive ? 'page' : undefined}
                disabled={disabled}
                onClick={() => handleSelectPage(item.page)}
                className={`min-w-[2rem] h-8 px-2 rounded-lg border text-label-sm font-semibold transition-colors disabled:opacity-40 disabled:cursor-not-allowed ${
                  isActive
                    ? 'bg-primary text-on-primary border-primary cursor-default'
                    : 'bg-surface-container-low hover:bg-surface-container text-on-surface border-surface-container-high'
                }`}
              >
                {item.label}
              </button>
            );
          })}
        </div>

        <button
          type="button"
          aria-label="Trang sau"
          disabled={disabled || safePage + 1 >= safeTotalPages}
          onClick={() => handleSelectPage(safePage + 1)}
          className="inline-flex items-center gap-1 px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-low hover:bg-surface-container text-on-surface text-label-md font-medium disabled:opacity-40 disabled:cursor-not-allowed transition-colors"
        >
          <span className="hidden sm:inline">Trang sau</span>
          <Icon name="chevron_right" className="text-base" />
        </button>
      </div>
    </nav>
  );
}

