import { buildDictionarySearchPath } from './dictionarySearchParams.js';

export function extractAlternativeVariants(word) {
  if (!word || typeof word !== 'object') {
    return { alternativeForms: [], alternativeReadings: [] };
  }

  const primaryKanji = typeof word.kanji === 'string' ? word.kanji.trim() : '';
  const primaryHiragana = typeof word.hiragana === 'string' ? word.hiragana.trim() : '';

  const seenForms = new Set();
  const alternativeForms = [];
  if (Array.isArray(word.forms)) {
    for (const form of word.forms) {
      const written = typeof form?.writtenForm === 'string' ? form.writtenForm.trim() : '';
      if (!written || written === primaryKanji || written === primaryHiragana || seenForms.has(written)) {
        continue;
      }
      seenForms.add(written);
      alternativeForms.push({
        writtenForm: written,
        formType: form.formType || 'OTHER',
        primary: Boolean(form.primary),
      });
    }
  }

  const seenReadings = new Set();
  const alternativeReadings = [];
  if (Array.isArray(word.readings)) {
    for (const item of word.readings) {
      const reading = typeof item?.reading === 'string' ? item.reading.trim() : '';
      if (!reading || reading === primaryHiragana || seenReadings.has(reading)) {
        continue;
      }
      seenReadings.add(reading);
      alternativeReadings.push({
        reading,
        romaji: typeof item.romaji === 'string' ? item.romaji.trim() : '',
        pitchAccent: item.pitchAccent || null,
        primary: Boolean(item.primary),
      });
    }
  }

  return { alternativeForms, alternativeReadings };
}

export function resolveSynonymSearchTarget(item) {
  if (!item || typeof item !== 'object') {
    return null;
  }
  if (item.type === 'grammar') {
    return null;
  }
  const rawWord = typeof item.word === 'string' ? item.word.trim() : '';
  if (!rawWord) {
    return null;
  }
  const cleanTerm = rawWord.replace(/\s*[（(][^）)]*[）)]\s*$/, '').trim();
  if (!cleanTerm || cleanTerm.startsWith('〜') || cleanTerm.startsWith('~')) {
    return null;
  }
  return buildDictionarySearchPath({ q: cleanTerm });
}

