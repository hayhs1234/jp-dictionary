import { useState, useEffect, useRef } from 'react';
import { Link } from 'react-router-dom';
import * as wanakana from 'wanakana';
import Icon from '../common/Icon.jsx';
import DictionaryModeTabs from './DictionaryModeTabs.jsx';
import VirtualKeyboard from './VirtualKeyboard.jsx';
import dictionaryService, { formatDictionaryError } from '../../services/dictionaryService.js';
import {
  looksLikeSentenceQuery,
  buildTranslateBridgePath,
} from '../../utils/dictionaryQueryHelpers.js';
import {
  getNextSuggestionIndex,
  shouldConvertKanaInput,
} from '../../utils/searchBarHelpers.js';

export default function SearchBar({
  searchTerm = '',
  onSearchChange,
  onSearchSubmit,
  selectedJlpt = 'all',
  onJlptChange,
  selectedType = 'all',
  onTypeChange,
  isLoading = false,
}) {
  const [imeMode, setImeMode] = useState('romaji'); // 'romaji' | 'kana' | 'kanji'
  const [localInput, setLocalInput] = useState(searchTerm);
  const [suggestions, setSuggestions] = useState([]);
  const [suggestionError, setSuggestionError] = useState('');
  const [showDropdown, setShowDropdown] = useState(false);
  const [activeIndex, setActiveIndex] = useState(-1);
  const [showVirtualKeyboard, setShowVirtualKeyboard] = useState(false);
  const dropdownRef = useRef(null);
  const inputRef = useRef(null);
  const optionRefs = useRef([]);
  const suggestSeqRef = useRef(0);
  const isInputFocusedRef = useRef(false);
  const isComposingRef = useRef(false);
  const suppressNextSuggestRef = useRef(false);
  const localInputRef = useRef(searchTerm);

  useEffect(() => {
    if (searchTerm !== localInputRef.current) {
      suppressNextSuggestRef.current = true;
      localInputRef.current = searchTerm;
      setLocalInput(searchTerm);
    }
  }, [searchTerm]);

  // Debounced autocomplete suggestions fetch
  useEffect(() => {
    if (suppressNextSuggestRef.current) {
      suppressNextSuggestRef.current = false;
      return undefined;
    }
    const trimmed = localInput.trim();
    const seq = ++suggestSeqRef.current;
    if (!trimmed || trimmed.length < 1) {
      setSuggestions([]);
      setSuggestionError('');
      setActiveIndex(-1);
      setShowDropdown(false);
      return undefined;
    }

    const timer = setTimeout(async () => {
      try {
        const items = await dictionaryService.getSuggestions(trimmed, { throwOnError: true });
        if (seq !== suggestSeqRef.current) return;
        setSuggestionError('');
        setSuggestions(items);
        setActiveIndex(-1);
        setShowDropdown(items.length > 0 && isInputFocusedRef.current);
      } catch (err) {
        if (seq !== suggestSeqRef.current) return;
        setSuggestions([]);
        setActiveIndex(-1);
        setSuggestionError(formatDictionaryError(err, 'Không thể tải gợi ý lúc này.'));
        setShowDropdown(isInputFocusedRef.current);
      }
    }, 250);

    return () => clearTimeout(timer);
  }, [localInput]);

  useEffect(() => {
    if (activeIndex >= 0 && optionRefs.current[activeIndex]) {
      optionRefs.current[activeIndex].scrollIntoView({ block: 'nearest' });
    }
  }, [activeIndex]);

  // Close dropdown when clicking outside
  useEffect(() => {
    function handleClickOutside(event) {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target)) {
        isInputFocusedRef.current = false;
        setActiveIndex(-1);
        setShowDropdown(false);
      }
    }
    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, []);

  const jlptLevels = [
    { id: 'all', label: 'Tất cả' },
    { id: 'N5', label: 'N5' },
    { id: 'N4', label: 'N4' },
    { id: 'N3', label: 'N3' },
    { id: 'N2', label: 'N2' },
    { id: 'N1', label: 'N1' },
  ];

  const wordTypes = [
    { id: 'all', label: 'Tất cả' },
    { id: 'noun', label: 'Danh từ' },
    { id: 'verb', label: 'Động từ' },
    { id: 'adj', label: 'Tính từ' },
    { id: 'adverb', label: 'Phó từ' },
    { id: 'idiom', label: 'Quán dụng ngữ' },
    { id: 'other', label: 'Khác' },
  ];

  const applyInputUpdate = (rawVal, { forceConvertKana = false } = {}) => {
    let nextVal = rawVal;
    if (
      imeMode === 'kana' &&
      (!isComposingRef.current || forceConvertKana) &&
      shouldConvertKanaInput(rawVal)
    ) {
      nextVal = wanakana.toHiragana(rawVal, { IMEMode: true });
    }
    localInputRef.current = nextVal;
    setLocalInput(nextVal);
    if (onSearchChange) {
      onSearchChange(nextVal);
    }
  };

  const handleInputChange = (e) => {
    applyInputUpdate(e.target.value);
  };

  const handleCompositionStart = () => {
    isComposingRef.current = true;
  };

  const handleCompositionEnd = (e) => {
    isComposingRef.current = false;
    applyInputUpdate(e.target.value, { forceConvertKana: true });
  };

  const handleImeModeChange = (newMode) => {
    setImeMode(newMode);
    if (
      newMode === 'kana' &&
      localInput &&
      shouldConvertKanaInput(localInput) &&
      wanakana.isRomaji(localInput)
    ) {
      const converted = wanakana.toHiragana(localInput);
      localInputRef.current = converted;
      setLocalInput(converted);
      if (onSearchChange) onSearchChange(converted);
    }
    if (inputRef.current) {
      inputRef.current.focus();
    }
  };

  const handleClear = () => {
    suggestSeqRef.current++;
    suppressNextSuggestRef.current = true;
    localInputRef.current = '';
    setLocalInput('');
    setSuggestions([]);
    setSuggestionError('');
    setActiveIndex(-1);
    setShowDropdown(false);
    if (onSearchChange) {
      onSearchChange('');
    }
    if (inputRef.current) {
      inputRef.current.focus();
    }
  };

  const handleSubmit = (e) => {
    if (e) e.preventDefault();
    suggestSeqRef.current++;
    suppressNextSuggestRef.current = true;
    setSuggestionError('');
    setActiveIndex(-1);
    setShowDropdown(false);
    if (onSearchSubmit) {
      onSearchSubmit(localInput, { jlpt: selectedJlpt, type: selectedType });
    }
  };

  const handleSelectSuggestion = (item) => {
    suggestSeqRef.current++;
    suppressNextSuggestRef.current = true;
    localInputRef.current = item.term;
    setLocalInput(item.term);
    setSuggestionError('');
    setActiveIndex(-1);
    setShowDropdown(false);
    if (onSearchChange) {
      onSearchChange(item.term);
    }
    if (onSearchSubmit) {
      onSearchSubmit(item.term, { jlpt: selectedJlpt, type: selectedType });
    }
  };

  const handleInputKeyDown = (e) => {
    if (e.key === 'ArrowDown' || e.key === 'ArrowUp') {
      if (suggestions.length === 0) return;
      e.preventDefault();
      if (!showDropdown) {
        setShowDropdown(true);
      }
      setActiveIndex((prev) => getNextSuggestionIndex(prev, e.key, suggestions.length));
      return;
    }

    if (e.key === 'Enter' && showDropdown && activeIndex >= 0 && suggestions[activeIndex]) {
      e.preventDefault();
      handleSelectSuggestion(suggestions[activeIndex]);
      return;
    }

    if (e.key === 'Escape' && showDropdown) {
      e.preventDefault();
      setActiveIndex(-1);
      setShowDropdown(false);
    }
  };

  const handleVirtualCharClick = (char) => {
    isInputFocusedRef.current = true;
    const nextVal = (localInput || '') + char;
    localInputRef.current = nextVal;
    setLocalInput(nextVal);
    if (onSearchChange) onSearchChange(nextVal);
    if (inputRef.current) inputRef.current.focus();
  };

  const handleVirtualBackspace = () => {
    isInputFocusedRef.current = true;
    if (localInput && localInput.length > 0) {
      const nextVal = localInput.slice(0, -1);
      localInputRef.current = nextVal;
      setLocalInput(nextVal);
      if (onSearchChange) onSearchChange(nextVal);
    }
    if (inputRef.current) inputRef.current.focus();
  };

  const handleVirtualClear = () => {
    suggestSeqRef.current++;
    suppressNextSuggestRef.current = true;
    localInputRef.current = '';
    setLocalInput('');
    setSuggestions([]);
    setSuggestionError('');
    setActiveIndex(-1);
    setShowDropdown(false);
    if (onSearchChange) onSearchChange('');
    if (inputRef.current) inputRef.current.focus();
  };

  const isVietnameseInKanaMode =
    imeMode === 'kana' && Boolean(localInput.trim()) && !shouldConvertKanaInput(localInput);

  return (
    <section className="w-full bg-surface-container-lowest rounded-xl border border-surface-container-high p-space-lg shadow-sm">
      <div className="flex flex-col space-y-space-md">
        {/* Search Mode Tabs & Keyboard Triggers */}
        <div className="flex flex-wrap items-center justify-between gap-space-sm">
          <DictionaryModeTabs activeTab="vocab" />

          <div className="flex items-center space-x-space-sm text-label-sm font-label-sm text-on-surface-variant">
            <span className="hidden sm:inline">Bộ gõ hỗ trợ:</span>
            <div className="inline-flex rounded-lg border border-surface-container-high overflow-hidden bg-surface-container-low">
              <button
                type="button"
                onClick={() => handleImeModeChange('romaji')}
                className={`px-2 py-1 transition-colors ${
                  imeMode === 'romaji'
                    ? 'bg-secondary text-on-secondary font-bold'
                    : 'text-on-surface hover:bg-surface-container'
                }`}
                title="Gõ ký tự Latin (Romaji)"
              >
                Romaji
              </button>
              <button
                type="button"
                onClick={() => handleImeModeChange('kana')}
                className={`px-2 py-1 transition-colors ${
                  imeMode === 'kana'
                    ? 'bg-secondary text-on-secondary font-bold'
                    : 'text-on-surface hover:bg-surface-container'
                }`}
                title="Tự động chuyển Romaji sang Hiragana (vd: taberu -> たべる)"
              >
                かな
              </button>
              <button
                type="button"
                onClick={() => handleImeModeChange('kanji')}
                className={`px-2 py-1 transition-colors ${
                  imeMode === 'kanji'
                    ? 'bg-secondary text-on-secondary font-bold'
                    : 'text-on-surface hover:bg-surface-container'
                }`}
                title="Dùng bộ gõ hệ điều hành để nhập Kanji"
              >
                漢字
              </button>
            </div>
            <button
              type="button"
              onClick={() => setShowVirtualKeyboard((prev) => !prev)}
              className={`flex items-center space-x-1 px-2.5 py-1 rounded border transition-colors ${
                showVirtualKeyboard
                  ? 'border-primary bg-primary-fixed/30 text-primary font-bold shadow-xs'
                  : 'border-surface-container-high hover:border-outline text-on-surface bg-surface-container-lowest'
              }`}
              title="Bật/Tắt bàn phím ảo tiếng Nhật"
            >
              <Icon name="keyboard" className="text-base" />
              <span className="hidden md:inline">Bàn phím Ảo</span>
            </button>
          </div>
        </div>

        {/* Vietnamese detected in Kana mode banner (placed above form so dropdown never covers it) */}
        {isVietnameseInKanaMode && (
          <div className="flex flex-wrap items-center justify-between gap-2 px-3 py-1.5 rounded-lg bg-surface-container-low border border-outline-variant text-label-sm">
            <span className="text-on-surface-variant flex items-center gap-1.5">
              <Icon name="keyboard" className="text-base text-primary shrink-0" />
              <span>Đang nhận diện tiếng Việt — tạm giữ nguyên chữ để tra nghĩa.</span>
            </span>
            <button
              type="button"
              onClick={() => handleImeModeChange('romaji')}
              className="font-semibold text-primary hover:underline shrink-0 cursor-pointer"
            >
              Chuyển sang Romaji / Tiếng Việt
            </button>
          </div>
        )}

        {/* Main Input Bar with Autocomplete Dropdown */}
        <form onSubmit={handleSubmit} className="relative flex items-center" ref={dropdownRef}>
          <div className="absolute left-4 flex items-center pointer-events-none text-primary">
            <Icon name="search" className="text-2xl" />
          </div>
          <input
            ref={inputRef}
            id="dictionary-search-input"
            name="q"
            type="text"
            role="combobox"
            aria-expanded={showDropdown && (suggestions.length > 0 || Boolean(suggestionError))}
            aria-controls="dictionary-suggest-listbox"
            aria-activedescendant={
              activeIndex >= 0 && suggestions[activeIndex]
                ? `dictionary-suggest-option-${activeIndex}`
                : undefined
            }
            aria-autocomplete="list"
            value={localInput}
            onChange={handleInputChange}
            onCompositionStart={handleCompositionStart}
            onCompositionEnd={handleCompositionEnd}
            onKeyDown={handleInputKeyDown}
            onFocus={() => {
              isInputFocusedRef.current = true;
              if (suggestions.length > 0 || suggestionError) {
                setShowDropdown(true);
              }
            }}
            onBlur={(e) => {
              if (dropdownRef.current && !dropdownRef.current.contains(e.relatedTarget)) {
                isInputFocusedRef.current = false;
                setActiveIndex(-1);
                setShowDropdown(false);
              }
            }}
            placeholder={
              imeMode === 'kana'
                ? 'Đang bật bộ gõ かな (gõ "taberu" sẽ thành "たべる")...'
                : 'Nhập từ vựng tiếng Nhật (Kanji, Kana, Romaji) hoặc nghĩa tiếng Việt...'
            }
            className={`w-full pl-12 ${
              localInput ? 'pr-36' : 'pr-28'
            } py-3.5 bg-surface-container-lowest border border-outline-variant focus:border-primary-container focus:ring-2 focus:ring-primary-container/20 rounded-xl text-headline-sm font-headline-sm text-on-surface placeholder:text-on-surface-variant/50 placeholder:text-body-md transition-all shadow-sm`}
          />
          <div className="absolute right-3 flex items-center space-x-1">
            {localInput && (
              <button
                type="button"
                onClick={handleClear}
                className="p-2 text-on-surface-variant hover:text-error hover:bg-surface-container rounded-full transition-colors"
                title="Xóa nội dung"
              >
                <Icon name="cancel" className="text-xl" />
              </button>
            )}
            <button
              type="submit"
              disabled={isLoading}
              className="bg-primary text-on-primary px-space-md py-2 rounded-lg font-label-md text-label-md hover:bg-primary-container transition-all flex items-center space-x-1 shadow-sm disabled:opacity-50"
            >
              {isLoading ? (
                <span>Đang tìm...</span>
              ) : (
                <>
                  <Icon name="search" className="text-base" />
                  <span>Tìm kiếm</span>
                </>
              )}
            </button>
          </div>

          {/* Autocomplete Suggestions Floating Dropdown */}
          {showDropdown && (suggestions.length > 0 || suggestionError) && (
            <div className="absolute top-full left-0 right-0 mt-1.5 bg-surface-container-lowest border border-surface-container-high rounded-xl shadow-xl z-30 overflow-hidden divide-y divide-surface-container-high/60">
              {suggestionError ? (
                <div className="px-4 py-3 text-body-sm text-error flex items-center gap-2 bg-error-container/20">
                  <Icon name="cloud_off" className="text-base shrink-0" />
                  <span>{suggestionError}</span>
                </div>
              ) : (
                <>
                  <div className="px-4 py-2 text-xs font-semibold text-outline bg-surface-container-low flex items-center justify-between">
                    <span>Gợi ý từ vựng phù hợp</span>
                    <span className="text-[11px] font-normal text-on-surface-variant">
                      ↑/↓ để chọn • Enter hoặc bấm chọn từ
                    </span>
                  </div>
                  <div
                    id="dictionary-suggest-listbox"
                    role="listbox"
                    className="max-h-72 overflow-y-auto"
                  >
                    {suggestions.map((item, idx) => {
                      const isActive = idx === activeIndex;
                      return (
                        <button
                          key={`${item.id}-${item.term}`}
                          id={`dictionary-suggest-option-${idx}`}
                          ref={(el) => {
                            optionRefs.current[idx] = el;
                          }}
                          role="option"
                          aria-selected={isActive}
                          type="button"
                          onMouseDown={(e) => e.preventDefault()}
                          onMouseEnter={() => setActiveIndex(idx)}
                          onClick={() => handleSelectSuggestion(item)}
                          className={`w-full text-left px-4 py-3 flex items-center justify-between gap-space-md transition-colors cursor-pointer ${
                            isActive
                              ? 'bg-primary-fixed/40 text-on-surface'
                              : 'hover:bg-surface-container'
                          }`}
                        >
                        <div className="flex items-center space-x-3">
                          <span className="font-kanji-headline text-lg font-bold text-primary">
                            {item.term}
                          </span>
                          {item.reading && item.reading !== item.term && (
                            <span className="text-body-sm font-medium text-on-surface-variant">
                              【{item.reading}】
                            </span>
                          )}
                          {item.romaji && (
                            <span className="text-label-sm text-outline italic">({item.romaji})</span>
                          )}
                        </div>
                        <div className="flex items-center space-x-2 shrink-0">
                          <span className="text-body-sm text-on-surface line-clamp-1 max-w-[220px]">
                            {item.meaning}
                          </span>
                          {item.jlpt && (
                            <span className="px-2 py-0.5 rounded text-xs font-bold bg-surface-container-highest text-primary">
                              {item.jlpt}
                            </span>
                          )}
                        </div>
                        </button>
                      );
                    })}
                  </div>
                </>
              )}
            </div>
          )}
        </form>

        {looksLikeSentenceQuery(localInput) && (
          <div className="flex flex-wrap items-center justify-between gap-2 px-3 py-2 rounded-lg bg-secondary-fixed/40 border border-secondary/30 text-body-sm">
            <span className="text-on-surface-variant flex items-center gap-1.5">
              <Icon name="g_translate" className="text-base text-secondary shrink-0" />
              <span>Có vẻ bạn đang nhập cả câu? Công cụ tra từ chỉ tìm từ đơn.</span>
            </span>
            <Link
              to={buildTranslateBridgePath(localInput)}
              className="inline-flex items-center gap-1 font-semibold text-primary hover:underline shrink-0"
            >
              <span>Dịch câu &amp; tách từng từ</span>
              <Icon name="arrow_forward" className="text-sm" />
            </Link>
          </div>
        )}

        {/* Collapsible Virtual Keyboard */}
        <VirtualKeyboard
          isOpen={showVirtualKeyboard}
          onClose={() => setShowVirtualKeyboard(false)}
          onCharClick={handleVirtualCharClick}
          onBackspace={handleVirtualBackspace}
          onClear={handleVirtualClear}
        />

        {/* Quick Filters Bar (JLPT + Word Types) */}
        <div className="flex flex-wrap items-center justify-between gap-space-sm pt-1 text-label-sm font-label-sm border-t border-surface-container-high">
          {/* JLPT Filter */}
          <div className="flex items-center space-x-1">
            <span className="text-on-surface-variant mr-1">Cấp độ JLPT:</span>
            {jlptLevels.map((lvl) => (
              <button
                key={lvl.id}
                type="button"
                onClick={() => onJlptChange && onJlptChange(lvl.id)}
                className={`px-2 py-0.5 rounded transition-colors ${
                  selectedJlpt === lvl.id
                    ? 'bg-primary-fixed text-on-primary-fixed font-bold border border-outline-variant shadow-xs'
                    : 'text-on-surface-variant hover:bg-surface-container-low'
                }`}
              >
                {lvl.label}
              </button>
            ))}
          </div>

          {/* Lexical Type Filters */}
          <div className="flex flex-wrap items-center gap-1">
            <span className="text-on-surface-variant mr-1">Loại từ:</span>
            {wordTypes.map((item) => (
              <button
                key={item.id}
                type="button"
                onClick={() => onTypeChange && onTypeChange(item.id)}
                className={`px-2 py-0.5 rounded transition-colors ${
                  selectedType === item.id
                    ? 'bg-secondary-fixed text-on-secondary-fixed-variant font-medium border border-outline-variant shadow-xs'
                    : 'text-on-surface-variant hover:bg-surface-container-low'
                }`}
              >
                {item.label}
              </button>
            ))}
          </div>
        </div>
      </div>
    </section>
  );
}
