import { useEffect } from 'react';

function isEditableTarget(target) {
  if (!target || !target.tagName) {
    return false;
  }
  const tag = target.tagName.toLowerCase();
  return tag === 'input' || tag === 'textarea' || tag === 'select' || target.isContentEditable;
}

export default function useShadowingShortcuts({
  onTogglePlay,
  onPrevSegment,
  onNextSegment,
  onRepeatSegment,
  onToggleSubtitles,
  onToggleTranslation,
}) {
  useEffect(() => {
    function handleKeyDown(event) {
      if (isEditableTarget(event.target) || event.ctrlKey || event.metaKey || event.altKey) {
        return;
      }
      const key = event.key.toLowerCase();
      if (event.code === 'Space') {
        event.preventDefault();
        onTogglePlay?.();
      } else if (event.key === 'ArrowLeft') {
        event.preventDefault();
        onPrevSegment?.();
      } else if (event.key === 'ArrowRight') {
        event.preventDefault();
        onNextSegment?.();
      } else if (key === 'r') {
        event.preventDefault();
        onRepeatSegment?.();
      } else if (key === 's') {
        event.preventDefault();
        onToggleSubtitles?.();
      } else if (key === 't') {
        event.preventDefault();
        onToggleTranslation?.();
      }
    }

    window.addEventListener('keydown', handleKeyDown);
    return () => window.removeEventListener('keydown', handleKeyDown);
  }, [
    onTogglePlay,
    onPrevSegment,
    onNextSegment,
    onRepeatSegment,
    onToggleSubtitles,
    onToggleTranslation,
  ]);
}

