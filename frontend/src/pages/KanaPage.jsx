import { useCallback, useEffect, useMemo, useState } from 'react';
import { useSearchParams } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import Modal from '../components/common/Modal.jsx';
import KanaChartGrid from '../components/kana/KanaChartGrid.jsx';
import KanaDetailPanel from '../components/kana/KanaDetailPanel.jsx';
import KanaSpecialRulesCard from '../components/kana/KanaSpecialRulesCard.jsx';
import { KANA_GROUPS, KANA_SCRIPTS } from '../data/kanaData.js';
import {
  findKanaEntry,
  getDefaultKanaEntry,
  getKanaRows,
  normalizeGroup,
  normalizeScript,
} from '../utils/kanaHelpers.js';
import { speakJapanese } from '../utils/speech.js';

export default function KanaPage() {
  const [searchParams, setSearchParams] = useSearchParams();

  const script = normalizeScript(searchParams.get('script'));
  const group = normalizeGroup(searchParams.get('group'));
  const charParam = searchParams.get('char');

  const [speakOnClick, setSpeakOnClick] = useState(true);
  const [mobileModalOpen, setMobileModalOpen] = useState(false);

  const selectedEntry = useMemo(() => {
    if (group === 'rules') {
      return null;
    }
    if (charParam) {
      const found = findKanaEntry(charParam, script);
      if (found && found.script === script) {
        return found;
      }
    }
    return getDefaultKanaEntry(script, group);
  }, [charParam, script, group]);

  // Keep URL params normalized if char matches another group within the same script
  useEffect(() => {
    if (group !== 'rules' && selectedEntry && selectedEntry.group !== group && charParam) {
      setSearchParams(
        { script: selectedEntry.script, group: selectedEntry.group, char: selectedEntry.char },
        { replace: true }
      );
    }
  }, [selectedEntry, group, charParam, setSearchParams]);

  const rows = useMemo(() => getKanaRows(script, group), [script, group]);
  const activeGroupMeta = KANA_GROUPS.find((g) => g.id === group) || KANA_GROUPS[0];

  const handleScriptChange = useCallback(
    (nextScript) => {
      if (nextScript === script) return;
      if (group === 'rules') {
        setSearchParams({ script: nextScript, group: 'rules' });
        return;
      }
      // Try switching to counterpart character in the target script
      const targetChar = selectedEntry?.counterpart || getDefaultKanaEntry(nextScript, group)?.char;
      const params = { script: nextScript, group };
      if (targetChar) params.char = targetChar;
      setSearchParams(params);
    },
    [script, group, selectedEntry, setSearchParams]
  );

  const handleGroupChange = useCallback(
    (nextGroup) => {
      if (nextGroup === group) return;
      if (nextGroup === 'rules') {
        setSearchParams({ script, group: 'rules' });
        return;
      }
      const firstInGroup = getDefaultKanaEntry(script, nextGroup);
      const params = { script, group: nextGroup };
      if (firstInGroup?.char) params.char = firstInGroup.char;
      setSearchParams(params);
    },
    [script, group, setSearchParams]
  );

  const handleSelectItem = useCallback(
    (item) => {
      if (!item?.char) return;
      if (speakOnClick) {
        speakJapanese(item.char);
      }
      setSearchParams({ script, group, char: item.char });
      if (typeof window !== 'undefined' && window.innerWidth < 1024) {
        setMobileModalOpen(true);
      }
    },
    [script, group, speakOnClick, setSearchParams]
  );

  const handleJumpToChar = useCallback(
    (targetChar) => {
      const found = findKanaEntry(targetChar, script);
      if (!found) return;
      if (speakOnClick) {
        speakJapanese(found.char);
      }
      setSearchParams({
        script: found.script,
        group: found.group,
        char: found.char,
      });
    },
    [script, speakOnClick, setSearchParams]
  );

  return (
    <div className="space-y-space-lg">
      {/* Page Header & Controls */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
        <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
          <div>
            <div className="flex items-center gap-2 text-label-sm font-bold uppercase tracking-wider text-primary">
              <Icon name="translate" className="text-base" />
              <span>Làm quen Tiếng Nhật cơ bản</span>
            </div>
            <h1 className="text-headline-md font-headline-md font-bold text-on-surface mt-1">
              Bảng chữ cái Hiragana &amp; Katakana
            </h1>
            <p className="text-body-sm text-on-surface-variant mt-1">
              Bấm vào từng chữ cái để nghe phát âm, xem thứ tự nét viết động, tự tô nét và học từ vựng ví dụ.
            </p>
          </div>

          {/* Script Switcher (Hiragana / Katakana) */}
          <div className="flex items-center gap-3 self-start md:self-center">
            <div className="inline-flex p-1 rounded-xl bg-surface-container border border-surface-container-high">
              {KANA_SCRIPTS.map((s) => {
                const isActive = script === s.id;
                return (
                  <button
                    key={s.id}
                    type="button"
                    onClick={() => handleScriptChange(s.id)}
                    aria-pressed={isActive}
                    className={`px-4 py-2 rounded-lg text-label-md font-bold transition-all cursor-pointer flex items-center gap-2 ${isActive
                        ? 'bg-primary text-on-primary shadow-sm'
                        : 'text-on-surface-variant hover:text-on-surface'
                      }`}
                  >
                    <span className="font-kanji-headline text-lg leading-none">{s.sample}</span>
                    <span>{s.label}</span>
                  </button>
                );
              })}
            </div>
          </div>
        </div>

        {/* Group Tabs + Audio-on-click Toggle */}
        <div className="flex flex-wrap items-center justify-between gap-3 pt-2 border-t border-surface-container-high">
          <div className="flex flex-wrap items-center gap-2">
            {KANA_GROUPS.map((g) => {
              const isActive = group === g.id;
              return (
                <button
                  key={g.id}
                  type="button"
                  onClick={() => handleGroupChange(g.id)}
                  className={`px-3.5 py-1.5 rounded-lg text-label-md font-semibold transition-colors cursor-pointer ${isActive
                      ? 'bg-primary-fixed text-primary border border-outline-variant font-bold'
                      : 'bg-surface-container-low text-on-surface-variant border border-surface-container-high hover:text-on-surface'
                    }`}
                >
                  {g.label}
                </button>
              );
            })}
          </div>

          {group !== 'rules' && (
            <button
              type="button"
              onClick={() => setSpeakOnClick((prev) => !prev)}
              aria-pressed={speakOnClick}
              className={`inline-flex items-center gap-1.5 px-3 py-1.5 rounded-lg border text-label-sm font-semibold transition-colors cursor-pointer ${speakOnClick
                  ? 'bg-secondary-fixed/50 border-secondary-container text-on-secondary-fixed-variant'
                  : 'bg-surface-container-low border-surface-container-high text-on-surface-variant'
                }`}
              title="Tự động phát âm khi bấm chọn một chữ cái"
            >
              <Icon name={speakOnClick ? 'volume_up' : 'volume_off'} className="text-base" />
              <span>{speakOnClick ? 'Đọc âm khi bấm: Bật' : 'Đọc âm khi bấm: Tắt'}</span>
            </button>
          )}
        </div>
      </section>

      {/* Main Content */}
      {group === 'rules' ? (
        <KanaSpecialRulesCard />
      ) : (
        <div className="grid grid-cols-1 lg:grid-cols-12 gap-space-lg items-start">
          {/* Left: Kana Chart */}
          <section className="lg:col-span-7 bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-lg shadow-sm space-y-space-md">
            <div className="flex items-center justify-between gap-2">
              <h2 className="text-headline-sm font-headline-sm font-bold text-on-surface">
                {script === 'hiragana' ? 'Bảng Hiragana (ひらがな)' : 'Bảng Katakana (カタカナ)'} —{' '}
                <span className="text-primary">{activeGroupMeta.shortLabel}</span>
              </h2>
              <span className="hidden sm:inline-flex items-center gap-1.5 text-label-sm text-outline">
                <span className="w-2 h-2 rounded-full bg-secondary inline-block" />
                <span>Có mẹo đọc / dễ nhầm</span>
              </span>
            </div>

            <KanaChartGrid
              rows={rows}
              columns={activeGroupMeta.columns}
              selectedChar={selectedEntry?.char || ''}
              onSelectChar={handleSelectItem}
            />
          </section>

          {/* Right: Sticky Detail Panel on Desktop (lg+) */}
          <aside className="hidden lg:block lg:col-span-5 lg:sticky lg:top-20">
            <KanaDetailPanel entry={selectedEntry} onSelectChar={handleJumpToChar} />
          </aside>
        </div>
      )}

      {/* Mobile Detail Modal (< lg) */}
      <Modal
        isOpen={mobileModalOpen && group !== 'rules' && Boolean(selectedEntry)}
        onClose={() => setMobileModalOpen(false)}
        maxWidth="max-w-lg"
        ariaLabel={selectedEntry ? `Chi tiết chữ ${selectedEntry.char}` : 'Chi tiết chữ cái'}
      >
        <div className="max-h-[85vh] overflow-y-auto">
          <KanaDetailPanel
            entry={selectedEntry}
            onSelectChar={handleJumpToChar}
            onClose={() => setMobileModalOpen(false)}
          />
        </div>
      </Modal>
    </div>
  );
}
