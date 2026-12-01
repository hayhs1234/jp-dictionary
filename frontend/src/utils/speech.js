/**
 * Speak Japanese text using the browser Web Speech API when available.
 * Cancels any in-progress utterance before speaking.
 */
export function speakJapanese(text, { rate = 0.85, lang = 'ja-JP' } = {}) {
  const cleanText = typeof text === 'string' ? text.trim() : '';
  if (!cleanText) {
    return false;
  }
  if (typeof window === 'undefined' || !('speechSynthesis' in window)) {
    return false;
  }
  if (typeof SpeechSynthesisUtterance === 'undefined') {
    return false;
  }

  window.speechSynthesis.cancel();
  const utterance = new SpeechSynthesisUtterance(cleanText);
  utterance.lang = lang;
  utterance.rate = rate;
  window.speechSynthesis.speak(utterance);
  return true;
}

export default speakJapanese;

