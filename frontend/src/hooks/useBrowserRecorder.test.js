import { afterEach, beforeEach, describe, expect, it, vi } from 'vitest';
import { act, renderHook } from '@testing-library/react';
import useBrowserRecorder from './useBrowserRecorder.js';

describe('useBrowserRecorder', () => {
  const originalMediaDevices = navigator.mediaDevices;
  const originalMediaRecorder = globalThis.MediaRecorder;
  const originalCreateObjectURL = URL.createObjectURL;
  const originalRevokeObjectURL = URL.revokeObjectURL;

  beforeEach(() => {
    URL.createObjectURL = vi.fn(() => 'blob:mock-audio-1');
    URL.revokeObjectURL = vi.fn();
  });

  afterEach(() => {
    Object.defineProperty(navigator, 'mediaDevices', {
      configurable: true,
      value: originalMediaDevices,
    });
    globalThis.MediaRecorder = originalMediaRecorder;
    URL.createObjectURL = originalCreateObjectURL;
    URL.revokeObjectURL = originalRevokeObjectURL;
  });

  it('sets error state when browser lacks getUserMedia or MediaRecorder', async () => {
    Object.defineProperty(navigator, 'mediaDevices', { configurable: true, value: undefined });
    globalThis.MediaRecorder = undefined;

    const { result } = renderHook(() => useBrowserRecorder());
    await act(async () => {
      await result.current.startRecording();
    });

    expect(result.current.status).toBe('error');
    expect(result.current.errorMessage).toContain('chưa hỗ trợ ghi âm micro');
  });

  it('records audio chunks, creates object URL on stop, stops tracks, and clears recording', async () => {
    const trackStop = vi.fn();
    const mockStream = { getTracks: () => [{ stop: trackStop }] };
    Object.defineProperty(navigator, 'mediaDevices', {
      configurable: true,
      value: { getUserMedia: vi.fn().mockResolvedValue(mockStream) },
    });

    let recorderInstance = null;
    class FakeMediaRecorder {
      constructor(stream) {
        this.stream = stream;
        this.state = 'inactive';
        this.mimeType = 'audio/webm';
        this.ondataavailable = null;
        this.onstop = null;
        recorderInstance = this;
      }

      start() {
        this.state = 'recording';
      }

      stop() {
        this.state = 'inactive';
        this.onstop?.();
      }
    }
    globalThis.MediaRecorder = FakeMediaRecorder;

    const { result } = renderHook(() => useBrowserRecorder());
    expect(result.current.status).toBe('idle');

    await act(async () => {
      await result.current.startRecording();
    });
    expect(result.current.status).toBe('recording');
    expect(recorderInstance).not.toBeNull();

    act(() => {
      recorderInstance.ondataavailable({ data: new Blob([], { type: 'audio/webm' }) });
      recorderInstance.ondataavailable({ data: new Blob(['hello'], { type: 'audio/webm' }) });
      result.current.stopRecording();
    });

    expect(result.current.status).toBe('ready');
    expect(result.current.audioUrl).toBe('blob:mock-audio-1');
    expect(URL.createObjectURL).toHaveBeenCalledTimes(1);
    expect(trackStop).toHaveBeenCalledTimes(1);

    act(() => {
      result.current.clearRecording();
    });

    expect(result.current.status).toBe('idle');
    expect(result.current.audioUrl).toBe('');
    expect(URL.revokeObjectURL).toHaveBeenCalledWith('blob:mock-audio-1');
  });

  it('handles microphone permission denial cleanly', async () => {
    Object.defineProperty(navigator, 'mediaDevices', {
      configurable: true,
      value: { getUserMedia: vi.fn().mockRejectedValue(new Error('Permission denied')) },
    });
    globalThis.MediaRecorder = class {};

    const { result } = renderHook(() => useBrowserRecorder());
    await act(async () => {
      await result.current.startRecording();
    });

    expect(result.current.status).toBe('error');
    expect(result.current.errorMessage).toContain('Không thể truy cập micro');
  });

  it('stops active recorder, stops media tracks, and revokes URL on unmount', async () => {
    const trackStop = vi.fn();
    const recorderStop = vi.fn();
    Object.defineProperty(navigator, 'mediaDevices', {
      configurable: true,
      value: { getUserMedia: vi.fn().mockResolvedValue({ getTracks: () => [{ stop: trackStop }] }) },
    });

    class FakeMediaRecorder {
      constructor() {
        this.state = 'inactive';
        this.mimeType = 'audio/webm';
      }

      start() {
        this.state = 'recording';
      }

      stop() {
        this.state = 'inactive';
        recorderStop();
      }
    }
    globalThis.MediaRecorder = FakeMediaRecorder;

    const { result, unmount } = renderHook(() => useBrowserRecorder());
    await act(async () => {
      await result.current.startRecording();
    });

    unmount();

    expect(recorderStop).toHaveBeenCalledTimes(1);
    expect(trackStop).toHaveBeenCalledTimes(1);
  });
});

