package org.gestiontransfertetudiant.gestiontransfertetudiant.GestionUtilisateur;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.gestiontransfertetudiant.gestiontransfertetudiant.DemandeTransfert.DAO.entity.DemandeTransfert;
import org.gestiontransfertetudiant.gestiontransfertetudiant.DemandeTransfert.DAO.repository.DemandeTransfertRepository;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionEtudiant.DAO.entity.*;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionEtudiant.DAO.repository.*;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionFraude.DAO.entity.Anomalie;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionFraude.DAO.Repository.AnomalieRepository;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionUtilisateur.DAO.entity.*;
import org.gestiontransfertetudiant.gestiontransfertetudiant.GestionUtilisateur.DAO.repository.*;
import org.springframework.boot.CommandLineRunner;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.UUID;

@Slf4j
@Component
@RequiredArgsConstructor
public class DataInitializer implements CommandLineRunner {

    private final RoleRepository roleRepository;
    private final UtilisateurRepository utilisateurRepository;
    private final UtilisateurRoleRepository utilisateurRoleRepository;
    private final ProfilRepository profilRepository;
    private final PasswordEncoder passwordEncoder;

    private final EtudiantRepository etudiantRepository;
    private final ParcoursAcademiqueRepository parcoursAcademiqueRepository;
    private final UniteEnseignementRepository ueRepository;
    private final NoteRepository noteRepository;
    private final EtablissementAnterieurRepository etabAnterieurRepository;
    private final DemandeTransfertRepository demandeRepository;
    private final AnomalieRepository anomalieRepository;

    @Override
    @Transactional
    public void run(String... args) {
        log.info("=== Initialisation des données (30 Étudiants RDC) ===");

        Role adminRole = createRoleIfNotFound("ADMIN", "Administrateur système");
        Role agentRole = createRoleIfNotFound("AGENT", "Agent académique");
        createRoleIfNotFound("ETUDIANT", "Étudiant standard");
        createRoleIfNotFound("COMMISSAIRE", "Membre de la commission");

        createUtilisateurIfNotFound("admin", "admin", adminRole, "Administrateur", "Système", "admin@gestion.local");
        createUtilisateurIfNotFound("agent", "agent", agentRole, "Agent", "Académique", "agent@gestion.local");

        // 20 ÉTUDIANTS AVEC SUCCÈS
        String[][] successStudents = {
            {"mouamba.jean", "Jean", "Mouamba", "UNIKIN", "Kinshasa", "E2024001", "MAT-782"},
            {"ilunga.marie", "Marie", "Ilunga", "UNILU", "Lubumbashi", "E2024002", "MAT-901"},
            {"mumbere.eric", "Eric", "Mumbere", "UNIGOM", "Goma", "E2024003", "MAT-442"},
            {"bakongo.sarah", "Sarah", "Bakongo", "UPC", "Kinshasa", "E2024004", "MAT-112"},
            {"kavira.alice", "Alice", "Kavira", "UCB", "Bukavu", "E2024005", "MAT-556"},
            {"ngoy.david", "David", "Ngoy", "UNIKIS", "Kisangani", "E2024006", "MAT-223"},
            {"kalala.patrick", "Patrick", "Kalala", "UCC", "Kinshasa", "E2024007", "MAT-889"},
            {"mukendi.esther", "Esther", "Mukendi", "UNIKIN", "Kinshasa", "E2024008", "MAT-334"},
            {"lufungula.paul", "Paul", "Lufungula", "UNILU", "Lubumbashi", "E2024009", "MAT-667"},
            {"kapinga.claire", "Claire", "Kapinga", "UNIGOM", "Goma", "E2024010", "MAT-998"},
            {"mabiala.freddy", "Freddy", "Mabiala", "UNIKIS", "Kisangani", "E2024011", "MAT-123"},
            {"nzuzi.rebecca", "Rebecca", "Nzuzi", "UCB", "Bukavu", "E2024012", "MAT-456"},
            {"tshimanga.marc", "Marc", "Tshimanga", "UPC", "Kinshasa", "E2024013", "MAT-789"},
            {"yav.berthe", "Berthe", "Yav", "UCC", "Kinshasa", "E2024014", "MAT-012"},
            {"badibanga.joel", "Joel", "Badibanga", "UNIKIN", "Kinshasa", "E2024015", "MAT-345"},
            {"mulumba.ruth", "Ruth", "Mulumba", "UNILU", "Lubumbashi", "E2024016", "MAT-678"},
            {"kabasele.simon", "Simon", "Kabasele", "UNIGOM", "Goma", "E2024017", "MAT-901"},
            {"lukeni.grace", "Grace", "Lukeni", "UNIKIS", "Kisangani", "E2024018", "MAT-234"},
            {"biaya.felix", "Felix", "Biaya", "UCB", "Bukavu", "E2024019", "MAT-567"},
            {"ndomansi.marc", "Marc", "Ndomansi", "UPC", "Kinshasa", "E2024020", "MAT-890"}
        };

        // 10 ÉTUDIANTS AVEC ÉCHECS
        String[][] failureStudents = {
            {"tshibala.remi", "Rémi", "Tshibala", "UNIKIN", "Kinshasa", "F2024001", "MAT-FAIL-01"},
            {"kahindo.joy", "Joy", "Kahindo", "UNIGOM", "Goma", "F2024002", "MAT-FAIL-02"},
            {"mutombo.elie", "Elie", "Mutombo", "UNILU", "Lubumbashi", "F2024003", "MAT-FAIL-03"},
            {"nguizani.blaise", "Blaise", "Nguizani", "UPC", "Kinshasa", "F2024004", "MAT-FAIL-04"},
            {"bokila.lydie", "Lydie", "Bokila", "UCB", "Bukavu", "F2024005", "MAT-FAIL-05"},
            {"mpaka.henri", "Henri", "Mpaka", "UNIKIS", "Kisangani", "F2024006", "MAT-FAIL-06"},
            {"kinzanza.noella", "Noella", "Kinzanza", "UCC", "Kinshasa", "F2024007", "MAT-FAIL-07"},
            {"basila.gerard", "Gérard", "Basila", "UNIKIN", "Kinshasa", "F2024008", "MAT-FAIL-08"},
            {"mwaku.fifi", "Fifi", "Mwaku", "UNILU", "Lubumbashi", "F2024009", "MAT-FAIL-09"},
            {"lodja.serge", "Serge", "Lodja", "UNIGOM", "Goma", "F2024010", "MAT-FAIL-10"}
        };

        for (String[] d : successStudents) createStudentWithDRCData(d[0], d[1], d[2], d[3], d[4], d[5], d[6], true);
        for (String[] d : failureStudents) createStudentWithDRCData(d[0], d[1], d[2], d[3], d[4], d[5], d[6], false);

        if (demandeRepository.count() == 0) {
            initDashboardData();
        }

        log.info("=== Initialisation terminée : 30 profils et activités Dashboard prêts ===");
    }

    private void initDashboardData() {
        for (int i = 0; i < 5; i++) createSampleDemande("SOUMISE", "Changement de ville");
        for (int i = 0; i < 4; i++) createSampleDemande("ACCEPTEE", "Rapprochement familial");
        for (int i = 0; i < 3; i++) createSampleDemande("REFUSEE", "Motif insuffisant");

        createSampleAnomalie("Double Inscription", "CRITIQUE", "Tentative d'inscription multiple détectée.");
        createSampleAnomalie("Incohérence de Notes", "AVERTISSEMENT", "Écart suspect entre semestres.");
        createSampleAnomalie("Document Suspect", "CRITIQUE", "Modèle de sceau non conforme.");
        createSampleAnomalie("Identité Multiple", "AVERTISSEMENT", "Plusieurs matricules pour un nom.");
    }

    private void createSampleDemande(String statut, String motif) {
        etudiantRepository.findAll().stream().findFirst().ifPresent(e -> {
            demandeRepository.save(DemandeTransfert.builder()
                .statut(statut)
                .motif(motif)
                .dateDemande(LocalDate.now().minusDays((long)(Math.random() * 10)))
                .etudiant(e)
                .build());
        });
    }

    private void createSampleAnomalie(String type, String niveau, String msg) {
        anomalieRepository.save(Anomalie.builder()
            .typeAnomalie(type)
            .niveau(niveau)
            .message(msg)
            .dateDetection(LocalDateTime.now())
            .resolue(false)
            .entiteType("ETUDIANT")
            .build());
    }

    private void createStudentWithDRCData(String login, String prenom, String nom, String univ, String ville, String numEtu, String matricule, boolean success) {
        if (etudiantRepository.findByNumeroEtudiant(numEtu).isPresent()) return;

        Utilisateur user = createUtilisateurIfNotFound(login, "password", roleRepository.findByNom("ETUDIANT").get(), nom, prenom, login + "@etudiant.cd");
        Profil p = profilRepository.findByUtilisateurId(user.getUtilisateurId()).get();
        p.setMatriculeNational(matricule);
        profilRepository.save(p);

        Etudiant e = Etudiant.builder().numeroEtudiant(numEtu).dateInscription(LocalDate.now().minusYears(1)).parcoursActuel("Génie Informatique").niveau(success ? "L3" : "L1").utilisateur(user).build();
        e = etudiantRepository.save(e);

        etabAnterieurRepository.save(EtablissementAnterieur.builder().nom(univ).ville(ville).pays("RDC").anneeDebut(2021).anneeFin(2023).etudiant(e).build());

        if (success) {
            ParcoursAcademique pa = createParcours(e, "2023-2024", "Validé", 14.5);
            createDRCNotes(pa, "L2", 13, 6); 
        } else {
            ParcoursAcademique pa = createParcours(e, "2023-2024", "Échoué", 7.2);
            createDRCNotes(pa, "L1", 5, 4); 
        }
    }

    private ParcoursAcademique createParcours(Etudiant e, String annee, String statut, double moy) {
        return parcoursAcademiqueRepository.save(ParcoursAcademique.builder().anneeUniversitaire(annee).statut(statut).moyenne(BigDecimal.valueOf(moy)).etudiant(e).build());
    }

    private void createDRCNotes(ParcoursAcademique p, String niveau, double base, double varience) {
        UniteEnseignement ue1 = createUEIfNotFound("INF-" + niveau + "-01", "Programmation " + niveau, 6);
        UniteEnseignement ue2 = createUEIfNotFound("MAT-" + niveau + "-01", "Mathématiques " + niveau, 6);
        createNote(p, ue1, base + Math.random() * varience);
        createNote(p, ue2, (base - 2) + Math.random() * varience);
    }

    private Role createRoleIfNotFound(String nom, String description) {
        return roleRepository.findByNom(nom).orElseGet(() -> roleRepository.save(Role.builder().nom(nom).description(description).build()));
    }

    private Utilisateur createUtilisateurIfNotFound(String login, String password, Role role, String nom, String prenom, String email) {
        Utilisateur user = utilisateurRepository.findByLogin(login).orElseGet(() -> utilisateurRepository.save(Utilisateur.builder().login(login).motDePasseHash(passwordEncoder.encode(password)).actif(true).build()));
        if (profilRepository.findByUtilisateurId(user.getUtilisateurId()).isEmpty()) {
            profilRepository.save(Profil.builder().nom(nom).prenom(prenom).email(email).fonction(role.getNom()).utilisateur(user).build());
        }
        if (utilisateurRoleRepository.findByUtilisateurId(user.getUtilisateurId()).stream().noneMatch(ur -> ur.getRole().getNom().equals(role.getNom()))) {
            utilisateurRoleRepository.save(new UtilisateurRole(new UtilisateurRoleId(user.getUtilisateurId(), role.getId()), user, role));
        }
        return user;
    }

    private UniteEnseignement createUEIfNotFound(String code, String intitule, int credits) {
        return ueRepository.findByCode(code).orElseGet(() -> ueRepository.save(UniteEnseignement.builder().code(code).intitule(intitule).credits(credits).coefficient(1).build()));
    }

    private void createNote(ParcoursAcademique parcours, UniteEnseignement ue, double valeur) {
        noteRepository.save(Note.builder().valeur(BigDecimal.valueOf(valeur)).session("Normale").dateObtention(LocalDate.now()).parcoursAcademique(parcours).uniteEnseignement(ue).build());
    }
}
