import { useState, useEffect } from 'react';
import { ShieldAlert, AlertTriangle, ShieldCheck, Info, Flame, AlertCircle, Eye } from 'lucide-react';
import { motion } from 'framer-motion';

const Fraude = () => {
  const [anomalies, setAnomalies] = useState([]);

  useEffect(() => {
    setTimeout(() => {
      setAnomalies([
        { id: 1, type: 'Double Inscription', student: 'Jean Mouamba', detail: 'Inscrit simultanément à l\'UNIKIN et l\'UNILU', severity: 'Critique', date: '04/06/2026' },
        { id: 2, type: 'Incohérence de Notes', student: 'Marie Ilunga', detail: 'Moyenne L2 (18/20) disproportionnée par rapport à la L1 (10/20)', severity: 'Moyenne', date: '03/06/2026' },
        { id: 3, type: 'Document Suspect', student: 'Eric Mumbere', detail: 'Signature du Secrétaire Général non conforme sur le relevé L3', severity: 'Haute', date: '02/06/2026' },
      ]);
    }, 800);
  }, []);

  const severityConfig: Record<string, { style: string; icon: JSX.Element }> = {
    'Critique': { style: 'bg-red-100 text-red-700 border border-red-200', icon: <Flame className="h-3 w-3" /> },
    'Haute':    { style: 'bg-orange-100 text-orange-700 border border-orange-200', icon: <AlertCircle className="h-3 w-3" /> },
    'Moyenne':  { style: 'bg-amber-100 text-amber-700 border border-amber-200', icon: <AlertTriangle className="h-3 w-3" /> },
  };

  return (
    <div className="space-y-6 animate-in fade-in duration-500">
      {/* Header card */}
      <div className="bg-gradient-to-br from-slate-800 to-slate-900 rounded-2xl p-6 text-white relative overflow-hidden">
        <div className="absolute top-0 right-0 w-48 h-48 bg-red-500/10 rounded-full -translate-y-16 translate-x-16" />
        <div className="absolute bottom-0 left-0 w-32 h-32 bg-indigo-500/10 rounded-full translate-y-10 -translate-x-10" />
        <div className="relative z-10 flex flex-col md:flex-row justify-between items-start md:items-center gap-6">
          <div>
            <h2 className="text-xl font-bold flex items-center gap-3 mb-1.5">
              <div className="w-9 h-9 bg-red-500/20 border border-red-500/30 rounded-xl flex items-center justify-center">
                <ShieldAlert className="h-5 w-5 text-red-400" />
              </div>
              Centre de Détection des Fraudes
            </h2>
            <p className="text-slate-400 text-sm max-w-lg">
              Surveillance des parcours académiques pour garantir l'intégrité du système national.
            </p>
          </div>
          <div className="flex gap-3">
            <div className="bg-white/5 border border-white/10 p-4 rounded-xl text-center min-w-[90px]">
              <p className="text-2xl font-black text-white">{anomalies.length}</p>
              <p className="text-[9px] font-bold uppercase tracking-widest mt-0.5 text-slate-400">Alertes</p>
            </div>
            <div className="bg-red-500/20 border border-red-500/30 p-4 rounded-xl text-center min-w-[90px]">
              <p className="text-2xl font-black text-red-400">1</p>
              <p className="text-[9px] font-bold uppercase tracking-widest mt-0.5 text-red-400/70">Critiques</p>
            </div>
          </div>
        </div>
      </div>

      {/* Anomalies table */}
      <div className="bg-white rounded-2xl border border-slate-200 shadow-sm overflow-hidden">
        <div className="p-4 border-b border-slate-100 flex justify-between items-center">
          <h3 className="text-sm font-bold text-slate-800 flex items-center gap-2">
            <AlertTriangle className="h-4 w-4 text-amber-500" /> 
            Anomalies Détectées
            <span className="text-[10px] font-bold bg-slate-100 text-slate-500 px-2 py-0.5 rounded-full">{anomalies.length}</span>
          </h3>
          <button className="text-[10px] font-bold text-indigo-600 hover:text-indigo-800 uppercase tracking-wider transition-colors">
            Exporter →
          </button>
        </div>

        <div className="overflow-x-auto">
          <table className="w-full text-left">
            <thead>
              <tr className="bg-slate-50/80">
                <th className="px-6 py-3 text-[10px] font-black text-slate-400 uppercase tracking-widest">Anomalie</th>
                <th className="px-6 py-3 text-[10px] font-black text-slate-400 uppercase tracking-widest">Étudiant</th>
                <th className="px-6 py-3 text-[10px] font-black text-slate-400 uppercase tracking-widest">Gravité</th>
                <th className="px-6 py-3 text-[10px] font-black text-slate-400 uppercase tracking-widest">Date</th>
                <th className="px-6 py-3 text-[10px] font-black text-slate-400 uppercase tracking-widest text-right">Action</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {anomalies.map((a: any, i) => (
                <motion.tr 
                  initial={{ opacity: 0, x: -8 }}
                  animate={{ opacity: 1, x: 0 }}
                  transition={{ delay: i * 0.07, ease: 'easeOut' }}
                  key={a.id} 
                  className="hover:bg-slate-50/80 transition-colors group"
                >
                  <td className="px-6 py-4">
                    <p className="text-sm font-bold text-slate-800">{a.type}</p>
                    <p className="text-[10px] text-slate-500 mt-0.5 max-w-xs">{a.detail}</p>
                  </td>
                  <td className="px-6 py-4">
                    <div className="flex items-center gap-2">
                      <div className="w-7 h-7 rounded-lg bg-indigo-50 border border-indigo-100 flex items-center justify-center text-xs font-bold text-indigo-700">
                        {a.student[0]}
                      </div>
                      <span className="text-sm font-semibold text-slate-700">{a.student}</span>
                    </div>
                  </td>
                  <td className="px-6 py-4">
                    <span className={`text-[9px] px-2 py-1 rounded-full font-bold flex items-center gap-1 w-fit ${severityConfig[a.severity]?.style || 'bg-slate-100 text-slate-600'}`}>
                      {severityConfig[a.severity]?.icon}
                      {a.severity}
                    </span>
                  </td>
                  <td className="px-6 py-4 text-xs font-medium text-slate-400">{a.date}</td>
                  <td className="px-6 py-4 text-right">
                    <button className="flex items-center gap-1.5 ml-auto text-indigo-600 hover:text-white hover:bg-indigo-600 border border-indigo-200 hover:border-indigo-600 px-3 py-1.5 rounded-xl font-bold text-[10px] uppercase tracking-tight transition-all">
                      <Eye className="h-3 w-3" /> Consulter
                    </button>
                  </td>
                </motion.tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>

      {/* Info cards */}
      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-sm hover:border-indigo-200 hover:shadow-md transition-all">
          <div className="w-10 h-10 bg-indigo-50 border border-indigo-100 rounded-xl flex items-center justify-center mb-4">
            <ShieldCheck className="h-5 w-5 text-indigo-600" />
          </div>
          <h4 className="text-sm font-bold text-slate-800 mb-2">Certification Sécurisée</h4>
          <p className="text-slate-500 text-xs leading-relaxed">
            Chaque transfert validé est horodaté et sécurisé via une signature numérique unique.
          </p>
        </div>
        <div className="bg-white rounded-2xl p-6 border border-slate-200 shadow-sm hover:border-amber-200 hover:shadow-md transition-all">
          <div className="w-10 h-10 bg-amber-50 border border-amber-100 rounded-xl flex items-center justify-center mb-4">
            <Info className="h-5 w-5 text-amber-600" />
          </div>
          <h4 className="text-sm font-bold text-slate-800 mb-2">Procédure d'Assistance</h4>
          <p className="text-slate-500 text-xs leading-relaxed">
            En cas de détection d'anomalie, l'université d'origine doit fournir une preuve de régularité.
          </p>
        </div>
      </div>
    </div>
  );
};

export default Fraude;
