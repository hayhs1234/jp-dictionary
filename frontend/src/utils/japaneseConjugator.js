const GODAN_ROWS = {
  う: { a: 'わ', i: 'い', e: 'え', o: 'おう', te: 'って', ta: 'った' },
  く: { a: 'か', i: 'き', e: 'け', o: 'こう', te: 'いて', ta: 'いた' },
  ぐ: { a: 'が', i: 'ぎ', e: 'げ', o: 'ごう', te: 'いで', ta: 'いだ' },
  す: { a: 'さ', i: 'し', e: 'せ', o: 'そう', te: 'して', ta: 'した' },
  つ: { a: 'た', i: 'ち', e: 'て', o: 'とう', te: 'って', ta: 'った' },
  ぬ: { a: 'な', i: 'に', e: 'ね', o: 'のう', te: 'んで', ta: 'んだ' },
  ぶ: { a: 'ば', i: 'び', e: 'べ', o: 'ぼう', te: 'んで', ta: 'んだ' },
  む: { a: 'ま', i: 'み', e: 'め', o: 'もう', te: 'んで', ta: 'んだ' },
  る: { a: 'ら', i: 'り', e: 'れ', o: 'ろう', te: 'って', ta: 'った' },
};

const GODAN_TAG_ENDINGS = {
  v5u: 'う',
  'v5u-s': 'う',
  v5k: 'く',
  'v5k-s': 'く',
  v5g: 'ぐ',
  v5s: 'す',
  v5t: 'つ',
  v5n: 'ぬ',
  v5b: 'ぶ',
  v5m: 'む',
  v5r: 'る',
  'v5r-i': 'る',
};

function extractPosTags(rawPos = '') {
  const lower = String(rawPos || '').trim().toLowerCase();
  if (!lower) return [];
  let cutIdx = lower.length;
  const parenIdx = lower.indexOf('(');
  const bracketIdx = lower.indexOf('[');
  if (parenIdx >= 0) cutIdx = Math.min(cutIdx, parenIdx);
  if (bracketIdx >= 0) cutIdx = Math.min(cutIdx, bracketIdx);
  return lower
    .slice(0, cutIdx)
    .split(',')
    .map((t) => t.trim())
    .filter(Boolean);
}

function resolveWordGrammarClass(word) {
  const surface = String(word?.kanji || word?.hiragana || '').trim();
  const reading = String(word?.hiragana || surface).trim();
  if (!surface) return null;

  const candidatePos = [
    word?.partOfSpeech,
    ...(Array.isArray(word?.senses) ? word.senses.map((s) => s?.partOfSpeech) : []),
  ].filter(Boolean);

  for (const rawPos of candidatePos) {
    const tags = extractPosTags(rawPos);
    const lower = String(rawPos).toLowerCase();

    if (tags.includes('vk') || (lower.includes('nhóm 3') && (surface === '来る' || reading === 'くる'))) {
      return 'KURU';
    }
    if (tags.some((t) => t === 'vs' || t.startsWith('vs-')) || lower.includes('suru') || lower.includes('nhóm 3')) {
      return 'SURU';
    }
    if (tags.some((t) => t === 'v1' || t.startsWith('v1-')) || lower.includes('nhóm 2')) {
      if (reading.endsWith('る')) return 'ICHIDAN';
    }
    const godanTag = tags.find((t) => Object.hasOwn(GODAN_TAG_ENDINGS, t));
    if (godanTag) {
      if (godanTag === 'v5k-s') return 'GODAN_IKU';
      if (godanTag === 'v5r-i') return 'GODAN_ARU';
      return `GODAN:${GODAN_TAG_ENDINGS[godanTag]}`;
    }
    if (lower.includes('nhóm 1')) {
      const last = reading.slice(-1);
      if (surface === '行く' || reading === 'いく') return 'GODAN_IKU';
      if (surface === 'ある' || reading === 'ある') return 'GODAN_ARU';
      if (Object.hasOwn(GODAN_ROWS, last)) return `GODAN:${last}`;
    }
    if (tags.includes('adj-ix') || ((tags.includes('adj-i') || lower.includes('đuôi i')) && (surface === 'いい' || surface === '良い') && reading === 'いい')) {
      return 'ADJ_II';
    }
    if (tags.includes('adj-i') || lower.includes('đuôi i')) {
      if (reading.endsWith('い')) return 'ADJ_I';
    }
    if (tags.includes('adj-na') || lower.includes('đuôi na')) {
      return 'ADJ_NA';
    }
  }
  return null;
}

function makeForm(key, label, jpLabel, surface, reading) {
  return { key, label, jpLabel, surface, reading };
}

function conjugateIchidan(surface, reading) {
  const sStem = surface.slice(0, -1);
  const rStem = reading.slice(0, -1);
  return {
    categoryLabel: 'Động từ nhóm 2 (Ichidan)',
    baseWord: surface,
    forms: [
      makeForm('dictionary', 'Thể từ điển', '辞書形', surface, reading),
      makeForm('polite', 'Thể lịch sự', 'ます形', `${sStem}ます`, `${rStem}ます`),
      makeForm('negative', 'Thể phủ định', 'ない形', `${sStem}ない`, `${rStem}ない`),
      makeForm('past', 'Thể quá khứ', 'た形', `${sStem}た`, `${rStem}た`),
      makeForm('te', 'Thể nối', 'て形', `${sStem}て`, `${rStem}て`),
      makeForm('potential', 'Thể khả năng', '可能形', `${sStem}られる`, `${rStem}られる`),
      makeForm('conditional', 'Thể điều kiện', 'ば形', `${sStem}れば`, `${rStem}れば`),
      makeForm('volitional', 'Thể ý chí', '意向形', `${sStem}よう`, `${rStem}よう`),
      makeForm('passive', 'Thể bị động', '受身形', `${sStem}られる`, `${rStem}られる`),
      makeForm('causative', 'Thể sai khiến', '使役形', `${sStem}させる`, `${rStem}させる`),
    ],
  };
}

function conjugateGodan(surface, reading, ending, specialType = null) {
  const row = GODAN_ROWS[ending];
  if (!row || !reading.endsWith(ending)) return null;
  const sStem = surface.endsWith(ending) ? surface.slice(0, -1) : surface;
  const rStem = reading.slice(0, -1);

  const negSurface = specialType === 'ARU' ? 'ない' : `${sStem}${row.a}ない`;
  const negReading = specialType === 'ARU' ? 'ない' : `${rStem}${row.a}ない`;
  const teSuffix = specialType === 'IKU' ? 'って' : row.te;
  const taSuffix = specialType === 'IKU' ? 'った' : row.ta;

  return {
    categoryLabel: 'Động từ nhóm 1 (Godan)',
    baseWord: surface,
    forms: [
      makeForm('dictionary', 'Thể từ điển', '辞書形', surface, reading),
      makeForm('polite', 'Thể lịch sự', 'ます形', `${sStem}${row.i}ます`, `${rStem}${row.i}ます`),
      makeForm('negative', 'Thể phủ định', 'ない形', negSurface, negReading),
      makeForm('past', 'Thể quá khứ', 'た形', `${sStem}${taSuffix}`, `${rStem}${taSuffix}`),
      makeForm('te', 'Thể nối', 'て形', `${sStem}${teSuffix}`, `${rStem}${teSuffix}`),
      makeForm('potential', 'Thể khả năng', '可能形', `${sStem}${row.e}る`, `${rStem}${row.e}る`),
      makeForm('conditional', 'Thể điều kiện', 'ば形', `${sStem}${row.e}ば`, `${rStem}${row.e}ば`),
      makeForm('volitional', 'Thể ý chí', '意向形', `${sStem}${row.o}`, `${rStem}${row.o}`),
      makeForm('passive', 'Thể bị động', '受身形', `${sStem}${row.a}れる`, `${rStem}${row.a}れる`),
      makeForm('causative', 'Thể sai khiến', '使役形', `${sStem}${row.a}せる`, `${rStem}${row.a}せる`),
    ],
  };
}

function conjugateSuru(surface, reading) {
  const sBase = surface.endsWith('する') ? surface.slice(0, -2) : surface;
  const rBase = reading.endsWith('する') ? reading.slice(0, -2) : reading;
  const baseWord = `${sBase}する`;
  const baseReading = `${rBase}する`;
  return {
    categoryLabel: 'Động từ nhóm 3 (Suru)',
    baseWord,
    forms: [
      makeForm('dictionary', 'Thể từ điển', '辞書形', baseWord, baseReading),
      makeForm('polite', 'Thể lịch sự', 'ます形', `${sBase}します`, `${rBase}します`),
      makeForm('negative', 'Thể phủ định', 'ない形', `${sBase}しない`, `${rBase}しない`),
      makeForm('past', 'Thể quá khứ', 'た形', `${sBase}した`, `${rBase}した`),
      makeForm('te', 'Thể nối', 'て形', `${sBase}して`, `${rBase}して`),
      makeForm('potential', 'Thể khả năng', '可能形', `${sBase}できる`, `${rBase}できる`),
      makeForm('conditional', 'Thể điều kiện', 'ば形', `${sBase}すれば`, `${rBase}すれば`),
      makeForm('volitional', 'Thể ý chí', '意向形', `${sBase}しよう`, `${rBase}しよう`),
      makeForm('passive', 'Thể bị động', '受身形', `${sBase}される`, `${rBase}される`),
      makeForm('causative', 'Thể sai khiến', '使役形', `${sBase}させる`, `${rBase}させる`),
    ],
  };
}

function conjugateKuru(surface, reading) {
  const endsWithKanjiKuru = surface.endsWith('来る');
  const sPrefix = surface.endsWith('来る') || surface.endsWith('くる') ? surface.slice(0, -2) : '';
  const rPrefix = reading.endsWith('くる') ? reading.slice(0, -2) : '';
  const kiStem = endsWithKanjiKuru ? `${sPrefix}来` : `${sPrefix}き`;
  const koStem = endsWithKanjiKuru ? `${sPrefix}来` : `${sPrefix}こ`;
  const kuStem = endsWithKanjiKuru ? `${sPrefix}来` : `${sPrefix}く`;
  return {
    categoryLabel: 'Động từ nhóm 3 (Kuru)',
    baseWord: `${kuStem}る`,
    forms: [
      makeForm('dictionary', 'Thể từ điển', '辞書形', `${kuStem}る`, `${rPrefix}くる`),
      makeForm('polite', 'Thể lịch sự', 'ます形', `${kiStem}ます`, `${rPrefix}きます`),
      makeForm('negative', 'Thể phủ định', 'ない形', `${koStem}ない`, `${rPrefix}こない`),
      makeForm('past', 'Thể quá khứ', 'た形', `${kiStem}た`, `${rPrefix}きた`),
      makeForm('te', 'Thể nối', 'て形', `${kiStem}て`, `${rPrefix}きて`),
      makeForm('potential', 'Thể khả năng', '可能形', `${koStem}られる`, `${rPrefix}こられる`),
      makeForm('conditional', 'Thể điều kiện', 'ば形', `${kuStem}れば`, `${rPrefix}くれば`),
      makeForm('volitional', 'Thể ý chí', '意向形', `${koStem}よう`, `${rPrefix}こよう`),
      makeForm('passive', 'Thể bị động', '受身形', `${koStem}られる`, `${rPrefix}こられる`),
      makeForm('causative', 'Thể sai khiến', '使役形', `${koStem}させる`, `${rPrefix}こさせる`),
    ],
  };
}

function conjugateIAdj(surface, reading, isIrregularIi = false) {
  const sStem = isIrregularIi ? 'よ' : surface.slice(0, -1);
  const rStem = isIrregularIi ? 'よ' : reading.slice(0, -1);
  return {
    categoryLabel: 'Tính từ đuôi -i',
    baseWord: surface,
    forms: [
      makeForm('polite', 'Lịch sự', '丁寧形', `${surface}です`, `${reading}です`),
      makeForm('negative', 'Phủ định', 'ない形', `${sStem}くない`, `${rStem}くない`),
      makeForm('past', 'Quá khứ', 'た形', `${sStem}かった`, `${rStem}かった`),
      makeForm('pastNegative', 'Quá khứ phủ định', 'なかった形', `${sStem}くなかった`, `${rStem}くなかった`),
      makeForm('te', 'Thể nối', 'て形', `${sStem}くて`, `${rStem}くて`),
      makeForm('adverb', 'Trạng từ', '副詞形', `${sStem}く`, `${rStem}く`),
    ],
  };
}

function conjugateNaAdj(surface, reading) {
  const sStem = surface.endsWith('だ') ? surface.slice(0, -1) : surface;
  const rStem = reading.endsWith('だ') ? reading.slice(0, -1) : reading;
  return {
    categoryLabel: 'Tính từ đuôi -na',
    baseWord: sStem,
    forms: [
      makeForm('polite', 'Lịch sự', '丁寧形', `${sStem}です`, `${rStem}です`),
      makeForm('negative', 'Phủ định', 'じゃない形', `${sStem}じゃない`, `${rStem}じゃない`),
      makeForm('past', 'Quá khứ', 'だった形', `${sStem}だった`, `${rStem}だった`),
      makeForm('pastNegative', 'Quá khứ phủ định', 'じゃなかった形', `${sStem}じゃなかった`, `${rStem}じゃなかった`),
      makeForm('te', 'Thể nối', 'て形', `${sStem}で`, `${rStem}で`),
      makeForm('adverb', 'Trạng từ', '副詞形', `${sStem}に`, `${rStem}に`),
    ],
  };
}

export function buildWordConjugations(word) {
  if (!word || typeof word !== 'object') {
    return null;
  }
  const grammarClass = resolveWordGrammarClass(word);
  if (!grammarClass) {
    return null;
  }

  const surface = String(word.kanji || word.hiragana || '').trim();
  const reading = String(word.hiragana || surface).trim();
  if (!surface || !reading) {
    return null;
  }

  if (grammarClass === 'ICHIDAN') return conjugateIchidan(surface, reading);
  if (grammarClass === 'GODAN_IKU') return conjugateGodan(surface, reading, 'く', 'IKU');
  if (grammarClass === 'GODAN_ARU') return conjugateGodan(surface, reading, 'る', 'ARU');
  if (grammarClass.startsWith('GODAN:')) return conjugateGodan(surface, reading, grammarClass.slice(6));
  if (grammarClass === 'SURU') return conjugateSuru(surface, reading);
  if (grammarClass === 'KURU') return conjugateKuru(surface, reading);
  if (grammarClass === 'ADJ_II') return conjugateIAdj(surface, reading, true);
  if (grammarClass === 'ADJ_I') return conjugateIAdj(surface, reading, false);
  if (grammarClass === 'ADJ_NA') return conjugateNaAdj(surface, reading);
  return null;
}
