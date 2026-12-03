import Icon from '../common/Icon.jsx';

const FILTERS = [
  { id: 'all', label: 'Tất cả' },
  { id: 'unlearned', label: 'Chưa thuộc' },
  { id: 'learned', label: 'Đã thuộc' },
];

export default function JlptTopicHeaderCard({
  topic,
  filter = 'all',
  onFilterChange,
  onBack,
  onOpenQuiz,
  extraAction = null,
}) {
  if (!topic) {
    return null;
  }

  return (
    <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
      <div className="flex flex-col lg:flex-row lg:items-start justify-between gap-4">
        <div className="space-y-2">
          <button
            type="button"
            onClick={onBack}
            className="inline-flex items-center gap-1.5 text-label-md font-semibold text-primary hover:underline cursor-pointer"
          >
            <Icon name="arrow_back" className="text-base" />
            <span>Quay lại danh sách chủ đề</span>
          </button>

          <div className="flex flex-wrap items-center gap-2">
            <span className="px-2.5 py-0.5 rounded bg-primary-fixed text-primary text-label-sm font-bold">
              {topic.jlptLevel} • Chủ đề {String(topic.displayOrder || 1).padStart(2, '0')}
            </span>
            {topic.quizPassed && (
              <span className="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-secondary-container text-on-secondary-container text-label-sm font-bold">
                <Icon name="verified" className="text-sm" />
                <span>Đã đạt Mini-quiz</span>
              </span>
            )}
            <span className="text-label-sm text-outline">
              ~{topic.estimatedMinutes || 15} phút
            </span>
          </div>

          <h2 className="text-headline-sm font-bold text-on-surface">{topic.title}</h2>
          {topic.description && (
            <p className="text-body-sm text-on-surface-variant max-w-2xl">{topic.description}</p>
          )}
        </div>

        <div className="flex flex-wrap items-center gap-2 shrink-0">
          {extraAction}
          <button
            type="button"
            onClick={onOpenQuiz}
            className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary text-on-primary text-label-md font-semibold hover:bg-primary-container shadow-xs cursor-pointer transition-colors"
          >
            <Icon name="quiz" className="text-lg" />
            <span>Làm Mini-quiz</span>
          </button>
        </div>
      </div>

      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-3 pt-2 border-t border-surface-container-high">
        <div className="flex-1 max-w-md space-y-1">
          <div className="flex items-center justify-between text-label-sm">
            <span className="text-on-surface-variant font-medium">
              Tiến độ chủ đề: {topic.learnedItems}/{topic.totalItems} mục
            </span>
            <span className="font-bold text-primary">{topic.completionPercent}%</span>
          </div>
          <div className="w-full h-2 bg-surface-container rounded-full overflow-hidden">
            <div
              className="h-full bg-primary rounded-full transition-all duration-300"
              style={{ width: `${topic.completionPercent || 0}%` }}
            />
          </div>
        </div>

        <div className="flex items-center gap-1.5 bg-surface-container-low p-1 rounded-lg border border-surface-container-high self-start">
          {FILTERS.map((item) => (
            <button
              key={item.id}
              type="button"
              onClick={() => onFilterChange?.(item.id)}
              className={`px-3 py-1 rounded-md text-label-sm font-semibold transition-colors cursor-pointer ${
                filter === item.id
                  ? 'bg-surface-container-lowest text-primary shadow-xs'
                  : 'text-on-surface-variant hover:text-on-surface'
              }`}
            >
              {item.label}
            </button>
          ))}
        </div>
      </div>
    </section>
  );
}

