-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Počítač: 127.0.0.1
-- Vytvořeno: Pon 07. pro 2026, 10:04
-- Verze serveru: 10.11.19-MariaDB
-- Verze PHP: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Databáze: `projekt`
--

-- --------------------------------------------------------

--
-- Struktura tabulky `mistnosti`
--

CREATE TABLE `mistnosti` (
  `zkratka_mistnosti` varchar(5) NOT NULL,
  `popis` varchar(30) NOT NULL,
  `kapacita` smallint(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `mistnosti`
--

INSERT INTO `mistnosti` (`zkratka_mistnosti`, `popis`, `kapacita`) VALUES
('A101', 'Učebna A101', 20),
('A102', 'Učebna A102', 20),
('A103', 'Učebna A103', 20);

-- --------------------------------------------------------

--
-- Struktura tabulky `pedagogove`
--

CREATE TABLE `pedagogove` (
  `kod_pedagoga` varchar(20) NOT NULL,
  `jmeno` varchar(30) NOT NULL,
  `prijmeni` varchar(30) NOT NULL,
  `tituly_pred_jmenem` varchar(20) NOT NULL,
  `tituly_za_jmenem` varchar(20) NOT NULL,
  `heslo` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `pedagogove`
--

INSERT INTO `pedagogove` (`kod_pedagoga`, `jmeno`, `prijmeni`, `tituly_pred_jmenem`, `tituly_za_jmenem`, `heslo`) VALUES
('P1', 'Jan', 'Novák', '', '', '$2y$12$Lb9q67lNGFOm2lz8WeJFj.Q2htqG1HAf6a9JbL.efpc7ZWBTvapd.'),
('P2', 'Petr', 'Svoboda', '', '', '$2y$12$Lb9q67lNGFOm2lz8WeJFj.Q2htqG1HAf6a9JbL.efpc7ZWBTvapd.'),
('P3', 'Eva', 'Dvořáková', '', '', '$2y$12$Lb9q67lNGFOm2lz8WeJFj.Q2htqG1HAf6a9JbL.efpc7ZWBTvapd.'),
('P4', 'Martin', 'Černý', '', '', '$2y$12$Lb9q67lNGFOm2lz8WeJFj.Q2htqG1HAf6a9JbL.efpc7ZWBTvapd.'),
('P5', 'Lucie', 'Procházková', '', '', '$2y$12$Lb9q67lNGFOm2lz8WeJFj.Q2htqG1HAf6a9JbL.efpc7ZWBTvapd.');

-- --------------------------------------------------------

--
-- Struktura tabulky `pedagogove_predmety`
--

CREATE TABLE `pedagogove_predmety` (
  `kod_pedagoga` varchar(20) NOT NULL,
  `zkratka_predmetu` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `pedagogove_predmety`
--

INSERT INTO `pedagogove_predmety` (`kod_pedagoga`, `zkratka_predmetu`) VALUES
('P1', 'PROG'),
('P2', 'DB'),
('P3', 'MAT'),
('P4', 'WEB'),
('P5', 'SIT');

-- --------------------------------------------------------

--
-- Struktura tabulky `predmety`
--

CREATE TABLE `predmety` (
  `zkratka_predmetu` varchar(10) NOT NULL,
  `nazev` varchar(50) NOT NULL,
  `pocet_kreditu` smallint(6) NOT NULL,
  `pocet_hodin_prednasek` smallint(6) NOT NULL,
  `pocet_hodin_cviceni` smallint(6) NOT NULL,
  `ukonceni` set('Zp','Zk') NOT NULL DEFAULT 'Zp',
  `anotace` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `predmety`
--

INSERT INTO `predmety` (`zkratka_predmetu`, `nazev`, `pocet_kreditu`, `pocet_hodin_prednasek`, `pocet_hodin_cviceni`, `ukonceni`, `anotace`) VALUES
('DB', 'Databáze', 5, 2, 2, 'Zk', 'Základy předmětu Databáze.'),
('MAT', 'Matematika', 5, 2, 2, 'Zk', 'Základy předmětu Matematika.'),
('PROG', 'Programování', 5, 2, 2, 'Zk', 'Základy předmětu Programování.'),
('SIT', 'Počítačové sítě', 5, 2, 2, 'Zp', 'Základy předmětu Počítačové sítě.'),
('WEB', 'Webové aplikace', 5, 2, 2, 'Zp', 'Základy předmětu Webové aplikace.');

-- --------------------------------------------------------

--
-- Struktura tabulky `studenti`
--

CREATE TABLE `studenti` (
  `kod_studenta` varchar(10) NOT NULL,
  `jmeno` varchar(30) NOT NULL,
  `prijmeni` varchar(30) NOT NULL,
  `heslo` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `studenti`
--

INSERT INTO `studenti` (`kod_studenta`, `jmeno`, `prijmeni`, `heslo`) VALUES
('S1', 'Adam', 'Novotný', '$2y$12$wE2uOGE2Emy8P/s1xiZmXexvOPyaF2vrHsyHugGUY9Krs7rdp958a'),
('S2', 'Tereza', 'Veselá', '$2y$12$wE2uOGE2Emy8P/s1xiZmXexvOPyaF2vrHsyHugGUY9Krs7rdp958a'),
('S3', 'Jakub', 'Kučera', '$2y$12$wE2uOGE2Emy8P/s1xiZmXexvOPyaF2vrHsyHugGUY9Krs7rdp958a'),
('S4', 'Anna', 'Horáková', '$2y$12$wE2uOGE2Emy8P/s1xiZmXexvOPyaF2vrHsyHugGUY9Krs7rdp958a'),
('S5', 'David', 'Němec', '$2y$12$wE2uOGE2Emy8P/s1xiZmXexvOPyaF2vrHsyHugGUY9Krs7rdp958a');

-- --------------------------------------------------------

--
-- Struktura tabulky `studenti_predmety`
--

CREATE TABLE `studenti_predmety` (
  `kod_studenta` varchar(10) NOT NULL,
  `zkratka_predmetu` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `studenti_predmety`
--

INSERT INTO `studenti_predmety` (`kod_studenta`, `zkratka_predmetu`) VALUES
('S1', 'DB'),
('S1', 'MAT'),
('S1', 'PROG'),
('S1', 'SIT'),
('S1', 'WEB'),
('S2', 'DB'),
('S2', 'MAT'),
('S2', 'PROG'),
('S2', 'SIT'),
('S2', 'WEB'),
('S3', 'DB'),
('S3', 'MAT'),
('S3', 'PROG'),
('S3', 'SIT'),
('S3', 'WEB'),
('S4', 'DB'),
('S4', 'MAT'),
('S4', 'PROG'),
('S4', 'SIT'),
('S4', 'WEB'),
('S5', 'DB'),
('S5', 'MAT'),
('S5', 'PROG'),
('S5', 'SIT'),
('S5', 'WEB');

-- --------------------------------------------------------

--
-- Struktura tabulky `vypsane_terminy`
--

CREATE TABLE `vypsane_terminy` (
  `id_terminu` int(11) NOT NULL,
  `zkratka_mistnosti` varchar(5) NOT NULL,
  `kod_pedagoga` varchar(20) NOT NULL,
  `zkratka_predmetu` varchar(10) NOT NULL,
  `datum_cas` datetime NOT NULL,
  `max_pocet_prihlasenych` smallint(6) NOT NULL,
  `poznamka` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `vypsane_terminy`
--

INSERT INTO `vypsane_terminy` (`id_terminu`, `zkratka_mistnosti`, `kod_pedagoga`, `zkratka_predmetu`, `datum_cas`, `max_pocet_prihlasenych`, `poznamka`) VALUES
(9, 'A101', 'P1', 'PROG', '2026-12-15 10:00:00', 1, ''),
(10, 'A101', 'P1', 'PROG', '2026-12-22 10:00:00', 15, ''),
(11, 'A101', 'P2', 'DB', '2026-12-16 10:00:00', 15, ''),
(12, 'A101', 'P2', 'DB', '2026-12-23 10:00:00', 15, ''),
(13, 'A101', 'P3', 'MAT', '2026-12-17 10:00:00', 15, ''),
(14, 'A101', 'P3', 'MAT', '2026-12-24 10:00:00', 15, ''),
(15, 'A101', 'P4', 'WEB', '2026-12-18 10:00:00', 15, ''),
(16, 'A101', 'P4', 'WEB', '2026-12-25 10:00:00', 15, ''),
(17, 'A101', 'P5', 'SIT', '2026-12-19 10:00:00', 15, ''),
(18, 'A101', 'P5', 'SIT', '2026-12-26 10:00:00', 15, '');

-- --------------------------------------------------------

--
-- Struktura tabulky `vysledky`
--

CREATE TABLE `vysledky` (
  `id_vysledku` smallint(6) NOT NULL,
  `popis` varchar(20) NOT NULL,
  `typ` set('Zp','Zk') DEFAULT 'Zp'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `vysledky`
--

INSERT INTO `vysledky` (`id_vysledku`, `popis`, `typ`) VALUES
(1, 'Splněno', 'Zp'),
(2, 'Nesplněno', 'Zp'),
(3, 'Výborně', 'Zk'),
(4, 'Velmi dobře', 'Zk'),
(5, 'Dobře', 'Zk'),
(6, 'Nevyhověl', 'Zk');

-- --------------------------------------------------------

--
-- Struktura tabulky `zapsane_terminy`
--

CREATE TABLE `zapsane_terminy` (
  `id_terminu` int(11) NOT NULL,
  `kod_studenta` varchar(10) NOT NULL,
  `id_vysledku` smallint(6) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3 COLLATE=utf8mb3_czech_ci;

--
-- Vypisuji data pro tabulku `zapsane_terminy`
--

INSERT INTO `zapsane_terminy` (`id_terminu`, `kod_studenta`, `id_vysledku`) VALUES
(9, 'S2', NULL);

--
-- Indexy pro exportované tabulky
--

--
-- Indexy pro tabulku `mistnosti`
--
ALTER TABLE `mistnosti`
  ADD PRIMARY KEY (`zkratka_mistnosti`);

--
-- Indexy pro tabulku `pedagogove`
--
ALTER TABLE `pedagogove`
  ADD PRIMARY KEY (`kod_pedagoga`);

--
-- Indexy pro tabulku `pedagogove_predmety`
--
ALTER TABLE `pedagogove_predmety`
  ADD PRIMARY KEY (`kod_pedagoga`,`zkratka_predmetu`),
  ADD KEY `zkratka_predmetu` (`zkratka_predmetu`);

--
-- Indexy pro tabulku `predmety`
--
ALTER TABLE `predmety`
  ADD PRIMARY KEY (`zkratka_predmetu`);

--
-- Indexy pro tabulku `studenti`
--
ALTER TABLE `studenti`
  ADD PRIMARY KEY (`kod_studenta`);

--
-- Indexy pro tabulku `studenti_predmety`
--
ALTER TABLE `studenti_predmety`
  ADD PRIMARY KEY (`kod_studenta`,`zkratka_predmetu`),
  ADD KEY `zkratka_predmetu` (`zkratka_predmetu`);

--
-- Indexy pro tabulku `vypsane_terminy`
--
ALTER TABLE `vypsane_terminy`
  ADD PRIMARY KEY (`id_terminu`),
  ADD KEY `id_terminu` (`id_terminu`,`zkratka_mistnosti`,`kod_pedagoga`,`zkratka_predmetu`,`datum_cas`,`max_pocet_prihlasenych`,`poznamka`),
  ADD KEY `zkratka_mistnosti` (`zkratka_mistnosti`),
  ADD KEY `zkratka_predmetu` (`zkratka_predmetu`),
  ADD KEY `kod_pedagoga` (`kod_pedagoga`);

--
-- Indexy pro tabulku `vysledky`
--
ALTER TABLE `vysledky`
  ADD PRIMARY KEY (`id_vysledku`);

--
-- Indexy pro tabulku `zapsane_terminy`
--
ALTER TABLE `zapsane_terminy`
  ADD PRIMARY KEY (`id_terminu`,`kod_studenta`),
  ADD KEY `kod_studenta` (`kod_studenta`);

--
-- AUTO_INCREMENT pro tabulky
--

--
-- AUTO_INCREMENT pro tabulku `vypsane_terminy`
--
ALTER TABLE `vypsane_terminy`
  MODIFY `id_terminu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- Omezení pro exportované tabulky
--

--
-- Omezení pro tabulku `pedagogove_predmety`
--
ALTER TABLE `pedagogove_predmety`
  ADD CONSTRAINT `pedagogove_predmety_ibfk_1` FOREIGN KEY (`kod_pedagoga`) REFERENCES `pedagogove` (`kod_pedagoga`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `pedagogove_predmety_ibfk_2` FOREIGN KEY (`zkratka_predmetu`) REFERENCES `predmety` (`zkratka_predmetu`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Omezení pro tabulku `studenti_predmety`
--
ALTER TABLE `studenti_predmety`
  ADD CONSTRAINT `studenti_predmety_ibfk_1` FOREIGN KEY (`zkratka_predmetu`) REFERENCES `predmety` (`zkratka_predmetu`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `studenti_predmety_ibfk_2` FOREIGN KEY (`kod_studenta`) REFERENCES `studenti` (`kod_studenta`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Omezení pro tabulku `vypsane_terminy`
--
ALTER TABLE `vypsane_terminy`
  ADD CONSTRAINT `vypsane_terminy_ibfk_1` FOREIGN KEY (`zkratka_predmetu`) REFERENCES `predmety` (`zkratka_predmetu`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `vypsane_terminy_ibfk_2` FOREIGN KEY (`kod_pedagoga`) REFERENCES `pedagogove` (`kod_pedagoga`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `vypsane_terminy_ibfk_3` FOREIGN KEY (`zkratka_mistnosti`) REFERENCES `mistnosti` (`zkratka_mistnosti`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Omezení pro tabulku `zapsane_terminy`
--
ALTER TABLE `zapsane_terminy`
  ADD CONSTRAINT `zapsane_terminy_ibfk_1` FOREIGN KEY (`kod_studenta`) REFERENCES `studenti` (`kod_studenta`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `zapsane_terminy_ibfk_2` FOREIGN KEY (`id_terminu`) REFERENCES `vypsane_terminy` (`id_terminu`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
