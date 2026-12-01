import { KANA_DATA } from '../data/kanaData.js';
import { KANA_STROKES } from '../data/kanaStrokes.js';

const VALID_SCRIPTS = ['hiragana', 'katakana'];
const VALID_GROUPS = ['basic', 'dakuten', 'yoon'];

export function normalizeScript(script) {
  return VALID_SCRIPTS.includes(script) ? script : 'hiragana';
}

export function normalizeGroup(group) {
  return ['basic', 'dakuten', 'yoon', 'rules'].includes(group) ? group : 'basic';
}

export function getKanaRows(script, group) {
  const safeScript = normalizeScript(script);
  if (!VALID_GROUPS.includes(group)) {
    return [];
  }
  return KANA_DATA[safeScript]?.[group] || [];
}

export function getAllKanaEntries(script) {
  const safeScript = normalizeScript(script);
  const result = [];
  for (const group of VALID_GROUPS) {
    const rows = KANA_DATA[safeScript]?.[group] || [];
    for (const row of rows) {
      for (const item of row.items) {
        if (item) {
          result.push({
            script: safeScript,
            group,
            rowLabel: row.rowLabel,
            ...item,
          });
        }
      }
    }
  }
  return result;
}

export function findKanaEntry(char, preferredScript = 'hiragana') {
  if (!char || typeof char !== 'string') {
    return null;
  }
  const firstScript = normalizeScript(preferredScript);
  const secondScript = firstScript === 'hiragana' ? 'katakana' : 'hiragana';

  for (const script of [firstScript, secondScript]) {
    for (const group of VALID_GROUPS) {
      const rows = KANA_DATA[script]?.[group] || [];
      for (const row of rows) {
        for (const item of row.items) {
          if (item && item.char === char) {
            return {
              script,
              group,
              rowLabel: row.rowLabel,
              ...item,
            };
          }
        }
      }
    }
  }
  return null;
}

export function getDefaultKanaEntry(script = 'hiragana', group = 'basic') {
  const safeScript = normalizeScript(script);
  const safeGroup = VALID_GROUPS.includes(group) ? group : 'basic';
  const rows = getKanaRows(safeScript, safeGroup);
  for (const row of rows) {
    for (const item of row.items) {
      if (item) {
        return {
          script: safeScript,
          group: safeGroup,
          rowLabel: row.rowLabel,
          ...item,
        };
      }
    }
  }
  return null;
}

export function highlightKanaSegments(text, targetChar) {
  if (!text || typeof text !== 'string') {
    return [];
  }
  if (!targetChar || typeof targetChar !== 'string') {
    return [{ text, isMatch: false }];
  }

  const segments = [];
  let cursor = 0;
  while (cursor < text.length) {
    const matchIndex = text.indexOf(targetChar, cursor);
    if (matchIndex === -1) {
      segments.push({ text: text.slice(cursor), isMatch: false });
      break;
    }
    if (matchIndex > cursor) {
      segments.push({ text: text.slice(cursor, matchIndex), isMatch: false });
    }
    segments.push({ text: targetChar, isMatch: true });
    cursor = matchIndex + targetChar.length;
  }
  return segments;
}

export function getStrokeSequencesForKana(char) {
  if (!char || typeof char !== 'string') {
    return [];
  }
  if (KANA_STROKES[char]) {
    return [{ char, strokes: KANA_STROKES[char] }];
  }

  const chars = Array.from(char);
  if (chars.length > 1) {
    const sequences = chars
      .map((part) => (KANA_STROKES[part] ? { char: part, strokes: KANA_STROKES[part] } : null))
      .filter(Boolean);
    if (sequences.length === chars.length) {
      return sequences;
    }
  }
  return [];
}

export function parseSvgStartPoint(pathD) {
  if (!pathD || typeof pathD !== 'string') {
    return { x: 20, y: 20 };
  }
  const match = pathD.match(/[Mm]\s*(-?\d+(?:\.\d+)?)[,\s]+(-?\d+(?:\.\d+)?)/);
  if (!match) {
    return { x: 20, y: 20 };
  }
  return {
    x: Number.parseFloat(match[1]),
    y: Number.parseFloat(match[2]),
  };
}

