import { useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../common/Icon.jsx';
import Modal from '../common/Modal.jsx';
import { extractApiError } from '../../services/authService.js';
import flashcardService from '../../services/flashcardService.js';
import jlptService from '../../services/jlptService.js';

export default function JlptBatchFlashcardModal({ isOpen, topic, onClose }) {
  const [mode, setMode] = useState('new');
  const [decks, setDecks] = useState([]);
  const [selectedDeckId, setSelectedDeckId] = useState('');
  const [deckName, setDeckName] = useState('');
  const [loadingDecks, setLoadingDecks] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [errorMsg, setErrorMsg] = useState('');
  const [result, setResult] = useState(null);

  useEffect(() => {
    if (!isOpen || !topic) {
      return;
    }

    setMode('new');
    setDeckName(`JLPT ${topic.jlptLevel} • ${topic.title}`);
    setSelectedDeckId('');
    setErrorMsg('');
    setResult(null);
    setLoadingDecks(true);

    flashcardService
      .getMyDecks()
      .then((list) => {
        const safeList = Array.isArray(list) ? list : [];
        setDecks(safeList);
        if (safeList.length > 0) {
          setSelectedDeckId(String(safeList[0].id));
        }
      })
      .catch(() => {
        setDecks([]);
      })
      .finally(() => {
        setLoadingDecks(false);
      });
  }, [isOpen, topic]);

  const handleSubmit = async (event) => {
    event.preventDefault();
    if (!topic || submitting) {
      return;
    }

    if (mode === 'existing' && !selectedDeckId) {
      setErrorMsg('Vui lòng chọn một bộ thẻ sẵn có.');
      return;
    }
    if (mode === 'new' && !deckName.trim()) {
      setErrorMsg('Vui lòng nhập tên bộ thẻ mới.');
      return;
    }

    const isKanjiTopic = topic?.skillType === 'KANJI';
    const itemNoun = isKanjiTopic ? 'Hán tự' : 'từ vựng';
    const groupNoun = isKanjiTopic ? 'nhóm' : 'chủ đề';

    setSubmitting(true);
    setErrorMsg('');
    try {
      const payload =
        mode === 'existing'
          ? { targetDeckId: Number(selectedDeckId) }
          : {
              deckName: deckName.trim(),
              deckDescription: `Bộ thẻ ${itemNoun} lộ trình ${topic.jlptLevel}: ${topic.title}`,
            };

      const saved = await jlptService.saveTopicToFlashcardDeck(topic.id, payload);
      setResult(saved);
    } catch (err) {
      setErrorMsg(extractApiError(err, `Không thể đồng bộ ${groupNoun} vào bộ Flashcard.`));
    } finally {
      setSubmitting(false);
    }
  };

  const isKanjiTopic = topic?.skillType === 'KANJI';
  const itemNoun = isKanjiTopic ? 'Hán tự' : 'từ vựng';
  const groupNoun = isKanjiTopic ? 'nhóm' : 'chủ đề';

  return (
    <Modal
      isOpen={isOpen}
      onClose={onClose}
      maxWidth="max-w-lg"
      ariaLabel={`Lưu cả ${groupNoun} vào Flashcard`}
    >
      <div className="flex items-center justify-between px-space-lg py-space-md border-b border-surface-container-high bg-surface-container-low">
        <div className="flex items-center gap-2">
          <Icon name="style" className="text-primary text-xl" />
          <h2 className="text-title-md font-bold text-on-surface">
            Lưu {groupNoun} vào Flashcard
          </h2>
        </div>
        <button
          type="button"
          onClick={onClose}
          className="p-1.5 rounded-lg text-on-surface-variant hover:text-on-surface hover:bg-surface-container cursor-pointer"
          aria-label="Đóng"
        >
          <Icon name="close" className="text-xl" />
        </button>
      </div>

      <div className="p-space-lg space-y-space-md">
        {result ? (
          <div className="space-y-space-md">
            <div className="p-space-md rounded-xl bg-secondary-container/40 border border-secondary/30 space-y-2">
              <div className="flex items-center gap-2 text-secondary font-bold">
                <Icon name="check_circle" className="text-xl" />
                <span>Đã đồng bộ thành công!</span>
              </div>
              <p className="text-body-sm text-on-surface">
                Bộ thẻ <strong>{result.deckName}</strong> đã được thêm{' '}
                <strong>{result.addedCount}</strong> {isKanjiTopic ? 'Hán tự' : 'từ'} mới
                {result.skippedCount > 0
                  ? ` (bỏ qua ${result.skippedCount} ${isKanjiTopic ? 'Hán tự' : 'từ'} đã có sẵn)`
                  : ''}
                .
              </p>
            </div>

            <div className="flex items-center justify-end gap-2">
              <button
                type="button"
                onClick={onClose}
                className="px-4 py-2 rounded-lg border border-surface-container-high text-body-sm font-medium text-on-surface hover:bg-surface-container-low cursor-pointer"
              >
                Đóng
              </button>
              <Link
                to={`/decks?deckId=${result.deckId}`}
                onClick={onClose}
                className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary text-on-primary text-body-sm font-semibold hover:bg-primary-container"
              >
                <Icon name="open_in_new" className="text-base" />
                <span>Mở bộ thẻ ngay</span>
              </Link>
            </div>
          </div>
        ) : (
          <form onSubmit={handleSubmit} className="space-y-space-md">
            <p className="text-body-sm text-on-surface-variant">
              Toàn bộ <strong>{topic?.totalItems || 0} {itemNoun}</strong> trong {groupNoun}{' '}
              <strong>{topic?.title}</strong> sẽ được lưu để bạn ôn tập SRS.
            </p>

            <div className="grid grid-cols-2 gap-2">
              <button
                type="button"
                onClick={() => setMode('new')}
                className={`px-3 py-2 rounded-lg border text-label-md font-semibold cursor-pointer transition-colors ${
                  mode === 'new'
                    ? 'bg-primary-fixed border-primary text-primary'
                    : 'bg-surface-container-low border-surface-container-high text-on-surface-variant'
                }`}
              >
                Tạo bộ thẻ mới
              </button>
              <button
                type="button"
                onClick={() => setMode('existing')}
                disabled={!loadingDecks && decks.length === 0}
                className={`px-3 py-2 rounded-lg border text-label-md font-semibold cursor-pointer transition-colors disabled:opacity-50 ${
                  mode === 'existing'
                    ? 'bg-primary-fixed border-primary text-primary'
                    : 'bg-surface-container-low border-surface-container-high text-on-surface-variant'
                }`}
              >
                Chọn bộ thẻ có sẵn
              </button>
            </div>

            {mode === 'new' ? (
              <div className="space-y-1.5">
                <label className="block text-label-md font-semibold text-on-surface">
                  Tên bộ thẻ mới
                </label>
                <input
                  type="text"
                  value={deckName}
                  onChange={(e) => setDeckName(e.target.value)}
                  maxLength={150}
                  className="w-full px-3 py-2 rounded-lg border border-outline-variant bg-surface-container-lowest text-body-md text-on-surface focus:outline-none focus:border-primary"
                  placeholder="Ví dụ: JLPT N5 • Chào hỏi"
                />
              </div>
            ) : (
              <div className="space-y-1.5">
                <label className="block text-label-md font-semibold text-on-surface">
                  Chọn bộ thẻ của bạn
                </label>
                {loadingDecks ? (
                  <div className="h-10 rounded-lg bg-surface-container animate-pulse" />
                ) : (
                  <select
                    value={selectedDeckId}
                    onChange={(e) => setSelectedDeckId(e.target.value)}
                    className="w-full px-3 py-2 rounded-lg border border-outline-variant bg-surface-container-lowest text-body-md text-on-surface focus:outline-none focus:border-primary"
                  >
                    {decks.map((deck) => (
                      <option key={deck.id} value={deck.id}>
                        {deck.name} ({deck.cardCount || 0} thẻ)
                      </option>
                    ))}
                  </select>
                )}
              </div>
            )}

            {errorMsg && (
              <p className="text-body-sm text-error bg-error-container/30 px-3 py-2 rounded-lg">
                {errorMsg}
              </p>
            )}

            <div className="flex items-center justify-end gap-2 pt-2">
              <button
                type="button"
                onClick={onClose}
                className="px-4 py-2 rounded-lg border border-surface-container-high text-body-sm font-medium text-on-surface hover:bg-surface-container-low cursor-pointer"
              >
                Hủy
              </button>
              <button
                type="submit"
                disabled={submitting}
                className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary text-on-primary text-body-sm font-semibold hover:bg-primary-container disabled:opacity-60 cursor-pointer"
              >
                <Icon name="save" className="text-base" />
                <span>{submitting ? 'Đang lưu...' : 'Lưu vào Flashcard'}</span>
              </button>
            </div>
          </form>
        )}
      </div>
    </Modal>
  );
}

