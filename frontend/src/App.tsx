import { BrowserRouter, Routes, Route, Navigate } from 'react-router-dom';
import Layout from './components/Layout';
import { useAuth } from './context/AuthContext';
import Login from './features/auth/Login';
import Dashboard from './features/dashboard/Dashboard';
import StudentSearch from './features/dashboard/StudentSearch';
import Documents from './features/dashboard/Documents';
import Fraude from './features/dashboard/Fraude';
import Settings from './features/dashboard/Settings';

const ProtectedRoute = ({ children }: { children: JSX.Element }) => {
  const { isAuthenticated } = useAuth();
  return isAuthenticated ? children : <Navigate to="/login" />;
};

function App() {
  return (
    <BrowserRouter>
      <Routes>
        <Route path="/login" element={<Login />} />
        <Route
          path="*"
          element={
            <ProtectedRoute>
              <Layout>
                <Routes>
                  <Route path="/dashboard" element={<Dashboard />} />
                  <Route path="/recherche-etudiant" element={<StudentSearch />} />
                  <Route path="/documents" element={<Documents />} />
                  <Route path="/fraude" element={<Fraude />} />
                  <Route path="/settings" element={<Settings />} />
                  <Route path="/" element={<Navigate to="/dashboard" replace />} />
                </Routes>
              </Layout>
            </ProtectedRoute>
          }
        />
      </Routes>
    </BrowserRouter>
  );
}

export default App;
