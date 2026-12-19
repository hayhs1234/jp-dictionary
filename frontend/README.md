# JP Dictionary Frontend

Cấu trúc frontend chuẩn hóa cho dự án **JP Dictionary (Từ điển Tiếng Nhật Thông Minh)**, được xây dựng với hiệu năng cao, kiến trúc module rõ ràng và thiết kế thẩm mỹ cao (Aesthetic Glassmorphism & Japanese Lacquer Red/Sakura theme).

---

## 🛠️ Công Nghệ & Thư Viện Sử Dụng

1. **Nền tảng & Framework cốt lõi**:
   - `react` (^19.2.8) & `react-dom` (^19.2.8)
   - `vite` (^8.3.0) + `@vitejs/plugin-react` (^6.1.1)
   - JavaScript (ES Modules, JSX)
2. **Định tuyến (Routing)**:
   - `react-router-dom` (^7.18.4) với mô hình Layout & Protected Route
3. **Giao diện & Styling (UI / CSS)**:
   - Tailwind CSS `3.4.19` (build qua PostCSS/Vite, kèm plugins `@tailwindcss/forms`, `@tailwindcss/container-queries`)
   - Custom Styles (`src/styles/index.css`)
   - Google Fonts (`Inter`, `Plus Jakarta Sans`, `Noto Sans`, `Noto Sans JP`)
4. **Bộ Icon**:
   - Google Material Symbols Outlined (qua `src/components/common/Icon.jsx`)
5. **Quản lý trạng thái & Gọi API**:
   - `axios` (^1.20.0) - Interceptors tự động gắn JWT `Bearer` token & bóc tách `ApiResponse<T>` từ backend
   - React Context API: `AuthContext`
6. **Kiểm tra & Kiểm thử (Tooling & Testing)**:
   - `oxlint` (^1.81.0) - Rust-based linter siêu tốc
   - Node.js Native Test Runner (`node --test`)

---

## 📁 Cấu Trúc Thư Mục Chuẩn

```
frontend/
├── .env.example              # Mẫu biến môi trường
├── .env                      # Cấu hình biến môi trường cục bộ
├── .gitignore                # Danh sách file bỏ qua khi commit Git
├── index.html                # HTML entry, tải Google Fonts & Material Symbols
├── package.json              # Khai báo dependency và scripts
├── vite.config.js            # Cấu hình Vite, alias '@', proxy sang Spring Boot :8080/api
└── src/
    ├── assets/               # Hình ảnh, logo, icons tĩnh
    ├── components/
    │   ├── auth/             # Component xác thực (AuthModal)
    │   ├── common/           # UI Reusable (Button, Input, Badge, Modal, Icon, ErrorBoundary, PageFallback)
    │   ├── dictionary/       # UI Từ điển (SearchBar, WordCard, KanjiCard)
    │   └── layout/           # Layout cố định (Header, Footer, MainLayout)
    ├── contexts/             # React Contexts (AuthContext)
    ├── pages/                # Các trang chính
    │   ├── HomePage.jsx      # Trang chủ với tra cứu nhanh & thẻ nổi bật
    │   ├── SearchPage.jsx    # Trang kết quả tìm kiếm đa năng
    │   ├── KanjiPage.jsx     # Trang tra cứu Hán tự theo cấp độ JLPT
    │   ├── ProfilePage.jsx   # Trang tài khoản cá nhân & từ đã lưu
    │   └── NotFoundPage.jsx  # Trang 404 phong cách Nhật Bản
    ├── router/
    │   ├── AppRouter.jsx     # Định tuyến ứng dụng React Router v7
    │   └── ProtectedRoute.jsx# Bảo vệ route yêu cầu đăng nhập
    ├── services/
    │   ├── api/
    │   │   └── axiosClient.js# Axios instance + JWT Interceptor + Auto ApiResponse unwrapper
    │   ├── authService.js    # API Đăng nhập, Đăng ký (OTP), Đăng xuất
    │   └── dictionaryService.js # API Tra từ vựng & Hán tự
    ├── styles/
    │   └── index.css         # Glassmorphism utilities & global reset
    ├── utils/
    │   ├── storage.js        # Safe LocalStorage wrapper
    │   └── token.js          # Quản lý JWT token & user profile
    ├── App.jsx               # Root Provider Wrapper
    └── main.jsx              # React 19 Entry Point
```

---

## 🚀 Hướng Dẫn Chạy Dự Án

### 1. Cài đặt thư viện
```bash
cd frontend
npm install
```

### 2. Chạy môi trường phát triển (Dev Server)
```bash
npm run dev
```
Truy cập tại: `http://localhost:5173`

> Lưu ý: Vite đã được cấu hình proxy `/api` tự động chuyển tiếp đến backend Spring Boot tại `http://localhost:8080/api`.

### 3. Kiểm tra mã nguồn (Oxlint)
```bash
npm run lint
```

### 4. Chạy Unit Tests (Node.js Native Test Runner)
```bash
npm test
```

### 5. Đóng gói sản phẩm (Production Build)
```bash
npm run build
```
