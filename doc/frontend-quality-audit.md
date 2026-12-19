# Rà Soát Chất Lượng Frontend (`frontend-quality-audit`)

**Trạng thái:** Đã hoàn thành toàn bộ Phase 1–4  
**Cập nhật lần cuối:** 2026-12-19  
**Phiên bản stack thực tế:** React `19.3.1` • React Router `7.18.7` • Vite `8.4.4` (Rolldown) • Tailwind CSS `3.4.19`

> **Mục tiêu:** Phân tích nguyên nhân gốc rễ, mức độ ảnh hưởng và giải pháp cụ thể cho 5 vấn đề chất lượng frontend được phát hiện qua đợt quét dự án (bundle chưa tách chunk, thiếu `ErrorBoundary`, `@react-oauth/google` thừa, `i18n`/`ThemeContext` rỗng, và `FALLBACK_WORDS` nằm trong production bundle), kèm các phát hiện liên quan để xử lý đồng bộ, an toàn và không làm gãy test hiện có.

---

## Tổng quan các vấn đề

| # | Vấn đề | Vị trí chính | Mức độ | Giải pháp khuyến nghị | Trạng thái |
| :---: | --- | --- | :---: | --- | :---: |
| 1 | Chưa tách chunk bằng `React.lazy` (~762–774 kB) | `frontend/src/router/AppRouter.jsx`, `frontend/src/utils/kanaHelpers.js` | Cao (Hiệu năng) | Tách route bằng `React.lazy` + `<Suspense>`, đồng thời tách `parseSvgStartPoint` khỏi `kanaHelpers.js` | [x] Đã sửa (Phase 3) |
| 2 | Chưa có `ErrorBoundary` | `frontend/src/App.jsx`, `frontend/src/components/layout/MainLayout.jsx` | Cao (Độ ổn định) | Thêm class component `ErrorBoundary` 2 tầng (root + route) xử lý cả lỗi render và lỗi tải chunk | [x] Đã sửa (Phase 3) |
| 3 | Vẫn còn `@react-oauth/google` thừa | `frontend/package.json`, `.env.example`, `frontend/Dockerfile`, `docker-compose.yml` | Trung bình (Dọn dẹp / Bảo mật) | `npm uninstall @react-oauth/google` và dọn các tham chiếu `VITE_GOOGLE_CLIENT_ID` | [x] Đã sửa (Phase 1) |
| 4 | `i18n` và `ThemeContext` rỗng | `src/contexts/I18nContext.jsx`, `src/i18n/`, `src/contexts/ThemeContext.jsx`, `src/styles/tokens.css` | Trung bình (Nợ kỹ thuật) | Gỡ bỏ skeleton chết (giữ `darkMode: 'class'` trong `tailwind.config.js` do test đang kiểm tra) | [x] Đã sửa (Phase 1) |
| 5 | `FALLBACK_WORDS` nằm trong bundle | `frontend/src/services/dictionaryService.js`, `dictionaryService.test.js` | Cao (Bundle & Độ tin cậy) | Gỡ khỏi production bundle, mock `axiosClient.get` trong test, sửa bug caller `result.items` | [x] Đã sửa (Phase 2) |

---

## 1. Phân tích chi tiết từng vấn đề

### 1.1. Chưa tách chunk bằng `React.lazy` (Bundle đơn ~761.80–773.76 kB)

- **Hiện trạng đo được:**
  - Kết quả quét trước đó ghi nhận bundle đơn `773.76 kB`.
  - Artifact hiện có trên đĩa `frontend/dist/assets/index-7nLkbqDe.js` (build lúc `2026-12-18 21:11`, trước đợt cập nhật `package.json` ngày `2026-12-19`) có kích thước **`761,803` bytes (`761.80 kB` thập phân / `743.95 KiB`)**, nén gzip còn **`208,328` bytes (`208.33 kB`)**; CSS `index-SX2TPXt-.css` là `45,068` bytes. (Chênh lệch nhỏ so với `773.76 kB` do khác biệt snapshot build hoặc cách quy đổi đơn vị — nguyên nhân gốc rễ hoàn toàn giống nhau: toàn bộ ứng dụng bị gom vào **1 file JS duy nhất**, vượt ngưỡng cảnh báo mặc định `500 kB` của Vite.)
  - `frontend/src/router/AppRouter.jsx` đang `import` tĩnh toàn bộ **16 trang**: `HomePage`, `SearchPage`, `TranslatePage`, `KanaPage`, `KanjiPage`, `JlptRoadmapOverviewPage`, `JlptLevelDetailPage`, `PublicDecksPage`, `PublicDeckDetailPage`, `LoginPage`, `RegisterPage`, `ProfilePage`, `DecksPage`, `FlashcardStudyPage`, `AdminUsersPage`, `NotFoundPage`.
  - Quét toàn bộ `frontend/src` ghi nhận **0** sử dụng `React.lazy`, `lazy(` hay `Suspense`.
- **Các file nguồn lớn đang bị kéo vào initial bundle:**
  | File | Kích thước source (bytes) | Ghi chú |
  | --- | ---: | --- |
  | `src/data/kanaData.js` | `66,964` | Chỉ phục vụ trang `/kana` |
  | `src/data/kanaStrokes.js` | `46,393` | Chỉ phục vụ trang `/kana` |
  | `src/pages/DecksPage.jsx` | `41,744` | Route cần đăng nhập (`/decks`) |
  | `src/components/dictionary/WordCard.jsx` | `28,527` | Dùng cho tra cứu từ điển |
  | `src/pages/RegisterPage.jsx` | `27,818` | Route ít dùng sau khi đã đăng nhập |
  | `src/services/dictionaryService.js` | `26,956` | Trong đó `FALLBACK_WORDS` chiếm `16,409` bytes (`60.9%`) |
  | `src/pages/FlashcardStudyPage.jsx` | `25,799` | Route học SRS (`/decks/:deckId/study`) |
  | `src/components/dictionary/SearchBar.jsx` | `23,123` | `import * as wanakana from 'wanakana'` |
  | `src/pages/PublicDecksPage.jsx` | `19,866` | Route cộng đồng |
  | `src/components/dictionary/AddToFlashcardControl.jsx` | `19,323` | Dùng chung nhiều trang |
  | `src/pages/JlptLevelDetailPage.jsx` | `17,982` | Route lộ trình JLPT |
  | `src/pages/TranslatePage.jsx` | `16,719` | Route dịch thuật |
  | `src/pages/PublicDeckDetailPage.jsx` | `15,799` | Route chi tiết deck cộng đồng |
  | `src/pages/KanjiPage.jsx` | `15,338` | Route tra Kanji |
- **Bẫy phụ thuộc ẩn phát hiện được (Rất quan trọng khi tách chunk):**
  - Dù đã bọc `React.lazy()` cho `KanaPage` và `KanjiPage`, chuỗi import sau đang kéo ngược **toàn bộ `113,357` bytes** (`kanaData.js` + `kanaStrokes.js`) sang route `/kanji`:
    ```text
    KanjiPage.jsx
      └─ KanjiDetailPanel.jsx
           └─ StrokeOrderPlayer.jsx (dòng 3)
                └─ parseSvgStartPoint() từ utils/kanaHelpers.js
                     ├─ import { KANA_DATA } from '../data/kanaData.js'     (66.96 kB raw)
                     └─ import { KANA_STROKES } from '../data/kanaStrokes.js' (46.39 kB raw)
    ```
  - Thực tế hàm `parseSvgStartPoint(pathD)` (`kanaHelpers.js` dòng 135–147) chỉ dùng regex thuần trên chuỗi `pathD`, hoàn toàn **không phụ thuộc** vào `KANA_DATA` hay `KANA_STROKES`.
- **Hậu quả:** Người dùng vào trang chủ `/` phải tải và parse luôn code của trang `/admin`, `/decks`, `/kana` (113 kB raw), `/kanji`, `/translate`, `/jlpt-roadmap`, `/register`, `/community-decks`, làm chậm FCP/LCP và parse time trên thiết bị di động.
- **Lưu ý đặc thù Vite 8 (Rolldown):** Dự án dùng `vite: 8.4.4` (bundler Rolldown). Trong typings nội bộ `rolldown`, `output.manualChunks` đã bị **`@deprecated`** và không còn hỗ trợ dạng object (Rollup-style); API mới là `build.rolldownOptions.output.codeSplitting`.

---

### 1.2. Chưa có `ErrorBoundary`

- **Hiện trạng:**
  - Toàn bộ `frontend/src` có **0** kết quả cho `ErrorBoundary`, `componentDidCatch`, và `getDerivedStateFromError`.
  - `frontend/src/main.jsx` render `<React.StrictMode><App /></React.StrictMode>`.
  - `frontend/src/App.jsx` render `<BrowserRouter><AuthProvider><AppRouter /></AuthProvider></BrowserRouter>` không có lớp bắt lỗi.
  - `frontend/src/router/AppRouter.jsx` render `<Routes>` trực tiếp.
- **Hậu quả:**
  - Chỉ cần một component con ném exception khi render (dữ liệu API thiếu field, lỗi truy cập thuộc tính, lỗi runtime), React sẽ **unmount toàn bộ ứng dụng**, để lại màn hình trắng mà không có nút khôi phục.
  - **Rủi ro cộng hưởng với vấn đề 1.1:** Ngay khi áp dụng `React.lazy()`, nếu trình duyệt mất mạng hoặc người dùng giữ bản `index.html` cũ sau khi deploy image mới (tên file chunk hash cũ không còn trên server), `import()` sẽ reject và làm crash toàn app nếu không có `ErrorBoundary` bắt lỗi tải chunk.

---

### 1.3. Vẫn còn `@react-oauth/google` thừa

- **Hiện trạng:**
  - `frontend/package.json` dòng 14 khai báo `"@react-oauth/google": "^0.13.5"` (lockfile dòng 11 và 481–483; package không có transitive dependencies riêng).
  - Có **0 import** `@react-oauth/google` trong toàn bộ `frontend/src`, và không tồn tại trong bundle `dist/assets/index-7nLkbqDe.js`.
  - Backend (`backend/src`) **không có** endpoint Google OAuth nào — mọi kết quả tìm `google` ở backend đều thuộc module dịch thuật (`GoogleTranslationProvider`, `TranslationProperties`).
  - Các luồng xác thực hiện tại (`authService.js`, `LoginPage.jsx`, `RegisterPage.jsx`, `AuthModal.jsx`) chỉ hỗ trợ username/email + mật khẩu + OTP đăng ký.
  - Ngoài ra, `frontend/nginx.conf` dòng 11 đang cấu hình CSP `script-src 'self'`, **không cho phép** nạp script Google Identity Services (`https://accounts.google.com/gsi/client`).
- **Các tham chiếu cấu hình/tài liệu cũ còn sót trong repo:**
  - `frontend/.env.example` (dòng 4–5): comment về `@react-oauth/google` và biến `VITE_GOOGLE_CLIENT_ID`.
  - `frontend/Dockerfile` (dòng 16): `ARG VITE_GOOGLE_CLIENT_ID=`.
  - `docker-compose.yml` (dòng 95): `VITE_GOOGLE_CLIENT_ID: ${VITE_GOOGLE_CLIENT_ID:-}`.
  - `.env.example` ở thư mục gốc (dòng 44) và `.env` cục bộ (dòng 42): `VITE_GOOGLE_CLIENT_ID=`.
  - `frontend/README.md` (dòng 29, 75): vẫn liệt kê `@react-oauth/google` và "Google OAuth".
  - `doc/infra-docker-ci-audit.md` (dòng 77, 125, 146): có nhắc tới `VITE_GOOGLE_CLIENT_ID` do kế thừa từ `frontend/.env.example`.
- **Hậu quả:** Gây hiểu nhầm cho developer mới rằng dự án đã tích hợp Google Login, tăng diện tích phụ thuộc cần audit (`npm audit`), làm phình `node_modules` và để sót biến môi trường build-time vô nghĩa trong Dockerfile/Compose.

---

### 1.4. `i18n` và `ThemeContext` rỗng

- **Hiện trạng phần `i18n`:**
  - `frontend/src/contexts/I18nContext.jsx` (19 dòng): `t: (key) => key`, `locale` mặc định `'vi'`, không được mount trong `App.jsx`, **0 import** trong toàn bộ dự án.
  - `frontend/src/i18n/index.js` (8 dòng): import `locales/vi.js` và `locales/en.js`, nhưng cả hai file đều chỉ chứa `export default {};` (1 dòng); hàm `t(key)` chỉ trả về nguyên `key`.
  - Người dùng duy nhất của `src/i18n/index.js` là `frontend/src/i18n/i18n.test.js` (9 dòng, test `assert.equal(t('hello'), 'hello')`).
  - `frontend/.env.example` dòng 9 có `VITE_DEFAULT_LOCALE=vi` nhưng không nơi nào đọc biến này.
- **Hiện trạng phần `ThemeContext`:**
  - `frontend/src/contexts/ThemeContext.jsx` (18 dòng): chỉ có `useState('dark')`, không đọc/ghi `localStorage`, không thêm/xóa class `dark` trên `document.documentElement`, không được mount trong `App.jsx`, **0 import** trong toàn bộ dự án.
  - Giá trị mặc định `'dark'` còn **mâu thuẫn** với giao diện thực tế đang là nền sáng Washi (`#f6fbf5`).
  - `frontend/src/styles/tokens.css` (8 dòng):
    - `:root { --brand-500: #f43f5e; }` (mâu thuẫn với token màu trong `tailwind.config.js` là `brand.500: '#990f12'`).
    - `.dark { /* Dark mode variables */ }` hoàn toàn rỗng.
- **Ràng buộc test cần chú ý trước khi sửa:**
  - `frontend/src/utils/frontendSecurityConfig.test.js` (dòng 25–35) có assertion bắt buộc `assert.equal(config.darkMode, 'class')` trên `tailwind.config.js`. Không được xóa `darkMode: 'class'` nếu chưa chủ đích cập nhật test này.
- **Hậu quả:** Code chết gây nhiễu khi bảo trì và tạo cảm giác sai lệch rằng ứng dụng đã hỗ trợ đa ngôn ngữ / dark mode.

---

### 1.5. `FALLBACK_WORDS` nằm trong production bundle

- **Hiện trạng:**
  - `frontend/src/services/dictionaryService.js` dòng **28–526** nhúng cứng mảng `FALLBACK_WORDS` gồm **7 từ** (`木漏れ日` id `100`, `食べる` id `1`, `日本語` id `6`, `本` id `5`, `先生` id `13`, `直す` id `18`, `親切` id `19`):
    - Kích thước mã nguồn: **`16,409` bytes** / `26,956` bytes (**`60.9%`** toàn bộ file `dictionaryService.js`).
    - Kích thước trong `dist/assets/index-7nLkbqDe.js`: xấp xỉ **`12,206` bytes minified UTF-8** (**`~4,086` bytes gzip**).
  - Mã phụ trợ chỉ phục vụ `FALLBACK_WORDS`: `STANDARD_TYPE_CATEGORIES`, `matchesPosTargets`, `matchesWordType`, `localSearch`, `localSuggestions` (riêng `localSearch` + `localSuggestions` dòng 601–657 chiếm thêm `1,896` bytes source). *Lưu ý:* `normalizeWordPage` **vẫn đang được dùng** cho luồng API thật, không được xóa.
  - Ngoài ra, `getTrendingKanji()` (dòng 789–816) còn một mảng fallback nhỏ gồm 2 chữ Hán (`桜`, `雨`).
- **Tình trạng caller & phụ thuộc test (điểm mấu chốt):**
  - `src/hooks/useDictionarySearch.js` (dòng 192, 242) và `src/components/dictionary/SearchBar.jsx` (dòng 69) **đã truyền `{ throwOnError: true }`** nên luồng tra cứu chính và gợi ý **không còn dùng `FALLBACK_WORDS`**.
  - `src/components/kana/KanaExampleWords.jsx` (dòng 32) và `src/components/translation/TokenLookupDrawer.jsx` (dòng 29, 38, 42) **không truyền `{ throwOnError: true }`**, nên khi API lỗi vẫn có thể nhận dữ liệu giả với ID cứng (`100`, `1`, `6`, `5`, `13`, `18`, `19`) — nguy hiểm nếu người dùng bấm lưu Flashcard với ID sai lệch DB thật.
  - `src/services/dictionaryService.test.js` (dòng 7–95) có **7 unit test phụ thuộc trực tiếp vào `FALLBACK_WORDS`** (gọi service mà không mock `axiosClient.get`, để lỗi mạng tự fallback về mảng tĩnh). Nếu xóa thẳng `FALLBACK_WORDS` mà chưa sửa test, `npm test` sẽ gãy ngay.
- **Hậu quả:** Làm phình bundle chính ~12.2 kB minified (~4.1 kB gzip) bằng dữ liệu không bao giờ nên hiện ở production, đồng thời che giấu lỗi backend và có nguy cơ trả ID từ vựng giả ở các caller quên truyền `throwOnError: true`.

---

## 2. Phát hiện bổ sung cùng nhóm chất lượng Frontend

*(Tách riêng để không làm loãng 5 vấn đề chính nhưng rất đáng dọn cùng đợt nếu muốn)*

1. **Các dependency thừa khác trong `frontend/package.json` (đều có 0 import trong `frontend/src`):**
   - `framer-motion` (`^14.0.0`): 0 import.
   - `lucide-react` (`^1.47.0`): 0 import (dự án đang dùng font Google Material Symbols qua `src/components/common/Icon.jsx`).
   - `ogl` (`^1.0.11`): 0 import *(lưu ý: nếu tìm chuỗi `ogl` trong bundle sẽ khớp nhầm từ `G`**`ogl`**`e` ở `"Google NMT"`, thực tế thư viện không có trong bundle)*.
   - `clsx` (`^2.1.1`) và `tailwind-merge` (`^3.7.0`): chỉ được import trong `src/utils/cn.js`, còn `cn.js` chỉ được import trong `src/utils/cn.test.js` (0 component sử dụng).
2. **Component stub không dùng:** `frontend/src/components/canvas/ParticlesBackground.jsx` (3 dòng, `return null;`, 0 nơi import).
3. **Bug sai cấu trúc response ở 3 caller của `dictionaryService.search()` (và đường bắt lỗi ở `JlptWordDetailModal`):**
   - `frontend/src/components/kana/KanaExampleWords.jsx` (dòng 32–33):
     ```js
     const list = await dictionaryService.search({ q });
     if (Array.isArray(list) && list.length > 0) { ... }
     ```
   - `frontend/src/components/translation/TokenLookupDrawer.jsx` (dòng 38–39):
     ```js
     const matches = await dictionaryService.search({ q: lookupTerm });
     if (active && Array.isArray(matches) && matches.length > 0) { ... }
     ```
   - `frontend/src/components/kanji/KanjiDetailPanel.jsx` (dòng 60–63, *phát hiện khi triển khai Phase 2*):
     ```js
     const list = Array.isArray(results) ? results : [];
     ```
   - Vì `dictionaryService.search()` luôn trả về object phân trang `{ items, page, size, totalItems, totalPages }`, `Array.isArray(...)` **luôn là `false`**, khiến tính năng resolve từ vựng nhanh trên `/kana`, tra từ theo token trên `/translate` và danh sách từ ghép liên quan trên `/kanji` âm thầm không hoạt động. *(Đã sửa cả 3 trong Phase 2, đồng thời bổ sung `{ throwOnError: true }` tại `JlptWordDetailModal.jsx:24` để lỗi API hiển thị `errorMsg` thay vì truyền `null` vào `<WordCard />`, và gỡ fallback trùng lặp `桜`/`雨` ở `getTrendingKanji()`.)*

---

## 3. Giải pháp khắc phục chi tiết

### 3.1. Giải pháp tách chunk với `React.lazy`, `<Suspense>` và cắt phụ thuộc `kanaHelpers.js`

1. **Bước 1 — Cắt đứt phụ thuộc ẩn giữa `KanjiPage` và dữ liệu Kana:**
   - Tạo file `frontend/src/utils/svgPathHelpers.js` chứa riêng hàm thuần `parseSvgStartPoint(pathD)`.
   - Cập nhật `frontend/src/components/common/StrokeOrderPlayer.jsx` import `parseSvgStartPoint` từ `../../utils/svgPathHelpers.js`.
   - Trong `frontend/src/utils/kanaHelpers.js`, re-export `export { parseSvgStartPoint } from './svgPathHelpers.js';` (giữ tương thích ngược cho `kanaHelpers.test.js` mà không phải sửa test).
   - Kết quả: `kanaData.js` + `kanaStrokes.js` (`~113.36 kB` raw) chỉ còn nằm duy nhất trong chunk của `/kana`.

2. **Bước 2 — Chuyển các route sang `React.lazy()` trong `AppRouter.jsx`:**
   - Giữ eager `MainLayout`, `ProtectedRoute`, `HomePage` (và `NotFoundPage` vì chỉ `110` bytes) để lần vào trang chủ không phải chờ thêm round-trip thứ 2.
   - Chuyển **14 trang còn lại** sang `lazy(() => import(...))`: `SearchPage`, `TranslatePage`, `KanaPage`, `KanjiPage`, `JlptRoadmapOverviewPage`, `JlptLevelDetailPage`, `PublicDecksPage`, `PublicDeckDetailPage`, `LoginPage`, `RegisterPage`, `ProfilePage`, `DecksPage`, `FlashcardStudyPage`, `AdminUsersPage`.
   - Tạo component fallback gọn nhẹ `frontend/src/components/common/PageFallback.jsx` (skeleton Washi matching `ProtectedRoute.jsx`).

3. **Bước 3 — Đặt `<Suspense>` bên trong `MainLayout.jsx`:**
   - Bọc `<Outlet />` thay vì bọc toàn bộ `<Routes>`, để `Header` và `Footer` giữ nguyên không bị nhấp nháy khi chuyển trang:
     ```jsx
     // frontend/src/components/layout/MainLayout.jsx
     import { Suspense } from 'react';
     import { Outlet, useLocation } from 'react-router-dom';
     import Header from './Header.jsx';
     import Footer from './Footer.jsx';
     import ErrorBoundary from '../common/ErrorBoundary.jsx';
     import PageFallback from '../common/PageFallback.jsx';

     export default function MainLayout() {
       const location = useLocation();
       return (
         <div className="min-h-screen flex flex-col bg-background text-on-surface">
           <Header />
           <main className="flex-1 max-w-7xl w-full mx-auto px-space-lg py-space-md flex flex-col space-y-space-lg">
             <ErrorBoundary scope="route" resetKey={location.pathname}>
               <Suspense fallback={<PageFallback />}>
                 <Outlet />
               </Suspense>
             </ErrorBoundary>
           </main>
           <Footer />
         </div>
       );
     }
     ```

4. **Bước 4 (Chỉ thêm nếu sau bước 2 vẫn còn chunk > `500 kB`):**
   - Trong `frontend/vite.config.js`, cấu hình tách vendor bằng API chuẩn của **Vite 8 / Rolldown** (`build.rolldownOptions.output.codeSplitting`), **không** dùng `manualChunks` dạng object cũ:
     ```js
     build: {
       rolldownOptions: {
         output: {
           codeSplitting: {
             groups: [
               {
                 name: 'react-vendor',
                 test: /node_modules[\\/](react|react-dom|react-router|react-router-dom)[\\/]/,
               },
             ],
           },
         },
       },
     },
     ```
   - *(Tùy chọn nhỏ)* Kiểm tra `SearchBar.jsx` dòng 3 (`import * as wanakana from 'wanakana'`) — có thể chuyển sang named import `{ isRomaji, toHiragana }` để hỗ trợ tree-shaking tốt hơn nếu bundler giữ thừa helper không dùng.

---

### 3.2. Giải pháp bổ sung `ErrorBoundary` 2 tầng (không cần cài thêm thư viện)

Không cần cài `react-error-boundary` — một class component ~60–80 dòng là đủ gọn, tương thích React 19 và không thêm dependency:

1. **Tạo `frontend/src/components/common/ErrorBoundary.jsx`:**
   - Hỗ trợ `static getDerivedStateFromError(error)` để chuyển sang trạng thái lỗi.
   - Hỗ trợ `componentDidCatch(error, info)`: ghi `console.error` ở môi trường dev (`import.meta.env?.DEV`) hoặc chừa điểm hook gửi log lỗi (Sentry...) sau này.
   - Hỗ trợ `resetKey`: dùng `componentDidUpdate(prevProps)` để tự reset khi người dùng điều hướng sang route khác (`prevProps.resetKey !== this.props.resetKey && this.state.hasError`). *Không đặt `key={location.pathname}` trực tiếp lên `ErrorBoundary` vì sẽ làm remount mọi route khỏe mạnh khi điều hướng.*
   - Nhận diện lỗi tải dynamic chunk (`error?.name === 'ChunkLoadError'` hoặc `/failed to fetch dynamically imported module|loading chunk/i.test(error?.message || '')`):
     - Nếu là lỗi chunk: hiển thị thông điệp thân thiện *"Phiên bản mới đã được cập nhật hoặc kết nối mạng gián đoạn"* kèm nút **`Tải lại trang`** (`window.location.reload()`).
     - Nếu là lỗi render thông thường: hiển thị nút **`Thử lại`** (reset state) và liên kết **`Về trang chủ`** (tầng `root` dùng thẻ `<a href="/">` thuần để vẫn hoạt động ngay cả khi `BrowserRouter` bị lỗi).
   - Ẩn stack trace / `error.message` kỹ thuật ở production (chỉ hiện chi tiết khi `import.meta.env?.DEV`).

2. **Tích hợp 2 tầng:**
   - **Tầng Root** (`frontend/src/App.jsx`): bọc ngoài `<BrowserRouter><AuthProvider><AppRouter /></AuthProvider></BrowserRouter>`.
   - **Tầng Route** (`frontend/src/components/layout/MainLayout.jsx`): bọc quanh `<Suspense fallback={<PageFallback />}><Outlet /></Suspense>` với `resetKey={location.pathname}` để một trang lỗi không kéo sập `Header`/`Footer` và người dùng vẫn chuyển sang menu khác được ngay.

---

### 3.3. Giải pháp xử lý `@react-oauth/google` thừa

- **Khuyến nghị (Phương án A — Gỡ bỏ hoàn toàn):** vì backend chưa có Google OAuth và CSP hiện cũng chặn script ngoài:
  1. Gỡ package & cập nhật lockfile:
     ```powershell
     cd frontend; npm uninstall @react-oauth/google
     ```
  2. Dọn biến môi trường/comment cũ:
     - `frontend/.env.example`: xóa dòng 4–5 (`# Google OAuth 2.0...` và `VITE_GOOGLE_CLIENT_ID=...`).
     - `frontend/Dockerfile`: xóa dòng 16 (`ARG VITE_GOOGLE_CLIENT_ID=`).
     - `docker-compose.yml`: xóa dòng 95 (`VITE_GOOGLE_CLIENT_ID: ${VITE_GOOGLE_CLIENT_ID:-}`).
     - `.env.example` (gốc) và `.env` cục bộ: xóa dòng `VITE_GOOGLE_CLIENT_ID=`.
     - `frontend/README.md`: xóa mục `@react-oauth/google` (dòng 29) và sửa mô tả `authService.js` (dòng 75).
     - *(Ghi chú thêm ở `doc/infra-docker-ci-audit.md` nếu muốn đồng bộ tài liệu lịch sử.)*
- **Phương án B (Chỉ áp dụng khi có kế hoạch làm Google Login ngay):** vẫn nên giữ repo sạch cho tới khi mở nhánh tính năng; khi triển khai cần làm đồng bộ 3 phía: (1) backend endpoint verify Google ID token, (2) frontend `<GoogleOAuthProvider>` + button ở `LoginPage.jsx`, (3) nới CSP trong `frontend/nginx.conf` (`script-src`, `connect-src`, `frame-src` cho `https://accounts.google.com`) và cập nhật `frontendSecurityConfig.test.js`.

---

### 3.4. Giải pháp xử lý `i18n` và `ThemeContext` rỗng

- **Khuyến nghị (Phương án A — Gỡ bỏ skeleton chết theo nguyên tắc YAGNI):**
  1. Xóa các file rỗng/chưa gắn:
     - `frontend/src/contexts/I18nContext.jsx`
     - `frontend/src/i18n/index.js`
     - `frontend/src/i18n/locales/vi.js`
     - `frontend/src/i18n/locales/en.js`
     - `frontend/src/i18n/i18n.test.js`
     - `frontend/src/contexts/ThemeContext.jsx`
  2. Xóa `VITE_DEFAULT_LOCALE=vi` trong `frontend/.env.example` (nếu chưa có kế hoạch dùng).
  3. Xử lý `frontend/src/styles/tokens.css`: xóa `--brand-500: #f43f5e;` (lệch màu `#990f12` của Tailwind) và block `.dark {}` rỗng; đồng thời xóa dòng `@import './tokens.css';` trong `frontend/src/styles/index.css` nếu file không còn nội dung.
  4. **Giữ nguyên** `darkMode: 'class'` trong `frontend/tailwind.config.js` để không phá `frontendSecurityConfig.test.js` (dòng 25–35).
  *(Khi nào thực sự làm i18n hoặc dark mode, có thể tạo lại sạch sẽ thay vì giữ bộ khung sai/rỗng.)*

- **Phương án B (Chỉ nếu xác định triển khai ngay trong sprint tới):**
  - Với `ThemeContext`: đổi default sang `'light'`, lưu qua `src/utils/storage.js`, đồng bộ `document.documentElement.classList.toggle('dark', theme === 'dark')`, định nghĩa CSS variables thật trong `tokens.css` (dùng màu thương hiệu `#990f12`), mount vào `App.jsx` và thêm nút toggle trong `Header.jsx`. *(Lưu ý: cần rà soát các màu hex cứng trong component để chuyển sang token/dark variant.)*
  - Với `I18nContext`: triển khai lookup nested key (`'nav.home'`) fallback về `'vi'`, nội suy tham số `{param}`, điền nội dung thật cho `vi.js`/`en.js`, mount vào `App.jsx`, và migrate text từng trang.

---

### 3.5. Giải pháp loại bỏ `FALLBACK_WORDS` khỏi production bundle

- **Khuyến nghị (Phương án A — Gỡ bỏ hoàn toàn khỏi production code):**
  1. Trong `frontend/src/services/dictionaryService.js`:
     - Xóa `FALLBACK_WORDS` (dòng 28–526), `STANDARD_TYPE_CATEGORIES`, `matchesPosTargets`, `matchesWordType`, `localSearch`, `localSuggestions` (giữ nguyên `normalizeWordPage`, `formatDictionaryError`, `search`, `getSuggestions`, `getWordDetail`, `searchKanji`, `getKanji`, `getTrendingKanji`).
     - Khi `throwOnError` là `false`, trả về giá trị rỗng an toàn thay vì dữ liệu giả:
       - `search()`: `{ items: [], page: safePage, size: safeSize, totalItems: 0, totalPages: 0 }`
       - `getSuggestions()`: `[]`
       - `getWordDetail()`: `null`
     - Cân nhắc thêm cho `getTrendingKanji()`: bỏ fallback 2 chữ `桜`/`雨` để trả `[]` (khi backend lỗi hiện empty state sạch) hoặc giữ tạm nếu muốn widget trang chủ không bị trống khi dev không bật backend.
  2. Cập nhật `frontend/src/services/dictionaryService.test.js`:
     - Sửa 7 test ở dòng 7–95 để **mock `axiosClient.get`** (cùng pattern đã có sẵn ở dòng 97–234 của chính file này) thay vì dựa vào fallback tĩnh. Có thể kiểm thử: parse response phân trang, lọc/slice đúng contract từ API response, fallback rỗng khi lỗi và `throwOnError: false`, rethrow khi `throwOnError: true`.
     - Nếu vẫn muốn giữ fixture mẫu cho test, đặt vào `frontend/src/services/__fixtures__/dictionaryFixtures.js` — Vite sẽ **không bao giờ** bundle file chỉ được import bởi `*.test.js`.
  3. Sửa luôn 2 caller đang lỗi cấu trúc dữ liệu (đã nêu ở Mục 2):
     - `frontend/src/components/kana/KanaExampleWords.jsx` (dòng 32–33):
       ```js
       const pageData = await dictionaryService.search({ q });
       const list = Array.isArray(pageData?.items) ? pageData.items : [];
       ```
     - `frontend/src/components/translation/TokenLookupDrawer.jsx` (dòng 38–40):
       ```js
       const pageData = await dictionaryService.search({ q: lookupTerm });
       const matches = Array.isArray(pageData?.items) ? pageData.items : [];
       ```
     - Cân nhắc truyền `{ throwOnError: true }` ở cả 2 nơi (đã có `try/catch` sẵn) hoặc giữ trả rỗng an toàn.

- **Phương án B (Chỉ dùng nếu thực sự cần chế độ demo offline không backend):**
  - Tách `FALLBACK_WORDS` + `localSearch`/`localSuggestions` sang `frontend/src/services/fallbackDictionary.js`.
  - Chỉ dynamic `await import('./fallbackDictionary.js')` bên trong `catch` khi **`import.meta.env.DEV || import.meta.env.VITE_ENABLE_OFFLINE_FALLBACK === 'true'`**. Nhờ vậy production mặc định không tải dữ liệu giả và không âm thầm che giấu sự cố API.

---

## 4. Thứ tự triển khai đề xuất (Giảm rủi ro)

| Giai đoạn | Phạm vi | Rủi ro | Ghi chú |
| :---: | --- | :---: | --- |
| **Phase 1** | Gỡ `@react-oauth/google` + `VITE_GOOGLE_CLIENT_ID`; dọn `I18nContext`, `src/i18n/`, `ThemeContext`, `tokens.css` (giữ `darkMode: 'class'`) | Rất thấp | Không ảnh hưởng hành vi runtime |
| **Phase 2** | Gỡ `FALLBACK_WORDS` khỏi `dictionaryService.js`, sửa 7 test trong `dictionaryService.test.js`, sửa bug `pageData.items` ở `KanaExampleWords.jsx` & `TokenLookupDrawer.jsx` | Thấp–Trung bình | Giảm ngay `~12.2 kB` minified (`~4.1 kB` gzip) và loại rủi ro dữ liệu giả |
| **Phase 3** | Tách `parseSvgStartPoint` sang `svgPathHelpers.js`, thêm `ErrorBoundary` 2 tầng, thêm `React.lazy` + `<Suspense>` ở `AppRouter.jsx` / `MainLayout.jsx` (+ `codeSplitting` nếu vẫn có chunk > `500 kB`) | Trung bình | Đòi hỏi kiểm thử điều hướng mọi route & lỗi tải chunk |
| **Phase 4 (Tùy chọn)** | Dọn thêm `framer-motion`, `lucide-react`, `ogl`, `ParticlesBackground.jsx`, `cn.js` (`clsx`, `tailwind-merge`) | Rất thấp | Làm sạch toàn diện `package.json` |

---

## 5. Lệnh kiểm tra & Tiêu chí nghiệm thu

- **Kiểm tra lint, unit test và build frontend:**
  ```powershell
  cd frontend; npm run lint; npm test; npm run build
  ```
- **Xác nhận đã gỡ dependency thừa:**
  ```powershell
  cd frontend; npm ls @react-oauth/google
  ```
  *(Kỳ vọng: rỗng / không có package nào được liệt kê.)*
- **Xác nhận tính hợp lệ Docker Compose (sau khi xóa `VITE_GOOGLE_CLIENT_ID` ở `frontend/Dockerfile` và `docker-compose.yml`):**
  ```powershell
  docker compose config -q
  ```
- **Tiêu chí nghiệm thu trên kết quả `vite build` (`frontend/dist/assets/`):**
  1. Không còn 1 file JS duy nhất `~762–774 kB`; sinh nhiều chunk theo route và không còn cảnh báo chunk `> 500 kB`.
  2. Dữ liệu `kanaData`/`kanaStrokes` chỉ nằm trong chunk của `/kana`, **không** xuất hiện trong entry bundle hay chunk của `/kanji`.
  3. Các chuỗi đặc trưng của `FALLBACK_WORDS` như `MỘC LẬU NHẬT`, `Ánh nắng lọt qua kẽ lá`, `shinsetsu` không còn xuất hiện trong `frontend/dist/assets/*.js`. *(Lưu ý: chuỗi `木漏れ日` vẫn còn là tên thương hiệu trong `Header.jsx` nên không dùng chuỗi đó làm dấu hiệu kiểm tra.)*
  4. Kiểm thử thủ công `ErrorBoundary`:
     - Ném thử lỗi render trong 1 trang con → `Header`/`Footer` vẫn còn, UI fallback hiển thị, chuyển sang menu khác tự reset về trạng thái bình thường.
     - Chặn tải 1 file chunk `.js` của route lazy bằng DevTools Network (Offline / Block request URL) → hiển thị thông báo lỗi tải phiên bản/mạng và nút `Tải lại trang` thay vì màn hình trắng.
  5. Toàn bộ test hiện có pass (`npm test`), đặc biệt `frontendSecurityConfig.test.js` (vẫn pass assertion `darkMode: 'class'`), `dictionaryService.test.js`, và `kanaHelpers.test.js`.

---

## 6. Kết quả đo lường thực tế sau Phase 1–3 (`npm run build`)

- **Tiến trình giảm initial JS bundle:**
  - Baseline (trước Phase 1): `index-7nLkbqDe.js` — **`761.80 kB`** (`gzip: 210.16 kB`), 1 file JS duy nhất (có cảnh báo `> 500 kB`).
  - Sau Phase 2 (gỡ `FALLBACK_WORDS`): `index-B9TEsPLQ.js` — **`747.48 kB`** (`gzip: 205.32 kB`, giảm `14.32 kB` / `4.84 kB` gzip).
  - Sau Phase 3 (`svgPathHelpers.js` + `ErrorBoundary` + `React.lazy` 14 route): **`index-DHYp0pq8.js` — `427.77 kB`** (`gzip: 132.70 kB`, giảm tổng **`334.03 kB` / `-43.8%` raw**, **`77.46 kB` / `-36.9%` gzip**). **Không còn cảnh báo chunk `> 500 kB`** (chưa cần thêm `build.rolldownOptions.output.codeSplitting`).
- **Các chunk chính sau tách route:**
  - `KanaPage-D2VEXzCz.js`: `107.43 kB` (`gzip: 35.07 kB`) — chứa **duy nhất** toàn bộ dữ liệu `kanaData`/`kanaStrokes` (đã xác nhận không lọt sang `index-*.js` hay `KanjiPage-*.js`).
  - `JlptLevelDetailPage-Dq2lYAaG.js`: `46.62 kB` (`gzip: 9.36 kB`).
  - `FlashcardStudyPage-DGjIIvoq.js`: `23.30 kB` • `TranslatePage-Bms8Tw3r.js`: `23.13 kB` • `DecksPage-B7GkGRt1.js`: `22.86 kB` • `KanjiPage-CEf8UTBz.js`: `20.77 kB` • `RegisterPage-DQTrGnK-.js`: `17.32 kB` • `PublicDecksPage-Bmxufydu.js`: `12.35 kB` • `PublicDeckDetailPage-B9-yVDlI.js`: `10.21 kB` • `StrokeWritingCanvas-1YcYxaxt.js`: `9.09 kB` • `JlptRoadmapOverviewPage-CbjKem-x.js`: `8.33 kB` • `ProfilePage-CmwWAKHT.js`: `8.31 kB` • `LoginPage-CBddjz91.js`: `7.65 kB` • `AdminUsersPage-DYAAtaLo.js`: `4.84 kB` • `SearchPage-Cv9iY8k4.js`: `2.02 kB`.
- **Kiểm tra tự động sau Phase 3:** `oxlint --deny-warnings` (`0` cảnh báo, `117` file) • `npm test` (`98/98` pass, `23` suite).
- **Kiểm thử trình duyệt `vite preview` (backend tắt):** Xác nhận `/` chỉ tải `index-DHYp0pq8.js`, không còn `FALLBACK_WORDS` khi API lỗi 502; `/kanji` tải riêng không kéo `KanaPage`; `/kana` hiển thị bình thường nét vẽ + chấm xanh đầu nét `1`; giả lập Offline khi mở `/register` kích hoạt `ErrorBoundary` hiện *"Không thể tải nội dung trang"* + nút *"Tải lại trang"* (Header/Footer giữ nguyên).
- **Kiểm thử trình duyệt `vite dev` + backend thật (`http://localhost:5173/`):** **6/6 PASS** (`/`, `/kana`, `/kanji`, `/translate`, `/jlpt-roadmap/N5` modal `元気`, `/community-decks` & `/login`), `31/31` request `/api/*` trả `200`, `0` console error/warning từ ứng dụng.
- **Tổng kết sau Phase 4 (dọn dependency & file stub còn lại):** Đã gỡ thêm `framer-motion`, `lucide-react`, `ogl`, `clsx`, `tailwind-merge` (tỉa `8` package, còn `130` package / `5` production deps: `axios`, `react`, `react-dom`, `react-router-dom`, `wanakana`, `0 vulnerabilities`), xóa `ParticlesBackground.jsx` (`src/components/canvas/`), `cn.js`, `cn.test.js`, và đồng bộ `README.md` + `frontend/README.md`. Kết quả cuối: `oxlint --deny-warnings` (`0` cảnh báo, `114` file) • `npm test` (`94/94` pass, `22` suite) • bundle `index-*.js` giữ nguyên `~427.77 kB` (không còn cảnh báo `> 500 kB`).

