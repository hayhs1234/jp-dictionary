import { useCallback, useEffect, useRef, useState } from 'react';

export default function useBrowserRecorder() {
  const mediaRecorderRef = useRef(null);
  const streamRef = useRef(null);
  const chunksRef = useRef([]);
  const [status, setStatus] = useState('idle'); // idle | recording | ready | error
  const [audioUrl, setAudioUrl] = useState('');
  const [errorMessage, setErrorMessage] = useState('');

  const revokeCurrentUrl = useCallback((url) => {
    if (url) {
      URL.revokeObjectURL(url);
    }
  }, []);

  const stopStream = useCallback(() => {
    if (streamRef.current) {
      streamRef.current.getTracks().forEach((track) => track.stop());
      streamRef.current = null;
    }
  }, []);

  useEffect(() => {
    return () => {
      if (mediaRecorderRef.current && mediaRecorderRef.current.state !== 'inactive') {
        mediaRecorderRef.current.stop();
      }
      stopStream();
      setAudioUrl((prev) => {
        revokeCurrentUrl(prev);
        return '';
      });
    };
  }, [revokeCurrentUrl, stopStream]);

  const startRecording = useCallback(async () => {
    setErrorMessage('');
    if (!navigator?.mediaDevices?.getUserMedia || typeof MediaRecorder === 'undefined') {
      setStatus('error');
      setErrorMessage('Trình duyệt của bạn chưa hỗ trợ ghi âm micro.');
      return;
    }

    try {
      const stream = await navigator.mediaDevices.getUserMedia({ audio: true });
      streamRef.current = stream;
      chunksRef.current = [];
      const recorder = new MediaRecorder(stream);
      mediaRecorderRef.current = recorder;

      recorder.ondataavailable = (event) => {
        if (event.data && event.data.size > 0) {
          chunksRef.current.push(event.data);
        }
      };

      recorder.onstop = () => {
        const blob = new Blob(chunksRef.current, { type: recorder.mimeType || 'audio/webm' });
        const nextUrl = URL.createObjectURL(blob);
        setAudioUrl((prev) => {
          revokeCurrentUrl(prev);
          return nextUrl;
        });
        setStatus('ready');
        stopStream();
      };

      recorder.start();
      setStatus('recording');
    } catch {
      stopStream();
      setStatus('error');
      setErrorMessage('Không thể truy cập micro. Vui lòng cấp quyền micro để tự ghi âm so sánh.');
    }
  }, [revokeCurrentUrl, stopStream]);

  const stopRecording = useCallback(() => {
    if (mediaRecorderRef.current && mediaRecorderRef.current.state === 'recording') {
      mediaRecorderRef.current.stop();
    }
  }, []);

  const clearRecording = useCallback(() => {
    setAudioUrl((prev) => {
      revokeCurrentUrl(prev);
      return '';
    });
    setErrorMessage('');
    setStatus('idle');
  }, [revokeCurrentUrl]);

  return {
    status,
    audioUrl,
    errorMessage,
    startRecording,
    stopRecording,
    clearRecording,
  };
}

