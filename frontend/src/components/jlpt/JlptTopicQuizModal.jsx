import { useCallback, useEffect, useState } from 'react';
import Icon from '../common/Icon.jsx';
import Modal from '../common/Modal.jsx';
import { extractApiError } from '../../services/authService.js';
import jlptService from '../../services/jlptService.js';

export default function JlptTopicQuizModal({ isOpen, topic, onClose, onQuizCompleted }) {
  const [quiz, setQuiz] = useState(null);
  const [loading, setLoading] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [errorMsg, setErrorMsg] = useState('');
  const [answers, setAnswers] = useState({});
  const [result, setResult] = useState(null);

  const loadQuiz = useCallback(async () => {
    if (!topic?.id) {
      return;
    }
    setLoading(true);
    setErrorMsg('');
    setAnswers({});
    setResult(null);
    try {
      const data = await jlptService.getTopicQuiz(topic.id);
      setQuiz(data);
    } catch (err) {
      setErrorMsg(extractApiError(err, 'Không thể tải bài kiểm tra nhanh cho chủ đề này.'));
    } finally {
      setLoading(false);
    }
  }, [topic?.id]);

  useEffect(() => {
    if (isOpen && topic?.id) {
      loadQuiz();
    }
  }, [isOpen, topic?.id, loadQuiz]);

  const questions = quiz?.questions || [];
  const answeredCount = questions.filter((q) => Boolean(answers[q.questionKey])).length;

  const handleSelectOption = (questionKey, optionText) => {
    if (result) {
      return;
    }
    setAnswers((prev) => ({
      ...prev,
      [questionKey]: optionText,
    }));
  };

  const handleSubmit = async () => {
    if (!topic?.id || questions.length === 0 || submitting) {
      return;
    }
    setSubmitting(true);
    setErrorMsg('');
    try {
      const payload = questions.map((q) => ({
        questionKey: q.questionKey,
        selectedAnswer: answers[q.questionKey] || '',
      }));
      const quizResult = await jlptService.submitTopicQuiz(topic.id, payload);
      setResult(quizResult);
      onQuizCompleted?.(topic.id, quizResult);
    } catch (err) {
      setErrorMsg(extractApiError(err, 'Không thể chấm bài kiểm tra.'));
    } finally {
      setSubmitting(false);
    }
  };

  const feedbackByKey = {};
  for (const item of result?.feedback || []) {
    feedbackByKey[item.questionKey] = item;
  }

  return (
    <Modal
      isOpen={isOpen}
      onClose={onClose}
      maxWidth="max-w-3xl"
      ariaLabel="Mini-quiz kiểm tra nhanh chủ đề"
    >
      <div className="flex items-center justify-between px-space-lg py-space-md border-b border-surface-container-high bg-surface-container-low">
        <div>
          <div className="flex items-center gap-2">
            <Icon name="quiz" className="text-primary text-xl" />
            <h2 className="text-title-md font-bold text-on-surface">
              Mini-quiz: {topic?.title}
            </h2>
          </div>
          <p className="text-label-sm text-on-surface-variant mt-0.5">
            Đạt từ {quiz?.passThresholdPercent || 70}% trở lên để hoàn thành huy hiệu Quiz chủ đề
          </p>
        </div>
        <button
          type="button"
          onClick={onClose}
          className="p-1.5 rounded-lg text-on-surface-variant hover:text-on-surface hover:bg-surface-container cursor-pointer"
          aria-label="Đóng"
        >
          <Icon name="close" className="text-xl" />
        </button>
      </div>

      <div className="p-space-lg max-h-[75vh] overflow-y-auto space-y-space-md bg-surface">
        {loading && (
          <div className="space-y-3 animate-pulse">
            <div className="h-24 rounded-xl bg-surface-container-low" />
            <div className="h-24 rounded-xl bg-surface-container-low" />
            <div className="h-24 rounded-xl bg-surface-container-low" />
          </div>
        )}

        {errorMsg && (
          <div className="p-space-md rounded-xl bg-error-container/30 border border-error/30 text-error text-body-sm">
            {errorMsg}
          </div>
        )}

        {result && (
          <div
            className={`p-space-md rounded-xl border flex flex-col sm:flex-row sm:items-center justify-between gap-3 ${
              result.passed
                ? 'bg-secondary-container/40 border-secondary/40'
                : 'bg-primary-fixed/40 border-primary/30'
            }`}
          >
            <div className="space-y-1">
              <div className="flex items-center gap-2 font-bold text-title-sm">
                <Icon
                  name={result.passed ? 'emoji_events' : 'refresh'}
                  className={result.passed ? 'text-secondary text-xl' : 'text-primary text-xl'}
                />
                <span>
                  Kết quả: {result.score}/{result.totalQuestions} câu đúng ({result.scorePercent}%)
                </span>
              </div>
              <p className="text-body-sm text-on-surface-variant">
                {result.passed
                  ? 'Tuyệt vời! Bạn đã nắm vững kiến thức trọng tâm của chủ đề này.'
                  : 'Bạn cần đạt ít nhất 70% để nhận huy hiệu Quiz. Hãy xem giải thích bên dưới và thử lại nhé!'}
              </p>
            </div>
            <button
              type="button"
              onClick={loadQuiz}
              className="shrink-0 inline-flex items-center gap-1.5 px-3.5 py-2 rounded-lg bg-surface-container-lowest border border-outline-variant text-label-md font-semibold text-on-surface hover:border-primary cursor-pointer"
            >
              <Icon name="replay" className="text-base" />
              <span>Làm bộ câu mới</span>
            </button>
          </div>
        )}

        {!loading &&
          questions.map((question, idx) => {
            const fb = feedbackByKey[question.questionKey];
            const selected = answers[question.questionKey] || '';

            return (
              <div
                key={question.questionKey}
                className="p-space-md rounded-xl border border-surface-container-high bg-surface-container-lowest space-y-3"
              >
                <div className="flex items-start justify-between gap-2">
                  <div>
                    <span className="text-label-sm font-bold text-primary">
                      Câu {idx + 1}/{questions.length}
                    </span>
                    <p className="text-body-md font-bold text-on-surface mt-0.5">
                      {question.prompt}
                    </p>
                    {question.promptSubtext && (
                      <p className="text-body-sm text-on-surface-variant mt-0.5">
                        {question.promptSubtext}
                      </p>
                    )}
                  </div>
                  {fb && (
                    <span
                      className={`shrink-0 px-2.5 py-0.5 rounded-full text-label-sm font-bold ${
                        fb.correct
                          ? 'bg-secondary-container text-on-secondary-container'
                          : 'bg-error-container text-error'
                      }`}
                    >
                      {fb.correct ? 'Đúng' : 'Chưa đúng'}
                    </span>
                  )}
                </div>

                <div className="grid grid-cols-1 sm:grid-cols-2 gap-2">
                  {(question.options || []).map((optionText) => {
                    const isPicked = selected === optionText;
                    const isCorrectOption = fb && fb.correctAnswer === optionText;
                    const isWrongPicked = fb && isPicked && !fb.correct;

                    let styleClass =
                      'border-surface-container-high bg-surface-container-low/50 text-on-surface hover:border-primary/60';
                    if (fb) {
                      if (isCorrectOption) {
                        styleClass = 'border-secondary bg-secondary-container/50 text-on-surface font-semibold';
                      } else if (isWrongPicked) {
                        styleClass = 'border-error bg-error-container/40 text-error';
                      }
                    } else if (isPicked) {
                      styleClass = 'border-primary bg-primary-fixed/60 text-primary font-semibold';
                    }

                    return (
                      <button
                        key={optionText}
                        type="button"
                        disabled={Boolean(fb)}
                        onClick={() => handleSelectOption(question.questionKey, optionText)}
                        className={`text-left px-3.5 py-2.5 rounded-lg border text-body-sm transition-colors cursor-pointer disabled:cursor-default ${styleClass}`}
                      >
                        {optionText}
                      </button>
                    );
                  })}
                </div>

                {fb?.explanation && (
                  <p className="text-body-sm text-on-surface-variant bg-surface-container-low px-3 py-2 rounded-lg">
                    <strong>Giải thích:</strong> {fb.explanation}
                  </p>
                )}
              </div>
            );
          })}
      </div>

      <div className="flex items-center justify-between px-space-lg py-space-md border-t border-surface-container-high bg-surface-container-low">
        <span className="text-label-md text-on-surface-variant">
          Đã trả lời {answeredCount}/{questions.length} câu
        </span>
        <div className="flex items-center gap-2">
          <button
            type="button"
            onClick={onClose}
            className="px-4 py-2 rounded-lg border border-surface-container-high text-body-sm font-medium text-on-surface hover:bg-surface-container cursor-pointer"
          >
            {result ? 'Đóng' : 'Để sau'}
          </button>
          {!result && questions.length > 0 && (
            <button
              type="button"
              disabled={submitting || answeredCount === 0}
              onClick={handleSubmit}
              className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary text-on-primary text-body-sm font-semibold hover:bg-primary-container disabled:opacity-50 cursor-pointer"
            >
              <Icon name="check" className="text-base" />
              <span>{submitting ? 'Đang chấm...' : 'Nộp bài'}</span>
            </button>
          )}
        </div>
      </div>
    </Modal>
  );
}

