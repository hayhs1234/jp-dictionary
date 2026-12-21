import Icon from '../common/Icon.jsx';

const PLAYBACK_RATES = [0.5, 0.75, 1, 1.25];

export default function ShadowingToolbar({
  showJapanese,
  onToggleJapanese,
  showFurigana,
  onToggleFurigana,
  showRomaji,
  onToggleRomaji,
  showTranslation,
  onToggleTranslation,
  isTranslating,
  hasTranslation,
  loopCurrentSentence,
  onToggleLoop,
  playbackRate,
  onChangePlaybackRate,
  onPrevSegment,
  onNextSegment,
  recorder,
  isAuthenticated,
}) {
  return (
    <div className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md shadow-sm space-y-3">
      {/* Row 1: Display toggles */}
      <div className="flex flex-wrap items-center gap-2">
        <ToggleChip
          active={showJapanese}
          onClick={onToggleJapanese}
          icon={showJapanese ? 'subtitles' : 'subtitles_off'}
          label="Phụ đề Nhật (S)"
        />
        <ToggleChip
          active={showFurigana}
          onClick={onToggleFurigana}
          icon="translate"
          label="Furigana"
        />
        <ToggleChip
          active={showRomaji}
          onClick={onToggleRomaji}
          icon="spellcheck"
          label="Romaji"
        />
        <button
          type="button"
          onClick={onToggleTranslation}
          disabled={isTranslating}
          className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-label-sm font-semibold border transition-colors ${
            showTranslation
              ? 'bg-secondary-fixed text-on-secondary-fixed-variant border-secondary/40'
              : 'bg-surface-container-low text-on-surface-variant border-surface-container-high hover:text-primary'
          } disabled:opacity-60`}
          title={
            !hasTranslation && !isAuthenticated
              ? 'Đăng nhập để dịch video sang tiếng Việt'
              : 'Bật/tắt bản dịch tiếng Việt (T)'
          }
        >
          <Icon
            name={isTranslating ? 'progress_activity' : 'g_translate'}
            className="text-base"
          />
          <span>
            {isTranslating
              ? 'Đang dịch...'
              : hasTranslation
                ? 'Dịch Việt (T)'
                : 'Dịch sang Việt'}
          </span>
        </button>
      </div>

      {/* Row 2: Playback & shadowing controls */}
      <div className="flex flex-wrap items-center justify-between gap-2 pt-2 border-t border-surface-container-high">
        <div className="flex flex-wrap items-center gap-1.5">
          <button
            type="button"
            onClick={onPrevSegment}
            className="px-2.5 py-1.5 rounded-lg bg-surface-container-low hover:bg-surface-container text-on-surface text-label-sm font-medium border border-surface-container-high inline-flex items-center gap-1"
            title="Câu trước (←)"
          >
            <Icon name="skip_previous" className="text-base" />
            <span>Trước</span>
          </button>
          <button
            type="button"
            onClick={onNextSegment}
            className="px-2.5 py-1.5 rounded-lg bg-surface-container-low hover:bg-surface-container text-on-surface text-label-sm font-medium border border-surface-container-high inline-flex items-center gap-1"
            title="Câu sau (→)"
          >
            <span>Sau</span>
            <Icon name="skip_next" className="text-base" />
          </button>
          <ToggleChip
            active={loopCurrentSentence}
            onClick={onToggleLoop}
            icon="repeat_one"
            label="Lặp câu (R)"
          />
        </div>

        <div className="flex items-center gap-1">
          <span className="text-label-sm text-outline mr-1">Tốc độ:</span>
          {PLAYBACK_RATES.map((rate) => (
            <button
              key={rate}
              type="button"
              onClick={() => onChangePlaybackRate(rate)}
              className={`px-2 py-1 rounded-md text-label-sm font-semibold transition-colors ${
                playbackRate === rate
                  ? 'bg-primary text-on-primary'
                  : 'bg-surface-container-low text-on-surface-variant hover:bg-surface-container'
              }`}
            >
              {rate}x
            </button>
          ))}
        </div>
      </div>

      {/* Row 3: In-browser voice recorder */}
      <div className="flex flex-wrap items-center justify-between gap-2 pt-2 border-t border-surface-container-high">
        <div className="flex flex-wrap items-center gap-2">
          {recorder.status !== 'recording' ? (
            <button
              type="button"
              onClick={recorder.startRecording}
              className="px-3 py-1.5 rounded-lg bg-surface-container-low hover:bg-error-container/40 text-on-surface border border-surface-container-high text-label-sm font-semibold inline-flex items-center gap-1.5 transition-colors"
            >
              <Icon name="mic" className="text-base text-error" />
              <span>Ghi âm so sánh</span>
            </button>
          ) : (
            <button
              type="button"
              onClick={recorder.stopRecording}
              className="px-3 py-1.5 rounded-lg bg-error text-on-error text-label-sm font-semibold inline-flex items-center gap-1.5 animate-pulse"
            >
              <Icon name="stop_circle" className="text-base" />
              <span>Dừng ghi âm</span>
            </button>
          )}
          <span className="text-label-sm text-outline">
            Ghi trực tiếp trên trình duyệt (không tải lên server)
          </span>
        </div>

        {recorder.audioUrl && (
          <div className="flex items-center gap-2 w-full sm:w-auto">
            <audio controls src={recorder.audioUrl} className="h-8 max-w-[220px]" />
            <button
              type="button"
              onClick={recorder.clearRecording}
              className="p-1 rounded-lg text-outline hover:text-error hover:bg-error-container/30"
              title="Xóa bản ghi âm"
            >
              <Icon name="delete" className="text-lg" />
            </button>
          </div>
        )}

        {recorder.errorMessage && (
          <p className="w-full text-label-sm text-error">{recorder.errorMessage}</p>
        )}
      </div>
    </div>
  );
}

function ToggleChip({ active, onClick, icon, label }) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg text-label-sm font-semibold border transition-colors ${
        active
          ? 'bg-primary-fixed text-primary border-primary/40'
          : 'bg-surface-container-low text-on-surface-variant border-surface-container-high hover:text-primary'
      }`}
    >
      <Icon name={icon} className="text-base" />
      <span>{label}</span>
    </button>
  );
}

