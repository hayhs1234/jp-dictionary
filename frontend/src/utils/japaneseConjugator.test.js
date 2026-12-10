import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import { buildWordConjugations } from './japaneseConjugator.js';

function formMap(result) {
  assert.ok(result && Array.isArray(result.forms), 'Expected conjugation result with forms');
  return Object.fromEntries(result.forms.map((f) => [f.key, f]));
}

describe('japaneseConjugator', () => {
  test('conjugates Ichidan (v1) verbs accurately', () => {
    const result = buildWordConjugations({
      kanji: '食べる',
      hiragana: 'たべる',
      partOfSpeech: 'v1 (Động từ nhóm 2)',
    });
    assert.equal(result.categoryLabel, 'Động từ nhóm 2 (Ichidan)');
    const map = formMap(result);
    assert.equal(map.polite.surface, '食べます');
    assert.equal(map.polite.reading, 'たべます');
    assert.equal(map.negative.surface, '食べない');
    assert.equal(map.past.surface, '食べた');
    assert.equal(map.te.surface, '食べて');
    assert.equal(map.potential.surface, '食べられる');
    assert.equal(map.conditional.surface, '食べれば');
    assert.equal(map.volitional.surface, '食べよう');
    assert.equal(map.passive.surface, '食べられる');
    assert.equal(map.causative.surface, '食べさせる');
  });

  test('conjugates Godan (v5*) verbs across endings and irregulars', () => {
    const nomu = formMap(
      buildWordConjugations({
        kanji: '飲む',
        hiragana: 'のむ',
        partOfSpeech: 'v5m (Động từ nhóm 1)',
      })
    );
    assert.equal(nomu.polite.surface, '飲みます');
    assert.equal(nomu.negative.surface, '飲まない');
    assert.equal(nomu.past.surface, '飲んだ');
    assert.equal(nomu.te.surface, '飲んで');
    assert.equal(nomu.potential.surface, '飲める');
    assert.equal(nomu.conditional.surface, '飲めば');
    assert.equal(nomu.volitional.surface, '飲もう');
    assert.equal(nomu.passive.surface, '飲まれる');
    assert.equal(nomu.causative.surface, '飲ませる');

    const kau = formMap(
      buildWordConjugations({
        kanji: '買う',
        hiragana: 'かう',
        partOfSpeech: 'v5u (Động từ nhóm 1)',
      })
    );
    assert.equal(kau.negative.surface, '買わない');
    assert.equal(kau.te.surface, '買って');

    const iku = formMap(
      buildWordConjugations({
        kanji: '行く',
        hiragana: 'いく',
        partOfSpeech: 'v5k-s (Động từ nhóm 1)',
      })
    );
    assert.equal(iku.past.surface, '行った');
    assert.equal(iku.past.reading, 'いった');
    assert.equal(iku.te.surface, '行って');
    assert.equal(iku.te.reading, 'いって');

    const aru = formMap(
      buildWordConjugations({
        kanji: 'ある',
        hiragana: 'ある',
        partOfSpeech: 'v5r-i',
      })
    );
    assert.equal(aru.negative.surface, 'ない');
    assert.equal(aru.polite.surface, 'あります');
  });

  test('conjugates Suru (n, vs) and Kuru (vk) verbs', () => {
    const benkyou = buildWordConjugations({
      kanji: '勉強',
      hiragana: 'べんきょう',
      partOfSpeech: 'n, vs (Danh từ / Động từ suru)',
    });
    assert.equal(benkyou.baseWord, '勉強する');
    const benkyouMap = formMap(benkyou);
    assert.equal(benkyouMap.polite.surface, '勉強します');
    assert.equal(benkyouMap.negative.surface, '勉強しない');
    assert.equal(benkyouMap.past.surface, '勉強した');
    assert.equal(benkyouMap.te.surface, '勉強して');
    assert.equal(benkyouMap.potential.surface, '勉強できる');
    assert.equal(benkyouMap.passive.surface, '勉強される');
    assert.equal(benkyouMap.causative.surface, '勉強させる');

    const kuru = formMap(
      buildWordConjugations({
        kanji: '来る',
        hiragana: 'くる',
        partOfSpeech: 'vk',
      })
    );
    assert.equal(kuru.polite.surface, '来ます');
    assert.equal(kuru.polite.reading, 'きます');
    assert.equal(kuru.negative.surface, '来ない');
    assert.equal(kuru.negative.reading, 'こない');
    assert.equal(kuru.past.surface, '来た');
    assert.equal(kuru.past.reading, 'きた');
    assert.equal(kuru.te.surface, '来て');
    assert.equal(kuru.potential.surface, '来られる');
    assert.equal(kuru.potential.reading, 'こられる');
  });

  test('conjugates i-adjectives, irregular ii, and na-adjectives', () => {
    const takai = formMap(
      buildWordConjugations({
        kanji: '高い',
        hiragana: 'たかい',
        partOfSpeech: 'adj-i (Tính từ đuôi i)',
      })
    );
    assert.equal(takai.polite.surface, '高いです');
    assert.equal(takai.negative.surface, '高くない');
    assert.equal(takai.past.surface, '高かった');
    assert.equal(takai.pastNegative.surface, '高くなかった');
    assert.equal(takai.te.surface, '高くて');
    assert.equal(takai.adverb.surface, '高く');

    const ii = formMap(
      buildWordConjugations({
        kanji: 'いい',
        hiragana: 'いい',
        partOfSpeech: 'adj-ix',
      })
    );
    assert.equal(ii.negative.surface, 'よくない');
    assert.equal(ii.past.surface, 'よかった');

    const shinsetsu = formMap(
      buildWordConjugations({
        kanji: '親切',
        hiragana: 'しんせつ',
        partOfSpeech: 'adj-na (Tính từ đuôi na)',
      })
    );
    assert.equal(shinsetsu.polite.surface, '親切です');
    assert.equal(shinsetsu.negative.surface, '親切じゃない');
    assert.equal(shinsetsu.past.surface, '親切だった');
    assert.equal(shinsetsu.te.surface, '親切で');
    assert.equal(shinsetsu.adverb.surface, '親切に');
  });

  test('returns null for nouns, adverbs, or unsupported entries', () => {
    assert.equal(
      buildWordConjugations({ kanji: '本', hiragana: 'ほん', partOfSpeech: 'n (Danh từ)' }),
      null
    );
    assert.equal(
      buildWordConjugations({ kanji: 'とても', hiragana: 'とても', partOfSpeech: 'adv (Phó từ)' }),
      null
    );
    assert.equal(buildWordConjugations(null), null);
  });
});

