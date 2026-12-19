import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import AddToFlashcardControl from '../dictionary/AddToFlashcardControl.jsx';
import dictionaryService from '../../services/dictionaryService.js';
import { speakJapanese } from '../../utils/speech.js';

export default function TokenLookupDrawer({ token, onClose }) {
  const [wordDetail, setWordDetail] = useState(null);
  const [searchCandidates, setSearchCandidates] = useState([]);
  const [isLoading, setIsLoading] = useState(false);

  useEffect(() => {
    let active = true;

    async function loadWord() {
      if (!token) {
        setWordDetail(null);
        setSearchCandidates([]);
        return;
      }

      setIsLoading(true);
      setWordDetail(null);
      setSearchCandidates([]);

      try {
        if (token.dictionaryEntryId) {
          const detail = await dictionaryService.getWordDetail(token.dictionaryEntryId);
          if (active) {
            setWordDetail(detail);
          }
          return;
        }

        const lookupTerm = token.lemma || token.surface;
        if (lookupTerm) {
          const pageData = await dictionaryService.search({ q: lookupTerm });
          const matches = Array.isArray(pageData?.items) ? pageData.items : [];
          if (active && matches.length > 0) {
            setSearchCandidates(matches.slice(0, 3));
            if (matches[0]?.id) {
              const detail = await dictionaryService.getWordDetail(matches[0].id);
              if (active) {
                setWordDetail(detail);
              }
            }
          }
        }
      } catch {
        // Keep token morphological card visible even if dictionary lookup fails
      } finally {
        if (active) {
          setIsLoading(false);
        }
      }
    }

    loadWord();
    return () => {
      active = false;
    };
  }, [token]);

  if (!token) {
    return null;
  }

  return (
    <aside className="bg-surface-container-lowest border border-primary/30 rounded-xl p-space-md shadow-md space-y-space-md">
      <div className="flex items-start justify-between gap-3 border-b border-surface-container-high pb-space-sm">
        <div>
          <div className="flex items-center gap-2 flex-wrap">
            <span className="text-2xl font-bold text-primary font-kanji-headline">
              {token.surface}
            </span>
            {token.reading && token.reading !== token.surface && (
              <span className="text-body-md text-on-surface-variant">({token.reading})</span>
            )}
            <button
              type="button"
              onClick={() => speakJapanese(token.surface)}
              className="p-1 rounded-full hover:bg-surface-container-low text-primary transition-colors"
              title="Phát âm từ này"
            >
              <Icon name="volume_up" className="text-lg" />
            </button>
          </div>
          <div className="flex flex-wrap items-center gap-2 mt-1 text-label-sm">
            <span className="px-2 py-0.5 rounded bg-surface-container text-on-surface font-semibold">
              {token.partOfSpeechLabel || token.partOfSpeech}
            </span>
            {token.lemma && token.lemma !== token.surface && (
              <span className="text-on-surface-variant">
                Dạng gốc: <strong className="text-on-surface">{token.lemma}</strong>
              </span>
            )}
          </div>
        </div>
        <button
          type="button"
          onClick={onClose}
          className="p-1 rounded-lg text-outline hover:text-on-surface hover:bg-surface-container-low"
          title="Đóng bảng tra từ"
        >
          <Icon name="close" className="text-lg" />
        </button>
      </div>

      {token.particleHint && (
        <div className="p-3 rounded-lg bg-secondary-fixed/40 border border-secondary/30 text-body-sm text-on-surface">
          <span className="font-bold text-secondary">Chức năng trợ từ: </span>
          {token.particleHint}
        </div>
      )}

      {isLoading ? (
        <div className="space-y-2 animate-pulse py-2">
          <div className="h-4 w-1/2 bg-surface-container rounded" />
          <div className="h-10 w-full bg-surface-container-low rounded" />
        </div>
      ) : wordDetail ? (
        <div className="space-y-space-sm">
          <div className="flex items-center justify-between gap-2 flex-wrap">
            <div>
              <p className="text-body-md font-bold text-on-surface">{wordDetail.primaryMeaning}</p>
              {wordDetail.hanViet && (
                <p className="text-label-sm text-secondary font-semibold">
                  Hán Việt: {wordDetail.hanViet}
                </p>
              )}
            </div>
            {wordDetail.jlptLevel && (
              <span className="px-2 py-0.5 rounded bg-secondary-container text-on-secondary-container text-label-sm font-bold">
                {wordDetail.jlptLevel}
              </span>
            )}
          </div>

          {wordDetail.senses && wordDetail.senses.length > 0 && (
            <ul className="space-y-1 text-body-sm text-on-surface-variant list-disc list-inside">
              {wordDetail.senses.slice(0, 3).map((sense, i) => (
                <li key={i}>{sense.meaning}</li>
              ))}
            </ul>
          )}

          <div className="pt-2 flex flex-wrap items-center justify-between gap-2 border-t border-surface-container-high">
            <AddToFlashcardControl word={wordDetail} />
            <Link
              to={`/search?q=${encodeURIComponent(token.lemma || token.surface)}`}
              className="text-label-sm font-semibold text-primary hover:underline flex items-center space-x-1"
            >
              <span>Xem đầy đủ trong từ điển</span>
              <Icon name="open_in_new" className="text-sm" />
            </Link>
          </div>
        </div>
      ) : (
        <div className="space-y-2 text-body-sm text-on-surface-variant">
          {searchCandidates.length > 0 ? (
            <p>Tìm thấy từ gần khớp trong từ điển.</p>
          ) : (
            <p>Chưa có mục từ khớp trực tiếp trong kho từ điển nội bộ cho "{token.lemma || token.surface}".</p>
          )}
          <Link
            to={`/search?q=${encodeURIComponent(token.lemma || token.surface)}`}
            className="inline-flex items-center space-x-1 text-label-sm font-semibold text-primary hover:underline"
          >
            <span>Tìm thủ công trong từ điển</span>
            <Icon name="search" className="text-sm" />
          </Link>
        </div>
      )}
    </aside>
  );
}

