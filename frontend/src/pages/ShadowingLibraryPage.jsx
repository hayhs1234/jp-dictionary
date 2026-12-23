import { useCallback, useEffect, useState } from 'react';
import { Link, useNavigate } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import VideoImportForm from '../components/shadowing/VideoImportForm.jsx';
import { useAuth } from '../contexts/AuthContext.jsx';
import shadowingService, { extractShadowingError } from '../services/shadowingService.js';
import {
  computeResumeProgress,
  formatDurationSeconds,
  getTranscriptSourceLabel,
  getTranslationStatusLabel,
} from '../utils/shadowingHelpers.js';

const JLPT_FILTERS = ['', 'N5', 'N4', 'N3', 'N2', 'N1'];

export default function ShadowingLibraryPage() {
  const { isAuthenticated } = useAuth();
  const navigate = useNavigate();
  const [activeTab, setActiveTab] = useState('all'); // all | featured | history
  const [jlptLevel, setJlptLevel] = useState('');
  const [searchInput, setSearchInput] = useState('');
  const [query, setQuery] = useState('');
  const [videos, setVideos] = useState([]);
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState('');

  const loadVideos = useCallback(async () => {
    setLoading(true);
    setErrorMsg('');
    try {
      let data;
      if (activeTab === 'history') {
        data = await shadowingService.listHistory({ page: 0, size: 24 });
      } else {
        data = await shadowingService.listVideos({
          jlptLevel,
          featured: activeTab === 'featured' ? true : undefined,
          q: query,
          page: 0,
          size: 24,
        });
      }
      setVideos(Array.isArray(data?.items) ? data.items : []);
    } catch (err) {
      setErrorMsg(extractShadowingError(err).message);
    } finally {
      setLoading(false);
    }
  }, [activeTab, jlptLevel, query]);

  useEffect(() => {
    loadVideos();
  }, [loadVideos]);

  const handleSearchSubmit = (event) => {
    event.preventDefault();
    setQuery(searchInput.trim());
  };

  const handleImported = (detail) => {
    if (detail?.id) {
      navigate(`/shadowing/${detail.id}`);
    } else {
      loadVideos();
    }
  };

  return (
    <div className="space-y-space-lg">
      <section className="space-y-2">
        <div className="flex items-center gap-2 text-primary font-semibold text-label-md">
          <Icon name="record_voice_over" className="text-xl" />
          <span>Luyện nghe &amp; nói phản xạ</span>
        </div>
        <h1 className="text-headline-md font-bold text-on-surface">
          Video bài giảng Shadowing
        </h1>
        <p className="text-body-md text-on-surface-variant max-w-2xl">
          Dán bất kỳ link video YouTube tiếng Nhật nào để đồng bộ hội thoại theo thời gian thực,
          ẩn/hiện phụ đề để luyện nghe chay, dịch sang tiếng Việt và phân tích cách đọc chi tiết.
        </p>
      </section>

      <VideoImportForm onImported={handleImported} />

      <section className="space-y-space-md">
        <div className="flex flex-wrap items-center justify-between gap-3 border-b border-surface-container-high pb-3">
          <div className="flex flex-wrap items-center gap-2">
            <TabButton
              active={activeTab === 'all'}
              onClick={() => setActiveTab('all')}
              label="Tất cả video"
            />
            <TabButton
              active={activeTab === 'featured'}
              onClick={() => setActiveTab('featured')}
              label="Bài mẫu chọn lọc"
            />
            {isAuthenticated && (
              <TabButton
                active={activeTab === 'history'}
                onClick={() => setActiveTab('history')}
                label="Lịch sử của tôi"
              />
            )}
          </div>

          {activeTab !== 'history' && (
            <form onSubmit={handleSearchSubmit} className="flex items-center gap-2">
              <select
                value={jlptLevel}
                onChange={(e) => setJlptLevel(e.target.value)}
                className="px-3 py-1.5 rounded-lg bg-surface-container-lowest border border-surface-container-high text-label-sm font-semibold text-on-surface"
              >
                {JLPT_FILTERS.map((level) => (
                  <option key={level || 'all'} value={level}>
                    {level || 'Mọi cấp độ'}
                  </option>
                ))}
              </select>
              <input
                type="text"
                value={searchInput}
                onChange={(e) => setSearchInput(e.target.value)}
                placeholder="Tìm tiêu đề video..."
                className="px-3 py-1.5 rounded-lg bg-surface-container-lowest border border-surface-container-high text-body-sm text-on-surface w-44 sm:w-56"
              />
              <button
                type="submit"
                className="px-3 py-1.5 rounded-lg bg-surface-container-low hover:bg-surface-container border border-surface-container-high text-label-sm font-semibold"
              >
                Tìm
              </button>
            </form>
          )}
        </div>

        {errorMsg && (
          <div className="p-3 rounded-xl bg-error-container/60 border border-error/30 text-on-error-container text-body-sm">
            {errorMsg}
          </div>
        )}

        {loading ? (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-space-md">
            {[0, 1, 2].map((i) => (
              <div
                key={i}
                className="h-64 rounded-2xl bg-surface-container animate-pulse border border-surface-container-high"
              />
            ))}
          </div>
        ) : videos.length === 0 ? (
          <div className="p-10 text-center rounded-2xl bg-surface-container-lowest border border-surface-container-high space-y-2">
            <Icon name="video_library" className="text-4xl text-outline mx-auto" />
            <p className="text-body-md font-semibold text-on-surface">
              Chưa có video nào phù hợp
            </p>
            <p className="text-body-sm text-on-surface-variant">
              Hãy dán một link YouTube tiếng Nhật ở phía trên để bắt đầu luyện Shadowing ngay.
            </p>
          </div>
        ) : (
          <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-space-md">
            {videos.map((video) => {
              const progress = computeResumeProgress(video.lastPositionMs, video.durationSeconds);
              return (
                <Link
                  key={video.id}
                  to={`/shadowing/${video.id}`}
                  className="group bg-surface-container-lowest border border-surface-container-high rounded-2xl overflow-hidden shadow-sm hover:shadow-md hover:border-primary/40 transition-all flex flex-col"
                >
                  <div className="relative aspect-video bg-surface-container overflow-hidden">
                    {video.thumbnailUrl ? (
                      <img
                        src={video.thumbnailUrl}
                        alt={video.title}
                        className="w-full h-full object-cover group-hover:scale-[1.03] transition-transform duration-300"
                      />
                    ) : (
                      <div className="w-full h-full flex items-center justify-center text-outline">
                        <Icon name="smart_display" className="text-5xl" />
                      </div>
                    )}
                    <span className="absolute bottom-2 right-2 px-2 py-0.5 rounded bg-black/75 text-white text-xs font-mono font-semibold">
                      {formatDurationSeconds(video.durationSeconds)}
                    </span>
                    {video.featured && (
                      <span className="absolute top-2 left-2 px-2 py-0.5 rounded-full bg-primary text-on-primary text-[11px] font-bold">
                        Bài mẫu
                      </span>
                    )}
                    {progress.shouldShow && (
                      <div
                        className="absolute bottom-0 left-0 right-0 h-1 bg-black/45"
                        aria-label={progress.label}
                      >
                        <div
                          className="h-full bg-primary transition-all"
                          style={{ width: `${progress.percent}%` }}
                        />
                      </div>
                    )}
                  </div>

                  <div className="p-space-md flex-1 flex flex-col justify-between gap-3">
                    <div className="space-y-1">
                      <h3 className="text-body-md font-bold text-on-surface group-hover:text-primary line-clamp-2">
                        {video.title}
                      </h3>
                      {video.channelName && (
                        <p className="text-label-sm text-outline truncate">{video.channelName}</p>
                      )}
                    </div>

                    <div className="flex flex-wrap items-center gap-1.5 text-[11px] font-semibold">
                      {video.jlptLevel && (
                        <span className="px-2 py-0.5 rounded bg-primary-fixed text-primary">
                          {video.jlptLevel}
                        </span>
                      )}
                      <span
                        className={`px-2 py-0.5 rounded ${
                          video.transcriptSource === 'YOUTUBE_AUTO'
                            ? 'bg-amber-100 text-amber-900'
                            : 'bg-surface-container text-on-surface-variant'
                        }`}
                      >
                        {getTranscriptSourceLabel(video.transcriptSource)}
                      </span>
                      <span className="px-2 py-0.5 rounded bg-secondary-fixed/60 text-on-secondary-fixed-variant">
                        {getTranslationStatusLabel(video.viTranslationStatus)}
                      </span>
                      {progress.shouldShow && (
                        <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded bg-primary-fixed/80 text-primary">
                          <Icon name="history" className="text-xs" />
                          {progress.label}
                        </span>
                      )}
                      <span className="ml-auto text-outline">{video.segmentCount} câu</span>
                    </div>
                  </div>
                </Link>
              );
            })}
          </div>
        )}
      </section>
    </div>
  );
}

function TabButton({ active, onClick, label }) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={`px-3.5 py-1.5 rounded-full text-label-sm font-semibold transition-colors ${
        active
          ? 'bg-primary text-on-primary'
          : 'bg-surface-container-low text-on-surface-variant hover:bg-surface-container'
      }`}
    >
      {label}
    </button>
  );
}

