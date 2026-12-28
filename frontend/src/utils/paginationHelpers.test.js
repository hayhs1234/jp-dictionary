import test from 'node:test';
import assert from 'node:assert/strict';
import {
  buildPaginationItems,
  buildShadowingLibraryParams,
  normalizePageResponse,
  parseShadowingLibraryParams,
} from './paginationHelpers.js';

function labelsOf(items) {
  return items.map((item) => (item.type === 'ellipsis' ? '...' : item.label));
}

test('buildPaginationItems returns empty array when totalPages <= 1', () => {
  assert.deepEqual(buildPaginationItems(0, 0), []);
  assert.deepEqual(buildPaginationItems(0, 1), []);
  assert.deepEqual(buildPaginationItems(2, -3), []);
});

test('buildPaginationItems returns full sequence without ellipsis for small page counts (2..7)', () => {
  assert.deepEqual(labelsOf(buildPaginationItems(0, 2)), [1, 2]);
  assert.deepEqual(labelsOf(buildPaginationItems(1, 3)), [1, 2, 3]);
  assert.deepEqual(labelsOf(buildPaginationItems(0, 7)), [1, 2, 3, 4, 5, 6, 7]);
  assert.deepEqual(labelsOf(buildPaginationItems(3, 7)), [1, 2, 3, 4, 5, 6, 7]);
  assert.deepEqual(labelsOf(buildPaginationItems(6, 7)), [1, 2, 3, 4, 5, 6, 7]);
});

test('buildPaginationItems condenses large page counts near start, middle, and end', () => {
  assert.deepEqual(labelsOf(buildPaginationItems(0, 12)), [1, 2, 3, 4, 5, '...', 12]);
  assert.deepEqual(labelsOf(buildPaginationItems(2, 12)), [1, 2, 3, 4, 5, '...', 12]);
  assert.deepEqual(labelsOf(buildPaginationItems(3, 12)), [1, 2, 3, 4, 5, '...', 12]);
  assert.deepEqual(labelsOf(buildPaginationItems(4, 12)), [1, '...', 4, 5, 6, '...', 12]);
  assert.deepEqual(labelsOf(buildPaginationItems(5, 12)), [1, '...', 5, 6, 7, '...', 12]);
  assert.deepEqual(labelsOf(buildPaginationItems(8, 12)), [1, '...', 8, 9, 10, 11, 12]);
  assert.deepEqual(labelsOf(buildPaginationItems(11, 12)), [1, '...', 8, 9, 10, 11, 12]);
});

test('buildPaginationItems clamps out-of-range currentPage and exposes 0-based page values', () => {
  const lowItems = buildPaginationItems(-5, 12);
  const highItems = buildPaginationItems(99, 12);

  assert.deepEqual(labelsOf(lowItems), [1, 2, 3, 4, 5, '...', 12]);
  assert.deepEqual(lowItems[0], { type: 'page', page: 0, label: 1 });
  assert.deepEqual(lowItems[5], { type: 'ellipsis', key: 'ellipsis-right' });

  assert.deepEqual(labelsOf(highItems), [1, '...', 8, 9, 10, 11, 12]);
  assert.deepEqual(highItems[1], { type: 'ellipsis', key: 'ellipsis-left' });
  assert.deepEqual(highItems[highItems.length - 1], { type: 'page', page: 11, label: 12 });
});

test('buildPaginationItems never renders redundant ellipsis for a single skipped page', () => {
  assert.deepEqual(labelsOf(buildPaginationItems(3, 8)), [1, 2, 3, 4, 5, '...', 8]);
  assert.deepEqual(labelsOf(buildPaginationItems(4, 8)), [1, '...', 4, 5, 6, 7, 8]);
});

test('normalizePageResponse normalizes standard DTO and safely handles missing/invalid fields', () => {
  assert.deepEqual(
    normalizePageResponse(
      { items: [{ id: 1 }, { id: 2 }], page: 1, size: 12, totalItems: 26, totalPages: 3 },
      0,
      12
    ),
    { items: [{ id: 1 }, { id: 2 }], page: 1, size: 12, totalItems: 26, totalPages: 3 }
  );

  assert.deepEqual(normalizePageResponse(null, 0, 12), {
    items: [],
    page: 0,
    size: 12,
    totalItems: 0,
    totalPages: 0,
  });

  assert.deepEqual(
    normalizePageResponse({ items: [{ id: 5 }], page: 'bad', totalItems: NaN, totalPages: -1 }, 2, 20),
    { items: [{ id: 5 }], page: 2, size: 20, totalItems: 1, totalPages: 1 }
  );

  assert.deepEqual(normalizePageResponse({ items: [] }, 0, 20), {
    items: [],
    page: 0,
    size: 20,
    totalItems: 0,
    totalPages: 0,
  });
});

test('parseShadowingLibraryParams converts 1-based URL params to 0-based page and sanitizes inputs', () => {
  assert.deepEqual(parseShadowingLibraryParams(''), {
    tab: 'all',
    jlpt: '',
    q: '',
    page: 0,
  });

  assert.deepEqual(
    parseShadowingLibraryParams('?tab=featured&jlpt=n3&q=%20%E6%97%A5%E6%9C%AC%E8%AA%9E%20&page=2'),
    {
      tab: 'featured',
      jlpt: 'N3',
      q: '日本語',
      page: 1,
    }
  );

  assert.deepEqual(parseShadowingLibraryParams(new URLSearchParams('tab=unknown&jlpt=N9&page=1')), {
    tab: 'all',
    jlpt: '',
    q: '',
    page: 0,
  });

  assert.deepEqual(parseShadowingLibraryParams('?page=0'), {
    tab: 'all',
    jlpt: '',
    q: '',
    page: 0,
  });

  assert.deepEqual(parseShadowingLibraryParams('?page=-3'), {
    tab: 'all',
    jlpt: '',
    q: '',
    page: 0,
  });

  assert.deepEqual(parseShadowingLibraryParams('?page=abc'), {
    tab: 'all',
    jlpt: '',
    q: '',
    page: 0,
  });

  assert.deepEqual(parseShadowingLibraryParams('?tab=history&jlpt=N2&q=hello&page=3'), {
    tab: 'history',
    jlpt: '',
    q: '',
    page: 2,
  });
});

test('buildShadowingLibraryParams omits defaults and serializes 1-based page', () => {
  assert.deepEqual(buildShadowingLibraryParams({}), {});
  assert.deepEqual(
    buildShadowingLibraryParams({ tab: 'all', jlpt: '', q: '   ', page: 0 }),
    {}
  );
  assert.deepEqual(
    buildShadowingLibraryParams({ tab: 'featured', jlpt: 'n4', q: '  kaiwa  ', page: 1 }),
    { tab: 'featured', jlpt: 'N4', q: 'kaiwa', page: '2' }
  );
  assert.deepEqual(
    buildShadowingLibraryParams({ tab: 'history', jlpt: 'N5', q: 'ignored', page: 2 }),
    { tab: 'history', page: '3' }
  );
  assert.deepEqual(
    buildShadowingLibraryParams({ tab: 'invalid', jlpt: 'N8', q: '', page: -2 }),
    {}
  );
});

