const VALID_SHADOWING_TABS = new Set(['all', 'featured', 'history']);
const VALID_JLPT_LEVELS = new Set(['N5', 'N4', 'N3', 'N2', 'N1']);

function toUrlSearchParams(input) {
  if (!input) return new URLSearchParams();
  if (input instanceof URLSearchParams) return input;
  if (typeof input === 'string') {
    return new URLSearchParams(input.startsWith('?') ? input.slice(1) : input);
  }
  return new URLSearchParams();
}

function normalizeTab(raw) {
  if (typeof raw !== 'string') return 'all';
  const lower = raw.trim().toLowerCase();
  return VALID_SHADOWING_TABS.has(lower) ? lower : 'all';
}

function normalizeJlpt(raw) {
  if (typeof raw !== 'string') return '';
  const upper = raw.trim().toUpperCase();
  return VALID_JLPT_LEVELS.has(upper) ? upper : '';
}

function normalizeZeroBasedPage(raw) {
  const parsed = Number.parseInt(String(raw ?? '0'), 10);
  return Number.isFinite(parsed) && parsed > 0 ? parsed : 0;
}

function parseOneBasedPageToZeroBased(raw) {
  const parsed = Number.parseInt(String(raw ?? '1'), 10);
  return Number.isFinite(parsed) && parsed > 1 ? parsed - 1 : 0;
}

function createPageItem(oneBasedPage) {
  return { type: 'page', page: oneBasedPage - 1, label: oneBasedPage };
}

function pushRange(target, start, end) {
  for (let p = start; p <= end; p += 1) {
    target.push(createPageItem(p));
  }
}

export function buildPaginationItems(currentPage, totalPages, siblingCount = 1) {
  const total = Number.isFinite(totalPages) ? Math.floor(totalPages) : 0;
  if (total <= 1) {
    return [];
  }

  const siblings = Math.max(0, Number.isFinite(siblingCount) ? Math.floor(siblingCount) : 1);
  const rawCurrent = Number.isFinite(currentPage) ? Math.floor(currentPage) : 0;
  const safeCurrent = Math.min(Math.max(0, rawCurrent), total - 1);
  const current = safeCurrent + 1;

  const maxFullCount = siblings * 2 + 5;
  const items = [];

  if (total <= maxFullCount) {
    pushRange(items, 1, total);
    return items;
  }

  const leftSibling = Math.max(current - siblings, 1);
  const rightSibling = Math.min(current + siblings, total);
  const showLeftEllipsis = leftSibling > 3;
  const showRightEllipsis = rightSibling < total - 2;

  if (!showLeftEllipsis && showRightEllipsis) {
    pushRange(items, 1, 3 + siblings * 2);
    items.push({ type: 'ellipsis', key: 'ellipsis-right' });
    items.push(createPageItem(total));
    return items;
  }

  if (showLeftEllipsis && !showRightEllipsis) {
    items.push(createPageItem(1));
    items.push({ type: 'ellipsis', key: 'ellipsis-left' });
    pushRange(items, total - (2 + siblings * 2), total);
    return items;
  }

  items.push(createPageItem(1));
  items.push({ type: 'ellipsis', key: 'ellipsis-left' });
  pushRange(items, leftSibling, rightSibling);
  items.push({ type: 'ellipsis', key: 'ellipsis-right' });
  items.push(createPageItem(total));
  return items;
}

export function normalizePageResponse(data, fallbackPage = 0, fallbackSize = 12) {
  const items = Array.isArray(data?.items) ? data.items : [];
  const safeFallbackPage =
    Number.isFinite(fallbackPage) && fallbackPage >= 0 ? Math.floor(fallbackPage) : 0;
  const safeFallbackSize =
    Number.isFinite(fallbackSize) && fallbackSize > 0 ? Math.floor(fallbackSize) : 12;

  const page =
    Number.isFinite(data?.page) && data.page >= 0 ? Math.floor(data.page) : safeFallbackPage;
  const size =
    Number.isFinite(data?.size) && data.size > 0 ? Math.floor(data.size) : safeFallbackSize;
  const totalItems =
    Number.isFinite(data?.totalItems) && data.totalItems >= 0
      ? Math.floor(data.totalItems)
      : items.length;
  const totalPages =
    Number.isFinite(data?.totalPages) && data.totalPages >= 0
      ? Math.floor(data.totalPages)
      : totalItems > 0
        ? Math.ceil(totalItems / size)
        : 0;

  return { items, page, size, totalItems, totalPages };
}

export function parseShadowingLibraryParams(input) {
  const params = toUrlSearchParams(input);
  const tab = normalizeTab(params.get('tab'));
  const page = parseOneBasedPageToZeroBased(params.get('page'));
  if (tab === 'history') {
    return { tab, jlpt: '', q: '', page };
  }
  return {
    tab,
    jlpt: normalizeJlpt(params.get('jlpt')),
    q: (params.get('q') || '').trim(),
    page,
  };
}

export function buildShadowingLibraryParams({ tab = 'all', jlpt = '', q = '', page = 0 } = {}) {
  const cleanTab = normalizeTab(tab);
  const cleanPage = normalizeZeroBasedPage(page);
  const params = {};

  if (cleanTab !== 'all') {
    params.tab = cleanTab;
  }

  if (cleanTab !== 'history') {
    const cleanJlpt = normalizeJlpt(jlpt);
    const cleanQuery = typeof q === 'string' ? q.trim() : '';
    if (cleanJlpt) params.jlpt = cleanJlpt;
    if (cleanQuery) params.q = cleanQuery;
  }

  if (cleanPage > 0) {
    params.page = String(cleanPage + 1);
  }

  return params;
}

