const DEFAULT_MAX_PENDING_KANJI = 6;

export function extractPendingKanjiChars(word, maxChars = DEFAULT_MAX_PENDING_KANJI) {
  const list = Array.isArray(word?.kanjiBreakdown) ? word.kanjiBreakdown : [];
  if (list.length === 0 || maxChars <= 0) {
    return [];
  }

  const seen = new Set();
  const pending = [];
  for (const item of list) {
    const ch = typeof item?.character === 'string' ? item.character.trim() : '';
    if (!ch || seen.has(ch)) {
      continue;
    }
    const needsEnrich = Boolean(item.pendingEnrichment) || item.strokeCount == null;
    if (needsEnrich) {
      seen.add(ch);
      pending.push(ch);
      if (pending.length >= maxChars) {
        break;
      }
    }
  }
  return pending;
}

export function mergeEnrichedKanjiIntoWord(word, resolvedByChar) {
  if (!word || !Array.isArray(word.kanjiBreakdown) || !(resolvedByChar instanceof Map)) {
    return word;
  }

  let changed = false;
  const nextBreakdown = word.kanjiBreakdown.map((item) => {
    const ch = typeof item?.character === 'string' ? item.character.trim() : '';
    if (!ch || !resolvedByChar.has(ch)) {
      return item;
    }
    changed = true;
    const resolved = resolvedByChar.get(ch);
    if (resolved && resolved.character) {
      return {
        ...item,
        ...resolved,
        pendingEnrichment: false,
      };
    }
    return {
      ...item,
      pendingEnrichment: false,
    };
  });

  if (!changed) {
    return word;
  }

  return {
    ...word,
    kanjiBreakdown: nextBreakdown,
  };
}

