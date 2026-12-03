import Icon from '../common/Icon.jsx';

function getSkillUnitLabel(skillType) {
  if (skillType === 'VOCAB') return 'từ';
  if (skillType === 'KANJI') return 'chữ Hán';
  return 'mẫu ngữ pháp';
}

export default function JlptTopicList({
  topics = [],
  selectedTopicId = null,
  recommendedTopicId = null,
  onSelectTopic,
}) {
  if (!topics || topics.length === 0) {
    return (
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg text-center text-body-sm text-on-surface-variant">
        Chưa có chủ đề nào trong mục này.
      </div>
    );
  }

  return (
    <div className="grid grid-cols-1 md:grid-cols-2 xl:grid-cols-3 gap-space-md">
      {topics.map((topic, index) => {
        const isSelected = Number(selectedTopicId) === Number(topic.id);
        const isRecommended = Number(recommendedTopicId) === Number(topic.id);
        const isCompleted = topic.totalItems > 0 && topic.learnedItems >= topic.totalItems;
        const isStarted = topic.learnedItems > 0 && !isCompleted;
        const orderLabel = String(topic.displayOrder || index + 1).padStart(2, '0');
        const unitLabel = getSkillUnitLabel(topic.skillType);

        return (
          <button
            key={topic.id}
            type="button"
            onClick={() => onSelectTopic(topic.id)}
            className={`text-left p-space-md rounded-xl border transition-all cursor-pointer flex flex-col justify-between space-y-3 ${
              isSelected
                ? 'bg-primary-fixed/35 border-primary shadow-sm ring-1 ring-primary/30'
                : 'bg-surface-container-lowest border-surface-container-high hover:border-primary/60 hover:bg-surface-container-low/50'
            }`}
          >
            <div className="space-y-2">
              <div className="flex items-center justify-between gap-2">
                <div className="flex items-center gap-2">
                  <span
                    className={`w-8 h-8 rounded-lg text-label-sm font-bold flex items-center justify-center shrink-0 ${
                      isCompleted
                        ? 'bg-secondary text-on-secondary'
                        : isSelected
                          ? 'bg-primary text-on-primary'
                          : 'bg-surface-container text-on-surface'
                    }`}
                  >
                    {isCompleted ? <Icon name="check" className="text-lg" /> : orderLabel}
                  </span>
                  {isRecommended && !isCompleted && (
                    <span className="px-2 py-0.5 rounded-full bg-primary-fixed text-primary text-[11px] font-bold">
                      Gợi ý tiếp theo
                    </span>
                  )}
                </div>

                <div className="flex items-center gap-1.5">
                  {topic.quizPassed && (
                    <span
                      className="inline-flex items-center gap-0.5 px-2 py-0.5 rounded-full bg-secondary-container text-on-secondary-container text-[11px] font-bold"
                      title="Đã vượt qua Mini-quiz"
                    >
                      <Icon name="verified" className="text-xs" />
                      <span>Quiz</span>
                    </span>
                  )}
                  <span className="text-label-sm text-outline font-medium">
                    ~{topic.estimatedMinutes || 15}p
                  </span>
                </div>
              </div>

              <div>
                <h3 className="text-title-sm font-bold text-on-surface line-clamp-1">
                  {topic.title}
                </h3>
                <p className="text-body-sm text-on-surface-variant line-clamp-2 mt-1">
                  {topic.description}
                </p>
              </div>
            </div>

            <div className="space-y-1.5 pt-1">
              <div className="flex items-center justify-between text-label-sm">
                <span className="text-on-surface-variant font-medium">
                  {topic.learnedItems}/{topic.totalItems} {unitLabel}
                </span>
                <span
                  className={`font-bold ${
                    isCompleted
                      ? 'text-secondary'
                      : isStarted
                        ? 'text-primary'
                        : 'text-outline'
                  }`}
                >
                  {topic.completionPercent}%
                </span>
              </div>
              <div className="w-full h-1.5 bg-surface-container rounded-full overflow-hidden">
                <div
                  className={`h-full rounded-full transition-all duration-300 ${
                    isCompleted ? 'bg-secondary' : 'bg-primary'
                  }`}
                  style={{ width: `${topic.completionPercent || 0}%` }}
                />
              </div>
            </div>
          </button>
        );
      })}
    </div>
  );
}

