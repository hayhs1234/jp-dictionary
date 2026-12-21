import { toRomaji } from 'wanakana';

const VIDEO_ID_REGEX = /^[A-Za-z0-9_-]{11}$/;
const YOUTUBE_HOSTS = new Set([
  'youtube.com',
  'www.youtube.com',
  'm.youtube.com',
  'music.youtube.com',
  'youtube-nocookie.com',
  'www.youtube-nocookie.com',
]);

export function extractYouTubeId(rawInput) {
  if (typeof rawInput !== 'string') {
    return null;
  }
  const trimmed = rawInput.trim();
  if (!trimmed) {
    return null;
  }
  if (VIDEO_ID_REGEX.test(trimmed)) {
    return trimmed;
  }
  let url;
  try {
    url = new URL(trimmed.includes('://') ? trimmed : `https://${trimmed}`);
  } catch {
    return null;
  }
  const host = url.hostname.toLowerCase();
  if (host === 'youtu.be' || host === 'www.youtu.be') {
    const candidate = url.pathname.replace(/^\/+/, '').split('/')[0];
    return VIDEO_ID_REGEX.test(candidate) ? candidate : null;
  }
  if (!YOUTUBE_HOSTS.has(host)) {
    return null;
  }
  if (url.pathname === '/watch') {
    const v = url.searchParams.get('v') || '';
    return VIDEO_ID_REGEX.test(v) ? v : null;
  }
  const match = url.pathname.match(/^\/(?:embed|shorts|live|v)\/([A-Za-z0-9_-]{11})/);
  return match ? match[1] : null;
}

export function formatTimestamp(ms) {
  const totalSeconds = Math.max(0, Math.floor((Number(ms) || 0) / 1000));
  const hours = Math.floor(totalSeconds / 3600);
  const minutes = Math.floor((totalSeconds % 3600) / 60);
  const seconds = totalSeconds % 60;
  const pad = (value) => String(value).padStart(2, '0');
  return hours > 0
    ? `${hours}:${pad(minutes)}:${pad(seconds)}`
    : `${pad(minutes)}:${pad(seconds)}`;
}

export function formatDurationSeconds(seconds) {
  return formatTimestamp((Number(seconds) || 0) * 1000);
}

export function findActiveSegmentIndex(segments, currentTimeMs) {
  if (!Array.isArray(segments) || segments.length === 0) {
    return -1;
  }
  const now = Number(currentTimeMs) || 0;
  let low = 0;
  let high = segments.length - 1;
  let candidate = -1;

  while (low <= high) {
    const mid = Math.floor((low + high) / 2);
    const seg = segments[mid];
    if (seg.startMs <= now) {
      candidate = mid;
      low = mid + 1;
    } else {
      high = mid - 1;
    }
  }

  if (candidate >= 0 && now <= segments[candidate].endMs + 250) {
    return candidate;
  }
  return candidate;
}

export function tokensToRomaji(tokens) {
  if (!Array.isArray(tokens) || tokens.length === 0) {
    return '';
  }
  const parts = tokens
    .filter((token) => token && token.partOfSpeech !== 'PUNCTUATION')
    .map((token) => {
      const reading = (token.reading || token.surface || '').trim();
      return reading ? toRomaji(reading) : '';
    })
    .filter(Boolean);
  return parts.join(' ');
}

export function getTranscriptSourceLabel(source) {
  switch (source) {
    case 'YOUTUBE_MANUAL':
      return 'Phụ đề YouTube';
    case 'YOUTUBE_AUTO':
      return 'Phụ đề tự động';
    case 'USER_UPLOAD':
      return 'Phụ đề tải lên';
    case 'AI_WHISPER':
      return 'AI nhận diện';
    default:
      return 'Phụ đề';
  }
}

export function getTranslationStatusLabel(status) {
  switch (status) {
    case 'YOUTUBE_SUB':
      return 'Sub Việt YouTube';
    case 'MACHINE_TRANSLATED':
      return 'Dịch tự động';
    default:
      return 'Chưa dịch';
  }
}

