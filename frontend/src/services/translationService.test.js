import { describe, test } from 'node:test';
import assert from 'node:assert/strict';
import translationService, { normalizeTranslatePayload } from './translationService.js';

describe('Frontend translationService unit tests', () => {
  test('normalizeTranslatePayload trims text and sets defaults', () => {
    const payload = normalizeTranslatePayload({
      text: '  森を歩く。  ',
    });

    assert.deepEqual(payload, {
      text: '森を歩く。',
      sourceLang: 'ja',
      targetLang: 'vi',
      tone: 'default',
      includeAnalysis: true,
    });
  });

  test('translate rejects blank text before making HTTP call', async () => {
    await assert.rejects(
      () => translationService.translate({ text: '   ', sourceLang: 'ja', targetLang: 'vi' }),
      /Vui lòng nhập câu hoặc đoạn văn cần dịch/
    );
  });

  test('translate rejects identical source and target language', async () => {
    await assert.rejects(
      () => translationService.translate({ text: 'こんにちは', sourceLang: 'ja', targetLang: 'ja' }),
      /Ngôn ngữ nguồn và ngôn ngữ đích phải khác nhau/
    );
  });
});

