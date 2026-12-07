import { useNavigate } from 'react-router-dom';

const DICTIONARY_MODE_TABS = [
  { id: 'vocab', label: 'Tra từ vựng', to: '/' },
  { id: 'translate', label: 'Dịch câu / Đoạn văn', to: '/translate' },
  { id: 'kanji', label: 'Hán tự (Kanji)', to: '/kanji' },
];

export default function DictionaryModeTabs({ activeTab = 'vocab' }) {
  const navigate = useNavigate();

  return (
    <div className="flex flex-wrap items-center bg-surface-container p-1 rounded-lg">
      {DICTIONARY_MODE_TABS.map((tab) => {
        const isActive = tab.id === activeTab;
        return (
          <button
            key={tab.id}
            type="button"
            onClick={() => {
              if (!isActive) navigate(tab.to);
            }}
            aria-current={isActive ? 'page' : undefined}
            className={`px-space-md py-1 rounded text-label-md font-label-md transition-colors ${
              isActive
                ? 'bg-surface-container-lowest text-primary font-bold shadow-xs'
                : 'text-on-surface-variant hover:text-primary cursor-pointer'
            }`}
          >
            {tab.label}
          </button>
        );
      })}
    </div>
  );
}

