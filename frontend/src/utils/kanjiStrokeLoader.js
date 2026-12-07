const KANJIVG_CDN_BASE = 'https://cdn.jsdelivr.net/gh/KanjiVG/kanjivg@master/kanji';
const KANJIVG_RAW_BASE = 'https://raw.githubusercontent.com/KanjiVG/kanjivg/master/kanji';
const FETCH_TIMEOUT_MS = 4000;

const strokeCache = new Map();

export function isKanjiChar(char) {
  if (!char || typeof char !== 'string') {
    return false;
  }
  const first = Array.from(char.trim())[0];
  if (!first) {
    return false;
  }
  const code = first.codePointAt(0);
  return (
    (code >= 0x4e00 && code <= 0x9fff) ||
    (code >= 0x3400 && code <= 0x4dbf)
  );
}

export function extractUniqueKanji(text) {
  if (!text || typeof text !== 'string') {
    return [];
  }
  const seen = new Set();
  for (const ch of Array.from(text)) {
    if (isKanjiChar(ch) && !seen.has(ch)) {
      seen.add(ch);
    }
  }
  return Array.from(seen);
}

export function toKanjiVgHex(char) {
  const first = Array.from(String(char || '').trim())[0];
  if (!first) {
    return '';
  }
  return first.codePointAt(0).toString(16).toLowerCase().padStart(5, '0');
}

export function parseKanjiVgSvg(svgText) {
  if (!svgText || typeof svgText !== 'string') {
    return [];
  }
  const paths = [];
  const pathRegex = /<path\b[^>]*\bd=(["'])([^"']+)\1/gi;
  let match = pathRegex.exec(svgText);
  while (match !== null) {
    const d = match[2].trim();
    if (d) {
      paths.push(d);
    }
    match = pathRegex.exec(svgText);
  }
  return paths;
}

async function fetchSvgFromUrl(url, fetchImpl) {
  const controller = typeof AbortController !== 'undefined' ? new AbortController() : null;
  const timer = controller ? setTimeout(() => controller.abort(), FETCH_TIMEOUT_MS) : null;
  try {
    const response = await fetchImpl(url, controller ? { signal: controller.signal } : undefined);
    if (!response || !response.ok) {
      return null;
    }
    return await response.text();
  } catch {
    return null;
  } finally {
    if (timer) {
      clearTimeout(timer);
    }
  }
}

export async function fetchKanjiStrokeSequence(char, fetchImpl = globalThis.fetch) {
  const first = Array.from(String(char || '').trim())[0];
  if (!first || !isKanjiChar(first)) {
    return [];
  }
  if (strokeCache.has(first)) {
    return strokeCache.get(first);
  }
  if (typeof fetchImpl !== 'function') {
    return [];
  }

  const hex = toKanjiVgHex(first);
  const urls = [`${KANJIVG_RAW_BASE}/${hex}.svg`, `${KANJIVG_CDN_BASE}/${hex}.svg`];

  for (const url of urls) {
    const svgText = await fetchSvgFromUrl(url, fetchImpl);
    if (svgText) {
      const strokes = parseKanjiVgSvg(svgText);
      if (strokes.length > 0) {
        const result = [{ char: first, strokes }];
        strokeCache.set(first, result);
        return result;
      }
    }
  }

  return [];
}

export function clearKanjiStrokeCache() {
  strokeCache.clear();
}

