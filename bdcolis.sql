-- phpMyAdmin SQL Dump
-- version 3.4.3.2
-- http://www.phpmyadmin.net
--
-- Client: 127.0.0.1
-- Généré le : Dim 05 Mai 2024 à 17:26
-- Version du serveur: 5.5.15
-- Version de PHP: 5.3.8

SET SQL_MODE="NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;

--
-- Base de données: `bdcolis`
--

-- --------------------------------------------------------

--
-- Structure de la table `colis`
--

CREATE TABLE IF NOT EXISTS `colis` (
  `idColis` int(11) NOT NULL AUTO_INCREMENT,
  `dateColis` datetime NOT NULL,
  `nomDest` varchar(100) NOT NULL,
  `adrDest` varchar(100) NOT NULL,
  `codePostal` int(11) NOT NULL,
  `fragile` char(1) NOT NULL,
  `etat` int(11) NOT NULL DEFAULT '0',
  `cinExp` varchar(8) NOT NULL,
  `idTrans` varchar(5) NOT NULL,
  PRIMARY KEY (`idColis`),
  KEY `cinExp` (`cinExp`),
  KEY `idTrans` (`idTrans`)
) ENGINE=InnoDB  DEFAULT CHARSET=utf8mb4 AUTO_INCREMENT=6 ;

-- --------------------------------------------------------

--
-- Structure de la table `expediteur`
--

CREATE TABLE IF NOT EXISTS `expediteur` (
  `cinExp` varchar(8) NOT NULL,
  `nomExp` varchar(100) NOT NULL,
  `telExp` varchar(8) NOT NULL,
  PRIMARY KEY (`cinExp`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Contenu de la table `expediteur`
--

INSERT INTO `expediteur` (`cinExp`, `nomExp`, `telExp`) VALUES
('01111111', 'omar mejri', '28368232'),
('02222222', 'eya mejri', '24458984');

-- --------------------------------------------------------

--
-- Structure de la table `transporteur`
--

CREATE TABLE IF NOT EXISTS `transporteur` (
  `idTrans` varchar(5) NOT NULL,
  `nomTrans` varchar(100) NOT NULL,
  `telTrans` varchar(8) NOT NULL,
  PRIMARY KEY (`idTrans`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Contenu de la table `transporteur`
--

INSERT INTO `transporteur` (`idTrans`, `nomTrans`, `telTrans`) VALUES
('AE512', 'FastColis', '22333444'),
('B2355', 'RapideLiv', '99111222'),
('BC542', 'Express Service', '55666777');

--
-- Contraintes pour les tables exportées
--

--
-- Contraintes pour la table `colis`
--
ALTER TABLE `colis`
  ADD CONSTRAINT `fk1` FOREIGN KEY (`cinExp`) REFERENCES `expediteur` (`cinExp`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk2` FOREIGN KEY (`idTrans`) REFERENCES `transporteur` (`idTrans`) ON DELETE CASCADE ON UPDATE CASCADE;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
