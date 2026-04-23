-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 23, 2026 at 10:36 AM
-- Wersja serwera: 10.4.32-MariaDB
-- Wersja PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `kino`
--

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `film`
--

CREATE TABLE `film` (
  `id_filmu` int(11) NOT NULL,
  `tytul` varchar(30) DEFAULT NULL,
  `gatunek` varchar(20) DEFAULT NULL,
  `czas_trwania` varchar(20) DEFAULT NULL,
  `ograniczenie_wiekowe` varchar(3) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `film`
--

INSERT INTO `film` (`id_filmu`, `tytul`, `gatunek`, `czas_trwania`, `ograniczenie_wiekowe`) VALUES
(1, 'Harry Potter i Kamień Filozofi', 'fantasy', '02:32:00', '+7'),
(2, 'Harry Potter i Komnata Tajemni', 'fantasy', '02:41:00', '+8'),
(3, 'Harry Potter i więzień Azkaban', 'fantasy', '02:21:00', '+9'),
(4, 'Harry Potter i Czara Ognia', 'fantasy', '02:37:00', '+13'),
(5, 'Harry Potter i Zakon Feniksa', 'fantasy', '02:18:00', '+13'),
(6, 'Harry Potter i Książę Półkrwi', 'fantasy', '02:26:00', '+13'),
(7, 'Harry Potter i Insygnia Śmierc', 'fantasy', '02:32:00', '+13'),
(8, 'Harry Potter i Insygnia Śmierc', 'fantasy', '02:10:00', '+13'),
(9, 'Fantastyczne zwierzęta i jak j', 'fantasy', '02:16:00', '+13'),
(10, 'FILM bez tytulu', 'fantasy', '02:00:00', '+3');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `klient`
--

CREATE TABLE `klient` (
  `id_klienta` int(11) NOT NULL,
  `imie` varchar(20) DEFAULT NULL,
  `nazwisko` varchar(30) DEFAULT NULL,
  `email` varchar(40) DEFAULT NULL,
  `telefon` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `klient`
--

INSERT INTO `klient` (`id_klienta`, `imie`, `nazwisko`, `email`, `telefon`) VALUES
(1, 'imie-1', 'nazwisko-1', 'email1.@gmail.com', 123456789),
(2, 'imie-2', 'nazwisko-2', 'email2.@gmail.com', 223456789),
(3, 'imie-3', 'nazwisko-3', 'email3.@gmail.com', 323456789),
(4, 'imie-4', 'nazwisko-4', 'email4.@gmail.com', 423456789),
(5, 'imie-5', 'nazwisko-5', 'email5.@gmail.com', 523456789),
(6, 'imie-6', 'nazwisko-6', 'email6.@gmail.com', 623456789),
(7, 'imie-7', 'nazwisko-7', 'email7.@gmail.com', 723456789),
(8, 'imie-8', 'nazwisko-8', 'email8.@gmail.com', 823456789),
(9, 'imie-9', 'nazwisko-9', 'email9.@gmail.com', 923456789),
(10, 'imie-10', 'nazwisko-10', 'email10.@gmail.com', 1023456789);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `miejsce`
--

CREATE TABLE `miejsce` (
  `id_miejsca` int(11) NOT NULL,
  `id_sali` int(11) DEFAULT NULL,
  `rzad` int(11) DEFAULT NULL,
  `numer_miejsca` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `miejsce`
--

INSERT INTO `miejsce` (`id_miejsca`, `id_sali`, `rzad`, `numer_miejsca`) VALUES
(1, 1, 1, 2),
(2, 2, 2, 15),
(3, 3, 3, 9),
(4, 4, 5, 8),
(5, 5, 1, 6),
(6, 6, 2, 11),
(7, 7, 3, 1),
(8, 8, 4, 7),
(9, 9, 5, 5),
(10, 10, 4, 16);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `rezerwacja`
--

CREATE TABLE `rezerwacja` (
  `id_rezerwacji` int(11) NOT NULL,
  `id_klienta` int(11) DEFAULT NULL,
  `id_seansu` int(11) DEFAULT NULL,
  `ilość_biletów` int(11) DEFAULT NULL,
  `data_rezewacji` date DEFAULT NULL,
  `godzina_rezerwacji` time DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rezerwacja`
--

INSERT INTO `rezerwacja` (`id_rezerwacji`, `id_klienta`, `id_seansu`, `ilość_biletów`, `data_rezewacji`, `godzina_rezerwacji`) VALUES
(1, 10, 1, 33, '2026-05-10', '10:00:00'),
(2, 9, 2, 33, '2026-05-10', '10:00:00'),
(3, 8, 3, 33, '2026-05-10', '10:00:00'),
(4, 7, 4, 33, '2026-05-10', '10:00:00'),
(5, 6, 5, 33, '2026-05-10', '10:00:00'),
(6, 5, 6, 33, '2026-05-10', '10:00:00'),
(7, 4, 7, 33, '2026-05-10', '10:00:00'),
(8, 3, 8, 33, '2026-05-10', '10:00:00'),
(9, 2, 9, 33, '2026-05-10', '10:00:00'),
(10, 1, 10, 33, '2026-05-10', '10:00:00');

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `sala`
--

CREATE TABLE `sala` (
  `id_sali` int(11) NOT NULL,
  `numer_sali` int(11) DEFAULT NULL,
  `liczba_miejsc` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `sala`
--

INSERT INTO `sala` (`id_sali`, `numer_sali`, `liczba_miejsc`) VALUES
(1, 1, 33),
(2, 2, 33),
(3, 3, 33),
(4, 4, 33),
(5, 5, 33),
(6, 6, 33),
(7, 7, 33),
(8, 8, 33),
(9, 9, 33),
(10, 10, 33);

-- --------------------------------------------------------

--
-- Struktura tabeli dla tabeli `seans`
--

CREATE TABLE `seans` (
  `id_seansu` int(11) NOT NULL,
  `id_filmu` int(11) DEFAULT NULL,
  `id_sali` int(11) DEFAULT NULL,
  `data_seansu` date DEFAULT NULL,
  `godzina_seansu` time DEFAULT NULL,
  `cena_biletu` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seans`
--

INSERT INTO `seans` (`id_seansu`, `id_filmu`, `id_sali`, `data_seansu`, `godzina_seansu`, `cena_biletu`) VALUES
(1, 10, 2, '2026-05-13', '18:45:00', 20),
(2, 9, 3, '2026-05-13', '17:30:00', 20),
(3, 8, 4, '2026-05-13', '16:30:00', 20),
(4, 7, 6, '2026-05-13', '15:30:00', 20),
(5, 6, 5, '2026-05-13', '14:30:00', 20),
(6, 5, 7, '2026-05-13', '13:30:00', 20),
(7, 4, 8, '2026-05-13', '12:30:00', 20),
(8, 3, 9, '2026-05-13', '11:30:00', 20),
(9, 2, 1, '2026-05-13', '10:30:00', 20),
(10, 1, 10, '2026-05-13', '20:00:00', 20);

--
-- Indeksy dla zrzutów tabel
--

--
-- Indeksy dla tabeli `film`
--
ALTER TABLE `film`
  ADD PRIMARY KEY (`id_filmu`);

--
-- Indeksy dla tabeli `klient`
--
ALTER TABLE `klient`
  ADD PRIMARY KEY (`id_klienta`);

--
-- Indeksy dla tabeli `miejsce`
--
ALTER TABLE `miejsce`
  ADD PRIMARY KEY (`id_miejsca`),
  ADD KEY `id_sali` (`id_sali`);

--
-- Indeksy dla tabeli `rezerwacja`
--
ALTER TABLE `rezerwacja`
  ADD PRIMARY KEY (`id_rezerwacji`),
  ADD KEY `id_klienta` (`id_klienta`),
  ADD KEY `id_seansu` (`id_seansu`);

--
-- Indeksy dla tabeli `sala`
--
ALTER TABLE `sala`
  ADD PRIMARY KEY (`id_sali`);

--
-- Indeksy dla tabeli `seans`
--
ALTER TABLE `seans`
  ADD PRIMARY KEY (`id_seansu`),
  ADD KEY `id_filmu` (`id_filmu`),
  ADD KEY `id_sali` (`id_sali`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `film`
--
ALTER TABLE `film`
  MODIFY `id_filmu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `klient`
--
ALTER TABLE `klient`
  MODIFY `id_klienta` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `rezerwacja`
--
ALTER TABLE `rezerwacja`
  MODIFY `id_rezerwacji` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `sala`
--
ALTER TABLE `sala`
  MODIFY `id_sali` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `seans`
--
ALTER TABLE `seans`
  MODIFY `id_seansu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `miejsce`
--
ALTER TABLE `miejsce`
  ADD CONSTRAINT `miejsce_ibfk_1` FOREIGN KEY (`id_sali`) REFERENCES `sala` (`id_sali`);

--
-- Constraints for table `rezerwacja`
--
ALTER TABLE `rezerwacja`
  ADD CONSTRAINT `rezerwacja_ibfk_1` FOREIGN KEY (`id_klienta`) REFERENCES `klient` (`id_klienta`),
  ADD CONSTRAINT `rezerwacja_ibfk_2` FOREIGN KEY (`id_seansu`) REFERENCES `seans` (`id_seansu`);

--
-- Constraints for table `seans`
--
ALTER TABLE `seans`
  ADD CONSTRAINT `seans_ibfk_1` FOREIGN KEY (`id_filmu`) REFERENCES `film` (`id_filmu`),
  ADD CONSTRAINT `seans_ibfk_2` FOREIGN KEY (`id_sali`) REFERENCES `sala` (`id_sali`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
