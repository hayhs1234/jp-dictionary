import { useCallback, useEffect, useState } from 'react';
import { Link, useSearchParams } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import AdminShadowingSection from '../components/shadowing/AdminShadowingSection.jsx';
import AdminFeedbackSection from '../components/feedback/AdminFeedbackSection.jsx';
import authService, { extractApiError } from '../services/authService.js';
import feedbackService from '../services/feedbackService.js';

const PAGE_SIZE = 20;
const VALID_TABS = new Set(['users', 'shadowing', 'feedback']);

function normalizeTab(rawTab) {
  return VALID_TABS.has(rawTab) ? rawTab : 'users';
}

export default function AdminUsersPage() {
  const [searchParams, setSearchParams] = useSearchParams();
  const [users, setUsers] = useState([]);
  const [page, setPage] = useState(0);
  const [totalItems, setTotalItems] = useState(0);
  const [totalPages, setTotalPages] = useState(0);
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState('');
  const [pendingFeedbackCount, setPendingFeedbackCount] = useState(0);

  const activeTab = normalizeTab(searchParams.get('tab'));
  const initialFeedbackId = activeTab === 'feedback' ? searchParams.get('feedbackId') || '' : '';

  const handleSelectTab = (nextTab) => {
    const nextParams = new URLSearchParams(searchParams);
    if (nextTab === 'users') {
      nextParams.delete('tab');
    } else {
      nextParams.set('tab', nextTab);
    }
    if (nextTab !== 'feedback') {
      nextParams.delete('feedbackId');
    }
    setSearchParams(nextParams, { replace: true });
  };

  const handleClearInitialFeedbackId = useCallback(() => {
    if (!searchParams.has('feedbackId')) return;
    const nextParams = new URLSearchParams(searchParams);
    nextParams.delete('feedbackId');
    setSearchParams(nextParams, { replace: true });
  }, [searchParams, setSearchParams]);

  useEffect(() => {
    let active = true;
    feedbackService
      .listAdminFeedbacks({ status: 'PENDING', page: 0, size: 1 })
      .then((data) => {
        if (active && Number.isFinite(data?.pendingCount)) {
          setPendingFeedbackCount(Math.max(0, Math.floor(data.pendingCount)));
        }
      })
      .catch(() => {
        // Non-blocking badge fetch.
      });
    return () => {
      active = false;
    };
  }, []);

  useEffect(() => {
    let active = true;
    setLoading(true);
    setErrorMsg('');
    authService
      .getAdminUsers({ page, size: PAGE_SIZE })
      .then((data) => {
        if (!active) return;
        if (Array.isArray(data)) {
          setUsers(data);
          setTotalItems(data.length);
          setTotalPages(data.length > 0 ? 1 : 0);
          return;
        }
        const items = Array.isArray(data?.items) ? data.items : [];
        setUsers(items);
        setTotalItems(Number.isFinite(data?.totalItems) ? data.totalItems : items.length);
        setTotalPages(Number.isFinite(data?.totalPages) ? data.totalPages : (items.length > 0 ? 1 : 0));
      })
      .catch((err) => {
        if (active) setErrorMsg(extractApiError(err, 'Không thể tải danh sách người dùng.'));
      })
      .finally(() => {
        if (active) setLoading(false);
      });
    return () => {
      active = false;
    };
  }, [page]);

  return (
    <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
      <div className="flex flex-wrap items-center justify-between gap-2 border-b border-surface-container-high pb-space-md">
        <div className="flex items-center space-x-2">
          <Icon name="admin_panel_settings" className="text-primary text-2xl" />
          <div>
            <h1 className="text-headline-sm font-headline-sm font-bold text-on-surface">
              Quản trị tài khoản (ADMIN)
            </h1>
            <p className="text-body-sm text-on-surface-variant">
              Khu vực phân quyền dành riêng cho vai trò ADMIN qua Spring Security.
            </p>
          </div>
        </div>

        <Link
          to="/profile"
          className="px-3 py-1.5 rounded-lg bg-surface-container-low hover:bg-surface-container text-on-surface text-label-md font-medium border border-surface-container-high transition-colors"
        >
          Về trang cá nhân
        </Link>
      </div>

      <div className="flex flex-wrap items-center gap-2">
        <button
          type="button"
          onClick={() => handleSelectTab('users')}
          className={`px-3.5 py-1.5 rounded-lg text-label-sm font-semibold transition-colors cursor-pointer ${
            activeTab === 'users'
              ? 'bg-primary text-on-primary'
              : 'bg-surface-container-low text-on-surface-variant hover:bg-surface-container'
          }`}
        >
          Quản trị tài khoản
        </button>
        <button
          type="button"
          onClick={() => handleSelectTab('shadowing')}
          className={`px-3.5 py-1.5 rounded-lg text-label-sm font-semibold transition-colors cursor-pointer ${
            activeTab === 'shadowing'
              ? 'bg-primary text-on-primary'
              : 'bg-surface-container-low text-on-surface-variant hover:bg-surface-container'
          }`}
        >
          Quản lý Video Shadowing
        </button>
        <button
          type="button"
          onClick={() => handleSelectTab('feedback')}
          className={`inline-flex items-center gap-1.5 px-3.5 py-1.5 rounded-lg text-label-sm font-semibold transition-colors cursor-pointer ${
            activeTab === 'feedback'
              ? 'bg-primary text-on-primary'
              : 'bg-surface-container-low text-on-surface-variant hover:bg-surface-container'
          }`}
        >
          <span>Quản lý Feedback</span>
          {pendingFeedbackCount > 0 && (
            <span
              className={`min-w-[1.25rem] h-5 px-1.5 rounded-[9999px] text-[11px] font-bold inline-flex items-center justify-center ${
                activeTab === 'feedback'
                  ? 'bg-on-primary text-primary'
                  : 'bg-error text-on-error'
              }`}
            >
              {pendingFeedbackCount > 99 ? '99+' : pendingFeedbackCount}
            </span>
          )}
        </button>
      </div>

      {activeTab === 'shadowing' ? (
        <AdminShadowingSection />
      ) : activeTab === 'feedback' ? (
        <AdminFeedbackSection
          initialFeedbackId={initialFeedbackId}
          onClearInitialFeedbackId={handleClearInitialFeedbackId}
          onPendingCountChange={setPendingFeedbackCount}
        />
      ) : (
        <>
          {errorMsg && (
            <div className="p-3 rounded-lg bg-error-container/70 border border-error/30 text-on-error-container text-body-sm">
              {errorMsg}
            </div>
          )}

          {loading ? (
        <div className="space-y-2 animate-pulse">
          <div className="h-10 bg-surface-container rounded-lg" />
          <div className="h-10 bg-surface-container-low rounded-lg" />
        </div>
      ) : (
        <div className="overflow-x-auto">
          <table className="w-full text-left border-collapse text-body-sm">
            <thead>
              <tr className="border-b border-surface-container-high text-label-sm uppercase text-on-surface-variant">
                <th className="py-2.5 px-3">ID</th>
                <th className="py-2.5 px-3">Username</th>
                <th className="py-2.5 px-3">Họ tên</th>
                <th className="py-2.5 px-3">Email</th>
                <th className="py-2.5 px-3">Vai trò</th>
                <th className="py-2.5 px-3">JLPT</th>
                <th className="py-2.5 px-3">Trạng thái</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-surface-container-high">
              {users.map((item) => (
                <tr key={item.id} className="hover:bg-surface-container-low/60">
                  <td className="py-2.5 px-3 font-medium text-outline">{item.id}</td>
                  <td className="py-2.5 px-3 font-semibold text-on-surface">@{item.username}</td>
                  <td className="py-2.5 px-3 text-on-surface">{item.displayName}</td>
                  <td className="py-2.5 px-3 text-on-surface-variant">{item.email}</td>
                  <td className="py-2.5 px-3">
                    <span
                      className={`px-2 py-0.5 rounded text-label-sm font-bold ${
                        item.role === 'ADMIN'
                          ? 'bg-primary-fixed text-primary border border-outline-variant'
                          : 'bg-secondary-fixed text-on-secondary-fixed-variant'
                      }`}
                    >
                      {item.role}
                    </span>
                  </td>
                  <td className="py-2.5 px-3 font-semibold">{item.jlptTarget || 'N5'}</td>
                  <td className="py-2.5 px-3">
                    <span className="text-secondary font-medium">
                      {item.active ? 'Hoạt động' : 'Đã khóa'}
                    </span>
                  </td>
                </tr>
              ))}
            </tbody>
          </table>

          <div className="flex flex-wrap items-center justify-between gap-3 pt-4 border-t border-surface-container-high text-body-sm text-on-surface-variant">
            <span>
              Tổng: <strong className="text-on-surface">{totalItems}</strong> tài khoản
            </span>
            <div className="flex items-center space-x-2">
              <button
                type="button"
                disabled={page <= 0}
                onClick={() => setPage((prev) => Math.max(0, prev - 1))}
                className="px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-low hover:bg-surface-container text-on-surface text-label-md font-medium disabled:opacity-40 disabled:cursor-not-allowed transition-colors"
              >
                Trang trước
              </button>
              <span className="px-2 text-label-md font-medium text-on-surface">
                Trang {totalPages > 0 ? page + 1 : 0} / {totalPages}
              </span>
              <button
                type="button"
                disabled={page + 1 >= totalPages}
                onClick={() => setPage((prev) => prev + 1)}
                className="px-3 py-1.5 rounded-lg border border-surface-container-high bg-surface-container-low hover:bg-surface-container text-on-surface text-label-md font-medium disabled:opacity-40 disabled:cursor-not-allowed transition-colors"
              >
                Trang sau
              </button>
            </div>
          </div>
        </div>
      )}
        </>
      )}
    </section>
  );
}

