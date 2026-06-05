import { useState, useEffect, useRef, type ReactElement } from 'react';
import {
  FileText, Search, Filter, CheckCircle, Clock, AlertCircle,
  Plus, X, Upload, Loader2, RefreshCw, ChevronLeft, ChevronRight,
  Archive, FileCheck
} from 'lucide-react';
import { motion, AnimatePresence } from 'framer-motion';
import { documentApi } from '../../api/documentApi';
import type { DocumentDTO } from '../../api/documentApi';

const TYPE_OPTIONS = ['RELEVE_NOTES', 'DIPLOME', 'ATTESTATION', 'CERTIFICAT', 'CIN', 'AUTRES'];
const TYPE_LABEL: Record<string, string> = {
  RELEVE_NOTES: 'Relevé de notes', DIPLOME: 'Diplôme', ATTESTATION: 'Attestation',
  CERTIFICAT: 'Certificat', CIN: 'CIN / Identité', AUTRES: 'Autres',
};
const TYPE_COLOR: Record<string, string> = {
  RELEVE_NOTES: 'from-blue-500 to-blue-600', DIPLOME: 'from-amber-500 to-orange-500',
  ATTESTATION: 'from-emerald-500 to-teal-500', CERTIFICAT: 'from-violet-500 to-purple-600',
  CIN: 'from-sky-500 to-cyan-500', AUTRES: 'from-slate-400 to-slate-500',
};
const STATUT_LABEL: Record<string, string> = {
  EN_ATTENTE: 'En attente', VALIDE: 'Certifié', CERTIFIE: 'Certifié',
  EN_VERIFICATION: 'En vérification', REJETE: 'Rejeté', ARCHIVE: 'Archivé',
};
const STATUT_STYLE: Record<string, string> = {
  'Certifié': 'bg-emerald-100 text-emerald-700 border border-emerald-200',
  'En vérification': 'bg-amber-100 text-amber-700 border border-amber-200',
  'En attente': 'bg-slate-100 text-slate-600 border border-slate-200',
  'Rejeté': 'bg-red-100 text-red-600 border border-red-200',
  'Archivé': 'bg-purple-100 text-purple-600 border border-purple-200',
};
const STATUT_ICON: Record<string, ReactElement> = {
  'Certifié': <CheckCircle className="h-3 w-3" />,
  'En vérification': <Clock className="h-3 w-3" />,
  'En attente': <AlertCircle className="h-3 w-3" />,
  'Rejeté': <X className="h-3 w-3" />,
  'Archivé': <Archive className="h-3 w-3" />,
};
const formatDate = (iso: string) => iso ? new Date(iso).toLocaleDateString('fr-FR') : '–';

const Documents = () => {
  const [documents, setDocuments] = useState<DocumentDTO[]>([]);
  const [loading, setLoading]     = useState(true);
  const [error, setError]         = useState<string | null>(null);
  const [search, setSearch]       = useState('');
  const [page, setPage]           = useState(0);
  const [totalPages, setTotalPages]       = useState(0);
  const [totalElements, setTotalElements] = useState(0);

  const [showModal, setShowModal]     = useState(false);
  const [modalType, setModalType]     = useState(TYPE_OPTIONS[0]);
  const [modalFile, setModalFile]     = useState<File | null>(null);
  const [uploading, setUploading]     = useState(false);
  const [uploadError, setUploadError] = useState<string | null>(null);
  const [isDragging, setIsDragging]   = useState(false);
  const fileInputRef = useRef<HTMLInputElement>(null);

  const fetchDocuments = async (p = 0) => {
    setLoading(true); setError(null);
    try {
      const data = await documentApi.listerTous(p, 12);
      setDocuments(data.content);
      setTotalPages(data.totalPages);
      setTotalElements(data.totalElements);
      setPage(data.number);
    } catch (e: any) {
      setError(e?.response?.data?.message || 'Impossible de charger les documents.');
    } finally { setLoading(false); }
  };

  useEffect(() => { fetchDocuments(0); }, []);

  const filtered = documents.filter(d =>
    (d.nom || '').toLowerCase().includes(search.toLowerCase()) ||
    (d.type || '').toLowerCase().includes(search.toLowerCase())
  );

  const handleFileSelected = (file: File) => {
    setUploadError(null);
    if (file.size > 10 * 1024 * 1024) { setUploadError('Fichier trop volumineux. Maximum 10 Mo.'); return; }
    setModalFile(file);
  };

  const handleDrop = (e: React.DragEvent) => {
    e.preventDefault(); setIsDragging(false);
    const file = e.dataTransfer.files?.[0];
    if (file) handleFileSelected(file);
  };

  const handleSubmit = async () => {
    if (!modalFile) { setUploadError('Veuillez sélectionner un fichier.'); return; }
    setUploading(true); setUploadError(null);
    try {
      await documentApi.ajouter(modalType, modalFile);
      setShowModal(false); setModalFile(null); setModalType(TYPE_OPTIONS[0]);
      fetchDocuments(0);
    } catch (e: any) {
      setUploadError(e?.response?.data?.message || "Erreur lors de l'envoi.");
    } finally { setUploading(false); }
  };

  const closeModal = () => {
    if (uploading) return;
    setShowModal(false); setModalFile(null); setUploadError(null); setModalType(TYPE_OPTIONS[0]);
  };

  return (
    <div className="space-y-6 animate-in slide-in-from-bottom-4 duration-500">
      {/* Header */}
      <div className="flex flex-col sm:flex-row justify-between items-start sm:items-end gap-4">
        <div>
          <h2 className="text-2xl font-bold text-slate-800 tracking-tight">Gestion Documentaire</h2>
          <p className="text-sm text-slate-500 mt-0.5">
            Certification numérique des pièces justificatives
            {!loading && <span className="ml-2 text-indigo-500 font-semibold">· {totalElements} document{totalElements !== 1 ? 's' : ''}</span>}
          </p>
        </div>
        <div className="flex items-center gap-2">
          <button onClick={() => fetchDocuments(page)} className="p-2.5 rounded-xl bg-white border border-slate-200 hover:bg-slate-50 text-slate-500 transition-all" title="Rafraîchir">
            <RefreshCw className="h-4 w-4" />
          </button>
          <button onClick={() => setShowModal(true)} className="flex items-center gap-2 bg-gradient-to-r from-indigo-600 to-indigo-500 text-white px-5 py-2.5 rounded-xl font-semibold text-sm hover:from-indigo-700 hover:to-indigo-600 transition-all shadow-md shadow-indigo-200 active:scale-95 whitespace-nowrap">
            <Plus className="h-4 w-4" /> Ajouter un document
          </button>
        </div>
      </div>

      {/* Search */}
      <div className="bg-white p-3 rounded-2xl border border-slate-200 shadow-sm flex flex-wrap gap-3">
        <div className="flex-1 min-w-[220px] relative">
          <Search className="absolute left-3.5 top-1/2 -translate-y-1/2 h-4 w-4 text-slate-400" />
          <input type="text" placeholder="Rechercher par nom ou type..." value={search} onChange={e => setSearch(e.target.value)}
            className="w-full pl-10 pr-4 py-2.5 bg-slate-50 border border-slate-100 rounded-xl focus:ring-2 focus:ring-indigo-500/30 focus:border-indigo-300 outline-none transition-all text-sm text-slate-700 placeholder-slate-400" />
        </div>
        <button className="flex items-center gap-2 px-4 py-2.5 bg-slate-50 hover:bg-slate-100 text-slate-600 rounded-xl font-semibold text-xs transition-all border border-slate-200 hover:border-slate-300">
          <Filter className="h-3.5 w-3.5" /> Filtres
        </button>
      </div>

      {/* Error */}
      {error && (
        <div className="flex items-center gap-3 p-4 bg-red-50 border border-red-200 rounded-2xl text-red-700 text-sm font-semibold">
          <AlertCircle className="h-4 w-4 shrink-0" />{error}
          <button onClick={() => fetchDocuments(page)} className="ml-auto text-xs text-red-500 underline hover:text-red-700">Réessayer</button>
        </div>
      )}

      {/* Loading skeleton */}
      {loading && (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4">
          {[...Array(8)].map((_, i) => (
            <div key={i} className="bg-white rounded-2xl border border-slate-200 overflow-hidden">
              <div className="h-1 bg-slate-100" />
              <div className="p-5 space-y-3">
                <div className="flex gap-3">
                  <div className="w-10 h-10 bg-slate-100 rounded-xl animate-pulse" />
                  <div className="flex-1 space-y-2">
                    <div className="h-3 bg-slate-100 rounded animate-pulse" />
                    <div className="h-2.5 bg-slate-100 rounded w-2/3 animate-pulse" />
                  </div>
                </div>
                <div className="h-2 bg-slate-100 rounded animate-pulse" />
                <div className="h-6 bg-slate-100 rounded-full w-24 animate-pulse" />
              </div>
            </div>
          ))}
        </div>
      )}

      {/* Empty state */}
      {!loading && !error && filtered.length === 0 && (
        <div className="flex flex-col items-center justify-center py-20 text-center">
          <div className="w-16 h-16 bg-indigo-50 rounded-2xl flex items-center justify-center mb-4">
            <FileText className="h-8 w-8 text-indigo-300" />
          </div>
          <p className="text-slate-700 font-bold text-lg">Aucun document trouvé</p>
          <p className="text-slate-400 text-sm mt-1 mb-5">{search ? 'Aucun résultat pour cette recherche.' : 'Commencez par ajouter un document.'}</p>
          {!search && (
            <button onClick={() => setShowModal(true)} className="flex items-center gap-2 bg-indigo-600 hover:bg-indigo-700 text-white px-5 py-2.5 rounded-xl font-semibold text-sm transition-all shadow-md shadow-indigo-200">
              <Plus className="h-4 w-4" /> Ajouter un document
            </button>
          )}
        </div>
      )}

      {/* Grid */}
      {!loading && filtered.length > 0 && (
        <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 xl:grid-cols-4 gap-4">
          {filtered.map((doc, i) => {
            const statutLabel = STATUT_LABEL[doc.statut] || doc.statut || 'En attente';
            const color = TYPE_COLOR[doc.type] || TYPE_COLOR.AUTRES;
            return (
              <motion.div key={doc.id} initial={{ opacity: 0, scale: 0.97 }} animate={{ opacity: 1, scale: 1 }}
                transition={{ delay: i * 0.04, ease: 'easeOut' }}
                className="bg-white rounded-2xl border border-slate-200 hover:border-indigo-300 hover:shadow-md hover:shadow-indigo-50 transition-all duration-200 group overflow-hidden">
                <div className={`h-1 bg-gradient-to-r ${color}`} />
                <div className="p-5">
                  <div className="flex items-start gap-3 mb-4">
                    <div className={`w-10 h-10 rounded-xl bg-gradient-to-br ${color} flex items-center justify-center shadow-sm shrink-0`}>
                      <FileText className="h-5 w-5 text-white" />
                    </div>
                    <div className="min-w-0 flex-1">
                      <p className="text-sm font-bold text-slate-800 truncate" title={doc.nom}>{doc.nom || '–'}</p>
                      <p className="text-[11px] text-slate-400 font-medium mt-0.5">{TYPE_LABEL[doc.type] || doc.type}</p>
                    </div>
                  </div>
                  <div className="text-[11px] text-slate-400 mb-3 flex items-center gap-1.5">
                    <Clock className="h-3 w-3" />{formatDate(doc.dateDepot)}
                  </div>
                  <div className="flex items-center justify-between">
                    <span className={`inline-flex items-center gap-1 px-2.5 py-1 rounded-full text-[10px] font-bold ${STATUT_STYLE[statutLabel] || STATUT_STYLE['En attente']}`}>
                      {STATUT_ICON[statutLabel] || <AlertCircle className="h-3 w-3" />}{statutLabel}
                    </span>
                    <button className="opacity-0 group-hover:opacity-100 transition-opacity p-1.5 text-slate-400 hover:text-indigo-600 hover:bg-indigo-50 rounded-lg">
                      <FileCheck className="h-4 w-4" />
                    </button>
                  </div>
                </div>
              </motion.div>
            );
          })}
        </div>
      )}

      {/* Pagination */}
      {!loading && totalPages > 1 && (
        <div className="flex items-center justify-center gap-2 pt-2">
          <button onClick={() => fetchDocuments(page - 1)} disabled={page === 0}
            className="p-2 rounded-xl border border-slate-200 text-slate-500 hover:bg-slate-50 disabled:opacity-40 disabled:cursor-not-allowed transition-all">
            <ChevronLeft className="h-4 w-4" />
          </button>
          <span className="text-sm font-semibold text-slate-600 px-2">Page {page + 1} / {totalPages}</span>
          <button onClick={() => fetchDocuments(page + 1)} disabled={page >= totalPages - 1}
            className="p-2 rounded-xl border border-slate-200 text-slate-500 hover:bg-slate-50 disabled:opacity-40 disabled:cursor-not-allowed transition-all">
            <ChevronRight className="h-4 w-4" />
          </button>
        </div>
      )}

      {/* Modal */}
      <AnimatePresence>
        {showModal && (
          <>
            <motion.div initial={{ opacity: 0 }} animate={{ opacity: 1 }} exit={{ opacity: 0 }}
              onClick={closeModal} className="fixed inset-0 bg-slate-900/50 backdrop-blur-sm z-40" />
            <motion.div initial={{ opacity: 0, scale: 0.95, y: 20 }} animate={{ opacity: 1, scale: 1, y: 0 }}
              exit={{ opacity: 0, scale: 0.95, y: 20 }} transition={{ type: 'spring', damping: 25, stiffness: 300 }}
              className="fixed inset-0 z-50 flex items-center justify-center p-4">
              <div className="bg-white rounded-2xl shadow-2xl w-full max-w-md overflow-hidden">
                {/* Modal header */}
                <div className="flex items-center justify-between px-6 py-5 border-b border-slate-100">
                  <div>
                    <h3 className="text-base font-black text-slate-800">Ajouter un document</h3>
                    <p className="text-xs text-slate-400 mt-0.5">Sélectionnez le type et le fichier</p>
                  </div>
                  <button onClick={closeModal} disabled={uploading}
                    className="p-2 text-slate-400 hover:text-slate-600 hover:bg-slate-100 rounded-xl transition-colors disabled:opacity-40">
                    <X className="h-5 w-5" />
                  </button>
                </div>

                {/* Modal body */}
                <div className="p-6 space-y-5">
                  <div>
                    <label className="block text-xs font-bold text-slate-600 uppercase tracking-wider mb-1.5">
                      Type de document <span className="text-red-400">*</span>
                    </label>
                    <select value={modalType} onChange={e => setModalType(e.target.value)} disabled={uploading}
                      className="w-full px-3.5 py-2.5 text-sm bg-white border border-slate-200 rounded-xl text-slate-800 focus:outline-none focus:ring-2 focus:ring-indigo-400 focus:border-transparent transition disabled:opacity-60">
                      {TYPE_OPTIONS.map(t => <option key={t} value={t}>{TYPE_LABEL[t]}</option>)}
                    </select>
                  </div>

                  <div>
                    <label className="block text-xs font-bold text-slate-600 uppercase tracking-wider mb-1.5">
                      Fichier <span className="text-red-400">*</span>
                    </label>
                    <div onClick={() => !uploading && fileInputRef.current?.click()}
                      onDragOver={e => { e.preventDefault(); if (!uploading) setIsDragging(true); }}
                      onDragLeave={() => setIsDragging(false)} onDrop={handleDrop}
                      className={`border-2 border-dashed rounded-xl p-6 text-center cursor-pointer transition-all ${
                        isDragging ? 'border-indigo-400 bg-indigo-50' :
                        modalFile  ? 'border-emerald-300 bg-emerald-50' :
                                     'border-slate-200 hover:border-indigo-300 hover:bg-slate-50'
                      } ${uploading ? 'cursor-not-allowed opacity-60' : ''}`}>
                      {modalFile ? (
                        <>
                          <FileCheck className="h-8 w-8 text-emerald-500 mx-auto mb-2" />
                          <p className="text-sm font-bold text-emerald-700 truncate px-2">{modalFile.name}</p>
                          <p className="text-xs text-emerald-500 mt-0.5">{(modalFile.size / 1024).toFixed(0)} Ko · Cliquez pour changer</p>
                        </>
                      ) : (
                        <>
                          <Upload className="h-8 w-8 text-slate-300 mx-auto mb-2" />
                          <p className="text-sm font-semibold text-slate-500">
                            Glissez un fichier ou <span className="text-indigo-600 font-bold">parcourir</span>
                          </p>
                          <p className="text-xs text-slate-400 mt-0.5">PDF, JPG, PNG, DOC · 10 Mo max</p>
                        </>
                      )}
                    </div>
                    <input ref={fileInputRef} type="file" accept=".pdf,.jpg,.jpeg,.png,.doc,.docx" className="hidden"
                      onChange={e => { const f = e.target.files?.[0]; if (f) handleFileSelected(f); e.target.value = ''; }} />
                  </div>

                  {uploadError && (
                    <div className="flex items-center gap-2 px-3 py-2.5 bg-red-50 border border-red-200 rounded-xl">
                      <AlertCircle className="h-4 w-4 text-red-500 shrink-0" />
                      <p className="text-xs font-semibold text-red-600">{uploadError}</p>
                    </div>
                  )}
                </div>

                {/* Modal footer */}
                <div className="flex items-center justify-end gap-3 px-6 py-4 bg-slate-50 border-t border-slate-100">
                  <button onClick={closeModal} disabled={uploading}
                    className="px-5 py-2.5 text-sm font-semibold text-slate-600 hover:text-slate-800 hover:bg-slate-100 rounded-xl transition-all disabled:opacity-40">
                    Annuler
                  </button>
                  <button onClick={handleSubmit} disabled={uploading || !modalFile}
                    className="flex items-center gap-2 px-5 py-2.5 bg-indigo-600 hover:bg-indigo-700 text-white text-sm font-bold rounded-xl transition-all shadow-md shadow-indigo-200 disabled:opacity-50 disabled:cursor-not-allowed">
                    {uploading
                      ? <><Loader2 className="h-4 w-4 animate-spin" /> Envoi en cours...</>
                      : <><Plus className="h-4 w-4" /> Enregistrer</>}
                  </button>
                </div>
              </div>
            </motion.div>
          </>
        )}
      </AnimatePresence>
    </div>
  );
};

export default Documents;
