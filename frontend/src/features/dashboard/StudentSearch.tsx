import { useState, useEffect } from 'react';
import api from '../../api/axiosConfig';
import { 
  User, School, BookOpen, AlertTriangle, 
  MapPin, ChevronRight, GraduationCap
} from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';

interface Note {
  valeur: number;
  session: string;
  dateObtention: string;
  uniteEnseignement: {
    code: string;
    intitule: string;
    credits: number;
  };
}

interface Parcours {
  anneeUniversitaire: string;
  moyenne: number;
  statut: string;
  notes: Note[];
}

interface Student {
  id: string;
  numeroEtudiant: string;
  nom: string;
  prenom: string;
  niveau: string;
  parcoursActuel: string;
  matriculeNational: string;
  email: string;
  etablissementsAnterieurs: any[];
  parcoursAcademiques: Parcours[];
  sanctions: any[];
}

const StudentSearch = () => {
  const [critere, setCritere] = useState('');
  const [results, setResults] = useState<Student[]>([]);
  const [selectedStudent, setSelectedStudent] = useState<Student | null>(null);
  const [loading, setLoading] = useState(false);
  const [activeTab, setActiveTab] = useState<'parcours' | 'history' | 'sanctions'>('parcours');

  const handleSearch = async (e?: React.FormEvent) => {
    if (e) e.preventDefault();
    if (!critere.trim()) return;
    
    setLoading(true);
    try {
      const response = await api.get(`/agent/recherche?critere=${critere}`);
      setResults(response.data.content);
      setSelectedStudent(null);
    } catch (err) {
      console.error('Erreur recherche', err);
    } finally {
      setLoading(false);
    }
  };

  const fetchDetails = async (id: string) => {
    setLoading(true);
    try {
      const response = await api.get(`/agent/etudiants/${id}/dossier`);
      setSelectedStudent(response.data);
      setActiveTab('parcours');
    } catch (err) {
      console.error('Erreur détails', err);
    } finally {
      setLoading(false);
    }
  };

  const calculateTotalCredits = (student: Student) => {
    return student.parcoursAcademiques.reduce((total, p) => {
      return total + (p.notes?.reduce((sub, n) => sub + (n.uniteEnseignement?.credits || 0), 0) || 0);
    }, 0);
  };

  return (
    <div className="max-w-7xl mx-auto space-y-6 animate-in fade-in duration-500">
      <div className="bg-slate-800 rounded-xl p-6 border border-slate-700">
        <div className="relative z-10 flex flex-col md:flex-row md:items-center justify-between gap-6">
          <div>
            <h2 className="text-xl font-bold text-white flex items-center mb-1">
              Vérification des Antécédents
            </h2>
            <p className="text-slate-400 text-sm font-medium">Recherchez un étudiant par nom ou matricule national RDC</p>
          </div>
          
          <form onSubmit={handleSearch} className="flex-1 max-w-lg relative">
            <input
              type="text"
              placeholder="Ex: Jean Mouamba ou MAT-782..."
              value={critere}
              onChange={(e) => setCritere(e.target.value)}
              className="w-full px-4 py-3 bg-slate-700 border border-slate-600 rounded-lg text-white placeholder-slate-400 focus:outline-none focus:ring-1 focus:ring-indigo-500 transition-all text-sm"
            />
            <button
              type="submit"
              disabled={loading}
              className="absolute right-1.5 top-1.5 bottom-1.5 bg-indigo-600 hover:bg-indigo-500 text-white px-4 rounded-md font-bold text-xs transition-all disabled:opacity-50"
            >
              {loading ? '...' : 'Vérifier'}
            </button>
          </form>
        </div>
      </div>

      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6">
        <div className="lg:col-span-4 space-y-4">
          <h3 className="text-[10px] font-bold text-slate-400 uppercase tracking-widest px-2">
            Résultats ({results.length})
          </h3>
          
          <div className="space-y-2 max-h-[600px] overflow-y-auto pr-2">
            <AnimatePresence mode="popLayout">
              {results.map((s) => (
                <motion.div
                  layout
                  initial={{ opacity: 0, y: 5 }}
                  animate={{ opacity: 1, y: 0 }}
                  exit={{ opacity: 0, scale: 0.98 }}
                  key={s.id}
                  onClick={() => fetchDetails(s.id)}
                  className={`p-4 rounded-lg border cursor-pointer transition-all duration-200 relative overflow-hidden group ${
                    selectedStudent?.id === s.id
                      ? 'bg-white border-indigo-500'
                      : 'bg-white border-slate-200 hover:border-slate-300'
                  }`}
                >
                  <div className="flex items-start gap-3">
                    <div className={`p-2.5 rounded-lg ${selectedStudent?.id === s.id ? 'bg-indigo-50 text-indigo-600' : 'bg-slate-50 text-slate-400'} transition-colors`}>
                      <User className="h-5 w-5" />
                    </div>
                    <div className="flex-1 min-w-0">
                      <p className="text-sm font-bold text-slate-800 truncate">{s.nom} {s.prenom}</p>
                      <p className="text-[10px] text-slate-500 font-medium mt-0.5">{s.numeroEtudiant} • {s.niveau}</p>
                    </div>
                    <ChevronRight className={`h-4 w-4 self-center ${selectedStudent?.id === s.id ? 'text-indigo-500' : 'text-slate-300'}`} />
                  </div>
                </motion.div>
              ))}
            </AnimatePresence>

            {results.length === 0 && !loading && (
              <div className="bg-slate-50 border border-slate-200 rounded-lg p-8 text-center">
                <p className="text-xs text-slate-400 font-medium">Aucun profil trouvé.</p>
              </div>
            )}
          </div>
        </div>

        <div className="lg:col-span-8">
          <AnimatePresence mode="wait">
            {selectedStudent ? (
              <motion.div
                initial={{ opacity: 0, x: 10 }}
                animate={{ opacity: 1, x: 0 }}
                exit={{ opacity: 0, x: -10 }}
                className="bg-white rounded-xl border border-slate-200 overflow-hidden sticky top-6"
              >
                <div className="bg-slate-50 p-6 border-b border-slate-200">
                  <div className="flex flex-col md:flex-row gap-6 items-center">
                    <div className="w-16 h-16 bg-indigo-600 rounded-lg flex items-center justify-center text-xl font-bold text-white shadow-sm">
                      {selectedStudent.nom[0]}{selectedStudent.prenom[0]}
                    </div>
                    <div className="flex-1 text-center md:text-left">
                      <div className="flex flex-col md:flex-row md:items-center gap-2 mb-1">
                        <h3 className="text-xl font-bold text-slate-800">{selectedStudent.nom} {selectedStudent.prenom}</h3>
                        <span className="bg-emerald-50 text-emerald-600 px-2 py-0.5 rounded text-[10px] font-bold border border-emerald-100 w-fit mx-auto md:mx-0">CERTIFIÉ</span>
                      </div>
                      <p className="text-xs text-slate-500 font-medium flex items-center justify-center md:justify-start">
                        <MapPin className="h-3 w-3 mr-1 text-slate-400" /> {selectedStudent.parcoursActuel} • {selectedStudent.niveau}
                      </p>
                    </div>
                  </div>

                  <div className="grid grid-cols-3 gap-4 mt-6 pt-6 border-t border-slate-200">
                    <div className="text-center">
                      <p className="text-[10px] text-slate-400 font-bold uppercase tracking-widest">Matricule</p>
                      <p className="text-sm font-bold text-slate-700 mt-0.5">{selectedStudent.matriculeNational || '---'}</p>
                    </div>
                    <div className="text-center border-x border-slate-200">
                      <p className="text-[10px] text-slate-400 font-bold uppercase tracking-widest">Crédits</p>
                      <p className="text-sm font-bold text-slate-700 mt-0.5">{calculateTotalCredits(selectedStudent)}</p>
                    </div>
                    <div className="text-center">
                      <p className="text-[10px] text-slate-400 font-bold uppercase tracking-widest">Moyenne</p>
                      <p className="text-sm font-bold text-slate-700 mt-0.5">14.15</p>
                    </div>
                  </div>
                </div>

                <div className="flex border-b border-slate-200 bg-white">
                  {[
                    { id: 'parcours', label: 'Parcours', icon: School },
                    { id: 'history', label: 'Notes', icon: BookOpen },
                    { id: 'sanctions', label: 'Sanctions', icon: AlertTriangle },
                  ].map((tab) => (
                    <button
                      key={tab.id}
                      onClick={() => setActiveTab(tab.id as any)}
                      className={`flex items-center gap-2 px-6 py-4 font-bold text-xs transition-all border-b-2 ${
                        activeTab === tab.id
                          ? 'border-indigo-600 text-indigo-600'
                          : 'border-transparent text-slate-400 hover:text-slate-600'
                      }`}
                    >
                      <tab.icon className="h-3.5 w-3.5" />
                      {tab.label}
                    </button>
                  ))}
                </div>

                <div className="p-6">
                  {activeTab === 'parcours' && (
                    <div className="space-y-6">
                      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                        {selectedStudent.etablissementsAnterieurs.map((etab: any, idx: number) => (
                          <div key={idx} className="bg-white p-4 rounded-lg border border-slate-200 group">
                            <div className="flex justify-between items-start mb-3">
                              <div className="bg-slate-50 p-2 rounded-lg text-slate-400 group-hover:bg-indigo-600 group-hover:text-white transition-colors">
                                <School className="h-4 w-4" />
                              </div>
                              <span className="text-[10px] font-bold text-slate-400">
                                {etab.anneeDebut} - {etab.anneeFin}
                              </span>
                            </div>
                            <h4 className="text-sm font-bold text-slate-800 mb-0.5">{etab.nom}</h4>
                            <p className="text-[10px] text-slate-500 font-medium">{etab.ville}, {etab.pays}</p>
                          </div>
                        ))}
                      </div>
                    </div>
                  )}

                  {activeTab === 'history' && (
                    <div className="space-y-6">
                      {selectedStudent.parcoursAcademiques.map((p, idx) => (
                        <div key={idx} className="border-l border-slate-200 pl-6 pb-6 last:pb-0 relative">
                          <div className="absolute top-0 left-[-4.5px] w-2 h-2 rounded-full bg-indigo-600"></div>
                          <div className="flex items-center justify-between mb-4">
                            <h4 className="text-sm font-bold text-slate-800">{p.anneeUniversitaire}</h4>
                            <div className={`px-2 py-0.5 rounded text-[10px] font-bold ${
                              p.statut === 'Validé' ? 'bg-emerald-50 text-emerald-600' : 'bg-amber-50 text-amber-600'
                            }`}>
                              {p.statut} • Moy: {p.moyenne?.toFixed(2)}
                            </div>
                          </div>
                          
                          <div className="grid grid-cols-1 md:grid-cols-2 gap-2">
                            {p.notes?.map((n, nIdx) => (
                              <div key={nIdx} className="bg-slate-50 p-3 rounded-lg flex items-center justify-between border border-transparent hover:border-slate-200 transition-all">
                                <div>
                                  <p className="font-bold text-slate-700 text-xs">{n.uniteEnseignement?.intitule}</p>
                                  <p className="text-[9px] text-slate-400 font-bold uppercase">{n.uniteEnseignement?.credits} Credits</p>
                                </div>
                                <span className={`text-sm font-bold ${n.valeur >= 10 ? 'text-slate-800' : 'text-red-500'}`}>
                                  {n.valeur.toFixed(1)}
                                </span>
                              </div>
                            ))}
                          </div>
                        </div>
                      ))}
                    </div>
                  )}

                  {activeTab === 'sanctions' && (
                    <div className="space-y-3">
                      {selectedStudent.sanctions.length > 0 ? (
                        selectedStudent.sanctions.map((s: any, idx: number) => (
                          <div key={idx} className="p-4 bg-red-50 border border-red-100 rounded-lg">
                            <div className="flex items-center gap-2 mb-1">
                              <h4 className="text-sm font-bold text-red-800">{s.typeSanction}</h4>
                            </div>
                            <p className="text-xs text-red-700 font-medium leading-relaxed">{s.motif}</p>
                            <p className="text-[10px] text-red-500 font-bold mt-2 uppercase">{s.dateSanction}</p>
                          </div>
                        ))
                      ) : (
                        <div className="text-center py-10">
                          <p className="text-xs text-slate-400 font-medium">Aucune sanction enregistrée.</p>
                        </div>
                      )}
                    </div>
                  )}
                </div>
              </motion.div>
            ) : (
              <div className="h-[500px] bg-slate-50 border border-dashed border-slate-200 rounded-xl flex flex-col items-center justify-center text-slate-400">
                <GraduationCap className="h-10 w-10 text-slate-200 mb-4" />
                <p className="text-xs font-medium">Sélectionnez un profil pour consulter son dossier.</p>
              </div>
            )}
          </AnimatePresence>
        </div>
      </div>
    </div>
  );
};

export default StudentSearch;
