import { useCallback, useEffect, useMemo, useState } from 'react';
import { Link, useParams, useSearchParams } from 'react-router-dom';
import AuthModal from '../components/auth/AuthModal.jsx';
import Icon from '../components/common/Icon.jsx';
import JlptBatchFlashcardModal from '../components/jlpt/JlptBatchFlashcardModal.jsx';
import JlptGrammarGroupDetail from '../components/jlpt/JlptGrammarGroupDetail.jsx';
import JlptKanjiGroupDetail from '../components/jlpt/JlptKanjiGroupDetail.jsx';
import JlptTopicList from '../components/jlpt/JlptTopicList.jsx';
import JlptTopicQuizModal from '../components/jlpt/JlptTopicQuizModal.jsx';
import JlptVocabTopicDetail from '../components/jlpt/JlptVocabTopicDetail.jsx';
import JlptWordDetailModal from '../components/jlpt/JlptWordDetailModal.jsx';
import { useAuth } from '../contexts/AuthContext.jsx';
import { extractApiError } from '../services/authService.js';
import jlptService from '../services/jlptService.js';
import {
  applyGuestProgressToLevelDetail,
  applyGuestProgressToTopicDetail,
  recordGuestQuizResult,
  setGuestItemLearned,
} from '../utils/jlptProgressStorage.js';

const TABS = [
  { id: 'vocab', skillType: 'VOCAB', label: 'Từ vựng (theo chủ đề)', icon: 'translate' },
  { id: 'kanji', skillType: 'KANJI', label: 'Hán tự (theo nhóm)', icon: 'draw' },
  { id: 'grammar', skillType: 'GRAMMAR', label: 'Ngữ pháp (theo chức năng)', icon: 'rule' },
];

function normalizeTab(raw) {
  const val = String(raw || '').toLowerCase();
  if (val === 'kanji' || val === 'grammar' || val === 'vocab') {
    return val;
  }
  return 'vocab';
}

export default function JlptLevelDetailPage() {
  const { level = 'N5' } = useParams();
  const normalizedLevel = String(level || 'N5').toUpperCase();
  const [searchParams, setSearchParams] = useSearchParams();
  const { isAuthenticated, isLoading: authLoading } = useAuth();

  const activeTab = normalizeTab(searchParams.get('tab'));
  const selectedTopicId = Number(searchParams.get('topicId')) || null;

  const [rawLevelDetail, setRawLevelDetail] = useState(null);
  const [rawTopicDetail, setRawTopicDetail] = useState(null);
  const [loadingLevel, setLoadingLevel] = useState(true);
  const [loadingTopic, setLoadingTopic] = useState(false);
  const [errorMsg, setErrorMsg] = useState('');
  const [pendingItemId, setPendingItemId] = useState(null);
  const [progressError, setProgressError] = useState('');

  const [quizModalOpen, setQuizModalOpen] = useState(false);
  const [batchModalOpen, setBatchModalOpen] = useState(false);
  const [authModalOpen, setAuthModalOpen] = useState(false);
  const [inspectEntryId, setInspectEntryId] = useState(null);

  const [guestRevision, setGuestRevision] = useState(0);

  const loadLevel = useCallback(async () => {
    setLoadingLevel(true);
    setErrorMsg('');
    try {
      const data = await jlptService.getLevelDetail(normalizedLevel);
      setRawLevelDetail(data);
    } catch (err) {
      setErrorMsg(extractApiError(err, `Không thể tải dữ liệu lộ trình ${normalizedLevel}.`));
    } finally {
      setLoadingLevel(false);
    }
  }, [normalizedLevel]);

  const loadTopic = useCallback(async (topicId) => {
    if (!topicId) {
      setRawTopicDetail(null);
      return;
    }
    setLoadingTopic(true);
    setProgressError('');
    try {
      const data = await jlptService.getTopicDetail(topicId);
      setRawTopicDetail(data);
    } catch (err) {
      setProgressError(extractApiError(err, 'Không thể tải nội dung chủ đề này.'));
    } finally {
      setLoadingTopic(false);
    }
  }, []);

  useEffect(() => {
    setRawTopicDetail(null);
    setQuizModalOpen(false);
    setBatchModalOpen(false);
    setInspectEntryId(null);
  }, [normalizedLevel]);

  useEffect(() => {
    if (!authLoading) {
      loadLevel();
    }
  }, [authLoading, isAuthenticated, loadLevel]);

  useEffect(() => {
    if (!authLoading && selectedTopicId) {
      loadTopic(selectedTopicId);
    } else if (!selectedTopicId) {
      setRawTopicDetail(null);
    }
  }, [authLoading, isAuthenticated, selectedTopicId, loadTopic]);

  const levelDetail = useMemo(() => {
    if (!rawLevelDetail) return null;
    if (isAuthenticated) return rawLevelDetail;
    void guestRevision;
    return applyGuestProgressToLevelDetail(rawLevelDetail);
  }, [rawLevelDetail, isAuthenticated, guestRevision]);

  const topicDetail = useMemo(() => {
    if (!rawTopicDetail) return null;
    if (isAuthenticated) return rawTopicDetail;
    void guestRevision;
    return applyGuestProgressToTopicDetail(rawTopicDetail);
  }, [rawTopicDetail, isAuthenticated, guestRevision]);

  const handleTabChange = (nextTab) => {
    setSearchParams({ tab: nextTab });
  };

  const handleSelectTopic = (topicId) => {
    setSearchParams({ tab: activeTab, topicId: String(topicId) });
  };

  const handleBackToTopics = () => {
    setSearchParams({ tab: activeTab });
  };

  const handleToggleLearned = async (skillType, itemId, nextLearned) => {
    if (!topicDetail?.topic) {
      return;
    }
    setProgressError('');

    if (!isAuthenticated) {
      setGuestItemLearned(
        skillType,
        itemId,
        topicDetail.topic.id,
        nextLearned,
        topicDetail.topic.jlptLevel
      );
      setGuestRevision((prev) => prev + 1);
      return;
    }

    setPendingItemId(itemId);
    try {
      await jlptService.updateItemProgress({
        itemType: skillType,
        itemId,
        status: nextLearned ? 'LEARNED' : 'RESET',
      });
      await Promise.all([loadTopic(topicDetail.topic.id), loadLevel()]);
    } catch (err) {
      setProgressError(extractApiError(err, 'Không thể cập nhật tiến độ học tập.'));
    } finally {
      setPendingItemId(null);
    }
  };

  const handleQuizCompleted = async (topicId, quizResult) => {
    if (!isAuthenticated) {
      recordGuestQuizResult(
        topicId,
        quizResult.score,
        quizResult.totalQuestions,
        quizResult.passed
      );
      setGuestRevision((prev) => prev + 1);
      return;
    }
    await Promise.all([loadTopic(topicId), loadLevel()]);
  };

  const handleOpenBatchFlashcard = () => {
    if (!isAuthenticated) {
      setAuthModalOpen(true);
      return;
    }
    setBatchModalOpen(true);
  };

  const topicsForActiveTab = useMemo(() => {
    if (!levelDetail) return [];
    if (activeTab === 'kanji') return levelDetail.kanjiTopics || [];
    if (activeTab === 'grammar') return levelDetail.grammarTopics || [];
    return levelDetail.vocabTopics || [];
  }, [levelDetail, activeTab]);

  if (loadingLevel) {
    return (
      <div className="space-y-space-md animate-pulse">
        <div className="h-40 rounded-2xl bg-surface-container-lowest border border-surface-container-high" />
        <div className="h-14 rounded-xl bg-surface-container-lowest border border-surface-container-high" />
        <div className="grid grid-cols-1 md:grid-cols-3 gap-space-md">
          <div className="h-44 rounded-xl bg-surface-container-lowest border border-surface-container-high" />
          <div className="h-44 rounded-xl bg-surface-container-lowest border border-surface-container-high" />
          <div className="h-44 rounded-xl bg-surface-container-lowest border border-surface-container-high" />
        </div>
      </div>
    );
  }

  if (errorMsg) {
    return (
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-space-xl text-center space-y-4">
        <Icon name="error_outline" className="text-4xl text-error mx-auto" />
        <h1 className="text-headline-sm font-bold text-on-surface">{errorMsg}</h1>
        <Link
          to="/jlpt-roadmap"
          className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary text-on-primary text-label-md font-semibold"
        >
          <Icon name="arrow_back" className="text-base" />
          <span>Quay lại Lộ trình JLPT</span>
        </Link>
      </div>
    );
  }

  if (levelDetail && !levelDetail.available) {
    return (
      <div className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-space-xl text-center space-y-4 max-w-2xl mx-auto">
        <span className="inline-flex px-3 py-1 rounded-full bg-surface-container text-on-surface-variant text-label-md font-bold">
          {levelDetail.level} • Sắp ra mắt
        </span>
        <h1 className="text-headline-sm font-bold text-on-surface">{levelDetail.title}</h1>
        <p className="text-body-md text-on-surface-variant">
          {levelDetail.description} Nội dung chi tiết của mốc {levelDetail.level} đang được chuẩn bị để đảm bảo chất lượng như các mốc chính thức trong lộ trình JLPT.
        </p>
        <div className="flex flex-wrap items-center justify-center gap-3 pt-2">
          <Link
            to="/jlpt-roadmap"
            className="px-4 py-2 rounded-lg border border-outline-variant text-body-sm font-semibold text-on-surface hover:border-primary"
          >
            Xem tất cả mốc
          </Link>
          <Link
            to="/jlpt-roadmap/N5"
            className="px-4 py-2 rounded-lg bg-primary text-on-primary text-body-sm font-semibold hover:bg-primary-container"
          >
            Học mốc N5 ngay
          </Link>
        </div>
      </div>
    );
  }

  const nextTopic = levelDetail?.recommendedNextTopic;

  return (
    <div className="space-y-space-lg">
      {/* Level Header & Summary */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-space-lg shadow-sm space-y-space-md">
        <div className="flex flex-col lg:flex-row lg:items-center justify-between gap-4">
          <div className="space-y-1.5">
            <Link
              to="/jlpt-roadmap"
              className="inline-flex items-center gap-1.5 text-label-md font-semibold text-primary hover:underline"
            >
              <Icon name="arrow_back" className="text-base" />
              <span>Lộ trình JLPT</span>
            </Link>
            <div className="flex flex-wrap items-center gap-2.5">
              <span className="px-3 py-1 rounded-lg bg-primary text-on-primary text-label-md font-bold">
                {levelDetail?.level}
              </span>
              <h1 className="text-headline-sm font-bold text-on-surface">{levelDetail?.title}</h1>
            </div>
            <p className="text-body-sm text-on-surface-variant max-w-2xl">
              {levelDetail?.description}
            </p>
          </div>

          {nextTopic && !selectedTopicId && (
            <button
              type="button"
              onClick={() => {
                const nextTab =
                  nextTopic.skillType === 'KANJI'
                    ? 'kanji'
                    : nextTopic.skillType === 'GRAMMAR'
                      ? 'grammar'
                      : 'vocab';
                setSearchParams({ tab: nextTab, topicId: String(nextTopic.id) });
              }}
              className="shrink-0 inline-flex items-center gap-2 px-4 py-2.5 rounded-xl bg-primary text-on-primary text-label-md font-semibold hover:bg-primary-container shadow-xs cursor-pointer"
            >
              <Icon name="play_arrow" className="text-xl" />
              <span>Tiếp tục: {nextTopic.title}</span>
            </button>
          )}
        </div>

        <div className="grid grid-cols-1 md:grid-cols-4 gap-3 pt-2 border-t border-surface-container-high">
          <div className="p-3 rounded-xl bg-surface-container-low border border-surface-container-high space-y-1">
            <div className="flex items-center justify-between text-label-sm">
              <span className="text-on-surface-variant font-medium">Tổng tiến độ</span>
              <span className="font-bold text-primary">{levelDetail?.completionPercent || 0}%</span>
            </div>
            <div className="w-full h-2 bg-surface-container rounded-full overflow-hidden">
              <div
                className="h-full bg-primary rounded-full transition-all duration-300"
                style={{ width: `${levelDetail?.completionPercent || 0}%` }}
              />
            </div>
          </div>

          <div className="p-3 rounded-xl bg-surface-container-low border border-surface-container-high flex items-center justify-between">
            <span className="text-body-sm font-medium text-on-surface-variant">Từ vựng</span>
            <strong className="text-title-sm text-on-surface">
              {levelDetail?.learnedVocab || 0}/{levelDetail?.totalVocab || 0}
            </strong>
          </div>

          <div className="p-3 rounded-xl bg-surface-container-low border border-surface-container-high flex items-center justify-between">
            <span className="text-body-sm font-medium text-on-surface-variant">Hán tự</span>
            <strong className="text-title-sm text-on-surface">
              {levelDetail?.learnedKanji || 0}/{levelDetail?.totalKanji || 0}
            </strong>
          </div>

          <div className="p-3 rounded-xl bg-surface-container-low border border-surface-container-high flex items-center justify-between">
            <span className="text-body-sm font-medium text-on-surface-variant">Ngữ pháp</span>
            <strong className="text-title-sm text-on-surface">
              {levelDetail?.learnedGrammar || 0}/{levelDetail?.totalGrammar || 0}
            </strong>
          </div>
        </div>
      </section>

      {/* 3 Skill Tabs: Vocab / Kanji / Grammar */}
      <nav
        aria-label="Phân mục kiến thức JLPT"
        className="flex flex-wrap items-center gap-2 bg-surface-container-lowest border border-surface-container-high p-1.5 rounded-xl shadow-xs"
      >
        {TABS.map((tab) => {
          const isActive = activeTab === tab.id;
          return (
            <button
              key={tab.id}
              type="button"
              onClick={() => handleTabChange(tab.id)}
              className={`flex-1 min-w-[160px] inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-lg text-label-md font-bold transition-all cursor-pointer ${
                isActive
                  ? 'bg-primary text-on-primary shadow-xs'
                  : 'text-on-surface-variant hover:text-primary hover:bg-surface-container-low'
              }`}
            >
              <Icon name={tab.icon} className="text-lg" />
              <span>{tab.label}</span>
            </button>
          );
        })}
      </nav>

      {progressError && (
        <div className="p-space-md rounded-xl bg-error-container/30 border border-error/30 text-error text-body-sm">
          {progressError}
        </div>
      )}

      {/* Main Content: Topic List OR Selected Topic Detail */}
      {!selectedTopicId ? (
        <JlptTopicList
          topics={topicsForActiveTab}
          selectedTopicId={selectedTopicId}
          recommendedTopicId={nextTopic?.id}
          onSelectTopic={handleSelectTopic}
        />
      ) : loadingTopic ? (
        <div className="space-y-space-md animate-pulse">
          <div className="h-44 rounded-xl bg-surface-container-lowest border border-surface-container-high" />
          <div className="h-32 rounded-xl bg-surface-container-lowest border border-surface-container-high" />
          <div className="h-32 rounded-xl bg-surface-container-lowest border border-surface-container-high" />
        </div>
      ) : topicDetail?.topic?.skillType === 'VOCAB' ? (
        <JlptVocabTopicDetail
          key={topicDetail.topic.id}
          topicDetail={topicDetail}
          pendingItemId={pendingItemId}
          onBack={handleBackToTopics}
          onToggleLearned={handleToggleLearned}
          onOpenQuiz={() => setQuizModalOpen(true)}
          onOpenBatchFlashcard={handleOpenBatchFlashcard}
          onInspectWord={(entryId) => setInspectEntryId(entryId)}
        />
      ) : topicDetail?.topic?.skillType === 'KANJI' ? (
        <JlptKanjiGroupDetail
          key={topicDetail.topic.id}
          topicDetail={topicDetail}
          pendingItemId={pendingItemId}
          onBack={handleBackToTopics}
          onToggleLearned={handleToggleLearned}
          onOpenQuiz={() => setQuizModalOpen(true)}
          onOpenBatchFlashcard={handleOpenBatchFlashcard}
        />
      ) : topicDetail?.topic?.skillType === 'GRAMMAR' ? (
        <JlptGrammarGroupDetail
          key={topicDetail.topic.id}
          topicDetail={topicDetail}
          pendingItemId={pendingItemId}
          onBack={handleBackToTopics}
          onToggleLearned={handleToggleLearned}
          onOpenQuiz={() => setQuizModalOpen(true)}
        />
      ) : null}

      {/* Modals */}
      <JlptTopicQuizModal
        isOpen={quizModalOpen}
        topic={topicDetail?.topic}
        onClose={() => setQuizModalOpen(false)}
        onQuizCompleted={handleQuizCompleted}
      />

      <JlptBatchFlashcardModal
        isOpen={batchModalOpen}
        topic={topicDetail?.topic}
        onClose={() => setBatchModalOpen(false)}
      />

      <JlptWordDetailModal
        entryId={inspectEntryId}
        onClose={() => setInspectEntryId(null)}
      />

      <AuthModal
        isOpen={authModalOpen}
        onClose={() => setAuthModalOpen(false)}
        onSuccess={() => {
          setAuthModalOpen(false);
          setBatchModalOpen(true);
        }}
      />
    </div>
  );
}

