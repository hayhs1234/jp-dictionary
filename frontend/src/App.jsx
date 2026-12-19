import { BrowserRouter } from 'react-router-dom';
import ErrorBoundary from './components/common/ErrorBoundary.jsx';
import { AuthProvider } from './contexts/AuthContext.jsx';
import AppRouter from './router/AppRouter.jsx';

export default function App() {
  return (
    <ErrorBoundary scope="root">
      <BrowserRouter>
        <AuthProvider>
          <AppRouter />
        </AuthProvider>
      </BrowserRouter>
    </ErrorBoundary>
  );
}
