import { useRef } from 'react';

export const OTP_LENGTH = 6;

export default function OtpInput({ digits, onChange, length = OTP_LENGTH, inputRefs }) {
  const internalRefs = useRef([]);
  const refs = inputRefs || internalRefs;
  const isComplete = digits.length === length && digits.every((d) => /^\d$/.test(d));

  const handleDigitChange = (index, rawValue) => {
    if (rawValue === '') {
      const next = [...digits];
      next[index] = '';
      onChange(next);
      return;
    }

    const cleanDigits = rawValue.replace(/\D/g, '');
    if (!cleanDigits) {
      return;
    }

    // Once all 6 digits are entered, ignore further digit input until the user deletes one.
    if (isComplete) {
      return;
    }

    const next = [...digits];
    if (!digits[index] && cleanDigits.length > 1) {
      for (let i = 0; i < length; i += 1) {
        next[i] = cleanDigits[i] || '';
      }
      onChange(next);
      const focusIdx = Math.min(cleanDigits.length - 1, length - 1);
      refs.current[focusIdx]?.focus();
      return;
    }

    next[index] = cleanDigits.slice(-1);
    onChange(next);

    if (index < length - 1) {
      refs.current[index + 1]?.focus();
    }
  };

  const handleKeyDown = (index, e) => {
    if (e.key === 'Backspace' && !digits[index] && index > 0) {
      refs.current[index - 1]?.focus();
      return;
    }

    if (e.ctrlKey || e.metaKey || e.altKey) {
      return;
    }

    if (e.key.length === 1 && (isComplete || !/^\d$/.test(e.key))) {
      e.preventDefault();
    }
  };

  const handlePaste = (e) => {
    const pasted = e.clipboardData?.getData('text')?.replace(/\D/g, '') || '';
    if (!pasted) return;
    e.preventDefault();
    if (isComplete) return;

    const nextDigits = Array.from({ length }, (_, idx) => pasted[idx] || '');
    onChange(nextDigits);
    const focusIdx = Math.min(pasted.length, length) - 1;
    if (focusIdx >= 0) {
      refs.current[focusIdx]?.focus();
    }
  };

  return (
    <div className="grid grid-cols-6 gap-2 sm:gap-3" onPaste={handlePaste}>
      {digits.map((digit, index) => (
        <input
          key={index}
          ref={(el) => {
            refs.current[index] = el;
          }}
          type="text"
          inputMode="numeric"
          autoComplete={index === 0 ? 'one-time-code' : 'off'}
          maxLength={index === 0 && !digit ? length : 1}
          aria-label={`Chữ số OTP thứ ${index + 1}`}
          value={digit}
          onChange={(e) => handleDigitChange(index, e.target.value)}
          onKeyDown={(e) => handleKeyDown(index, e)}
          className="w-full h-12 sm:h-14 text-center text-headline-md font-bold bg-surface-container-lowest border border-outline-variant focus:border-primary focus:ring-2 focus:ring-primary/20 rounded-xl text-on-surface transition-all"
        />
      ))}
    </div>
  );
}

