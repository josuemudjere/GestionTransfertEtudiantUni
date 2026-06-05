package org.gestiontransfertetudiant.gestiontransfertetudiant.GestionEtudiant.DAO.dto.reponse;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ParcoursAcademiqueResponseDTO {
    private UUID id;
    private String anneeUniversitaire;
    private BigDecimal moyenne;
    private String statut;
    private List<NoteResponseDTO> notes;
    private List<CreditResponseDTO> credits;
}
