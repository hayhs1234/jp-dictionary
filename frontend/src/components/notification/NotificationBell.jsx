import { useEffect, useRef, useState } from 'react';
import { useLocation, useNavigate } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import useNotifications from '../../hooks/useNotifications.js';
import {
  formatRelativeTime,
  formatUnreadBadge,
  sanitizeNotificationTargetUrl,
} from '../../utils/feedbackHelpers.js';

function getNotificationIcon(type) {
  if (type === 'FEEDBACK_NEW') return 'bug_report';
  if (type === 'FEEDBACK_REPLIED') return 'mark_chat_read';
  return 'notifications';
}

export default function NotificationBell() {
  const [open, setOpen] = useState(false);
  const containerRef = useRef(null);
  const navigate = useNavigate();
  const location = useLocation();

  const {
    items,
    unreadCount,
    hasMore,
    loading,
    loadingMore,
    markingAll,
    errorMsg,
    loadFirstPage,
    loadMore,
    markRead,
    markAllAsRead,
  } = useNotifications(true);

  useEffect(() => {
    setOpen(false);
  }, [location.pathname, location.search]);

  useEffect(() => {
    function handleClickOutside(event) {
      if (containerRef.current && !containerRef.current.contains(event.target)) {
        setOpen(false);
      }
    }
    function handleEscape(event) {
      if (event.key === 'Escape') {
        setOpen(false);
      }
    }
    document.addEventListener('mousedown', handleClickOutside);
    document.addEventListener('keydown', handleEscape);
    return () => {
      document.removeEventListener('mousedown', handleClickOutside);
      document.removeEventListener('keydown', handleEscape);
    };
  }, []);

  const badgeText = formatUnreadBadge(unreadCount);

  const handleToggle = () => {
    const nextOpen = !open;
    setOpen(nextOpen);
    if (nextOpen) {
      loadFirstPage();
    }
  };

  const handleItemClick = async (notification) => {
    setOpen(false);
    await markRead(notification);
    const targetUrl = sanitizeNotificationTargetUrl(notification?.targetUrl);
    if (targetUrl) {
      navigate(targetUrl);
    }
  };

  return (
    <div className="relative" ref={containerRef}>
      <button
        type="button"
        onClick={handleToggle}
        aria-label={unreadCount > 0 ? `Thông báo (${unreadCount} chưa đọc)` : 'Thông báo'}
        aria-expanded={open}
        aria-haspopup="menu"
        title="Thông báo"
        className="relative p-1 sm:p-1.5 text-on-surface-variant hover:text-primary hover:bg-surface-container-low rounded-lg transition-colors cursor-pointer focus:outline-none focus:ring-2 focus:ring-primary/30"
      >
        <Icon name="notifications" className="text-lg sm:text-xl" />
        {badgeText && (
          <span
            data-testid="notification-badge"
            className="absolute -top-0.5 -right-0.5 min-w-[1.05rem] h-[1.05rem] px-1 rounded-[9999px] bg-error text-on-error text-[10px] font-bold leading-none flex items-center justify-center shadow-xs"
          >
            {badgeText}
          </span>
        )}
      </button>

      {open && (
        <div
          role="menu"
          aria-label="Danh sách thông báo"
          className="fixed sm:absolute left-3 right-3 sm:left-auto sm:right-0 top-16 sm:top-auto sm:mt-2 sm:w-96 bg-surface-container-lowest border border-surface-container-high rounded-xl shadow-xl z-50 overflow-hidden"
        >
          <div className="flex items-center justify-between gap-2 px-4 py-3 bg-surface-container-low border-b border-surface-container-high">
            <h2 className="text-label-md font-bold text-on-surface">Thông báo</h2>
            <button
              type="button"
              onClick={markAllAsRead}
              disabled={unreadCount <= 0 || markingAll}
              className="text-label-sm font-semibold text-primary hover:underline disabled:opacity-40 disabled:no-underline disabled:cursor-not-allowed cursor-pointer"
            >
              Đánh dấu tất cả đã đọc
            </button>
          </div>

          {errorMsg && (
            <div className="px-4 py-2.5 bg-error-container/60 border-b border-error/20 text-on-error-container text-label-sm flex items-center justify-between gap-2">
              <span>{errorMsg}</span>
              <button
                type="button"
                onClick={loadFirstPage}
                className="font-semibold underline shrink-0 cursor-pointer"
              >
                Thử lại
              </button>
            </div>
          )}

          <div className="max-h-96 overflow-y-auto divide-y divide-surface-container-high/70">
            {loading ? (
              <div className="p-4 space-y-3 animate-pulse">
                <div className="h-12 bg-surface-container rounded-lg" />
                <div className="h-12 bg-surface-container-low rounded-lg" />
              </div>
            ) : items.length === 0 ? (
              <div className="py-10 px-4 text-center text-body-sm text-on-surface-variant">
                <Icon name="notifications_off" className="text-3xl text-outline mb-2 block mx-auto" />
                <p>Chưa có thông báo nào.</p>
              </div>
            ) : (
              items.map((item) => (
                <button
                  key={item.id}
                  type="button"
                  role="menuitem"
                  onClick={() => handleItemClick(item)}
                  className={`w-full text-left px-4 py-3 flex items-start gap-3 transition-colors cursor-pointer hover:bg-surface-container-low ${
                    item.read ? 'bg-surface-container-lowest' : 'bg-primary-fixed/20'
                  }`}
                >
                  <span
                    className={`mt-0.5 w-8 h-8 rounded-[9999px] flex items-center justify-center shrink-0 ${
                      item.read
                        ? 'bg-surface-container text-on-surface-variant'
                        : 'bg-primary-fixed text-primary'
                    }`}
                  >
                    <Icon name={getNotificationIcon(item.type)} className="text-lg" />
                  </span>

                  <div className="min-w-0 flex-1 space-y-0.5">
                    <div className="flex items-start justify-between gap-2">
                      <p
                        className={`text-body-sm leading-snug ${
                          item.read
                            ? 'font-medium text-on-surface'
                            : 'font-bold text-on-surface'
                        }`}
                      >
                        {item.title}
                      </p>
                      {!item.read && (
                        <span
                          aria-hidden="true"
                          className="mt-1.5 w-2 h-2 rounded-[9999px] bg-primary shrink-0"
                        />
                      )}
                    </div>
                    <p className="text-label-sm text-on-surface-variant line-clamp-2">
                      {item.message}
                    </p>
                    <p className="text-[11px] text-outline">
                      {formatRelativeTime(item.createdAt)}
                    </p>
                  </div>
                </button>
              ))
            )}
          </div>

          {hasMore && (
            <div className="p-2 border-t border-surface-container-high bg-surface-container-low">
              <button
                type="button"
                onClick={loadMore}
                disabled={loadingMore}
                className="w-full py-1.5 rounded-lg text-label-sm font-semibold text-primary hover:bg-primary-fixed/40 transition-colors disabled:opacity-50 cursor-pointer"
              >
                {loadingMore ? 'Đang tải...' : 'Tải thêm'}
              </button>
            </div>
          )}
        </div>
      )}
    </div>
  );
}
