import { useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import { useAuth } from '../../contexts/AuthContext.jsx';
import shadowingService, { extractShadowingError } from '../../services/shadowingService.js';
import { extractYouTubeId, validateSubtitleFile } from '../../utils/shadowingHelpers.js';

export default function VideoImportForm({ onImported }) {
  const { isAuthenticated } = useAuth();
  const [youtubeUrl, setYoutubeUrl] = useState('');
  const [isSubmitting, setIsSubmitting] = useState(false);
  const [errorInfo, setErrorInfo] = useState(null);
  const [showUploadFallback, setShowUploadFallback] = useState(false);
  const [uploadTitle, setUploadTitle] = useState('');
  const [subtitleFile, setSubtitleFile] = useState(null);
  const [isUploading, setIsUploading] = useState(false);

  const canSuggestUpload =
    errorInfo?.errorCode === 'NO_SUBTITLES_AVAILABLE' ||
    errorInfo?.errorCode === 'YOUTUBE_FETCH_FAILED';

  const handleImportSubmit = async (event) => {
    event.preventDefault();
    setErrorInfo(null);
    const trimmed = youtubeUrl.trim();
    if (!extractYouTubeId(trimmed)) {
      setErrorInfo({
        message: 'Đường dẫn YouTube không hợp lệ. Hỗ trợ watch?v=, youtu.be/, shorts/, embed/.',
      });
      return;
    }

    setIsSubmitting(true);
    try {
      const detail = await shadowingService.importFromYouTube(trimmed);
      onImported?.(detail);
    } catch (err) {
      const parsed = extractShadowingError(err);
      setErrorInfo(parsed);
      if (
        parsed.errorCode === 'NO_SUBTITLES_AVAILABLE' ||
        parsed.errorCode === 'YOUTUBE_FETCH_FAILED'
      ) {
        setShowUploadFallback(true);
      }
    } finally {
      setIsSubmitting(false);
    }
  };

  const handleSubtitleFileChange = (event) => {
    const file = event.target.files?.[0] || null;
    if (!file) {
      setSubtitleFile(null);
      return;
    }
    const validation = validateSubtitleFile(file);
    if (!validation.valid) {
      setSubtitleFile(null);
      event.target.value = '';
      setErrorInfo({ message: validation.error });
      return;
    }
    setSubtitleFile(file);
    setErrorInfo(null);
  };

  const handleUploadSubmit = async (event) => {
    event.preventDefault();
    const validation = validateSubtitleFile(subtitleFile);
    if (!validation.valid) {
      setErrorInfo({ message: validation.error });
      return;
    }
    setErrorInfo(null);
    setIsUploading(true);
    try {
      const detail = await shadowingService.importFromSubtitleFile({
        youtubeUrl,
        title: uploadTitle,
        file: subtitleFile,
      });
      onImported?.(detail);
    } catch (err) {
      setErrorInfo(extractShadowingError(err));
    } finally {
      setIsUploading(false);
    }
  };

  return (
    <div className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-space-md sm:p-space-lg shadow-sm space-y-space-md">
      <div className="flex flex-wrap items-start justify-between gap-2">
        <div>
          <h2 className="text-title-md font-bold text-on-surface flex items-center gap-2">
            <Icon name="smart_display" className="text-primary text-2xl" />
            <span>Dán link YouTube tiếng Nhật để luyện Shadowing</span>
          </h2>
          <p className="text-body-sm text-on-surface-variant mt-0.5">
            Tối đa 30 phút/video. Hệ thống ưu tiên phụ đề YouTube có sẵn, hỗ trợ tải lên file{' '}
            <code className="text-xs bg-surface-container px-1 py-0.5 rounded">.srt / .vtt</code>{' '}
            nếu video chưa có sub.
          </p>
        </div>
      </div>

      {!isAuthenticated ? (
        <div className="flex flex-wrap items-center justify-between gap-3 p-3.5 rounded-xl bg-surface-container-low border border-surface-container-high">
          <span className="text-body-sm text-on-surface-variant">
            Bạn có thể xem ngay các bài mẫu và video đã có sẵn bên dưới. Đăng nhập để thêm link
            YouTube mới hoặc tải file phụ đề riêng.
          </span>
          <Link
            to="/login"
            className="shrink-0 px-4 py-2 rounded-lg bg-primary text-on-primary text-label-md font-semibold hover:opacity-95 transition-opacity"
          >
            Đăng nhập để thêm video
          </Link>
        </div>
      ) : (
        <form onSubmit={handleImportSubmit} className="flex flex-col sm:flex-row gap-2.5">
          <div className="relative flex-1">
            <Icon
              name="link"
              className="absolute left-3 top-1/2 -translate-y-1/2 text-outline text-lg"
            />
            <input
              type="text"
              value={youtubeUrl}
              onChange={(e) => setYoutubeUrl(e.target.value)}
              placeholder="https://www.youtube.com/watch?v=... hoặc https://youtu.be/..."
              className="w-full pl-10 pr-3 py-2.5 rounded-xl bg-surface-container-low border border-surface-container-high text-body-md text-on-surface focus:border-primary focus:ring-1 focus:ring-primary outline-none"
            />
          </div>
          <button
            type="submit"
            disabled={isSubmitting || !youtubeUrl.trim()}
            className="shrink-0 px-5 py-2.5 rounded-xl bg-primary text-on-primary text-label-md font-semibold hover:opacity-95 disabled:opacity-50 transition-opacity flex items-center justify-center gap-2"
          >
            <Icon name={isSubmitting ? 'progress_activity' : 'play_circle'} className="text-lg" />
            <span>{isSubmitting ? 'Đang lấy phụ đề...' : 'Phân tích video'}</span>
          </button>
        </form>
      )}

      {errorInfo?.message && (
        <div className="p-3 rounded-xl bg-error-container/60 border border-error/30 text-on-error-container text-body-sm flex flex-wrap items-center justify-between gap-2">
          <span>{errorInfo.message}</span>
          {isAuthenticated && canSuggestUpload && !showUploadFallback && (
            <button
              type="button"
              onClick={() => setShowUploadFallback(true)}
              className="px-3 py-1 rounded-lg bg-surface-container-lowest border border-outline-variant text-on-surface font-semibold text-label-sm"
            >
              Tải file .srt / .vtt
            </button>
          )}
        </div>
      )}

      {isAuthenticated && showUploadFallback && (
        <form
          onSubmit={handleUploadSubmit}
          className="p-4 rounded-xl bg-surface-container-low border border-outline-variant/60 space-y-3"
        >
          <div className="flex items-center justify-between">
            <h3 className="text-label-lg font-bold text-on-surface">
              Tải phụ đề tiếng Nhật thủ công (.srt / .vtt)
            </h3>
            <button
              type="button"
              onClick={() => setShowUploadFallback(false)}
              className="text-outline hover:text-on-surface"
            >
              <Icon name="close" className="text-lg" />
            </button>
          </div>
          <div className="grid grid-cols-1 sm:grid-cols-2 gap-3">
            <input
              type="text"
              value={uploadTitle}
              onChange={(e) => setUploadTitle(e.target.value)}
              placeholder="Tiêu đề bài học (tùy chọn)"
              className="px-3 py-2 rounded-lg bg-surface-container-lowest border border-surface-container-high text-body-sm text-on-surface"
            />
            <input
              type="file"
              accept=".srt,.vtt"
              onChange={handleSubtitleFileChange}
              className="text-body-sm text-on-surface-variant file:mr-3 file:py-1.5 file:px-3 file:rounded-lg file:border-0 file:bg-primary-fixed file:text-primary file:font-semibold"
            />
          </div>
          <p className="text-label-sm text-outline">
            Định dạng hỗ trợ: .srt, .vtt — tối đa 2 MB.
          </p>
          <div className="flex justify-end">
            <button
              type="submit"
              disabled={isUploading || !subtitleFile || !extractYouTubeId(youtubeUrl)}
              className="px-4 py-2 rounded-lg bg-secondary text-on-secondary text-label-md font-semibold disabled:opacity-50"
            >
              {isUploading ? 'Đang tải lên...' : 'Tạo bài học từ file phụ đề'}
            </button>
          </div>
        </form>
      )}
    </div>
  );
}

