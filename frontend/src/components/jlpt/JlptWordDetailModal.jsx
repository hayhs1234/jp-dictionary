import { useEffect, useState } from 'react';
import Icon from '../common/Icon.jsx';
import Modal from '../common/Modal.jsx';
import WordCard from '../dictionary/WordCard.jsx';
import { extractApiError } from '../../services/authService.js';
import dictionaryService from '../../services/dictionaryService.js';

export default function JlptWordDetailModal({ entryId, onClose }) {
  const [word, setWord] = useState(null);
  const [loading, setLoading] = useState(false);
  const [errorMsg, setErrorMsg] = useState('');

  useEffect(() => {
    if (!entryId) {
      setWord(null);
      setErrorMsg('');
      return;
    }

    let cancelled = false;
    setLoading(true);
    setErrorMsg('');
    dictionaryService
      .getWordDetail(entryId, { throwOnError: true })
      .then((detail) => {
        if (!cancelled) {
          setWord(detail);
        }
      })
      .catch((err) => {
        if (!cancelled) {
          setErrorMsg(extractApiError(err, 'Không thể tải chi tiết từ vựng từ từ điển.'));
        }
      })
      .finally(() => {
        if (!cancelled) {
          setLoading(false);
        }
      });

    return () => {
      cancelled = true;
    };
  }, [entryId]);

  return (
    <Modal
      isOpen={Boolean(entryId)}
      onClose={onClose}
      maxWidth="max-w-4xl"
      ariaLabel="Chi tiết từ vựng trong từ điển"
    >
      <div className="flex items-center justify-between px-space-lg py-space-md border-b border-surface-container-high bg-surface-container-low">
        <div className="flex items-center gap-2">
          <Icon name="menu_book" className="text-primary text-xl" />
          <h2 className="text-title-md font-bold text-on-surface">Tra cứu chi tiết từ điển</h2>
        </div>
        <button
          type="button"
          onClick={onClose}
          className="p-1.5 rounded-lg text-on-surface-variant hover:text-on-surface hover:bg-surface-container cursor-pointer"
          aria-label="Đóng cửa sổ"
        >
          <Icon name="close" className="text-xl" />
        </button>
      </div>

      <div className="p-space-lg max-h-[82vh] overflow-y-auto bg-surface">
        {errorMsg ? (
          <div className="p-space-md rounded-xl bg-error-container/40 border border-error/30 text-error text-body-sm">
            {errorMsg}
          </div>
        ) : (
          <WordCard word={word} isLoading={loading} />
        )}
      </div>
    </Modal>
  );
}

