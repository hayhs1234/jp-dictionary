import { useCallback, useEffect, useRef, useState } from 'react';
import { useLocation, useSearchParams } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import Pagination from '../components/common/Pagination.jsx';
import FeedbackDetailModal from '../components/feedback/FeedbackDetailModal.jsx';
import feedbackService, { extractFeedbackError } from '../services/feedbackService.js';
import { normalizePageResponse } from '../utils/paginationHelpers.js';
import {
  FEEDBACK_CATEGORIES,
  formatDateTime,
  getFeedbackCategoryMeta,
  getFeedbackStatusMeta,
  normalizeFeedbackFromUrl,
} from '../utils/feedbackHelpers.js';

const PAGE_SIZE = 10;
const TITLE_MAX = 150;
const CONTENT_MAX = 2000;
const PAGE_URL_MAX = 500;

export default function FeedbackPage() {
  const location = useLocation();
  const [searchParams, setSearchParams] = useSearchParams();

  const [category, setCategory] = useState('BUG');
  const [title, setTitle] = useState('');
  const [content, setContent] = useState('');
  const [pageUrl, setPageUrl] = useState(() =>
    normalizeFeedbackFromUrl(location.state?.fromUrl || '')
  );
  const [submitting, setSubmitting] = useState(false);
  const [submitError, setSubmitError] = useState('');
  const [submitSuccess, setSubmitSuccess] = useState('');

  const [page, setPage] = useState(0);
  const [pageData, setPageData] = useState({
    items: [],
    page: 0,
    size: PAGE_SIZE,
    totalItems: 0,
    totalPages: 0,
  });
  const [loadingList, setLoadingList] = useState(true);
  const [listError, setListError] = useState('');

  const [selectedFeedback, setSelectedFeedback] = useState(null);
  const [detailError, setDetailError] = useState('');

  const listSeqRef = useRef(0);
  const detailSeqRef = useRef(0);
  const lastOpenedIdRef = useRef(null);
  const selectedIdParam = searchParams.get('selected');

  useEffect(() => {
    const incomingUrl = normalizeFeedbackFromUrl(location.state?.fromUrl || '');
    if (incomingUrl) {
      setPageUrl(incomingUrl);
    }
  }, [location.state]);

  const loadMyFeedbacks = useCallback(async (targetPage) => {
    const seq = ++listSeqRef.current;
    setLoadingList(true);
    setListError('');
    try {
      const data = await feedbackService.listMyFeedbacks({ page: targetPage, size: PAGE_SIZE });
      if (seq !== listSeqRef.current) return;
      setPageData(normalizePageResponse(data, targetPage, PAGE_SIZE));
    } catch (err) {
      if (seq === listSeqRef.current) {
        setListError(extractFeedbackError(err, 'Không thể tải danh sách góp ý của bạn.'));
      }
    } finally {
      if (seq === listSeqRef.current) {
        setLoadingList(false);
      }
    }
  }, []);

  useEffect(() => {
    loadMyFeedbacks(page);
    return () => {
      listSeqRef.current += 1;
    };
  }, [loadMyFeedbacks, page]);

  useEffect(() => {
    if (!selectedIdParam) {
      setSelectedFeedback(null);
      return;
    }
    const parsedId = Number.parseInt(selectedIdParam, 10);
    if (!Number.isFinite(parsedId) || parsedId <= 0) {
      setDetailError('Đường dẫn chi tiết góp ý không hợp lệ.');
      return;
    }
    if (lastOpenedIdRef.current === parsedId) {
      lastOpenedIdRef.current = null;
      return;
    }

    const seq = ++detailSeqRef.current;
    setDetailError('');
    feedbackService
      .getMyFeedbackDetail(parsedId)
      .then((detail) => {
        if (seq === detailSeqRef.current) {
          setSelectedFeedback(detail);
        }
      })
      .catch((err) => {
        if (seq !== detailSeqRef.current) return;
        setSelectedFeedback(null);
        if (err?.response?.status === 404) {
          setDetailError('Feedback này không còn tồn tại hoặc đã bị xóa.');
        } else {
          setDetailError(extractFeedbackError(err, 'Không thể tải chi tiết góp ý.'));
        }
      });

    return () => {
      detailSeqRef.current += 1;
    };
  }, [selectedIdParam]);

  const handleOpenFeedback = (item) => {
    setDetailError('');
    lastOpenedIdRef.current = item.id;
    setSelectedFeedback(item);
    const nextParams = new URLSearchParams(searchParams);
    nextParams.set('selected', String(item.id));
    setSearchParams(nextParams, { replace: true });
  };

  const handleCloseModal = () => {
    setSelectedFeedback(null);
    if (searchParams.has('selected')) {
      const nextParams = new URLSearchParams(searchParams);
      nextParams.delete('selected');
      setSearchParams(nextParams, { replace: true });
    }
  };

  const handleSubmit = async (event) => {
    event.preventDefault();
    setSubmitError('');
    setSubmitSuccess('');

    const trimmedTitle = title.trim();
    const trimmedContent = content.trim();
    if (!trimmedTitle) {
      setSubmitError('Vui lòng nhập tiêu đề góp ý.');
      return;
    }
    if (!trimmedContent) {
      setSubmitError('Vui lòng nhập nội dung chi tiết.');
      return;
    }

    setSubmitting(true);
    try {
      await feedbackService.createFeedback({
        category,
        title: trimmedTitle,
        content: trimmedContent,
        pageUrl,
      });
      setTitle('');
      setContent('');
      setPageUrl('');
      setSubmitSuccess('Cảm ơn bạn! Góp ý đã được gửi tới Quản trị viên.');
      if (page === 0) {
        await loadMyFeedbacks(0);
      } else {
        setPage(0);
      }
    } catch (err) {
      setSubmitError(extractFeedbackError(err, 'Không thể gửi góp ý. Vui lòng thử lại.'));
    } finally {
      setSubmitting(false);
    }
  };

  return (
    <div className="space-y-space-lg">
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm flex flex-wrap items-center gap-3">
        <div className="w-11 h-11 rounded-xl bg-primary-fixed text-primary flex items-center justify-center shrink-0">
          <Icon name="feedback" className="text-2xl" />
        </div>
        <div>
          <h1 className="text-headline-sm font-headline-sm font-bold text-on-surface">
            Góp ý &amp; Báo lỗi (Feedback)
          </h1>
          <p className="text-body-sm text-on-surface-variant">
            Cho chúng tôi biết nếu bạn gặp lỗi, dữ liệu sai hoặc có đề xuất tính năng mới.
          </p>
        </div>
      </div>

      {detailError && (
        <div
          role="alert"
          className="p-3.5 rounded-xl bg-error-container/70 border border-error/30 text-on-error-container text-body-sm flex items-center justify-between gap-2"
        >
          <span>{detailError}</span>
          <button
            type="button"
            onClick={() => setDetailError('')}
            aria-label="Đóng thông báo lỗi"
            className="p-1 rounded hover:bg-error/10 cursor-pointer"
          >
            <Icon name="close" className="text-base" />
          </button>
        </div>
      )}

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-lg items-start">
        {/* Submit Form */}
        <section className="lg:col-span-5 bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
          <div className="border-b border-surface-container-high pb-space-sm">
            <h2 className="text-title-md font-bold text-on-surface">Gửi góp ý mới</h2>
            <p className="text-label-sm text-on-surface-variant mt-0.5">
              Tối đa 5 lần gửi trong 15 phút để hạn chế spam.
            </p>
          </div>

          {submitSuccess && (
            <div
              role="status"
              className="p-3 rounded-lg bg-secondary-fixed/60 border border-secondary/20 text-on-secondary-fixed-variant text-body-sm flex items-start gap-2"
            >
              <Icon name="check_circle" className="text-lg shrink-0 mt-0.5" />
              <span>{submitSuccess}</span>
            </div>
          )}

          {submitError && (
            <div
              role="alert"
              className="p-3 rounded-lg bg-error-container/70 border border-error/30 text-on-error-container text-body-sm"
            >
              {submitError}
            </div>
          )}

          <form onSubmit={handleSubmit} className="space-y-space-md" noValidate>
            <div className="space-y-1">
              <label
                htmlFor="feedback-category"
                className="block text-label-md font-semibold text-on-surface"
              >
                Phân loại
              </label>
              <select
                id="feedback-category"
                value={category}
                onChange={(e) => setCategory(e.target.value)}
                className="w-full rounded-lg border-surface-container-high bg-surface-container-lowest text-body-sm text-on-surface focus:border-primary focus:ring-primary/20"
              >
                {FEEDBACK_CATEGORIES.map((item) => (
                  <option key={item.value} value={item.value}>
                    {item.label}
                  </option>
                ))}
              </select>
            </div>

            <div className="space-y-1">
              <div className="flex items-center justify-between">
                <label
                  htmlFor="feedback-title"
                  className="block text-label-md font-semibold text-on-surface"
                >
                  Tiêu đề <span className="text-error">*</span>
                </label>
                <span className="text-[11px] text-outline">
                  {title.length}/{TITLE_MAX}
                </span>
              </div>
              <input
                id="feedback-title"
                type="text"
                maxLength={TITLE_MAX}
                value={title}
                onChange={(e) => setTitle(e.target.value)}
                placeholder="Tóm tắt ngắn gọn vấn đề bạn gặp phải"
                className="w-full rounded-lg border-surface-container-high bg-surface-container-lowest text-body-sm text-on-surface focus:border-primary focus:ring-primary/20"
              />
            </div>

            <div className="space-y-1">
              <div className="flex items-center justify-between">
                <label
                  htmlFor="feedback-content"
                  className="block text-label-md font-semibold text-on-surface"
                >
                  Nội dung chi tiết <span className="text-error">*</span>
                </label>
                <span className="text-[11px] text-outline">
                  {content.length}/{CONTENT_MAX}
                </span>
              </div>
              <textarea
                id="feedback-content"
                rows={5}
                maxLength={CONTENT_MAX}
                value={content}
                onChange={(e) => setContent(e.target.value)}
                placeholder="Mô tả các bước gặp lỗi, từ/câu bị sai hoặc đề xuất của bạn..."
                className="w-full rounded-lg border-surface-container-high bg-surface-container-lowest text-body-sm text-on-surface focus:border-primary focus:ring-primary/20"
              />
            </div>

            <div className="space-y-1">
              <label
                htmlFor="feedback-page-url"
                className="block text-label-md font-semibold text-on-surface"
              >
                Trang liên quan <span className="text-outline font-normal">(không bắt buộc)</span>
              </label>
              <div className="flex items-center gap-2">
                <input
                  id="feedback-page-url"
                  type="text"
                  maxLength={PAGE_URL_MAX}
                  value={pageUrl}
                  onChange={(e) => setPageUrl(e.target.value)}
                  placeholder="/search?q=..."
                  className="flex-1 min-w-0 rounded-lg border-surface-container-high bg-surface-container-lowest text-body-sm text-on-surface focus:border-primary focus:ring-primary/20"
                />
                {pageUrl && (
                  <button
                    type="button"
                    onClick={() => setPageUrl('')}
                    aria-label="Xóa đường dẫn trang"
                    className="px-2.5 py-2 rounded-lg border border-surface-container-high bg-surface-container-low hover:bg-surface-container text-label-sm font-medium text-on-surface-variant shrink-0 cursor-pointer"
                  >
                    Xóa
                  </button>
                )}
              </div>
              <p className="text-[11px] text-outline">
                Tự động điền từ trang bạn vừa mở. Bạn có thể chỉnh sửa hoặc xóa nếu là góp ý chung.
              </p>
            </div>

            <button
              type="submit"
              disabled={submitting}
              className="w-full py-2.5 px-4 rounded-lg bg-primary hover:bg-primary-container text-on-primary text-label-md font-semibold shadow-sm transition-colors disabled:opacity-50 disabled:cursor-not-allowed flex items-center justify-center gap-2 cursor-pointer"
            >
              <Icon name="send" className="text-lg" />
              <span>{submitting ? 'Đang gửi...' : 'Gửi góp ý'}</span>
            </button>
          </form>
        </section>

        {/* My Feedbacks List */}
        <section className="lg:col-span-7 bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
          <div className="border-b border-surface-container-high pb-space-sm">
            <h2 className="text-title-md font-bold text-on-surface">Feedback của tôi</h2>
            <p className="text-label-sm text-on-surface-variant mt-0.5">
              Bấm vào một mục để xem chi tiết và phản hồi từ Quản trị viên.
            </p>
          </div>

          {listError && (
            <div className="p-3 rounded-lg bg-error-container/70 border border-error/30 text-on-error-container text-body-sm">
              {listError}
            </div>
          )}

          {loadingList ? (
            <div className="space-y-2.5 animate-pulse">
              <div className="h-20 bg-surface-container rounded-xl" />
              <div className="h-20 bg-surface-container-low rounded-xl" />
            </div>
          ) : pageData.items.length === 0 ? (
            <div className="py-12 px-4 text-center rounded-xl bg-surface-container-low text-on-surface-variant text-body-sm space-y-1">
              <Icon name="inbox" className="text-3xl text-outline block mx-auto" />
              <p className="font-semibold text-on-surface">Bạn chưa gửi góp ý nào.</p>
              <p className="text-label-sm">Mọi góp ý bạn gửi sẽ hiển thị tại đây.</p>
            </div>
          ) : (
            <div className="space-y-2.5">
              {pageData.items.map((item) => {
                const categoryMeta = getFeedbackCategoryMeta(item.category);
                const statusMeta = getFeedbackStatusMeta(item.status);
                const hasReply = Boolean(item.adminReply && item.adminReply.trim());
                return (
                  <button
                    key={item.id}
                    type="button"
                    onClick={() => handleOpenFeedback(item)}
                    className="w-full text-left p-space-md rounded-xl border border-surface-container-high bg-surface-container-lowest hover:bg-surface-container-low hover:border-outline-variant transition-colors cursor-pointer space-y-2"
                  >
                    <div className="flex flex-wrap items-center justify-between gap-2">
                      <div className="flex flex-wrap items-center gap-1.5">
                        <span
                          className={`px-2 py-0.5 rounded text-label-sm font-semibold ${categoryMeta.badgeClass}`}
                        >
                          {categoryMeta.label}
                        </span>
                        <span
                          className={`px-2 py-0.5 rounded text-label-sm font-semibold ${statusMeta.badgeClass}`}
                        >
                          {statusMeta.label}
                        </span>
                      </div>
                      <span className="text-[11px] text-outline">
                        {formatDateTime(item.createdAt)}
                      </span>
                    </div>

                    <div className="flex items-start justify-between gap-3">
                      <p className="text-body-md font-semibold text-on-surface break-words">
                        {item.title}
                      </p>
                      {hasReply && (
                        <span className="inline-flex items-center gap-1 px-2 py-0.5 rounded-full bg-primary-fixed text-primary text-[11px] font-bold shrink-0">
                          <Icon name="mark_chat_read" className="text-sm" />
                          <span>Đã phản hồi</span>
                        </span>
                      )}
                    </div>
                  </button>
                );
              })}

              <Pagination
                page={pageData.page}
                totalPages={pageData.totalPages}
                totalItems={pageData.totalItems}
                itemLabel="góp ý"
                disabled={loadingList}
                onPageChange={setPage}
              />
            </div>
          )}
        </section>
      </div>

      <FeedbackDetailModal
        feedback={selectedFeedback}
        isOpen={Boolean(selectedFeedback)}
        onClose={handleCloseModal}
      />
    </div>
  );
}
