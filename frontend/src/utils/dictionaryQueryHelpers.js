import { MAX_TRANSLATE_LENGTH } from '../services/translationService.js';

const JAPANESE_CHAR_REGEX = /[\u3040-\u309F\u30A0-\u30FF\u4E00-\u9FFF]/;
const SENTENCE_PUNCTUATION_REGEX = /[。？！?!、]/;
const MIN_JAPANESE_SENTENCE_CHARS = 8;
const MIN_LATIN_SENTENCE_WORDS = 4;

export function detectTranslateSourceLang(text) {
  if (typeof text !== 'string' || !text.trim()) {
    return 'ja';
  }
  return JAPANESE_CHAR_REGEX.test(text) ? 'ja' : 'vi';
}

export function looksLikeSentenceQuery(text) {
  if (typeof text !== 'string') {
    return false;
  }
  const trimmed = text.trim();
  if (trimmed.length < 2) {
    return false;
  }

  if (SENTENCE_PUNCTUATION_REGEX.test(trimmed)) {
    const nonPunct = trimmed.replace(/[。？！?!、\s]/g, '');
    if (nonPunct.length >= 2) {
      return true;
    }
  }

  if (JAPANESE_CHAR_REGEX.test(trimmed)) {
    const compact = trimmed.replace(/\s+/g, '');
    return compact.length >= MIN_JAPANESE_SENTENCE_CHARS;
  }

  const words = trimmed.split(/\s+/).filter(Boolean);
  return words.length >= MIN_LATIN_SENTENCE_WORDS;
}

export function buildTranslateBridgePath(text) {
  const clean = typeof text === 'string' ? text.trim().slice(0, MAX_TRANSLATE_LENGTH) : '';
  if (!clean) {
    return '/translate';
  }
  const sl = detectTranslateSourceLang(clean);
  const params = new URLSearchParams({ text: clean, sl });
  return `/translate?${params.toString()}`;
}

export function buildKanjiDetailPath(character) {
  const clean = typeof character === 'string' ? character.trim() : '';
  const firstChar = clean ? Array.from(clean)[0] : '';
  if (!firstChar) {
    return '/kanji';
  }
  const params = new URLSearchParams({ char: firstChar });
  return `/kanji?${params.toString()}`;
}

