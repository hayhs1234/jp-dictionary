# Rà Soát Hạ Tầng, Docker & CI (`infra-docker-ci-audit`)

**Trạng thái:** Đã hoàn thành rà soát — Chờ triển khai sửa lỗi  
**Cập nhật lần cuối:** 2026-12-16

> **Mục tiêu:** Ghi nhận chi tiết các lỗi cấu hình phát hiện trong hệ thống Nginx, Docker, Docker Compose, Spring Boot và GitHub Actions CI, kèm giải pháp khắc phục đồng bộ để hệ thống có thể build và chạy full-stack ổn định.

---

## Tổng quan các vấn đề phát hiện

| Hạng mục | Thành phần | Mức độ | Trạng thái |
| --- | --- | :---: | --- |
| `proxy_pass` cắt mất tiền tố `/api/` | `frontend/nginx.conf` | Nghiêm trọng (Blocking) | [x] Đã sửa |
| `HEALTHCHECK` sai đường dẫn `/actuator/health` | `backend/Dockerfile` | Nghiêm trọng (Blocking) | [x] Đã sửa |
| Thiếu service `backend` và `frontend` + cấu hình `prod` | `docker-compose.yml`, `.env.example` | Nghiêm trọng (Blocking) | [x] Đã sửa |
| Thiếu `.dockerignore` & bước smoke-test Docker/Compose trong CI | `backend/`, `frontend/`, `.github/workflows/ci.yml` | Trung bình / Vận hành | [x] Đã sửa |

---

## 1. Chi tiết kiểm tra từng vấn đề

### 1.1. `frontend/nginx.conf` cắt mất `/api/` khi `proxy_pass`

- **Hiện trạng:**
  Trong `frontend/nginx.conf` (dòng 26–27):
  ```nginx
  location /api/ {
      proxy_pass http://backend:8080/;
  ```
- **Nguyên nhân kỹ thuật:**
  - Do `proxy_pass` có dấu `/` ở cuối (`http://backend:8080/`), Nginx tự động thay thế phần khớp `location /api/` bằng `/` trước khi chuyển tiếp request tới `backend`. Ví dụ: `GET /api/dictionary/search` từ trình duyệt sẽ bị gửi thành `GET /dictionary/search` sang backend.
  - Trong khi đó, `backend/src/main/resources/application.yml` (dòng 31–34) cấu hình:
    ```yaml
    server:
      port: 8080
      servlet:
        context-path: /api
    ```
    Và các controller không lặp lại `/api` trong `@RequestMapping` (ví dụ `AuthController` dùng `@RequestMapping("/auth")`, `DictionaryController` dùng `@RequestMapping("/dictionary")`). Phía frontend (`frontend/src/services/api/axiosClient.js`) cũng cấu hình mặc định `BASE_URL` là `'/api'`.
- **Hậu quả:** Toàn bộ request API từ frontend đi qua Nginx đều sai đường dẫn và bị Spring Boot trả về `404`.
- **Khoảng trống kiểm thử:** `frontend/src/utils/frontendSecurityConfig.test.js` hiện chỉ kiểm tra 5 `add_header` bảo mật và CSP trong `nginx.conf`, chưa có assertion kiểm tra directive `proxy_pass`.

---

### 1.2. `backend/Dockerfile` sai path `HEALTHCHECK`

- **Hiện trạng:**
  Trong `backend/Dockerfile` (dòng 31–36):
  ```dockerfile
  ENV SPRING_PROFILES_ACTIVE=prod
  ...
  HEALTHCHECK --interval=30s --timeout=5s --start-period=30s --retries=3 \
    CMD wget --quiet --tries=1 --spider http://localhost:8080/actuator/health || exit 1
  ```
- **Nguyên nhân kỹ thuật:**
  - Do `server.servlet.context-path: /api` áp dụng cho toàn bộ servlet (và không tách `management.server.port` hay đổi `management.endpoints.web.base-path`), endpoint kiểm tra sức khỏe thực tế của Spring Boot Actuator nằm tại **`/api/actuator/health`**, không phải `/actuator/health`.
  - Ở tầng bảo mật và cấu hình:
    - `backend/src/main/java/com/jpdictionary/config/SecurityConfig.java` (dòng 49–56) đã `permitAll()` cho `/actuator/health` và `/actuator/info` (bên trong `context-path: /api`).
    - `backend/src/main/resources/application-prod.yml` (dòng 26–34) đã expose `health,info` với `show-details: when_authorized`.
- **Hậu quả:** `wget` gọi `http://localhost:8080/actuator/health` sẽ nhận `404`, khiến Docker Engine luôn đánh dấu container backend là **`unhealthy`**. Nếu `frontend` phụ thuộc `backend` với điều kiện `service_healthy`, container `frontend` sẽ không thể khởi động.

---

### 1.3. `docker-compose.yml` chưa có service `backend` và `frontend`

- **Hiện trạng:**
  `docker-compose.yml` hiện chỉ định nghĩa 3 service hạ tầng là `mysql` (`mysql:8.0`), `redis` (`redis:7-alpine`), `meilisearch` (`getmeili/meilisearch:v1.12`) cùng 2 volume (`mysql_data`, `meili_data`).
- **Các điểm kết nối bắt buộc phải xử lý đồng bộ khi thêm `backend` và `frontend`:**
  1. **Biến môi trường bắt buộc của profile `prod`:**
     `backend/Dockerfile` đặt mặc định `ENV SPRING_PROFILES_ACTIVE=prod`. File `backend/src/main/resources/application-prod.yml` yêu cầu các biến không có giá trị fallback như `${DB_HOST}`, `${DB_NAME}`, `${DB_USERNAME}`, `${DB_PASSWORD}`, cùng `JWT_SECRET` (>= 32 bytes) và `REDIS_PASSWORD` (vì `TOKEN_REVOCATION_STORE` và `RATE_LIMIT_STORE` đều mặc định dùng `redis`). Hiện file `.env.example` ở thư mục gốc mới chỉ có biến cho 3 service hạ tầng.
  2. **Rate limit bị gom chung IP khi đứng sau Nginx:**
     `application.yml` (dòng 121–125) đặt `RATE_LIMIT_TRUST_FORWARDED_HEADERS` mặc định là `false`. Khi chạy sau Nginx trong Docker Compose, cần bật `RATE_LIMIT_TRUST_FORWARDED_HEADERS=true`, đồng thời **ghi đè cứng** cả `X-Real-IP` lẫn `X-Forwarded-For` bằng `$remote_addr` ở Nginx và giới hạn nguồn proxy tin cậy qua `RATE_LIMIT_TRUSTED_PROXIES` (mặc định loopback + dải private RFC1918) để tránh bị giả mạo IP khi bypass rate limit.
  3. **Thiếu `healthcheck` cho `meilisearch`:**
     `mysql` và `redis` trong `docker-compose.yml` đã có `healthcheck`, nhưng `meilisearch` chưa có.
  4. **Biến môi trường `VITE_*` được nhúng lúc build image:**
     `frontend/Dockerfile` chạy `npm run build` trong stage `builder`. Các biến trong `frontend/.env.example` (`VITE_API_BASE_URL`, `VITE_GOOGLE_CLIENT_ID`, `VITE_APP_NAME`, `VITE_DEFAULT_LOCALE`) cần được khai báo qua `ARG`/`ENV` lúc build nếu muốn tùy biến từ Docker Compose (riêng `VITE_API_BASE_URL` trong `axiosClient.js` đã fallback mặc định `'/api'`).
  5. **Ràng buộc từ unit test bảo mật:**
     `backend/src/test/java/com/jpdictionary/config/ProfileSecurityConfigTest.java` (dòng 85–98) đọc trực tiếp file `docker-compose.yml` và kiểm tra:
     - Không được chứa fallback mật khẩu yếu `:-123456}`
     - Không được chứa `dev_meili_master_key_change_me`
     - Bắt buộc chứa `--requirepass` cho Redis

---

### 1.4. Các điểm cần cải thiện ở Docker build & CI (`.github/workflows/ci.yml`)

- **Thiếu `.dockerignore` cho `backend/` và `frontend/`:**
  - `frontend/Dockerfile` dùng `COPY . .` ở stage `builder`. Khi thiếu `.dockerignore`, Docker gửi toàn bộ `node_modules/`, `dist/`, `target/` vào build context gây chậm build, đồng thời có rủi ro mang file `.env` cục bộ (ví dụ hiện workspace đang có sẵn `backend/.env`) vào image build.
- **CI chưa kiểm tra tính hợp lệ của Compose, Nginx và runtime container:**
  - Job `docker-build` trong `.github/workflows/ci.yml` (dòng 191–244) mới dừng ở build image và quét Trivy.
  - CI chưa chạy `docker compose config -q`, chưa chạy kiểm tra cú pháp Nginx (`nginx -t`), và chưa smoke-test container để phát hiện `HEALTHCHECK` sai path hay lỗi reverse proxy.

---

## 2. Giải pháp khắc phục đề xuất

### 2.1. Sửa `frontend/nginx.conf` và bổ sung test chống tái diễn

1. Bỏ dấu `/` ở cuối `proxy_pass` trong `frontend/nginx.conf` để giữ nguyên tiền tố `/api/`:
   ```nginx
   location /api/ {
       proxy_pass http://backend:8080;
       proxy_http_version 1.1;
       proxy_set_header Upgrade $http_upgrade;
       proxy_set_header Connection 'upgrade';
       proxy_set_header Host $host;
       proxy_cache_bypass $http_upgrade;
       proxy_set_header X-Real-IP $remote_addr;
       # Ghi đè thay vì $proxy_add_x_forwarded_for vì Nginx đứng ngoài cùng (chống giả mạo X-Forwarded-For)
       proxy_set_header X-Forwarded-For $remote_addr;
       proxy_set_header X-Forwarded-Proto $scheme;
   }
   ```
2. Cập nhật `frontend/src/utils/frontendSecurityConfig.test.js`: bổ sung test xác nhận `nginx.conf` có `location /api/` với `proxy_pass http://backend:8080;` (không có `/` ở cuối).

---

### 2.2. Sửa `HEALTHCHECK` trong `backend/Dockerfile` (và cập nhật `frontend/Dockerfile` nếu dùng build args)

1. Cập nhật `HEALTHCHECK` trong `backend/Dockerfile` trỏ đúng vào `/api/actuator/health` (dùng `127.0.0.1` và nới `--start-period=45s` để đủ thời gian Spring Boot + Flyway + MySQL/Redis khởi tạo):
   ```dockerfile
   HEALTHCHECK --interval=30s --timeout=5s --start-period=45s --retries=3 \
     CMD wget --quiet --tries=1 --spider http://127.0.0.1:8080/api/actuator/health || exit 1
   ```
2. *(Tùy chọn cho Google OAuth / cấu hình build-time)* Thêm `ARG VITE_API_BASE_URL=/api` và `ARG VITE_GOOGLE_CLIENT_ID=` trước lệnh `RUN npm run build` trong `frontend/Dockerfile`.

---

### 2.3. Hoàn thiện `docker-compose.yml` và `.env.example` ở thư mục gốc

1. Bổ sung `healthcheck` cho service `meilisearch` (kiểm tra `http://127.0.0.1:7700/health`).
2. Thêm service `backend`:
   - Đặt tên service là `backend` (khớp với upstream `http://backend:8080` trong `frontend/nginx.conf`).
   - `build: ./backend`.
   - `depends_on`: chờ `mysql` và `redis` đạt `service_healthy` (và `meilisearch` nếu bật).
   - Truyền đầy đủ biến môi trường cho profile `prod`:
     - Database: `DB_HOST=mysql`, `DB_PORT=3306`, `DB_NAME=${DB_NAME:-japanese_learning_db}`, `DB_USERNAME=${DB_USERNAME:-root}`, `DB_PASSWORD=${DB_PASSWORD:?Set DB_PASSWORD in root .env}`
     - Redis: `REDIS_HOST=redis`, `REDIS_PORT=6379`, `REDIS_PASSWORD=${REDIS_PASSWORD:?Set REDIS_PASSWORD in root .env}`, `REDIS_HEALTH_ENABLED=true`
     - Security & Proxy: `JWT_SECRET=${JWT_SECRET:?Set JWT_SECRET in root .env}`, `RATE_LIMIT_TRUST_FORWARDED_HEADERS=true`, `CORS_ALLOWED_ORIGINS=${CORS_ALLOWED_ORIGINS:-}`
     - Search / Mail / Translation: `SEARCH_ENGINE=${SEARCH_ENGINE:-mysql}`, `MEILISEARCH_URL=http://meilisearch:7700`, `MEILISEARCH_API_KEY=${MEILISEARCH_API_KEY:?Set MEILISEARCH_API_KEY in root .env}`, `MAIL_*`, `TRANSLATION_*`
   - Không mở port `8080` ra `0.0.0.0` (chỉ giao tiếp nội bộ với `frontend`, hoặc chỉ bind `127.0.0.1:8080:8080` nếu cần debug cục bộ).
3. Thêm service `frontend`:
   - `build: ./frontend` (kèm `args` cho `VITE_*` nếu cần).
   - `ports: ["${FRONTEND_PORT:-80}:80"]`.
   - `depends_on: backend: condition: service_healthy`.
4. Cập nhật `.env.example` ở root bổ sung các biến còn thiếu (`DB_NAME`, `DB_USERNAME`, `JWT_SECRET`, `FRONTEND_PORT`, `SEARCH_ENGINE`, `CORS_ALLOWED_ORIGINS`, `MAIL_*`, `VITE_GOOGLE_CLIENT_ID`), tuyệt đối không đặt mật khẩu mặc định yếu để giữ đúng yêu cầu của `ProfileSecurityConfigTest`.

---

### 2.4. Bổ sung `.dockerignore` và tăng cường kiểm tra trong `.github/workflows/ci.yml`

1. Tạo `backend/.dockerignore` (loại `target/`, `.env`, `.env.*`, `.git/`, `*.log`) và `frontend/.dockerignore` (loại `node_modules/`, `dist/`, `.env`, `.env.*`, `.git/`).
2. Trong `.github/workflows/ci.yml`:
   - Thêm bước validate `docker compose config -q` (với biến môi trường mẫu trong CI) để đảm bảo `docker-compose.yml` không lỗi cú pháp hoặc thiếu biến.
   - Trong job `docker-build`:
     - Chạy kiểm tra cấu hình Nginx trong image frontend: `docker run --rm --entrypoint nginx jp-dictionary-frontend:${{ github.sha }} -t`.
     - Kiểm tra smoke-test cho image backend (hoặc chạy container `backend` với H2/test config hoặc service MySQL/Redis trong CI để xác nhận `/api/actuator/health` trả về `200 OK` và Docker `HEALTHCHECK` đạt trạng thái `healthy`).

---

## 3. Lệnh kiểm tra sau khi áp dụng bản vá

- **Kiểm tra Frontend & Nginx test:**
  ```powershell
  cd frontend; npm test; npm run lint; npm run build
  ```
- **Kiểm tra Backend & ProfileSecurityConfigTest:**
  ```powershell
  cd backend; .\mvnw.cmd checkstyle:check test
  ```
- **Kiểm tra cấu hình Compose & khởi chạy stack:**
  ```powershell
  docker compose config -q
  docker compose up -d --build
  docker compose ps
  ```
  *(Xác nhận `backend` đạt trạng thái `healthy`, và gọi thử `http://localhost/api/actuator/health` qua Nginx trả HTTP `200` với `{"status":"UP"}`.)*

