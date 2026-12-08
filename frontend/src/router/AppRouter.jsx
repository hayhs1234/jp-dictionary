import { Routes, Route } from 'react-router-dom';
import MainLayout from '../components/layout/MainLayout.jsx';
import HomePage from '../pages/HomePage.jsx';
import SearchPage from '../pages/SearchPage.jsx';
import TranslatePage from '../pages/TranslatePage.jsx';
import KanaPage from '../pages/KanaPage.jsx';
import KanjiPage from '../pages/KanjiPage.jsx';
import LoginPage from '../pages/LoginPage.jsx';
import RegisterPage from '../pages/RegisterPage.jsx';
import ProfilePage from '../pages/ProfilePage.jsx';
import DecksPage from '../pages/DecksPage.jsx';
import FlashcardStudyPage from '../pages/FlashcardStudyPage.jsx';
import PublicDecksPage from '../pages/PublicDecksPage.jsx';
import PublicDeckDetailPage from '../pages/PublicDeckDetailPage.jsx';
import AdminUsersPage from '../pages/AdminUsersPage.jsx';
import JlptLevelDetailPage from '../pages/JlptLevelDetailPage.jsx';
import JlptRoadmapOverviewPage from '../pages/JlptRoadmapOverviewPage.jsx';
import NotFoundPage from '../pages/NotFoundPage.jsx';
import ProtectedRoute from './ProtectedRoute.jsx';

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
        <Route path="community-decks" element={<PublicDecksPage />} />
        <Route path="community-decks/:deckId" element={<PublicDeckDetailPage />} />
        <Route path="login" element={<LoginPage />} />
        <Route path="register" element={<RegisterPage />} />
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
