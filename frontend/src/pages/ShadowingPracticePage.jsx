import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Link, useNavigate, useParams } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import ShadowingToolbar from '../components/shadowing/ShadowingToolbar.jsx';
import TranscriptSegmentList from '../components/shadowing/TranscriptSegmentList.jsx';
import TokenLookupDrawer from '../components/translation/TokenLookupDrawer.jsx';
import { useAuth } from '../contexts/AuthContext.jsx';
import useBrowserRecorder from '../hooks/useBrowserRecorder.js';
import useShadowingShortcuts from '../hooks/useShadowingShortcuts.js';
import useYouTubePlayer from '../hooks/useYouTubePlayer.js';
import shadowingService, { extractShadowingError } from '../services/shadowingService.js';
import {
  RESUME_MIN_POSITION_MS,
  findActiveSegmentIndex,
  formatDurationSeconds,
  formatTimestamp,
  getTranscriptSourceLabel,
  normalizeResumePosition,
  shouldFetchSegmentAnalysis,
} from '../utils/shadowingHelpers.js';

export default function ShadowingPracticePage() {
  const { videoId } = useParams();
  const navigate = useNavigate();
  const { isAuthenticated } = useAuth();

  const [video, setVideo] = useState(null);
  const [segments, setSegments] = useState([]);
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState('');

  const [showJapanese, setShowJapanese] = useState(true);
  const [showFurigana, setShowFurigana] = useState(true);
  const [showRomaji, setShowRomaji] = useState(false);
  const [showTranslation, setShowTranslation] = useState(false);
  const [isTranslating, setIsTranslating] = useState(false);
  const [translateError, setTranslateError] = useState('');
  const [loopCurrentSentence, setLoopCurrentSentence] = useState(false);

  const [expandedSegmentId, setExpandedSegmentId] = useState(null);
  const [analysisBySegmentId, setAnalysisBySegmentId] = useState({});
  const [analysisLoadingBySegmentId, setAnalysisLoadingBySegmentId] = useState({});
  const [analysisErrorBySegmentId, setAnalysisErrorBySegmentId] = useState({});
  const [selectedToken, setSelectedToken] = useState(null);
  const [initialStartMs, setInitialStartMs] = useState(0);
  const [resumedFromMs, setResumedFromMs] = useState(0);

  const recorder = useBrowserRecorder();
  const lastSavedPosRef = useRef(0);
  const videoRef = useRef(null);
  const isAuthenticatedRef = useRef(isAuthenticated);
  const flushedOnNavRef = useRef(false);
  const loadedSegmentIdsRef = useRef(new Set());
  const inFlightSegmentIdsRef = useRef(new Set());
  const failedSegmentIdsRef = useRef(new Set());
  const videoEpochRef = useRef(0);

  useEffect(() => {
    videoRef.current = video;
  }, [video]);

  useEffect(() => {
    isAuthenticatedRef.current = isAuthenticated;
  }, [isAuthenticated]);

  const saveProgress = useCallback(
    (rawPosMs, { force = false, forceZero = false, keepalive = false } = {}) => {
      const activeVideo = videoRef.current;
      if (!isAuthenticatedRef.current || !activeVideo?.id) {
        return Promise.resolve();
      }
      const normalized = normalizeResumePosition(rawPosMs, activeVideo.durationSeconds, {
        forceZero,
      });
      if (normalized === null) {
        return Promise.resolve();
      }
      if (!force && !forceZero && Math.abs(normalized - lastSavedPosRef.current) < 1000) {
        return Promise.resolve();
      }
      const prevSavedPos = lastSavedPosRef.current;
      lastSavedPosRef.current = normalized;

      if (keepalive) {
        return shadowingService.updateHistoryKeepalive(activeVideo.id, normalized);
      }
      return shadowingService.updateHistory(activeVideo.id, normalized).catch((err) => {
        lastSavedPosRef.current = prevSavedPos;
        console.warn('Không thể lưu tiến độ xem video:', err);
      });
    },
    []
  );

  useEffect(() => {
    let active = true;
    flushedOnNavRef.current = false;
    videoEpochRef.current += 1;
    loadedSegmentIdsRef.current.clear();
    inFlightSegmentIdsRef.current.clear();
    failedSegmentIdsRef.current.clear();
    videoRef.current = null;
    setVideo(null);
    setSegments([]);
    setExpandedSegmentId(null);
    setAnalysisBySegmentId({});
    setAnalysisLoadingBySegmentId({});
    setAnalysisErrorBySegmentId({});
    setSelectedToken(null);
    setLoading(true);
    setErrorMsg('');
    setResumedFromMs(0);
    setInitialStartMs(0);
    lastSavedPosRef.current = 0;

    shadowingService
      .getVideoDetail(videoId)
      .then((detail) => {
        if (!active) {
          return;
        }
        const normalizedStart =
          normalizeResumePosition(detail?.lastPositionMs || 0, detail?.durationSeconds || 0) || 0;
        const startMs = normalizedStart >= RESUME_MIN_POSITION_MS ? normalizedStart : 0;
        const hasVi = (detail?.segments || []).some((s) => Boolean(s.textVi));

        videoRef.current = detail;
        lastSavedPosRef.current = startMs;
        setVideo(detail);
        setSegments(Array.isArray(detail?.segments) ? detail.segments : []);
        if (hasVi) {
          setShowTranslation(true);
        }
        setInitialStartMs(startMs);
        setResumedFromMs(startMs);
        setLoading(false);
      })
      .catch((err) => {
        if (active) {
          setErrorMsg(extractShadowingError(err).message);
          setLoading(false);
        }
      });
    return () => {
      active = false;
      videoEpochRef.current += 1;
      inFlightSegmentIdsRef.current.clear();
    };
  }, [videoId]);

  const handlePlayerStateChange = useCallback(
    (state, currentMs, playerState) => {
      if (!playerState) {
        return;
      }
      if (state === playerState.PAUSED) {
        saveProgress(currentMs);
      } else if (state === playerState.ENDED) {
        setResumedFromMs(0);
        saveProgress(0, { force: true, forceZero: true });
      }
    },
    [saveProgress]
  );

  const player = useYouTubePlayer({
    youtubeVideoId: video?.youtubeVideoId || '',
    initialStartMs,
    enabled: !loading && Boolean(video?.youtubeVideoId),
    onStateChange: handlePlayerStateChange,
  });
  const { getCurrentTimeMs, hasInteractedRef } = player;

  const activeIndex = useMemo(
    () => findActiveSegmentIndex(segments, player.currentTimeMs),
    [segments, player.currentTimeMs]
  );

  // Sentence loop boundary check
  useEffect(() => {
    if (!loopCurrentSentence || !player.isPlaying || activeIndex < 0) {
      return;
    }
    const seg = segments[activeIndex];
    if (seg && player.currentTimeMs >= seg.endMs) {
      player.seekTo(seg.startMs, { userInitiated: true });
    }
  }, [loopCurrentSentence, player.isPlaying, player.currentTimeMs, activeIndex, segments, player]);

  // Periodic history persistence every 5s while playing (reads live ref, not state)
  useEffect(() => {
    if (!isAuthenticated || !video?.id || !player.isPlaying) {
      return undefined;
    }
    const timer = window.setInterval(() => {
      saveProgress(getCurrentTimeMs());
    }, 5000);
    return () => window.clearInterval(timer);
  }, [isAuthenticated, video?.id, player.isPlaying, getCurrentTimeMs, saveProgress]);

  // Flush progress on tab hide, page hide/refresh, and unmount (guarded against StrictMode)
  useEffect(() => {
    const flushIfInteracted = () => {
      if (hasInteractedRef.current) {
        saveProgress(getCurrentTimeMs(), { keepalive: true });
      }
    };
    const handleVisibilityChange = () => {
      if (document.visibilityState === 'hidden') {
        flushIfInteracted();
      }
    };
    document.addEventListener('visibilitychange', handleVisibilityChange);
    window.addEventListener('pagehide', flushIfInteracted);
    return () => {
      document.removeEventListener('visibilitychange', handleVisibilityChange);
      window.removeEventListener('pagehide', flushIfInteracted);
      if (!flushedOnNavRef.current && hasInteractedRef.current) {
        saveProgress(getCurrentTimeMs(), { keepalive: true });
      }
    };
  }, [getCurrentTimeMs, hasInteractedRef, saveProgress]);

  const hasTranslation = useMemo(
    () => segments.some((seg) => seg.textVi && seg.textVi.trim()),
    [segments]
  );

  const ensureSegmentAnalysis = useCallback(
    async (segment, { force = false } = {}) => {
      const segmentId = segment?.id;
      if (
        !shouldFetchSegmentAnalysis(segmentId, {
          loadedIds: loadedSegmentIdsRef.current,
          inFlightIds: inFlightSegmentIdsRef.current,
          failedIds: failedSegmentIdsRef.current,
          force,
        })
      ) {
        return;
      }

      const requestEpoch = videoEpochRef.current;
      inFlightSegmentIdsRef.current.add(segmentId);
      failedSegmentIdsRef.current.delete(segmentId);
      setAnalysisLoadingBySegmentId((prev) => ({ ...prev, [segmentId]: true }));
      setAnalysisErrorBySegmentId((prev) => {
        if (!prev[segmentId]) {
          return prev;
        }
        const next = { ...prev };
        delete next[segmentId];
        return next;
      });

      try {
        const data = await shadowingService.analyzeSegment(videoId, segmentId);
        if (requestEpoch !== videoEpochRef.current) {
          return;
        }
        if (data == null) {
          throw new Error('Không nhận được dữ liệu phân tích câu.');
        }
        loadedSegmentIdsRef.current.add(segmentId);
        failedSegmentIdsRef.current.delete(segmentId);
        setAnalysisBySegmentId((prev) => ({ ...prev, [segmentId]: data }));
      } catch (err) {
        if (requestEpoch !== videoEpochRef.current) {
          return;
        }
        failedSegmentIdsRef.current.add(segmentId);
        setAnalysisErrorBySegmentId((prev) => ({
          ...prev,
          [segmentId]: extractShadowingError(err).message,
        }));
      } finally {
        if (requestEpoch === videoEpochRef.current) {
          inFlightSegmentIdsRef.current.delete(segmentId);
          setAnalysisLoadingBySegmentId((prev) => {
            if (!prev[segmentId]) {
              return prev;
            }
            const next = { ...prev };
            delete next[segmentId];
            return next;
          });
        }
      }
    },
    [videoId]
  );

  const handleRetryAnalysis = useCallback(
    (segment) => {
      ensureSegmentAnalysis(segment, { force: true });
    },
    [ensureSegmentAnalysis]
  );

  const loadedVideoId = video?.id ?? null;

  // Lazy-fetch analysis for active segment when Japanese subtitles + Furigana/Romaji are visible
  useEffect(() => {
    if (
      loading ||
      loadedVideoId === null ||
      String(loadedVideoId) !== String(videoId) ||
      !showJapanese ||
      (!showFurigana && !showRomaji) ||
      activeIndex < 0
    ) {
      return;
    }
    const activeSegment = segments[activeIndex];
    if (activeSegment) {
      ensureSegmentAnalysis(activeSegment);
    }
  }, [
    loading,
    loadedVideoId,
    videoId,
    showJapanese,
    showFurigana,
    showRomaji,
    activeIndex,
    segments,
    ensureSegmentAnalysis,
  ]);

  const handleToggleTranslation = useCallback(async () => {
    setTranslateError('');
    if (hasTranslation) {
      setShowTranslation((prev) => !prev);
      return;
    }
    if (!isAuthenticated) {
      setTranslateError('Vui lòng đăng nhập để dịch toàn bộ hội thoại sang tiếng Việt.');
      navigate('/login');
      return;
    }
    setIsTranslating(true);
    try {
      const resp = await shadowingService.translateVideo(videoId);
      if (Array.isArray(resp?.segments)) {
        setSegments(resp.segments);
      }
      setVideo((prev) =>
        prev ? { ...prev, viTranslationStatus: resp?.viTranslationStatus || prev.viTranslationStatus } : prev
      );
      setShowTranslation(true);
    } catch (err) {
      setTranslateError(extractShadowingError(err).message);
    } finally {
      setIsTranslating(false);
    }
  }, [hasTranslation, isAuthenticated, navigate, videoId]);

  const handleSeekSegment = useCallback(
    (segment) => {
      if (!segment) {
        return;
      }
      player.seekTo(segment.startMs, { userInitiated: true });
      player.play();
      if (segment.startMs >= RESUME_MIN_POSITION_MS) {
        saveProgress(segment.startMs, { force: true });
      } else {
        saveProgress(0, { force: true, forceZero: true });
      }
    },
    [player, saveProgress]
  );

  const handleRestartFromBeginning = useCallback(() => {
    player.seekTo(0, { userInitiated: true });
    setResumedFromMs(0);
    saveProgress(0, { force: true, forceZero: true });
  }, [player, saveProgress]);

  const handleBackToLibrary = useCallback(async () => {
    if (isAuthenticatedRef.current && videoRef.current?.id && hasInteractedRef.current) {
      flushedOnNavRef.current = true;
      await Promise.race([
        saveProgress(getCurrentTimeMs()),
        new Promise((resolve) => window.setTimeout(resolve, 400)),
      ]);
    }
    navigate('/shadowing');
  }, [getCurrentTimeMs, hasInteractedRef, saveProgress, navigate]);

  const handlePrevSegment = useCallback(() => {
    if (segments.length === 0) {
      return;
    }
    const nextIdx = Math.max(0, activeIndex <= 0 ? 0 : activeIndex - 1);
    handleSeekSegment(segments[nextIdx]);
  }, [segments, activeIndex, handleSeekSegment]);

  const handleNextSegment = useCallback(() => {
    if (segments.length === 0) {
      return;
    }
    const nextIdx = Math.min(segments.length - 1, activeIndex + 1);
    handleSeekSegment(segments[nextIdx]);
  }, [segments, activeIndex, handleSeekSegment]);

  const handleRepeatSegment = useCallback(() => {
    if (segments.length === 0) {
      return;
    }
    const idx = activeIndex >= 0 ? activeIndex : 0;
    handleSeekSegment(segments[idx]);
  }, [segments, activeIndex, handleSeekSegment]);

  const handleToggleAnalysis = useCallback(
    (segment) => {
      if (expandedSegmentId === segment.id) {
        setExpandedSegmentId(null);
        return;
      }
      setExpandedSegmentId(segment.id);
      ensureSegmentAnalysis(segment);
    },
    [expandedSegmentId, ensureSegmentAnalysis]
  );

  useShadowingShortcuts({
    onTogglePlay: player.togglePlay,
    onPrevSegment: handlePrevSegment,
    onNextSegment: handleNextSegment,
    onRepeatSegment: handleRepeatSegment,
    onToggleSubtitles: () => setShowJapanese((prev) => !prev),
    onToggleTranslation: handleToggleTranslation,
  });

  if (loading) {
    return (
      <div className="space-y-4 animate-pulse">
        <div className="h-8 w-1/3 bg-surface-container rounded-lg" />
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-md">
          <div className="lg:col-span-7 aspect-video bg-surface-container rounded-2xl" />
          <div className="lg:col-span-5 h-96 bg-surface-container rounded-2xl" />
        </div>
      </div>
    );
  }

  if (errorMsg || !video) {
    return (
      <div className="p-8 rounded-2xl bg-surface-container-lowest border border-surface-container-high text-center space-y-3">
        <Icon name="error_outline" className="text-4xl text-error mx-auto" />
        <p className="text-body-md font-semibold text-on-surface">
          {errorMsg || 'Không tìm thấy video.'}
        </p>
        <Link
          to="/shadowing"
          className="inline-flex items-center gap-1 px-4 py-2 rounded-lg bg-primary text-on-primary text-label-md font-semibold"
        >
          <Icon name="arrow_back" className="text-base" />
          <span>Quay lại thư viện</span>
        </Link>
      </div>
    );
  }

  return (
    <div className="space-y-space-md">
      <div className="flex flex-wrap items-center justify-between gap-2">
        <div className="space-y-1 min-w-0">
          <button
            type="button"
            onClick={handleBackToLibrary}
            className="inline-flex items-center gap-1 text-label-sm font-semibold text-primary hover:underline"
          >
            <Icon name="arrow_back" className="text-base" />
            <span>Thư viện Video bài giảng</span>
          </button>
          <h1 className="text-headline-sm font-bold text-on-surface truncate">{video.title}</h1>
          <div className="flex flex-wrap items-center gap-2 text-label-sm text-outline">
            {video.channelName && <span>{video.channelName}</span>}
            <span>• {formatDurationSeconds(video.durationSeconds)}</span>
            {video.jlptLevel && (
              <span className="px-2 py-0.5 rounded bg-primary-fixed text-primary font-bold">
                {video.jlptLevel}
              </span>
            )}
            <span className="px-2 py-0.5 rounded bg-surface-container text-on-surface-variant">
              {getTranscriptSourceLabel(video.transcriptSource)}
            </span>
          </div>
        </div>
      </div>

      {translateError && (
        <div className="p-3 rounded-xl bg-error-container/60 border border-error/30 text-on-error-container text-body-sm">
          {translateError}
        </div>
      )}

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-md items-start">
        <div className="lg:col-span-7 space-y-space-md">
          {resumedFromMs >= RESUME_MIN_POSITION_MS && (
            <div className="flex flex-wrap items-center justify-between gap-2 px-3.5 py-2.5 rounded-xl bg-primary-fixed/50 border border-primary/25 text-on-surface text-body-sm">
              <span className="inline-flex items-center gap-2 font-medium">
                <Icon name="history" className="text-lg text-primary" />
                <span>Đã tiếp tục từ {formatTimestamp(resumedFromMs)}</span>
              </span>
              <button
                type="button"
                onClick={handleRestartFromBeginning}
                className="inline-flex items-center gap-1 px-3 py-1 rounded-lg bg-surface-container-lowest border border-outline-variant text-label-sm font-semibold text-on-surface hover:bg-surface-container transition-colors"
              >
                <Icon name="replay" className="text-base" />
                <span>Xem lại từ đầu</span>
              </button>
            </div>
          )}

          <div className="relative aspect-video bg-black rounded-2xl overflow-hidden shadow-md border border-surface-container-high">
            <div ref={player.containerRef} className="w-full h-full" />
            {player.playerError && (
              <div className="absolute inset-0 bg-black/85 text-white flex items-center justify-center p-6 text-center text-body-sm">
                {player.playerError}
              </div>
            )}
          </div>

          <ShadowingToolbar
            showJapanese={showJapanese}
            onToggleJapanese={() => setShowJapanese((prev) => !prev)}
            showFurigana={showFurigana}
            onToggleFurigana={() => setShowFurigana((prev) => !prev)}
            showRomaji={showRomaji}
            onToggleRomaji={() => setShowRomaji((prev) => !prev)}
            showTranslation={showTranslation}
            onToggleTranslation={handleToggleTranslation}
            isTranslating={isTranslating}
            hasTranslation={hasTranslation}
            loopCurrentSentence={loopCurrentSentence}
            onToggleLoop={() => setLoopCurrentSentence((prev) => !prev)}
            playbackRate={player.playbackRate}
            onChangePlaybackRate={player.setPlaybackRate}
            onPrevSegment={handlePrevSegment}
            onNextSegment={handleNextSegment}
            recorder={recorder}
            isAuthenticated={isAuthenticated}
          />

          <p className="text-label-sm text-outline px-1">
            Phím tắt: <kbd className="px-1.5 py-0.5 rounded bg-surface-container">Space</kbd>{' '}
            Phát/Dừng • <kbd className="px-1.5 py-0.5 rounded bg-surface-container">←</kbd>/
            <kbd className="px-1.5 py-0.5 rounded bg-surface-container">→</kbd> Đổi câu •{' '}
            <kbd className="px-1.5 py-0.5 rounded bg-surface-container">R</kbd> Lặp câu •{' '}
            <kbd className="px-1.5 py-0.5 rounded bg-surface-container">S</kbd> Sub Nhật •{' '}
            <kbd className="px-1.5 py-0.5 rounded bg-surface-container">T</kbd> Dịch Việt
          </p>

          {selectedToken && (
            <TokenLookupDrawer token={selectedToken} onClose={() => setSelectedToken(null)} />
          )}
        </div>

        <div className="lg:col-span-5">
          <TranscriptSegmentList
            segments={segments}
            activeIndex={activeIndex}
            showJapanese={showJapanese}
            showFurigana={showFurigana}
            showRomaji={showRomaji}
            showTranslation={showTranslation}
            transcriptSource={video.transcriptSource}
            expandedSegmentId={expandedSegmentId}
            analysisBySegmentId={analysisBySegmentId}
            analysisLoadingBySegmentId={analysisLoadingBySegmentId}
            analysisErrorBySegmentId={analysisErrorBySegmentId}
            selectedToken={selectedToken}
            onSelectToken={setSelectedToken}
            onSeekSegment={handleSeekSegment}
            onToggleAnalysis={handleToggleAnalysis}
            onRetryAnalysis={handleRetryAnalysis}
          />
        </div>
      </div>
    </div>
  );
}

