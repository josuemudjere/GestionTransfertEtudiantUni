import api from './axiosConfig';

export interface DocumentDTO {
  id: string;
  nom: string;
  type: string;
  cheminStockage: string;
  hash: string;
  dateDepot: string;
  statut: string;
}

export interface PageResponse<T> {
  content: T[];
  totalElements: number;
  totalPages: number;
  number: number;
  size: number;
}

export const documentApi = {
  listerTous: (page = 0, size = 20): Promise<PageResponse<DocumentDTO>> =>
    api.get('/admin/documents', { params: { page, size } }).then(r => r.data),

  ajouter: (type: string, fichier: File): Promise<DocumentDTO> => {
    const form = new FormData();
    form.append('type', type);
    form.append('fichier', fichier);
    return api.post('/admin/documents/ajouter', form, {
      headers: { 'Content-Type': 'multipart/form-data' },
    }).then(r => r.data);
  },

  archiver: (id: string): Promise<void> =>
    api.post(`/admin/documents/${id}/archiver`).then(r => r.data),
};
