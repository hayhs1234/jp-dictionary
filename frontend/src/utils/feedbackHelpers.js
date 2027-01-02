const MAX_URL_LENGTH = 500;

export const FEEDBACK_CATEGORIES = [
  {
    value: 'BUG',
    label: 'Lỗi giao diện / chức năng',
    badgeClass: 'bg-error-container/70 text-on-error-container border border-error/20',
  },
  {
    value: 'DATA_ERROR',
    label: 'Sai dữ liệu từ điển / JLPT',
    badgeClass: 'bg-secondary-fixed text-on-secondary-fixed-variant border border-secondary/20',
  },
  {
    value: 'FEATURE_REQUEST',
    label: 'Góp ý tính năng',
    badgeClass: 'bg-primary-fixed text-primary border border-outline-variant',
  },
  {
    value: 'OTHER',
    label: 'Khác',
    badgeClass: 'bg-surface-container text-on-surface-variant border border-surface-container-high',
  },
];

export const FEEDBACK_STATUSES = [
  {
    value: 'PENDING',
    label: 'Chờ xử lý',
    badgeClass: 'bg-amber-50 text-amber-800 border border-amber-200',
  },
  {
    value: 'IN_PROGRESS',
    label: 'Đang xử lý',
    badgeClass: 'bg-secondary-fixed text-on-secondary-fixed-variant border border-secondary/20',
  },
  {
    value: 'RESOLVED',
    label: 'Đã xử lý',
    badgeClass: 'bg-emerald-50 text-emerald-800 border border-emerald-200',
  },
];

const CATEGORY_MAP = new Map(FEEDBACK_CATEGORIES.map((item) => [item.value, item]));
const STATUS_MAP = new Map(FEEDBACK_STATUSES.map((item) => [item.value, item]));

function hasWhitespaceOrControl(value) {
  for (let i = 0; i < value.length; i += 1) {
    const code = value.charCodeAt(i);
    if (code <= 32 || code === 127) {
      return true;
    }
  }
  return false;
}

function isSafeRelativePath(value) {
  return (
    value.startsWith('/') &&
    !value.startsWith('//') &&
    value.length <= MAX_URL_LENGTH &&
    !hasWhitespaceOrControl(value)
  );
}

export function getFeedbackCategoryMeta(category) {
  return CATEGORY_MAP.get(category) || FEEDBACK_CATEGORIES[FEEDBACK_CATEGORIES.length - 1];
}

export function getFeedbackCategoryLabel(category) {
  return getFeedbackCategoryMeta(category).label;
}

export function getFeedbackStatusMeta(status) {
  return STATUS_MAP.get(status) || FEEDBACK_STATUSES[0];
}

export function getFeedbackStatusLabel(status) {
  return getFeedbackStatusMeta(status).label;
}

export function normalizeFeedbackFromUrl(rawUrl) {
  if (typeof rawUrl !== 'string') return '';
  const trimmed = rawUrl.trim();
  if (!isSafeRelativePath(trimmed)) return '';
  if (trimmed === '/feedback' || trimmed.startsWith('/feedback?') || trimmed.startsWith('/feedback/')) {
    return '';
  }
  return trimmed;
}

export function sanitizeNotificationTargetUrl(rawUrl) {
  if (typeof rawUrl !== 'string') return '';
  const trimmed = rawUrl.trim();
  return isSafeRelativePath(trimmed) ? trimmed : '';
}

export function sanitizeFeedbackPageUrlForLink(rawUrl) {
  if (typeof rawUrl !== 'string') return null;
  const trimmed = rawUrl.trim();
  if (!trimmed || trimmed.length > MAX_URL_LENGTH || hasWhitespaceOrControl(trimmed)) {
    return null;
  }
  if (trimmed.startsWith('/')) {
    return trimmed.startsWith('//') ? null : { href: trimmed, isExternal: false };
  }
  try {
    const parsed = new URL(trimmed);
    if (parsed.protocol === 'http:' || parsed.protocol === 'https:') {
      return { href: trimmed, isExternal: true };
    }
    return null;
  } catch {
    return null;
  }
}

export function formatUnreadBadge(count) {
  const numeric = Number.isFinite(count) ? Math.floor(count) : 0;
  if (numeric <= 0) return '';
  return numeric > 9 ? '9+' : String(numeric);
}

function pad2(num) {
  return String(num).padStart(2, '0');
}

export function formatDateTime(dateInput) {
  if (!dateInput) return '';
  const date = new Date(dateInput);
  if (Number.isNaN(date.getTime())) return '';
  return `${pad2(date.getDate())}/${pad2(date.getMonth() + 1)}/${date.getFullYear()} ${pad2(
    date.getHours()
  )}:${pad2(date.getMinutes())}`;
}

export function formatRelativeTime(dateInput, nowMs = Date.now()) {
  if (!dateInput) return '';
  const date = new Date(dateInput);
  const timeMs = date.getTime();
  if (Number.isNaN(timeMs)) return '';

  const diffSeconds = Math.max(0, Math.floor((nowMs - timeMs) / 1000));
  if (diffSeconds < 60) return 'Vừa xong';
  const diffMinutes = Math.floor(diffSeconds / 60);
  if (diffMinutes < 60) return `${diffMinutes} phút trước`;
  const diffHours = Math.floor(diffMinutes / 60);
  if (diffHours < 24) return `${diffHours} giờ trước`;
  const diffDays = Math.floor(diffHours / 24);
  if (diffDays < 7) return `${diffDays} ngày trước`;
  return formatDateTime(date);
}
