import { useMemo, useState } from 'react';
import Icon from '../common/Icon.jsx';
import { speakJapanese } from '../../utils/speech.js';
import JlptTopicHeaderCard from './JlptTopicHeaderCard.jsx';

export default function JlptGrammarGroupDetail({
  topicDetail,
  pendingItemId = null,
  onBack,
  onToggleLearned,
  onOpenQuiz,
}) {
  const [filter, setFilter] = useState('all');

  const items = topicDetail?.grammarItems || [];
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
      />

      {filteredItems.length === 0 ? (
        <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl text-center text-body-md text-on-surface-variant">
          Không có mẫu ngữ pháp nào phù hợp với bộ lọc hiện tại.
        </div>
      ) : (
        <div className="space-y-space-md">
          {filteredItems.map((item, idx) => {
            const isPending = Number(pendingItemId) === Number(item.itemId);

            return (
              <article
                key={item.itemId}
                className={`p-space-lg rounded-xl border space-y-4 transition-colors ${
                  item.learned
                    ? 'bg-secondary-container/15 border-secondary/35'
                    : 'bg-surface-container-lowest border-surface-container-high'
                }`}
              >
                <div className="flex flex-col sm:flex-row sm:items-start justify-between gap-3">
                  <div className="space-y-1">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="px-2 py-0.5 rounded bg-primary-fixed text-primary text-label-sm font-bold">
                        Mẫu {item.displayOrder || idx + 1}
                      </span>
                      <h3 className="text-title-md font-bold text-on-surface">{item.pattern}</h3>
                    </div>
                    <p className="text-body-md font-bold text-primary">
                      Ý nghĩa: {item.meaning}
                    </p>
                  </div>

                  <button
                    type="button"
                    disabled={isPending}
                    onClick={() => onToggleLearned('GRAMMAR', item.itemId, !item.learned)}
                    className={`shrink-0 inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg border text-label-md font-semibold transition-colors cursor-pointer disabled:opacity-50 self-start ${
                      item.learned
                        ? 'bg-secondary text-on-secondary border-secondary'
                        : 'bg-surface-container-low text-on-surface border-outline-variant hover:border-primary hover:text-primary'
                    }`}
                  >
                    <Icon
                      name={item.learned ? 'check_circle' : 'radio_button_unchecked'}
                      className="text-base"
                    />
                    <span>{item.learned ? 'Đã nắm vững' : 'Đánh dấu nắm vững'}</span>
                  </button>
                </div>

                <div className="p-3 rounded-lg bg-surface-container-low border border-outline-variant/60">
                  <span className="text-label-sm font-bold text-secondary uppercase tracking-wider">
                    Cấu trúc
                  </span>
                  <p className="text-body-md font-semibold text-on-surface mt-0.5">
                    {item.structure}
                  </p>
                </div>

                <p className="text-body-sm text-on-surface leading-relaxed">{item.explanation}</p>

                {item.commonMistakes && (
                  <div className="p-3 rounded-lg bg-primary-fixed/30 border border-primary/25 flex items-start gap-2.5">
                    <Icon name="warning_amber" className="text-primary text-lg shrink-0 mt-0.5" />
                    <div className="text-body-sm text-on-surface">
                      <strong className="text-primary">Lưu ý &amp; lỗi hay nhầm:</strong>{' '}
                      {item.commonMistakes}
                    </div>
                  </div>
                )}

                {item.examples && item.examples.length > 0 && (
                  <div className="space-y-2">
                    <h4 className="text-label-md font-bold text-on-surface-variant uppercase tracking-wider">
                      Ví dụ minh họa
                    </h4>
                    <div className="grid grid-cols-1 md:grid-cols-2 gap-2.5">
                      {item.examples.map((ex) => (
                        <div
                          key={ex.id}
                          className="p-3 rounded-lg bg-surface-container-low border border-surface-container-high flex items-start justify-between gap-2"
                        >
                          <div className="space-y-0.5 text-body-sm">
                            <p className="font-semibold text-on-surface">{ex.japaneseText}</p>
                            {ex.readingText && (
                              <p className="text-label-sm text-on-surface-variant">
                                {ex.readingText}
                              </p>
                            )}
                            <p className="text-secondary">{ex.vietnameseTranslation}</p>
                          </div>
                          <button
                            type="button"
                            onClick={() => speakJapanese(ex.japaneseText)}
                            className="p-1.5 rounded-md text-on-surface-variant hover:text-primary hover:bg-surface-container cursor-pointer shrink-0"
                            title="Nghe câu ví dụ"
                          >
                            <Icon name="volume_up" className="text-lg" />
                          </button>
                        </div>
                      ))}
                    </div>
                  </div>
                )}
              </article>
            );
          })}
        </div>
      )}

      <div className="p-space-md rounded-xl bg-primary-fixed/30 border border-primary/25 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
        <div>
          <h3 className="text-title-sm font-bold text-on-surface">
            Thực hành chia thể &amp; chọn trợ từ
          </h3>
          <p className="text-body-sm text-on-surface-variant">
            Làm bài Mini-quiz 5 câu chọn đáp án đúng cho nhóm ngữ pháp này.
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

