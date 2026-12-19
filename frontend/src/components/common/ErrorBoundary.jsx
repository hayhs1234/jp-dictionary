import { Component } from 'react';
import Icon from './Icon.jsx';
import { isChunkLoadError } from '../../utils/errorBoundaryHelpers.js';

const IS_DEV = typeof import.meta !== 'undefined' && Boolean(import.meta.env?.DEV);

export default class ErrorBoundary extends Component {
  constructor(props) {
    super(props);
    this.state = { hasError: false, error: null };
    this.handleReset = this.handleReset.bind(this);
    this.handleReload = this.handleReload.bind(this);
  }

  static getDerivedStateFromError(error) {
    return { hasError: true, error };
  }

  componentDidCatch(error, errorInfo) {
    if (IS_DEV) {
      console.error('[ErrorBoundary]', error, errorInfo);
    }
  }

  componentDidUpdate(prevProps) {
    if (this.state.hasError && prevProps.resetKey !== this.props.resetKey) {
      this.setState({ hasError: false, error: null });
    }
  }

  handleReset() {
    this.setState({ hasError: false, error: null });
  }

  handleReload() {
    window.location.reload();
  }

  render() {
    if (!this.state.hasError) {
      return this.props.children;
    }

    const { scope = 'route' } = this.props;
    const { error } = this.state;
    const chunkError = isChunkLoadError(error);

    const card = (
      <section
        role="alert"
        className="max-w-xl mx-auto w-full bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl shadow-sm text-center space-y-space-md"
      >
        <div className="w-14 h-14 mx-auto rounded-[9999px] bg-error-container text-on-error-container flex items-center justify-center">
          <Icon name={chunkError ? 'wifi_off' : 'error'} className="text-3xl" />
        </div>

        <div className="space-y-1.5">
          <h1 className="text-headline-sm font-headline-sm font-bold text-on-surface">
            {chunkError ? 'Không thể tải nội dung trang' : 'Đã xảy ra sự cố hiển thị'}
          </h1>
          <p className="text-body-md text-on-surface-variant">
            {chunkError
              ? 'Phiên bản mới có thể đã được cập nhật hoặc kết nối mạng bị gián đoạn. Vui lòng tải lại trang để tiếp tục.'
              : 'Trang gặp lỗi ngoài ý muốn. Bạn có thể thử lại hoặc quay về trang chủ.'}
          </p>
        </div>

        {IS_DEV && error?.message && (
          <pre className="text-left text-label-sm bg-surface-container-low border border-surface-container-high rounded-lg p-3 overflow-x-auto text-on-surface-variant">
            {error.message}
          </pre>
        )}

        <div className="flex flex-wrap items-center justify-center gap-2 pt-1">
          {chunkError ? (
            <button
              type="button"
              onClick={this.handleReload}
              className="inline-flex items-center space-x-1.5 bg-primary hover:bg-primary-container text-on-primary px-space-md py-2 rounded-lg text-label-md font-semibold transition-colors cursor-pointer"
            >
              <Icon name="refresh" className="text-base" />
              <span>Tải lại trang</span>
            </button>
          ) : (
            <button
              type="button"
              onClick={this.handleReset}
              className="inline-flex items-center space-x-1.5 bg-primary hover:bg-primary-container text-on-primary px-space-md py-2 rounded-lg text-label-md font-semibold transition-colors cursor-pointer"
            >
              <Icon name="refresh" className="text-base" />
              <span>Thử lại</span>
            </button>
          )}

          <a
            href="/"
            className="inline-flex items-center space-x-1.5 border border-surface-container-high hover:bg-surface-container-low text-on-surface px-space-md py-2 rounded-lg text-label-md font-semibold transition-colors"
          >
            <Icon name="home" className="text-base" />
            <span>Về trang chủ</span>
          </a>
        </div>
      </section>
    );

    if (scope === 'root') {
      return (
        <div className="min-h-screen flex items-center justify-center p-space-md bg-background text-on-surface">
          {card}
        </div>
      );
    }

    return card;
  }
}

