export function shuffleCards(items = [], randomFn = Math.random) {
  const copy = Array.isArray(items) ? [...items] : [];
  for (let i = copy.length - 1; i > 0; i -= 1) {
    const j = Math.floor(randomFn() * (i + 1));
    [copy[i], copy[j]] = [copy[j], copy[i]];
  }
  return copy;
}

export function requeueCardInSession(remainingQueue = [], cardItem, delaySlots = 3) {
  const queue = Array.isArray(remainingQueue) ? [...remainingQueue] : [];
  if (!cardItem) {
    return queue;
  }
  const safeIndex = Math.min(Math.max(0, delaySlots), queue.length);
  queue.splice(safeIndex, 0, cardItem);
  return queue;
}

export function buildCramSessionCards(cards = []) {
  if (!Array.isArray(cards)) {
    return [];
  }
  return cards.map((card) => ({
    flashcard: card,
    intervalPreviews: null,
  }));
}

export function summarizeStudyHistory(history = []) {
  const summary = {
    totalAttempts: 0,
    AGAIN: 0,
    HARD: 0,
    GOOD: 0,
    EASY: 0,
    knowCount: 0,
    stillLearningCount: 0,
  };
  if (!Array.isArray(history)) {
    return summary;
  }
  for (const entry of history) {
    summary.totalAttempts += 1;
    if (entry?.rating && Object.hasOwn(summary, entry.rating)) {
      summary[entry.rating] += 1;
    }
    if (entry?.outcome === 'KNOW') {
      summary.knowCount += 1;
    } else if (entry?.outcome === 'STILL_LEARNING') {
      summary.stillLearningCount += 1;
    }
  }
  return summary;
}

export function formatDurationMs(ms = 0) {
  const totalSeconds = Math.max(0, Math.round((Number(ms) || 0) / 1000));
  if (totalSeconds < 60) {
    return `${totalSeconds} giây`;
  }
  const minutes = Math.floor(totalSeconds / 60);
  const seconds = totalSeconds % 60;
  return seconds > 0 ? `${minutes} phút ${seconds} giây` : `${minutes} phút`;
}

