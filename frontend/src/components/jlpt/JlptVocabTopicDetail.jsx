import { useMemo, useState } from 'react';
import Icon from '../common/Icon.jsx';
import AddToFlashcardControl from '../dictionary/AddToFlashcardControl.jsx';
import { speakJapanese } from '../../utils/speech.js';
import JlptTopicHeaderCard from './JlptTopicHeaderCard.jsx';

export default function JlptVocabTopicDetail({
  topicDetail,
  pendingItemId = null,
  onBack,
  onToggleLearned,
  onOpenQuiz,
  onOpenBatchFlashcard,
  onInspectWord,
}) {
  const [filter, setFilter] = useState('all');

  const items = topicDetail?.vocabItems || [];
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
          <button
            type="button"
            onClick={onOpenBatchFlashcard}
            className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-lg border border-outline-variant bg-surface-container-low hover:bg-primary-fixed/40 text-primary text-label-md font-semibold cursor-pointer transition-colors"
          >
            <Icon name="library_add" className="text-lg" />
            <span>Lưu cả chủ đề vào Flashcard</span>
          </button>
        }
      />

      {filteredItems.length === 0 ? (
        <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl text-center text-body-md text-on-surface-variant">
          Không có từ vựng nào phù hợp với bộ lọc hiện tại.
        </div>
      ) : (
        <div className="space-y-space-sm">
          {filteredItems.map((item, idx) => {
            const isPending = Number(pendingItemId) === Number(item.itemId);
            const showReadingInline =
              item.reading && item.writtenForm && item.reading !== item.writtenForm;

            return (
              <article
                key={item.itemId}
                className={`p-space-md rounded-xl border transition-colors ${
                  item.learned
                    ? 'bg-secondary-container/15 border-secondary/35'
                    : 'bg-surface-container-lowest border-surface-container-high'
                }`}
              >
                <div className="flex flex-col lg:flex-row lg:items-start justify-between gap-4">
                  <div className="space-y-2 flex-1">
                    <div className="flex flex-wrap items-center gap-3">
                      <span className="text-label-sm font-bold text-outline w-6">
                        #{item.displayOrder || idx + 1}
                      </span>

                      <div className="flex items-baseline gap-2.5">
                        <h3 className="font-kanji-headline text-2xl font-bold text-on-surface">
                          {showReadingInline ? (
                            <ruby>
                              {item.writtenForm}
                              <rt>{item.reading}</rt>
                            </ruby>
                          ) : (
                            item.writtenForm || item.reading
                          )}
                        </h3>
                        <button
                          type="button"
                          onClick={() => speakJapanese(item.writtenForm || item.reading)}
                          className="w-8 h-8 rounded-full bg-surface-container-low hover:bg-primary-fixed border border-outline-variant text-primary flex items-center justify-center cursor-pointer"
                          title="Nghe phát âm"
                        >
                          <Icon name="volume_up" className="text-lg" />
                        </button>
                      </div>

                      {item.romaji && (
                        <span className="px-2 py-0.5 rounded bg-surface-container text-label-sm font-medium text-on-surface-variant">
                          {item.romaji}
                        </span>
                      )}
                      {item.partOfSpeech && (
                        <span className="px-2 py-0.5 rounded bg-secondary-fixed text-on-secondary-fixed-variant text-label-sm font-bold">
                          {item.partOfSpeech}
                        </span>
                      )}
                      {item.pitchAccent && (
                        <span className="text-label-sm text-secondary font-medium">
                          {item.pitchAccent}
                        </span>
                      )}
                    </div>

                    <p className="text-body-md font-bold text-primary pl-9">
                      {item.coreMeaningVi}
                    </p>

                    {item.usageNote && (
                      <p className="text-body-sm text-on-surface-variant pl-9">
                        <strong className="text-on-surface">
                          Ghi chú {topicDetail?.topic?.jlptLevel || 'JLPT'}:
                        </strong>{' '}
                        {item.usageNote}
                      </p>
                    )}

                    {item.exampleJapanese && (
                      <div className="ml-9 p-2.5 rounded-lg bg-surface-container-low border border-surface-container-high/70 flex items-start justify-between gap-2">
                        <div className="space-y-0.5 text-body-sm">
                          <p className="font-medium text-on-surface">{item.exampleJapanese}</p>
                          {item.exampleReading && (
                            <p className="text-label-sm text-on-surface-variant">
                              {item.exampleReading}
                            </p>
                          )}
                          {item.exampleMeaningVi && (
                            <p className="text-body-sm text-secondary">{item.exampleMeaningVi}</p>
                          )}
                        </div>
                        <button
                          type="button"
                          onClick={() => speakJapanese(item.exampleJapanese)}
                          className="p-1.5 rounded-md text-on-surface-variant hover:text-primary hover:bg-surface-container cursor-pointer shrink-0"
                          title="Nghe câu ví dụ"
                        >
                          <Icon name="play_circle" className="text-lg" />
                        </button>
                      </div>
                    )}
                  </div>

                  <div className="flex flex-wrap items-center gap-2 lg:flex-col lg:items-end shrink-0 pl-9 lg:pl-0">
                    <button
                      type="button"
                      disabled={isPending}
                      onClick={() => onToggleLearned('VOCAB', item.itemId, !item.learned)}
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

                    <div className="flex items-center gap-2">
                      <button
                        type="button"
                        onClick={() => onInspectWord?.(item.itemId)}
                        className="inline-flex items-center gap-1 px-2.5 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest hover:border-primary text-label-sm font-semibold text-on-surface hover:text-primary cursor-pointer"
                      >
                        <Icon name="menu_book" className="text-base" />
                        <span>Chi tiết</span>
                      </button>

                      <AddToFlashcardControl
                        word={{
                          id: item.itemId,
                          kanji: item.writtenForm,
                          hiragana: item.reading,
                        }}
                      />
                    </div>
                  </div>
                </div>
              </article>
            );
          })}
        </div>
      )}

      <div className="p-space-md rounded-xl bg-primary-fixed/30 border border-primary/25 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
        <div>
          <h3 className="text-title-sm font-bold text-on-surface">
            Đã xem xong từ vựng chủ đề này?
          </h3>
          <p className="text-body-sm text-on-surface-variant">
            Làm nhanh bài kiểm tra 5–8 câu để củng cố trí nhớ hoặc lưu cả chủ đề sang Flashcard SRS.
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

