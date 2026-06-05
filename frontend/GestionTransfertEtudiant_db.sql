-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 04, 2026 at 11:09 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `GestionTransfertEtudiant_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `alerte`
--

CREATE TABLE `alerte` (
  `id` binary(16) NOT NULL,
  `commentaire_traitement` varchar(255) DEFAULT NULL,
  `date_creation` datetime(6) DEFAULT NULL,
  `entite_id` binary(16) DEFAULT NULL,
  `entite_type` varchar(255) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `niveau` varchar(255) DEFAULT NULL,
  `traitee` bit(1) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `regle_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `anomalie`
--

CREATE TABLE `anomalie` (
  `id` binary(16) NOT NULL,
  `commentaire_resolution` varchar(255) DEFAULT NULL,
  `date_detection` datetime(6) DEFAULT NULL,
  `date_resolution` datetime(6) DEFAULT NULL,
  `entite_concernee_id` binary(16) DEFAULT NULL,
  `entite_type` varchar(255) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `niveau` varchar(255) DEFAULT NULL,
  `resolue` bit(1) DEFAULT NULL,
  `type_anomalie` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `anomalie`
--

INSERT INTO `anomalie` (`id`, `commentaire_resolution`, `date_detection`, `date_resolution`, `entite_concernee_id`, `entite_type`, `message`, `niveau`, `resolue`, `type_anomalie`) VALUES
(0x7dba740ec56148b5a230d4eed48e8f51, NULL, '2026-06-04 09:47:11.000000', NULL, NULL, 'ETUDIANT', 'Plusieurs matricules pour un nom.', 'AVERTISSEMENT', b'0', 'Identité Multiple'),
(0xbf06415e42f644628491d020a5657733, NULL, '2026-06-04 09:47:11.000000', NULL, NULL, 'ETUDIANT', 'Modèle de sceau non conforme.', 'CRITIQUE', b'0', 'Document Suspect'),
(0xd74ae6562649491aaf892f2a92ec30eb, NULL, '2026-06-04 09:47:11.000000', NULL, NULL, 'ETUDIANT', 'Tentative d\'inscription multiple détectée.', 'CRITIQUE', b'0', 'Double Inscription'),
(0xfcc78461d5bd4bae8c9292afa4b8c6e7, NULL, '2026-06-04 09:47:11.000000', NULL, NULL, 'ETUDIANT', 'Écart suspect entre semestres.', 'AVERTISSEMENT', b'0', 'Incohérence de Notes');

-- --------------------------------------------------------

--
-- Table structure for table `audit_log`
--

CREATE TABLE `audit_log` (
  `id` binary(16) NOT NULL,
  `action` varchar(255) DEFAULT NULL,
  `adresseip` varchar(255) DEFAULT NULL,
  `date_action` datetime(6) DEFAULT NULL,
  `details` varchar(2000) DEFAULT NULL,
  `entite_id` varchar(255) DEFAULT NULL,
  `entite_type` varchar(255) DEFAULT NULL,
  `utilisateur_login` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `audit_log`
--

INSERT INTO `audit_log` (`id`, `action`, `adresseip`, `date_action`, `details`, `entite_id`, `entite_type`, `utilisateur_login`) VALUES
(0x2e5206528d9142d1a28f8181d3858804, 'LOGIN_SUCCESS', '', '2026-06-04 07:52:32.000000', 'Connexion réussie', NULL, 'Authentication', 'admin'),
(0x3af0a0cb72d24af197e442a71caff2e3, 'LOGIN_SUCCESS', '', '2026-06-04 08:45:01.000000', 'Connexion réussie', NULL, 'Authentication', 'agent'),
(0x3de76bd97fe84069a356e3c3825ff9f9, 'LOGIN_SUCCESS', '', '2026-06-04 08:45:49.000000', 'Connexion réussie', NULL, 'Authentication', 'admin'),
(0x4e858d9138554f408299f8498cd54077, 'LOGIN_SUCCESS', '', '2026-06-04 08:42:44.000000', 'Connexion réussie', NULL, 'Authentication', 'admin'),
(0x79ed538218374270bb2ee56f5e079c3d, 'LOGIN_SUCCESS', '', '2026-06-04 09:13:12.000000', 'Connexion réussie', NULL, 'Authentication', 'agent'),
(0xb80ca0f37bb24fd1bb4fbaca978021c3, 'LOGIN_SUCCESS', '', '2026-06-04 09:03:09.000000', 'Connexion réussie', NULL, 'Authentication', 'admin'),
(0xd1ef26ab86194509b7ac1be3bc0efa96, 'LOGIN_SUCCESS', '', '2026-06-04 09:57:11.000000', 'Connexion réussie', NULL, 'Authentication', 'agent'),
(0xd3d0c8c87a354efeae58eb7a6afa4420, 'LOGIN_SUCCESS', '', '2026-06-04 08:46:40.000000', 'Connexion réussie', NULL, 'Authentication', 'agent'),
(0xdf2b974ac1214db0982b84c7334402cb, 'LOGIN_SUCCESS', '', '2026-06-04 10:08:52.000000', 'Connexion réussie', NULL, 'Authentication', 'agent'),
(0xe09dd8ac9f1e480286ffd38bb2927fa8, 'LOGIN_SUCCESS', '', '2026-06-04 08:42:27.000000', 'Connexion réussie', NULL, 'Authentication', 'agent');

-- --------------------------------------------------------

--
-- Table structure for table `cours_equivalent`
--

CREATE TABLE `cours_equivalent` (
  `id` binary(16) NOT NULL,
  `code_cours_cible` varchar(255) DEFAULT NULL,
  `code_cours_origine` varchar(255) DEFAULT NULL,
  `credits` int(11) DEFAULT NULL,
  `intitule_cours_cible` varchar(255) DEFAULT NULL,
  `intitule_cours_origine` varchar(255) DEFAULT NULL,
  `equivalence_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `credit`
--

CREATE TABLE `credit` (
  `id` binary(16) NOT NULL,
  `annee` varchar(255) DEFAULT NULL,
  `nombre` int(11) DEFAULT NULL,
  `statut` varchar(255) DEFAULT NULL,
  `parcours_academique_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `demande_transfert`
--

CREATE TABLE `demande_transfert` (
  `id` binary(16) NOT NULL,
  `commentaire_refus` varchar(255) DEFAULT NULL,
  `date_demande` date DEFAULT NULL,
  `motif` varchar(255) DEFAULT NULL,
  `statut` varchar(255) DEFAULT NULL,
  `etudiant_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `demande_transfert`
--

INSERT INTO `demande_transfert` (`id`, `commentaire_refus`, `date_demande`, `motif`, `statut`, `etudiant_id`) VALUES
(0x102e11e7433c4c769eb998995e1b4f54, NULL, '2026-05-27', 'Changement de ville', 'SOUMISE', 0x06a2fb0032964fafacb7b088deafef8e),
(0x156ae69be57a4b8db892a49742d9a238, NULL, '2026-06-01', 'Changement de ville', 'SOUMISE', 0x06a2fb0032964fafacb7b088deafef8e),
(0x159597f7d90d4cdaaa3437562e7829f5, NULL, '2026-05-29', 'Motif insuffisant', 'REFUSEE', 0x06a2fb0032964fafacb7b088deafef8e),
(0x4842713a556a42ed8708801a474cfd4a, NULL, '2026-05-30', 'Rapprochement familial', 'ACCEPTEE', 0x06a2fb0032964fafacb7b088deafef8e),
(0x58d3d5042046409e9dbaaf901bffd41c, NULL, '2026-06-02', 'Rapprochement familial', 'ACCEPTEE', 0x06a2fb0032964fafacb7b088deafef8e),
(0x6904eae4e25344f7a3e7cc9308b9d4bf, NULL, '2026-05-27', 'Changement de ville', 'SOUMISE', 0x06a2fb0032964fafacb7b088deafef8e),
(0x7228a1fe9bf6427fbb0f4e08776f8d4f, NULL, '2026-06-04', 'Motif insuffisant', 'REFUSEE', 0x06a2fb0032964fafacb7b088deafef8e),
(0x7f805c51d7694c25b1e3327ce488a2e4, NULL, '2026-05-31', 'Rapprochement familial', 'ACCEPTEE', 0x06a2fb0032964fafacb7b088deafef8e),
(0xa426dfa945b4426e9f04ab88f18cd924, NULL, '2026-05-31', 'Rapprochement familial', 'ACCEPTEE', 0x06a2fb0032964fafacb7b088deafef8e),
(0xb0e6e38064214cfea0febc4e62260592, NULL, '2026-06-04', 'Changement de ville', 'SOUMISE', 0x06a2fb0032964fafacb7b088deafef8e),
(0xc5ace0152af0479388149b712008de99, NULL, '2026-06-02', 'Motif insuffisant', 'REFUSEE', 0x06a2fb0032964fafacb7b088deafef8e),
(0xc62e4fcf065f452c9e663fb6bb24316e, NULL, '2026-05-30', 'Changement de ville', 'SOUMISE', 0x06a2fb0032964fafacb7b088deafef8e);

-- --------------------------------------------------------

--
-- Table structure for table `document`
--

CREATE TABLE `document` (
  `id` binary(16) NOT NULL,
  `chemin_stockage` varchar(255) DEFAULT NULL,
  `date_depot` datetime(6) DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL,
  `proprietaire_id` binary(16) NOT NULL,
  `signature` varchar(255) DEFAULT NULL,
  `statut` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `equivalence`
--

CREATE TABLE `equivalence` (
  `id` binary(16) NOT NULL,
  `commentaire` varchar(255) DEFAULT NULL,
  `statut` varchar(255) DEFAULT NULL,
  `demande_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `etablissement_anterieur`
--

CREATE TABLE `etablissement_anterieur` (
  `id` binary(16) NOT NULL,
  `annee_debut` int(11) DEFAULT NULL,
  `annee_fin` int(11) DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL,
  `pays` varchar(255) DEFAULT NULL,
  `ville` varchar(255) DEFAULT NULL,
  `etudiant_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `etablissement_anterieur`
--

INSERT INTO `etablissement_anterieur` (`id`, `annee_debut`, `annee_fin`, `nom`, `pays`, `ville`, `etudiant_id`) VALUES
(0x00bc9e661ab246eb987e3e2811f0f0ac, 2021, 2023, 'UNILU', 'RDC', 'Lubumbashi', 0xd26dd014acf542bcbed34ef3fb36ec97),
(0x01004a53c8064e9ca8d3320cf5925cad, 2021, 2023, 'UNIKIN', 'RDC', 'Kinshasa', 0x30985707d4c14987a26c47a453701045),
(0x087db3c955474bbdac82aa760de3d19a, 2021, 2023, 'UCB', 'RDC', 'Bukavu', 0x15d5ef3faa2f4dcf9144892b1b82b52d),
(0x0911c24a2778410cbd7a0c128b38eca5, 2021, 2023, 'UNIKIN', 'RDC', 'Kinshasa', 0x0a3cf0a826f144e9b292ef5b01c2ddf5),
(0x0b835fdb79104e999090806d690b4876, 2021, 2023, 'UCC', 'RDC', 'Kinshasa', 0x06a2fb0032964fafacb7b088deafef8e),
(0x19ec05f2f33b4526b44cf5af2e1eb1b2, 2021, 2023, 'Université de Kinshasa', 'RDC', 'Kinshasa', 0x2c76037ed7ce4d0e93cf36b4233e52ae),
(0x1b3f22b6b2e54c4ab3a3e841e42c5e60, 2021, 2023, 'UNIKIN', 'RDC', 'Kinshasa', 0xebf8383e3f4440278b1217e2e3d0421a),
(0x205a6484b9284ee3bf602183ae140dc1, 2021, 2023, 'UPC', 'RDC', 'Kinshasa', 0x4188db2b15af4744987dc77c76c62519),
(0x224ecc291f35418086bda1515336f6ab, 2021, 2023, 'UNIKIS', 'RDC', 'Kisangani', 0x6d2583966e3c43758e998fc48e2d4ff5),
(0x2ecf1e3c7f434cf2aa1a8a10ab0129e6, 2021, 2023, 'UPC', 'RDC', 'Kinshasa', 0xacf0eef77d484b9e88519bd598c04736),
(0x32c083adc017485f85d19c9d9810b34e, 2021, 2023, 'UNIGOM', 'RDC', 'Goma', 0x16e1d8d39feb4de183e5f562936514b7),
(0x3d8469a630d84f6085308b0ad1a2a001, 2021, 2023, 'UNIKIS', 'RDC', 'Kisangani', 0xf79f4133fbda4bf2ac2ac36d373b6a66),
(0x479eca52922646778e8b5ea39a2edb68, 2021, 2023, 'UNIGOM', 'RDC', 'Goma', 0xb9abe27e8266408182ae8ff90a27533b),
(0x4c9b49ad89a741fa9854dc37dc8cd87e, 2021, 2023, 'Université de Kinshasa', 'RDC', 'Kinshasa', 0x693c2321f0f847b8bf70c3329cef89da),
(0x5582cac2a4dd4ccf81c1d7bdb64d1ad4, 2021, 2023, 'UNIKIN', 'RDC', 'Kinshasa', 0x964a2583ed724c2f868d65a5a2b81716),
(0x6d1876d92e114a3ea08bfb1fc64bc51a, 2021, 2023, 'UCB', 'RDC', 'Bukavu', 0x7aa8592a7a5a4ad1b53925c997f8ded3),
(0x6deedaa87a53467db4510fc799585c95, 2021, 2023, 'UNIGOM', 'RDC', 'Goma', 0x836c64cd02d1458c9889fad6b79245c0),
(0x6edb4fcb52d54f16af06ccfd591070d4, 2021, 2023, 'UNIKIS', 'RDC', 'Kisangani', 0x3572de24e9dd4a90915a8e49cc24e5f2),
(0x7a6e4f03344b46a2bed1e10784a0984e, 2021, 2023, 'UCB', 'RDC', 'Bukavu', 0x7a50043c5dd4464ba3b1f8aecfcdc40e),
(0x81f93f57c4834737a7a8b54b79d10959, 2021, 2023, 'UNILU', 'RDC', 'Lubumbashi', 0x21627f57d1004ff79c3595d40e26555b),
(0x9af294d30fb641b580b2bcc5e34a0c2d, 2021, 2023, 'UCC', 'RDC', 'Kinshasa', 0x48d3a3488e054755bbcf233470855c28),
(0xac9ff82b9c1042e1b5a722ed289a2e48, 2021, 2023, 'UCB', 'RDC', 'Bukavu', 0x20051d7bf6934e74b3c3fcfe8fa438b0),
(0xad192002f4294e68829eeb06b2761702, 2021, 2023, 'UNIGOM', 'RDC', 'Goma', 0xae5cf16577ac46e4bc645bbb2339bf29),
(0xb43d7c93fb7a46b69f6c7e2b06371c9c, 2021, 2023, 'UNILU', 'RDC', 'Lubumbashi', 0x67dbf7cd90574feaa9054258b1e69c56),
(0xca32203be6834599bf72c6f80b414c09, 2021, 2023, 'UNILU', 'RDC', 'Lubumbashi', 0x9f036b5f428b49548f65c70ea177f2fb),
(0xd3cf7fbafaf7459b9a771a392bb9ac88, 2021, 2023, 'Université de Kinshasa', 'RDC', 'Kinshasa', 0x74ca86aac277493692c052afea67ea17),
(0xd64cec738f0b412ba0b059d06254c3f0, 2021, 2023, 'UNIKIS', 'RDC', 'Kisangani', 0xd1291fe2f0d74d618daa98b06a966ec7),
(0xe51cb6edcfb6400b8b0d24b61ce00bca, 2021, 2023, 'UPC', 'RDC', 'Kinshasa', 0x2f1bf2f233564e148bbf178571c7a925),
(0xe560b86d6967486ab8ada0fabd90feaf, 2021, 2023, 'UCC', 'RDC', 'Kinshasa', 0xb741156e96774a54944976d749fd4a32),
(0xf63865682e89445887ad6b5cdfc37fc8, 2021, 2023, 'UPC', 'RDC', 'Kinshasa', 0xd25d126cca5246bc96ff25d794fa78a7);

-- --------------------------------------------------------

--
-- Table structure for table `etape_validation`
--

CREATE TABLE `etape_validation` (
  `id` binary(16) NOT NULL,
  `ordre` int(11) DEFAULT NULL,
  `role_requis` varchar(255) DEFAULT NULL,
  `statut_minimum_requis` varchar(255) DEFAULT NULL,
  `workflow_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `etudiant`
--

CREATE TABLE `etudiant` (
  `id` binary(16) NOT NULL,
  `date_inscription` date DEFAULT NULL,
  `niveau` varchar(255) DEFAULT NULL,
  `numero_etudiant` varchar(255) NOT NULL,
  `parcours_actuel` varchar(255) DEFAULT NULL,
  `utilisateur_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `etudiant`
--

INSERT INTO `etudiant` (`id`, `date_inscription`, `niveau`, `numero_etudiant`, `parcours_actuel`, `utilisateur_id`) VALUES
(0x06a2fb0032964fafacb7b088deafef8e, '2024-06-04', 'L3', 'E2024007', 'Génie Informatique', 0xac1c0f2d40bb4c098b392824d83a7b6a),
(0x0a3cf0a826f144e9b292ef5b01c2ddf5, '2025-06-04', 'L1', 'F2024008', 'Génie Informatique', 0x80df9c9d689a4b99a76361be25c4aed7),
(0x15d5ef3faa2f4dcf9144892b1b82b52d, '2024-06-04', 'L3', 'E2024019', 'Génie Informatique', 0x30253f9b39044ef58a6e0d696e235f16),
(0x16e1d8d39feb4de183e5f562936514b7, '2024-06-04', 'L3', 'E2024010', 'Génie Informatique', 0x42284433d8e148fd80de4cbc9838139f),
(0x20051d7bf6934e74b3c3fcfe8fa438b0, '2024-06-04', 'L3', 'E2024005', 'Génie Informatique', 0xfee5952042914cb3ac76e29a96d65559),
(0x21627f57d1004ff79c3595d40e26555b, '2024-06-04', 'L3', 'E2024016', 'Génie Informatique', 0x6fd7463988f3431f904e02bb96f8689e),
(0x2c76037ed7ce4d0e93cf36b4233e52ae, '2025-06-04', 'L2', 'E2024003', 'Informatique', 0xeb2fcdb84cb54f378caa8b03bd7c8029),
(0x2f1bf2f233564e148bbf178571c7a925, '2025-06-04', 'L1', 'F2024004', 'Génie Informatique', 0x21ea8449af7040ffa248967671f970ec),
(0x30985707d4c14987a26c47a453701045, '2024-06-04', 'L3', 'E2024015', 'Génie Informatique', 0x9f87cae8929f495d9bf1e60be7a69124),
(0x3572de24e9dd4a90915a8e49cc24e5f2, '2024-06-04', 'L3', 'E2024018', 'Génie Informatique', 0xc5ebf0c2f4db45c483bb376ca846faf0),
(0x4188db2b15af4744987dc77c76c62519, '2024-06-04', 'L3', 'E2024020', 'Génie Informatique', 0x89ff712c872f44feab0a61161a9464ba),
(0x48d3a3488e054755bbcf233470855c28, '2025-06-04', 'L1', 'F2024007', 'Génie Informatique', 0xded9e8f4920e4d20b4e2ce43a2b346e0),
(0x67dbf7cd90574feaa9054258b1e69c56, '2025-06-04', 'L1', 'F2024009', 'Génie Informatique', 0xb9fa0e9409034427999d64b5cf21a04d),
(0x693c2321f0f847b8bf70c3329cef89da, '2025-06-04', 'L2', 'E2024001', 'Informatique', 0xc38d23ced8e44504998f1a382f11be29),
(0x6d2583966e3c43758e998fc48e2d4ff5, '2025-06-04', 'L1', 'F2024006', 'Génie Informatique', 0xcbf0a790babd4db78f9a42e162deadb7),
(0x74ca86aac277493692c052afea67ea17, '2025-06-04', 'L2', 'E2024002', 'Informatique', 0xf0afeff521c145c494929912f5cfbd4c),
(0x7a50043c5dd4464ba3b1f8aecfcdc40e, '2025-06-04', 'L1', 'F2024005', 'Génie Informatique', 0x011c0f6ea6284e72a4e8a6bd6d83328e),
(0x7aa8592a7a5a4ad1b53925c997f8ded3, '2024-06-04', 'L3', 'E2024012', 'Génie Informatique', 0xa19756c7f9044b8186e7b17ab97c258d),
(0x836c64cd02d1458c9889fad6b79245c0, '2025-06-04', 'L1', 'F2024002', 'Génie Informatique', 0x25d2670423994e8893389213b9673384),
(0x964a2583ed724c2f868d65a5a2b81716, '2024-06-04', 'L3', 'E2024008', 'Génie Informatique', 0x0ab12c13583c41e6b78230a4d7339565),
(0x9f036b5f428b49548f65c70ea177f2fb, '2024-06-04', 'L3', 'E2024009', 'Génie Informatique', 0xd1865d0004be43b9bb70f138d6a7b366),
(0xacf0eef77d484b9e88519bd598c04736, '2024-06-04', 'L3', 'E2024013', 'Génie Informatique', 0x9efce698707f4c06a5122540e7846ffc),
(0xae5cf16577ac46e4bc645bbb2339bf29, '2025-06-04', 'L1', 'F2024010', 'Génie Informatique', 0xa3f8cd05a699437a830e344e2cc06d0e),
(0xb741156e96774a54944976d749fd4a32, '2024-06-04', 'L3', 'E2024014', 'Génie Informatique', 0x494102a1d33942df967aa748d4c21b14),
(0xb9abe27e8266408182ae8ff90a27533b, '2024-06-04', 'L3', 'E2024017', 'Génie Informatique', 0x0a4bf9a029e542c68c82808c45e1373a),
(0xd1291fe2f0d74d618daa98b06a966ec7, '2024-06-04', 'L3', 'E2024011', 'Génie Informatique', 0xaa8b5b2125bc4017af97320c75e8bca8),
(0xd25d126cca5246bc96ff25d794fa78a7, '2024-06-04', 'L3', 'E2024004', 'Génie Informatique', 0x8d2a29a27a574651a1038518b1a05f00),
(0xd26dd014acf542bcbed34ef3fb36ec97, '2025-06-04', 'L1', 'F2024003', 'Génie Informatique', 0xdfe42a50f1a542789b530f5239055603),
(0xebf8383e3f4440278b1217e2e3d0421a, '2025-06-04', 'L1', 'F2024001', 'Génie Informatique', 0x49937d7b717c409e95b3b2aa47e5dfb4),
(0xf79f4133fbda4bf2ac2ac36d373b6a66, '2024-06-04', 'L3', 'E2024006', 'Génie Informatique', 0x69bfd0061a8e4b239fbb7a220db4d9e2);

-- --------------------------------------------------------

--
-- Table structure for table `evenement_declencheur`
--

CREATE TABLE `evenement_declencheur` (
  `id` binary(16) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL,
  `template_email` varchar(255) DEFAULT NULL,
  `template_in_app` varchar(255) DEFAULT NULL,
  `templatesms` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historique_analyse`
--

CREATE TABLE `historique_analyse` (
  `id` binary(16) NOT NULL,
  `date_analyse` datetime(6) DEFAULT NULL,
  `details` varchar(255) DEFAULT NULL,
  `resultat` varchar(255) DEFAULT NULL,
  `alerte_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `historique_validation`
--

CREATE TABLE `historique_validation` (
  `id` binary(16) NOT NULL,
  `action` varchar(255) DEFAULT NULL,
  `date_action` datetime(6) DEFAULT NULL,
  `details` varchar(255) DEFAULT NULL,
  `utilisateur_id` binary(16) DEFAULT NULL,
  `validation_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `journal_connexion`
--

CREATE TABLE `journal_connexion` (
  `id` binary(16) NOT NULL,
  `adresseip` varchar(45) DEFAULT NULL,
  `date_heure` datetime(6) DEFAULT NULL,
  `raison_echec` varchar(255) DEFAULT NULL,
  `succes` bit(1) NOT NULL,
  `utilisateur_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `journal_connexion`
--

INSERT INTO `journal_connexion` (`id`, `adresseip`, `date_heure`, `raison_echec`, `succes`, `utilisateur_id`) VALUES
(0x40a0438a56c2496a9b04b6595b010860, '0:0:0:0:0:0:0:1', '2026-06-04 09:57:11.000000', NULL, b'1', 0xf9322c3a082f4c13a4b28381151eb2af),
(0x515534e2a5e04c48aed667e9b7c7fe13, '0:0:0:0:0:0:0:1', '2026-06-04 08:42:44.000000', NULL, b'1', 0x90e1dc1f58d54a0bb90232619d944773),
(0x58df1868e57d4082af9589fcc26c83e9, '0:0:0:0:0:0:0:1', '2026-06-04 08:42:27.000000', NULL, b'1', 0xf9322c3a082f4c13a4b28381151eb2af),
(0x66acdfe406f3454b978863c5da75cf84, '0:0:0:0:0:0:0:1', '2026-06-04 08:45:49.000000', NULL, b'1', 0x90e1dc1f58d54a0bb90232619d944773),
(0x67bb2b3baf9849d8844e56f7439b96fd, '0:0:0:0:0:0:0:1', '2026-06-04 08:46:40.000000', NULL, b'1', 0xf9322c3a082f4c13a4b28381151eb2af),
(0xaab50b4562654a5a9b36b268d53a77b1, '0:0:0:0:0:0:0:1', '2026-06-04 07:52:32.000000', NULL, b'1', 0x90e1dc1f58d54a0bb90232619d944773),
(0xab1e89e7e31f43d6a7f2b5ed2b58a0f6, '0:0:0:0:0:0:0:1', '2026-06-04 10:08:52.000000', NULL, b'1', 0xf9322c3a082f4c13a4b28381151eb2af),
(0xc004d6a09f1a451ba2dc578bb0d8d336, '0:0:0:0:0:0:0:1', '2026-06-04 09:13:12.000000', NULL, b'1', 0xf9322c3a082f4c13a4b28381151eb2af),
(0xce30078ef7e04bd0a66e50b556da3c20, '0:0:0:0:0:0:0:1', '2026-06-04 08:45:01.000000', NULL, b'1', 0xf9322c3a082f4c13a4b28381151eb2af),
(0xeb7f864ed4d443caa79c2725a8f07708, '0:0:0:0:0:0:0:1', '2026-06-04 09:03:10.000000', NULL, b'1', 0x90e1dc1f58d54a0bb90232619d944773);

-- --------------------------------------------------------

--
-- Table structure for table `journal_fraude`
--

CREATE TABLE `journal_fraude` (
  `id` binary(16) NOT NULL,
  `action` varchar(255) DEFAULT NULL,
  `date_execution` datetime(6) DEFAULT NULL,
  `details` varchar(255) DEFAULT NULL,
  `executeur_id` binary(16) DEFAULT NULL,
  `nb_anomalies_detectees` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `note`
--

CREATE TABLE `note` (
  `id` binary(16) NOT NULL,
  `date_obtention` date DEFAULT NULL,
  `session` varchar(255) DEFAULT NULL,
  `valeur` decimal(38,2) DEFAULT NULL,
  `parcours_academique_id` binary(16) NOT NULL,
  `unite_enseignement_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `note`
--

INSERT INTO `note` (`id`, `date_obtention`, `session`, `valeur`, `parcours_academique_id`, `unite_enseignement_id`) VALUES
(0x013a3132ba994b0eb94e76242c4db2c9, '2026-06-04', 'Normale', 4.72, 0x329c583ee7d7444e973f698be10a2749, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x042a747f50f2473e87c7822ce87b0f59, '2026-06-04', 'Normale', 14.13, 0x721899b9cc2a457aac077c6814390ad8, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0x044cfd87199f4aad98f5ff9fea466207, '2026-06-04', 'Normale', 6.98, 0x2602c70f94984e45becbbb2c5fc5829a, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x0ee5593c7eb7460996a2f25f433ce79a, '2026-06-04', 'Normale', 12.01, 0xa3a63b1231c94fb4a11fc63837603f96, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x10416e41dc484ba5971987316c488a89, '2026-06-04', 'Normale', 6.66, 0x2602c70f94984e45becbbb2c5fc5829a, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x1381b5f9d7b74c4986677b7b7469d287, '2026-06-04', 'Normale', 13.85, 0xc99c5bdced2d43978e9acdb9585d367d, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x17c1ee26a6a64d98bdad431a5545eb17, '2026-06-04', 'Normale', 15.00, 0xdcb06c98e0f948acbeaed8d828794ce6, 0x315a7fe9e8b84d4a95397c82a1386ab6),
(0x18de6664392e4a6cb6126a872417070c, '2026-06-04', 'Normale', 17.56, 0x88760f70c366478f97fa985f15d97d34, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0x1ab7229bba204d71817b8058e2f26d47, '2026-06-04', 'Normale', 17.58, 0x4b913815864d40f5a328a56fa4bcec3a, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0x1cadceada0e64424bbef21d9e93166e6, '2026-06-04', 'Normale', 5.51, 0x4b79cf0de8fc40108938f3552a0e0a1c, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x2912a9ee182641af8f22331ecc494909, '2026-06-04', 'Normale', 10.71, 0xc99c5bdced2d43978e9acdb9585d367d, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x2a663111dd1f4f4aae819e082d42e141, '2026-06-04', 'Normale', 14.00, 0xdcb06c98e0f948acbeaed8d828794ce6, 0x4d84a87ca5ce4a13ae671616a5685e49),
(0x2c92aa9fda2b46d6865132845cecd815, '2026-06-04', 'Normale', 14.38, 0xf115c291c1544aa1ad6a59f7018fce94, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0x2cdb41d3d8c6444c95ca43339e96d477, '2026-06-04', 'Normale', 15.49, 0x7ca2f31fa0d94df8bce93064d314f081, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0x2fa043562b78489a946482f1b368b322, '2026-06-04', 'Normale', 16.50, 0xbeb08c7f8545413b8dc9ea2445ff60e4, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x37235d59c7714eb588972afeeeda6372, '2026-06-04', 'Normale', 16.11, 0xc0239ae373944f13b2818c1fef99d6e8, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x387016fc36a849b8bedcb554c6e062cc, '2026-06-04', 'Normale', 11.27, 0x88760f70c366478f97fa985f15d97d34, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x38d1aa509cc5424a916f4d66ff93100e, '2026-06-04', 'Normale', 15.28, 0x3eddd8aef70444258aef8eceadf46b21, 0xd474f73570814841a746436be5f19303),
(0x3b97d5a61e154b8486a6363c04c3450f, '2026-06-04', 'Normale', 16.75, 0x81e63efbcf944be8bc6842180f1859b2, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0x3c4b6eab5a96432cb8cb881e3179f555, '2026-06-04', 'Normale', 12.04, 0xdc4ec5757a2645b3934cd4d6e0797b37, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x411babd241914bc6993b7073ec3bc6bb, '2026-06-04', 'Normale', 12.82, 0x6656e4e61f454bc6a199b0dc3a6e6ac9, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x4306137aa2f54df19eb155396f8e23f1, '2026-06-04', 'Normale', 13.97, 0x721899b9cc2a457aac077c6814390ad8, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x432499db8463486d92dfb3ab5e5dc664, '2026-06-04', 'Normale', 11.72, 0x86a92235833e4c3da284fb0bafc67ef6, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x43fbf66045524016b05f2f743360b104, '2026-06-04', 'Normale', 17.10, 0xdba3fe03bb1544f680bb29b76ed5a955, 0xd474f73570814841a746436be5f19303),
(0x44aa0433acd442f98c77545271b6e974, '2026-06-04', 'Normale', 11.77, 0x60d44e1843dc4ab8aeb08f0750fe978e, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x46a07f84aba04d088934c3e35f16e67b, '2026-06-04', 'Normale', 13.21, 0x7ca2f31fa0d94df8bce93064d314f081, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x48113fd2f7c9403d8a44f4a1da1c50db, '2026-06-04', 'Normale', 16.41, 0xcbbff82964d04a01a85edc691efbc5e0, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x481dbc3118944bed9aadef3db6b4f9ac, '2026-06-04', 'Normale', 15.00, 0x6c67d15fc18642a8a2b15c2efe911261, 0x315a7fe9e8b84d4a95397c82a1386ab6),
(0x4a174bbbff934f118d082063f180439f, '2026-06-04', 'Normale', 14.31, 0x66fa0725160b455da5d1f1b7b79bd9b4, 0xd474f73570814841a746436be5f19303),
(0x4ae3b270512346d2bd5922356f3ddcba, '2026-06-04', 'Normale', 13.16, 0xdc4ec5757a2645b3934cd4d6e0797b37, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x4f53af3a3b8f46b6a86b80cc5549781f, '2026-06-04', 'Normale', 12.43, 0x57c0d4611d58453cb24e901256e4f8da, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x4fbdd368becf4ce6a241e1bd110c6ac7, '2026-06-04', 'Normale', 12.13, 0xf115c291c1544aa1ad6a59f7018fce94, 0xd474f73570814841a746436be5f19303),
(0x50c14552781741f68fb87a28b1928052, '2026-06-04', 'Normale', 15.42, 0xc7d7c51a9a9a4fc7b209a9bb1d856b6c, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0x51833b356a0b4466b99953025ea15685, '2026-06-04', 'Normale', 7.43, 0xe0cb7753d9ee4a94aaabca7ac63c7728, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x56b5e71994f446ecb1221a47710a7355, '2026-06-04', 'Normale', 15.41, 0x25b10d66a8854049bd5235629cfc7b83, 0xd474f73570814841a746436be5f19303),
(0x570f0eb057ca460cae3f33ceb90bf6bd, '2026-06-04', 'Normale', 12.30, 0x25b10d66a8854049bd5235629cfc7b83, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x5854ccc9be13416ca3862f203c225673, '2026-06-04', 'Normale', 17.37, 0x222f214eb34a486f9b09cafdb5686e2d, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0x5ce1444275904ade80067e0f76b133e1, '2026-06-04', 'Normale', 15.00, 0xaf40addec2594eacb7cffd25efb4bfe3, 0x315a7fe9e8b84d4a95397c82a1386ab6),
(0x5faefc3231334050a1b10bf7fbf1a3d5, '2026-06-04', 'Normale', 6.38, 0x6ca321f489f64c2595091ef559acb1e0, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x649c0c019f5641cebef7d50b1498f90b, '2026-06-04', 'Normale', 15.75, 0x222f214eb34a486f9b09cafdb5686e2d, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x65b0a7b6fd2b4bd1a1f78d6d9db32a8d, '2026-06-04', 'Normale', 6.43, 0x9e60f9834500435bb9a8fa717524120f, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x663e53b50521444c8659c9a6e0566d44, '2026-06-04', 'Normale', 16.53, 0x256a2ba18a8a440d858bce65a205eabb, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x683339545d5447a198f089b3f4f57a7b, '2026-06-04', 'Normale', 16.33, 0xdba3fe03bb1544f680bb29b76ed5a955, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0x689458a080f64363acb93ce4bd5d46e6, '2026-06-04', 'Normale', 17.16, 0x3eddd8aef70444258aef8eceadf46b21, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x6c7f334576fe45a98d4e0e997cf066f2, '2026-06-04', 'Normale', 14.44, 0x29f4ba39a74448b592465754e54bbfa6, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x6c8cfe704d6a49e492605fdb605a091c, '2026-06-04', 'Normale', 14.00, 0x6c67d15fc18642a8a2b15c2efe911261, 0x4d84a87ca5ce4a13ae671616a5685e49),
(0x6fdbbc0637714e3487fe0e1f79a76e32, '2026-06-04', 'Normale', 5.16, 0x2ec54fef951049048eff0bb23538e87d, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x7016f0435bf84026bf115ef587c58f2c, '2026-06-04', 'Normale', 17.77, 0x8294cff401f74a7ea416ab9a741f277c, 0xd474f73570814841a746436be5f19303),
(0x72c1e3e2dad94c7e843f0d868ad736f5, '2026-06-04', 'Normale', 16.36, 0x86a92235833e4c3da284fb0bafc67ef6, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0x744365028b1249c2a38d840d9ec32273, '2026-06-04', 'Normale', 13.22, 0x60d44e1843dc4ab8aeb08f0750fe978e, 0xd474f73570814841a746436be5f19303),
(0x779274fc3f574edba7e436842eda1a9e, '2026-06-04', 'Normale', 17.52, 0xc7d7c51a9a9a4fc7b209a9bb1d856b6c, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x7796d4b35550462d8f44d299a9058be8, '2026-06-04', 'Normale', 5.93, 0x378aecda8d9e4d9cba6e8c3cc961027a, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x788330c5b5724c70a016501c67802275, '2026-06-04', 'Normale', 16.15, 0x8294cff401f74a7ea416ab9a741f277c, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x7a5e6203e3c94553973896968ead1c4b, '2026-06-04', 'Normale', 15.17, 0x4b913815864d40f5a328a56fa4bcec3a, 0xd474f73570814841a746436be5f19303),
(0x7ef96de8a0bd431a8f6257fd08a8c73f, '2026-06-04', 'Normale', 16.57, 0x8c0a73b049084fada5a705f755d8fce3, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x815001541ddc479aafb0638f0613a914, '2026-06-04', 'Normale', 15.72, 0x29f4ba39a74448b592465754e54bbfa6, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x824e8efadd1140de9b5f3b82532cc73d, '2026-06-04', 'Normale', 5.03, 0x427f85d517d14694af3076b642e0e3ed, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x827ec7c94ebf45e3a7f9fe2023031566, '2026-06-04', 'Normale', 17.15, 0x01e337185d4e408090eb486bfe4598bb, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x839ebabde74f4b52859434b0576f9418, '2026-06-04', 'Normale', 14.52, 0x6126d246501641bd9847a4c7d4d13077, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0x84fe9b4cfcf4465cadc7ad8467fc2ac3, '2026-06-04', 'Normale', 16.03, 0x86a92235833e4c3da284fb0bafc67ef6, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x87a935e29b5b48f383c2650556ebac43, '2026-06-04', 'Normale', 12.02, 0xc0239ae373944f13b2818c1fef99d6e8, 0xd474f73570814841a746436be5f19303),
(0x88402db5267b4d0a97f370c91a24fcdd, '2026-06-04', 'Normale', 17.38, 0x4d3cca2b7a8145049347a7ac51934cc3, 0xd474f73570814841a746436be5f19303),
(0x8c1d2c5c7cbe4091a1ed21b35aac3c56, '2026-06-04', 'Normale', 14.45, 0x6656e4e61f454bc6a199b0dc3a6e6ac9, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0x8e553d5009da4961b2951243738e15b1, '2026-06-04', 'Normale', 15.59, 0xdc4ec5757a2645b3934cd4d6e0797b37, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0x9066a6f0800945dc94d3c5dd002a7e75, '2026-06-04', 'Normale', 3.25, 0xe0cb7753d9ee4a94aaabca7ac63c7728, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0x921867fc5a764042bc072698ff3b22dc, '2026-06-04', 'Normale', 10.44, 0x66fa0725160b455da5d1f1b7b79bd9b4, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0x94f3494d6a874d6eab84ecf0d505c1a7, '2026-06-04', 'Normale', 6.37, 0x9e60f9834500435bb9a8fa717524120f, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0x9839c42f541c42eaa99889180330f30e, '2026-06-04', 'Normale', 16.22, 0x8c0a73b049084fada5a705f755d8fce3, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0x988c18e4821649188e7826799b803c74, '2026-06-04', 'Normale', 14.47, 0x25b10d66a8854049bd5235629cfc7b83, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0x98b9418e2c2f4edf997a4b03151b23fe, '2026-06-04', 'Normale', 14.18, 0x8294cff401f74a7ea416ab9a741f277c, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0x9fd8e170bd3b4a8c8efd60666fdba0fc, '2026-06-04', 'Normale', 10.49, 0x81e63efbcf944be8bc6842180f1859b2, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xa49a734ccb314736831792f4bdf75620, '2026-06-04', 'Normale', 15.41, 0x7ca2f31fa0d94df8bce93064d314f081, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xa832e97b31ed473faf33abab94b88cea, '2026-06-04', 'Normale', 16.75, 0xa3a63b1231c94fb4a11fc63837603f96, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xa837bfbc9bc3446695954c61894c12a0, '2026-06-04', 'Normale', 11.62, 0x8039670230484b299ac00dec9a66a0bc, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xa8993f591fbf46ca8a96411234c17da6, '2026-06-04', 'Normale', 14.67, 0x4b913815864d40f5a328a56fa4bcec3a, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0xa909b862965449b2a6521940eeee71ac, '2026-06-04', 'Normale', 14.95, 0x57c0d4611d58453cb24e901256e4f8da, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xaa5be8be813d4736a30d7aef735ded9c, '2026-06-04', 'Normale', 17.38, 0x6126d246501641bd9847a4c7d4d13077, 0xd474f73570814841a746436be5f19303),
(0xaaa39426a0a743f0899cd45c44177e8e, '2026-06-04', 'Normale', 17.29, 0x89c40e99903b4b809c02cdd4055c1844, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xac437def393a4842bd984231e2d4bb86, '2026-06-04', 'Normale', 16.96, 0x281fa3f94f5a4f06b9ebaa2601ca1ab6, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0xac700b9cc23b4c3c88b10dc1c99f462d, '2026-06-04', 'Normale', 13.37, 0xc7d7c51a9a9a4fc7b209a9bb1d856b6c, 0xd474f73570814841a746436be5f19303),
(0xac817af3e5e944f7a769847365982003, '2026-06-04', 'Normale', 16.36, 0xcbbff82964d04a01a85edc691efbc5e0, 0xd474f73570814841a746436be5f19303),
(0xad3530c943504b82b0450c285720ea00, '2026-06-04', 'Normale', 6.42, 0x329c583ee7d7444e973f698be10a2749, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xb05cef8fc20d4832abd22066a95cc069, '2026-06-04', 'Normale', 17.97, 0xcbbff82964d04a01a85edc691efbc5e0, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0xb2220c1c23e44888b09cd48b963a831b, '2026-06-04', 'Normale', 13.13, 0x222f214eb34a486f9b09cafdb5686e2d, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xb40d5649c1c8435993b26b3033a22823, '2026-06-04', 'Normale', 12.84, 0x81e63efbcf944be8bc6842180f1859b2, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xb82680565d444f39a16c3cff326424bc, '2026-06-04', 'Normale', 16.52, 0xfbce156fe6eb46138bc7d75806498933, 0xd474f73570814841a746436be5f19303),
(0xb899395d46ab4d4dbc5d9d0b9303d944, '2026-06-04', 'Normale', 14.44, 0xc99c5bdced2d43978e9acdb9585d367d, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xb8ed3254986940668ec2192b4f014fea, '2026-06-04', 'Normale', 6.29, 0x30e77d1d1a8a4c76bd25f403450e39a1, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xc0303741320a49e89d9257ffe2178d3b, '2026-06-04', 'Normale', 14.39, 0xc0239ae373944f13b2818c1fef99d6e8, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0xc29f32c52145442689c1a6802cf7d1b6, '2026-06-04', 'Normale', 14.00, 0xaf40addec2594eacb7cffd25efb4bfe3, 0x4d84a87ca5ce4a13ae671616a5685e49),
(0xc52142dcefb54f1a9f162318684d962d, '2026-06-04', 'Normale', 8.29, 0x4b79cf0de8fc40108938f3552a0e0a1c, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xc8c77180300440158a21e4929ac517da, '2026-06-04', 'Normale', 10.59, 0x5992c97daa4f43a1a8239d9dd15adca4, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xca52cf2344804e3a9f7d73018481d805, '2026-06-04', 'Normale', 10.49, 0xf115c291c1544aa1ad6a59f7018fce94, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0xcb28976607f94d96a764cb3353f9a7c2, '2026-06-04', 'Normale', 17.50, 0x256a2ba18a8a440d858bce65a205eabb, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xcb35283232b343749a6c665218a2f8e6, '2026-06-04', 'Normale', 14.57, 0x281fa3f94f5a4f06b9ebaa2601ca1ab6, 0xd474f73570814841a746436be5f19303),
(0xcf3cb3ee2b9f4b6691441797d8377eb6, '2026-06-04', 'Normale', 5.64, 0x427f85d517d14694af3076b642e0e3ed, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xd09c2d778266408a8f1ee831df5e6351, '2026-06-04', 'Normale', 16.18, 0xbeb08c7f8545413b8dc9ea2445ff60e4, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0xd0ce7bdc8bbd4bcba3ad3e0252b9bb55, '2026-06-04', 'Normale', 14.50, 0x4d3cca2b7a8145049347a7ac51934cc3, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0xd2a42854452847bfa33240e72793b1e6, '2026-06-04', 'Normale', 15.02, 0xbeb08c7f8545413b8dc9ea2445ff60e4, 0xd474f73570814841a746436be5f19303),
(0xd38f4aea5f77456886b87c8bfb201b48, '2026-06-04', 'Normale', 15.46, 0x6656e4e61f454bc6a199b0dc3a6e6ac9, 0xd474f73570814841a746436be5f19303),
(0xd6c8354ac62542348485d0e0f1460672, '2026-06-04', 'Normale', 12.42, 0x01e337185d4e408090eb486bfe4598bb, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xdb5fe58f1b3d4b5b8850404198fe6623, '2026-06-04', 'Normale', 12.79, 0x5992c97daa4f43a1a8239d9dd15adca4, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xdd4ccf8a80284bf7afd68e883d0c6fc4, '2026-06-04', 'Normale', 3.76, 0x30e77d1d1a8a4c76bd25f403450e39a1, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xe1f74228cbac4141a863e8906f24e0bf, '2026-06-04', 'Normale', 17.00, 0xfbce156fe6eb46138bc7d75806498933, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0xe95352f1549f42c2a72bbc3d114175bd, '2026-06-04', 'Normale', 15.25, 0x4d3cca2b7a8145049347a7ac51934cc3, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0xe9f2e9c4cafd4813b7877a2f6bf1826b, '2026-06-04', 'Normale', 17.84, 0x66fa0725160b455da5d1f1b7b79bd9b4, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0xecd723e3879347419379bbd494de6b93, '2026-06-04', 'Normale', 17.15, 0x281fa3f94f5a4f06b9ebaa2601ca1ab6, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0xed9555ba721643d1b290dc6625a794cd, '2026-06-04', 'Normale', 13.27, 0x88760f70c366478f97fa985f15d97d34, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xee53fe8bc8f547bf97861aad0c1d6619, '2026-06-04', 'Normale', 15.36, 0xfbce156fe6eb46138bc7d75806498933, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0xef1fed75dd424fdeab6ab9ea04ec7569, '2026-06-04', 'Normale', 4.62, 0x378aecda8d9e4d9cba6e8c3cc961027a, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xf0361c311ca5437db38dbf0c505aefe1, '2026-06-04', 'Normale', 14.79, 0xa3a63b1231c94fb4a11fc63837603f96, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xf0aba0d0b529495799b7131fa63ea995, '2026-06-04', 'Normale', 15.79, 0x3eddd8aef70444258aef8eceadf46b21, 0xd69b5d77ee454f3ab9775a15d0923f0a),
(0xf11703dea3d749f7a98fa82c14aa13c0, '2026-06-04', 'Normale', 15.51, 0x29f4ba39a74448b592465754e54bbfa6, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xf301ad980fcf4ee3be067b51070a1e3d, '2026-06-04', 'Normale', 14.82, 0x8039670230484b299ac00dec9a66a0bc, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xf352b39d92634256911adb99d9e4fb79, '2026-06-04', 'Normale', 15.64, 0x8c0a73b049084fada5a705f755d8fce3, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xf39ffae02ca44eacb4fc6b1d11642a43, '2026-06-04', 'Normale', 13.31, 0x8039670230484b299ac00dec9a66a0bc, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xf48e13af38dd41a2b1e855e3b2deb8fa, '2026-06-04', 'Normale', 17.34, 0x57c0d4611d58453cb24e901256e4f8da, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xf5614c970e4943c8b4278faa41ca9db9, '2026-06-04', 'Normale', 15.65, 0x01e337185d4e408090eb486bfe4598bb, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xf5fa28e68d9d4c0c966b41103f369f63, '2026-06-04', 'Normale', 14.26, 0x89c40e99903b4b809c02cdd4055c1844, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xf696293c676c46da93dc74de99722023, '2026-06-04', 'Normale', 17.44, 0xdba3fe03bb1544f680bb29b76ed5a955, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0xf78c4e81a22a45faaefbf534ad0e01f7, '2026-06-04', 'Normale', 16.90, 0x5992c97daa4f43a1a8239d9dd15adca4, 0x54e8b8b4f0704e9b812e65d67f8a803e),
(0xf80dab26200844ceb9fe09e17c2a276f, '2026-06-04', 'Normale', 16.42, 0x89c40e99903b4b809c02cdd4055c1844, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xf8d21e4e24f449b0ac4148cb4c73f064, '2026-06-04', 'Normale', 16.30, 0x256a2ba18a8a440d858bce65a205eabb, 0x647fb3f5f8b740c4a05acfa8fcb03a74),
(0xf9057ac34ef0438f9753dca0df07e5cf, '2026-06-04', 'Normale', 6.72, 0x6ca321f489f64c2595091ef559acb1e0, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xfa77487071f64e41aa1b16a3bc8659a4, '2026-06-04', 'Normale', 10.88, 0x6126d246501641bd9847a4c7d4d13077, 0xeb80ca2777734ac1a90d5eb87abe8b2d),
(0xfdd50f33917245b49c909b6971dd1d51, '2026-06-04', 'Normale', 8.88, 0x2ec54fef951049048eff0bb23538e87d, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xfe0a51d349f746628db4c35647df506a, '2026-06-04', 'Normale', 12.79, 0x721899b9cc2a457aac077c6814390ad8, 0xf7fc2422c0e6499a8df499c6ed5cae40),
(0xff67aaee2ae646a9aab25e2952063f9d, '2026-06-04', 'Normale', 17.81, 0x60d44e1843dc4ab8aeb08f0750fe978e, 0xd69b5d77ee454f3ab9775a15d0923f0a);

-- --------------------------------------------------------

--
-- Table structure for table `notification`
--

CREATE TABLE `notification` (
  `id` binary(16) NOT NULL,
  `archived` bit(1) DEFAULT NULL,
  `date_envoi` datetime(6) DEFAULT NULL,
  `destinataire_id` binary(16) DEFAULT NULL,
  `lien` varchar(255) DEFAULT NULL,
  `lu` bit(1) DEFAULT NULL,
  `lu_date` datetime(6) DEFAULT NULL,
  `message` varchar(255) DEFAULT NULL,
  `titre` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `parcours_academique`
--

CREATE TABLE `parcours_academique` (
  `id` binary(16) NOT NULL,
  `annee_universitaire` varchar(255) DEFAULT NULL,
  `moyenne` decimal(38,2) DEFAULT NULL,
  `statut` varchar(255) DEFAULT NULL,
  `etudiant_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parcours_academique`
--

INSERT INTO `parcours_academique` (`id`, `annee_universitaire`, `moyenne`, `statut`, `etudiant_id`) VALUES
(0x01e337185d4e408090eb486bfe4598bb, '2021-2022', 13.50, 'Validé', 0x9f036b5f428b49548f65c70ea177f2fb),
(0x222f214eb34a486f9b09cafdb5686e2d, '2021-2022', 13.50, 'Validé', 0x20051d7bf6934e74b3c3fcfe8fa438b0),
(0x256a2ba18a8a440d858bce65a205eabb, '2021-2022', 13.50, 'Validé', 0x15d5ef3faa2f4dcf9144892b1b82b52d),
(0x25b10d66a8854049bd5235629cfc7b83, '2022-2023', 14.80, 'Validé', 0x15d5ef3faa2f4dcf9144892b1b82b52d),
(0x2602c70f94984e45becbbb2c5fc5829a, '2023-2024', 7.20, 'Échoué', 0xae5cf16577ac46e4bc645bbb2339bf29),
(0x281fa3f94f5a4f06b9ebaa2601ca1ab6, '2022-2023', 14.80, 'Validé', 0xf79f4133fbda4bf2ac2ac36d373b6a66),
(0x29f4ba39a74448b592465754e54bbfa6, '2021-2022', 13.50, 'Validé', 0x16e1d8d39feb4de183e5f562936514b7),
(0x2ec54fef951049048eff0bb23538e87d, '2023-2024', 7.20, 'Échoué', 0x48d3a3488e054755bbcf233470855c28),
(0x30e77d1d1a8a4c76bd25f403450e39a1, '2023-2024', 7.20, 'Échoué', 0xebf8383e3f4440278b1217e2e3d0421a),
(0x329c583ee7d7444e973f698be10a2749, '2023-2024', 7.20, 'Échoué', 0x0a3cf0a826f144e9b292ef5b01c2ddf5),
(0x378aecda8d9e4d9cba6e8c3cc961027a, '2023-2024', 7.20, 'Échoué', 0x2f1bf2f233564e148bbf178571c7a925),
(0x3eddd8aef70444258aef8eceadf46b21, '2022-2023', 14.80, 'Validé', 0xb741156e96774a54944976d749fd4a32),
(0x427f85d517d14694af3076b642e0e3ed, '2023-2024', 7.20, 'Échoué', 0x67dbf7cd90574feaa9054258b1e69c56),
(0x4b79cf0de8fc40108938f3552a0e0a1c, '2023-2024', 7.20, 'Échoué', 0xd26dd014acf542bcbed34ef3fb36ec97),
(0x4b913815864d40f5a328a56fa4bcec3a, '2022-2023', 14.80, 'Validé', 0xb9abe27e8266408182ae8ff90a27533b),
(0x4d3cca2b7a8145049347a7ac51934cc3, '2022-2023', 14.80, 'Validé', 0x7aa8592a7a5a4ad1b53925c997f8ded3),
(0x57c0d4611d58453cb24e901256e4f8da, '2021-2022', 13.50, 'Validé', 0x21627f57d1004ff79c3595d40e26555b),
(0x5992c97daa4f43a1a8239d9dd15adca4, '2021-2022', 13.50, 'Validé', 0x4188db2b15af4744987dc77c76c62519),
(0x60d44e1843dc4ab8aeb08f0750fe978e, '2022-2023', 14.80, 'Validé', 0x9f036b5f428b49548f65c70ea177f2fb),
(0x6126d246501641bd9847a4c7d4d13077, '2022-2023', 14.80, 'Validé', 0xd25d126cca5246bc96ff25d794fa78a7),
(0x6656e4e61f454bc6a199b0dc3a6e6ac9, '2022-2023', 14.80, 'Validé', 0xd1291fe2f0d74d618daa98b06a966ec7),
(0x66fa0725160b455da5d1f1b7b79bd9b4, '2022-2023', 14.80, 'Validé', 0x3572de24e9dd4a90915a8e49cc24e5f2),
(0x6c67d15fc18642a8a2b15c2efe911261, '2023-2024', 14.50, 'Validé', 0x74ca86aac277493692c052afea67ea17),
(0x6ca321f489f64c2595091ef559acb1e0, '2023-2024', 7.20, 'Échoué', 0x836c64cd02d1458c9889fad6b79245c0),
(0x721899b9cc2a457aac077c6814390ad8, '2021-2022', 13.50, 'Validé', 0xacf0eef77d484b9e88519bd598c04736),
(0x7ca2f31fa0d94df8bce93064d314f081, '2021-2022', 13.50, 'Validé', 0xb741156e96774a54944976d749fd4a32),
(0x8039670230484b299ac00dec9a66a0bc, '2021-2022', 13.50, 'Validé', 0xd1291fe2f0d74d618daa98b06a966ec7),
(0x81e63efbcf944be8bc6842180f1859b2, '2021-2022', 13.50, 'Validé', 0xf79f4133fbda4bf2ac2ac36d373b6a66),
(0x8294cff401f74a7ea416ab9a741f277c, '2022-2023', 14.80, 'Validé', 0x30985707d4c14987a26c47a453701045),
(0x86a92235833e4c3da284fb0bafc67ef6, '2021-2022', 13.50, 'Validé', 0xb9abe27e8266408182ae8ff90a27533b),
(0x88760f70c366478f97fa985f15d97d34, '2021-2022', 13.50, 'Validé', 0x06a2fb0032964fafacb7b088deafef8e),
(0x89c40e99903b4b809c02cdd4055c1844, '2021-2022', 13.50, 'Validé', 0x30985707d4c14987a26c47a453701045),
(0x8c0a73b049084fada5a705f755d8fce3, '2021-2022', 13.50, 'Validé', 0x3572de24e9dd4a90915a8e49cc24e5f2),
(0x9e60f9834500435bb9a8fa717524120f, '2023-2024', 7.20, 'Échoué', 0x7a50043c5dd4464ba3b1f8aecfcdc40e),
(0xa3a63b1231c94fb4a11fc63837603f96, '2021-2022', 13.50, 'Validé', 0x964a2583ed724c2f868d65a5a2b81716),
(0xaf40addec2594eacb7cffd25efb4bfe3, '2023-2024', 14.50, 'Validé', 0x693c2321f0f847b8bf70c3329cef89da),
(0xbeb08c7f8545413b8dc9ea2445ff60e4, '2022-2023', 14.80, 'Validé', 0xacf0eef77d484b9e88519bd598c04736),
(0xc0239ae373944f13b2818c1fef99d6e8, '2022-2023', 14.80, 'Validé', 0x4188db2b15af4744987dc77c76c62519),
(0xc7d7c51a9a9a4fc7b209a9bb1d856b6c, '2022-2023', 14.80, 'Validé', 0x06a2fb0032964fafacb7b088deafef8e),
(0xc99c5bdced2d43978e9acdb9585d367d, '2021-2022', 13.50, 'Validé', 0xd25d126cca5246bc96ff25d794fa78a7),
(0xcbbff82964d04a01a85edc691efbc5e0, '2022-2023', 14.80, 'Validé', 0x16e1d8d39feb4de183e5f562936514b7),
(0xdba3fe03bb1544f680bb29b76ed5a955, '2022-2023', 14.80, 'Validé', 0x21627f57d1004ff79c3595d40e26555b),
(0xdc4ec5757a2645b3934cd4d6e0797b37, '2021-2022', 13.50, 'Validé', 0x7aa8592a7a5a4ad1b53925c997f8ded3),
(0xdcb06c98e0f948acbeaed8d828794ce6, '2023-2024', 14.50, 'Validé', 0x2c76037ed7ce4d0e93cf36b4233e52ae),
(0xe0cb7753d9ee4a94aaabca7ac63c7728, '2023-2024', 7.20, 'Échoué', 0x6d2583966e3c43758e998fc48e2d4ff5),
(0xf115c291c1544aa1ad6a59f7018fce94, '2022-2023', 14.80, 'Validé', 0x20051d7bf6934e74b3c3fcfe8fa438b0),
(0xfbce156fe6eb46138bc7d75806498933, '2022-2023', 14.80, 'Validé', 0x964a2583ed724c2f868d65a5a2b81716);

-- --------------------------------------------------------

--
-- Table structure for table `permission`
--

CREATE TABLE `permission` (
  `id` binary(16) NOT NULL,
  `action` varchar(50) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `ressource` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `piece_justificative`
--

CREATE TABLE `piece_justificative` (
  `id` binary(16) NOT NULL,
  `chemin` varchar(255) DEFAULT NULL,
  `date_upload` datetime(6) DEFAULT NULL,
  `nom_fichier` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL,
  `demande_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `preference_notification`
--

CREATE TABLE `preference_notification` (
  `id` binary(16) NOT NULL,
  `actif` bit(1) DEFAULT NULL,
  `canal` varchar(255) DEFAULT NULL,
  `type_evenement` varchar(255) DEFAULT NULL,
  `utilisateur_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `profil`
--

CREATE TABLE `profil` (
  `id` binary(16) NOT NULL,
  `email` varchar(255) NOT NULL,
  `fonction` varchar(255) DEFAULT NULL,
  `matricule_national` varchar(255) DEFAULT NULL,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `utilisateur_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `profil`
--

INSERT INTO `profil` (`id`, `email`, `fonction`, `matricule_national`, `nom`, `prenom`, `telephone`, `utilisateur_id`) VALUES
(0x00c31a328a11452aa2072dbcb799143c, 'nguizani.blaise@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-04', 'Nguizani', 'Blaise', NULL, 0x21ea8449af7040ffa248967671f970ec),
(0x0b9cb46e01c44dce8eea9a84d6ce879b, 'bakongo.sarah@etudiant.cd', 'ETUDIANT', 'MAT-112', 'Bakongo', 'Sarah', NULL, 0x8d2a29a27a574651a1038518b1a05f00),
(0x17a39e86f8274d3193bd11b82ad77b1c, 'badibanga.joel@etudiant.cd', 'ETUDIANT', 'MAT-345', 'Badibanga', 'Joel', NULL, 0x9f87cae8929f495d9bf1e60be7a69124),
(0x2dc7f5afe6bd4f85bb78eb66ead2c0be, 'kavira.alice@etudiant.cd', 'ETUDIANT', 'MAT-556', 'Kavira', 'Alice', NULL, 0xfee5952042914cb3ac76e29a96d65559),
(0x3a164cb0cd40421b98f84d07fe3b4619, 'tshimanga.marc@etudiant.cd', 'ETUDIANT', 'MAT-789', 'Tshimanga', 'Marc', NULL, 0x9efce698707f4c06a5122540e7846ffc),
(0x3e7efb4e6c494429bacb1aabcc1a550b, 'nzuzi.rebecca@etudiant.cd', 'ETUDIANT', 'MAT-456', 'Nzuzi', 'Rebecca', NULL, 0xa19756c7f9044b8186e7b17ab97c258d),
(0x3f90b28383954d51b0583756fd1fbd73, 'marie.curie@email.com', 'ETUDIANT', 'MAT-002', 'Curie', 'Marie', NULL, 0xf0afeff521c145c494929912f5cfbd4c),
(0x414f26b5a3ea468ba832ba3a080bc0bc, 'bokila.lydie@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-05', 'Bokila', 'Lydie', NULL, 0x011c0f6ea6284e72a4e8a6bd6d83328e),
(0x4860a1f98a3d49efb2c499cbe75017bf, 'kalala.patrick@etudiant.cd', 'ETUDIANT', 'MAT-889', 'Kalala', 'Patrick', NULL, 0xac1c0f2d40bb4c098b392824d83a7b6a),
(0x48650ae02f724af6ace3083d97e5c22b, 'kapinga.claire@etudiant.cd', 'ETUDIANT', 'MAT-998', 'Kapinga', 'Claire', NULL, 0x42284433d8e148fd80de4cbc9838139f),
(0x598c977c9df44487ba8343e5843fa00e, 'admin@gestion.local', 'Administrateur', NULL, 'Administrateur', 'Système', NULL, 0x90e1dc1f58d54a0bb90232619d944773),
(0x70164dd1fdcf4a7b8f62bb0affa3093d, 'basila.gerard@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-08', 'Basila', 'Gérard', NULL, 0x80df9c9d689a4b99a76361be25c4aed7),
(0x711c63e6692d4e5d9a629071b2a336bb, 'kahindo.joy@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-02', 'Kahindo', 'Joy', NULL, 0x25d2670423994e8893389213b9673384),
(0x74c25973e2ff43319c82116818e71c96, 'tshibala.remi@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-01', 'Tshibala', 'Rémi', NULL, 0x49937d7b717c409e95b3b2aa47e5dfb4),
(0x7ab1123dd8634871999ac262fad6890b, 'agent@gestion.local', 'AGENT', NULL, 'Agent', 'Académique', NULL, 0xf9322c3a082f4c13a4b28381151eb2af),
(0x87e8dfd01c714e29aace796a03805bae, 'mwaku.fifi@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-09', 'Mwaku', 'Fifi', NULL, 0xb9fa0e9409034427999d64b5cf21a04d),
(0x99082da10d094b4a8ee8ebfc863a7fab, 'ndomansi.marc@etudiant.cd', 'ETUDIANT', 'MAT-890', 'Ndomansi', 'Marc', NULL, 0x89ff712c872f44feab0a61161a9464ba),
(0x9b80b9c20d764227a7d4be3fe8cd167a, 'yav.berthe@etudiant.cd', 'ETUDIANT', 'MAT-012', 'Yav', 'Berthe', NULL, 0x494102a1d33942df967aa748d4c21b14),
(0xa05b84cb5a5e48bd87f0337b7a5dcd6e, 'lufungula.paul@etudiant.cd', 'ETUDIANT', 'MAT-667', 'Lufungula', 'Paul', NULL, 0xd1865d0004be43b9bb70f138d6a7b366),
(0xa91e614a7b7c423dac7350434e11a39c, 'kinzanza.noella@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-07', 'Kinzanza', 'Noella', NULL, 0xded9e8f4920e4d20b4e2ce43a2b346e0),
(0xaf8581e21bc44619b84d622b243adabd, 'mulumba.ruth@etudiant.cd', 'ETUDIANT', 'MAT-678', 'Mulumba', 'Ruth', NULL, 0x6fd7463988f3431f904e02bb96f8689e),
(0xaf966447f24a4dec9a25fe3f0131460f, 'mpaka.henri@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-06', 'Mpaka', 'Henri', NULL, 0xcbf0a790babd4db78f9a42e162deadb7),
(0xb0b21edd8f244c46b287d6387f9dd1ab, 'lukeni.grace@etudiant.cd', 'ETUDIANT', 'MAT-234', 'Lukeni', 'Grace', NULL, 0xc5ebf0c2f4db45c483bb376ca846faf0),
(0xb2d69eb3aeb74a3b8f2c787b7368e8f0, 'biaya.felix@etudiant.cd', 'ETUDIANT', 'MAT-567', 'Biaya', 'Felix', NULL, 0x30253f9b39044ef58a6e0d696e235f16),
(0xbc6a4107ef0943aab6a4a05b0a86574a, 'robert.smith@email.com', 'ETUDIANT', 'MAT-003', 'Smith', 'Robert', NULL, 0xeb2fcdb84cb54f378caa8b03bd7c8029),
(0xc517c391392c449d80e1063bd1d939eb, 'lodja.serge@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-10', 'Lodja', 'Serge', NULL, 0xa3f8cd05a699437a830e344e2cc06d0e),
(0xc5f84343bdc54d57a54483414e2a3fe5, 'mukendi.esther@etudiant.cd', 'ETUDIANT', 'MAT-334', 'Mukendi', 'Esther', NULL, 0x0ab12c13583c41e6b78230a4d7339565),
(0xec20d07e9661497b8654040a08fa3258, 'mabiala.freddy@etudiant.cd', 'ETUDIANT', 'MAT-123', 'Mabiala', 'Freddy', NULL, 0xaa8b5b2125bc4017af97320c75e8bca8),
(0xf79a0d36f9f5438bb7981488bcba52f5, 'jean.dupont@email.com', 'ETUDIANT', 'MAT-001', 'Dupont', 'Jean', NULL, 0xc38d23ced8e44504998f1a382f11be29),
(0xf7aa037d3baf451dbfc09cacf298f822, 'mutombo.elie@etudiant.cd', 'ETUDIANT', 'MAT-FAIL-03', 'Mutombo', 'Elie', NULL, 0xdfe42a50f1a542789b530f5239055603),
(0xf9c9a43729204e0a833b3fe1c15a4405, 'ngoy.david@etudiant.cd', 'ETUDIANT', 'MAT-223', 'Ngoy', 'David', NULL, 0x69bfd0061a8e4b239fbb7a220db4d9e2),
(0xfd8349fb2e3049289704cc330b98f479, 'kabasele.simon@etudiant.cd', 'ETUDIANT', 'MAT-901', 'Kabasele', 'Simon', NULL, 0x0a4bf9a029e542c68c82808c45e1373a);

-- --------------------------------------------------------

--
-- Table structure for table `rapport`
--

CREATE TABLE `rapport` (
  `id` binary(16) NOT NULL,
  `chemin` varchar(255) DEFAULT NULL,
  `date_generation` datetime(6) DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL,
  `parametres` varchar(255) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `regle_detection`
--

CREATE TABLE `regle_detection` (
  `id` binary(16) NOT NULL,
  `actif` bit(1) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL,
  `parametres` text DEFAULT NULL,
  `seuil` int(11) DEFAULT NULL,
  `type` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` binary(16) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `nom` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `description`, `nom`) VALUES
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 'Étudiant standard', 'ETUDIANT'),
(0x2e2cbdb77dc8464c85e27f1fadace2b9, 'Agent académique', 'AGENT'),
(0x56096d4d0bc145a9a3ee25d9252e8184, 'Administrateur système', 'ADMIN'),
(0xbd486d80cb0c448db299707c03cc444f, 'Membre de la commission', 'COMMISSAIRE');

-- --------------------------------------------------------

--
-- Table structure for table `role_permission`
--

CREATE TABLE `role_permission` (
  `permission_id` binary(16) NOT NULL,
  `role_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sanction`
--

CREATE TABLE `sanction` (
  `id` binary(16) NOT NULL,
  `date` date DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `duree` int(11) DEFAULT NULL,
  `gravite` varchar(255) DEFAULT NULL,
  `etudiant_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `session`
--

CREATE TABLE `session` (
  `id` binary(16) NOT NULL,
  `actif` bit(1) DEFAULT NULL,
  `adresseip` varchar(45) DEFAULT NULL,
  `date_debut` datetime(6) DEFAULT NULL,
  `date_fin` datetime(6) DEFAULT NULL,
  `token` varchar(500) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `utilisateur_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `session`
--

INSERT INTO `session` (`id`, `actif`, `adresseip`, `date_debut`, `date_fin`, `token`, `user_agent`, `utilisateur_id`) VALUES
(0x1384254861864e048b71fd013ea86a1b, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 08:45:49.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZG1pbiIsInVzZXJJZCI6IjkwZTFkYzFmLTU4ZDUtNGEwYi1iOTAyLTMyNjE5ZDk0NDc3MyIsImlhdCI6MTc4MDU1OTE0OSwiZXhwIjoxNzgwNjQ1NTQ5fQ.UhYKnTloyDCaEhL5x-n5CuZhI3fVAf89gLYmaSHx4qogBzlaQ47sqZpT_ahZeDCzbDJNY4L2_4q3xeBo2W3dcw', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0x90e1dc1f58d54a0bb90232619d944773),
(0x1860d54da618427f8948d662b839e7cd, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 08:42:27.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZ2VudCIsInVzZXJJZCI6ImY5MzIyYzNhLTA4MmYtNGMxMy1hNGIyLTgzODExNTFlYjJhZiIsImlhdCI6MTc4MDU1ODk0NywiZXhwIjoxNzgwNjQ1MzQ3fQ.CltjzXMyy_nRPU0IbwljEugvcX7V1UZ3iGKL-VIDcov0PNj-MrkDQtmqGcelXw_f4ZaSG3Lrbs6hq-qbC9KLaQ', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0xf9322c3a082f4c13a4b28381151eb2af),
(0x4e8bad1113d443ad9542fc42caa70fde, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 09:03:10.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZG1pbiIsInVzZXJJZCI6IjkwZTFkYzFmLTU4ZDUtNGEwYi1iOTAyLTMyNjE5ZDk0NDc3MyIsImlhdCI6MTc4MDU2MDE5MCwiZXhwIjoxNzgwNjQ2NTkwfQ.GfH5atjIwoNPjObCV_8Xo5L0PiWzAcUbLGrGsEGGu6augbJqKNUIteUJfXwQG7nrRcCDIlQBDXjktVpshe9oJw', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0x90e1dc1f58d54a0bb90232619d944773),
(0x4eeac92ded704151a38ce5e282200f55, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 09:57:11.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZ2VudCIsInVzZXJJZCI6ImY5MzIyYzNhLTA4MmYtNGMxMy1hNGIyLTgzODExNTFlYjJhZiIsImlhdCI6MTc4MDU2MzQzMSwiZXhwIjoxNzgwNjQ5ODMxfQ.K6mNKtj-DnvzQQNCl-uI3MnwSUizXIQjYSFmfk16Nm-FheVcxdUnGxd7TUGsDLcYS5SH0UK4avqPhgri5xDtrw', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0xf9322c3a082f4c13a4b28381151eb2af),
(0x648bcbbb8bce4ca4ab4946322ef84349, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 08:46:40.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZ2VudCIsInVzZXJJZCI6ImY5MzIyYzNhLTA4MmYtNGMxMy1hNGIyLTgzODExNTFlYjJhZiIsImlhdCI6MTc4MDU1OTIwMCwiZXhwIjoxNzgwNjQ1NjAwfQ.jqR5MQ08FL2cTXpsgX6uQv26JaH-y8NJfT2EYXhBoC9nJoArTJl-YBnQubYONUG2ikRh1b3ZvQf9eonDGFmFjw', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0xf9322c3a082f4c13a4b28381151eb2af),
(0x8a7da5c478934677b0c3ff167511c0f5, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 09:13:12.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZ2VudCIsInVzZXJJZCI6ImY5MzIyYzNhLTA4MmYtNGMxMy1hNGIyLTgzODExNTFlYjJhZiIsImlhdCI6MTc4MDU2MDc5MiwiZXhwIjoxNzgwNjQ3MTkyfQ.SaGwbR9zH_s56OXVdwJ85Wjr6IPtS3EBhmsrw91nYJxzg6fynQxZN5swx8a0Hr6sqA4WCe7-6k_zuakPsJr6yQ', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0xf9322c3a082f4c13a4b28381151eb2af),
(0x9550e793168b40cba0ba66e196c24ab3, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 07:52:32.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZG1pbiIsInVzZXJJZCI6IjkwZTFkYzFmLTU4ZDUtNGEwYi1iOTAyLTMyNjE5ZDk0NDc3MyIsImlhdCI6MTc4MDU1NTk1MiwiZXhwIjoxNzgwNjQyMzUyfQ.ELS4t-utACehjxbfhsgl9eAHEDf9k0wi0HQz7iiAvkrQOJBT1l5qSEtbLOx5_K46-yGC5OhuON2t3xhR2mQADw', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0x90e1dc1f58d54a0bb90232619d944773),
(0xf480f26ddd0b4134b4f4c4743fca53f5, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 08:42:44.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZG1pbiIsInVzZXJJZCI6IjkwZTFkYzFmLTU4ZDUtNGEwYi1iOTAyLTMyNjE5ZDk0NDc3MyIsImlhdCI6MTc4MDU1ODk2NCwiZXhwIjoxNzgwNjQ1MzY0fQ.1b2QRK9zWiCDBEb8ODGxKax_TQzl6gpkWkgiZYlyTrZ-v5M7PoGwFd7_utwGwnvdmQcFmLZgPrW-vgrf90_3Tw', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0x90e1dc1f58d54a0bb90232619d944773),
(0xf8fada1791784469800068f32e00d914, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 10:08:52.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZ2VudCIsInVzZXJJZCI6ImY5MzIyYzNhLTA4MmYtNGMxMy1hNGIyLTgzODExNTFlYjJhZiIsImlhdCI6MTc4MDU2NDEzMiwiZXhwIjoxNzgwNjUwNTMyfQ.HnRBMufzHxdL55LtaJTD8aI87hQsRdJkxEivwqdJKq3K5f0DP6Cjx64OXKI60cht3Cfq2Se2dVgMrii44cPxyw', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0xf9322c3a082f4c13a4b28381151eb2af),
(0xfa5f5325b47b4458afd527e1789965f2, b'1', '0:0:0:0:0:0:0:1', '2026-06-04 08:45:01.000000', NULL, 'eyJhbGciOiJIUzUxMiJ9.eyJzdWIiOiJhZ2VudCIsInVzZXJJZCI6ImY5MzIyYzNhLTA4MmYtNGMxMy1hNGIyLTgzODExNTFlYjJhZiIsImlhdCI6MTc4MDU1OTEwMSwiZXhwIjoxNzgwNjQ1NTAxfQ.vYsu27dbU9iwQcQSJNJJyDo9LkMjhz_LdvdiXnWCzyqQakOda04yKk3RwddYR3O97iOz6JHIFOgwjH48vvvwmA', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', 0xf9322c3a082f4c13a4b28381151eb2af);

-- --------------------------------------------------------

--
-- Table structure for table `transfert_audit`
--

CREATE TABLE `transfert_audit` (
  `id` binary(16) NOT NULL,
  `action` varchar(255) DEFAULT NULL,
  `date_action` datetime(6) DEFAULT NULL,
  `details` varchar(255) DEFAULT NULL,
  `utilisateur_id` binary(16) DEFAULT NULL,
  `demande_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `unite_enseignement`
--

CREATE TABLE `unite_enseignement` (
  `id` binary(16) NOT NULL,
  `code` varchar(255) NOT NULL,
  `coefficient` int(11) DEFAULT NULL,
  `credits` int(11) DEFAULT NULL,
  `intitule` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `unite_enseignement`
--

INSERT INTO `unite_enseignement` (`id`, `code`, `coefficient`, `credits`, `intitule`) VALUES
(0x315a7fe9e8b84d4a95397c82a1386ab6, 'INF101', 1, 6, 'Programmation Java'),
(0x4d84a87ca5ce4a13ae671616a5685e49, 'INF102', 1, 6, 'Bases de données'),
(0x54e8b8b4f0704e9b812e65d67f8a803e, 'ENG-L1-01', 1, 4, 'Anglais Technique L1'),
(0x647fb3f5f8b740c4a05acfa8fcb03a74, 'MAT-L1-01', 1, 6, 'Analyse Mathématique L1'),
(0xd474f73570814841a746436be5f19303, 'INF-L2-01', 1, 6, 'Algorithmique L2'),
(0xd69b5d77ee454f3ab9775a15d0923f0a, 'ENG-L2-01', 1, 4, 'Anglais Technique L2'),
(0xeb80ca2777734ac1a90d5eb87abe8b2d, 'MAT-L2-01', 1, 6, 'Analyse Mathématique L2'),
(0xf7fc2422c0e6499a8df499c6ed5cae40, 'INF-L1-01', 1, 6, 'Algorithmique L1');

-- --------------------------------------------------------

--
-- Table structure for table `utilisateur`
--

CREATE TABLE `utilisateur` (
  `utilisateur_id` binary(16) NOT NULL,
  `actif` bit(1) DEFAULT NULL,
  `bloque_jusqua` datetime(6) DEFAULT NULL,
  `date_creation` datetime(6) DEFAULT NULL,
  `derniere_connexion` datetime(6) DEFAULT NULL,
  `login` varchar(50) NOT NULL,
  `mot_de_passe_hash` varchar(255) NOT NULL,
  `sel` varchar(255) DEFAULT NULL,
  `tentative_echec` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `utilisateur`
--

INSERT INTO `utilisateur` (`utilisateur_id`, `actif`, `bloque_jusqua`, `date_creation`, `derniere_connexion`, `login`, `mot_de_passe_hash`, `sel`, `tentative_echec`) VALUES
(0x011c0f6ea6284e72a4e8a6bd6d83328e, b'1', NULL, '2026-06-04 09:17:04.000000', NULL, 'bokila.lydie', '$2a$10$M2xmAt2Wo1xrpDuuWd7JfOQXIni.SP5Ry2W5074pwECXMueknauS6', NULL, 0),
(0x0a4bf9a029e542c68c82808c45e1373a, b'1', NULL, '2026-06-04 09:02:56.000000', NULL, 'kabasele.simon', '$2a$10$V8jYqP2D0tuaWGvoQUMsxuxLS9b6FN.tEZxDhHKML7kZaJXE5tw3G', NULL, 0),
(0x0ab12c13583c41e6b78230a4d7339565, b'1', NULL, '2026-06-04 09:02:55.000000', NULL, 'mukendi.esther', '$2a$10$Y96RIqDaqp9978BhhZa7/edlymWCOqbAA9sq4MUtRWjInLFFeOtiS', NULL, 0),
(0x21ea8449af7040ffa248967671f970ec, b'1', NULL, '2026-06-04 09:17:04.000000', NULL, 'nguizani.blaise', '$2a$10$SVKuLj7VuW5OYlMP.QTST.lpZXpYoKv37lp1H5jKUwcq3eVbXGj1.', NULL, 0),
(0x25d2670423994e8893389213b9673384, b'1', NULL, '2026-06-04 09:17:03.000000', NULL, 'kahindo.joy', '$2a$10$w.3zd25HkusMUfJJjZLVMukesUzwwIFqYCkQoZ.NO/PpSvPenHJnC', NULL, 0),
(0x30253f9b39044ef58a6e0d696e235f16, b'1', NULL, '2026-06-04 09:02:56.000000', NULL, 'biaya.felix', '$2a$10$OHbhbNPRi07d23dPV4BeRuW4o1/pzCfO69hPJgyTO5MjtBmnDWtNy', NULL, 0),
(0x42284433d8e148fd80de4cbc9838139f, b'1', NULL, '2026-06-04 09:02:55.000000', NULL, 'kapinga.claire', '$2a$10$6qp6Pb62QQBP0EZM4VSmX.UtxQox3YbSyazE3kq9Vu3vwvHeOn4XO', NULL, 0),
(0x494102a1d33942df967aa748d4c21b14, b'1', NULL, '2026-06-04 09:02:56.000000', NULL, 'yav.berthe', '$2a$10$ShPDKLrhUDEJ2oyHln7LNuIkIcSSZTXbKwI5.KxrbjO9P1wPMfhyC', NULL, 0),
(0x49937d7b717c409e95b3b2aa47e5dfb4, b'1', NULL, '2026-06-04 09:17:03.000000', NULL, 'tshibala.remi', '$2a$10$EGclz/O.h0iRA5AfysfZIOl7aP/44HzXoBOuahD0Yi5wVGiwmf04O', NULL, 0),
(0x69bfd0061a8e4b239fbb7a220db4d9e2, b'1', NULL, '2026-06-04 09:02:55.000000', NULL, 'ngoy.david', '$2a$10$U4ybPfYTzR.efT1oPM32ve8cPN8EDVO13Ao89ZJxfZSIJM7ie9CF.', NULL, 0),
(0x6fd7463988f3431f904e02bb96f8689e, b'1', NULL, '2026-06-04 09:02:56.000000', NULL, 'mulumba.ruth', '$2a$10$gKURfdFHo/9t6/BgAKGPgO4dGHHvXAjclmTH1IiC5o0gx3aGusP82', NULL, 0),
(0x80df9c9d689a4b99a76361be25c4aed7, b'1', NULL, '2026-06-04 09:17:04.000000', NULL, 'basila.gerard', '$2a$10$TmufakXxN9eR0kb8VInJxOJ18We2eyHH7UcovrkyamdrTO9CTNWeG', NULL, 0),
(0x89ff712c872f44feab0a61161a9464ba, b'1', NULL, '2026-06-04 09:02:57.000000', NULL, 'ndomansi.marc', '$2a$10$xP2SW5vIO77IMqf/Sj9Rmu2F6nHMzyT3r.qE1oIGWJDS30sLOpWFC', NULL, 0),
(0x8d2a29a27a574651a1038518b1a05f00, b'1', NULL, '2026-06-04 09:02:54.000000', NULL, 'bakongo.sarah', '$2a$10$bOP5iNkpIfJwTFHSwy0UiOm.LR3sQEOI.1WGIuL41Chgu/nM1tL0.', NULL, 0),
(0x90e1dc1f58d54a0bb90232619d944773, b'1', NULL, '2026-06-02 19:24:13.000000', '2026-06-04 09:03:09.000000', 'admin', '$2a$10$KHLodQ7EtokSqZ3nq7OrGeppw.e2X7S9CyjOuFjhmHptsG.JoFyX.', NULL, 0),
(0x9efce698707f4c06a5122540e7846ffc, b'1', NULL, '2026-06-04 09:02:56.000000', NULL, 'tshimanga.marc', '$2a$10$uZ8AEXurZmRzMbK9EYvbmOr6ZJ1zYvLFczcYEso3obU6CeJ1evcxu', NULL, 0),
(0x9f87cae8929f495d9bf1e60be7a69124, b'1', NULL, '2026-06-04 09:02:56.000000', NULL, 'badibanga.joel', '$2a$10$nosn8vtbqyBijOoSSU4vhuJTHEuBOh3Ut4zBgyE/n5JZpLxLljg3y', NULL, 0),
(0xa19756c7f9044b8186e7b17ab97c258d, b'1', NULL, '2026-06-04 09:02:56.000000', NULL, 'nzuzi.rebecca', '$2a$10$yNcXGVg1A7lDM6Gi.rN.hOn4HfTgTVEUqP/WAm1av/RfqnIyOIMXy', NULL, 0),
(0xa3f8cd05a699437a830e344e2cc06d0e, b'1', NULL, '2026-06-04 09:17:04.000000', NULL, 'lodja.serge', '$2a$10$ihOcrAOiFCCtQ6PRhs6JOOqE0MjIDSe/MsZ/dtUCUb6VDduneM1G6', NULL, 0),
(0xaa8b5b2125bc4017af97320c75e8bca8, b'1', NULL, '2026-06-04 09:02:55.000000', NULL, 'mabiala.freddy', '$2a$10$yiljtkZNfQZUlafVudr8OOCAGKKTgSOWeC/I9NmQ4Cz1ebx0lmdf2', NULL, 0),
(0xac1c0f2d40bb4c098b392824d83a7b6a, b'1', NULL, '2026-06-04 09:02:55.000000', NULL, 'kalala.patrick', '$2a$10$Qtr8GWusktQfhQS1BNtj9uZczBv0Anlyv0BVisCnIzbeTBBrkIEj2', NULL, 0),
(0xb9fa0e9409034427999d64b5cf21a04d, b'1', NULL, '2026-06-04 09:17:04.000000', NULL, 'mwaku.fifi', '$2a$10$HQstZtFRQwTbpiysNrdRU.M/lNPqflcW7uCteYVWllIkNW.DWjyLS', NULL, 0),
(0xc38d23ced8e44504998f1a382f11be29, b'1', NULL, '2026-06-04 08:42:11.000000', NULL, 'jean.dupont', '$2a$10$Am6bGxxsIqw2YxtH0qrWi.T9tKHF76TjAqKWmyhzH0rZ1G8Pr13CS', NULL, 0),
(0xc5ebf0c2f4db45c483bb376ca846faf0, b'1', NULL, '2026-06-04 09:02:56.000000', NULL, 'lukeni.grace', '$2a$10$eUvxDxZzOrD7wQBHxSAGhej3CTp9ZoM/IPS7l4Lu8A.wW/TvgqJBa', NULL, 0),
(0xcbf0a790babd4db78f9a42e162deadb7, b'1', NULL, '2026-06-04 09:17:04.000000', NULL, 'mpaka.henri', '$2a$10$oC75dqNiE80acOMvmfW5KuKA7YxQiwgZGgpaivcwhpqpmSNMY7DxS', NULL, 0),
(0xd1865d0004be43b9bb70f138d6a7b366, b'1', NULL, '2026-06-04 09:02:55.000000', NULL, 'lufungula.paul', '$2a$10$yQvVLXnifv4SQrjrgd0yG.TxVck.JA.yg7hKwXEGc936nRbhPqH0O', NULL, 0),
(0xded9e8f4920e4d20b4e2ce43a2b346e0, b'1', NULL, '2026-06-04 09:17:04.000000', NULL, 'kinzanza.noella', '$2a$10$bp5nWO52H8HJGGXhgqfEBuSi8hk8u2fBtAjZaH5lw5PDM7K4k.8ci', NULL, 0),
(0xdfe42a50f1a542789b530f5239055603, b'1', NULL, '2026-06-04 09:17:03.000000', NULL, 'mutombo.elie', '$2a$10$vPlpYKUZpIiGGpmwNTNxaOD6rohhjzRTz28Oceutg0VXQeRv6bkl.', NULL, 0),
(0xeb2fcdb84cb54f378caa8b03bd7c8029, b'1', NULL, '2026-06-04 08:42:12.000000', NULL, 'robert.smith', '$2a$10$5kJW.wSHtOTt8pLoF08mk.YBIDISA0p9VUo6ej3L3SF5lHw3v2zlC', NULL, 0),
(0xf0afeff521c145c494929912f5cfbd4c, b'1', NULL, '2026-06-04 08:42:12.000000', NULL, 'marie.curie', '$2a$10$quufiXfAlZrQ12zT5y5TauLTEld.aPXTzi8VH.2kxJmZZXVo./Aru', NULL, 0),
(0xf9322c3a082f4c13a4b28381151eb2af, b'1', NULL, '2026-06-04 08:42:11.000000', '2026-06-04 10:08:52.000000', 'agent', '$2a$10$iUzaVI6NkLSLJ6zu9w2b.eZNPJgnGBChl7sczxMts1sHRxMrL7x/m', NULL, 0),
(0xfee5952042914cb3ac76e29a96d65559, b'1', NULL, '2026-06-04 09:02:55.000000', NULL, 'kavira.alice', '$2a$10$GjzZHs3pZX14x1f.DL4H3u4ooRgD8YcJW1ZOE9yRqgjuRmnGC83Ce', NULL, 0);

-- --------------------------------------------------------

--
-- Table structure for table `utilisateur_role`
--

CREATE TABLE `utilisateur_role` (
  `role_id` binary(16) NOT NULL,
  `utilisateur_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `utilisateur_role`
--

INSERT INTO `utilisateur_role` (`role_id`, `utilisateur_id`) VALUES
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x011c0f6ea6284e72a4e8a6bd6d83328e),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x0a4bf9a029e542c68c82808c45e1373a),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x0ab12c13583c41e6b78230a4d7339565),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x21ea8449af7040ffa248967671f970ec),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x25d2670423994e8893389213b9673384),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x30253f9b39044ef58a6e0d696e235f16),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x42284433d8e148fd80de4cbc9838139f),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x494102a1d33942df967aa748d4c21b14),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x49937d7b717c409e95b3b2aa47e5dfb4),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x69bfd0061a8e4b239fbb7a220db4d9e2),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x6fd7463988f3431f904e02bb96f8689e),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x80df9c9d689a4b99a76361be25c4aed7),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x89ff712c872f44feab0a61161a9464ba),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x8d2a29a27a574651a1038518b1a05f00),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x9efce698707f4c06a5122540e7846ffc),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0x9f87cae8929f495d9bf1e60be7a69124),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xa19756c7f9044b8186e7b17ab97c258d),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xa3f8cd05a699437a830e344e2cc06d0e),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xaa8b5b2125bc4017af97320c75e8bca8),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xac1c0f2d40bb4c098b392824d83a7b6a),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xb9fa0e9409034427999d64b5cf21a04d),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xc38d23ced8e44504998f1a382f11be29),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xc5ebf0c2f4db45c483bb376ca846faf0),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xcbf0a790babd4db78f9a42e162deadb7),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xd1865d0004be43b9bb70f138d6a7b366),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xded9e8f4920e4d20b4e2ce43a2b346e0),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xdfe42a50f1a542789b530f5239055603),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xeb2fcdb84cb54f378caa8b03bd7c8029),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xf0afeff521c145c494929912f5cfbd4c),
(0x04929aaaeefa4bef9fe3a1e820a3cb92, 0xfee5952042914cb3ac76e29a96d65559),
(0x2e2cbdb77dc8464c85e27f1fadace2b9, 0xf9322c3a082f4c13a4b28381151eb2af),
(0x56096d4d0bc145a9a3ee25d9252e8184, 0x90e1dc1f58d54a0bb90232619d944773);

-- --------------------------------------------------------

--
-- Table structure for table `validation`
--

CREATE TABLE `validation` (
  `id` binary(16) NOT NULL,
  `commentaire` varchar(255) DEFAULT NULL,
  `date_soumission` datetime(6) DEFAULT NULL,
  `date_validation` datetime(6) DEFAULT NULL,
  `entite_id` binary(16) DEFAULT NULL,
  `entite_type` varchar(255) DEFAULT NULL,
  `etape` int(11) DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL,
  `statut` varchar(255) DEFAULT NULL,
  `valideur_id` binary(16) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `verification`
--

CREATE TABLE `verification` (
  `id` binary(16) NOT NULL,
  `commentaire` varchar(255) DEFAULT NULL,
  `date_verification` datetime(6) DEFAULT NULL,
  `resultat` bit(1) DEFAULT NULL,
  `verificateur_id` binary(16) DEFAULT NULL,
  `document_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `version_document`
--

CREATE TABLE `version_document` (
  `id` binary(16) NOT NULL,
  `chemin_stockage` varchar(255) DEFAULT NULL,
  `date_modification` datetime(6) DEFAULT NULL,
  `hash` varchar(255) DEFAULT NULL,
  `version` int(11) DEFAULT NULL,
  `document_id` binary(16) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `workflow`
--

CREATE TABLE `workflow` (
  `id` binary(16) NOT NULL,
  `actif` bit(1) DEFAULT NULL,
  `description` varchar(255) DEFAULT NULL,
  `nom` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `alerte`
--
ALTER TABLE `alerte`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK6nnyt12viisltpad2lw9mvkdv` (`regle_id`);

--
-- Indexes for table `anomalie`
--
ALTER TABLE `anomalie`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `audit_log`
--
ALTER TABLE `audit_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_audit_date` (`date_action`),
  ADD KEY `idx_audit_login` (`utilisateur_login`);

--
-- Indexes for table `cours_equivalent`
--
ALTER TABLE `cours_equivalent`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKp7c23xq0hwii42h1tsdw9xe6d` (`equivalence_id`);

--
-- Indexes for table `credit`
--
ALTER TABLE `credit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKt65m4y9y4qflj64721tukqukd` (`parcours_academique_id`);

--
-- Indexes for table `demande_transfert`
--
ALTER TABLE `demande_transfert`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKomrlc9xfuextimr234mkiu8s5` (`etudiant_id`);

--
-- Indexes for table `document`
--
ALTER TABLE `document`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `equivalence`
--
ALTER TABLE `equivalence`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKf8s8sr058pgjekqqqwj3aheih` (`demande_id`);

--
-- Indexes for table `etablissement_anterieur`
--
ALTER TABLE `etablissement_anterieur`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK5gwgexf1yck7f3h1ujbsr4988` (`etudiant_id`);

--
-- Indexes for table `etape_validation`
--
ALTER TABLE `etape_validation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK4rmsv3ixc27jsddd9io6qyid5` (`workflow_id`);

--
-- Indexes for table `etudiant`
--
ALTER TABLE `etudiant`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKrrlvbi78hs4m4ltg9of8dwyd4` (`numero_etudiant`),
  ADD UNIQUE KEY `UK5f5gp12dpncbvi9ugxey26g52` (`utilisateur_id`);

--
-- Indexes for table `evenement_declencheur`
--
ALTER TABLE `evenement_declencheur`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `historique_analyse`
--
ALTER TABLE `historique_analyse`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKr8jtg1txy3qvhvypnforuwfxo` (`alerte_id`);

--
-- Indexes for table `historique_validation`
--
ALTER TABLE `historique_validation`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKdhnf9r4ta1oax9wbapkep7ny9` (`validation_id`);

--
-- Indexes for table `journal_connexion`
--
ALTER TABLE `journal_connexion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKlx1xtm0ioe60oj5ur2n9y7lsd` (`utilisateur_id`);

--
-- Indexes for table `journal_fraude`
--
ALTER TABLE `journal_fraude`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `note`
--
ALTER TABLE `note`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK6mo11w8td1djlsuysueu4banx` (`parcours_academique_id`),
  ADD KEY `FK7icn7ktnxlxwg97nu4l37i6h6` (`unite_enseignement_id`);

--
-- Indexes for table `notification`
--
ALTER TABLE `notification`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `parcours_academique`
--
ALTER TABLE `parcours_academique`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKr50wynj7gcebpnod5iy6vifk` (`etudiant_id`);

--
-- Indexes for table `permission`
--
ALTER TABLE `permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKbwghnsaawkyyk6jdqxmg45so2` (`ressource`,`action`);

--
-- Indexes for table `piece_justificative`
--
ALTER TABLE `piece_justificative`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKl0n5fkyqyw3ycwvt6945f462c` (`demande_id`);

--
-- Indexes for table `preference_notification`
--
ALTER TABLE `preference_notification`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `profil`
--
ALTER TABLE `profil`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK4bvved4j0itu3lpkuf3usgttj` (`email`),
  ADD UNIQUE KEY `UK3yoqpmlas38ii1u8ejfxsnlhw` (`utilisateur_id`);

--
-- Indexes for table `rapport`
--
ALTER TABLE `rapport`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `regle_detection`
--
ALTER TABLE `regle_detection`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK6u1k6pqq7suwepwcfskympy3s` (`nom`);

--
-- Indexes for table `role_permission`
--
ALTER TABLE `role_permission`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `FKa6jx8n8xkesmjmv6jqug6bg68` (`role_id`);

--
-- Indexes for table `sanction`
--
ALTER TABLE `sanction`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKa6d5obig6csbpijel2spgwd8` (`etudiant_id`);

--
-- Indexes for table `session`
--
ALTER TABLE `session`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UK99a8wt1ryupsm3bw11qtj7oo1` (`token`),
  ADD KEY `FKpvbbk7pwfj86i2slc6sg7w41h` (`utilisateur_id`);

--
-- Indexes for table `transfert_audit`
--
ALTER TABLE `transfert_audit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK9tvuuw3eveuwxq20jbx9y1dar` (`demande_id`);

--
-- Indexes for table `unite_enseignement`
--
ALTER TABLE `unite_enseignement`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UKa51ffonh9xiq4w5xfdmbpefoh` (`code`);

--
-- Indexes for table `utilisateur`
--
ALTER TABLE `utilisateur`
  ADD PRIMARY KEY (`utilisateur_id`),
  ADD UNIQUE KEY `UK18vwp4resqussqmlpqnymfqxk` (`login`);

--
-- Indexes for table `utilisateur_role`
--
ALTER TABLE `utilisateur_role`
  ADD PRIMARY KEY (`role_id`,`utilisateur_id`),
  ADD KEY `FK6kifvrsfkpqn502r5ipjl5pvu` (`utilisateur_id`);

--
-- Indexes for table `validation`
--
ALTER TABLE `validation`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `verification`
--
ALTER TABLE `verification`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKnxacb4h61pmtubn5a34fthjbv` (`document_id`);

--
-- Indexes for table `version_document`
--
ALTER TABLE `version_document`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FKhacjlg1amj3myd7wcq1ik9ad7` (`document_id`);

--
-- Indexes for table `workflow`
--
ALTER TABLE `workflow`
  ADD PRIMARY KEY (`id`);

--
-- Constraints for dumped tables
--

--
-- Constraints for table `alerte`
--
ALTER TABLE `alerte`
  ADD CONSTRAINT `FK6nnyt12viisltpad2lw9mvkdv` FOREIGN KEY (`regle_id`) REFERENCES `regle_detection` (`id`);

--
-- Constraints for table `cours_equivalent`
--
ALTER TABLE `cours_equivalent`
  ADD CONSTRAINT `FKp7c23xq0hwii42h1tsdw9xe6d` FOREIGN KEY (`equivalence_id`) REFERENCES `equivalence` (`id`);

--
-- Constraints for table `credit`
--
ALTER TABLE `credit`
  ADD CONSTRAINT `FKt65m4y9y4qflj64721tukqukd` FOREIGN KEY (`parcours_academique_id`) REFERENCES `parcours_academique` (`id`);

--
-- Constraints for table `demande_transfert`
--
ALTER TABLE `demande_transfert`
  ADD CONSTRAINT `FKomrlc9xfuextimr234mkiu8s5` FOREIGN KEY (`etudiant_id`) REFERENCES `etudiant` (`id`);

--
-- Constraints for table `equivalence`
--
ALTER TABLE `equivalence`
  ADD CONSTRAINT `FKarngp4goqh74rvwgn8oxcsx72` FOREIGN KEY (`demande_id`) REFERENCES `demande_transfert` (`id`);

--
-- Constraints for table `etablissement_anterieur`
--
ALTER TABLE `etablissement_anterieur`
  ADD CONSTRAINT `FK5gwgexf1yck7f3h1ujbsr4988` FOREIGN KEY (`etudiant_id`) REFERENCES `etudiant` (`id`);

--
-- Constraints for table `etape_validation`
--
ALTER TABLE `etape_validation`
  ADD CONSTRAINT `FK4rmsv3ixc27jsddd9io6qyid5` FOREIGN KEY (`workflow_id`) REFERENCES `workflow` (`id`);

--
-- Constraints for table `etudiant`
--
ALTER TABLE `etudiant`
  ADD CONSTRAINT `FKk1k5fhsjak7v0uk031i5geqj9` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateur` (`utilisateur_id`);

--
-- Constraints for table `historique_analyse`
--
ALTER TABLE `historique_analyse`
  ADD CONSTRAINT `FKr8jtg1txy3qvhvypnforuwfxo` FOREIGN KEY (`alerte_id`) REFERENCES `alerte` (`id`);

--
-- Constraints for table `historique_validation`
--
ALTER TABLE `historique_validation`
  ADD CONSTRAINT `FKdhnf9r4ta1oax9wbapkep7ny9` FOREIGN KEY (`validation_id`) REFERENCES `validation` (`id`);

--
-- Constraints for table `journal_connexion`
--
ALTER TABLE `journal_connexion`
  ADD CONSTRAINT `FKlx1xtm0ioe60oj5ur2n9y7lsd` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateur` (`utilisateur_id`);

--
-- Constraints for table `note`
--
ALTER TABLE `note`
  ADD CONSTRAINT `FK6mo11w8td1djlsuysueu4banx` FOREIGN KEY (`parcours_academique_id`) REFERENCES `parcours_academique` (`id`),
  ADD CONSTRAINT `FK7icn7ktnxlxwg97nu4l37i6h6` FOREIGN KEY (`unite_enseignement_id`) REFERENCES `unite_enseignement` (`id`);

--
-- Constraints for table `parcours_academique`
--
ALTER TABLE `parcours_academique`
  ADD CONSTRAINT `FKr50wynj7gcebpnod5iy6vifk` FOREIGN KEY (`etudiant_id`) REFERENCES `etudiant` (`id`);

--
-- Constraints for table `piece_justificative`
--
ALTER TABLE `piece_justificative`
  ADD CONSTRAINT `FKl0n5fkyqyw3ycwvt6945f462c` FOREIGN KEY (`demande_id`) REFERENCES `demande_transfert` (`id`);

--
-- Constraints for table `profil`
--
ALTER TABLE `profil`
  ADD CONSTRAINT `FKphyahj97b6bpwu6csy41nquba` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateur` (`utilisateur_id`);

--
-- Constraints for table `role_permission`
--
ALTER TABLE `role_permission`
  ADD CONSTRAINT `FKa6jx8n8xkesmjmv6jqug6bg68` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`),
  ADD CONSTRAINT `FKf8yllw1ecvwqy3ehyxawqa1qp` FOREIGN KEY (`permission_id`) REFERENCES `permission` (`id`);

--
-- Constraints for table `sanction`
--
ALTER TABLE `sanction`
  ADD CONSTRAINT `FKa6d5obig6csbpijel2spgwd8` FOREIGN KEY (`etudiant_id`) REFERENCES `etudiant` (`id`);

--
-- Constraints for table `session`
--
ALTER TABLE `session`
  ADD CONSTRAINT `FKpvbbk7pwfj86i2slc6sg7w41h` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateur` (`utilisateur_id`);

--
-- Constraints for table `transfert_audit`
--
ALTER TABLE `transfert_audit`
  ADD CONSTRAINT `FK9tvuuw3eveuwxq20jbx9y1dar` FOREIGN KEY (`demande_id`) REFERENCES `demande_transfert` (`id`);

--
-- Constraints for table `utilisateur_role`
--
ALTER TABLE `utilisateur_role`
  ADD CONSTRAINT `FK6kifvrsfkpqn502r5ipjl5pvu` FOREIGN KEY (`utilisateur_id`) REFERENCES `utilisateur` (`utilisateur_id`),
  ADD CONSTRAINT `FKad9wf1u7gjbx2p2y9hs8ow39x` FOREIGN KEY (`role_id`) REFERENCES `role` (`id`);

--
-- Constraints for table `verification`
--
ALTER TABLE `verification`
  ADD CONSTRAINT `FKnxacb4h61pmtubn5a34fthjbv` FOREIGN KEY (`document_id`) REFERENCES `document` (`id`);

--
-- Constraints for table `version_document`
--
ALTER TABLE `version_document`
  ADD CONSTRAINT `FKhacjlg1amj3myd7wcq1ik9ad7` FOREIGN KEY (`document_id`) REFERENCES `document` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
