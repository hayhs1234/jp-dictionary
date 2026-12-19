import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import AddToFlashcardControl from '../dictionary/AddToFlashcardControl.jsx';
import dictionaryService from '../../services/dictionaryService.js';
import { highlightKanaSegments } from '../../utils/kanaHelpers.js';
import { speakJapanese } from '../../utils/speech.js';

export default function KanaExampleWords({ char, examples = [] }) {
  const [resolvedMap, setResolvedMap] = useState({});
  const [loadingKey, setLoadingKey] = useState('');
  const [missingMap, setMissingMap] = useState({});

  useEffect(() => {
    setResolvedMap({});
    setLoadingKey('');
    setMissingMap({});
  }, [char]);

  const handleResolveWord = async (exItem) => {
    const key = `${exItem.word}-${exItem.reading}`;
    if (resolvedMap[key] || loadingKey === key) return;

    setLoadingKey(key);
    setMissingMap((prev) => ({ ...prev, [key]: false }));

    try {
      const queries = exItem.word !== exItem.reading ? [exItem.word, exItem.reading] : [exItem.reading];
      let matched = null;

      for (const q of queries) {
        const pageData = await dictionaryService.search({ q });
        const list = Array.isArray(pageData?.items) ? pageData.items : [];
        if (list.length > 0) {
          matched =
            list.find(
              (item) =>
                item.kanji === exItem.word ||
                item.term === exItem.word ||
                item.hiragana === exItem.reading ||
                item.reading === exItem.reading
            ) || list[0];
          if (matched?.id) {
            break;
          }
        }
      }

      if (matched?.id) {
        setResolvedMap((prev) => ({
          ...prev,
          [key]: {
            id: matched.id,
            kanji: matched.kanji || matched.term || exItem.word,
            hiragana: matched.hiragana || matched.reading || exItem.reading,
          },
        }));
      } else {
        setMissingMap((prev) => ({ ...prev, [key]: true }));
      }
    } catch {
      setMissingMap((prev) => ({ ...prev, [key]: true }));
    } finally {
      setLoadingKey('');
    }
  };

  if (!examples || examples.length === 0) {
    return null;
  }

  return (
    <div className="space-y-2.5">
      <div className="flex items-center justify-between">
        <h3 className="text-label-md font-label-md font-bold text-on-surface flex items-center gap-1.5">
          <Icon name="menu_book" className="text-lg text-primary" />
          <span>Từ vựng ví dụ chứa "{char}"</span>
        </h3>
      </div>

      <div className="space-y-2">
        {examples.map((exItem) => {
          const key = `${exItem.word}-${exItem.reading}`;
          const segments = highlightKanaSegments(exItem.reading, char);
          const resolvedWord = resolvedMap[key];
          const isResolving = loadingKey === key;
          const isMissing = Boolean(missingMap[key]);
          const searchTarget = exItem.word || exItem.reading;

          return (
            <div
              key={key}
              className="p-3 rounded-xl bg-surface-container-low border border-surface-container-high space-y-2"
            >
              <div className="flex items-start justify-between gap-2">
                <div className="min-w-0">
                  <div className="flex items-baseline flex-wrap gap-x-2 gap-y-0.5">
                    {exItem.word !== exItem.reading ? (
                      <>
                        <span className="font-kanji-headline text-lg font-bold text-on-surface">
                          {exItem.word}
                        </span>
                        <span className="text-body-sm text-on-surface-variant">
                          (
                          {segments.map((seg, idx) =>
                            seg.isMatch ? (
                              <span
                                key={idx}
                                className="text-primary font-bold bg-primary-fixed/50 px-0.5 rounded"
                              >
                                {seg.text}
                              </span>
                            ) : (
                              <span key={idx}>{seg.text}</span>
                            )
                          )}
                          )
                        </span>
                      </>
                    ) : (
                      <span className="font-kanji-headline text-lg font-bold text-on-surface">
                        {segments.map((seg, idx) =>
                          seg.isMatch ? (
                            <span
                              key={idx}
                              className="text-primary bg-primary-fixed/50 px-0.5 rounded"
                            >
                              {seg.text}
                            </span>
                          ) : (
                            <span key={idx}>{seg.text}</span>
                          )
                        )}
                      </span>
                    )}
                  </div>

                  <p className="text-body-sm text-on-surface-variant mt-0.5">
                    <span className="font-medium text-secondary">{exItem.romaji}</span>
                    <span className="mx-1.5 text-outline">•</span>
                    <span className="text-on-surface font-medium">{exItem.meaning}</span>
                  </p>
                </div>

                <button
                  type="button"
                  onClick={() => speakJapanese(exItem.reading)}
                  className="w-8 h-8 shrink-0 rounded-lg bg-surface-container-lowest border border-surface-container-high hover:border-primary hover:text-primary flex items-center justify-center text-on-surface-variant transition-colors cursor-pointer"
                  title={`Nghe phát âm ${exItem.reading}`}
                  aria-label={`Nghe phát âm ${exItem.reading}`}
                >
                  <Icon name="volume_up" className="text-base" />
                </button>
              </div>

              <div className="flex flex-wrap items-center gap-2 pt-1 border-t border-surface-container-high/70">
                <Link
                  to={`/search?q=${encodeURIComponent(searchTarget)}`}
                  className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-surface-container-lowest border border-surface-container-high hover:border-primary hover:text-primary text-label-sm font-semibold text-on-surface transition-colors"
                >
                  <Icon name="search" className="text-sm" />
                  <span>Tra từ điển</span>
                </Link>

                {resolvedWord ? (
                  <AddToFlashcardControl word={resolvedWord} />
                ) : (
                  <button
                    type="button"
                    onClick={() => handleResolveWord(exItem)}
                    disabled={isResolving}
                    className="inline-flex items-center gap-1 px-2.5 py-1 rounded-lg bg-surface-container-lowest border border-surface-container-high hover:border-secondary hover:text-secondary text-label-sm font-semibold text-on-surface-variant disabled:opacity-50 cursor-pointer transition-colors"
                  >
                    <Icon name={isResolving ? 'sync' : 'bookmark_add'} className="text-sm" />
                    <span>{isResolving ? 'Đang tìm...' : 'Lưu Flashcard'}</span>
                  </button>
                )}
              </div>

              {isMissing && (
                <p className="text-label-sm text-outline">
                  Chưa tìm thấy mã từ vựng khớp trong DB để lưu nhanh — bạn có thể bấm &ldquo;Tra từ điển&rdquo; để xem thêm.
                </p>
              )}
            </div>
          );
        })}
      </div>
    </div>
  );
}

