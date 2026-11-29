import { useLocation, useNavigate } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import Modal from '../common/Modal.jsx';

export default function AuthModal({
  isOpen,
  onClose,
  wordLabel = '',
  subtitle = 'Lưu từ vựng vào bộ thẻ cá nhân',
  message = '',
}) {
  const navigate = useNavigate();
  const location = useLocation();

  const handleGoToAuth = (path) => {
    onClose?.();
    navigate(path, { state: { from: location } });
  };

  return (
    <Modal isOpen={isOpen} onClose={onClose} ariaLabel="Yêu cầu đăng nhập">
      <div className="p-space-lg space-y-space-md">
        <div className="flex items-start justify-between gap-3">
          <div className="flex items-center space-x-3">
            <div className="w-11 h-11 rounded-xl bg-primary-fixed text-primary border border-outline-variant flex items-center justify-center shrink-0">
              <Icon name="bookmark_add" className="text-2xl" />
            </div>
            <div>
              <h2 className="text-title-md font-bold text-on-surface">
                Yêu cầu đăng nhập
              </h2>
              <p className="text-label-sm text-outline">{subtitle}</p>
            </div>
          </div>
          <button
            type="button"
            onClick={onClose}
            aria-label="Đóng thông báo"
            className="p-1.5 text-on-surface-variant hover:text-on-surface hover:bg-surface-container-low rounded-lg transition-colors cursor-pointer"
          >
            <Icon name="close" className="text-xl" />
          </button>
        </div>

        <p className="text-body-md text-on-surface-variant leading-relaxed">
          {message ? (
            message
          ) : wordLabel ? (
            <>
              Bạn cần đăng nhập tài khoản để thêm từ{' '}
              <strong className="text-on-surface font-bold">{wordLabel}</strong> vào bộ thẻ
              Flashcard cá nhân.
            </>
          ) : (
            'Bạn cần đăng nhập tài khoản để sử dụng chức năng tạo bộ thẻ và lưu Flashcard cá nhân.'
          )}
        </p>

        <div className="flex flex-col sm:flex-row sm:items-center justify-end gap-2 pt-2 border-t border-surface-container-high">
          <button
            type="button"
            onClick={onClose}
            className="px-4 py-2 rounded-xl border border-surface-container-high text-body-sm font-semibold text-on-surface-variant hover:bg-surface-container-low transition-colors cursor-pointer"
          >
            Để sau
          </button>
          <button
            type="button"
            onClick={() => handleGoToAuth('/register')}
            className="px-4 py-2 rounded-xl border border-outline-variant text-primary hover:bg-primary-fixed/40 text-body-sm font-semibold transition-colors cursor-pointer"
          >
            Đăng ký
          </button>
          <button
            type="button"
            onClick={() => handleGoToAuth('/login')}
            className="px-4 py-2 rounded-xl bg-primary hover:bg-primary-container text-on-primary text-body-sm font-bold flex items-center justify-center space-x-1.5 shadow-sm transition-colors cursor-pointer"
          >
            <Icon name="login" className="text-lg" />
            <span>Đăng nhập ngay</span>
          </button>
        </div>
      </div>
    </Modal>
  );
}
