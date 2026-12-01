import Icon from '../common/Icon.jsx';
import { KANA_SPECIAL_RULES } from '../../data/kanaData.js';
import { highlightKanaSegments } from '../../utils/kanaHelpers.js';
import { speakJapanese } from '../../utils/speech.js';

export default function KanaSpecialRulesCard() {
  return (
    <div className="space-y-space-md">
      {KANA_SPECIAL_RULES.map((rule) => (
        <section
          key={rule.id}
          className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md"
        >
          <div className="flex flex-wrap items-start justify-between gap-3 border-b border-surface-container-high pb-space-sm">
            <div>
              <h2 className="text-headline-sm font-headline-sm font-bold text-on-surface">
                {rule.title}
              </h2>
              <p className="text-body-sm text-secondary font-medium mt-0.5">{rule.subtitle}</p>
            </div>
            <div className="flex items-center gap-2">
              {rule.symbols.map((sym) => (
                <span
                  key={sym}
                  className="px-3 py-1 rounded-lg bg-primary-fixed/50 border border-outline-variant font-kanji-headline font-bold text-lg text-primary"
                >
                  {sym}
                </span>
              ))}
            </div>
          </div>

          <p className="text-body-md text-on-surface leading-relaxed">{rule.description}</p>

          <div className="p-3 rounded-lg bg-secondary-fixed/40 border border-secondary-container text-body-sm text-on-secondary-fixed-variant flex items-start gap-2">
            <Icon name="tips_and_updates" className="text-lg text-secondary shrink-0 mt-0.5" />
            <span>{rule.tip}</span>
          </div>

          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            {rule.examples.map((exItem) => {
              const segments = highlightKanaSegments(exItem.reading, exItem.highlight);
              return (
                <div
                  key={`${rule.id}-${exItem.reading}`}
                  className="p-3 rounded-xl bg-surface-container-low border border-surface-container-high flex items-center justify-between gap-3"
                >
                  <div className="min-w-0">
                    <div className="flex items-baseline gap-2 flex-wrap">
                      <span className="font-kanji-headline text-lg font-bold text-on-surface">
                        {exItem.word}
                      </span>
                      {exItem.word !== exItem.reading && (
                        <span className="text-body-sm text-on-surface-variant">
                          (
                          {segments.map((seg, i) =>
                            seg.isMatch ? (
                              <span key={i} className="text-primary font-bold underline decoration-2">
                                {seg.text}
                              </span>
                            ) : (
                              <span key={i}>{seg.text}</span>
                            )
                          )}
                          )
                        </span>
                      )}
                      {exItem.word === exItem.reading && (
                        <span className="text-label-sm text-primary font-bold">
                          [nhấn mạnh: {exItem.highlight}]
                        </span>
                      )}
                    </div>
                    <p className="text-label-sm text-outline font-medium mt-0.5">
                      {exItem.romaji} • <span className="text-on-surface">{exItem.meaning}</span>
                    </p>
                  </div>

                  <button
                    type="button"
                    onClick={() => speakJapanese(exItem.reading)}
                    className="w-9 h-9 shrink-0 rounded-lg bg-surface-container-lowest border border-surface-container-high hover:border-primary hover:text-primary flex items-center justify-center text-on-surface-variant transition-colors cursor-pointer"
                    title={`Nghe phát âm ${exItem.reading}`}
                    aria-label={`Nghe phát âm ${exItem.reading}`}
                  >
                    <Icon name="volume_up" className="text-lg" />
                  </button>
                </div>
              );
            })}
          </div>
        </section>
      ))}
    </div>
  );
}

