import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import Modal from '../common/Modal.jsx';
import {
  formatDateTime,
  getFeedbackCategoryMeta,
  getFeedbackStatusMeta,
  sanitizeFeedbackPageUrlForLink,
} from '../../utils/feedbackHelpers.js';

export default function FeedbackDetailModal({ feedback, isOpen, onClose }) {
  if (!feedback) {
    return null;
  }

  const categoryMeta = getFeedbackCategoryMeta(feedback.category);
  const statusMeta = getFeedbackStatusMeta(feedback.status);
  const safePageLink = sanitizeFeedbackPageUrlForLink(feedback.pageUrl);
  const hasReply = Boolean(feedback.adminReply && feedback.adminReply.trim());

  return (
    <Modal isOpen={isOpen} onClose={onClose} maxWidth="max-w-2xl" ariaLabel="Chi tiết góp ý">
      <div className="flex items-start justify-between gap-3 px-space-lg py-space-md bg-surface-container-low border-b border-surface-container-high">
        <div className="min-w-0 space-y-1.5">
          <div className="flex flex-wrap items-center gap-2">
            <span className={`px-2 py-0.5 rounded text-label-sm font-semibold ${categoryMeta.badgeClass}`}>
              {categoryMeta.label}
            </span>
            <span className={`px-2 py-0.5 rounded text-label-sm font-semibold ${statusMeta.badgeClass}`}>
              {statusMeta.label}
            </span>
          </div>
          <h2 className="text-title-md font-bold text-on-surface break-words">{feedback.title}</h2>
          <p className="text-label-sm text-outline">
            Gửi lúc: {formatDateTime(feedback.createdAt) || '—'}
          </p>
        </div>

        <button
          type="button"
          onClick={onClose}
          aria-label="Đóng chi tiết góp ý"
          className="p-1.5 rounded-lg text-on-surface-variant hover:bg-surface-container hover:text-on-surface transition-colors cursor-pointer shrink-0"
        >
          <Icon name="close" className="text-xl" />
        </button>
      </div>

      <div className="p-space-lg space-y-space-md max-h-[70vh] overflow-y-auto">
        <div className="space-y-1.5">
          <h3 className="text-label-sm font-bold uppercase text-on-surface-variant">
            Nội dung góp ý
          </h3>
          <div className="p-space-md rounded-xl bg-surface-container-low border border-surface-container-high text-body-sm text-on-surface whitespace-pre-wrap break-words">
            {feedback.content}
          </div>
        </div>

        {feedback.pageUrl && (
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
                  onClick={onClose}
                  className="inline-flex items-center gap-1 text-body-sm text-primary hover:underline break-all"
                >
                  <Icon name="link" className="text-base shrink-0" />
                  <span>{safePageLink.href}</span>
                </Link>
              )
            ) : (
              <p className="text-body-sm text-on-surface-variant break-all">{feedback.pageUrl}</p>
            )}
          </div>
        )}

        <div className="space-y-1.5 pt-2 border-t border-surface-container-high">
          <h3 className="text-label-sm font-bold uppercase text-on-surface-variant flex items-center gap-1.5">
            <Icon name="support_agent" className="text-base text-primary" />
            <span>Phản hồi từ {feedback.repliedByLabel || 'Quản trị viên'}</span>
          </h3>

          {hasReply ? (
            <div className="p-space-md rounded-xl bg-primary-fixed/25 border border-outline-variant space-y-2">
              <div className="flex flex-wrap items-center justify-between gap-2 text-label-sm">
                <span className="font-bold text-primary">
                  {feedback.repliedByLabel || 'Quản trị viên'}
                </span>
                {feedback.repliedAt && (
                  <span className="text-outline">{formatDateTime(feedback.repliedAt)}</span>
                )}
              </div>
              <p className="text-body-sm text-on-surface whitespace-pre-wrap break-words">
                {feedback.adminReply}
              </p>
            </div>
          ) : (
            <div className="p-space-md rounded-xl bg-surface-container-low border border-dashed border-outline-variant text-body-sm text-on-surface-variant">
              Góp ý của bạn đã được ghi nhận và đang chờ Quản trị viên phản hồi.
            </div>
          )}
        </div>
      </div>

      <div className="px-space-lg py-space-sm bg-surface-container-low border-t border-surface-container-high flex justify-end">
        <button
          type="button"
          onClick={onClose}
          className="px-4 py-2 rounded-lg bg-surface-container-lowest border border-surface-container-high hover:bg-surface-container text-on-surface text-label-md font-semibold transition-colors cursor-pointer"
        >
          Đóng
        </button>
      </div>
    </Modal>
  );
}

