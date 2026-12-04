-- ============================================================
-- Base de données : bibliotheque (gestion d'une bibliothèque)
-- 5 tables : auteurs, categories, livres, adherents, emprunts
-- Compatible MySQL 8.0 / phpMyAdmin
-- ============================================================

CREATE DATABASE IF NOT EXISTS `bibliotheque`
  DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `bibliotheque`;

SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS `emprunts`;
DROP TABLE IF EXISTS `livres`;
DROP TABLE IF EXISTS `adherents`;
DROP TABLE IF EXISTS `categories`;
DROP TABLE IF EXISTS `auteurs`;
SET FOREIGN_KEY_CHECKS = 1;

-- ------------------------------------------------------------
-- Table `auteurs`
-- ------------------------------------------------------------
CREATE TABLE `auteurs` (
  `id_auteur` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `nationalite` varchar(30) DEFAULT NULL,
  `date_naissance` date DEFAULT NULL,
  PRIMARY KEY (`id_auteur`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Table `categories`
-- ------------------------------------------------------------
CREATE TABLE `categories` (
  `id_categorie` int NOT NULL AUTO_INCREMENT,
  `libelle` varchar(40) NOT NULL,
  PRIMARY KEY (`id_categorie`),
  UNIQUE KEY `libelle` (`libelle`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Table `livres`
-- ------------------------------------------------------------
CREATE TABLE `livres` (
  `id_livre` int NOT NULL AUTO_INCREMENT,
  `isbn` varchar(17) NOT NULL,
  `titre` varchar(100) NOT NULL,
  `annee_publication` smallint DEFAULT NULL,
  `nombre_pages` smallint DEFAULT NULL,
  `nombre_exemplaires` tinyint NOT NULL DEFAULT '1',
  `id_auteur` int NOT NULL,
  `id_categorie` int DEFAULT NULL,
  PRIMARY KEY (`id_livre`),
  UNIQUE KEY `isbn` (`isbn`),
  KEY `id_auteur` (`id_auteur`),
  KEY `id_categorie` (`id_categorie`),
  CONSTRAINT `livres_ibfk_1` FOREIGN KEY (`id_auteur`) REFERENCES `auteurs` (`id_auteur`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `livres_ibfk_2` FOREIGN KEY (`id_categorie`) REFERENCES `categories` (`id_categorie`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_exemplaires` CHECK (`nombre_exemplaires` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Table `adherents`
-- ------------------------------------------------------------
CREATE TABLE `adherents` (
  `id_adherent` int NOT NULL AUTO_INCREMENT,
  `nom` varchar(50) NOT NULL,
  `prenom` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `ville` varchar(50) NOT NULL,
  `date_inscription` date NOT NULL,
  PRIMARY KEY (`id_adherent`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ------------------------------------------------------------
-- Table `emprunts`
-- ------------------------------------------------------------
CREATE TABLE `emprunts` (
  `id_emprunt` int NOT NULL AUTO_INCREMENT,
  `id_livre` int NOT NULL,
  `id_adherent` int NOT NULL,
  `date_emprunt` date NOT NULL,
  `date_retour_prevue` date NOT NULL,
  `date_retour_effective` date DEFAULT NULL,
  PRIMARY KEY (`id_emprunt`),
  KEY `id_livre` (`id_livre`),
  KEY `id_adherent` (`id_adherent`),
  CONSTRAINT `emprunts_ibfk_1` FOREIGN KEY (`id_livre`) REFERENCES `livres` (`id_livre`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `emprunts_ibfk_2` FOREIGN KEY (`id_adherent`) REFERENCES `adherents` (`id_adherent`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `ck_dates_emprunt` CHECK (`date_retour_prevue` >= `date_emprunt`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- ============================================================
-- Données
-- ============================================================

INSERT INTO `auteurs` (`id_auteur`, `nom`, `prenom`, `nationalite`, `date_naissance`) VALUES
(1, 'Hugo', 'Victor', 'française', '1802-02-26'),
(2, 'Camus', 'Albert', 'française', '1913-11-07'),
(3, 'Duras', 'Marguerite', 'française', '1914-04-04'),
(4, 'Verne', 'Jules', 'française', '1828-02-08'),
(5, 'Saint-Exupéry', 'Antoine de', 'française', '1900-06-29'),
(6, 'Zola', 'Émile', 'française', '1840-04-02');

INSERT INTO `categories` (`id_categorie`, `libelle`) VALUES
(1, 'Roman classique'),
(2, 'Roman contemporain'),
(3, 'Aventure'),
(4, 'Jeunesse');

INSERT INTO `livres` (`id_livre`, `isbn`, `titre`, `annee_publication`, `nombre_pages`, `nombre_exemplaires`, `id_auteur`, `id_categorie`) VALUES
(1, '978-2-0000-0001-1', 'Les Misérables', 1862, 1488, 3, 1, 1),
(2, '978-2-0000-0002-8', 'Notre-Dame de Paris', 1831, 640, 2, 1, 1),
(3, '978-2-0000-0003-5', 'L''Étranger', 1942, 186, 4, 2, 2),
(4, '978-2-0000-0004-2', 'La Peste', 1947, 336, 2, 2, 2),
(5, '978-2-0000-0005-9', 'L''Amant', 1984, 142, 2, 3, 2),
(6, '978-2-0000-0006-6', 'Vingt mille lieues sous les mers', 1870, 560, 2, 4, 3),
(7, '978-2-0000-0007-3', 'Le Tour du monde en quatre-vingts jours', 1872, 320, 3, 4, 3),
(8, '978-2-0000-0008-0', 'Le Petit Prince', 1943, 96, 5, 5, 4),
(9, '978-2-0000-0009-7', 'Germinal', 1885, 592, 2, 6, 1),
(10, '978-2-0000-0010-3', 'L''Assommoir', 1877, 544, 1, 6, 1);

INSERT INTO `adherents` (`id_adherent`, `nom`, `prenom`, `email`, `telephone`, `ville`, `date_inscription`) VALUES
(1, 'Lefebvre', 'Camille', 'c.lefebvre@exemple.fr', '0601020304', 'Paris', '2025-09-15'),
(2, 'Moreau', 'Thomas', 't.moreau@exemple.fr', '0611223344', 'Versailles', '2025-10-02'),
(3, 'Girard', 'Inès', 'i.girard@exemple.fr', '0622334455', 'Nanterre', '2026-01-12'),
(4, 'Roux', 'Nathan', 'n.roux@exemple.fr', NULL, 'Saint-Denis', '2026-03-08'),
(5, 'Fontaine', 'Léa', 'l.fontaine@exemple.fr', '0644556677', 'Évry', '2026-05-21'),
(6, 'Perrin', 'Hugo', 'h.perrin@exemple.fr', '0655667788', 'Paris', '2026-09-30');

INSERT INTO `emprunts` (`id_emprunt`, `id_livre`, `id_adherent`, `date_emprunt`, `date_retour_prevue`, `date_retour_effective`) VALUES
(1, 1, 1, '2026-09-01', '2026-09-22', '2026-09-20'),
(2, 3, 2, '2026-09-05', '2026-09-26', '2026-09-30'),
(3, 8, 3, '2026-09-12', '2026-10-03', '2026-10-01'),
(4, 6, 1, '2026-10-05', '2026-10-26', '2026-10-24'),
(5, 4, 4, '2026-10-10', '2026-10-31', '2026-11-08'),
(6, 5, 5, '2026-10-18', '2026-11-08', '2026-11-05'),
(7, 8, 2, '2026-11-02', '2026-11-23', '2026-11-20'),
(8, 9, 3, '2026-11-10', '2026-12-01', NULL),
(9, 3, 6, '2026-11-15', '2026-12-06', NULL),
(10, 7, 1, '2026-11-20', '2026-12-11', NULL),
(11, 10, 5, '2026-11-25', '2026-12-16', NULL),
(12, 2, 4, '2026-11-28', '2026-12-19', NULL);

-- ------------------------------------------------------------
-- Compteurs AUTO_INCREMENT
-- ------------------------------------------------------------
ALTER TABLE `auteurs`    AUTO_INCREMENT = 7;
ALTER TABLE `categories` AUTO_INCREMENT = 5;
ALTER TABLE `livres`     AUTO_INCREMENT = 11;
ALTER TABLE `adherents`  AUTO_INCREMENT = 7;
ALTER TABLE `emprunts`   AUTO_INCREMENT = 13;
