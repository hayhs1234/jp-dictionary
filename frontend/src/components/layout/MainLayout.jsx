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
        <ErrorBoundary scope="route" resetKey={`${location.pathname}${location.search}`}>
          <Suspense fallback={<PageFallback />}>
            <Outlet />
          </Suspense>
        </ErrorBoundary>
      </main>
      <Footer />
    </div>
  );
}
