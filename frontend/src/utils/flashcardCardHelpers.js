export function isKanjiCard(card) {
  if (!card) {
    return false;
  }
  if (card.cardType) {
    return card.cardType === 'KANJI';
  }
  return Boolean(card.kanjiEntryId && !card.dictionaryEntryId);
}

export function countFlashcardsByType(cards = []) {
  const safeCards = Array.isArray(cards) ? cards : [];
  let kanjiCount = 0;
  for (const card of safeCards) {
    if (isKanjiCard(card)) {
      kanjiCount += 1;
    }
  }
  const total = safeCards.length;
  return {
    total,
    wordCount: total - kanjiCount,
    kanjiCount,
  };
}

export function filterFlashcardsByType(cards = [], filter = 'all') {
  const safeCards = Array.isArray(cards) ? cards : [];
  if (filter === 'kanji') {
    return safeCards.filter((card) => isKanjiCard(card));
  }
  if (filter === 'word') {
    return safeCards.filter((card) => !isKanjiCard(card));
  }
  return safeCards;
}

export function formatCardCountLabel(count) {
  return `${Number(count) || 0} thẻ`;
}

