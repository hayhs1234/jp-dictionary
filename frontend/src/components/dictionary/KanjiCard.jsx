import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';

export default function KanjiCard({
  character,
  strokeCount,
  jlptLevel,
  hanViet,
  onReadings,
  kunReadings,
  meaning,
}) {
  return (
    <Link
      to={`/kanji?char=${encodeURIComponent(character || '')}`}
      className="p-space-md rounded-xl border border-surface-container-high hover:border-primary/50 bg-surface-bright hover:bg-surface-container-low flex flex-col justify-between space-y-space-xs transition-colors group"
    >
      <div className="space-y-space-xs">
        <div className="flex items-center justify-between">
          {/* Stroke preview box */}
          <div className="w-16 h-16 rounded-lg bg-surface-container-lowest border border-outline-variant relative kanji-grid-bg flex items-center justify-center group-hover:border-primary/50 transition-colors">
            <span className="font-kanji-headline text-3xl text-primary font-bold">{character}</span>
          </div>
          <div className="text-right">
            <span className="text-label-sm font-label-sm bg-surface-container px-2 py-0.5 rounded text-on-surface font-bold">
              {strokeCount ? `${strokeCount} nét` : 'Chưa rõ nét'}
            </span>
            <p className="text-label-sm font-label-sm text-outline mt-1">{jlptLevel}</p>
          </div>
        </div>
        <div className="mt-2">
          <div className="font-headline-sm font-headline-sm text-on-surface">{hanViet}</div>
          <p className="text-body-sm font-body-sm text-on-surface-variant">
            On: {onReadings} • Kun: {kunReadings}
          </p>
          <p className="text-label-sm font-label-sm text-secondary mt-1">Nghĩa: {meaning}</p>
        </div>
      </div>

      <div className="pt-2 border-t border-surface-container-high/60 flex items-center justify-end gap-1 text-label-sm font-semibold text-primary">
        <Icon name="draw" className="text-sm" />
        <span>Xem nét &amp; luyện viết</span>
      </div>
    </Link>
  );
}
