package org.gestiontransfertetudiant.gestiontransfertetudiant.GestionEtudiant.CONTROLLER;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.gestiontransfertetudiant.gestiontransfertetudiant.DemandeTransfert.SERVICE.ITransfertMetier;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionEtudiant.DAO.repository.EtudiantRepository;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionFraude.SERVICE.IFraudeMetier;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequiredArgsConstructor
@Tag(name = "Dashboard", description = "Statistiques consolidées pour le tableau de bord")
public class DashboardRestController {

    private final ITransfertMetier transfertMetier;
    private final IFraudeMetier fraudeMetier;
    private final EtudiantRepository etudiantRepository;

    @GetMapping("/dashboard/stats")
    @PreAuthorize("hasRole('ADMIN') or hasRole('AGENT')")
    @Operation(summary = "Statistiques consolidées", description = "Retourne les chiffres clés pour le dashboard.")
    public ResponseEntity<?> getDashboardStats() {
        return ResponseEntity.ok(Map.of(
            "totalDemandes", transfertMetier.getTotalTransferts(),
            "actifs", etudiantRepository.count(),
            "anomalies", fraudeMetier.getStatistiques().getTotalAnomalies(),
            "pending", transfertMetier.getTransfertsByStatut("SOUMISE")
        ));
    }
}
