import { useCallback, useEffect, useState } from 'react';
import { Link } from 'react-router-dom';
import Icon from '../components/common/Icon.jsx';
import { useAuth } from '../contexts/AuthContext.jsx';
import { extractApiError } from '../services/authService.js';
import jlptService from '../services/jlptService.js';
import { applyGuestProgressToOverview } from '../utils/jlptProgressStorage.js';

function skillToTabParam(skillType) {
  if (skillType === 'KANJI') return 'kanji';
  if (skillType === 'GRAMMAR') return 'grammar';
  return 'vocab';
}

export default function JlptRoadmapOverviewPage() {
  const { user, isAuthenticated, isLoading: authLoading } = useAuth();
  const [levels, setLevels] = useState([]);
  const [loading, setLoading] = useState(true);
  const [errorMsg, setErrorMsg] = useState('');

  const loadOverview = useCallback(async () => {
    setLoading(true);
    setErrorMsg('');
    try {
      const data = await jlptService.getRoadmapOverview();
      const safeList = Array.isArray(data) ? data : [];
      setLevels(isAuthenticated ? safeList : applyGuestProgressToOverview(safeList));
    } catch (err) {
      setErrorMsg(extractApiError(err, 'Không thể tải lộ trình học JLPT.'));
    } finally {
      setLoading(false);
    }
  }, [isAuthenticated]);

  useEffect(() => {
    if (!authLoading) {
      loadOverview();
    }
  }, [authLoading, loadOverview]);

  return (
    <div className="space-y-space-lg">
      {/* Hero Banner */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-2xl p-space-lg shadow-sm space-y-space-md">
        <div className="flex flex-col md:flex-row md:items-center justify-between gap-4">
          <div className="space-y-1.5">
            <span className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-primary-fixed text-primary text-label-sm font-bold">
              <Icon name="route" className="text-base" />
              <span>Lộ trình chinh phục JLPT N5 → N1</span>
            </span>
            <h1 className="text-headline-md font-bold text-on-surface">
              Lộ trình học tiếng Nhật theo cấp độ
            </h1>
            <p className="text-body-md text-on-surface-variant max-w-2xl">
              Chọn mốc JLPT phù hợp, học tuần tự theo từng chủ đề Từ vựng, Hán tự và Ngữ pháp,
              kiểm tra nhanh cuối bài và đồng bộ ngay sang bộ Flashcard SRS.
            </p>
          </div>

          {!authLoading && !isAuthenticated && (
            <div className="p-space-md rounded-xl bg-surface-container-low border border-outline-variant/60 max-w-sm space-y-2">
              <p className="text-body-sm text-on-surface-variant">
                Bạn đang học ở chế độ khách (lưu tạm trên trình duyệt).{' '}
                <Link to="/login" className="text-primary font-bold hover:underline">
                  Đăng nhập
                </Link>{' '}
                để lưu tiến độ vĩnh viễn và đồng bộ Flashcard.
              </p>
            </div>
          )}
        </div>
      </section>

      {/* Step 0: Kana Foundation */}
      <section className="bg-surface-container-lowest border border-surface-container-high rounded-xl p-space-md shadow-xs flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div className="flex items-start gap-3">
          <div className="w-11 h-11 rounded-xl bg-secondary-container text-on-secondary-container flex items-center justify-center shrink-0 font-bold text-title-sm">
            あ
          </div>
          <div>
            <div className="flex items-center gap-2">
              <span className="text-label-sm font-bold text-secondary uppercase">Bước 0 • Nền tảng</span>
            </div>
            <h2 className="text-title-sm font-bold text-on-surface">
              Bảng chữ cái Hiragana &amp; Katakana
            </h2>
            <p className="text-body-sm text-on-surface-variant">
              Nếu bạn mới bắt đầu từ con số 0, hãy luyện đọc và viết thành thạo hai bảng chữ cái trước khi vào N5.
            </p>
          </div>
        </div>

        <Link
          to="/kana"
          className="shrink-0 inline-flex items-center gap-1.5 px-4 py-2 rounded-lg border border-outline-variant bg-surface-container-low hover:border-primary hover:text-primary text-label-md font-semibold text-on-surface transition-colors"
        >
          <span>Ôn bảng chữ cái</span>
          <Icon name="arrow_forward" className="text-base" />
        </Link>
      </section>

      {errorMsg && (
        <div className="p-space-md rounded-xl bg-error-container/30 border border-error/30 text-error text-body-sm flex items-center justify-between">
          <span>{errorMsg}</span>
          <button
            type="button"
            onClick={loadOverview}
            className="px-3 py-1 rounded-lg bg-surface-container-lowest border border-error/30 font-semibold cursor-pointer"
          >
            Thử lại
          </button>
        </div>
      )}

      {/* Levels Grid N5 -> N1 */}
      {loading ? (
        <div className="grid grid-cols-1 md:grid-cols-2 gap-space-md animate-pulse">
          {[1, 2, 3, 4, 5].map((n) => (
            <div
              key={n}
              className="h-52 rounded-2xl bg-surface-container-lowest border border-surface-container-high"
            />
          ))}
        </div>
      ) : (
        <section className="grid grid-cols-1 md:grid-cols-2 gap-space-md">
          {levels.map((item) => {
            const isTarget = user?.jlptTarget === item.level;
            const nextTopic = item.recommendedNextTopic;
            const nextTopicLink = nextTopic
              ? `/jlpt-roadmap/${item.level}?tab=${skillToTabParam(nextTopic.skillType)}&topicId=${nextTopic.id}`
              : `/jlpt-roadmap/${item.level}`;

            return (
              <article
                key={item.level}
                className={`rounded-2xl border p-space-lg flex flex-col justify-between space-y-4 transition-all ${
                  item.available
                    ? 'bg-surface-container-lowest border-surface-container-high shadow-sm hover:border-primary/60'
                    : 'bg-surface-container-low/60 border-surface-container-high/80 opacity-85'
                }`}
              >
                <div className="space-y-3">
                  <div className="flex items-center justify-between gap-2">
                    <div className="flex items-center gap-2.5">
                      <span
                        className={`px-3 py-1 rounded-lg text-title-sm font-bold ${
                          item.available
                            ? 'bg-primary text-on-primary'
                            : 'bg-surface-container-high text-on-surface-variant'
                        }`}
                      >
                        {item.level}
                      </span>
                      {isTarget && (
                        <span className="px-2.5 py-0.5 rounded-full bg-secondary-container text-on-secondary-container text-label-sm font-bold">
                          Mục tiêu của bạn
                        </span>
                      )}
                    </div>

                    <span
                      className={`px-2.5 py-0.5 rounded-full text-label-sm font-bold ${
                        item.available
                          ? 'bg-primary-fixed text-primary'
                          : 'bg-surface-container text-outline'
                      }`}
                    >
                      {item.available ? 'Đang mở học' : 'Sắp ra mắt'}
                    </span>
                  </div>

                  <div>
                    <h2 className="text-title-md font-bold text-on-surface">{item.title}</h2>
                    <p className="text-body-sm text-on-surface-variant mt-1">{item.description}</p>
                  </div>

                  {item.available && (
                    <div className="space-y-3 pt-1">
                      <div className="grid grid-cols-3 gap-2 text-center">
                        <div className="p-2 rounded-lg bg-surface-container-low border border-surface-container-high">
                          <div className="text-label-sm text-on-surface-variant">Từ vựng</div>
                          <div className="text-body-md font-bold text-on-surface">
                            {item.learnedVocab}/{item.totalVocab}
                          </div>
                        </div>
                        <div className="p-2 rounded-lg bg-surface-container-low border border-surface-container-high">
                          <div className="text-label-sm text-on-surface-variant">Hán tự</div>
                          <div className="text-body-md font-bold text-on-surface">
                            {item.learnedKanji}/{item.totalKanji}
                          </div>
                        </div>
                        <div className="p-2 rounded-lg bg-surface-container-low border border-surface-container-high">
                          <div className="text-label-sm text-on-surface-variant">Ngữ pháp</div>
                          <div className="text-body-md font-bold text-on-surface">
                            {item.learnedGrammar}/{item.totalGrammar}
                          </div>
                        </div>
                      </div>

                      <div className="space-y-1">
                        <div className="flex items-center justify-between text-label-sm">
                          <span className="text-on-surface-variant font-medium">
                            Tiến độ tổng mốc {item.level}
                          </span>
                          <span className="font-bold text-primary">{item.completionPercent}%</span>
                        </div>
                        <div className="w-full h-2 bg-surface-container rounded-full overflow-hidden">
                          <div
                            className="h-full bg-primary rounded-full transition-all duration-300"
                            style={{ width: `${item.completionPercent || 0}%` }}
                          />
                        </div>
                      </div>
                    </div>
                  )}
                </div>

                <div className="pt-2 border-t border-surface-container-high flex flex-wrap items-center justify-between gap-2">
                  {item.available ? (
                    <>
                      <Link
                        to={`/jlpt-roadmap/${item.level}`}
                        className="inline-flex items-center gap-1.5 px-3.5 py-2 rounded-lg border border-outline-variant bg-surface-container-low hover:border-primary text-label-md font-semibold text-on-surface hover:text-primary transition-colors"
                      >
                        <Icon name="view_list" className="text-base" />
                        <span>Xem chủ đề {item.level}</span>
                      </Link>

                      <Link
                        to={nextTopicLink}
                        className="inline-flex items-center gap-1.5 px-4 py-2 rounded-lg bg-primary text-on-primary text-label-md font-semibold hover:bg-primary-container transition-colors"
                      >
                        <span>
                          {item.completionPercent > 0 && nextTopic
                            ? `Tiếp tục: ${nextTopic.title}`
                            : `Bắt đầu học ${item.level}`}
                        </span>
                        <Icon name="arrow_forward" className="text-base" />
                      </Link>
                    </>
                  ) : (
                    <span className="text-body-sm text-outline">
                      Nội dung {item.level} đang được biên soạn chuẩn theo từng chủ đề từ vựng, Hán tự và ngữ pháp.
                    </span>
                  )}
                </div>
              </article>
            );
          })}
        </section>
      )}
    </div>
  );
}

