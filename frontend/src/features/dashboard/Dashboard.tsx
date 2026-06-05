import { useEffect, useState } from 'react';
import api from '../../api/axiosConfig';
import { 
  Users, FileText, 
  ShieldAlert, Clock,
  ArrowUpRight, ArrowDownRight, Activity,
  CheckCircle2, TrendingUp, Zap
} from 'lucide-react';
import { motion } from 'framer-motion';

const Dashboard = () => {
  const [stats, setStats] = useState({ totalDemandes: 0, pending: 0, actifs: 0, anomalies: 0 });
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchStats = async () => {
      try {
        const response = await api.get('/dashboard/stats');
        setStats(response.data);
      } catch (err) {
        console.error('Erreur chargement dashboard', err);
      } finally {
        setLoading(false);
      }
    };
    fetchStats();
  }, []);

  const cards = [
    { title: 'Total Demandes', value: stats.totalDemandes, icon: FileText, gradient: 'from-blue-500 to-blue-600', lightBg: 'from-blue-50 to-blue-100/40', border: 'border-blue-200/60', trend: '+12%', up: true, desc: 'vs mois précédent' },
    { title: 'En Attente', value: stats.pending, icon: Clock, gradient: 'from-amber-500 to-orange-500', lightBg: 'from-amber-50 to-orange-50/40', border: 'border-amber-200/60', trend: '5 urgents', up: false, desc: 'action requise' },
    { title: 'Étudiants Actifs', value: stats.actifs, icon: Users, gradient: 'from-emerald-500 to-teal-500', lightBg: 'from-emerald-50 to-teal-50/40', border: 'border-emerald-200/60', trend: '+30', up: true, desc: 'nouveaux profils' },
    { title: 'Alertes Fraude', value: stats.anomalies, icon: ShieldAlert, gradient: 'from-red-500 to-rose-500', lightBg: 'from-red-50 to-rose-50/40', border: 'border-red-200/60', trend: 'Critique', up: false, desc: 'à examiner' },
  ];

  const recentActivity = [
    { name: 'Jean Mouamba', from: 'UNIKIN', to: 'UNILU', status: 'Validé', time: 'Il y a 2h', dot: 'bg-emerald-500' },
    { name: 'Marie Ilunga', from: 'UNILU', to: 'UCC', status: 'En attente', time: 'Il y a 5h', dot: 'bg-amber-500' },
    { name: 'Eric Mumbere', from: 'ULPGL', to: 'UNIKIN', status: 'Validé', time: 'Il y a 1j', dot: 'bg-emerald-500' },
    { name: 'Sarah Bakongo', from: 'UCC', to: 'UNILU', status: 'Rejeté', time: 'Il y a 2j', dot: 'bg-red-500' },
  ];

  const networkStatus = [
    { label: 'Connectivité', value: 98, color: 'bg-emerald-400' },
    { label: 'Disponibilité API', value: 99, color: 'bg-emerald-400' },
    { label: 'Validation docs', value: 87, color: 'bg-blue-400' },
    { label: 'Base de données', value: 95, color: 'bg-emerald-400' },
  ];

  if (loading) return (
    <div className="h-full flex flex-col items-center justify-center gap-3 text-slate-400">
      <div className="w-8 h-8 border-2 border-indigo-200 border-t-indigo-600 rounded-full animate-spin" />
      <span className="text-sm font-medium">Chargement des données...</span>
    </div>
  );

  const hour = new Date().getHours();
  const greeting = hour < 12 ? 'Bonjour' : hour < 18 ? 'Bon après-midi' : 'Bonsoir';

  return (
    <div className="space-y-6 animate-in fade-in duration-700">
      {/* Header */}
      <div className="flex flex-col md:flex-row justify-between items-start md:items-center gap-4">
        <div>
          <h2 className="text-2xl font-bold text-slate-800 tracking-tight">{greeting}</h2>
          <p className="text-sm text-slate-500 mt-0.5">Système National de Gestion des Transferts Académiques</p>
        </div>
        <div className="flex gap-2">
          <button className="bg-white border border-slate-200 text-slate-600 px-4 py-2.5 rounded-xl font-semibold text-xs hover:bg-slate-50 hover:border-slate-300 transition-all shadow-sm">
            Exporter Rapport
          </button>
          <button className="bg-gradient-to-r from-indigo-600 to-indigo-500 text-white px-5 py-2.5 rounded-xl font-semibold text-sm hover:from-indigo-700 hover:to-indigo-600 transition-all shadow-md shadow-indigo-200 active:scale-95">
            + Nouvelle Analyse
          </button>
        </div>
      </div>

      {/* Stats Grid */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        {cards.map((card, index) => (
          <motion.div 
            initial={{ opacity: 0, y: 16 }}
            animate={{ opacity: 1, y: 0 }}
            transition={{ delay: index * 0.08, ease: 'easeOut' }}
            key={index} 
            className={`bg-gradient-to-br ${card.lightBg} p-5 rounded-2xl border ${card.border} relative overflow-hidden`}
          >
            <div className={`absolute top-0 left-0 right-0 h-0.5 bg-gradient-to-r ${card.gradient} rounded-t-2xl`} />
            <div className="flex items-start justify-between mb-4">
              <div className={`p-2.5 rounded-xl bg-gradient-to-br ${card.gradient} shadow-sm`}>
                <card.icon className="h-4 w-4 text-white" />
              </div>
              <div className={`flex items-center gap-1 text-[10px] font-bold px-2 py-1 rounded-full ${
                card.up ? 'bg-emerald-100 text-emerald-700' : 'bg-red-100 text-red-700'
              }`}>
                {card.up ? <ArrowUpRight className="h-3 w-3" /> : <ArrowDownRight className="h-3 w-3" />}
                {card.trend}
              </div>
            </div>
            <p className="text-3xl font-black text-slate-800 mb-0.5">{card.value}</p>
            <p className="text-[10px] font-bold text-slate-500 uppercase tracking-widest">{card.title}</p>
            <p className="text-[9px] text-slate-400 mt-0.5">{card.desc}</p>
          </motion.div>
        ))}
      </div>

      <div className="grid grid-cols-1 xl:grid-cols-3 gap-6">
        {/* Recent Activity */}
        <div className="xl:col-span-2 bg-white p-6 rounded-2xl border border-slate-200 shadow-sm">
          <div className="flex items-center justify-between mb-5">
            <h3 className="text-sm font-bold text-slate-800 flex items-center gap-2">
              <span className="w-7 h-7 bg-indigo-50 rounded-lg flex items-center justify-center">
                <Activity className="h-3.5 w-3.5 text-indigo-600" />
              </span>
              Flux de Transferts Récents
            </h3>
            <button className="text-[10px] font-bold text-indigo-600 hover:text-indigo-800 uppercase tracking-wider transition-colors">
              Voir tout →
            </button>
          </div>
          
          <div className="space-y-1">
            {recentActivity.map((item, i) => (
              <motion.div 
                initial={{ opacity: 0, x: -10 }}
                animate={{ opacity: 1, x: 0 }}
                transition={{ delay: 0.3 + i * 0.07 }}
                key={i} 
                className="flex items-center justify-between p-3 rounded-xl hover:bg-slate-50 transition-colors cursor-pointer group"
              >
                <div className="flex items-center gap-3">
                  <div className="relative">
                    <div className="w-9 h-9 bg-indigo-50 rounded-xl flex items-center justify-center font-bold text-indigo-700 text-sm border border-indigo-100">
                      {item.name[0]}
                    </div>
                    <div className={`absolute -bottom-0.5 -right-0.5 w-2.5 h-2.5 ${item.dot} rounded-full border-2 border-white`} />
                  </div>
                  <div>
                    <p className="text-sm font-semibold text-slate-800">{item.name}</p>
                    <p className="text-[10px] text-slate-400 font-medium flex items-center gap-1">
                      <span>{item.from}</span>
                      <span className="text-slate-300">→</span>
                      <span>{item.to}</span>
                    </p>
                  </div>
                </div>
                <div className="flex items-center gap-3">
                  <span className={`text-[9px] px-2.5 py-1 rounded-full font-bold ${
                    item.status === 'Validé' ? 'bg-emerald-100 text-emerald-700' : 
                    item.status === 'Rejeté' ? 'bg-red-100 text-red-700' :
                    'bg-amber-100 text-amber-700'
                  }`}>
                    {item.status}
                  </span>
                  <span className="text-[9px] text-slate-300 font-medium hidden sm:block">{item.time}</span>
                </div>
              </motion.div>
            ))}
          </div>
        </div>

        {/* Network Health */}
        <div className="bg-gradient-to-br from-slate-800 to-slate-900 p-6 rounded-2xl text-white relative overflow-hidden">
          <div className="absolute top-0 right-0 w-40 h-40 bg-indigo-500/10 rounded-full -translate-y-12 translate-x-12" />
          <div className="absolute bottom-0 left-0 w-32 h-32 bg-purple-500/10 rounded-full translate-y-10 -translate-x-10" />
          
          <div className="relative z-10">
            <div className="flex items-center gap-2 mb-1">
              <Zap className="h-4 w-4 text-emerald-400" />
              <h3 className="text-sm font-bold">Intégrité du Réseau</h3>
            </div>
            <p className="text-[10px] text-slate-400 mb-5">Surveillance en temps réel</p>
            
            <div className="space-y-4">
              {networkStatus.map((item, i) => (
                <div key={i}>
                  <div className="flex justify-between items-center mb-1.5">
                    <span className="text-[10px] font-semibold text-slate-300">{item.label}</span>
                    <div className="flex items-center gap-1.5">
                      <div className={`w-1.5 h-1.5 rounded-full ${item.color} ${item.value > 95 ? 'animate-pulse' : ''}`} />
                      <span className="text-[10px] font-bold text-white">{item.value}%</span>
                    </div>
                  </div>
                  <div className="w-full bg-white/10 h-1.5 rounded-full overflow-hidden">
                    <motion.div 
                      initial={{ width: 0 }}
                      animate={{ width: `${item.value}%` }}
                      transition={{ delay: 0.5 + i * 0.12, duration: 0.9, ease: 'easeOut' }}
                      className={`${item.color} h-full rounded-full`}
                    />
                  </div>
                </div>
              ))}
            </div>

            <div className="mt-5 pt-4 border-t border-white/10 flex items-center justify-between">
              <div className="flex items-center gap-2">
                <CheckCircle2 className="h-4 w-4 text-emerald-400" />
                <span className="text-[10px] font-bold text-emerald-400">Système Opérationnel</span>
              </div>
              <TrendingUp className="h-4 w-4 text-slate-500" />
            </div>
          </div>
        </div>
      </div>
    </div>
  );
};

export default Dashboard;
