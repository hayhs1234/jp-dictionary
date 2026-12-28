import { useCallback, useEffect, useRef, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import Pagination from '../common/Pagination.jsx';
import shadowingService, { extractShadowingError } from '../../services/shadowingService.js';
import { normalizePageResponse } from '../../utils/paginationHelpers.js';
import {
  formatDurationSeconds,
  getTranscriptSourceLabel,
} from '../../utils/shadowingHelpers.js';

const JLPT_OPTIONS = ['', 'N5', 'N4', 'N3', 'N2', 'N1'];
const PAGE_SIZE = 20;

export default function AdminShadowingSection() {
  const [page, setPage] = useState(0);
  const [pageData, setPageData] = useState({
    items: [],
    page: 0,
    size: PAGE_SIZE,
    totalItems: 0,
    totalPages: 0,
  });
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState('');
  const [busyId, setBusyId] = useState(null);

  const requestSeqRef = useRef(0);
  const videos = pageData.items;

  const loadVideos = useCallback(async (targetPage) => {
    const seq = ++requestSeqRef.current;
    let isRedirecting = false;
    setLoading(true);
    setErrorMsg('');
    try {
      const data = await shadowingService.listAdminVideos({ page: targetPage, size: PAGE_SIZE });
      if (seq !== requestSeqRef.current) return;

      const normalized = normalizePageResponse(data, targetPage, PAGE_SIZE);
      if (normalized.totalPages > 0 && targetPage >= normalized.totalPages) {
        isRedirecting = true;
        setPage(normalized.totalPages - 1);
        return;
      }

      setPageData(normalized);
    } catch (err) {
      if (seq === requestSeqRef.current) {
        setErrorMsg(extractShadowingError(err).message);
      }
    } finally {
      if (seq === requestSeqRef.current && !isRedirecting) {
        setLoading(false);
      }
    }
  }, []);

  useEffect(() => {
    loadVideos(page);
    return () => {
      requestSeqRef.current += 1;
    };
  }, [loadVideos, page]);

  const handleUpdate = async (videoId, patch) => {
    setBusyId(videoId);
    setErrorMsg('');
    try {
      await shadowingService.updateAdminVideo(videoId, patch);
      setPageData((prev) => ({
        ...prev,
        items: prev.items.map((item) => (item.id === videoId ? { ...item, ...patch } : item)),
      }));
    } catch (err) {
      setErrorMsg(extractShadowingError(err).message);
    } finally {
      setBusyId(null);
    }
  };

  const handleDelete = async (videoId) => {
    if (!window.confirm('Bạn có chắc muốn xóa bài giảng video này?')) {
      return;
    }
    setBusyId(videoId);
    setErrorMsg('');
    try {
      await shadowingService.deleteAdminVideo(videoId);
      if (pageData.items.length <= 1 && page > 0) {
        setPage((prev) => Math.max(0, prev - 1));
      } else {
        await loadVideos(page);
      }
    } catch (err) {
      setErrorMsg(extractShadowingError(err).message);
    } finally {
      setBusyId(null);
    }
  };

  return (
    <div className="space-y-space-md">
      {errorMsg && (
        <div className="p-3 rounded-lg bg-error-container/70 border border-error/30 text-on-error-container text-body-sm">
          {errorMsg}
        </div>
      )}

      {loading ? (
        <div className="space-y-2 animate-pulse">
          <div className="h-12 bg-surface-container rounded-lg" />
          <div className="h-12 bg-surface-container-low rounded-lg" />
        </div>
      ) : videos.length === 0 ? (
        <div className="p-6 text-center rounded-xl bg-surface-container-low text-on-surface-variant text-body-sm">
          Chưa có video shadowing nào trong hệ thống. Hãy thêm từ trang{' '}
          <Link to="/shadowing" className="text-primary font-semibold hover:underline">
            Video bài giảng
          </Link>
          .
        </div>
      ) : (
        <>
          <div className="overflow-x-auto border border-surface-container-high rounded-xl">
            <table className="w-full text-left text-body-sm">
              <thead className="bg-surface-container-low text-label-sm uppercase text-outline">
                <tr>
                  <th className="px-3 py-2.5">Video</th>
                  <th className="px-3 py-2.5">Nguồn</th>
                  <th className="px-3 py-2.5">JLPT</th>
                  <th className="px-3 py-2.5">Bài mẫu</th>
                  <th className="px-3 py-2.5">Hiển thị</th>
                  <th className="px-3 py-2.5 text-right">Thao tác</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-surface-container-high">
                {videos.map((video) => (
                  <tr key={video.id} className="hover:bg-surface-container-low/40">
                    <td className="px-3 py-2.5">
                      <Link
                        to={`/shadowing/${video.id}`}
                        className="font-semibold text-on-surface hover:text-primary line-clamp-1"
                      >
                        {video.title}
                      </Link>
                      <span className="text-xs text-outline">
                        {formatDurationSeconds(video.durationSeconds)} • {video.segmentCount} câu
                      </span>
                    </td>
                    <td className="px-3 py-2.5 text-on-surface-variant whitespace-nowrap">
                      {getTranscriptSourceLabel(video.transcriptSource)}
                    </td>
                    <td className="px-3 py-2.5">
                      <select
                        value={video.jlptLevel || ''}
                        disabled={busyId === video.id}
                        onChange={(e) =>
                          handleUpdate(video.id, { jlptLevel: e.target.value })
                        }
                        className="px-2 py-1 rounded border border-surface-container-high bg-surface-container-lowest text-label-sm"
                      >
                        {JLPT_OPTIONS.map((opt) => (
                          <option key={opt || 'none'} value={opt}>
                            {opt || 'Chưa gắn'}
                          </option>
                        ))}
                      </select>
                    </td>
                    <td className="px-3 py-2.5">
                      <button
                        type="button"
                        disabled={busyId === video.id}
                        onClick={() =>
                          handleUpdate(video.id, { featured: !video.featured })
                        }
                        className={`px-2.5 py-1 rounded-full text-label-sm font-semibold ${
                          video.featured
                            ? 'bg-primary-fixed text-primary'
                            : 'bg-surface-container text-on-surface-variant'
                        }`}
                      >
                        {video.featured ? 'Đã ghim' : 'Ghim mẫu'}
                      </button>
                    </td>
                    <td className="px-3 py-2.5">
                      <button
                        type="button"
                        disabled={busyId === video.id}
                        onClick={() =>
                          handleUpdate(video.id, { hidden: !video.hidden })
                        }
                        className={`px-2.5 py-1 rounded-full text-label-sm font-semibold ${
                          video.hidden
                            ? 'bg-error-container text-on-error-container'
                            : 'bg-secondary-fixed text-on-secondary-fixed-variant'
                        }`}
                      >
                        {video.hidden ? 'Đang ẩn' : 'Công khai'}
                      </button>
                    </td>
                    <td className="px-3 py-2.5 text-right">
                      <button
                        type="button"
                        disabled={busyId === video.id}
                        onClick={() => handleDelete(video.id)}
                        className="p-1.5 rounded-lg text-outline hover:text-error hover:bg-error-container/40"
                        title="Xóa video"
                      >
                        <Icon name="delete" className="text-lg" />
                      </button>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>

          <Pagination
            page={pageData.page}
            totalPages={pageData.totalPages}
            totalItems={pageData.totalItems}
            itemLabel="video"
            disabled={loading || busyId !== null}
            onPageChange={setPage}
          />
        </>
      )}
    </div>
  );
}

