import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import AddToFlashcardControl from './AddToFlashcardControl.jsx';

export default function KanjiCard({
  id = null,
  character,
  strokeCount,
  jlptLevel,
  hanViet,
  onReadings,
  kunReadings,
  meaning,
  pendingEnrichment = false,
}) {
  const detailUrl = `/kanji?char=${encodeURIComponent(character || '')}`;
  const displayTitle = hanViet || (pendingEnrichment ? 'Đang tra cứu...' : character);
  const displayStrokeLabel = pendingEnrichment
    ? 'Đang tải nét...'
    : strokeCount
      ? `${strokeCount} nét`
      : 'Chưa rõ nét';
  const displayMeaning = pendingEnrichment
    ? 'Đang tải dữ liệu chữ Hán...'
    : meaning || 'Chữ Hán tiếng Nhật';

  return (
    <article className="p-space-md rounded-xl border border-surface-container-high hover:border-primary/50 bg-surface-bright hover:bg-surface-container-low flex flex-col justify-between space-y-space-sm transition-colors group">
      <Link to={detailUrl} className="space-y-space-xs block">
        <div className="flex items-center justify-between">
          {/* Stroke preview box */}
          <div className="w-16 h-16 rounded-lg bg-surface-container-lowest border border-outline-variant relative kanji-grid-bg flex items-center justify-center group-hover:border-primary/50 transition-colors">
            <span className="font-kanji-headline text-3xl text-primary font-bold">{character}</span>
          </div>
          <div className="text-right">
            <span
              className={`text-label-sm font-label-sm bg-surface-container px-2 py-0.5 rounded text-on-surface font-bold ${
                pendingEnrichment ? 'animate-pulse text-outline' : ''
              }`}
            >
              {displayStrokeLabel}
            </span>
            <p className="text-label-sm font-label-sm text-outline mt-1">{jlptLevel}</p>
          </div>
        </div>
        <div className="mt-2">
          <div className="font-headline-sm font-headline-sm text-on-surface group-hover:text-primary transition-colors">
            {displayTitle}
          </div>
          <p className="text-body-sm font-body-sm text-on-surface-variant">
            On: {onReadings} • Kun: {kunReadings}
          </p>
          <p className="text-label-sm font-label-sm text-secondary mt-1">Nghĩa: {displayMeaning}</p>
        </div>
      </Link>

      <div className="pt-2 border-t border-surface-container-high/60 flex flex-wrap items-center justify-between gap-2">
        <AddToFlashcardControl
          itemType="KANJI"
          kanji={{ id, character, hanViet, meaning }}
          compact
          align="left"
        />
        <Link
          to={detailUrl}
          className="inline-flex items-center gap-1 text-label-sm font-semibold text-primary hover:underline shrink-0"
        >
          <Icon name="draw" className="text-sm" />
          <span>Luyện viết</span>
        </Link>
      </div>
    </article>
  );
}
