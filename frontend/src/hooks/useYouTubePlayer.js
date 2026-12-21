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
      script.onerror = () => reject(new Error('Không thể tải YouTube Player API.'));
      document.head.appendChild(script);
    }
  });
  return ytApiPromise;
}

export default function useYouTubePlayer({ youtubeVideoId, initialStartMs = 0 }) {
  const containerRef = useRef(null);
  const playerRef = useRef(null);
  const [isReady, setIsReady] = useState(false);
  const [isPlaying, setIsPlaying] = useState(false);
  const [currentTimeMs, setCurrentTimeMs] = useState(initialStartMs);
  const [playbackRate, setPlaybackRateState] = useState(1);
  const [playerError, setPlayerError] = useState('');

  useEffect(() => {
    if (!youtubeVideoId || !containerRef.current) {
      return undefined;
    }
    let disposed = false;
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
            start: initialStartMs > 1000 ? Math.floor(initialStartMs / 1000) : 0,
          },
          events: {
            onReady: () => {
              if (!disposed) {
                setIsReady(true);
              }
            },
            onStateChange: (event) => {
              if (disposed) {
                return;
              }
              setIsPlaying(event.data === YT.PlayerState.PLAYING);
              if (playerRef.current?.getCurrentTime) {
                setCurrentTimeMs(Math.floor(playerRef.current.getCurrentTime() * 1000));
              }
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
  }, [youtubeVideoId, initialStartMs]);

  useEffect(() => {
    if (!isReady) {
      return undefined;
    }
    const intervalId = window.setInterval(() => {
      if (playerRef.current?.getCurrentTime) {
        setCurrentTimeMs(Math.floor(playerRef.current.getCurrentTime() * 1000));
      }
    }, isPlaying ? 150 : 600);
    return () => window.clearInterval(intervalId);
  }, [isReady, isPlaying]);

  const seekTo = useCallback((ms) => {
    const targetMs = Math.max(0, Number(ms) || 0);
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
    seekTo,
    play,
    pause,
    togglePlay,
    setPlaybackRate,
  };
}

