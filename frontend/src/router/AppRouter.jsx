import { lazy } from 'react';
import { Routes, Route } from 'react-router-dom';
import MainLayout from '../components/layout/MainLayout.jsx';
import HomePage from '../pages/HomePage.jsx';
import NotFoundPage from '../pages/NotFoundPage.jsx';
import ProtectedRoute from './ProtectedRoute.jsx';

const SearchPage = lazy(() => import('../pages/SearchPage.jsx'));
const TranslatePage = lazy(() => import('../pages/TranslatePage.jsx'));
const KanaPage = lazy(() => import('../pages/KanaPage.jsx'));
const KanjiPage = lazy(() => import('../pages/KanjiPage.jsx'));
const LoginPage = lazy(() => import('../pages/LoginPage.jsx'));
const RegisterPage = lazy(() => import('../pages/RegisterPage.jsx'));
const ForgotPasswordPage = lazy(() => import('../pages/ForgotPasswordPage.jsx'));
const ProfilePage = lazy(() => import('../pages/ProfilePage.jsx'));
const DecksPage = lazy(() => import('../pages/DecksPage.jsx'));
const FlashcardStudyPage = lazy(() => import('../pages/FlashcardStudyPage.jsx'));
const PublicDecksPage = lazy(() => import('../pages/PublicDecksPage.jsx'));
const PublicDeckDetailPage = lazy(() => import('../pages/PublicDeckDetailPage.jsx'));
const AdminUsersPage = lazy(() => import('../pages/AdminUsersPage.jsx'));
const FeedbackPage = lazy(() => import('../pages/FeedbackPage.jsx'));
const JlptLevelDetailPage = lazy(() => import('../pages/JlptLevelDetailPage.jsx'));
const JlptRoadmapOverviewPage = lazy(() => import('../pages/JlptRoadmapOverviewPage.jsx'));
const ShadowingLibraryPage = lazy(() => import('../pages/ShadowingLibraryPage.jsx'));
const ShadowingPracticePage = lazy(() => import('../pages/ShadowingPracticePage.jsx'));

export default function AppRouter() {
  return (
    <Routes>
      <Route path="/" element={<MainLayout />}>
        <Route index element={<HomePage />} />
        <Route path="search" element={<SearchPage />} />
        <Route path="translate" element={<TranslatePage />} />
        <Route path="kana" element={<KanaPage />} />
        <Route path="kanji" element={<KanjiPage />} />
        <Route path="jlpt-roadmap" element={<JlptRoadmapOverviewPage />} />
        <Route path="jlpt-roadmap/:level" element={<JlptLevelDetailPage />} />
        <Route path="shadowing" element={<ShadowingLibraryPage />} />
        <Route path="shadowing/:videoId" element={<ShadowingPracticePage />} />
        <Route path="community-decks" element={<PublicDecksPage />} />
        <Route path="community-decks/:deckId" element={<PublicDeckDetailPage />} />
        <Route path="login" element={<LoginPage />} />
        <Route path="register" element={<RegisterPage />} />
        <Route path="forgot-password" element={<ForgotPasswordPage />} />
        <Route
          path="profile"
          element={
            <ProtectedRoute>
              <ProfilePage />
            </ProtectedRoute>
          }
        />
        <Route
          path="decks"
          element={
            <ProtectedRoute>
              <DecksPage />
            </ProtectedRoute>
          }
        />
        <Route
          path="decks/:deckId/study"
          element={
            <ProtectedRoute>
              <FlashcardStudyPage />
            </ProtectedRoute>
          }
        />
        <Route
          path="feedback"
          element={
            <ProtectedRoute>
              <FeedbackPage />
            </ProtectedRoute>
          }
        />
        <Route
          path="admin"
          element={
            <ProtectedRoute allowedRoles={['ADMIN']}>
              <AdminUsersPage />
            </ProtectedRoute>
          }
        />
        <Route path="*" element={<NotFoundPage />} />
      </Route>
    </Routes>
  );
}
