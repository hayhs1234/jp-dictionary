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
  findActiveSegmentIndex,
  formatDurationSeconds,
  getTranscriptSourceLabel,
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
  const [analysisLoadingId, setAnalysisLoadingId] = useState(null);
  const [analysisErrorBySegmentId, setAnalysisErrorBySegmentId] = useState({});
  const [selectedToken, setSelectedToken] = useState(null);

  const recorder = useBrowserRecorder();
  const lastSavedPosRef = useRef(0);

  useEffect(() => {
    let active = true;
    setLoading(true);
    setErrorMsg('');
    shadowingService
      .getVideoDetail(videoId)
      .then((detail) => {
        if (!active) {
          return;
        }
        setVideo(detail);
        setSegments(Array.isArray(detail?.segments) ? detail.segments : []);
        const hasVi = (detail?.segments || []).some((s) => Boolean(s.textVi));
        if (hasVi) {
          setShowTranslation(true);
        }
        lastSavedPosRef.current = detail?.lastPositionMs || 0;
      })
      .catch((err) => {
        if (active) {
          setErrorMsg(extractShadowingError(err).message);
        }
      })
      .finally(() => {
        if (active) {
          setLoading(false);
        }
      });
    return () => {
      active = false;
    };
  }, [videoId]);

  const player = useYouTubePlayer({
    youtubeVideoId: video?.youtubeVideoId || '',
    initialStartMs: video?.lastPositionMs || 0,
  });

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
      player.seekTo(seg.startMs);
    }
  }, [loopCurrentSentence, player.isPlaying, player.currentTimeMs, activeIndex, segments, player]);

  // Debounced history position persistence
  useEffect(() => {
    if (!isAuthenticated || !video?.id || !player.isPlaying) {
      return undefined;
    }
    const timer = window.setInterval(() => {
      if (Math.abs(player.currentTimeMs - lastSavedPosRef.current) >= 3000) {
        lastSavedPosRef.current = player.currentTimeMs;
        shadowingService.updateHistory(video.id, player.currentTimeMs).catch(() => {});
      }
    }, 10000);
    return () => window.clearInterval(timer);
  }, [isAuthenticated, video?.id, player.isPlaying, player.currentTimeMs]);

  const hasTranslation = useMemo(
    () => segments.some((seg) => seg.textVi && seg.textVi.trim()),
    [segments]
  );

  const ensureSegmentAnalysis = useCallback(
    async (segment) => {
      if (!segment || analysisBySegmentId[segment.id]) {
        return;
      }
      setAnalysisLoadingId(segment.id);
      setAnalysisErrorBySegmentId((prev) => ({ ...prev, [segment.id]: '' }));
      try {
        const data = await shadowingService.analyzeSegment(videoId, segment.id);
        setAnalysisBySegmentId((prev) => ({ ...prev, [segment.id]: data }));
      } catch (err) {
        setAnalysisErrorBySegmentId((prev) => ({
          ...prev,
          [segment.id]: extractShadowingError(err).message,
        }));
      } finally {
        setAnalysisLoadingId(null);
      }
    },
    [analysisBySegmentId, videoId]
  );

  // Lazy-fetch analysis for active segment when Furigana or Romaji is turned on
  useEffect(() => {
    if ((showFurigana || showRomaji) && activeIndex >= 0 && segments[activeIndex]) {
      ensureSegmentAnalysis(segments[activeIndex]);
    }
  }, [showFurigana, showRomaji, activeIndex, segments, ensureSegmentAnalysis]);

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
      player.seekTo(segment.startMs);
      player.play();
    },
    [player]
  );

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
          <Link
            to="/shadowing"
            className="inline-flex items-center gap-1 text-label-sm font-semibold text-primary hover:underline"
          >
            <Icon name="arrow_back" className="text-base" />
            <span>Thư viện Video bài giảng</span>
          </Link>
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
            analysisLoadingId={analysisLoadingId}
            analysisErrorBySegmentId={analysisErrorBySegmentId}
            selectedToken={selectedToken}
            onSelectToken={setSelectedToken}
            onSeekSegment={handleSeekSegment}
            onToggleAnalysis={handleToggleAnalysis}
          />
        </div>
      </div>
    </div>
  );
}

