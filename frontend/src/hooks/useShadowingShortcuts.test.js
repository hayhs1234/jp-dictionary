import { describe, expect, it, vi } from 'vitest';
import { renderHook } from '@testing-library/react';
import useShadowingShortcuts from './useShadowingShortcuts.js';

function dispatchKey(target, init) {
  const event = new KeyboardEvent('keydown', { bubbles: true, cancelable: true, ...init });
  target.dispatchEvent(event);
  return event;
}

describe('useShadowingShortcuts', () => {
  it('triggers all 6 shadowing shortcuts and calls preventDefault', () => {
    const callbacks = {
      onTogglePlay: vi.fn(),
      onPrevSegment: vi.fn(),
      onNextSegment: vi.fn(),
      onRepeatSegment: vi.fn(),
      onToggleSubtitles: vi.fn(),
      onToggleTranslation: vi.fn(),
    };

    renderHook(() => useShadowingShortcuts(callbacks));

    expect(dispatchKey(window, { code: 'Space', key: ' ' }).defaultPrevented).toBe(true);
    expect(dispatchKey(window, { key: 'ArrowLeft' }).defaultPrevented).toBe(true);
    expect(dispatchKey(window, { key: 'ArrowRight' }).defaultPrevented).toBe(true);
    expect(dispatchKey(window, { key: 'R' }).defaultPrevented).toBe(true);
    expect(dispatchKey(window, { key: 's' }).defaultPrevented).toBe(true);
    expect(dispatchKey(window, { key: 'T' }).defaultPrevented).toBe(true);

    expect(callbacks.onTogglePlay).toHaveBeenCalledTimes(1);
    expect(callbacks.onPrevSegment).toHaveBeenCalledTimes(1);
    expect(callbacks.onNextSegment).toHaveBeenCalledTimes(1);
    expect(callbacks.onRepeatSegment).toHaveBeenCalledTimes(1);
    expect(callbacks.onToggleSubtitles).toHaveBeenCalledTimes(1);
    expect(callbacks.onToggleTranslation).toHaveBeenCalledTimes(1);
  });

  it('ignores shortcuts when modifier keys are pressed or target is editable', () => {
    const callbacks = {
      onTogglePlay: vi.fn(),
      onRepeatSegment: vi.fn(),
      onToggleSubtitles: vi.fn(),
    };

    renderHook(() => useShadowingShortcuts(callbacks));

    expect(dispatchKey(window, { key: 'r', ctrlKey: true }).defaultPrevented).toBe(false);
    expect(dispatchKey(window, { key: 's', metaKey: true }).defaultPrevented).toBe(false);
    expect(dispatchKey(window, { code: 'Space', key: ' ', altKey: true }).defaultPrevented).toBe(
      false
    );

    const input = document.createElement('input');
    const textarea = document.createElement('textarea');
    const select = document.createElement('select');
    const editableDiv = document.createElement('div');
    Object.defineProperty(editableDiv, 'isContentEditable', { value: true });

    document.body.append(input, textarea, select, editableDiv);
    try {
      expect(dispatchKey(input, { key: 'r' }).defaultPrevented).toBe(false);
      expect(dispatchKey(textarea, { code: 'Space', key: ' ' }).defaultPrevented).toBe(false);
      expect(dispatchKey(select, { key: 's' }).defaultPrevented).toBe(false);
      expect(dispatchKey(editableDiv, { key: 'r' }).defaultPrevented).toBe(false);
    } finally {
      input.remove();
      textarea.remove();
      select.remove();
      editableDiv.remove();
    }

    expect(callbacks.onTogglePlay).not.toHaveBeenCalled();
    expect(callbacks.onRepeatSegment).not.toHaveBeenCalled();
    expect(callbacks.onToggleSubtitles).not.toHaveBeenCalled();
  });

  it('removes keydown listener on unmount', () => {
    const onRepeatSegment = vi.fn();
    const { unmount } = renderHook(() => useShadowingShortcuts({ onRepeatSegment }));

    unmount();
    dispatchKey(window, { key: 'r' });

    expect(onRepeatSegment).not.toHaveBeenCalled();
  });
});

