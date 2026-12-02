export default function InteractiveJapaneseSentence({
  tokens = [],
  fallbackText = '',
  showFurigana = true,
  selectedToken,
  onSelectToken,
}) {
  if (!tokens || tokens.length === 0) {
    return <span className="leading-loose">{fallbackText}</span>;
  }

  return (
    <span className="inline leading-[2.25] break-words">
      {tokens.map((token, idx) => {
        const isPunctuation = token.partOfSpeech === 'PUNCTUATION';
        const isSelected =
          selectedToken &&
          selectedToken.surface === token.surface &&
          selectedToken.lemma === token.lemma &&
          selectedToken._sentenceTokenIdx === idx;

        if (isPunctuation) {
          return (
            <span key={`${token.surface}-${idx}`} className="text-on-surface-variant">
              {token.surface}
            </span>
          );
        }

        const tokenWithIndex = { ...token, _sentenceTokenIdx: idx };
        const hasDictEntry = Boolean(token.dictionaryEntryId);

        let tokenToneClass =
          'hover:bg-primary-fixed/50 hover:text-primary border-b border-transparent';
        if (token.particle) {
          tokenToneClass =
            'text-secondary font-medium hover:bg-secondary-fixed/50 border-b border-dotted border-secondary/50';
        } else if (hasDictEntry) {
          tokenToneClass =
            'hover:bg-primary-fixed/60 hover:text-primary border-b border-dashed border-outline-variant/80';
        }

        if (isSelected) {
          tokenToneClass = 'bg-primary-fixed text-primary border-b-2 border-primary font-semibold';
        }

        const segments =
          token.furigana && token.furigana.length > 0
            ? token.furigana
            : [{ ruby: token.surface, rt: null }];

        return (
          <button
            key={`${token.surface}-${idx}`}
            type="button"
            onClick={(e) => {
              e.stopPropagation();
              onSelectToken?.(tokenWithIndex);
            }}
            title={
              token.particleHint
                ? `${token.partOfSpeechLabel}: ${token.particleHint}`
                : `${token.partOfSpeechLabel}${token.reading ? ` • ${token.reading}` : ''}`
            }
            className={`inline-block px-0.5 mx-[1px] rounded transition-colors cursor-pointer align-baseline ${tokenToneClass}`}
          >
            {segments.map((seg, segIdx) => (
              <ruby key={segIdx}>
                {seg.ruby}
                {showFurigana && seg.rt && (
                  <rt className="text-[0.62em] text-on-surface-variant font-normal select-none">
                    {seg.rt}
                  </rt>
                )}
              </ruby>
            ))}
          </button>
        );
      })}
    </span>
  );
}

