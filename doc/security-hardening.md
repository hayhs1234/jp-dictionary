# Tăng cường bảo mật hệ thống (`security-hardening`)

**Trạng thái:** Hoàn thành toàn bộ (`P0`, `P1`, `P2`, `P3`)  
**Cập nhật lần cuối:** 2026-12-16

> **Mục tiêu:** Theo dõi tiến trình khắc phục các lỗ hổng và điểm yếu bảo mật được phát hiện ở Backend (Spring Boot), Frontend (React/Vite), Nginx/Docker và scripts theo thứ tự ưu tiên từ `P0` (khẩn cấp) đến `P3` (vệ sinh vận hành).

---

## Tổng quan tiến độ

| Mức độ | Tổng số hạng mục | Đã hoàn thành |
| --- | :---: | :---: |
| **P0 — Khẩn cấp (Critical / Blocking Prod)** | 3 | 3 |
| **P1 — Ưu tiên cao (High)** | 2 | 2 |
| **P2 — Trung bình (Medium)** | 5 | 5 |
| **P3 — Thấp / Vận hành (Low)** | 2 | 2 |

---

## 1. Ưu tiên P0 — Khắc phục khẩn cấp trước khi triển khai

- [x] **P0.1 — Loại bỏ JWT Secret hardcode & ép kiểm tra độ mạnh khóa**
  - **Vấn đề:** `app.jwt.secret` đang bị gán cứng giá trị hex trong `backend/src/main/resources/application.yml` (không đọc biến môi trường), giúp bất kỳ ai có mã nguồn hoặc file `.jar` tự ký JWT (kể cả `ROLE_ADMIN`).
  - **File đã sửa:**
    - `backend/src/main/resources/application.yml` (đổi sang `${JWT_SECRET:}`)
    - `backend/src/test/resources/application-test.yml` (bổ sung secret riêng cho profile `test`)
    - `backend/src/main/java/com/jpdictionary/auth/security/JwtService.java` (validate fail-fast khi khởi tạo & cache `SecretKey`)
    - `backend/src/test/java/com/jpdictionary/auth/security/JwtServiceTest.java` (thêm unit/context tests kiểm tra thiếu/yếu secret)
    - `backend/.env.example` (bổ sung mẫu `JWT_SECRET=`)
  - **Kết quả kiểm tra:** `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 211/211 tests pass.

- [x] **P0.2 — Tách profile `dev` khỏi mặc định & loại bỏ thông tin xác thực yếu mặc định**
  - **Vấn đề:** `application.yml` đặt `spring.profiles.active: dev`, khiến môi trường chạy mặc định tự seed tài khoản `komorebi_admin`/`Admin@123`, bật log SQL `TRACE`, tắt TLS MySQL (`useSSL=false`) và dùng mật khẩu DB mặc định `123456`. `docker-compose.yml` cũng fallback mật khẩu yếu cho MySQL/Meilisearch và không đặt mật khẩu cho Redis.
  - **File đã sửa / tạo mới:**
    - `backend/src/main/resources/application.yml` (xóa `spring.profiles.active: dev`, thêm `spring.data.redis.host/port/password`)
    - `backend/src/main/resources/application-prod.yml` *(tạo mới — `sslMode=REQUIRED`, tắt `show-sql`, tắt `baseline-on-migrate`, log `WARN`, không đặt mật khẩu fallback)*
    - `backend/src/main/resources/application-dev.yml` (bỏ fallback `123456` khỏi `DB_PASSWORD`, thêm `app.auth.demo-users.enabled`)
    - `backend/src/main/java/com/jpdictionary/auth/config/AuthDemoDataInitializer.java` (thêm `@ConditionalOnProperty` kết hợp `@Profile("dev")`)
    - `docker-compose.yml` (yêu cầu bắt buộc `DB_PASSWORD`, `REDIS_PASSWORD` với `--requirepass` + `REDISCLI_AUTH`, `MEILISEARCH_API_KEY`, bind port `127.0.0.1`)
    - `backend/Dockerfile` (đặt `ENV SPRING_PROFILES_ACTIVE=prod`)
    - `backend/.env.example`, `.env.example`, `.gitignore`
    - `backend/src/test/java/com/jpdictionary/config/ProfileSecurityConfigTest.java` (4 tests xác minh cấu hình profile & secrets)
  - **Kết quả kiểm tra:** `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 215/215 tests pass; `docker compose config -q` → exit 0.

- [x] **P0.3 — Lưu trữ thu hồi JWT trên Redis thay cho `ConcurrentHashMap` trong RAM**
  - **Vấn đề:** `TokenRevocationService` đang lưu token đã logout trong `ConcurrentHashMap`. Khi restart server hoặc chạy nhiều instance, token đã logout (hạn 24h) vẫn dùng lại được; ngoài ra map chỉ dọn khi `size() > 1000`.
  - **File đã sửa / tạo mới:**
    - `backend/src/main/java/com/jpdictionary/auth/security/JwtProperties.java` (thêm nested `Revocation` config: `store`, `keyPrefix`, `memoryMaxEntries`)
    - `backend/src/main/java/com/jpdictionary/auth/security/TokenRevocationService.java` (hỗ trợ Redis qua `StringRedisTemplate` với key `auth:revoked:<sha256>` + TTL theo `expiresAt`, fail-fast nếu thiếu bean Redis khi cấu hình `redis`; fallback Caffeine cache có giới hạn `maximumSize` & `Expiry` khi chạy mode `memory`)
    - `backend/src/main/resources/application.yml`, `application-prod.yml` (mặc định `store: ${TOKEN_REVOCATION_STORE:redis}`)
    - `backend/src/main/resources/application-dev.yml` (mặc định `store: ${TOKEN_REVOCATION_STORE:memory}`), `backend/src/test/resources/application-test.yml` (`store: memory`)
    - `backend/.env.example` (bổ sung `TOKEN_REVOCATION_STORE=memory`)
    - `backend/src/test/java/com/jpdictionary/auth/security/TokenRevocationServiceTest.java` (4 unit tests cho Redis & Caffeine)
    - `backend/src/test/java/com/jpdictionary/config/ProfileSecurityConfigTest.java` (xác minh cấu hình `redis` mặc định ở `application-prod.yml`)
  - **Ghi chú mở rộng sau:** `token_version` trên bảng `users` giữ lại cho pha sau khi bổ sung chức năng đổi mật khẩu hoặc khóa/thu hồi phiên từ màn hình Admin.
  - **Kết quả kiểm tra:** `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 219/219 tests pass.

---

## 2. Ưu tiên P1 — Bảo vệ bề mặt công khai & chống lạm dụng (High)

- [x] **P1.1 — Áp dụng Rate Limiting cho `/auth/**`, `/translate/**` và `/dictionary/kanji/**`**
  - **Vấn đề:** `POST /api/translate` mở công khai không giới hạn tần suất (dễ cạn quota Google Cloud Translation / bị Google Free chặn IP / quá tải Kuromoji); `POST /api/auth/login` không chống brute-force; `POST /api/auth/register` có thể bị lợi dụng spam OTP theo nhiều email; `/dictionary/kanji/{character}` gọi ra `kanjiapi.dev` không giới hạn.
  - **File đã sửa / tạo mới:**
    - `backend/src/main/java/com/jpdictionary/config/RateLimitProperties.java`, `RateLimitService.java` *(tạo mới — fixed-window atomic Lua script trên Redis + fallback Caffeine cache giới hạn kích thước cho `memory`)*
    - `backend/src/main/java/com/jpdictionary/config/RateLimitFilter.java` *(tạo mới — `OncePerRequestFilter` trả `429` + `Retry-After` + `X-RateLimit-*`, chống giả mạo IP mặc định qua `trust-forwarded-headers: false`)*
    - `backend/src/main/java/com/jpdictionary/config/SecurityConfig.java` (gắn sau `JwtAuthenticationFilter` + `FilterRegistrationBean` tắt auto-register)
    - `backend/src/main/java/com/jpdictionary/auth/service/impl/AuthServiceImpl.java` (chặn brute-force theo tài khoản sau 5 lần sai/5 phút, tự reset khi đăng nhập đúng)
    - `backend/src/main/java/com/jpdictionary/dictionary/service/external/KanjiExternalApiService.java` (giới hạn quota outbound gọi `kanjiapi.dev`)
    - `backend/src/main/java/com/jpdictionary/translation/service/impl/TranslationServiceImpl.java` (`getStatus()` phản ánh `rateLimited` theo cấu hình)
    - `application.yml`, `application-prod.yml`, `application-dev.yml`, `application-test.yml`, `backend/.env.example`
    - Tests: `RateLimitServiceTest.java`, `RateLimitSecurityIntegrationTest.java`, cập nhật `AuthServiceImplTest.java`, `KanjiExternalApiServiceTest.java`, `TranslationServiceImplTest.java`
  - **Kết quả kiểm tra:** `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 228/228 tests pass.
  - **Cập nhật chống giả mạo `X-Forwarded-For` (2026-12-24):**
    - **Nguyên nhân:** `frontend/nginx.conf` dùng `$proxy_add_x_forwarded_for` trong khi `RateLimitFilter` ưu tiên đọc IP ngoài cùng bên trái của `X-Forwarded-For`, không kiểm chứng nguồn proxy tin cậy và không validate/chuẩn hóa IP.
    - **Bản vá 2 lớp:**
      - `frontend/nginx.conf`: ghi đè `proxy_set_header X-Forwarded-For $remote_addr;` (giữ `X-Real-IP $remote_addr;`) vì Nginx đứng ngoài cùng.
      - `backend/src/main/java/com/jpdictionary/config/ClientIpResolver.java` *(tạo mới)* + `RateLimitProperties.java` + `RateLimitFilter.java` + `application.yml`: thêm `app.rate-limit.trusted-proxies` (`RATE_LIMIT_TRUSTED_PROXIES`, mặc định loopback + RFC1918, fail-fast khi CIDR sai); chỉ tin header khi `trust-forwarded-headers=true` và `remoteAddr` thuộc `trusted-proxies`; ưu tiên `X-Real-IP` cuối cùng, fallback `X-Forwarded-For` phải→trái (dừng ngay tại token rác); parse literal không gọi DNS, unwrap `::ffff:x.x.x.x` về IPv4 và gom nhóm IPv6 theo `/64`.
      - `docker-compose.yml`, `.env.example`, `.github/workflows/ci.yml`: truyền `RATE_LIMIT_TRUSTED_PROXIES` và thêm smoke-test xoay vòng `X-Forwarded-For` qua Nginx phải trả `429` ở lần thử thứ 11 (`login_ip` = 10/60s).
      - Tests: `ClientIpResolverTest.java`, `RateLimitTrustedProxyIntegrationTest.java`, cập nhật `ProfileSecurityConfigTest.java` và `frontend/src/utils/frontendSecurityConfig.test.js`.
    - **Kết quả kiểm tra:** Backend `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 306/306 tests pass; Frontend `npm test` (101/101 pass), `npm run lint` (0 warnings/errors), `npm run build` thành công; `docker compose config -q` → OK.

- [x] **P1.2 — Khắc phục Race Condition khi kiểm tra & đếm số lần sai OTP**
  - **Vấn đề:** `RegistrationServiceImpl.verifyOtpAndCreateUser` đọc `PendingRegistration` và tăng `attemptCount` không có khóa ghi DB, khiến nhiều request gửi đồng thời có thể vượt quá giới hạn `maxAttempts = 5`.
  - **File đã sửa:**
    - `backend/src/main/java/com/jpdictionary/auth/repository/PendingRegistrationRepository.java` (thêm `findByEmailForUpdate` với `@Lock(LockModeType.PESSIMISTIC_WRITE)` trên `p.email = :email` dùng unique index `uk_pending_reg_email`)
    - `backend/src/main/java/com/jpdictionary/auth/service/impl/RegistrationServiceImpl.java` (chuyển `requestRegistrationOtp`, `resendOtp`, `verifyOtpAndCreateUser` sang `findByEmailForUpdate`)
    - `backend/src/test/java/com/jpdictionary/auth/service/impl/RegistrationServiceImplTest.java` & `AuthSecurityIntegrationTest.java` (thêm test xác nhận `@Lock(PESSIMISTIC_WRITE)` và kịch bản 10 luồng OTP sai đồng thời không vượt quá `maxAttempts = 5`)
  - **Kết quả kiểm tra:** `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 230/230 tests pass.

---

## 3. Ưu tiên P2 — Phòng thủ chiều sâu & cấu hình an toàn (Medium)

- [x] **P2.1 — Hạn chế Swagger/OpenAPI và `/actuator/metrics` trên môi trường Production**
  - **Vấn đề:** `/v3/api-docs/**` và `/swagger-ui/**` đang `permitAll()` và bật mặc định; `/actuator/metrics` cho phép mọi user đã đăng nhập (`ROLE_USER`) truy cập.
  - **File đã sửa:**
    - `backend/src/main/java/com/jpdictionary/config/SecurityConfig.java` (khóa `/actuator/**` ngoài `health`/`info` về `hasRole("ADMIN")`; khóa `/v3/api-docs/**`, `/swagger-ui/**`, `/swagger-ui.html` về `hasRole("ADMIN")` trừ khi `app.security.public-swagger=true`)
    - `backend/src/main/resources/application.yml` (tắt `springdoc.*` và `public-swagger` mặc định; thêm `management.endpoint.health.roles: ADMIN`)
    - `backend/src/main/resources/application-prod.yml` (tắt cứng `springdoc.*`, `public-swagger: false`, thu hẹp `management.endpoints.web.exposure.include: health,info`, `health.roles: ADMIN`)
    - `backend/src/main/resources/application-dev.yml` (bật `springdoc.*` và `public-swagger` cho dev local)
    - `backend/src/test/java/com/jpdictionary/auth/AuthSecurityIntegrationTest.java` & `ProfileSecurityConfigTest.java` (kiểm tra `401`/`403`/`200` cho Actuator & Swagger và xác minh cấu hình YAML)
  - **Kết quả kiểm tra:** `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 231/231 tests pass.

- [x] **P2.2 — Che thông tin lỗi nội bộ & bảo vệ API Key Google Translation khỏi log**
  - **Vấn đề:** `GlobalExceptionHandler` trả `ex.getMessage()` cho lỗi 500 và `AuthenticationException`; `GoogleTranslationProvider` truyền API key qua query param `?key=...` và ghi `ex.getMessage()` vào log khi lỗi.
  - **File đã sửa:**
    - `backend/src/main/java/com/jpdictionary/common/exception/GlobalExceptionHandler.java` (thêm `@Slf4j`; log chi tiết ở server và trả thông báo chung cho `AuthenticationException` / `Exception`)
    - `backend/src/main/java/com/jpdictionary/translation/provider/GoogleTranslationProvider.java` (chuyển Cloud Translation v2 API key sang HTTP header `X-goog-api-key` và che API key / `?key=...` trong log qua `sanitizeErrorMessage`)
    - `backend/src/test/java/com/jpdictionary/common/exception/GlobalExceptionHandlerTest.java` & `GoogleTranslationProviderTest.java` (kiểm tra che lỗi nội bộ 401/500, gửi header `X-goog-api-key`, và kiểm chứng API key bị redact trong log)
  - **Kết quả kiểm tra:** `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 235/235 tests pass.

- [x] **P2.3 — Externalize & siết chặt cấu hình CORS**
  - **Vấn đề:** `CorsConfig` hardcode `http://localhost:*`, `http://127.0.0.1:*`, `allowedHeaders("*")` và `allowCredentials(true)`.
  - **File đã sửa:**
    - `backend/src/main/java/com/jpdictionary/config/CorsProperties.java` & `CorsConfig.java` (externalize cấu hình qua `app.cors.*`; mặc định origin rỗng = từ chối cross-origin; lọc phần tử trắng; fail-fast nếu dùng `"*"` khi bật credentials; giới hạn `allowedHeaders` ở `Authorization`, `Content-Type`, `Accept`, `Origin`, `X-Requested-With`)
    - `backend/src/main/resources/application.yml` & `application-prod.yml` (đọc từ `${CORS_ALLOWED_ORIGINS:}`)
    - `backend/src/main/resources/application-dev.yml` (chỉ mở `${CORS_ALLOWED_ORIGINS:http://localhost:5173,http://127.0.0.1:5173}`, bỏ wildcard port)
    - `backend/.env.example` & `backend/src/test/resources/application-test.yml` (mẫu cấu hình `CORS_ALLOWED_ORIGINS` và cấu hình test)
    - `backend/src/test/java/com/jpdictionary/config/CorsConfigTest.java`, `ProfileSecurityConfigTest.java` & `AuthSecurityIntegrationTest.java` (unit test policy/sanitize/wildcard-guard, kiểm tra YAML các profile, và kiểm thử preflight MockMvc)
  - **Kết quả kiểm tra:** `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 240/240 tests pass.

- [x] **P2.4 — Loại bỏ CDN script không có SRI & bổ sung Security Headers trên Frontend/Nginx**
  - **Vấn đề:** `frontend/index.html` tải runtime `https://cdn.tailwindcss.com` không có SRI và không có CSP; `frontend/nginx.conf` thiếu toàn bộ HTTP security headers; JWT lưu trong `localStorage`.
  - **File đã sửa:**
    - `frontend/package.json` & `frontend/package-lock.json` (cài `tailwindcss@^3.4.17`, `postcss`, `autoprefixer`, `@tailwindcss/forms`, `@tailwindcss/container-queries` vào `devDependencies`)
    - `frontend/tailwind.config.js` & `frontend/postcss.config.js` (chuyển toàn bộ theme tokens, `darkMode: 'class'`, fonts, plugins từ `<script id="tailwind-config">` sang build step nội bộ)
    - `frontend/src/styles/index.css` & `frontend/index.html` (thêm `@tailwind base/components/utilities`, xóa CDN script & inline `tailwind-config`)
    - `frontend/nginx.conf` (bật `server_tokens off;`, `X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, `Permissions-Policy`, `Content-Security-Policy` ở block `server`, kèm ghi chú HSTS khi chạy HTTPS)
    - `frontend/src/utils/frontendSecurityConfig.test.js` (kiểm tra tự động `index.html`, `index.css`, `tailwind.config.js`, `nginx.conf`)
  - **Lưu ý phạm vi:** Di chuyển JWT khỏi `localStorage` sang `HttpOnly` cookie yêu cầu thiết kế lại Auth + CSRF riêng nên không nằm trong phạm vi bản vá P2.4 này.
  - **Cập nhật ngoại lệ Shadowing (CSP & Permissions-Policy):**
    - **Lý do:** Các header P2.4 ban đầu chặn hoàn toàn tính năng Shadowing trên production (YouTube IFrame API, `<iframe>` video, thumbnail `i.ytimg.com`, ghi âm micro và phát lại `blob:` audio). Do ứng dụng là React SPA (điều hướng client-side sang `/shadowing/:id` không gửi HTTP request mới lên Nginx), ngoại lệ được đặt ở cấp `server` trong `frontend/nginx.conf` và giữ nguyên tổng số `add_header` = 5.
    - **Thay đổi tối thiểu (least privilege):**
      - `Permissions-Policy`: đổi `microphone=()` → `microphone=(self)` (giữ nguyên `geolocation=()`, `camera=()`).
      - `Content-Security-Policy`: mở thêm `script-src` (`https://www.youtube.com`, `https://s.ytimg.com`), `img-src` (`https://i.ytimg.com`), `media-src` (`'self' blob:`), `frame-src` (`https://www.youtube.com`).
    - **Bảo vệ giữ nguyên:** `X-Frame-Options: DENY`, `frame-ancestors 'none'`, `object-src 'none'`, `base-uri 'self'`, `form-action 'self'`, không dùng `'unsafe-inline'`/`'unsafe-eval'` hay wildcard `*` trong `script-src`.
    - **Kiểm chứng & follow-up:** `frontend/src/utils/frontendSecurityConfig.test.js` đã parse trực tiếp từng directive CSP để khóa hồi quy. Lưu ý vận hành: `getUserMedia` trên môi trường production (khác `localhost`) yêu cầu HTTPS (đồng thời bật dòng HSTS khi terminate TLS). Hai điểm nghẽn vận hành ngoài phạm vi CSP (`client_max_body_size` cho file phụ đề 2 MB và `proxy_read_timeout` cho dịch phụ đề video dài) được theo dõi riêng.
  - **Kết quả kiểm tra:** `npm test` (94/94 pass), `npm run lint` (`oxlint --deny-warnings`: 0 warnings, 0 errors), `npm run build` (`vite build` thành công, bundle CSS `dist/assets/index-CXTLZd64.css` `45.06 kB`, `dist/index.html` không còn CDN/inline script).

- [x] **P2.5 — Bổ sung giới hạn kích thước đầu vào, xác thực `itemId` & phân trang Admin**
  - **Vấn đề:** `SubmitJlptQuizRequest.answers` chưa giới hạn số phần tử; `UpdateItemProgressRequest.itemId` thiếu `@Positive` và chưa kiểm tra tồn tại ở DB; `AdminUserController.listUsers()` trả toàn bộ bảng `users` không phân trang.
  - **File đã sửa:**
    - `backend/src/main/java/com/jpdictionary/jlpt/dto/SubmitJlptQuizRequest.java` & `JlptQuizAnswerItemRequest.java` (thêm `@Size(max = 50)` cho `answers`, `@Size(max = 100)` cho `questionKey`, `@Size(max = 500)` cho `selectedAnswer`)
    - `backend/src/main/java/com/jpdictionary/jlpt/dto/UpdateItemProgressRequest.java`, `JlptTopicVocabItemRepository.java`, `JlptTopicKanjiItemRepository.java` & `JlptRoadmapServiceImpl.java` (thêm `@Positive` cho `itemId` và kiểm tra tồn tại thực tế theo `VOCAB` / `KANJI` / `GRAMMAR` trước khi cập nhật/reset tiến độ)
    - `backend/src/main/java/com/jpdictionary/auth/dto/AdminUserPageDto.java`, `AuthService.java`, `AuthServiceImpl.java` & `AdminUserController.java` (phân trang `GET /api/admin/users?page=0&size=20` theo schema `{ items, page, size, totalItems, totalPages }`, giới hạn tối đa `50` bản ghi/trang)
    - `frontend/src/services/authService.js` & `frontend/src/pages/AdminUsersPage.jsx` (truyền `page`/`size` và bổ sung giao diện phân trang Trước/Sau)
    - `backend/src/test/...` (`JlptRoadmapServiceImplTest`, `JlptRoadmapSecurityIntegrationTest`, `AuthServiceImplTest`, `AuthSecurityIntegrationTest`) & `frontend/src/services/authService.test.js`
  - **Kết quả kiểm tra:** Backend `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 242/242 tests pass; Frontend `npm test` (94/94 pass), `npm run lint` (0 warnings/errors), `npm run build` thành công.

---

## 4. Ưu tiên P3 — Cải thiện vận hành & vệ sinh mã nguồn (Low)

- [x] **P3.1 — Hạn chế Account Enumeration ở luồng đăng ký / gửi lại OTP**
  - **Vấn đề:** `POST /api/auth/register/resend-otp` trả về `400` (`"Không tìm thấy yêu cầu đăng ký..."`) khi email không có phiên chờ và `409` (`"Email này đã được đăng ký tài khoản"`) khi đã có tài khoản, cho phép rà soát trạng thái email; `POST /api/auth/register/verify-otp` cũng trả thông báo phân biệt rõ việc thiếu phiên chờ.
  - **File đã sửa:**
    - `backend/src/main/java/com/jpdictionary/auth/service/impl/RegistrationServiceImpl.java` (trong `resendOtp`, trả về `OtpDispatchResponse` đồng nhất `200 OK` không gửi email/không ghi DB khi email đã tồn tại trong `users` hoặc không có `PendingRegistration`, giữ nguyên cooldown/maxResends cho phiên hợp lệ; trong `verifyOtpAndCreateUser`, chuẩn hóa thông báo thiếu phiên sang thông điệp trung tính `"Mã OTP không hợp lệ hoặc phiên xác thực đã hết hạn. Vui lòng thử lại hoặc đăng ký lại."`; giữ nguyên `409` trên `POST /auth/register` để bảo toàn UX báo trùng username/email)
    - `backend/src/main/java/com/jpdictionary/auth/controller/AuthController.java` (chuẩn hóa thông điệp trả về ở `/auth/register/resend-otp` thành `"Nếu email hợp lệ và đang chờ xác thực, mã OTP mới đã được gửi đến email của bạn"`)
    - `frontend/src/pages/RegisterPage.jsx` (đồng bộ thông báo trung tính khi gửi lại OTP)
    - `backend/src/test/java/com/jpdictionary/auth/service/impl/RegistrationServiceImplTest.java` & `AuthSecurityIntegrationTest.java` (bổ sung unit test & MockMvc test kiểm chứng response `200` đồng nhất ở `resend-otp` và thông báo trung tính ở `verify-otp`)
  - **Kết quả kiểm tra:** Backend `.\mvnw.cmd checkstyle:check test` → 0 Checkstyle violations, 245/245 tests pass; Frontend `npm test` (94/94 pass), `npm run lint` (`oxlint --deny-warnings`: 0 warnings, 0 errors), `npm run build` thành công.

- [x] **P3.2 — Cứng hóa Python scripts & `.gitignore` phía Frontend**
  - **Vấn đề:** `scripts/convert_jmdict.py` dùng trực tiếp `xml.etree.ElementTree` khi parse XML; `scripts/import_dictionary.py` và `scripts/import_vocab_supplement.py` đặt mật khẩu mặc định yếu (`root`, `123456`) và khuyến khích truyền `--password` qua dòng lệnh; `frontend/.gitignore` chưa loại trừ `.env` và `.env.*`.
  - **File đã sửa:**
    - `scripts/convert_jmdict.py` (ưu tiên `defusedxml.ElementTree.iterparse` với `forbid_external=True` khi parse XML, giữ entity nội bộ của JMdict; fallback sang `xml.etree.ElementTree` kèm `RuntimeWarning` nếu chưa cài `defusedxml`)
    - `scripts/import_dictionary.py` & `scripts/import_vocab_supplement.py` (bỏ default yếu `"root"` / `"123456"`, bổ sung helper `resolve_db_password` ưu tiên `--password` → `DB_PASSWORD` → `getpass.getpass()` chỉ khi chạy `--direct`, cập nhật hướng dẫn CLI)
    - `scripts/tests/test_jmdict_pipeline.py` (bổ sung 6 tests kiểm tra `defusedxml` / fallback warning, thứ tự ưu tiên `DB_PASSWORD` / `getpass.getpass()` và chế độ không `--direct`)
    - `frontend/.gitignore` (thêm `.env`, `.env.*`, `!.env.example`) & `frontend/src/utils/frontendSecurityConfig.test.js` (thêm test kiểm tra `.gitignore`)
  - **Lưu ý vận hành:** Đã chạy `git rm --cached frontend/.env` để gỡ `frontend/.env` khỏi Git index (vẫn giữ file cục bộ trên máy và được `frontend/.gitignore` bỏ qua).
  - **Kết quả kiểm tra:** Python `python -m unittest discover -s scripts/tests -v` → 12/12 tests pass; Frontend `npm test` (95/95 pass), `npm run lint` (`oxlint --deny-warnings`: 0 warnings, 0 errors), `npm run build` thành công, `npm audit --audit-level=high` → 0 vulnerabilities.

---

## 5. Lệnh kiểm tra sau mỗi đợt sửa

- **Backend:**
  ```powershell
  cd backend; .\mvnw.cmd checkstyle:check test
  ```
- **Frontend:**
  ```powershell
  cd frontend; npm test; npm run lint; npm run build; npm audit --audit-level=high
  ```
- **Kiểm tra cấu hình bảo mật nhanh:**
  - Chạy backend với profile `prod` giả lập không có `JWT_SECRET` → phải từ chối khởi động.
  - Thử gửi > ngưỡng rate limit tới `/api/auth/login` và `/api/translate` → phải trả `429`.
  - Đăng xuất (`/api/auth/logout`) rồi dùng lại token cũ → phải trả `401`.

