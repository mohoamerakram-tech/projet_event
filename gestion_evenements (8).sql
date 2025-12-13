-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : sam. 13 déc. 2025 à 23:28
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
-- Base de données : `gestion_evenements`
--

-- --------------------------------------------------------

--
-- Structure de la table `categories`
--

CREATE TABLE `categories` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `categories`
--

INSERT INTO `categories` (`id`, `nom`) VALUES
(1, 'Technology'),
(2, 'Student Life'),
(3, 'Competition'),
(4, 'Diversity'),
(5, 'Ceremony'),
(6, 'Engineering'),
(7, 'Workshop'),
(8, 'Seminar'),
(9, 'Industrial'),
(10, 'Music'),
(11, 'Sports'),
(16, 'CCN');

-- --------------------------------------------------------

--
-- Structure de la table `evenements`
--

CREATE TABLE `evenements` (
  `id` int(11) NOT NULL,
  `titre` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `date_event` date NOT NULL,
  `heure` time DEFAULT NULL,
  `category` varchar(255) DEFAULT NULL,
  `lieu` varchar(200) NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `categorie_id` int(11) DEFAULT NULL,
  `nb_max_participants` int(11) DEFAULT NULL,
  `category_id` int(11) DEFAULT NULL,
  `capacite` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `evenements`
--

INSERT INTO `evenements` (`id`, `titre`, `description`, `date_event`, `heure`, `category`, `lieu`, `image`, `categorie_id`, `nb_max_participants`, `category_id`, `capacite`) VALUES
(33, 'Cérémonie de remise des diplomes', 'C\'est l\'aboutissement festif de 5 ans d\'études pour devenir Ingénieur d\'État. Dans une ambiance remplie de fierté et de youyous, les étudiants portent la toge, reçoivent leur diplôme sur scène et célèbrent leur réussite par le traditionnel lancer de chapeaux.', '2025-12-23', '10:00:00', NULL, 'ENSAJ', '1765578032_Capture d\'écran 2025-12-12 231605.png', NULL, NULL, 2, 50),
(34, 'لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة', 'لائحة المترشحين المدعوين لاجتياز المرحلة الثانية\r\nالخاص بمباراة التوظيف في إطار تقني من الدرجة الثالثة\r\nتخصص: Secrétariat de Direction', '2025-12-13', '00:47:00', NULL, 'ENSAJ C 11', '1765578440_Capture d\'écran 2025-12-12 232338.png', NULL, NULL, 4, 20),
(35, 'Announcement: SDIA Master\'s Entrance Exam Convocation (2025-2026)', 'Une bannière officielle annonçant la liste des candidats convoqués pour le concours écrit d\'accès à la première année du Master en Science de Données et Intelligence Artificielle (SDIA). L\'examen est programmé pour le samedi 4 octobre 2025 à 14h00 à l\'ENSA d\'El Jadida.', '2025-12-25', '09:30:00', NULL, 'ENSAJ AMPHI 1', '1765578655_Capture d\'écran 2025-12-12 232839.png', NULL, NULL, 4, 50),
(36, 'Annonce de l\'événement : 6ème Édition du Forum ENSAJ-Entreprises', 'Cette affiche annonce la tenue de la 6ème édition du \"Forum ENSAJ Entreprises\" à l\'École Nationale des Sciences Appliquées d\'El Jadida. L\'événement aura lieu les 11 et 12 novembre 2025 à partir de 09h00. Le thème choisi pour cette édition est \"Ingénierie et Innovation au Service de l\'Entreprise', '2025-12-19', '16:36:00', NULL, 'ENSAJ', '1765578761_Capture d\'écran 2025-12-12 232854.png', NULL, NULL, 2, 50),
(42, '4ème Conférence Régionale de Cybersécurité', 'qds', '2026-01-02', '00:00:00', NULL, 'dqsd', '1765655646_event-ticket-39.jpg', NULL, NULL, 3, 440);

-- --------------------------------------------------------

--
-- Structure de la table `inscriptions`
--

CREATE TABLE `inscriptions` (
  `id` int(11) NOT NULL,
  `evenement_id` int(11) NOT NULL,
  `nom_participant` varchar(150) NOT NULL,
  `email_participant` varchar(150) NOT NULL,
  `date_inscription` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `inscriptions`
--

INSERT INTO `inscriptions` (`id`, `evenement_id`, `nom_participant`, `email_participant`, `date_inscription`) VALUES
(36, 36, 'akram moho amer ', 'akramamer@gmail.com', '2025-12-12 22:51:29'),
(38, 34, 'akram moho amer ', 'akramamer@gmail.com', '2025-12-12 23:45:37'),
(39, 33, 'iness ', 'inessmohoamer1@gmail.com', '2025-12-13 17:03:01'),
(42, 36, 'saif ', 'saif@user.com', '2025-12-13 19:52:32');

-- --------------------------------------------------------

--
-- Structure de la table `login_attempts`
--

CREATE TABLE `login_attempts` (
  `id` int(11) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `email` varchar(255) DEFAULT NULL,
  `attempt_time` datetime NOT NULL,
  `success` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `login_attempts`
--

INSERT INTO `login_attempts` (`id`, `ip_address`, `email`, `attempt_time`, `success`) VALUES
(90, '::1', 'saif@event.com', '2025-12-12 23:11:39', 1),
(91, '::1', 'akramamer@gmail.com', '2025-12-12 23:51:01', 1),
(92, '::1', 'saif@event.com', '2025-12-13 00:01:36', 1),
(93, '::1', 'saif@event.com', '2025-12-13 00:03:42', 1),
(94, '::1', 'saif@event.com', '2025-12-13 00:05:13', 1),
(95, '::1', 'saif@event.com', '2025-12-13 00:08:02', 1),
(96, '::1', 'saif@event.com', '2025-12-13 00:08:52', 1),
(98, '::1', 'saif@event.com', '2025-12-13 00:44:07', 1),
(99, '::1', 'akramamer@gmail.com', '2025-12-13 00:45:29', 1),
(101, '::1', '1akrammohoamer@gmail.com', '2025-12-13 00:52:31', 1),
(104, '::1', '1akrammohoamer@gmail.com', '2025-12-13 00:55:02', 1),
(106, '::1', '1akrammohoamer@gmail.com', '2025-12-13 00:57:16', 1),
(108, '::1', 'inessmohoamer1@gmail.com', '2025-12-13 18:02:37', 1),
(109, '::1', 'saif@event.com', '2025-12-13 18:04:46', 1),
(110, '::1', 'saif@event.com', '2025-12-13 18:51:47', 1),
(111, '::1', 'saif@event.com', '2025-12-13 19:23:01', 1),
(112, '::1', 'saif@user.com', '2025-12-13 20:06:09', 1),
(113, '::1', 'saif@event.com', '2025-12-13 20:37:27', 1),
(114, '::1', 'saif@user.com', '2025-12-13 20:52:24', 1),
(115, '::1', 'saif@event.com', '2025-12-13 20:53:40', 1),
(116, '::1', 'saif@user.com', '2025-12-13 21:07:46', 1),
(118, '::1', 'saif@event.com', '2025-12-13 22:09:53', 1),
(119, '::1', 'saif@user.com', '2025-12-13 22:36:32', 1);

-- --------------------------------------------------------

--
-- Structure de la table `notifications`
--

CREATE TABLE `notifications` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `event_id` int(11) DEFAULT NULL,
  `message` text NOT NULL,
  `type` varchar(50) DEFAULT 'info',
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `notifications`
--

INSERT INTO `notifications` (`id`, `user_id`, `event_id`, `message`, `type`, `is_read`, `created_at`) VALUES
(1, 1, NULL, 'New event added: hey girls. Check it out!', 'info', 0, '2025-12-07 14:54:42'),
(2, 2, NULL, 'New event added: hey girls. Check it out!', 'info', 1, '2025-12-07 14:54:42'),
(3, 3, NULL, 'New event added: hey girls. Check it out!', 'info', 1, '2025-12-07 14:54:42'),
(4, 4, NULL, 'New event added: hey girls. Check it out!', 'info', 1, '2025-12-07 14:54:42'),
(5, 5, NULL, 'New event added: hey girls. Check it out!', 'info', 1, '2025-12-07 14:54:42'),
(6, 6, NULL, 'New event added: hey girls. Check it out!', 'info', 0, '2025-12-07 14:54:42'),
(7, 7, NULL, 'New event added: hey girls. Check it out!', 'info', 0, '2025-12-07 14:54:42'),
(8, 8, NULL, 'New event added: hey girls. Check it out!', 'info', 0, '2025-12-07 14:54:42'),
(9, 9, NULL, 'New event added: hey girls. Check it out!', 'info', 0, '2025-12-07 14:54:42'),
(10, 10, NULL, 'New event added: hey girls. Check it out!', 'info', 0, '2025-12-07 14:54:42'),
(11, 11, NULL, 'New event added: hey girls. Check it out!', 'info', 0, '2025-12-07 14:54:42'),
(12, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 14:56:32'),
(13, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 14:56:50'),
(14, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 15:04:25'),
(15, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 15:07:03'),
(16, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 15:10:18'),
(17, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 15:12:49'),
(18, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 15:13:35'),
(19, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 15:16:18'),
(20, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 15:16:32'),
(21, 1, NULL, 'New event added: adnane. Check it out!', 'info', 0, '2025-12-07 15:25:56'),
(22, 2, NULL, 'New event added: adnane. Check it out!', 'info', 1, '2025-12-07 15:25:56'),
(23, 3, NULL, 'New event added: adnane. Check it out!', 'info', 1, '2025-12-07 15:25:56'),
(24, 4, NULL, 'New event added: adnane. Check it out!', 'info', 1, '2025-12-07 15:25:56'),
(25, 5, NULL, 'New event added: adnane. Check it out!', 'info', 1, '2025-12-07 15:25:56'),
(26, 6, NULL, 'New event added: adnane. Check it out!', 'info', 0, '2025-12-07 15:25:56'),
(27, 7, NULL, 'New event added: adnane. Check it out!', 'info', 0, '2025-12-07 15:25:56'),
(28, 8, NULL, 'New event added: adnane. Check it out!', 'info', 0, '2025-12-07 15:25:56'),
(29, 9, NULL, 'New event added: adnane. Check it out!', 'info', 0, '2025-12-07 15:25:56'),
(30, 10, NULL, 'New event added: adnane. Check it out!', 'info', 0, '2025-12-07 15:25:56'),
(31, 11, NULL, 'New event added: adnane. Check it out!', 'info', 0, '2025-12-07 15:25:56'),
(32, 3, NULL, 'Registration Confirmed: You have successfully registered for adnane.', 'success', 1, '2025-12-07 15:28:12'),
(33, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 15:38:12'),
(34, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 15:40:08'),
(35, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 15:40:22'),
(36, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 15:49:26'),
(37, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 15:54:50'),
(38, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 16:00:02'),
(39, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 16:01:33'),
(40, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 16:03:05'),
(41, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-07 16:03:25'),
(42, 3, NULL, 'Registration Confirmed: You have successfully registered for hey girls.', 'success', 1, '2025-12-07 17:26:22'),
(43, 1, NULL, 'New event added: portal 2. Check it out!', 'info', 0, '2025-12-07 18:10:19'),
(44, 2, NULL, 'New event added: portal 2. Check it out!', 'info', 1, '2025-12-07 18:10:19'),
(45, 3, NULL, 'New event added: portal 2. Check it out!', 'info', 1, '2025-12-07 18:10:19'),
(46, 4, NULL, 'New event added: portal 2. Check it out!', 'info', 1, '2025-12-07 18:10:19'),
(47, 5, NULL, 'New event added: portal 2. Check it out!', 'info', 1, '2025-12-07 18:10:19'),
(48, 6, NULL, 'New event added: portal 2. Check it out!', 'info', 0, '2025-12-07 18:10:19'),
(49, 7, NULL, 'New event added: portal 2. Check it out!', 'info', 0, '2025-12-07 18:10:19'),
(50, 8, NULL, 'New event added: portal 2. Check it out!', 'info', 0, '2025-12-07 18:10:19'),
(51, 9, NULL, 'New event added: portal 2. Check it out!', 'info', 0, '2025-12-07 18:10:19'),
(52, 10, NULL, 'New event added: portal 2. Check it out!', 'info', 0, '2025-12-07 18:10:19'),
(53, 11, NULL, 'New event added: portal 2. Check it out!', 'info', 0, '2025-12-07 18:10:19'),
(54, 1, NULL, 'New event added: stage. Check it out!', 'info', 0, '2025-12-07 18:22:52'),
(55, 2, NULL, 'New event added: stage. Check it out!', 'info', 1, '2025-12-07 18:22:52'),
(56, 3, NULL, 'New event added: stage. Check it out!', 'info', 1, '2025-12-07 18:22:52'),
(57, 4, NULL, 'New event added: stage. Check it out!', 'info', 1, '2025-12-07 18:22:52'),
(58, 5, NULL, 'New event added: stage. Check it out!', 'info', 1, '2025-12-07 18:22:52'),
(59, 6, NULL, 'New event added: stage. Check it out!', 'info', 0, '2025-12-07 18:22:52'),
(60, 7, NULL, 'New event added: stage. Check it out!', 'info', 0, '2025-12-07 18:22:52'),
(61, 8, NULL, 'New event added: stage. Check it out!', 'info', 0, '2025-12-07 18:22:52'),
(62, 9, NULL, 'New event added: stage. Check it out!', 'info', 0, '2025-12-07 18:22:52'),
(63, 10, NULL, 'New event added: stage. Check it out!', 'info', 0, '2025-12-07 18:22:52'),
(64, 11, NULL, 'New event added: stage. Check it out!', 'info', 0, '2025-12-07 18:22:52'),
(65, 1, NULL, 'New event added: elden. Check it out!', 'info', 0, '2025-12-07 18:55:08'),
(66, 2, NULL, 'New event added: elden. Check it out!', 'info', 1, '2025-12-07 18:55:08'),
(67, 3, NULL, 'New event added: elden. Check it out!', 'info', 1, '2025-12-07 18:55:08'),
(68, 4, NULL, 'New event added: elden. Check it out!', 'info', 1, '2025-12-07 18:55:08'),
(69, 5, NULL, 'New event added: elden. Check it out!', 'info', 1, '2025-12-07 18:55:08'),
(70, 6, NULL, 'New event added: elden. Check it out!', 'info', 0, '2025-12-07 18:55:08'),
(71, 7, NULL, 'New event added: elden. Check it out!', 'info', 0, '2025-12-07 18:55:08'),
(72, 8, NULL, 'New event added: elden. Check it out!', 'info', 0, '2025-12-07 18:55:08'),
(73, 9, NULL, 'New event added: elden. Check it out!', 'info', 0, '2025-12-07 18:55:08'),
(74, 10, NULL, 'New event added: elden. Check it out!', 'info', 0, '2025-12-07 18:55:08'),
(75, 11, NULL, 'New event added: elden. Check it out!', 'info', 0, '2025-12-07 18:55:08'),
(76, 3, NULL, 'Registration Confirmed: You have successfully registered for elden.', 'success', 1, '2025-12-07 18:55:51'),
(77, 3, NULL, 'Reminder: elden starts in less than an hour! (19:00)', 'warning', 1, '2025-12-07 18:58:37'),
(78, 3, NULL, 'Reminder: elden starts in less than an hour! (19:00)', 'warning', 1, '2025-12-07 18:58:54'),
(79, 3, NULL, 'Reminder: elden starts in less than an hour! (19:00)', 'warning', 1, '2025-12-07 18:59:08'),
(80, 1, NULL, 'New event added: gagag. Check it out!', 'info', 0, '2025-12-07 19:03:13'),
(81, 2, NULL, 'New event added: gagag. Check it out!', 'info', 1, '2025-12-07 19:03:13'),
(82, 3, NULL, 'New event added: gagag. Check it out!', 'info', 1, '2025-12-07 19:03:13'),
(83, 4, NULL, 'New event added: gagag. Check it out!', 'info', 1, '2025-12-07 19:03:13'),
(84, 5, NULL, 'New event added: gagag. Check it out!', 'info', 1, '2025-12-07 19:03:13'),
(85, 6, NULL, 'New event added: gagag. Check it out!', 'info', 0, '2025-12-07 19:03:13'),
(86, 7, NULL, 'New event added: gagag. Check it out!', 'info', 0, '2025-12-07 19:03:13'),
(87, 8, NULL, 'New event added: gagag. Check it out!', 'info', 0, '2025-12-07 19:03:13'),
(88, 9, NULL, 'New event added: gagag. Check it out!', 'info', 0, '2025-12-07 19:03:13'),
(89, 10, NULL, 'New event added: gagag. Check it out!', 'info', 0, '2025-12-07 19:03:13'),
(90, 11, NULL, 'New event added: gagag. Check it out!', 'info', 0, '2025-12-07 19:03:13'),
(91, 3, NULL, 'Registration Confirmed: You have successfully registered for gagag.', 'success', 1, '2025-12-07 19:03:40'),
(92, 3, NULL, 'Reminder: gagag starts in less than an hour! (19:06)', 'reminder', 1, '2025-12-07 19:03:40'),
(93, 1, NULL, 'New event added: lol. Check it out!', 'info', 0, '2025-12-07 19:27:30'),
(94, 2, NULL, 'New event added: lol. Check it out!', 'info', 1, '2025-12-07 19:27:30'),
(95, 3, NULL, 'New event added: lol. Check it out!', 'info', 1, '2025-12-07 19:27:30'),
(96, 4, NULL, 'New event added: lol. Check it out!', 'info', 1, '2025-12-07 19:27:30'),
(97, 5, NULL, 'New event added: lol. Check it out!', 'info', 1, '2025-12-07 19:27:30'),
(98, 6, NULL, 'New event added: lol. Check it out!', 'info', 0, '2025-12-07 19:27:30'),
(99, 7, NULL, 'New event added: lol. Check it out!', 'info', 0, '2025-12-07 19:27:30'),
(100, 8, NULL, 'New event added: lol. Check it out!', 'info', 0, '2025-12-07 19:27:30'),
(101, 9, NULL, 'New event added: lol. Check it out!', 'info', 0, '2025-12-07 19:27:30'),
(102, 10, NULL, 'New event added: lol. Check it out!', 'info', 0, '2025-12-07 19:27:30'),
(103, 11, NULL, 'New event added: lol. Check it out!', 'info', 0, '2025-12-07 19:27:30'),
(104, 3, NULL, 'Event Update: gagag details have been changed.', 'warning', 1, '2025-12-07 19:53:21'),
(105, 3, NULL, 'Event Update: elden details have been changed.', 'warning', 1, '2025-12-07 19:53:26'),
(106, 5, NULL, 'Event Update: ENSA INSCRIPTION details have been changed.', 'warning', 1, '2025-12-07 20:11:34'),
(107, 8, NULL, 'Event Update: ENSA INSCRIPTION details have been changed.', 'warning', 0, '2025-12-07 20:11:34'),
(108, 1, NULL, 'Test Notification at 20:28:53', 'info', 0, '2025-12-07 20:28:53'),
(109, 2, NULL, 'Test Notification at 20:28:53', 'info', 1, '2025-12-07 20:28:53'),
(110, 1, NULL, 'Test Notification 20:35:58', 'info', 0, '2025-12-07 20:35:58'),
(111, 2, NULL, 'Test Notification 20:35:58', 'info', 1, '2025-12-07 20:35:58'),
(112, 1, NULL, 'Test Notification 20:40:40', 'info', 0, '2025-12-07 20:40:40'),
(113, 2, NULL, 'Test Notification 20:40:40', 'info', 1, '2025-12-07 20:40:40'),
(114, 1, NULL, 'Event Cancelled: hhhhh has been deleted by an admin.', 'danger', 0, '2025-12-07 20:45:46'),
(115, 2, NULL, 'Event Cancelled: hhhhh has been deleted by an admin.', 'danger', 1, '2025-12-07 20:45:46'),
(116, 3, NULL, 'Event Cancelled: hhhhh has been cancelled.', 'danger', 1, '2025-12-07 20:45:46'),
(117, 3, NULL, 'Registration Confirmed: You have successfully registered for lol.', 'success', 1, '2025-12-07 20:52:54'),
(118, 3, NULL, 'Registration Confirmed: You have successfully registered for ENSA INSCRIPTION.', 'success', 1, '2025-12-07 21:29:51'),
(119, 3, NULL, 'Registration Confirmed: You have successfully registered for RAMADON TOURNOIS.', 'success', 1, '2025-12-09 20:24:35'),
(120, 2, NULL, 'Registration Confirmed: You have successfully registered for stage.', 'success', 1, '2025-12-09 20:51:53'),
(121, 3, NULL, 'Registration Confirmed: You have successfully registered for stage.', 'success', 1, '2025-12-09 21:09:01'),
(122, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-10 16:51:35'),
(123, 1, NULL, 'Registration Cancelled: User saif  cancelled a registration.', 'warning', 0, '2025-12-10 16:51:35'),
(124, 2, NULL, 'Registration Cancelled: User saif  cancelled a registration.', 'warning', 1, '2025-12-10 16:51:35'),
(127, 4, NULL, 'Profile Updated: Your personal information has been successfully updated.', 'success', 1, '2025-12-10 17:44:06'),
(128, 2, NULL, 'Profile Updated: Your personal information has been successfully updated.', 'success', 1, '2025-12-10 17:44:52'),
(129, 2, NULL, 'Profile Updated: Your personal information has been successfully updated.', 'success', 1, '2025-12-10 17:45:01'),
(130, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-10 18:58:52'),
(131, 1, NULL, 'Registration Cancelled: User saif  cancelled a registration.', 'warning', 0, '2025-12-10 18:58:52'),
(132, 2, NULL, 'Registration Cancelled: User saif  cancelled a registration.', 'warning', 1, '2025-12-10 18:58:52'),
(133, 3, NULL, 'Registration Confirmed: You have successfully registered for adnane.', 'success', 1, '2025-12-10 18:59:24'),
(134, 5, NULL, 'Registration Confirmed: You have successfully registered for stage.', 'success', 1, '2025-12-10 20:05:05'),
(135, 5, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-10 20:11:17'),
(136, 1, NULL, 'Registration Cancelled: User akram  cancelled a registration.', 'warning', 0, '2025-12-10 20:11:17'),
(137, 2, NULL, 'Registration Cancelled: User akram  cancelled a registration.', 'warning', 1, '2025-12-10 20:11:17'),
(138, 1, NULL, 'Event Cancelled: lol has been deleted by an admin.', 'danger', 0, '2025-12-12 23:11:54'),
(139, 2, NULL, 'Event Cancelled: lol has been deleted by an admin.', 'danger', 1, '2025-12-12 23:11:54'),
(140, 3, NULL, 'Event Cancelled: lol has been cancelled.', 'danger', 1, '2025-12-12 23:11:54'),
(141, 1, NULL, 'Event Cancelled: gagag has been deleted by an admin.', 'danger', 0, '2025-12-12 23:11:58'),
(142, 2, NULL, 'Event Cancelled: gagag has been deleted by an admin.', 'danger', 1, '2025-12-12 23:11:58'),
(143, 3, NULL, 'Event Cancelled: gagag has been cancelled.', 'danger', 1, '2025-12-12 23:11:58'),
(144, 1, NULL, 'Event Cancelled: elden has been deleted by an admin.', 'danger', 0, '2025-12-12 23:12:02'),
(145, 2, NULL, 'Event Cancelled: elden has been deleted by an admin.', 'danger', 1, '2025-12-12 23:12:02'),
(146, 3, NULL, 'Event Cancelled: elden has been cancelled.', 'danger', 1, '2025-12-12 23:12:02'),
(147, 1, NULL, 'Event Cancelled: stage has been deleted by an admin.', 'danger', 0, '2025-12-12 23:12:06'),
(148, 2, NULL, 'Event Cancelled: stage has been deleted by an admin.', 'danger', 1, '2025-12-12 23:12:06'),
(149, 2, NULL, 'Event Cancelled: stage has been cancelled.', 'danger', 1, '2025-12-12 23:12:06'),
(150, 5, NULL, 'Event Cancelled: stage has been cancelled.', 'danger', 0, '2025-12-12 23:12:06'),
(151, 3, NULL, 'Event Cancelled: stage has been cancelled.', 'danger', 1, '2025-12-12 23:12:06'),
(152, 1, NULL, 'Event Cancelled: portal 2 has been deleted by an admin.', 'danger', 0, '2025-12-12 23:12:09'),
(153, 2, NULL, 'Event Cancelled: portal 2 has been deleted by an admin.', 'danger', 1, '2025-12-12 23:12:09'),
(154, 1, NULL, 'Event Cancelled: adnane has been deleted by an admin.', 'danger', 0, '2025-12-12 23:12:12'),
(155, 2, NULL, 'Event Cancelled: adnane has been deleted by an admin.', 'danger', 1, '2025-12-12 23:12:12'),
(156, 3, NULL, 'Event Cancelled: adnane has been cancelled.', 'danger', 1, '2025-12-12 23:12:12'),
(157, 1, NULL, 'Event Cancelled: hey girls has been deleted by an admin.', 'danger', 0, '2025-12-12 23:12:15'),
(158, 2, NULL, 'Event Cancelled: hey girls has been deleted by an admin.', 'danger', 1, '2025-12-12 23:12:15'),
(159, 3, NULL, 'Event Cancelled: hey girls has been cancelled.', 'danger', 1, '2025-12-12 23:12:15'),
(160, 1, NULL, 'Event Cancelled: RAMADON TOURNOIS has been deleted by an admin.', 'danger', 0, '2025-12-12 23:12:18'),
(161, 2, NULL, 'Event Cancelled: RAMADON TOURNOIS has been deleted by an admin.', 'danger', 1, '2025-12-12 23:12:18'),
(162, 1, NULL, 'Event Cancelled: ENSA INSCRIPTION has been deleted by an admin.', 'danger', 0, '2025-12-12 23:12:21'),
(163, 2, NULL, 'Event Cancelled: ENSA INSCRIPTION has been deleted by an admin.', 'danger', 1, '2025-12-12 23:12:21'),
(164, 8, NULL, 'Event Cancelled: ENSA INSCRIPTION has been cancelled.', 'danger', 0, '2025-12-12 23:12:21'),
(165, 1, NULL, 'New Event Created: Cérémonie de remise des diplomes has been added.', 'success', 0, '2025-12-12 23:20:32'),
(166, 2, NULL, 'New Event Created: Cérémonie de remise des diplomes has been added.', 'success', 1, '2025-12-12 23:20:32'),
(167, 1, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(168, 2, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 1, '2025-12-12 23:20:32'),
(169, 3, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 1, '2025-12-12 23:20:32'),
(170, 4, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(171, 5, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(172, 6, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(173, 7, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(174, 8, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(175, 9, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(176, 10, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(177, 11, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(178, 12, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(179, 14, NULL, 'New event added: Cérémonie de remise des diplomes. Check it out!', 'info', 0, '2025-12-12 23:20:32'),
(180, 1, NULL, 'New Event Created: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة has been added.', 'success', 0, '2025-12-12 23:27:20'),
(181, 2, NULL, 'New Event Created: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة has been added.', 'success', 1, '2025-12-12 23:27:20'),
(182, 1, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(183, 2, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 1, '2025-12-12 23:27:20'),
(184, 3, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 1, '2025-12-12 23:27:20'),
(185, 4, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(186, 5, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(187, 6, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(188, 7, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(189, 8, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(190, 9, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(191, 10, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(192, 11, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(193, 12, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(194, 14, NULL, 'New event added: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة. Check it out!', 'info', 0, '2025-12-12 23:27:20'),
(195, 1, NULL, 'New Event Created: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026) has been added.', 'success', 0, '2025-12-12 23:30:55'),
(196, 2, NULL, 'New Event Created: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026) has been added.', 'success', 1, '2025-12-12 23:30:55'),
(197, 1, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(198, 2, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 1, '2025-12-12 23:30:55'),
(199, 3, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 1, '2025-12-12 23:30:55'),
(200, 4, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(201, 5, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(202, 6, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(203, 7, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(204, 8, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(205, 9, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(206, 10, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(207, 11, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(208, 12, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(209, 14, NULL, 'New event added: Announcement: SDIA Master&amp;#039;s Entrance Exam Convocation (2025-2026). Check it out!', 'info', 0, '2025-12-12 23:30:55'),
(210, 1, NULL, 'New Event Created: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises has been added.', 'success', 0, '2025-12-12 23:32:41'),
(211, 2, NULL, 'New Event Created: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises has been added.', 'success', 1, '2025-12-12 23:32:41'),
(212, 1, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(213, 2, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 1, '2025-12-12 23:32:41'),
(214, 3, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 1, '2025-12-12 23:32:41'),
(215, 4, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(216, 5, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(217, 6, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(218, 7, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(219, 8, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(220, 9, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(221, 10, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(222, 11, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(223, 12, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(224, 14, NULL, 'New event added: Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises. Check it out!', 'info', 0, '2025-12-12 23:32:41'),
(225, 1, NULL, 'New Event Created: Champions d&amp;#039;ensaj has been added.', 'success', 0, '2025-12-12 23:37:02'),
(226, 2, NULL, 'New Event Created: Champions d&amp;#039;ensaj has been added.', 'success', 1, '2025-12-12 23:37:02'),
(227, 1, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(228, 2, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 1, '2025-12-12 23:37:02'),
(229, 3, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 1, '2025-12-12 23:37:02'),
(230, 4, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(231, 5, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(232, 6, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(233, 7, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(234, 8, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(235, 9, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(236, 10, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(237, 11, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(238, 12, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(239, 14, NULL, 'New event added: Champions d&amp;#039;ensaj. Check it out!', 'info', 0, '2025-12-12 23:37:02'),
(240, 15, 36, 'Registration Confirmed: You have successfully registered for Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises.', 'success', 1, '2025-12-12 23:51:29'),
(241, 15, NULL, 'Registration Confirmed: You have successfully registered for Champions d&amp;#039;ensaj.', 'success', 1, '2025-12-12 23:52:22'),
(242, 15, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-12 23:52:29'),
(243, 1, NULL, 'Registration Cancelled: User akram moho amer  cancelled a registration.', 'warning', 0, '2025-12-12 23:52:29'),
(244, 2, NULL, 'Registration Cancelled: User akram moho amer  cancelled a registration.', 'warning', 1, '2025-12-12 23:52:29'),
(245, 1, NULL, 'New Event Created: 4ème Conférence Régionale de Cybersécurité has been added.', 'success', 0, '2025-12-13 00:02:47'),
(246, 2, NULL, 'New Event Created: 4ème Conférence Régionale de Cybersécurité has been added.', 'success', 1, '2025-12-13 00:02:47'),
(247, 1, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(248, 2, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:02:47'),
(249, 3, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:02:47'),
(250, 4, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(251, 5, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(252, 6, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(253, 7, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(254, 8, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(255, 9, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(256, 10, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(257, 11, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(258, 12, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(259, 14, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:02:47'),
(260, 15, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:02:47'),
(261, 1, NULL, 'Event Cancelled: 4ème Conférence Régionale de Cybersécurité has been deleted by an admin.', 'danger', 0, '2025-12-13 00:03:12'),
(262, 2, NULL, 'Event Cancelled: 4ème Conférence Régionale de Cybersécurité has been deleted by an admin.', 'danger', 1, '2025-12-13 00:03:12'),
(263, 1, NULL, 'New Event Created: 4ème Conférence Régionale de Cybersécurité has been added.', 'success', 0, '2025-12-13 00:06:13'),
(264, 2, NULL, 'New Event Created: 4ème Conférence Régionale de Cybersécurité has been added.', 'success', 1, '2025-12-13 00:06:13'),
(265, 1, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(266, 2, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:06:13'),
(267, 3, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:06:13'),
(268, 4, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(269, 5, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(270, 6, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(271, 7, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(272, 8, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(273, 9, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(274, 10, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(275, 11, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(276, 12, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(277, 14, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:06:13'),
(278, 15, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:06:13'),
(279, 1, NULL, 'Event Cancelled: 4ème Conférence Régionale de Cybersécurité has been deleted by an admin.', 'danger', 0, '2025-12-13 00:08:10'),
(280, 2, NULL, 'Event Cancelled: 4ème Conférence Régionale de Cybersécurité has been deleted by an admin.', 'danger', 1, '2025-12-13 00:08:10'),
(281, 1, NULL, 'New Event Created: 4ème Conférence Régionale de Cybersécurité has been added.', 'success', 0, '2025-12-13 00:09:50'),
(282, 2, NULL, 'New Event Created: 4ème Conférence Régionale de Cybersécurité has been added.', 'success', 1, '2025-12-13 00:09:50'),
(283, 1, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(284, 2, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:09:50'),
(285, 3, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:09:50'),
(286, 4, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(287, 5, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(288, 6, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(289, 7, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(290, 8, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(291, 9, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(292, 10, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(293, 11, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(294, 12, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(295, 14, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 00:09:50'),
(296, 15, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 00:09:50'),
(297, 15, 34, 'Registration Confirmed: You have successfully registered for لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة.', 'success', 1, '2025-12-13 00:45:37'),
(298, 15, 34, 'Reminder: لائحة المترشحين المدعوين لاجتياز المرحلة الثانية من مباراة التوظيف في إطار تقني من الدرجة starts in less than an hour! (00:47)', 'reminder', 1, '2025-12-13 00:45:37'),
(299, 16, 33, 'Registration Confirmed: You have successfully registered for Cérémonie de remise des diplomes.', 'success', 1, '2025-12-13 18:03:02'),
(300, 1, NULL, 'New Event Created: qddqs has been added.', 'success', 0, '2025-12-13 19:32:08'),
(301, 2, NULL, 'New Event Created: qddqs has been added.', 'success', 1, '2025-12-13 19:32:08'),
(302, 1, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:08'),
(303, 2, NULL, 'New event added: qddqs. Check it out!', 'info', 1, '2025-12-13 19:32:08'),
(304, 3, NULL, 'New event added: qddqs. Check it out!', 'info', 1, '2025-12-13 19:32:08'),
(305, 4, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:08'),
(306, 5, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(307, 6, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(308, 7, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(309, 8, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(310, 9, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(311, 10, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(312, 11, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(313, 12, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(314, 14, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(315, 15, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(316, 16, NULL, 'New event added: qddqs. Check it out!', 'info', 0, '2025-12-13 19:32:09'),
(317, 1, NULL, 'Event Cancelled: qddqs has been deleted by an admin.', 'danger', 0, '2025-12-13 19:32:14'),
(318, 2, NULL, 'Event Cancelled: qddqs has been deleted by an admin.', 'danger', 1, '2025-12-13 19:32:14'),
(319, 1, NULL, 'Event Cancelled: 4ème Conférence Régionale de Cybersécurité has been deleted by an admin.', 'danger', 0, '2025-12-13 20:00:27'),
(320, 2, NULL, 'Event Cancelled: 4ème Conférence Régionale de Cybersécurité has been deleted by an admin.', 'danger', 1, '2025-12-13 20:00:27'),
(321, 3, 36, 'Registration Confirmed: You have successfully registered for Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises.', 'success', 1, '2025-12-13 20:06:17'),
(322, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-13 20:06:23'),
(323, 1, NULL, 'Registration Cancelled: User saif  cancelled a registration.', 'warning', 0, '2025-12-13 20:06:23'),
(324, 2, NULL, 'Registration Cancelled: User saif  cancelled a registration.', 'warning', 1, '2025-12-13 20:06:23'),
(325, 3, 36, 'Registration Confirmed: You have successfully registered for Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises.', 'success', 1, '2025-12-13 20:28:34'),
(326, 3, NULL, 'Registration Cancelled: You have cancelled your registration.', 'info', 1, '2025-12-13 20:35:25'),
(327, 1, NULL, 'Registration Cancelled: User saif  cancelled a registration.', 'warning', 0, '2025-12-13 20:35:25'),
(328, 2, NULL, 'Registration Cancelled: User saif  cancelled a registration.', 'warning', 1, '2025-12-13 20:35:25'),
(329, 1, NULL, 'Event Cancelled: Champions d&amp;#039;ensaj has been deleted by an admin.', 'danger', 0, '2025-12-13 20:50:27'),
(330, 2, NULL, 'Event Cancelled: Champions d&amp;#039;ensaj has been deleted by an admin.', 'danger', 1, '2025-12-13 20:50:27'),
(331, 3, 36, 'Registration Confirmed: You have successfully registered for Annonce de l&amp;#039;événement : 6ème Édition du Forum ENSAJ-Entreprises.', 'success', 1, '2025-12-13 20:52:32'),
(332, 1, NULL, 'New Event Created: 4ème Conférence Régionale de Cybersécurité has been added.', 'success', 0, '2025-12-13 20:54:06'),
(333, 2, NULL, 'New Event Created: 4ème Conférence Régionale de Cybersécurité has been added.', 'success', 1, '2025-12-13 20:54:06'),
(334, 1, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(335, 2, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 20:54:06'),
(336, 3, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 1, '2025-12-13 20:54:06'),
(337, 4, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(338, 5, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(339, 6, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(340, 7, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(341, 8, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(342, 9, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(343, 10, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(344, 11, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(345, 12, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(346, 14, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(347, 15, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06'),
(348, 16, NULL, 'New event added: 4ème Conférence Régionale de Cybersécurité. Check it out!', 'info', 0, '2025-12-13 20:54:06');

-- --------------------------------------------------------

--
-- Structure de la table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` int(11) NOT NULL,
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `password_resets`
--

INSERT INTO `password_resets` (`id`, `email`, `token`, `expires_at`, `created_at`) VALUES
(6, 'saifmedb@gmail.com', '1a2b39e7d35a15fbaa227b7857d032b0970fe9b018146ccb6d3e8f87aa29ef68', '2025-12-06 21:56:58', '2025-12-06 20:26:58'),
(7, 'saifmedb753@gmail.com', 'ccb62e2e7bedc1f5e0f3097a651d0f421f1dc4cc3101f5092884c3b4483ea55c', '2025-12-09 21:05:29', '2025-12-09 19:35:29'),
(8, 'azzehiziyounes@gmail.com', '28da0526fe95318f3412f579e8fe39a160cda333ad29dae189d536b9ff025065', '2025-12-09 21:07:31', '2025-12-09 19:37:31');

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `mot_de_passe` varchar(255) NOT NULL,
  `role` enum('admin','user') DEFAULT 'user',
  `date_creation` timestamp NOT NULL DEFAULT current_timestamp(),
  `avatar` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `nom`, `email`, `mot_de_passe`, `role`, `date_creation`, `avatar`) VALUES
(1, 'Administrateur', 'admin@event.com', '$2y$10$6YV7oIuVsQtPBDEQhRlCeOQ/OyW3CYwi2Eaxm5eU/6xbXh932aZzC', 'admin', '2025-11-21 18:03:49', NULL),
(2, 'Administrateur', 'saif@event.com', '$2y$12$rn9kI58ox5qhc9oQifxar.1ugdjVHH3OrtLKOcTGAEld.obb6gn.K', 'admin', '2025-11-21 21:11:56', NULL),
(3, 'saif', 'saif@user.com', '$2y$12$1Y1aDtjBNF86IwoPXAI4a.cvMtB8BiS8WvzUP/NU4mNbly4GovMpO', 'user', '2025-11-25 19:35:14', NULL),
(4, 'abdo', 'abdo@gmail.com', '$2y$12$zcRJoGS9T/62iIS8oT1kJutFvgC1UMxVz3vCd419Cvb45kWZI6Hxi', 'user', '2025-12-04 09:00:03', NULL),
(5, 'akram', 'akram@gmail.com', '$2y$12$h05AI9nZKylgdO03PW54MOWH5n6j7njuO8skQR89f66aZlJ/qU2Um', 'user', '2025-12-06 08:50:28', 'uploads/avatars/ce892adbf39d779fb296d1db0cfdab51.jpg'),
(6, 'adnane', 'adnane@ucd', '$2y$12$0QSX.e2M1BBOnMUICgy5FuRUJx46o5QtSQF5.uPM9MUClB7Z1EFnW', 'user', '2025-12-06 09:02:05', 'uploads/avatars/c6a03c750a2039c7cde2374110af25b8.jpg'),
(7, 'moulay', 'moulay@ucd', '$2y$12$zp1uegpa1FlJW7YP.joy.uR9U/Rf5/THXWrB3wOkA6NMYxcd0BOVe', 'user', '2025-12-06 09:24:18', 'uploads/avatars/dfbc38627c2bebe214f18ee6d1fdbd11.jpg'),
(8, 'nizar', 'nizar@gmail.com', '$2y$12$we2eCfQhwWJZXa8A66d32eCwmNZf.MFe1fwJ8.LF/n7eLBjifsTWm', 'user', '2025-12-06 17:42:15', 'uploads/avatars/45803a9b47006c04e1d375c3c70dfe07.jpg'),
(9, 'saif hh', 'saifmedb@gmail.com', '$2y$12$Rvr8.PB1KoLOci6A2H5zcuOyUNidxar/MWWGzh/XlSlCBN.L3mXcC', 'user', '2025-12-06 18:49:21', 'uploads/avatars/1411f521b6e7b761d75c24cece5923bc.jpg'),
(10, 'saif hh', 'saifmedb753@gmail.com', '$2y$12$QL9KG1qRSQoTA/4U39pkIul9w5PPBWoqpji7XxYvt6VFgUsR5vaJS', 'user', '2025-12-06 19:01:16', NULL),
(11, 'akramm', '1akrammohoamer@gmail.com', '$2y$12$K4RXza2AZLNQI36Lwu7P3eHcSQW4HKiX5HqGp6hXwfYBBITIHXvlG', 'user', '2025-12-06 20:28:32', 'uploads/avatars/34b5f30bd23855392565dc1966613a73.png'),
(12, 'TestUser', 'test_cap_1765133282@example.com', '$2y$10$9qRNQrg3x201wwYDsDrVkeuADa59P2zf0KDVQCw9XKC7h9vAlzWkG', 'user', '2025-12-07 18:48:02', NULL),
(14, 'azzehizi', 'azzehiziyounes@gmail.com', '$2y$12$7lKuKb1QtPVkWJJ0YG3rheGwOrcYFDZmnzWvbRDQJjv/7JxOr2IZm', 'user', '2025-12-09 19:37:17', NULL),
(15, 'akram moho amer', 'akramamer@gmail.com', '$2y$12$Yk50pZEuuC6csC2/pBYyGewepWcTWwlC.gkEu5AGVamNuvgmKlX.6', 'user', '2025-12-12 22:50:37', 'uploads/avatars/43641ea8965b7defb361b027ecebbadc.jpg'),
(16, 'iness', 'inessmohoamer1@gmail.com', '$2y$12$smIuSo3N4oI8taFEwJhVxOA9F4mYTcBZrskf9TWknILLF9KptA/ra', 'user', '2025-12-13 17:02:12', 'uploads/avatars/7f33e623faa1cbfcd94c5db566f76874.jpg');

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `categories`
--
ALTER TABLE `categories`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `evenements`
--
ALTER TABLE `evenements`
  ADD PRIMARY KEY (`id`),
  ADD KEY `categorie_id` (`categorie_id`);

--
-- Index pour la table `inscriptions`
--
ALTER TABLE `inscriptions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `evenement_id` (`evenement_id`);

--
-- Index pour la table `login_attempts`
--
ALTER TABLE `login_attempts`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_ip_time` (`ip_address`,`attempt_time`),
  ADD KEY `idx_email_time` (`email`,`attempt_time`);

--
-- Index pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `event_id` (`event_id`);

--
-- Index pour la table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `categories`
--
ALTER TABLE `categories`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `evenements`
--
ALTER TABLE `evenements`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT pour la table `inscriptions`
--
ALTER TABLE `inscriptions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=43;

--
-- AUTO_INCREMENT pour la table `login_attempts`
--
ALTER TABLE `login_attempts`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT pour la table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=349;

--
-- AUTO_INCREMENT pour la table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `evenements`
--
ALTER TABLE `evenements`
  ADD CONSTRAINT `evenements_ibfk_1` FOREIGN KEY (`categorie_id`) REFERENCES `categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Contraintes pour la table `inscriptions`
--
ALTER TABLE `inscriptions`
  ADD CONSTRAINT `inscriptions_ibfk_1` FOREIGN KEY (`evenement_id`) REFERENCES `evenements` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `notifications_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `evenements` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
