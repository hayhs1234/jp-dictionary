import { useCallback, useEffect, useRef, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import Modal from '../common/Modal.jsx';
import Pagination from '../common/Pagination.jsx';
import feedbackService, { extractFeedbackError } from '../../services/feedbackService.js';
import { normalizePageResponse } from '../../utils/paginationHelpers.js';
import {
  FEEDBACK_CATEGORIES,
  FEEDBACK_STATUSES,
  formatDateTime,
  getFeedbackCategoryMeta,
  getFeedbackStatusMeta,
  sanitizeFeedbackPageUrlForLink,
} from '../../utils/feedbackHelpers.js';

const PAGE_SIZE = 20;
const REPLY_MAX = 2000;

export default function AdminFeedbackSection({
  initialFeedbackId = '',
  onClearInitialFeedbackId,
  onPendingCountChange,
}) {
  const [statusFilter, setStatusFilter] = useState('');
  const [categoryFilter, setCategoryFilter] = useState('');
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
  const [deletingId, setDeletingId] = useState(null);

  const [selected, setSelected] = useState(null);
  const [draftStatus, setDraftStatus] = useState('PENDING');
  const [draftReply, setDraftReply] = useState('');
  const [statusManuallyChanged, setStatusManuallyChanged] = useState(false);
  const [saving, setSaving] = useState(false);
  const [modalError, setModalError] = useState('');

  const listSeqRef = useRef(0);
  const detailSeqRef = useRef(0);
  const onPendingCountChangeRef = useRef(onPendingCountChange);

  useEffect(() => {
    onPendingCountChangeRef.current = onPendingCountChange;
  }, [onPendingCountChange]);

  const openDetailModal = useCallback((item) => {
    setSelected(item);
    setDraftStatus(item.status || 'PENDING');
    setDraftReply(item.adminReply || '');
    setStatusManuallyChanged(false);
    setModalError('');
  }, []);

  const closeDetailModal = useCallback(() => {
    setSelected(null);
    setModalError('');
    if (initialFeedbackId) {
      onClearInitialFeedbackId?.();
    }
  }, [initialFeedbackId, onClearInitialFeedbackId]);

  const loadFeedbacks = useCallback(
    async (targetPage) => {
      const seq = ++listSeqRef.current;
      let isRedirecting = false;
      setLoading(true);
      setErrorMsg('');
      try {
        const data = await feedbackService.listAdminFeedbacks({
          status: statusFilter,
          category: categoryFilter,
          page: targetPage,
          size: PAGE_SIZE,
        });
        if (seq !== listSeqRef.current) return;

        const normalized = normalizePageResponse(data, targetPage, PAGE_SIZE);
        if (normalized.totalPages > 0 && targetPage >= normalized.totalPages) {
          isRedirecting = true;
          setPage(normalized.totalPages - 1);
          return;
        }
        setPageData(normalized);
        if (Number.isFinite(data?.pendingCount)) {
          onPendingCountChangeRef.current?.(Math.max(0, Math.floor(data.pendingCount)));
        }
      } catch (err) {
        if (seq === listSeqRef.current) {
          setErrorMsg(extractFeedbackError(err, 'Không thể tải danh sách feedback.'));
        }
      } finally {
        if (seq === listSeqRef.current && !isRedirecting) {
          setLoading(false);
        }
      }
    },
    [statusFilter, categoryFilter]
  );

  useEffect(() => {
    loadFeedbacks(page);
    return () => {
      listSeqRef.current += 1;
    };
  }, [loadFeedbacks, page]);

  useEffect(() => {
    if (!initialFeedbackId) return;
    const parsedId = Number.parseInt(String(initialFeedbackId), 10);
    if (!Number.isFinite(parsedId) || parsedId <= 0) {
      setErrorMsg('Đường dẫn chi tiết feedback không hợp lệ.');
      onClearInitialFeedbackId?.();
      return;
    }

    const seq = ++detailSeqRef.current;
    feedbackService
      .getAdminFeedbackDetail(parsedId)
      .then((detail) => {
        if (seq === detailSeqRef.current) {
          openDetailModal(detail);
        }
      })
      .catch((err) => {
        if (seq !== detailSeqRef.current) return;
        if (err?.response?.status === 404) {
          setErrorMsg('Feedback này không còn tồn tại hoặc đã bị xóa.');
        } else {
          setErrorMsg(extractFeedbackError(err, 'Không thể tải chi tiết feedback.'));
        }
        onClearInitialFeedbackId?.();
      });

    return () => {
      detailSeqRef.current += 1;
    };
  }, [initialFeedbackId, onClearInitialFeedbackId, openDetailModal]);

  const handleReplyChange = (value) => {
    setDraftReply(value);
    const hadReply = Boolean(selected?.adminReply && selected.adminReply.trim());
    if (!hadReply && value.trim() && !statusManuallyChanged) {
      setDraftStatus('RESOLVED');
    }
  };

  const handleStatusChange = (value) => {
    setDraftStatus(value);
    setStatusManuallyChanged(true);
  };

  const handleSave = async (event) => {
    event.preventDefault();
    if (!selected) return;

    setModalError('');
    const existingReply = (selected.adminReply || '').trim();
    const trimmedReply = draftReply.trim();
    const statusChanged = draftStatus !== selected.status;
    const replyChanged = trimmedReply !== existingReply;

    if (existingReply && !trimmedReply) {
      setModalError('Nội dung phản hồi không được để trống.');
      return;
    }
    if (!statusChanged && !replyChanged) {
      setModalError('Chưa có thay đổi nào để lưu.');
      return;
    }

    const payload = {};
    if (statusChanged) {
      payload.status = draftStatus;
    }
    if (replyChanged && trimmedReply) {
      payload.adminReply = trimmedReply;
    }

    setSaving(true);
    try {
      await feedbackService.updateAdminFeedback(selected.id, payload);
      closeDetailModal();
      await loadFeedbacks(page);
    } catch (err) {
      setModalError(extractFeedbackError(err, 'Không thể cập nhật feedback.'));
    } finally {
      setSaving(false);
    }
  };

  const handleDelete = async (item) => {
    if (!window.confirm('Bạn có chắc muốn xóa góp ý này? Các thông báo liên quan cũng sẽ bị xóa.')) {
      return;
    }
    setDeletingId(item.id);
    setErrorMsg('');
    try {
      await feedbackService.deleteAdminFeedback(item.id);
      if (selected?.id === item.id) {
        closeDetailModal();
      }
      if (pageData.items.length <= 1 && page > 0) {
        setPage((prev) => Math.max(0, prev - 1));
      } else {
        await loadFeedbacks(page);
      }
    } catch (err) {
      setErrorMsg(extractFeedbackError(err, 'Không thể xóa feedback.'));
    } finally {
      setDeletingId(null);
    }
  };

  const hadExistingReply = Boolean(selected?.adminReply && selected.adminReply.trim());
  const safePageLink = sanitizeFeedbackPageUrlForLink(selected?.pageUrl);

  return (
    <div className="space-y-space-md">
      {/* Filters */}
      <div className="flex flex-wrap items-center gap-3 p-3 rounded-xl bg-surface-container-low border border-surface-container-high">
        <div className="flex items-center gap-2">
          <label htmlFor="admin-fb-status" className="text-label-sm font-semibold text-on-surface-variant">
            Trạng thái
          </label>
          <select
            id="admin-fb-status"
            value={statusFilter}
            onChange={(e) => {
              setStatusFilter(e.target.value);
              setPage(0);
            }}
            className="rounded-lg border-surface-container-high bg-surface-container-lowest text-body-sm py-1.5 pl-2.5 pr-8 focus:border-primary focus:ring-primary/20"
          >
            <option value="">Tất cả</option>
            {FEEDBACK_STATUSES.map((item) => (
              <option key={item.value} value={item.value}>
                {item.label}
              </option>
            ))}
          </select>
        </div>

        <div className="flex items-center gap-2">
          <label htmlFor="admin-fb-category" className="text-label-sm font-semibold text-on-surface-variant">
            Phân loại
          </label>
          <select
            id="admin-fb-category"
            value={categoryFilter}
            onChange={(e) => {
              setCategoryFilter(e.target.value);
              setPage(0);
            }}
            className="rounded-lg border-surface-container-high bg-surface-container-lowest text-body-sm py-1.5 pl-2.5 pr-8 focus:border-primary focus:ring-primary/20"
          >
            <option value="">Tất cả</option>
            {FEEDBACK_CATEGORIES.map((item) => (
              <option key={item.value} value={item.value}>
                {item.label}
              </option>
            ))}
          </select>
        </div>

        {(statusFilter || categoryFilter) && (
          <button
            type="button"
            onClick={() => {
              setStatusFilter('');
              setCategoryFilter('');
              setPage(0);
            }}
            className="text-label-sm font-semibold text-primary hover:underline cursor-pointer"
          >
            Đặt lại bộ lọc
          </button>
        )}
      </div>

      {errorMsg && (
        <div
          role="alert"
          className="p-3 rounded-lg bg-error-container/70 border border-error/30 text-on-error-container text-body-sm"
        >
          {errorMsg}
        </div>
      )}

      {loading ? (
        <div className="space-y-2 animate-pulse">
          <div className="h-12 bg-surface-container rounded-lg" />
          <div className="h-12 bg-surface-container-low rounded-lg" />
        </div>
      ) : pageData.items.length === 0 ? (
        <div className="p-8 text-center rounded-xl bg-surface-container-low text-on-surface-variant text-body-sm">
          Không tìm thấy góp ý nào phù hợp bộ lọc hiện tại.
        </div>
      ) : (
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse text-body-sm">
            <thead>
              <tr className="border-b border-surface-container-high text-label-sm uppercase text-on-surface-variant">
                <th className="py-2.5 px-3">ID</th>
                <th className="py-2.5 px-3">Người gửi</th>
                <th className="py-2.5 px-3">Phân loại</th>
                <th className="py-2.5 px-3">Tiêu đề</th>
                <th className="py-2.5 px-3">Trạng thái</th>
                <th className="py-2.5 px-3">Phản hồi</th>
                <th className="py-2.5 px-3">Ngày gửi</th>
                <th className="py-2.5 px-3 text-right">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-surface-container-high">
              {pageData.items.map((item) => {
                const categoryMeta = getFeedbackCategoryMeta(item.category);
                const statusMeta = getFeedbackStatusMeta(item.status);
                const hasReply = Boolean(item.adminReply && item.adminReply.trim());
                return (
                  <tr key={item.id} className="hover:bg-surface-container-low/60">
                    <td className="py-2.5 px-3 font-medium text-outline">{item.id}</td>
                    <td className="py-2.5 px-3">
                      <p className="font-semibold text-on-surface">
                        {item.displayName || item.username || `User #${item.userId}`}
                      </p>
                      {item.username && (
                        <p className="text-[11px] text-outline">@{item.username}</p>
                      )}
                    </td>
                    <td className="py-2.5 px-3 whitespace-nowrap">
                      <span
                        className={`px-2 py-0.5 rounded text-label-sm font-semibold ${categoryMeta.badgeClass}`}
                      >
                        {categoryMeta.label}
                      </span>
                    </td>
                    <td className="py-2.5 px-3 max-w-xs">
                      <p className="font-medium text-on-surface truncate">{item.title}</p>
                    </td>
                    <td className="py-2.5 px-3 whitespace-nowrap">
                      <span
                        className={`px-2 py-0.5 rounded text-label-sm font-semibold ${statusMeta.badgeClass}`}
                      >
                        {statusMeta.label}
                      </span>
                    </td>
                    <td className="py-2.5 px-3 whitespace-nowrap">
                      {hasReply ? (
                        <span className="text-primary font-semibold text-label-sm">Đã phản hồi</span>
                      ) : (
                        <span className="text-outline text-label-sm">Chưa</span>
                      )}
                    </td>
                    <td className="py-2.5 px-3 whitespace-nowrap text-on-surface-variant text-label-sm">
                      {formatDateTime(item.createdAt)}
                    </td>
                    <td className="py-2.5 px-3 whitespace-nowrap text-right space-x-2">
                      <button
                        type="button"
                        onClick={() => openDetailModal(item)}
                        className="px-2.5 py-1 rounded-lg bg-primary-fixed text-primary hover:bg-primary-fixed/80 text-label-sm font-semibold transition-colors cursor-pointer"
                      >
                        Xem / Phản hồi
                      </button>
                      <button
                        type="button"
                        disabled={deletingId === item.id}
                        onClick={() => handleDelete(item)}
                        aria-label={`Xóa góp ý ${item.id}`}
                        className="px-2.5 py-1 rounded-lg border border-error/30 text-error hover:bg-error-container/40 text-label-sm font-semibold transition-colors disabled:opacity-40 cursor-pointer"
                      >
                        Xóa
                      </button>
                    </td>
                  </tr>
                );
              })}
            </tbody>
          </table>

          <Pagination
            page={pageData.page}
            totalPages={pageData.totalPages}
            totalItems={pageData.totalItems}
            itemLabel="góp ý"
            disabled={loading}
            onPageChange={setPage}
          />
        </div>
      )}

      {/* Detail & Reply Modal */}
      <Modal
        isOpen={Boolean(selected)}
        onClose={closeDetailModal}
        maxWidth="max-w-2xl"
        ariaLabel="Chi tiết và phản hồi góp ý"
      >
        {selected && (
          <form onSubmit={handleSave} className="flex flex-col max-h-[85vh]">
            <div className="flex items-start justify-between gap-3 px-space-lg py-space-md bg-surface-container-low border-b border-surface-container-high">
              <div className="min-w-0 space-y-1">
                <div className="flex flex-wrap items-center gap-2">
                  <span
                    className={`px-2 py-0.5 rounded text-label-sm font-semibold ${
                      getFeedbackCategoryMeta(selected.category).badgeClass
                    }`}
                  >
                    {getFeedbackCategoryMeta(selected.category).label}
                  </span>
                  <span className="text-label-sm text-outline">#{selected.id}</span>
                </div>
                <h2 className="text-title-md font-bold text-on-surface break-words">
                  {selected.title}
                </h2>
                <p className="text-label-sm text-on-surface-variant">
                  Người gửi:{' '}
                  <strong className="text-on-surface">
                    {selected.displayName || selected.username || `User #${selected.userId}`}
                  </strong>
                  {selected.username ? ` (@${selected.username})` : ''}
                  {selected.email ? ` • ${selected.email}` : ''}
                </p>
                <p className="text-[11px] text-outline">
                  Gửi lúc: {formatDateTime(selected.createdAt) || '—'}
                </p>
              </div>
              <button
                type="button"
                onClick={closeDetailModal}
                aria-label="Đóng hộp thoại phản hồi"
                className="p-1.5 rounded-lg text-on-surface-variant hover:bg-surface-container hover:text-on-surface cursor-pointer shrink-0"
              >
                <Icon name="close" className="text-xl" />
              </button>
            </div>

            <div className="p-space-lg space-y-space-md overflow-y-auto">
              <div className="space-y-1">
                <h3 className="text-label-sm font-bold uppercase text-on-surface-variant">
                  Nội dung góp ý
                </h3>
                <div className="p-space-md rounded-xl bg-surface-container-low border border-surface-container-high text-body-sm text-on-surface whitespace-pre-wrap break-words">
                  {selected.content}
                </div>
              </div>

              {selected.pageUrl && (
                <div className="space-y-1">
                  <h3 className="text-label-sm font-bold uppercase text-on-surface-variant">
                    Trang liên quan
                  </h3>
                  {safePageLink ? (
                    safePageLink.isExternal ? (
                      <a
                        href={safePageLink.href}
                        target="_blank"
                        rel="noopener noreferrer"
                        className="inline-flex items-center gap-1 text-body-sm text-primary hover:underline break-all"
                      >
                        <Icon name="open_in_new" className="text-base shrink-0" />
                        <span>{safePageLink.href}</span>
                      </a>
                    ) : (
                      <Link
                        to={safePageLink.href}
                        onClick={closeDetailModal}
                        className="inline-flex items-center gap-1 text-body-sm text-primary hover:underline break-all"
                      >
                        <Icon name="link" className="text-base shrink-0" />
                        <span>{safePageLink.href}</span>
                      </Link>
                    )
                  ) : (
                    <p className="text-body-sm text-on-surface-variant break-all">
                      {selected.pageUrl}
                    </p>
                  )}
                </div>
              )}

              {modalError && (
                <div
                  role="alert"
                  className="p-3 rounded-lg bg-error-container/70 border border-error/30 text-on-error-container text-body-sm"
                >
                  {modalError}
                </div>
              )}

              <div className="space-y-1 pt-2 border-t border-surface-container-high">
                <label
                  htmlFor="admin-fb-detail-status"
                  className="block text-label-md font-semibold text-on-surface"
                >
                  Trạng thái xử lý
                </label>
                <select
                  id="admin-fb-detail-status"
                  value={draftStatus}
                  onChange={(e) => handleStatusChange(e.target.value)}
                  className="w-full sm:w-64 rounded-lg border-surface-container-high bg-surface-container-lowest text-body-sm focus:border-primary focus:ring-primary/20"
                >
                  {FEEDBACK_STATUSES.map((item) => (
                    <option key={item.value} value={item.value}>
                      {item.label}
                    </option>
                  ))}
                </select>
              </div>

              <div className="space-y-1">
                <div className="flex items-center justify-between">
                  <label
                    htmlFor="admin-fb-detail-reply"
                    className="block text-label-md font-semibold text-on-surface"
                  >
                    Phản hồi của Quản trị viên
                  </label>
                  <span className="text-[11px] text-outline">
                    {draftReply.length}/{REPLY_MAX}
                  </span>
                </div>
                <textarea
                  id="admin-fb-detail-reply"
                  rows={4}
                  maxLength={REPLY_MAX}
                  value={draftReply}
                  onChange={(e) => handleReplyChange(e.target.value)}
                  placeholder="Nhập nội dung phản hồi gửi tới người dùng (sẽ hiển thị dưới tên 'Quản trị viên')..."
                  className="w-full rounded-lg border-surface-container-high bg-surface-container-lowest text-body-sm focus:border-primary focus:ring-primary/20"
                />
                <p className="text-[11px] text-outline">
                  {hadExistingReply
                    ? 'Chỉnh sửa phản hồi đã gửi sẽ chỉ cập nhật nội dung, không bắn lại thông báo.'
                    : 'Gửi phản hồi lần đầu mặc định chuyển trạng thái sang "Đã xử lý" và gửi thông báo chuông tới người dùng.'}
                </p>
              </div>
            </div>

            <div className="px-space-lg py-space-sm bg-surface-container-low border-t border-surface-container-high flex flex-wrap items-center justify-between gap-2">
              <button
                type="button"
                disabled={deletingId === selected.id || saving}
                onClick={() => handleDelete(selected)}
                className="px-3 py-1.5 rounded-lg border border-error/30 text-error hover:bg-error-container/40 text-label-md font-semibold transition-colors disabled:opacity-40 cursor-pointer"
              >
                Xóa góp ý
              </button>

              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={closeDetailModal}
                  className="px-4 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-lowest hover:bg-surface-container text-on-surface text-label-md font-medium transition-colors cursor-pointer"
                >
                  Hủy
                </button>
                <button
                  type="submit"
                  disabled={saving}
                  className="px-4 py-1.5 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-label-md font-semibold transition-colors disabled:opacity-50 cursor-pointer"
                >
                  {saving ? 'Đang lưu...' : 'Lưu cập nhật'}
                </button>
              </div>
            </div>
          </form>
        )}
      </Modal>
    </div>
  );
}

