-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : dim. 21 juin 2026 à 19:53
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `bmpad_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `username` varchar(100) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `module` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `user_id`, `username`, `action`, `module`, `description`, `ip_address`, `user_agent`, `created_at`) VALUES
(1, 1, 'admin', 'create', 'users', 'Utilisateur créé: bruno (Rôle: gestionnaire_projets)', '::1', NULL, '2026-05-17 21:08:05'),
(2, 1, 'admin', 'create', 'publications', 'Création de la publication : rapport', '::1', NULL, '2026-05-18 03:00:16'),
(3, 1, 'admin', 'create', 'publications', 'Création de la publication : sley', '::1', NULL, '2026-05-18 03:01:29'),
(4, 1, 'admin', 'create', 'publications', 'Création de la publication : janvier', '::1', NULL, '2026-05-18 03:20:49'),
(5, 1, 'admin', 'create', 'actualites', 'Création : Nomination de Sky', '::1', NULL, '2026-05-18 03:38:19'),
(6, 1, 'admin', 'create', 'projets', 'Création : construction de Sley Multi-services', '::1', NULL, '2026-05-18 03:47:33'),
(7, 1, 'admin', 'update', 'projets', 'Modification : Réhabilitation du Réseau Routier National', '::1', NULL, '2026-05-18 04:42:38'),
(8, 1, 'admin', 'update', 'projets', 'Modification : Programme Éducation Numérique 2027', '::1', NULL, '2026-05-18 05:15:40'),
(9, 1, 'admin', 'create', 'partenaires', 'Création : SMS', '::1', NULL, '2026-05-18 05:27:12'),
(10, 1, 'admin', 'update', 'projets', 'Modification : Réhabilitation du Réseau Routier National', '::1', NULL, '2026-05-18 05:43:22'),
(11, 1, 'admin', 'create', 'users', 'Utilisateur créé: Mundy (Rôle: super_admin)', '::1', NULL, '2026-05-18 06:00:20'),
(14, 1, 'admin', 'create', 'users', 'Utilisateur créé: admin1 (Rôle: super_admin)', '::1', NULL, '2026-05-18 07:35:49'),
(15, 1, 'admin', 'update', 'users', 'Utilisateur modifié: admin (Rôle: super_admin)', '::1', NULL, '2026-06-20 19:28:39');

-- --------------------------------------------------------

--
-- Structure de la table `actualites`
--

CREATE TABLE `actualites` (
  `id` int(11) NOT NULL,
  `titre` varchar(200) NOT NULL,
  `contenu` text NOT NULL,
  `vues` int(11) DEFAULT 0,
  `image` varchar(255) DEFAULT NULL,
  `date_publication` date NOT NULL,
  `auteur_id` int(11) DEFAULT NULL,
  `statut` enum('publié','brouillon') DEFAULT 'brouillon',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `actualites`
--

INSERT INTO `actualites` (`id`, `titre`, `contenu`, `vues`, `image`, `date_publication`, `auteur_id`, `statut`, `created_at`) VALUES
(1, 'Lancement du Programme Infrastructure 2026-2030', 'Le BMPAD annonce le lancement officiel du nouveau programme quinquennal d\'infrastructures avec un budget record de 500 milliards de FCFA. Ce programme ambitieux couvrira les secteurs des routes, de l\'énergie et de l\'eau potable sur l\'ensemble du territoire national.', 8, NULL, '2026-05-12', 1, 'publié', '2026-05-17 11:01:16'),
(2, 'Publication du Rapport Annuel d\'Audit 2025', 'Le rapport d\'audit indépendant pour l\'exercice 2025 est désormais disponible en téléchargement sur notre portail. Ce document atteste de la bonne gestion des fonds publics et de la transparence de nos opérations.', 5, NULL, '2026-05-08', 1, 'publié', '2026-05-17 11:01:16'),
(3, 'Signature de Partenariats Stratégiques', 'De nouveaux accords de coopération ont été signés avec des institutions internationales pour renforcer la transparence et l\'efficacité dans la gestion des projets publics.', 4, NULL, '2026-05-02', 1, 'publié', '2026-05-17 11:01:16'),
(4, 'Nomination de Sky', 'Men yon tèks kout pou nonmen yon moun kòm direktè:\r\n\r\n**📢 Nòt Ofisyèl Nominasyon**\r\n\r\nNou gen plezi anonse nominasyon **[Non moun nan]** kòm **Direktè [non sèvis / depatman / òganizasyon an]**, apati de **[dat]**.\r\n\r\nAk eksperyans li, sans responsablite li ak angajman li, nou kwè li pral pote nouvo dinamis, lidèchip ak rezilta pozitif nan fonksyon sa a.\r\n\r\nNou swete li anpil siksè nan nouvo responsablite sa yo epi nou ankouraje tout ekip la pou kolabore avè l nan reyalizasyon objektif enstitisyon an.\r\n\r\n**Felisitasyon pou nominasyon sa a, epi anpil siksè nan misyon an.**\r\n\r\n**Siyati:**\r\n[Non òganizasyon / responsab]\r\n[Dat]\r\n\r\nSi se pou yon afich oswa rezo sosyal, mwen ka fè yon vèsyon ki pi kout ak plis pwofesyonèl.', 3, 'news_1779075499_30e16e4e.jpeg', '2026-05-18', 1, 'publié', '2026-05-18 03:38:19');

-- --------------------------------------------------------

--
-- Structure de la table `appels_offres`
--

CREATE TABLE `appels_offres` (
  `id` int(11) NOT NULL,
  `reference` varchar(20) NOT NULL,
  `objet` text NOT NULL,
  `fichier` varchar(255) DEFAULT NULL,
  `date_limite` date NOT NULL,
  `statut` enum('ouvert','cloture_proche','ferme') DEFAULT 'ouvert',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `appels_offres`
--

INSERT INTO `appels_offres` (`id`, `reference`, `objet`, `fichier`, `date_limite`, `statut`, `created_at`) VALUES
(1, 'AO-2026-045', 'Fourniture d\'équipements informatiques pour les services déconcentrés du BMPAD', NULL, '2026-06-30', 'cloture_proche', '2026-05-17 11:01:16'),
(2, 'AO-2026-042', 'Construction et réhabilitation de salles de classe – Lot Sud (45 établissements)', NULL, '2026-06-15', 'ouvert', '2026-05-17 11:01:16'),
(3, 'AO-2026-038', 'Audit externe des comptes – Exercices 2024-2025', NULL, '2026-06-05', 'cloture_proche', '2026-05-17 11:01:16'),
(4, 'O864', 'ACHAT D\'UN TERRAIN', NULL, '2026-10-24', 'ferme', '2026-05-17 19:24:28');

-- --------------------------------------------------------

--
-- Structure de la table `article_likes`
--

CREATE TABLE `article_likes` (
  `id` int(11) NOT NULL,
  `article_id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `article_likes`
--

INSERT INTO `article_likes` (`id`, `article_id`, `ip_address`, `user_agent`, `created_at`) VALUES
(5, 1, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-05-18 01:29:38'),
(7, 2, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-05-18 01:29:47'),
(9, 4, '::1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/148.0.0.0 Safari/537.36', '2026-05-19 20:28:11');

-- --------------------------------------------------------

--
-- Structure de la table `equipe`
--

CREATE TABLE `equipe` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `poste` varchar(150) NOT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `ordre` int(11) DEFAULT 0,
  `actif` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `equipe`
--

INSERT INTO `equipe` (`id`, `nom`, `poste`, `photo`, `bio`, `email`, `telephone`, `ordre`, `actif`, `created_at`) VALUES
(1, 'Nou se', 'Directeur Général', 'photo_1782064190_e19ddc6d.jpg', 'Plus de 20 ans d\'expérience en gestion de projets publics et gouvernance.', 'directeur1@bmpad.bj', '44275748', 1, 1, '2026-05-17 22:53:11'),
(2, 'Mop', 'Directrice Administrative et Financière', 'photo_1782064206_6c54ce7b.jpeg', 'mwwe', 'ok@bmpad.bj', '7665', 2, 1, '2026-05-17 22:53:11'),
(3, 'M. uytetg', 'Directeur Technique', 'photo_1782064229_9da06f20.jpeg', 'Ingénieur en chef, spécialiste en infrastructures et suivi de projets.', 'dt@bmpad.bj', '', 3, 1, '2026-05-17 22:53:11');

-- --------------------------------------------------------

--
-- Structure de la table `messages_contact`
--

CREATE TABLE `messages_contact` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `sujet` varchar(200) DEFAULT NULL,
  `message` text NOT NULL,
  `date_envoi` timestamp NOT NULL DEFAULT current_timestamp(),
  `lu` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `messages_contact`
--

INSERT INTO `messages_contact` (`id`, `nom`, `email`, `sujet`, `message`, `date_envoi`, `lu`) VALUES
(1, 'stanley', 'stanleystcyr097@gmail.com', 'info', 'apppel', '2026-05-17 19:01:35', 1),
(2, 'Bruno', 'stanleystcyr16@gmail.com', 'Projert', 'j\'ai un new projet', '2026-05-17 20:34:44', 1),
(3, 'tre', 'stanleystcyr097@gmail.com', 'sdd', 'lokbv nbvd', '2026-05-18 05:45:58', 1),
(4, 'MA', 'msr@gmail.com', 'information', 'byuby yv yfbuyief', '2026-05-19 20:30:41', 1);

-- --------------------------------------------------------

--
-- Structure de la table `newsletter_subscribers`
--

CREATE TABLE `newsletter_subscribers` (
  `id` int(11) NOT NULL,
  `email` varchar(100) NOT NULL,
  `date_inscription` timestamp NOT NULL DEFAULT current_timestamp(),
  `actif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `partenaires`
--

CREATE TABLE `partenaires` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `logo` varchar(255) DEFAULT NULL,
  `site_web` varchar(255) DEFAULT NULL,
  `ordre` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `partenaires`
--

INSERT INTO `partenaires` (`id`, `nom`, `logo`, `site_web`, `ordre`) VALUES
(1, 'Banque Mondiale', 'banque-mondiale.png', 'https://www.banquemondiale.org', 1),
(2, 'PNUD', 'pnud.png', 'https://www.undp.org/fr', 2),
(3, 'Union Africaine', 'union-africaine.png', 'https://au.int/fr', 3),
(4, 'Nations Unies', 'nations-unies.png', 'https://www.un.org/fr', 4),
(5, 'Union Européenne', 'union-europeenne.png', 'https://european-union.europa.eu', 5),
(6, 'SMS', 'partner_1779082032_6568b44d.png', 'https://www.facebook.com/sleydesign', 1);

-- --------------------------------------------------------

--
-- Structure de la table `projets`
--

CREATE TABLE `projets` (
  `id` int(11) NOT NULL,
  `nom` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `statut` enum('en_cours','termine','a_venir') DEFAULT 'en_cours',
  `progression` int(11) DEFAULT 0 CHECK (`progression` between 0 and 100),
  `date_debut` date DEFAULT NULL,
  `date_fin` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `projets`
--

INSERT INTO `projets` (`id`, `nom`, `description`, `image`, `statut`, `progression`, `date_debut`, `date_fin`, `created_at`) VALUES
(1, 'Construction du Centre Hospitalier Régional', 'Lot 3B – Équipements médicaux et mise aux normes internationales. Ce centre hospitalier de 300 lits desservira plus de 2 millions d\'habitants.', NULL, 'en_cours', 72, '2025-03-15', '2027-03-15', '2026-05-17 11:01:16'),
(2, 'Réhabilitation du Réseau Routier National', 'Phase 2 – Tronçon Nord : 185 km de routes bitumées en chantier reliant les principales villes du nord.', 'projet_1779079358_2c0a012f.jpg', 'termine', 100, '2025-06-01', '2027-06-01', '2026-05-17 11:01:16'),
(3, 'Programme Éducation Numérique 2027', 'Déploiement de 500 salles informatiques dans les établissements publics d\'enseignement secondaire avec connexion internet haut débit.', NULL, 'en_cours', 20, '2027-01-01', '2028-12-31', '2026-05-17 11:01:16'),
(4, 'construction de Sley Multi-services', 'Men yon tèks kout pou nonmen yon moun kòm direktè:\r\n\r\n**📢 Nòt Ofisyèl Nominasyon**\r\n\r\nNou gen plezi anonse nominasyon **[Non moun nan]** kòm **Direktè [non sèvis / depatman / òganizasyon an]**, apati de **[dat]**.\r\n\r\nAk eksperyans li, sans responsablite li ak angajman li, nou kwè li pral pote nouvo dinamis, lidèchip ak rezilta pozitif nan fonksyon sa a.\r\n\r\nNou swete li anpil siksè nan nouvo responsablite sa yo epi nou ankouraje tout ekip la pou kolabore avè l nan reyalizasyon objektif enstitisyon an.\r\n\r\n**Felisitasyon pou nominasyon sa a, epi anpil siksè nan misyon an.**\r\n\r\n**Siyati:**\r\n[Non òganizasyon / responsab]\r\n[Dat]\r\n\r\nSi se pou yon afich oswa rezo sosyal, mwen ka fè yon vèsyon ki pi kout ak plis pwofesyonèl.', 'projet_1779076053_5067c733.png', 'a_venir', 0, '2026-05-20', '2026-07-14', '2026-05-18 03:47:33');

-- --------------------------------------------------------

--
-- Structure de la table `projet_avis`
--

CREATE TABLE `projet_avis` (
  `id` int(11) NOT NULL,
  `projet_id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `avis` text NOT NULL,
  `note` int(11) DEFAULT 5,
  `statut` enum('en_attente','approuve','rejete') DEFAULT 'approuve',
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `projet_avis`
--

INSERT INTO `projet_avis` (`id`, `projet_id`, `nom`, `avis`, `note`, `statut`, `ip_address`, `created_at`) VALUES
(1, 1, 'Jean Dupont', 'Excellent projet, très bien géré par les autorités.', 5, 'approuve', NULL, '2026-05-18 04:53:00'),
(2, 1, 'Marie Koné', 'Bon avancement, les travaux sont visibles.', 4, 'approuve', NULL, '2026-05-18 04:53:00'),
(3, 2, 'Pierre Adovi', 'Projet indispensable pour la région.', 5, 'approuve', NULL, '2026-05-18 04:53:00'),
(4, 2, 'ws', 'k', 2, 'approuve', '::1', '2026-05-18 04:55:14'),
(5, 2, 'stanley', 'gtr', 5, 'approuve', '::1', '2026-05-18 04:55:41'),
(6, 2, 'sw', 'tre', 5, 'approuve', '::1', '2026-05-18 04:56:06'),
(7, 3, 'VFR', 'G GHVH', 5, 'approuve', '::1', '2026-05-19 20:26:38');

-- --------------------------------------------------------

--
-- Structure de la table `projet_photos`
--

CREATE TABLE `projet_photos` (
  `id` int(11) NOT NULL,
  `projet_id` int(11) NOT NULL,
  `photo` varchar(255) NOT NULL,
  `legende` varchar(255) DEFAULT NULL,
  `date_photo` date DEFAULT NULL,
  `ordre` int(11) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `projet_photos`
--

INSERT INTO `projet_photos` (`id`, `projet_id`, `photo`, `legende`, `date_photo`, `ordre`, `created_at`) VALUES
(1, 3, 'galerie_1779081340_b0ce2538.png', 'Programme Éducation Numérique 2027 - Photo 1', NULL, 1, '2026-05-18 05:15:40'),
(2, 3, 'galerie_1779081340_561e114b.jpeg', 'Programme Éducation Numérique 2027 - Photo 2', NULL, 2, '2026-05-18 05:15:40'),
(3, 3, 'galerie_1779081340_7ba15cf0.png', 'Programme Éducation Numérique 2027 - Photo 3', NULL, 3, '2026-05-18 05:15:40'),
(4, 3, 'galerie_1779081340_5a51d227.jpeg', 'Programme Éducation Numérique 2027 - Photo 4', NULL, 4, '2026-05-18 05:15:40'),
(5, 3, 'galerie_1779081340_c0a8c030.png', 'Programme Éducation Numérique 2027 - Photo 5', NULL, 5, '2026-05-18 05:15:40'),
(6, 3, 'galerie_1779081340_c0875b34.jpeg', 'Programme Éducation Numérique 2027 - Photo 6', NULL, 6, '2026-05-18 05:15:40'),
(7, 3, 'galerie_1779081340_ee75d698.png', 'Programme Éducation Numérique 2027 - Photo 7', NULL, 7, '2026-05-18 05:15:40'),
(8, 3, 'galerie_1779081340_e3c040d3.jpeg', 'Programme Éducation Numérique 2027 - Photo 8', NULL, 8, '2026-05-18 05:15:40');

-- --------------------------------------------------------

--
-- Structure de la table `publications`
--

CREATE TABLE `publications` (
  `id` int(11) NOT NULL,
  `titre` varchar(200) NOT NULL,
  `fichier` varchar(255) NOT NULL,
  `type_fichier` varchar(10) DEFAULT NULL,
  `taille` varchar(20) DEFAULT NULL,
  `date_publication` date NOT NULL,
  `categorie` enum('rapport','guide','compte_rendu','autre') DEFAULT 'autre',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `publications`
--

INSERT INTO `publications` (`id`, `titre`, `fichier`, `type_fichier`, `taille`, `date_publication`, `categorie`, `created_at`) VALUES
(1, 'Rapport Financier Trimestriel – Q1 2026', 'rapport_annuel_2025.pdf', 'pdf', '1.2 Mo', '2026-05-10', 'rapport', '2026-05-17 11:01:16'),
(2, 'Guide des Procédures d\'Appels d\'Offres 2026', 'guide_procedures_2026.pdf', 'pdf', '1.2 Mo', '2026-05-05', 'guide', '2026-05-17 11:01:16'),
(3, 'Tableau de Bord des Projets – Avril 2026', 'bilan_financier_q1.pdf', 'pdf', '1.2 Mo', '2026-04-30', 'rapport', '2026-05-17 11:01:16'),
(4, 'Compte-Rendu du Conseil d\'Administration', 'tableau_bord_projets.xlsx', 'xlsx', '1.2 Mo', '2026-04-22', 'compte_rendu', '2026-05-17 11:01:16'),
(5, 'rapport', 'compte_rendu_reunion.docx', 'docx', '1.2 Mo', '2026-05-18', 'guide', '2026-05-18 03:00:16'),
(6, 'sley', 'doc_1779073289_615662b5.docx', 'docx', '8.8 Ko', '2026-05-18', 'compte_rendu', '2026-05-18 03:01:29'),
(7, 'janvier', 'doc_1779074449_13b18729.pdf', 'pdf', '2.8 Mo', '2026-05-18', 'rapport', '2026-05-18 03:20:49'),
(8, 'sky', 'doc_1779074877_cfa22c4c.pdf', 'pdf', '68 Ko', '2026-05-18', 'compte_rendu', '2026-05-18 03:27:57');

-- --------------------------------------------------------

--
-- Structure de la table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `description` text DEFAULT NULL,
  `permissions` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `roles`
--

INSERT INTO `roles` (`id`, `name`, `description`, `permissions`, `created_at`) VALUES
(1, 'super_admin', 'Super Administrateur - Accès total', '{\"all\": true}', '2026-05-17 20:40:50'),
(2, 'directeur', 'Directeur Général - Vision globale', '{\"dashboard\": true, \"actualites\": true, \"projets\": true, \"appels_offres\": true, \"publications\": true, \"rapports\": true, \"messages\": true, \"partenaires\": true, \"users\": false}', '2026-05-17 20:40:50'),
(3, 'gestionnaire_projets', 'Gestionnaire de Projets', '{\"dashboard\": true, \"projets\": true, \"projets_create\": true, \"projets_edit\": true, \"projets_delete\": true}', '2026-05-17 20:40:50'),
(4, 'redacteur', 'Rédacteur d\'Actualités', '{\"dashboard\": true, \"actualites\": true, \"actualites_create\": true, \"actualites_edit\": true, \"actualites_delete\": false}', '2026-05-17 20:40:50'),
(5, 'gestionnaire_ao', 'Gestionnaire Appels d\'Offres', '{\"dashboard\": true, \"appels_offres\": true, \"appels_offres_create\": true, \"appels_offres_edit\": true, \"appels_offres_delete\": true}', '2026-05-17 20:40:50'),
(6, 'gestionnaire_publications', 'Gestionnaire Publications', '{\"dashboard\": true, \"publications\": true, \"publications_create\": true, \"publications_edit\": true, \"publications_delete\": true}', '2026-05-17 20:40:50'),
(7, 'lecteur', 'Consultation seule', '{\"dashboard\": true, \"actualites\": true, \"projets\": true, \"appels_offres\": true, \"publications\": true, \"messages\": true}', '2026-05-17 20:40:50'),
(8, 'admin', 'Administrateur', NULL, '2026-05-18 06:43:20');

-- --------------------------------------------------------

--
-- Structure de la table `role_permissions`
--

CREATE TABLE `role_permissions` (
  `id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `module` varchar(50) NOT NULL,
  `can_view` tinyint(1) DEFAULT 0,
  `can_create` tinyint(1) DEFAULT 0,
  `can_edit` tinyint(1) DEFAULT 0,
  `can_delete` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `role_permissions`
--

INSERT INTO `role_permissions` (`id`, `role_name`, `module`, `can_view`, `can_create`, `can_edit`, `can_delete`) VALUES
(1, 'super_admin', 'logs', 1, 0, 0, 0),
(2, 'super_admin', 'utilisateurs', 1, 1, 1, 1),
(3, 'super_admin', 'actualites', 1, 1, 1, 1),
(4, 'super_admin', 'projets', 1, 1, 1, 1),
(5, 'super_admin', 'appels_offres', 1, 1, 1, 1),
(6, 'super_admin', 'publications', 1, 1, 1, 1),
(7, 'admin', 'logs', 1, 0, 0, 0),
(8, 'admin', 'utilisateurs', 1, 1, 1, 0),
(9, 'admin', 'actualites', 1, 1, 1, 1),
(10, 'admin', 'projets', 1, 1, 1, 1),
(11, 'admin', 'appels_offres', 1, 1, 1, 1),
(12, 'admin', 'publications', 1, 1, 1, 1),
(13, 'directeur', 'logs', 1, 0, 0, 0),
(14, 'directeur', 'actualites', 1, 0, 0, 0),
(15, 'directeur', 'projets', 1, 0, 0, 0),
(16, 'directeur', 'appels_offres', 1, 0, 0, 0),
(17, 'directeur', 'publications', 1, 0, 0, 0),
(18, 'gestionnaire_projets', 'projets', 1, 1, 1, 1),
(19, 'gestionnaire_ao', 'appels_offres', 1, 1, 1, 1),
(20, 'redacteur', 'actualites', 1, 1, 1, 0),
(21, 'lecteur', 'dashboard', 1, 0, 0, 0);

-- --------------------------------------------------------

--
-- Structure de la table `settings`
--

CREATE TABLE `settings` (
  `id` int(11) NOT NULL,
  `cle` varchar(50) NOT NULL,
  `valeur` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `settings`
--

INSERT INTO `settings` (`id`, `cle`, `valeur`) VALUES
(1, 'site_name', 'BMPAD'),
(2, 'site_description', 'Bureau de Management des Projets et Appels d\'Offres'),
(3, 'contact_email', 'contact@bmpad.bj'),
(4, 'contact_phone', '+229 21 00 00 00'),
(5, 'contact_address', 'Avenue de l\'Indépendance, Immeuble Administratif, BP 2045, Cotonou'),
(6, 'director_name', 'Manbo mwen ye'),
(7, 'director_message', 'Nou kenbe sa nan goj'),
(11, 'director_photo', 'photo_1782061423_c492684b.jpg');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `full_name` varchar(100) DEFAULT NULL,
  `role` enum('admin','editor','viewer') DEFAULT 'editor',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_login` timestamp NULL DEFAULT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `active` tinyint(1) DEFAULT 1,
  `created_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `email`, `full_name`, `role`, `created_at`, `last_login`, `avatar`, `active`, `created_by`, `updated_at`) VALUES
(1, 'admin', '$2y$10$DVF7gcwAuk6yVPBG0W0vi.fdmH0pY019/3akFIkDhNIfQZWsmLnsq', 'admin@bmpad.bj', 'Administrateur Principal', '', '2026-05-17 10:09:54', '2026-06-20 20:07:00', NULL, 1, NULL, '2026-06-20 20:07:00');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Index pour la table `actualites`
--
ALTER TABLE `actualites`
  ADD PRIMARY KEY (`id`),
  ADD KEY `auteur_id` (`auteur_id`);

--
-- Index pour la table `appels_offres`
--
ALTER TABLE `appels_offres`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `reference` (`reference`);

--
-- Index pour la table `article_likes`
--
ALTER TABLE `article_likes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_like` (`article_id`,`ip_address`),
  ADD KEY `idx_article_likes` (`article_id`),
  ADD KEY `idx_article_likes_ip` (`ip_address`);

--
-- Index pour la table `equipe`
--
ALTER TABLE `equipe`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `messages_contact`
--
ALTER TABLE `messages_contact`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `partenaires`
--
ALTER TABLE `partenaires`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `projets`
--
ALTER TABLE `projets`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `projet_avis`
--
ALTER TABLE `projet_avis`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projet_id` (`projet_id`);

--
-- Index pour la table `projet_photos`
--
ALTER TABLE `projet_photos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `projet_id` (`projet_id`);

--
-- Index pour la table `publications`
--
ALTER TABLE `publications`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Index pour la table `role_permissions`
--
ALTER TABLE `role_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_role_module` (`role_name`,`module`);

--
-- Index pour la table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `cle` (`cle`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT pour la table `actualites`
--
ALTER TABLE `actualites`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `appels_offres`
--
ALTER TABLE `appels_offres`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT pour la table `article_likes`
--
ALTER TABLE `article_likes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `equipe`
--
ALTER TABLE `equipe`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `messages_contact`
--
ALTER TABLE `messages_contact`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `newsletter_subscribers`
--
ALTER TABLE `newsletter_subscribers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `partenaires`
--
ALTER TABLE `partenaires`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `projets`
--
ALTER TABLE `projets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT pour la table `projet_avis`
--
ALTER TABLE `projet_avis`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT pour la table `projet_photos`
--
ALTER TABLE `projet_photos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `publications`
--
ALTER TABLE `publications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT pour la table `role_permissions`
--
ALTER TABLE `role_permissions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT pour la table `settings`
--
ALTER TABLE `settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `actualites`
--
ALTER TABLE `actualites`
  ADD CONSTRAINT `actualites_ibfk_1` FOREIGN KEY (`auteur_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `article_likes`
--
ALTER TABLE `article_likes`
  ADD CONSTRAINT `article_likes_ibfk_1` FOREIGN KEY (`article_id`) REFERENCES `actualites` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `projet_avis`
--
ALTER TABLE `projet_avis`
  ADD CONSTRAINT `projet_avis_ibfk_1` FOREIGN KEY (`projet_id`) REFERENCES `projets` (`id`) ON DELETE CASCADE;

--
-- Contraintes pour la table `projet_photos`
--
ALTER TABLE `projet_photos`
  ADD CONSTRAINT `projet_photos_ibfk_1` FOREIGN KEY (`projet_id`) REFERENCES `projets` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
