import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { act, renderHook } from '@testing-library/react';

function createMockPlayerClass() {
  const instances = [];

  class MockYTPlayer {
    constructor(container, options) {
      this.container = container;
      this.options = options;
      this.currentTime = 0;
      this.seekTo = vi.fn((sec) => {
        this.currentTime = sec;
      });
      this.playVideo = vi.fn();
      this.pauseVideo = vi.fn();
      this.setPlaybackRate = vi.fn();
      this.destroy = vi.fn();
      this.getCurrentTime = vi.fn(() => this.currentTime);
      instances.push(this);
    }
  }

  return {
    instances,
    YT: {
      Player: MockYTPlayer,
      PlayerState: { ENDED: 0, PLAYING: 1, PAUSED: 2 },
    },
  };
}

describe('useYouTubePlayer', () => {
  beforeEach(() => {
    vi.resetModules();
    vi.useFakeTimers();
    delete window.YT;
    delete window.onYouTubeIframeAPIReady;
    document.head
      .querySelectorAll('script[src="https://www.youtube.com/iframe_api"]')
      .forEach((node) => node.remove());
  });

  afterEach(() => {
    vi.useRealTimers();
    delete window.YT;
    delete window.onYouTubeIframeAPIReady;
    document.head
      .querySelectorAll('script[src="https://www.youtube.com/iframe_api"]')
      .forEach((node) => node.remove());
  });

  it('loads YouTube IFrame API script, handles ready/state/polling/controls, and destroys on unmount', async () => {
    const { default: useYouTubePlayer } = await import('./useYouTubePlayer.js');
    const onStateChange = vi.fn();
    const { instances, YT } = createMockPlayerClass();

    const { result, rerender, unmount } = renderHook((props) => useYouTubePlayer(props), {
      initialProps: {
        youtubeVideoId: 'dQw4w9WgXcQ',
        initialStartMs: 12500,
        enabled: false,
        onStateChange,
      },
    });

    const container = document.createElement('div');
    result.current.containerRef.current = container;

    rerender({
      youtubeVideoId: 'dQw4w9WgXcQ',
      initialStartMs: 12500,
      enabled: true,
      onStateChange,
    });

    const script = document.querySelector('script[src="https://www.youtube.com/iframe_api"]');
    expect(script).not.toBeNull();

    await act(async () => {
      window.YT = YT;
      window.onYouTubeIframeAPIReady();
      await Promise.resolve();
    });

    expect(instances).toHaveLength(1);
    const player = instances[0];
    expect(player.options.videoId).toBe('dQw4w9WgXcQ');
    expect(player.options.playerVars.start).toBe(12);

    // onReady with drift > 1500ms triggers corrective seekTo
    player.currentTime = 0;
    act(() => {
      player.options.events.onReady();
    });
    expect(result.current.isReady).toBe(true);
    expect(player.seekTo).toHaveBeenCalledWith(12.5, true);

    // onStateChange PLAYING updates state, marks interaction, and polls every 150ms
    player.currentTime = 15.2;
    act(() => {
      player.options.events.onStateChange({ data: YT.PlayerState.PLAYING });
    });
    expect(result.current.isPlaying).toBe(true);
    expect(result.current.hasInteractedRef.current).toBe(true);
    expect(onStateChange).toHaveBeenCalledWith(YT.PlayerState.PLAYING, 15200, YT.PlayerState);

    player.currentTime = 16.4;
    act(() => {
      vi.advanceTimersByTime(150);
    });
    expect(result.current.currentTimeMs).toBe(16400);

    // Controls: togglePlay (pause), seekTo, setPlaybackRate, play, getCurrentTimeMs fallback
    act(() => {
      result.current.togglePlay();
      result.current.seekTo(20000);
      result.current.setPlaybackRate(0.75);
      result.current.play();
      result.current.pause();
    });
    expect(player.pauseVideo).toHaveBeenCalled();
    expect(player.playVideo).toHaveBeenCalled();
    expect(player.seekTo).toHaveBeenCalledWith(20, true);
    expect(player.setPlaybackRate).toHaveBeenCalledWith(0.75);
    expect(result.current.playbackRate).toBe(0.75);

    player.getCurrentTime.mockImplementationOnce(() => {
      throw new Error('teardown');
    });
    expect(result.current.getCurrentTimeMs()).toBe(20000);

    // onError sets playerError
    act(() => {
      player.options.events.onError();
    });
    expect(result.current.playerError).toContain('không thể phát nhúng');

    unmount();
    expect(player.destroy).toHaveBeenCalledTimes(1);
  });

  it('recovers and loads YouTube IFrame API on retry after script load error', async () => {
    const { default: useYouTubePlayer } = await import('./useYouTubePlayer.js');
    const { instances, YT } = createMockPlayerClass();

    const { result, rerender } = renderHook((props) => useYouTubePlayer(props), {
      initialProps: {
        youtubeVideoId: 'firstVideo11',
        initialStartMs: 0,
        enabled: false,
      },
    });

    result.current.containerRef.current = document.createElement('div');
    rerender({ youtubeVideoId: 'firstVideo11', initialStartMs: 0, enabled: true });

    const firstScript = document.querySelector('script[src="https://www.youtube.com/iframe_api"]');
    expect(firstScript).not.toBeNull();

    await act(async () => {
      firstScript.onerror(new Event('error'));
      await Promise.resolve();
    });
    expect(result.current.playerError).toContain('Không thể tải YouTube Player API');

    // Retry with a second video in the same SPA session must not stay stuck on rejected promise
    rerender({ youtubeVideoId: 'secondVideo2', initialStartMs: 0, enabled: true });

    const retryScript = document.querySelector('script[src="https://www.youtube.com/iframe_api"]');
    expect(retryScript).not.toBeNull();

    await act(async () => {
      window.YT = YT;
      window.onYouTubeIframeAPIReady();
      await Promise.resolve();
    });

    expect(result.current.playerError).toBe('');
    expect(instances).toHaveLength(1);
    expect(instances[0].options.videoId).toBe('secondVideo2');
  });
});

