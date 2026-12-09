const VALID_JLPT_LEVELS = new Set(['N5', 'N4', 'N3', 'N2', 'N1']);
const VALID_WORD_TYPES = new Set(['noun', 'verb', 'adj', 'adverb', 'idiom', 'other']);

function normalizeJlptParam(raw) {
  if (typeof raw !== 'string') return 'all';
  const upper = raw.trim().toUpperCase();
  return VALID_JLPT_LEVELS.has(upper) ? upper : 'all';
}

function normalizeTypeParam(raw) {
  if (typeof raw !== 'string') return 'all';
  const lower = raw.trim().toLowerCase();
  return VALID_WORD_TYPES.has(lower) ? lower : 'all';
}

function normalizePageParam(raw) {
  const parsed = Number.parseInt(String(raw ?? '0'), 10);
  return Number.isFinite(parsed) && parsed > 0 ? parsed : 0;
}

function toUrlSearchParams(input) {
  if (!input) return new URLSearchParams();
  if (input instanceof URLSearchParams) return input;
  if (typeof input === 'string') {
    return new URLSearchParams(input.startsWith('?') ? input.slice(1) : input);
  }
  return new URLSearchParams();
}

export function parseDictionarySearchParams(input) {
  const params = toUrlSearchParams(input);
  const rawQuery = params.get('q') || '';
  return {
    q: rawQuery.trim(),
    jlpt: normalizeJlptParam(params.get('jlpt')),
    type: normalizeTypeParam(params.get('type')),
    page: normalizePageParam(params.get('page')),
  };
}

export function buildDictionarySearchParams({ q = '', jlpt = 'all', type = 'all', page = 0 } = {}) {
  const params = {};
  const cleanQuery = typeof q === 'string' ? q.trim() : '';
  const cleanJlpt = normalizeJlptParam(jlpt);
  const cleanType = normalizeTypeParam(type);
  const cleanPage = normalizePageParam(page);

  if (cleanQuery) params.q = cleanQuery;
  if (cleanJlpt !== 'all') params.jlpt = cleanJlpt;
  if (cleanType !== 'all') params.type = cleanType;
  if (cleanPage > 0) params.page = String(cleanPage);

  return params;
}

export function buildDictionarySearchPath(criteria = {}) {
  const params = buildDictionarySearchParams(criteria);
  const queryString = new URLSearchParams(params).toString();
  return queryString ? `/search?${queryString}` : '/search';
}

export function hasActiveDictionaryCriteria({ q = '', jlpt = 'all', type = 'all' } = {}) {
  const cleanQuery = typeof q === 'string' ? q.trim() : '';
  return (
    cleanQuery.length > 0 ||
    normalizeJlptParam(jlpt) !== 'all' ||
    normalizeTypeParam(type) !== 'all'
  );
}

export function serializeSearchKey({ q = '', jlpt = 'all', type = 'all', page = 0 } = {}) {
  const cleanQuery = typeof q === 'string' ? q.trim() : '';
  return `${cleanQuery}|${normalizeJlptParam(jlpt)}|${normalizeTypeParam(type)}|${normalizePageParam(page)}`;
}

