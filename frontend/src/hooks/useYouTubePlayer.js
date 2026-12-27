import { useCallback, useEffect, useRef, useState } from 'react';

let ytApiPromise = null;

function loadYouTubeIframeApi() {
  if (typeof window === 'undefined') {
    return Promise.reject(new Error('Window unavailable'));
  }
  if (window.YT?.Player) {
    return Promise.resolve(window.YT);
  }
  if (ytApiPromise) {
    return ytApiPromise;
  }
  ytApiPromise = new Promise((resolve, reject) => {
    const existingScript = document.querySelector('script[src="https://www.youtube.com/iframe_api"]');
    const prevCallback = window.onYouTubeIframeAPIReady;
    window.onYouTubeIframeAPIReady = () => {
      prevCallback?.();
      resolve(window.YT);
    };
    if (!existingScript) {
      const script = document.createElement('script');
      script.src = 'https://www.youtube.com/iframe_api';
      script.async = true;
      script.onerror = () => {
        ytApiPromise = null;
        script.remove();
        reject(new Error('Không thể tải YouTube Player API.'));
      };
      document.head.appendChild(script);
    }
  });
  return ytApiPromise;
}

export default function useYouTubePlayer({
  youtubeVideoId,
  initialStartMs = 0,
  enabled = true,
  onStateChange,
}) {
  const containerRef = useRef(null);
  const playerRef = useRef(null);
  const initialStartMsRef = useRef(initialStartMs);
  const onStateChangeRef = useRef(onStateChange);
  const latestTimeMsRef = useRef(initialStartMs);
  const hasInteractedRef = useRef(false);
  const [isReady, setIsReady] = useState(false);
  const [isPlaying, setIsPlaying] = useState(false);
  const [currentTimeMs, setCurrentTimeMs] = useState(initialStartMs);
  const [playbackRate, setPlaybackRateState] = useState(1);
  const [playerError, setPlayerError] = useState('');

  useEffect(() => {
    initialStartMsRef.current = Math.max(0, Number(initialStartMs) || 0);
  }, [initialStartMs]);

  useEffect(() => {
    onStateChangeRef.current = onStateChange;
  }, [onStateChange]);

  useEffect(() => {
    if (!enabled || !youtubeVideoId || !containerRef.current) {
      return undefined;
    }
    let disposed = false;
    const startMs = Math.max(0, Number(initialStartMsRef.current) || 0);
    latestTimeMsRef.current = startMs;
    hasInteractedRef.current = false;
    setCurrentTimeMs(startMs);
    setIsPlaying(false);
    setIsReady(false);
    setPlayerError('');

    loadYouTubeIframeApi()
      .then((YT) => {
        if (disposed || !containerRef.current) {
          return;
        }
        playerRef.current = new YT.Player(containerRef.current, {
          videoId: youtubeVideoId,
          playerVars: {
            rel: 0,
            modestbranding: 1,
            playsinline: 1,
            start: startMs >= 1000 ? Math.floor(startMs / 1000) : 0,
          },
          events: {
            onReady: () => {
              if (disposed) {
                return;
              }
              setIsReady(true);
              if (startMs >= 1000 && playerRef.current?.seekTo) {
                const actualMs = playerRef.current.getCurrentTime
                  ? Math.floor(playerRef.current.getCurrentTime() * 1000)
                  : 0;
                if (Math.abs(actualMs - startMs) > 1500) {
                  playerRef.current.seekTo(startMs / 1000, true);
                }
                latestTimeMsRef.current = startMs;
                setCurrentTimeMs(startMs);
              }
            },
            onStateChange: (event) => {
              if (disposed) {
                return;
              }
              const playing = event.data === YT.PlayerState.PLAYING;
              setIsPlaying(playing);
              if (playing || event.data === YT.PlayerState.ENDED) {
                hasInteractedRef.current = true;
              }
              let ms = latestTimeMsRef.current;
              if (playerRef.current?.getCurrentTime) {
                ms = Math.floor(playerRef.current.getCurrentTime() * 1000);
                latestTimeMsRef.current = ms;
                setCurrentTimeMs(ms);
              }
              onStateChangeRef.current?.(event.data, ms, YT.PlayerState);
            },
            onError: () => {
              if (!disposed) {
                setPlayerError('Video YouTube này không thể phát nhúng trên trình duyệt.');
              }
            },
          },
        });
      })
      .catch((err) => {
        if (!disposed) {
          setPlayerError(err?.message || 'Không thể tải trình phát YouTube.');
        }
      });

    return () => {
      disposed = true;
      if (playerRef.current?.destroy) {
        try {
          playerRef.current.destroy();
        } catch {
          // Ignore destroy errors during unmount
        }
      }
      playerRef.current = null;
    };
  }, [youtubeVideoId, enabled]);

  useEffect(() => {
    if (!isReady) {
      return undefined;
    }
    const intervalId = window.setInterval(() => {
      if (playerRef.current?.getCurrentTime) {
        const ms = Math.floor(playerRef.current.getCurrentTime() * 1000);
        latestTimeMsRef.current = ms;
        setCurrentTimeMs(ms);
      }
    }, isPlaying ? 150 : 600);
    return () => window.clearInterval(intervalId);
  }, [isReady, isPlaying]);

  const getCurrentTimeMs = useCallback(() => {
    if (playerRef.current?.getCurrentTime) {
      try {
        const ms = Math.floor(playerRef.current.getCurrentTime() * 1000);
        if (Number.isFinite(ms) && ms >= 0) {
          latestTimeMsRef.current = ms;
          return ms;
        }
      } catch {
        // Fallback to cached timestamp during teardown
      }
    }
    return latestTimeMsRef.current;
  }, []);

  const seekTo = useCallback((ms, { userInitiated = true } = {}) => {
    const targetMs = Math.max(0, Number(ms) || 0);
    latestTimeMsRef.current = targetMs;
    if (userInitiated) {
      hasInteractedRef.current = true;
    }
    setCurrentTimeMs(targetMs);
    if (playerRef.current?.seekTo) {
      playerRef.current.seekTo(targetMs / 1000, true);
    }
  }, []);

  const play = useCallback(() => {
    playerRef.current?.playVideo?.();
  }, []);

  const pause = useCallback(() => {
    playerRef.current?.pauseVideo?.();
  }, []);

  const togglePlay = useCallback(() => {
    if (isPlaying) {
      playerRef.current?.pauseVideo?.();
    } else {
      playerRef.current?.playVideo?.();
    }
  }, [isPlaying]);

  const setPlaybackRate = useCallback((rate) => {
    setPlaybackRateState(rate);
    playerRef.current?.setPlaybackRate?.(rate);
  }, []);

  return {
    containerRef,
    isReady,
    isPlaying,
    currentTimeMs,
    playbackRate,
    playerError,
    hasInteractedRef,
    getCurrentTimeMs,
    seekTo,
    play,
    pause,
    togglePlay,
    setPlaybackRate,
  };
}

