package org.gestiontransfertetudiant.gestiontransfertetudiant.GestionDocument.CONTROLLER;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionDocument.DAO.dto.request.DocumentRequestDTO;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionDocument.DAO.dto.response.DocumentResponseDTO;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionDocument.SERVICE.IDocumentMetier;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionUtilisateur.SERVICE.securty.RestSecurityUtils;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/admin/documents")
@RequiredArgsConstructor
@PreAuthorize("hasRole('ADMIN')")
@Tag(name = "Documents administrateur", description = "API de supervision et de traitement des documents")
public class AdminDocumentRestController {

    private final IDocumentMetier documentMetier;

    @GetMapping
    @Operation(summary = "Lister tous les documents", description = "Retourne tous les documents en pagination.")
    public ResponseEntity<Page<DocumentResponseDTO>> listerTousLesDocuments(
            @RequestParam(defaultValue = "0") int page,
            @RequestParam(defaultValue = "20") int size) {
        return ResponseEntity.ok(documentMetier.listerTousLesDocuments(PageRequest.of(page, size)));
    }

    @PostMapping(value = "/ajouter", consumes = MediaType.MULTIPART_FORM_DATA_VALUE)
    @Operation(summary = "Ajouter un document", description = "Permet à l'admin d'ajouter un document.")
    public ResponseEntity<DocumentResponseDTO> ajouterDocument(@Valid @ModelAttribute DocumentRequestDTO request) {
        UUID userId = RestSecurityUtils.getCurrentUserId();
        return ResponseEntity.status(201).body(documentMetier.deposerDocument(request, userId));
    }

    @GetMapping("/{id}")
    @Operation(summary = "Vérifier un document", description = "Consulte le document et son état.")
    public ResponseEntity<?> consulterDocument(@PathVariable UUID id) {
        return ResponseEntity.ok(documentMetier.consulterDocument(id));
    }

    @PostMapping("/{id}/signer")
    @Operation(summary = "Signer électroniquement", description = "Ajoute une signature électronique à un document.")
    public ResponseEntity<Void> signerDocument(@PathVariable UUID id,
                                               @RequestParam String signature) {
        documentMetier.signerElectroniquement(id, signature);
        return ResponseEntity.ok().build();
    }

    @PostMapping("/{id}/archiver")
    @Operation(summary = "Archiver un document", description = "Archive définitivement un document.")
    public ResponseEntity<Void> archiverDocument(@PathVariable UUID id) {
        documentMetier.archiverDocument(id);
        return ResponseEntity.ok().build();
    }

    @GetMapping("/{id}/detecter-falsification")
    @Operation(summary = "Détecter falsification", description = "Lance une vérification de falsification pour un document.")
    public ResponseEntity<Void> detecterFalsification(@PathVariable UUID id) {
        documentMetier.detecterFalsification(id);
        return ResponseEntity.ok().build();
    }
}
