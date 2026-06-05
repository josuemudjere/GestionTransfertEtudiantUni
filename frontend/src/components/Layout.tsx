import { ReactNode, useState } from 'react';
import { LayoutDashboard, Users, FileText, ShieldAlert, Settings, LogOut, ChevronRight, GraduationCap, Menu, X, Bell } from 'lucide-react';
import { useNavigate, Link, useLocation } from 'react-router-dom';
import { useAuth } from '../context/AuthContext';
import { motion, AnimatePresence } from 'framer-motion';

interface LayoutProps {
  children: ReactNode;
}

const Layout = ({ children }: LayoutProps) => {
  const navigate = useNavigate();
  const location = useLocation();
  const { logout, user } = useAuth();
  const [isMobileMenuOpen, setIsMobileMenuOpen] = useState(false);

  const handleLogout = () => {
    logout();
    navigate('/login');
  };

  const menuItems = [
    { name: 'Dashboard', path: '/dashboard', icon: LayoutDashboard, badge: null },
    { name: 'Étudiants', path: '/recherche-etudiant', icon: Users, badge: null },
    { name: 'Documents', path: '/documents', icon: FileText, badge: null },
    { name: 'Fraude', path: '/fraude', icon: ShieldAlert, badge: 3 },
  ];

  const SidebarContent = () => (
    <>
      {/* Brand */}
      <div className="h-20 flex items-center px-5 shrink-0">
        <div className="flex items-center gap-3">
          <div className="relative">
            <div className="w-9 h-9 bg-gradient-to-br from-indigo-500 to-indigo-700 rounded-xl flex items-center justify-center shadow-lg shadow-indigo-200">
              <GraduationCap className="h-5 w-5 text-white" />
            </div>
            <div className="absolute -bottom-0.5 -right-0.5 w-2.5 h-2.5 bg-emerald-500 rounded-full border-2 border-white" />
          </div>
          <div>
            <p className="text-base font-black text-slate-800 tracking-tight leading-none">Academia<span className="text-indigo-600">Sync</span></p>
            <p className="text-[9px] text-slate-400 font-semibold mt-0.5">Réseau National · RDC</p>
          </div>
        </div>
      </div>

      <div className="mx-4 h-px bg-gradient-to-r from-transparent via-slate-200 to-transparent mb-3" />
      
      <nav className="flex-1 px-3 space-y-0.5 overflow-y-auto">
        <p className="text-[9px] font-black text-slate-400 uppercase tracking-widest px-3 mb-2">Navigation</p>
        {menuItems.map((item) => {
          const isActive = location.pathname === item.path;
          return (
            <Link 
              key={item.name} 
              to={item.path} 
              onClick={() => setIsMobileMenuOpen(false)}
              className={`flex items-center px-3 py-2.5 rounded-xl transition-all duration-200 group ${
                isActive 
                  ? 'bg-gradient-to-r from-indigo-600 to-indigo-500 text-white shadow-lg shadow-indigo-200/60' 
                  : 'text-slate-500 hover:bg-slate-50 hover:text-slate-800'
              }`}
            >
              <item.icon className={`mr-3 h-4 w-4 flex-shrink-0 transition-colors ${
                isActive ? 'text-white' : 'text-slate-400 group-hover:text-slate-600'
              }`} />
              <span className="flex-1 text-sm font-semibold">{item.name}</span>
              {item.badge && !isActive && (
                <span className="w-5 h-5 bg-red-500 text-white text-[9px] font-black rounded-full flex items-center justify-center shadow-sm">
                  {item.badge}
                </span>
              )}
              {isActive && <ChevronRight className="h-3.5 w-3.5 text-indigo-200" />}
            </Link>
          );
        })}
      </nav>
      
      <div className="p-3 mt-auto">
        <div className="mx-1 h-px bg-gradient-to-r from-transparent via-slate-200 to-transparent mb-3" />
        <Link 
          to="/settings" 
          onClick={() => setIsMobileMenuOpen(false)}
          className={`flex items-center px-3 py-2.5 rounded-xl transition-all mb-1 ${
            location.pathname === '/settings'
              ? 'bg-gradient-to-r from-indigo-600 to-indigo-500 text-white shadow-lg shadow-indigo-200/60'
              : 'text-slate-500 hover:bg-slate-50 hover:text-slate-700'
          }`}
        >
          <Settings className={`mr-3 h-4 w-4 ${ location.pathname === '/settings' ? 'text-white' : 'text-slate-400'}`} />
          <span className="text-sm font-semibold">Paramètres</span>
          {location.pathname === '/settings' && <ChevronRight className="ml-auto h-3.5 w-3.5 text-indigo-200" />}
        </Link>
        <button 
          onClick={handleLogout}
          className="flex items-center w-full px-3 py-2.5 rounded-xl text-red-500 hover:bg-red-50 hover:text-red-600 transition-all mb-3"
        >
          <LogOut className="mr-3 h-4 w-4" />
          <span className="text-sm font-semibold">Déconnexion</span>
        </button>

        {/* User card */}
        <div className="px-3 py-3 bg-gradient-to-r from-slate-50 to-indigo-50/40 border border-slate-200/80 rounded-xl flex items-center gap-2.5">
          <div className="w-8 h-8 shrink-0 rounded-lg bg-gradient-to-br from-indigo-500 to-indigo-700 flex items-center justify-center text-xs font-black text-white shadow-sm">
            {user?.nom?.[0] || 'A'}
          </div>
          <div className="min-w-0 flex-1">
            <p className="text-[11px] font-bold text-slate-800 truncate">{user?.nom || 'Admin User'}</p>
            <p className="text-[9px] font-semibold text-indigo-500 uppercase tracking-wider">Administrateur</p>
          </div>
          <div className="w-2 h-2 bg-emerald-500 rounded-full flex-shrink-0" />
        </div>
      </div>
    </>
  );

  return (
    <div className="flex h-screen bg-slate-50 font-sans text-slate-900">
      <aside className="hidden lg:flex w-64 bg-white flex-col fixed h-full border-r border-slate-200 shadow-sm">
        <SidebarContent />
      </aside>

      <AnimatePresence>
        {isMobileMenuOpen && (
          <>
            <motion.div 
              initial={{ opacity: 0 }}
              animate={{ opacity: 1 }}
              exit={{ opacity: 0 }}
              onClick={() => setIsMobileMenuOpen(false)}
              className="fixed inset-0 bg-slate-900/40 backdrop-blur-sm z-40 lg:hidden"
            />
            <motion.aside 
              initial={{ x: -256 }}
              animate={{ x: 0 }}
              exit={{ x: -256 }}
              transition={{ type: 'spring', damping: 25, stiffness: 200 }}
              className="fixed inset-y-0 left-0 w-64 bg-white flex flex-col z-50 lg:hidden border-r border-slate-200 shadow-xl"
            >
              <div className="absolute top-4 right-4">
                <button onClick={() => setIsMobileMenuOpen(false)} className="p-1.5 text-slate-400 hover:text-slate-600 hover:bg-slate-100 rounded-lg transition-colors">
                  <X className="h-5 w-5" />
                </button>
              </div>
              <SidebarContent />
            </motion.aside>
          </>
        )}
      </AnimatePresence>

      <div className="flex-1 lg:ml-64 flex flex-col h-screen overflow-hidden">
        <header className="h-16 bg-white/90 backdrop-blur-md flex items-center justify-between px-4 md:px-6 border-b border-slate-200/80 z-10 shrink-0 shadow-sm">
          <div className="flex items-center gap-3">
            <button 
              onClick={() => setIsMobileMenuOpen(true)}
              className="p-2 -ml-1 text-slate-500 lg:hidden hover:bg-slate-100 rounded-lg transition-colors"
            >
              <Menu className="h-5 w-5" />
            </button>
            <div>
              <h1 className="text-sm font-bold text-slate-800">
                {menuItems.find(i => i.path === location.pathname)?.name || 'Tableau de bord'}
              </h1>
              <p className="text-[10px] text-slate-400 font-medium hidden sm:block">Système National de Transferts · RDC</p>
            </div>
          </div>
          <div className="flex items-center gap-2">
            <div className="hidden sm:flex items-center gap-1.5 bg-emerald-50 text-emerald-700 px-3 py-1.5 rounded-xl border border-emerald-200/80 text-[10px] font-bold">
              <div className="w-1.5 h-1.5 rounded-full bg-emerald-500 animate-pulse" />
              Réseau Connecté
            </div>
            <button className="relative p-2 text-slate-500 hover:bg-slate-100 rounded-xl transition-colors">
              <Bell className="h-5 w-5" />
              <span className="absolute top-1.5 right-1.5 w-2 h-2 bg-red-500 rounded-full border border-white" />
            </button>
          </div>
        </header>
        <main className="flex-1 p-4 md:p-8 overflow-y-auto bg-slate-50 scroll-smooth">
          <div className="max-w-7xl mx-auto">
            {children}
          </div>
        </main>
      </div>
    </div>
  );
};

export default Layout;
