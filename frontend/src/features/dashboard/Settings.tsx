import { useState, useRef } from 'react';
import {
  User, Lock, Bell, Shield,
  Save, Eye, EyeOff, Check, ChevronRight,
  Smartphone, Mail, MessageSquare,
  AlertTriangle, Camera, X, Upload
} from 'lucide-react';
import { useAuth } from '../../context/AuthContext';
import { motion } from 'framer-motion';

const TABS = [
  { id: 'profil',        label: 'Profil',         icon: User },
  { id: 'securite',     label: 'Sécurité',        icon: Lock },
  { id: 'notifications',label: 'Notifications',   icon: Bell },
];

const NOTIFICATION_ITEMS = [
  { id: 'new_transfer',   label: 'Nouvelle demande de transfert',       desc: 'Alerté dès qu\'un dossier est soumis',          email: true,  app: true  },
  { id: 'doc_valide',     label: 'Document validé / rejeté',            desc: 'Statut des documents soumis',                   email: true,  app: true  },
  { id: 'fraude_detectee',label: 'Détection de fraude',                 desc: 'Anomalie signalée sur un dossier',              email: true,  app: true  },
  { id: 'session_exp',    label: 'Expiration de session',               desc: 'Avertissement avant déconnexion automatique',   email: false, app: true  },
  { id: 'rapport_gen',    label: 'Rapport généré',                      desc: 'Rapport disponible au téléchargement',          email: true,  app: false },
  { id: 'news',           label: 'Actualités système',                  desc: 'Mises à jour et maintenances planifiées',       email: false, app: false },
];

const INPUT_CLS = 'w-full px-3.5 py-2.5 text-sm bg-white border border-slate-200 rounded-xl text-slate-800 placeholder-slate-400 focus:outline-none focus:ring-2 focus:ring-indigo-400 focus:border-transparent transition';
const LABEL_CLS = 'block text-xs font-bold text-slate-600 uppercase tracking-wider mb-1.5';
const SECTION_CLS = 'bg-white border border-slate-200 rounded-2xl shadow-sm overflow-hidden';

export default function Settings() {
  const { user } = useAuth();

  const [activeTab, setActiveTab] = useState('profil');
  const [saved, setSaved] = useState(false);

  // Profil
  const [nom, setNom] = useState(user?.nom || 'Admin User');
  const [email, setEmail] = useState(user?.email || 'admin@academia.rdc');
  const [telephone, setTelephone] = useState('+243 XXX XXX XXX');
  const [universite, setUniversite] = useState('Université de Kinshasa');
  const [bio, setBio] = useState('Administrateur du système de gestion des transferts académiques.');

  // Avatar
  const [avatarUrl, setAvatarUrl] = useState<string | null>(null);
  const [avatarError, setAvatarError] = useState<string | null>(null);
  const [isDragging, setIsDragging] = useState(false);
  const fileInputRef = useRef<HTMLInputElement>(null);

  const handleAvatarFile = (file: File) => {
    setAvatarError(null);
    if (!['image/jpeg', 'image/png', 'image/webp'].includes(file.type)) {
      setAvatarError('Format non supporté. Utilisez JPG, PNG ou WebP.');
      return;
    }
    if (file.size > 2 * 1024 * 1024) {
      setAvatarError('Fichier trop volumineux. Maximum 2 Mo.');
      return;
    }
    const reader = new FileReader();
    reader.onload = (e) => setAvatarUrl(e.target?.result as string);
    reader.readAsDataURL(file);
  };

  const handleFileInput = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (file) handleAvatarFile(file);
    e.target.value = '';
  };

  const handleDrop = (e: React.DragEvent) => {
    e.preventDefault();
    setIsDragging(false);
    const file = e.dataTransfer.files?.[0];
    if (file) handleAvatarFile(file);
  };

  // Sécurité
  const [currentPwd, setCurrentPwd] = useState('');
  const [newPwd, setNewPwd] = useState('');
  const [confirmPwd, setConfirmPwd] = useState('');
  const [showCurrent, setShowCurrent] = useState(false);
  const [showNew, setShowNew] = useState(false);
  const [showConfirm, setShowConfirm] = useState(false);
  const [twoFA, setTwoFA] = useState(false);
  const [sessionTimeout, setSessionTimeout] = useState('30');

  // Notifications
  const [notifState, setNotifState] = useState<Record<string, { email: boolean; app: boolean }>>(
    Object.fromEntries(NOTIFICATION_ITEMS.map(n => [n.id, { email: n.email, app: n.app }]))
  );

  const pwdStrength = () => {
    if (!newPwd) return null;
    if (newPwd.length < 6) return { level: 1, label: 'Faible', color: 'bg-red-500' };
    if (newPwd.length < 10 || !/[A-Z]/.test(newPwd) || !/[0-9]/.test(newPwd)) return { level: 2, label: 'Moyen', color: 'bg-amber-400' };
    if (/[^A-Za-z0-9]/.test(newPwd)) return { level: 4, label: 'Fort', color: 'bg-emerald-500' };
    return { level: 3, label: 'Bien', color: 'bg-indigo-500' };
  };

  const handleSave = () => {
    setSaved(true);
    setTimeout(() => setSaved(false), 2500);
  };

  const toggleNotif = (id: string, type: 'email' | 'app') => {
    setNotifState(prev => ({ ...prev, [id]: { ...prev[id], [type]: !prev[id][type] } }));
  };

  const strength = pwdStrength();

  return (
    <div className="min-h-full p-4 md:p-6 max-w-5xl mx-auto">
      {/* Header */}
      <div className="mb-6">
        <h1 className="text-2xl font-black text-slate-800">Paramètres</h1>
        <p className="text-sm text-slate-500 mt-0.5">Gérez votre compte, la sécurité et les préférences du système</p>
      </div>

      <div className="flex gap-6 flex-col lg:flex-row">
        {/* Sidebar Tabs */}
        <aside className="lg:w-52 shrink-0">
          <div className={`${SECTION_CLS} p-1.5`}>
            {TABS.map(tab => (
              <button
                key={tab.id}
                onClick={() => setActiveTab(tab.id)}
                className={`w-full flex items-center gap-3 px-3 py-2.5 rounded-xl text-sm font-semibold transition-all duration-150 ${
                  activeTab === tab.id
                    ? 'bg-gradient-to-r from-indigo-600 to-indigo-500 text-white shadow-md shadow-indigo-200'
                    : 'text-slate-500 hover:bg-slate-50 hover:text-slate-800'
                }`}
              >
                <tab.icon className="h-4 w-4 shrink-0" />
                {tab.label}
                {activeTab === tab.id && <ChevronRight className="ml-auto h-3.5 w-3.5 text-indigo-200" />}
              </button>
            ))}
          </div>
        </aside>

        {/* Content */}
        <div className="flex-1 space-y-4">
          <motion.div
            key={activeTab}
            initial={{ opacity: 0, y: 6 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ duration: 0.18 }}
          >

            {/* ─── PROFIL ─── */}
            {activeTab === 'profil' && (
              <div className="space-y-4">
                <div className={SECTION_CLS}>
                  <div className="px-5 py-4 border-b border-slate-100">
                    <h2 className="text-sm font-black text-slate-800">Informations personnelles</h2>
                    <p className="text-xs text-slate-400 mt-0.5">Modifiez vos informations de compte</p>
                  </div>
                  <div className="p-5 space-y-4">
                    {/* Avatar */}
                    <div className="flex flex-col sm:flex-row items-start sm:items-center gap-5">
                      {/* Preview */}
                      <div className="relative group shrink-0">
                        <div
                          className="w-20 h-20 rounded-2xl overflow-hidden shadow-lg shadow-indigo-100 border-2 border-indigo-100 cursor-pointer"
                          onClick={() => fileInputRef.current?.click()}
                        >
                          {avatarUrl ? (
                            <img src={avatarUrl} alt="avatar" className="w-full h-full object-cover" />
                          ) : (
                            <div className="w-full h-full bg-gradient-to-br from-indigo-500 to-indigo-700 flex items-center justify-center text-3xl font-black text-white">
                              {nom?.[0]?.toUpperCase() || 'A'}
                            </div>
                          )}
                          <div className="absolute inset-0 bg-slate-900/40 rounded-2xl opacity-0 group-hover:opacity-100 transition-opacity flex items-center justify-center">
                            <Camera className="h-6 w-6 text-white" />
                          </div>
                        </div>
                        {avatarUrl && (
                          <button
                            onClick={() => setAvatarUrl(null)}
                            className="absolute -top-2 -right-2 w-5 h-5 bg-red-500 hover:bg-red-600 rounded-full flex items-center justify-center shadow transition-colors"
                          >
                            <X className="h-3 w-3 text-white stroke-[3]" />
                          </button>
                        )}
                      </div>

                      {/* Drop zone */}
                      <div
                        className={`flex-1 w-full border-2 border-dashed rounded-xl p-4 text-center cursor-pointer transition-all ${
                          isDragging
                            ? 'border-indigo-400 bg-indigo-50'
                            : 'border-slate-200 hover:border-indigo-300 hover:bg-slate-50'
                        }`}
                        onClick={() => fileInputRef.current?.click()}
                        onDragOver={(e) => { e.preventDefault(); setIsDragging(true); }}
                        onDragLeave={() => setIsDragging(false)}
                        onDrop={handleDrop}
                      >
                        <Upload className="h-5 w-5 text-slate-400 mx-auto mb-1.5" />
                        <p className="text-xs font-bold text-slate-600">
                          Glissez une image ou{' '}
                          <span className="text-indigo-600">parcourir</span>
                        </p>
                        <p className="text-[10px] text-slate-400 mt-0.5">JPG, PNG, WebP · 2 Mo max</p>
                      </div>

                      <input
                        ref={fileInputRef}
                        type="file"
                        accept="image/jpeg,image/png,image/webp"
                        className="hidden"
                        onChange={handleFileInput}
                      />
                    </div>

                    {avatarError && (
                      <div className="flex items-center gap-2 px-3 py-2 bg-red-50 border border-red-200 rounded-lg">
                        <AlertTriangle className="h-3.5 w-3.5 text-red-500 shrink-0" />
                        <p className="text-xs font-semibold text-red-600">{avatarError}</p>
                      </div>
                    )}

                    <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
                      <div>
                        <label className={LABEL_CLS}>Nom complet</label>
                        <input className={INPUT_CLS} value={nom} onChange={e => setNom(e.target.value)} />
                      </div>
                      <div>
                        <label className={LABEL_CLS}>Adresse e-mail</label>
                        <input className={INPUT_CLS} type="email" value={email} onChange={e => setEmail(e.target.value)} />
                      </div>
                      <div>
                        <label className={LABEL_CLS}>Téléphone</label>
                        <input className={INPUT_CLS} value={telephone} onChange={e => setTelephone(e.target.value)} />
                      </div>
                      <div>
                        <label className={LABEL_CLS}>Université / Institution</label>
                        <input className={INPUT_CLS} value={universite} onChange={e => setUniversite(e.target.value)} />
                      </div>
                    </div>
                    <div>
                      <label className={LABEL_CLS}>Bio / Description</label>
                      <textarea
                        className={`${INPUT_CLS} resize-none`}
                        rows={3}
                        value={bio}
                        onChange={e => setBio(e.target.value)}
                      />
                    </div>
                  </div>
                </div>

                <div className={SECTION_CLS}>
                  <div className="px-5 py-4 border-b border-slate-100">
                    <h2 className="text-sm font-black text-slate-800">Rôle & Accès</h2>
                  </div>
                  <div className="p-5">
                    <div className="flex items-center gap-3 p-3 bg-indigo-50 border border-indigo-100 rounded-xl">
                      <Shield className="h-5 w-5 text-indigo-600 shrink-0" />
                      <div>
                        <p className="text-sm font-bold text-indigo-800">Administrateur système</p>
                        <p className="text-xs text-indigo-500">Accès complet à tous les modules</p>
                      </div>
                      <span className="ml-auto px-2.5 py-0.5 bg-indigo-600 text-white text-[10px] font-black rounded-full">ADMIN</span>
                    </div>
                  </div>
                </div>
              </div>
            )}

            {/* ─── SÉCURITÉ ─── */}
            {activeTab === 'securite' && (
              <div className="space-y-4">
                <div className={SECTION_CLS}>
                  <div className="px-5 py-4 border-b border-slate-100">
                    <h2 className="text-sm font-black text-slate-800">Changer le mot de passe</h2>
                    <p className="text-xs text-slate-400 mt-0.5">Utilisez un mot de passe fort avec lettres, chiffres et symboles</p>
                  </div>
                  <div className="p-5 space-y-4">
                    <div>
                      <label className={LABEL_CLS}>Mot de passe actuel</label>
                      <div className="relative">
                        <input
                          className={INPUT_CLS}
                          type={showCurrent ? 'text' : 'password'}
                          value={currentPwd}
                          onChange={e => setCurrentPwd(e.target.value)}
                          placeholder="••••••••"
                        />
                        <button onClick={() => setShowCurrent(!showCurrent)} className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600">
                          {showCurrent ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                        </button>
                      </div>
                    </div>
                    <div>
                      <label className={LABEL_CLS}>Nouveau mot de passe</label>
                      <div className="relative">
                        <input
                          className={INPUT_CLS}
                          type={showNew ? 'text' : 'password'}
                          value={newPwd}
                          onChange={e => setNewPwd(e.target.value)}
                          placeholder="••••••••"
                        />
                        <button onClick={() => setShowNew(!showNew)} className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600">
                          {showNew ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                        </button>
                      </div>
                      {strength && (
                        <div className="mt-2">
                          <div className="flex gap-1 mb-1">
                            {[1,2,3,4].map(i => (
                              <div key={i} className={`h-1.5 flex-1 rounded-full transition-colors ${i <= strength.level ? strength.color : 'bg-slate-100'}`} />
                            ))}
                          </div>
                          <p className={`text-[10px] font-bold ${strength.level === 1 ? 'text-red-500' : strength.level === 2 ? 'text-amber-500' : strength.level === 3 ? 'text-indigo-500' : 'text-emerald-600'}`}>
                            Force : {strength.label}
                          </p>
                        </div>
                      )}
                    </div>
                    <div>
                      <label className={LABEL_CLS}>Confirmer le nouveau mot de passe</label>
                      <div className="relative">
                        <input
                          className={`${INPUT_CLS} ${confirmPwd && confirmPwd !== newPwd ? 'border-red-300 focus:ring-red-400' : ''}`}
                          type={showConfirm ? 'text' : 'password'}
                          value={confirmPwd}
                          onChange={e => setConfirmPwd(e.target.value)}
                          placeholder="••••••••"
                        />
                        <button onClick={() => setShowConfirm(!showConfirm)} className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600">
                          {showConfirm ? <EyeOff className="h-4 w-4" /> : <Eye className="h-4 w-4" />}
                        </button>
                      </div>
                      {confirmPwd && confirmPwd !== newPwd && (
                        <p className="text-[11px] text-red-500 font-semibold mt-1.5">Les mots de passe ne correspondent pas</p>
                      )}
                    </div>
                  </div>
                </div>

                <div className={SECTION_CLS}>
                  <div className="px-5 py-4 border-b border-slate-100">
                    <h2 className="text-sm font-black text-slate-800">Authentification à deux facteurs (2FA)</h2>
                  </div>
                  <div className="p-5">
                    <div className="flex items-start gap-4">
                      <div className="flex-1">
                        <p className="text-sm font-semibold text-slate-700">Protection supplémentaire de votre compte</p>
                        <p className="text-xs text-slate-400 mt-0.5">Un code de vérification sera requis lors de chaque connexion</p>
                      </div>
                      <button
                        onClick={() => setTwoFA(!twoFA)}
                        className={`relative w-11 h-6 rounded-full transition-colors ${twoFA ? 'bg-indigo-600' : 'bg-slate-200'}`}
                      >
                        <div className={`absolute top-0.5 left-0.5 w-5 h-5 bg-white rounded-full shadow transition-transform ${twoFA ? 'translate-x-5' : ''}`} />
                      </button>
                    </div>
                  </div>
                </div>

                <div className={SECTION_CLS}>
                  <div className="px-5 py-4 border-b border-slate-100">
                    <h2 className="text-sm font-black text-slate-800">Sessions & Sécurité</h2>
                  </div>
                  <div className="p-5 space-y-4">
                    <div>
                      <label className={LABEL_CLS}>Expiration de session (minutes)</label>
                      <select className={INPUT_CLS} value={sessionTimeout} onChange={e => setSessionTimeout(e.target.value)}>
                        <option value="15">15 minutes</option>
                        <option value="30">30 minutes</option>
                        <option value="60">1 heure</option>
                        <option value="120">2 heures</option>
                        <option value="480">8 heures</option>
                      </select>
                    </div>
                    <div className="flex items-center gap-3 p-3.5 bg-amber-50 border border-amber-200 rounded-xl">
                      <AlertTriangle className="h-4 w-4 text-amber-500 shrink-0" />
                      <div>
                        <p className="text-xs font-bold text-amber-800">Session active</p>
                        <p className="text-xs text-amber-600">Connecté depuis Chrome · Kinshasa, RDC · Il y a 2 heures</p>
                      </div>
                      <button className="ml-auto text-[11px] font-bold text-red-500 hover:text-red-600 whitespace-nowrap">
                        Révoquer
                      </button>
                    </div>
                  </div>
                </div>
              </div>
            )}

            {/* ─── NOTIFICATIONS ─── */}
            {activeTab === 'notifications' && (
              <div className={SECTION_CLS}>
                <div className="px-5 py-4 border-b border-slate-100">
                  <h2 className="text-sm font-black text-slate-800">Préférences de notification</h2>
                  <p className="text-xs text-slate-400 mt-0.5">Choisissez quand et comment vous souhaitez être notifié</p>
                </div>
                <div className="divide-y divide-slate-100">
                  <div className="px-5 py-3 flex items-center gap-4">
                    <span className="flex-1" />
                    <div className="flex gap-6">
                      <div className="flex items-center gap-1.5 text-[11px] font-black text-slate-400 uppercase tracking-widest">
                        <Mail className="h-3.5 w-3.5" /> Email
                      </div>
                      <div className="flex items-center gap-1.5 text-[11px] font-black text-slate-400 uppercase tracking-widest">
                        <Smartphone className="h-3.5 w-3.5" /> App
                      </div>
                    </div>
                  </div>
                  {NOTIFICATION_ITEMS.map(item => (
                    <div key={item.id} className="px-5 py-3.5 flex items-center gap-4 hover:bg-slate-50 transition-colors">
                      <div className="flex-1 min-w-0">
                        <p className="text-sm font-semibold text-slate-700">{item.label}</p>
                        <p className="text-xs text-slate-400 mt-0.5 truncate">{item.desc}</p>
                      </div>
                      <div className="flex gap-9">
                        {(['email', 'app'] as const).map(type => (
                          <button
                            key={type}
                            onClick={() => toggleNotif(item.id, type)}
                            className={`w-5 h-5 rounded-md border-2 flex items-center justify-center transition-all ${
                              notifState[item.id]?.[type]
                                ? 'bg-indigo-600 border-indigo-600'
                                : 'border-slate-300 hover:border-indigo-400'
                            }`}
                          >
                            {notifState[item.id]?.[type] && <Check className="h-3 w-3 text-white stroke-[3]" />}
                          </button>
                        ))}
                      </div>
                    </div>
                  ))}
                </div>
                <div className="px-5 py-4 border-t border-slate-100 bg-slate-50/50">
                  <div className="flex items-center gap-3">
                    <MessageSquare className="h-4 w-4 text-slate-400 shrink-0" />
                    <p className="text-xs text-slate-500">Les notifications sont également visibles dans la barre de navigation (cloche).</p>
                  </div>
                </div>
              </div>
            )}

          </motion.div>

          {/* Save button */}
          <div className="flex justify-end pt-2">
            <button
              onClick={handleSave}
              className={`flex items-center gap-2 px-6 py-2.5 rounded-xl text-sm font-bold transition-all shadow-md ${
                saved
                  ? 'bg-emerald-600 shadow-emerald-200 text-white'
                  : 'bg-indigo-600 hover:bg-indigo-700 shadow-indigo-200 text-white'
              }`}
            >
              {saved ? <Check className="h-4 w-4 stroke-[3]" /> : <Save className="h-4 w-4" />}
              {saved ? 'Enregistré !' : 'Enregistrer'}
            </button>
          </div>
        </div>
      </div>
    </div>
  );
}
