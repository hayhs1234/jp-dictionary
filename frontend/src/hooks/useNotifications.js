import { useCallback, useEffect, useRef, useState } from 'react';
import notificationService from '../services/notificationService.js';
import { normalizePageResponse } from '../utils/paginationHelpers.js';

const PAGE_SIZE = 15;
const POLL_INTERVAL_MS = 45_000;

function extractUnreadCount(data, fallback = 0) {
  if (Number.isFinite(data?.unreadCount)) {
    return Math.max(0, Math.floor(data.unreadCount));
  }
  return fallback;
}

function mergeUniqueById(existing, incoming) {
  const seen = new Set(existing.map((item) => item.id));
  const merged = [...existing];
  for (const item of incoming) {
    if (!seen.has(item.id)) {
      seen.add(item.id);
      merged.push(item);
    }
  }
  return merged;
}

export function useNotifications(enabled = true) {
  const [items, setItems] = useState([]);
  const [unreadCount, setUnreadCount] = useState(0);
  const [page, setPage] = useState(0);
  const [totalPages, setTotalPages] = useState(0);
  const [loading, setLoading] = useState(false);
  const [loadingMore, setLoadingMore] = useState(false);
  const [markingAll, setMarkingAll] = useState(false);
  const [errorMsg, setErrorMsg] = useState('');

  const listSeqRef = useRef(0);
  const mountedRef = useRef(true);

  useEffect(() => {
    mountedRef.current = true;
    return () => {
      mountedRef.current = false;
      listSeqRef.current += 1;
    };
  }, []);

  const resetState = useCallback(() => {
    listSeqRef.current += 1;
    setItems([]);
    setUnreadCount(0);
    setPage(0);
    setTotalPages(0);
    setLoading(false);
    setLoadingMore(false);
    setMarkingAll(false);
    setErrorMsg('');
  }, []);

  const refreshUnreadCount = useCallback(async () => {
    if (!enabled) return;
    try {
      const data = await notificationService.getUnreadCount();
      if (mountedRef.current) {
        setUnreadCount(extractUnreadCount(data, 0));
      }
    } catch {
      // Silent failure for background polling.
    }
  }, [enabled]);

  useEffect(() => {
    if (!enabled) {
      resetState();
      return undefined;
    }

    refreshUnreadCount();

    const intervalId = window.setInterval(() => {
      if (document.visibilityState === 'visible') {
        refreshUnreadCount();
      }
    }, POLL_INTERVAL_MS);

    const handleVisibilityChange = () => {
      if (document.visibilityState === 'visible') {
        refreshUnreadCount();
      }
    };

    document.addEventListener('visibilitychange', handleVisibilityChange);
    return () => {
      window.clearInterval(intervalId);
      document.removeEventListener('visibilitychange', handleVisibilityChange);
    };
  }, [enabled, refreshUnreadCount, resetState]);

  const loadFirstPage = useCallback(async () => {
    if (!enabled) return;
    const seq = ++listSeqRef.current;
    setLoading(true);
    setErrorMsg('');
    try {
      const data = await notificationService.listNotifications({ page: 0, size: PAGE_SIZE });
      if (!mountedRef.current || seq !== listSeqRef.current) return;
      const normalized = normalizePageResponse(data, 0, PAGE_SIZE);
      setItems(normalized.items);
      setPage(normalized.page);
      setTotalPages(normalized.totalPages);
      setUnreadCount((prev) => extractUnreadCount(data, prev));
    } catch {
      if (mountedRef.current && seq === listSeqRef.current) {
        setErrorMsg('Không thể tải danh sách thông báo.');
      }
    } finally {
      if (mountedRef.current && seq === listSeqRef.current) {
        setLoading(false);
      }
    }
  }, [enabled]);

  const loadMore = useCallback(async () => {
    if (!enabled || loadingMore || page + 1 >= totalPages) return;
    const seq = ++listSeqRef.current;
    const nextPage = page + 1;
    setLoadingMore(true);
    setErrorMsg('');
    try {
      const data = await notificationService.listNotifications({ page: nextPage, size: PAGE_SIZE });
      if (!mountedRef.current || seq !== listSeqRef.current) return;
      const normalized = normalizePageResponse(data, nextPage, PAGE_SIZE);
      setItems((prev) => mergeUniqueById(prev, normalized.items));
      setPage(normalized.page);
      setTotalPages(normalized.totalPages);
      setUnreadCount((prev) => extractUnreadCount(data, prev));
    } catch {
      if (mountedRef.current && seq === listSeqRef.current) {
        setErrorMsg('Không thể tải thêm thông báo.');
      }
    } finally {
      if (mountedRef.current && seq === listSeqRef.current) {
        setLoadingMore(false);
      }
    }
  }, [enabled, loadingMore, page, totalPages]);

  const markRead = useCallback(async (notification) => {
    if (!notification || notification.read) return;
    try {
      await notificationService.markAsRead(notification.id);
      if (!mountedRef.current) return;
      setItems((prev) =>
        prev.map((item) => (item.id === notification.id ? { ...item, read: true } : item))
      );
      setUnreadCount((prev) => Math.max(0, prev - 1));
    } catch {
      // Keep navigation usable even if mark-read fails transiently.
    }
  }, []);

  const markAllAsRead = useCallback(async () => {
    if (!enabled || markingAll || unreadCount <= 0) return;
    setMarkingAll(true);
    setErrorMsg('');
    try {
      await notificationService.markAllAsRead();
      if (!mountedRef.current) return;
      setItems((prev) => prev.map((item) => ({ ...item, read: true })));
      setUnreadCount(0);
    } catch {
      if (mountedRef.current) {
        setErrorMsg('Không thể đánh dấu tất cả là đã đọc.');
      }
    } finally {
      if (mountedRef.current) {
        setMarkingAll(false);
      }
    }
  }, [enabled, markingAll, unreadCount]);

  return {
    items,
    unreadCount,
    hasMore: page + 1 < totalPages,
    loading,
    loadingMore,
    markingAll,
    errorMsg,
    loadFirstPage,
    loadMore,
    markRead,
    markAllAsRead,
    refreshUnreadCount,
  };
}

export default useNotifications;

