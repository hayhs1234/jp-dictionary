import { useMemo, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import AddToFlashcardControl from '../dictionary/AddToFlashcardControl.jsx';
import { speakJapanese } from '../../utils/speech.js';
import JlptTopicHeaderCard from './JlptTopicHeaderCard.jsx';

export default function JlptKanjiGroupDetail({
  topicDetail,
  pendingItemId = null,
  onBack,
  onToggleLearned,
  onOpenQuiz,
  onOpenBatchFlashcard,
}) {
  const [filter, setFilter] = useState('all');

  const items = topicDetail?.kanjiItems || [];
  const filteredItems = useMemo(() => {
    if (filter === 'learned') return items.filter((item) => item.learned);
    if (filter === 'unlearned') return items.filter((item) => !item.learned);
    return items;
  }, [items, filter]);

  return (
    <div className="space-y-space-md">
      <JlptTopicHeaderCard
        topic={topicDetail?.topic}
        filter={filter}
        onFilterChange={setFilter}
        onBack={onBack}
        onOpenQuiz={onOpenQuiz}
        extraAction={
          onOpenBatchFlashcard ? (
            <button
              type="button"
              onClick={onOpenBatchFlashcard}
              className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-lg border border-outline-variant bg-surface-container-low hover:bg-primary-fixed/40 text-primary text-label-md font-semibold cursor-pointer transition-colors"
            >
              <Icon name="library_add" className="text-lg" />
              <span>Lưu cả nhóm vào Flashcard</span>
            </button>
          ) : null
        }
      />

      {filteredItems.length === 0 ? (
        <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl text-center text-body-md text-on-surface-variant">
          Không có chữ Hán nào phù hợp với bộ lọc hiện tại.
        </div>
      ) : (
        <div className="grid grid-cols-1 md:grid-cols-2 gap-space-md">
          {filteredItems.map((item) => {
            const isPending = Number(pendingItemId) === Number(item.itemId);
            const firstSpeakText = item.sampleWords
              ? item.sampleWords.split(/[（(]/)[0].trim()
              : item.character;

            return (
              <article
                key={item.itemId}
                className={`p-space-md rounded-xl border flex flex-col justify-between space-y-3 transition-colors ${
                  item.learned
                    ? 'bg-secondary-container/15 border-secondary/35'
                    : 'bg-surface-container-lowest border-surface-container-high'
                }`}
              >
                <div className="space-y-3">
                  <div className="flex items-start justify-between gap-3">
                    <div className="flex items-start gap-3">
                      <div className="w-16 h-16 rounded-xl bg-surface-container-lowest border border-outline-variant kanji-grid-bg flex items-center justify-center shrink-0">
                        <span className="font-kanji-headline text-4xl text-primary font-bold">
                          {item.character}
                        </span>
                      </div>

                      <div className="space-y-1">
                        <h3 className="text-title-sm font-bold text-on-surface">{item.hanViet}</h3>
                        <div className="flex flex-wrap items-center gap-1.5 text-label-sm">
                          <span className="px-2 py-0.5 rounded bg-surface-container text-on-surface font-semibold">
                            {item.strokeCount} nét
                          </span>
                          {item.radicals && (
                            <span className="px-2 py-0.5 rounded bg-surface-container-low border border-surface-container-high text-on-surface-variant">
                              Bộ: {item.radicals}
                            </span>
                          )}
                        </div>
                      </div>
                    </div>

                    <button
                      type="button"
                      onClick={() => speakJapanese(firstSpeakText)}
                      className="w-8 h-8 rounded-full bg-surface-container-low hover:bg-primary-fixed border border-outline-variant text-primary flex items-center justify-center shrink-0 cursor-pointer"
                      title="Nghe từ mẫu"
                    >
                      <Icon name="volume_up" className="text-lg" />
                    </button>
                  </div>

                  <div className="space-y-1 text-body-sm text-on-surface-variant">
                    <p>
                      <strong className="text-on-surface">Âm On:</strong>{' '}
                      {item.onReadings || 'Không có'} •{' '}
                      <strong className="text-on-surface">Âm Kun:</strong>{' '}
                      {item.kunReadings || 'Không có'}
                    </p>
                    <p>
                      <strong className="text-on-surface">Nghĩa:</strong> {item.meaning}
                    </p>
                  </div>

                  {item.mnemonicNote && (
                    <p className="text-body-sm bg-surface-container-low px-3 py-2 rounded-lg text-on-surface-variant">
                      <strong className="text-primary">Mẹo nhớ:</strong> {item.mnemonicNote}
                    </p>
                  )}

                  {item.sampleWords && (
                    <p className="text-body-sm text-secondary font-medium">
                      <strong className="text-on-surface">
                        Từ vựng {topicDetail?.topic?.jlptLevel || 'JLPT'} hay gặp:
                      </strong>{' '}
                      {item.sampleWords}
                    </p>
                  )}
                </div>

                <div className="pt-2 border-t border-surface-container-high flex flex-wrap items-center justify-between gap-2">
                  <div className="flex flex-wrap items-center gap-2">
                    <Link
                      to={`/kanji?char=${encodeURIComponent(item.character)}`}
                      className="inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg border border-outline-variant bg-surface-container-low hover:border-primary hover:text-primary text-on-surface-variant text-label-md font-semibold transition-colors"
                    >
                      <Icon name="draw" className="text-base" />
                      <span>Luyện viết</span>
                    </Link>

                    <AddToFlashcardControl
                      itemType="KANJI"
                      kanji={{
                        id: item.itemId,
                        character: item.character,
                        hanViet: item.hanViet,
                        meaning: item.meaning,
                      }}
                      compact
                      align="left"
                    />
                  </div>

                  <button
                    type="button"
                    disabled={isPending}
                    onClick={() => onToggleLearned('KANJI', item.itemId, !item.learned)}
                    className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg border text-label-md font-semibold transition-colors cursor-pointer disabled:opacity-50 ${
                      item.learned
                        ? 'bg-secondary text-on-secondary border-secondary'
                        : 'bg-surface-container-low text-on-surface border-outline-variant hover:border-primary hover:text-primary'
                    }`}
                  >
                    <Icon
                      name={item.learned ? 'check_circle' : 'radio_button_unchecked'}
                      className="text-base"
                    />
                    <span>{item.learned ? 'Đã thuộc' : 'Đánh dấu thuộc'}</span>
                  </button>
                </div>
              </article>
            );
          })}
        </div>
      )}

      <div className="p-space-md rounded-xl bg-primary-fixed/30 border border-primary/25 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
        <div>
          <h3 className="text-title-sm font-bold text-on-surface">
            Kiểm tra nhanh nhận diện Kanji nhóm này
          </h3>
          <p className="text-body-sm text-on-surface-variant">
            Luyện nhớ âm Hán Việt và nghĩa qua bài trắc nghiệm ngắn ngay tại đây.
          </p>
        </div>
        <button
          type="button"
          onClick={onOpenQuiz}
          className="shrink-0 inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary text-on-primary text-label-md font-semibold hover:bg-primary-container cursor-pointer"
        >
          <Icon name="quiz" className="text-lg" />
          <span>Làm Mini-quiz ngay</span>
        </button>
      </div>
    </div>
  );
}

