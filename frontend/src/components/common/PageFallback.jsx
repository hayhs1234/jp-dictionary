export default function PageFallback() {
  return (
    <div
      role="status"
      aria-live="polite"
      className="max-w-xl mx-auto w-full bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-xl shadow-sm text-center space-y-3 animate-pulse"
    >
      <div className="w-12 h-12 mx-auto rounded-[9999px] bg-surface-container" />
      <div className="h-4 w-48 mx-auto bg-surface-container rounded" />
      <p className="text-body-sm text-on-surface-variant">Đang tải trang...</p>
    </div>
  );
}

