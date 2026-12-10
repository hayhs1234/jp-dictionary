const VIETNAMESE_DIACRITICS_REGEX =
  /[àáảãạăằắẳẵặâầấẩẫậđèéẻẽẹêềếểễệìíỉĩịòóỏõọôồốổỗộơờớởỡợùúủũụưừứửữựỳýỷỹỵ]/i;
const JAPANESE_SCRIPT_REGEX = /[\u3040-\u30FF\u4E00-\u9FFF]/;

export function getNextSuggestionIndex(currentIndex, key, total) {
  if (!Number.isFinite(total) || total <= 0) {
    return -1;
  }
  if (key === 'ArrowDown') {
    return currentIndex < 0 || currentIndex >= total - 1 ? 0 : currentIndex + 1;
  }
  if (key === 'ArrowUp') {
    return currentIndex <= 0 ? total - 1 : currentIndex - 1;
  }
  return currentIndex;
}

export function containsVietnameseDiacritics(text) {
  if (typeof text !== 'string' || !text) {
    return false;
  }
  return VIETNAMESE_DIACRITICS_REGEX.test(text);
}

export function shouldConvertKanaInput(text) {
  if (typeof text !== 'string' || !text.trim()) {
    return true;
  }
  if (containsVietnameseDiacritics(text)) {
    return false;
  }
  if (/\s/.test(text.trim()) && /[a-z]/i.test(text) && !JAPANESE_SCRIPT_REGEX.test(text)) {
    return false;
  }
  return true;
}

