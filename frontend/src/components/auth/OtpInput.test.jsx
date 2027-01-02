import { useState } from 'react';
import { afterEach, describe, expect, it } from 'vitest';
import { cleanup, fireEvent, render, screen } from '@testing-library/react';
import OtpInput, { OTP_LENGTH } from './OtpInput.jsx';

afterEach(cleanup);

function OtpHarness({ initialDigits = Array(OTP_LENGTH).fill('') }) {
  const [digits, setDigits] = useState(initialDigits);
  return <OtpInput digits={digits} onChange={setDigits} />;
}

function getOtpInputs() {
  return Array.from({ length: OTP_LENGTH }, (_, idx) =>
    screen.getByLabelText(`Chữ số OTP thứ ${idx + 1}`)
  );
}

describe('OtpInput', () => {
  it('fills all 6 boxes sequentially and moves focus forward', () => {
    render(<OtpHarness />);
    const inputs = getOtpInputs();

    '123456'.split('').forEach((digit, idx) => {
      fireEvent.change(inputs[idx], { target: { value: digit } });
    });

    expect(inputs.map((el) => el.value)).toEqual(['1', '2', '3', '4', '5', '6']);
    expect(document.activeElement).toBe(inputs[5]);
  });

  it('blocks additional digit input once all 6 digits are entered without losing earlier digits', () => {
    render(<OtpHarness initialDigits={['1', '2', '3', '4', '5', '6']} />);
    const inputs = getOtpInputs();

    const keyDownAllowed = fireEvent.keyDown(inputs[5], { key: '7' });
    expect(keyDownAllowed).toBe(false);

    // Also guard against synthetic/IME/mobile onChange firing with appended digits (e.g. "67")
    fireEvent.change(inputs[5], { target: { value: '67' } });
    fireEvent.change(inputs[2], { target: { value: '39' } });
    fireEvent.change(inputs[0], { target: { value: '8' } });

    expect(inputs.map((el) => el.value)).toEqual(['1', '2', '3', '4', '5', '6']);
  });

  it('allows deleting a digit with Backspace and entering a new digit afterward', () => {
    render(<OtpHarness initialDigits={['1', '2', '3', '4', '5', '6']} />);
    const inputs = getOtpInputs();

    const backspaceAllowed = fireEvent.keyDown(inputs[5], { key: 'Backspace' });
    expect(backspaceAllowed).toBe(true);

    fireEvent.change(inputs[5], { target: { value: '' } });
    expect(inputs.map((el) => el.value)).toEqual(['1', '2', '3', '4', '5', '']);

    const newDigitAllowed = fireEvent.keyDown(inputs[5], { key: '9' });
    expect(newDigitAllowed).toBe(true);

    fireEvent.change(inputs[5], { target: { value: '9' } });
    expect(inputs.map((el) => el.value)).toEqual(['1', '2', '3', '4', '5', '9']);
  });

  it('does not wipe other boxes when editing a filled box before all 6 digits are complete', () => {
    render(<OtpHarness initialDigits={['1', '2', '3', '', '', '']} />);
    const inputs = getOtpInputs();

    fireEvent.change(inputs[0], { target: { value: '19' } });
    expect(inputs.map((el) => el.value)).toEqual(['9', '2', '3', '', '', '']);
  });

  it('supports autofill and paste when incomplete, and ignores paste when already complete', () => {
    render(<OtpHarness />);
    const inputs = getOtpInputs();

    // First input allows length 6 while empty for OS one-time-code autofill
    expect(inputs[0].maxLength).toBe(6);
    expect(inputs[5].maxLength).toBe(1);

    fireEvent.change(inputs[0], { target: { value: '654321' } });
    expect(inputs.map((el) => el.value)).toEqual(['6', '5', '4', '3', '2', '1']);
    expect(inputs[0].maxLength).toBe(1);

    // Pasting again while already complete should not overwrite the existing 6 digits
    fireEvent.paste(inputs[0], {
      clipboardData: {
        getData: () => '999999',
      },
    });
    expect(inputs.map((el) => el.value)).toEqual(['6', '5', '4', '3', '2', '1']);
  });

  it('ignores non-digit characters without erasing existing digits', () => {
    render(<OtpHarness initialDigits={['1', '2', '', '', '', '']} />);
    const inputs = getOtpInputs();

    const letterAllowed = fireEvent.keyDown(inputs[1], { key: 'a' });
    expect(letterAllowed).toBe(false);

    fireEvent.change(inputs[1], { target: { value: 'a' } });
    expect(inputs.map((el) => el.value)).toEqual(['1', '2', '', '', '', '']);
  });
});

