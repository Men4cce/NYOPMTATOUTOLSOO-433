-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Gép: 127.0.0.1
-- Létrehozás ideje: 2025. Sze 22. 05:36
-- Kiszolgáló verziója: 10.4.32-MariaDB
-- PHP verzió: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Adatbázis: `nyomtato`
--

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `eszkozok`
--

CREATE TABLE `eszkozok` (
  `id` int(10) UNSIGNED NOT NULL,
  `vonalkod` varchar(64) NOT NULL,
  `gyariszam` varchar(64) NOT NULL,
  `gep_kod` varchar(64) NOT NULL,
  `nyomtato_tipusa` varchar(128) NOT NULL,
  `toner` varchar(128) NOT NULL,
  `epulet` varchar(36) NOT NULL,
  `leltarkorzet` varchar(36) NOT NULL,
  `ip_cim` varchar(36) NOT NULL,
  `szobaszam` varchar(128) NOT NULL,
  `raktaron` tinyint(4) NOT NULL,
  `toner_ig_rogzites` tinyint(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `eszkozok`
--

INSERT INTO `eszkozok` (`id`, `vonalkod`, `gyariszam`, `gep_kod`, `nyomtato_tipusa`, `toner`, `epulet`, `leltarkorzet`, `ip_cim`, `szobaszam`, `raktaron`, `toner_ig_rogzites`) VALUES
(19, '1234567890128', 'KY-ALPHA12', '', 'Kyocera ECOSYS P2235dn', 'TK-1150', 'A', 'L-10006', '10.10.1.50', '2.114', 1, 0),
(20, '1234567890129', 'RICOH-7788', '', 'Ricoh SP 230DNw', 'SP 230L', 'C', 'L-10007', '10.10.1.51', '0.120', 1, 0),
(21, '1234567890130', 'SAMS-9900', '', 'Samsung ProXpress M4020ND', 'MLT-D203S', 'A', 'L-10008', '10.10.1.52', '1.101', 1, 0),
(22, 'asd', 'asd', 'asd', 'asd', 'asd', 'asd', 'asd', 'asd', 'asd', 1, 0);

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `kiadasok`
--

CREATE TABLE `kiadasok` (
  `id` int(10) UNSIGNED NOT NULL,
  `eszkoz_id` int(10) UNSIGNED NOT NULL,
  `vonalkod` varchar(64) NOT NULL,
  `nyomtato_tipusa` varchar(128) NOT NULL,
  `toner` varchar(128) NOT NULL,
  `atvevo_nev` varchar(128) NOT NULL,
  `kiadas_dt` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `rendelesek`
--

CREATE TABLE `rendelesek` (
  `id` int(10) UNSIGNED NOT NULL,
  `eszkoz_id` int(10) UNSIGNED NOT NULL,
  `vonalkod` varchar(64) NOT NULL,
  `nyomtato_tipusa` varchar(128) NOT NULL,
  `toner` varchar(128) NOT NULL,
  `statusz` enum('Rendelve','Megjött') NOT NULL DEFAULT 'Rendelve',
  `rendeles_dt` datetime NOT NULL DEFAULT current_timestamp(),
  `megerkezes_dt` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `rendelesek`
--

INSERT INTO `rendelesek` (`id`, `eszkoz_id`, `vonalkod`, `nyomtato_tipusa`, `toner`, `statusz`, `rendeles_dt`, `megerkezes_dt`) VALUES
(13, 5, 'L0147817', 'HP LaserJet MFP M426fdw', 'LaserJett 26x', 'Megjött', '2025-09-22 02:51:18', '2025-09-22 02:51:49'),
(14, 5, 'L0147817', 'HP LaserJet MFP M426fdw', 'LaserJett 26x', 'Megjött', '2025-09-22 03:52:34', '2025-09-22 03:52:42'),
(15, 5, 'L0147817', 'HP LaserJet MFP M426fdw', 'LaserJett 26x', 'Megjött', '2025-09-22 03:56:04', '2025-09-22 03:57:17');

-- --------------------------------------------------------

--
-- Tábla szerkezet ehhez a táblához `users`
--

CREATE TABLE `users` (
  `id` int(10) UNSIGNED NOT NULL,
  `username` varchar(64) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','user') NOT NULL DEFAULT 'user',
  `created_at` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- A tábla adatainak kiíratása `users`
--

INSERT INTO `users` (`id`, `username`, `password_hash`, `role`, `created_at`) VALUES
(1, 'donichb', '$2y$10$a/nxdJXg8XxCl4P70y.L8.Ie0rjrmBh2NwdN4F1U/VXOCH4lyzF6C', 'admin', '2025-09-21 22:44:18'),
(2, 'teszt', '$2y$10$7VEWFhe3NNGbPSeXiqSMdu8GtL/D2nu71bfo4zKxQD9yVtgLSTbni', 'user', '2025-09-21 22:58:12'),
(4, 'asd', '$2y$10$4XmrItTrnHp0EUTOaNxbXelM2hg/TiMPWyyZqovwuRsA1ZN762Mim', 'user', '2025-09-22 05:18:21');

--
-- Indexek a kiírt táblákhoz
--

--
-- A tábla indexei `eszkozok`
--
ALTER TABLE `eszkozok`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uniq_vonalkod` (`vonalkod`);

--
-- A tábla indexei `kiadasok`
--
ALTER TABLE `kiadasok`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eszkoz_id` (`eszkoz_id`);

--
-- A tábla indexei `rendelesek`
--
ALTER TABLE `rendelesek`
  ADD PRIMARY KEY (`id`),
  ADD KEY `eszkoz_id` (`eszkoz_id`),
  ADD KEY `statusz` (`statusz`),
  ADD KEY `rendeles_dt` (`rendeles_dt`);

--
-- A tábla indexei `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- A kiírt táblák AUTO_INCREMENT értéke
--

--
-- AUTO_INCREMENT a táblához `eszkozok`
--
ALTER TABLE `eszkozok`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT a táblához `kiadasok`
--
ALTER TABLE `kiadasok`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT a táblához `rendelesek`
--
ALTER TABLE `rendelesek`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT a táblához `users`
--
ALTER TABLE `users`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- Megkötések a kiírt táblákhoz
--

--
-- Megkötések a táblához `kiadasok`
--
ALTER TABLE `kiadasok`
  ADD CONSTRAINT `fk_kiadas_eszkoz` FOREIGN KEY (`eszkoz_id`) REFERENCES `eszkozok` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
