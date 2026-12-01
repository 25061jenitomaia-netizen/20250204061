-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 01 Des 2026 pada 04.20
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_portfolio`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_group`
--

CREATE TABLE `auth_group` (
  `id` int(11) NOT NULL,
  `name` varchar(150) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_group_permissions`
--

CREATE TABLE `auth_group_permissions` (
  `id` bigint(20) NOT NULL,
  `group_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_permission`
--

CREATE TABLE `auth_permission` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `content_type_id` int(11) NOT NULL,
  `codename` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `auth_permission`
--

INSERT INTO `auth_permission` (`id`, `name`, `content_type_id`, `codename`) VALUES
(1, 'Can add log entry', 1, 'add_logentry'),
(2, 'Can change log entry', 1, 'change_logentry'),
(3, 'Can delete log entry', 1, 'delete_logentry'),
(4, 'Can view log entry', 1, 'view_logentry'),
(5, 'Can add permission', 3, 'add_permission'),
(6, 'Can change permission', 3, 'change_permission'),
(7, 'Can delete permission', 3, 'delete_permission'),
(8, 'Can view permission', 3, 'view_permission'),
(9, 'Can add group', 2, 'add_group'),
(10, 'Can change group', 2, 'change_group'),
(11, 'Can delete group', 2, 'delete_group'),
(12, 'Can view group', 2, 'view_group'),
(13, 'Can add user', 4, 'add_user'),
(14, 'Can change user', 4, 'change_user'),
(15, 'Can delete user', 4, 'delete_user'),
(16, 'Can view user', 4, 'view_user'),
(17, 'Can add content type', 5, 'add_contenttype'),
(18, 'Can change content type', 5, 'change_contenttype'),
(19, 'Can delete content type', 5, 'delete_contenttype'),
(20, 'Can view content type', 5, 'view_contenttype'),
(21, 'Can add session', 6, 'add_session'),
(22, 'Can change session', 6, 'change_session'),
(23, 'Can delete session', 6, 'delete_session'),
(24, 'Can view session', 6, 'view_session'),
(25, 'Can add contact message', 7, 'add_contactmessage'),
(26, 'Can change contact message', 7, 'change_contactmessage'),
(27, 'Can delete contact message', 7, 'delete_contactmessage'),
(28, 'Can view contact message', 7, 'view_contactmessage'),
(29, 'Can add education', 8, 'add_education'),
(30, 'Can change education', 8, 'change_education'),
(31, 'Can delete education', 8, 'delete_education'),
(32, 'Can view education', 8, 'view_education'),
(33, 'Can add experience', 9, 'add_experience'),
(34, 'Can change experience', 9, 'change_experience'),
(35, 'Can delete experience', 9, 'delete_experience'),
(36, 'Can view experience', 9, 'view_experience'),
(37, 'Can add profile', 10, 'add_profile'),
(38, 'Can change profile', 10, 'change_profile'),
(39, 'Can delete profile', 10, 'delete_profile'),
(40, 'Can view profile', 10, 'view_profile'),
(41, 'Can add project', 11, 'add_project'),
(42, 'Can change project', 11, 'change_project'),
(43, 'Can delete project', 11, 'delete_project'),
(44, 'Can view project', 11, 'view_project'),
(45, 'Can add skill', 12, 'add_skill'),
(46, 'Can change skill', 12, 'change_skill'),
(47, 'Can delete skill', 12, 'delete_skill'),
(48, 'Can view skill', 12, 'view_skill');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user`
--

CREATE TABLE `auth_user` (
  `id` int(11) NOT NULL,
  `password` varchar(128) NOT NULL,
  `last_login` datetime(6) DEFAULT NULL,
  `is_superuser` tinyint(1) NOT NULL,
  `username` varchar(150) NOT NULL,
  `first_name` varchar(150) NOT NULL,
  `last_name` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `is_staff` tinyint(1) NOT NULL,
  `is_active` tinyint(1) NOT NULL,
  `date_joined` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `auth_user`
--

INSERT INTO `auth_user` (`id`, `password`, `last_login`, `is_superuser`, `username`, `first_name`, `last_name`, `email`, `is_staff`, `is_active`, `date_joined`) VALUES
(1, 'pbkdf2_sha256$1500000$FTsXdGUcbJulLevbEjxLEB$T3OSsZCM8k0j0/35lEl0eXTq6tQrXs5DOhY5TlZgGSY=', '2026-11-30 01:25:33.769216', 1, 'jenito', '', '', '', 1, 1, '2026-11-30 01:02:33.788060');

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user_groups`
--

CREATE TABLE `auth_user_groups` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `group_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `auth_user_user_permissions`
--

CREATE TABLE `auth_user_user_permissions` (
  `id` bigint(20) NOT NULL,
  `user_id` int(11) NOT NULL,
  `permission_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_admin_log`
--

CREATE TABLE `django_admin_log` (
  `id` int(11) NOT NULL,
  `action_time` datetime(6) NOT NULL,
  `object_id` longtext DEFAULT NULL,
  `object_repr` varchar(200) NOT NULL,
  `action_flag` smallint(5) UNSIGNED NOT NULL CHECK (`action_flag` >= 0),
  `change_message` longtext NOT NULL,
  `content_type_id` int(11) DEFAULT NULL,
  `user_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_admin_log`
--

INSERT INTO `django_admin_log` (`id`, `action_time`, `object_id`, `object_repr`, `action_flag`, `change_message`, `content_type_id`, `user_id`) VALUES
(1, '2026-11-30 01:30:10.253658', '1', 'Jenito Maia', 1, '[{\"added\": {}}]', 10, 1),
(2, '2026-11-30 01:34:10.841501', '1', 'Jenito Maia', 2, '[{\"changed\": {\"fields\": [\"Headline\", \"Short intro\", \"Bio\", \"About description\"]}}]', 10, 1),
(3, '2026-11-30 01:35:08.132707', '1', 'Licensiatura - UNTL', 1, '[{\"added\": {}}]', 8, 1),
(4, '2026-11-30 01:36:16.791210', '2', 'Secundario, Teknico Vocasional - ESTV ZUMALAI', 1, '[{\"added\": {}}]', 8, 1),
(5, '2026-11-30 01:37:11.130337', '3', 'Ensino Basico - EBC BEILACO', 1, '[{\"added\": {}}]', 8, 1),
(6, '2026-11-30 01:39:01.027700', '4', 'Ensino Filial - EBF BEILACO', 1, '[{\"added\": {}}]', 8, 1),
(7, '2026-11-30 01:39:09.836041', '2', 'Secundario, Teknico Vocasional - ESTV ZUMALAI', 2, '[]', 8, 1),
(8, '2026-11-30 01:39:18.094499', '1', 'Licensiatura - UNTL', 2, '[{\"changed\": {\"fields\": [\"End year\"]}}]', 8, 1),
(9, '2026-11-30 01:40:18.537725', '1', 'Python', 1, '[{\"added\": {}}]', 12, 1),
(10, '2026-11-30 01:40:42.240253', '2', 'Django', 1, '[{\"added\": {}}]', 12, 1),
(11, '2026-11-30 01:41:33.511255', '3', 'HTML5 & CSS3', 1, '[{\"added\": {}}]', 12, 1),
(12, '2026-11-30 01:41:55.192062', '4', 'Bootstrap 5', 1, '[{\"added\": {}}]', 12, 1),
(13, '2026-11-30 01:42:32.789998', '5', 'JavaScript', 1, '[{\"added\": {}}]', 12, 1),
(14, '2026-11-30 01:42:45.077206', '6', 'MySQL', 1, '[{\"added\": {}}]', 12, 1),
(15, '2026-11-30 01:43:53.886581', '1', 'Sistema Portofóliu Pessoál ho Django & MySQL', 1, '[{\"added\": {}}]', 11, 1),
(16, '2026-11-30 01:44:40.497866', '2', 'Aplikasaun Jestaun Dadus Estudante', 1, '[{\"added\": {}}]', 11, 1),
(17, '2026-11-30 01:46:03.233020', '1', 'Asistente Tékniku / Estajiáriu Web - Laboratóriu Komputadór/INCTL', 1, '[{\"added\": {}}]', 9, 1),
(18, '2026-11-30 01:48:58.104192', '1', 'Hadia web (Tonisio Lobo)', 2, '[]', 7, 1);

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_content_type`
--

CREATE TABLE `django_content_type` (
  `id` int(11) NOT NULL,
  `app_label` varchar(100) NOT NULL,
  `model` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_content_type`
--

INSERT INTO `django_content_type` (`id`, `app_label`, `model`) VALUES
(1, 'admin', 'logentry'),
(2, 'auth', 'group'),
(3, 'auth', 'permission'),
(4, 'auth', 'user'),
(5, 'contenttypes', 'contenttype'),
(7, 'portfolio', 'contactmessage'),
(8, 'portfolio', 'education'),
(9, 'portfolio', 'experience'),
(10, 'portfolio', 'profile'),
(11, 'portfolio', 'project'),
(12, 'portfolio', 'skill'),
(6, 'sessions', 'session');

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_migrations`
--

CREATE TABLE `django_migrations` (
  `id` bigint(20) NOT NULL,
  `app` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `applied` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_migrations`
--

INSERT INTO `django_migrations` (`id`, `app`, `name`, `applied`) VALUES
(1, 'contenttypes', '0001_initial', '2026-11-30 01:00:30.028987'),
(2, 'auth', '0001_initial', '2026-11-30 01:00:30.881979'),
(3, 'admin', '0001_initial', '2026-11-30 01:00:31.061243'),
(4, 'admin', '0002_logentry_remove_auto_add', '2026-11-30 01:00:31.072675'),
(5, 'admin', '0003_logentry_add_action_flag_choices', '2026-11-30 01:00:31.083803'),
(6, 'contenttypes', '0002_remove_content_type_name', '2026-11-30 01:00:31.179289'),
(7, 'auth', '0002_alter_permission_name_max_length', '2026-11-30 01:00:31.259696'),
(8, 'auth', '0003_alter_user_email_max_length', '2026-11-30 01:00:31.281047'),
(9, 'auth', '0004_alter_user_username_opts', '2026-11-30 01:00:31.290264'),
(10, 'auth', '0005_alter_user_last_login_null', '2026-11-30 01:00:31.355149'),
(11, 'auth', '0006_require_contenttypes_0002', '2026-11-30 01:00:31.358385'),
(12, 'auth', '0007_alter_validators_add_error_messages', '2026-11-30 01:00:31.368450'),
(13, 'auth', '0008_alter_user_username_max_length', '2026-11-30 01:00:31.390692'),
(14, 'auth', '0009_alter_user_last_name_max_length', '2026-11-30 01:00:31.413343'),
(15, 'auth', '0010_alter_group_name_max_length', '2026-11-30 01:00:31.439338'),
(16, 'auth', '0011_update_proxy_permissions', '2026-11-30 01:00:31.457908'),
(17, 'auth', '0012_alter_user_first_name_max_length', '2026-11-30 01:00:31.478602'),
(18, 'portfolio', '0001_initial', '2026-11-30 01:00:31.588585'),
(19, 'sessions', '0001_initial', '2026-11-30 01:00:31.627880');

-- --------------------------------------------------------

--
-- Struktur dari tabel `django_session`
--

CREATE TABLE `django_session` (
  `session_key` varchar(40) NOT NULL,
  `session_data` longtext NOT NULL,
  `expire_date` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `django_session`
--

INSERT INTO `django_session` (`session_key`, `session_data`, `expire_date`) VALUES
('8axtfui0jvsga4sznwp4bw522beavngl', '.eJxVjEsOgjAUAO_y1qYp_dCWpXvPQN6nFdSUhMLKeHdDwkK3M5N5w4j7No17y-s4CwzQweWXEfIz10PIA-t9UbzUbZ1JHYk6bVO3RfLrerZ_gwnbBAPYrDVR4egsoe17Tlg6zxyzCT4W8SaZwH3SznoJTndanAnEWtBYVyJ8vugUN5g:1xXq97:FfJYF6BM2Vq9ItpGOQzZZgosNb8uQmKFd-a7Xb-jGuU', '2026-12-14 01:25:33.775419');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_contactmessage`
--

CREATE TABLE `portfolio_contactmessage` (
  `id` bigint(20) NOT NULL,
  `sender_name` varchar(150) NOT NULL,
  `sender_email` varchar(254) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `message` longtext NOT NULL,
  `created_at` datetime(6) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_contactmessage`
--

INSERT INTO `portfolio_contactmessage` (`id`, `sender_name`, `sender_email`, `subject`, `message`, `created_at`) VALUES
(1, 'Tonisio Lobo', 'tonisio@gmail.com', 'Hadia web', 'Hau hakarka itabott hadia hau nia web nebe eror hela', '2026-11-30 01:47:29.779544');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_education`
--

CREATE TABLE `portfolio_education` (
  `id` bigint(20) NOT NULL,
  `institution` varchar(200) NOT NULL,
  `level` varchar(100) NOT NULL,
  `start_year` int(10) UNSIGNED NOT NULL CHECK (`start_year` >= 0),
  `end_year` int(10) UNSIGNED DEFAULT NULL CHECK (`end_year` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_education`
--

INSERT INTO `portfolio_education` (`id`, `institution`, `level`, `start_year`, `end_year`) VALUES
(1, 'UNTL', 'Licensiatura', 2025, 2028),
(2, 'ESTV ZUMALAI', 'Secundario, Teknico Vocasional', 2022, 2024),
(3, 'EBC BEILACO', 'Ensino Basico', 2019, 2021),
(4, 'EBF BEILACO', 'Ensino Filial', 2013, 2018);

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_experience`
--

CREATE TABLE `portfolio_experience` (
  `id` bigint(20) NOT NULL,
  `organization` varchar(200) NOT NULL,
  `role` varchar(150) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `description` longtext NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_experience`
--

INSERT INTO `portfolio_experience` (`id`, `organization`, `role`, `start_date`, `end_date`, `description`) VALUES
(1, 'Laboratóriu Komputadór/INCTL', 'Asistente Tékniku / Estajiáriu Web', '2025-01-10', NULL, 'Ajuda manutensaun bázika sistema, testu aplikasaun web, no dokumentasaun téknika.');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_profile`
--

CREATE TABLE `portfolio_profile` (
  `id` bigint(20) NOT NULL,
  `full_name` varchar(150) NOT NULL,
  `headline` varchar(200) NOT NULL,
  `short_intro` longtext NOT NULL,
  `bio` longtext NOT NULL,
  `about_description` longtext NOT NULL,
  `birth_date` date DEFAULT NULL,
  `birth_place` varchar(150) NOT NULL,
  `email` varchar(254) NOT NULL,
  `phone` varchar(50) NOT NULL,
  `photo` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_profile`
--

INSERT INTO `portfolio_profile` (`id`, `full_name`, `headline`, `short_intro`, `bio`, `about_description`, `birth_date`, `birth_place`, `email`, `phone`, `photo`) VALUES
(1, 'Jenito Maia', 'Desenvolvedór Web & Estudante Téknolojia Informasaun', 'Ha\'u mak estudante área Téknolojia Informasaun ne\'ebé gosta dezenvolve aplikasaun web modernu, responsivu, no uza database ho efisiente.', 'Ha\'u iha interese boot iha konstrusaun sistema web uza Python, Django, HTML5, CSS3, Bootstrap 5, no MySQL. Ha\'u sempre esforsu atu hakerek kódigu ne\'ebé moos no fasil atu mantein.', 'Liu husi projetu portofóliu pessoál ida-ne\'e, ha\'u aprezenta ha\'u-nia perkursu akadémiku, abilidade téknika, no projetu sira ne\'ebé ha\'u halo ona hodi hatán ba nesesidade utilizadór no organizasaun.', '2006-10-27', 'Covalima, Suai', 'jenitomaia385@gmail.com', '73843417', 'profile/ChatGPT_Image_28_Sep_2026_11.57.02.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_project`
--

CREATE TABLE `portfolio_project` (
  `id` bigint(20) NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` longtext NOT NULL,
  `image` varchar(100) DEFAULT NULL,
  `technologies` varchar(250) NOT NULL,
  `project_url` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_project`
--

INSERT INTO `portfolio_project` (`id`, `title`, `description`, `image`, `technologies`, `project_url`) VALUES
(1, 'Sistema Portofóliu Pessoál ho Django & MySQL', 'Website portofóliu pessoál ne\'ebé dezenvolve ho framework Django no database MySQL atu aprezenta perfil, edukasaun, abilidade, projetu, no formuláriu kontaktu.', '', 'Python, Django, HTML5, CSS3, Bootstrap 5, MySQL', ''),
(2, 'Aplikasaun Jestaun Dadus Estudante', 'Sistema báziku atu rejista no haree dadus estudante ho operasaun CRUD no relatóriu simples.', '', 'Python, Django, Bootstrap 5, MySQL', '');

-- --------------------------------------------------------

--
-- Struktur dari tabel `portfolio_skill`
--

CREATE TABLE `portfolio_skill` (
  `id` bigint(20) NOT NULL,
  `name` varchar(100) NOT NULL,
  `level` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `portfolio_skill`
--

INSERT INTO `portfolio_skill` (`id`, `name`, `level`) VALUES
(1, 'Python', 'Avansadu'),
(2, 'Django', 'Intermédiu'),
(3, 'HTML5 & CSS3', 'Avansadu'),
(4, 'Bootstrap 5', 'Intermédiu'),
(5, 'JavaScript', 'Intermédiu'),
(6, 'MySQL', 'Avansadu');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `auth_group`
--
ALTER TABLE `auth_group`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `name` (`name`);

--
-- Indeks untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_group_permissions_group_id_permission_id_0cd325b0_uniq` (`group_id`,`permission_id`),
  ADD KEY `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` (`permission_id`);

--
-- Indeks untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_permission_content_type_id_codename_01ab375a_uniq` (`content_type_id`,`codename`);

--
-- Indeks untuk tabel `auth_user`
--
ALTER TABLE `auth_user`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indeks untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_groups_user_id_group_id_94350c0c_uniq` (`user_id`,`group_id`),
  ADD KEY `auth_user_groups_group_id_97559544_fk_auth_group_id` (`group_id`);

--
-- Indeks untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `auth_user_user_permissions_user_id_permission_id_14a6b632_uniq` (`user_id`,`permission_id`),
  ADD KEY `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` (`permission_id`);

--
-- Indeks untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `django_admin_log_content_type_id_c4bce8eb_fk_django_co` (`content_type_id`),
  ADD KEY `django_admin_log_user_id_c564eba6_fk_auth_user_id` (`user_id`);

--
-- Indeks untuk tabel `django_content_type`
--
ALTER TABLE `django_content_type`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `django_content_type_app_label_model_76bd3d3b_uniq` (`app_label`,`model`);

--
-- Indeks untuk tabel `django_migrations`
--
ALTER TABLE `django_migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `django_session`
--
ALTER TABLE `django_session`
  ADD PRIMARY KEY (`session_key`),
  ADD KEY `django_session_expire_date_a5c62663` (`expire_date`);

--
-- Indeks untuk tabel `portfolio_contactmessage`
--
ALTER TABLE `portfolio_contactmessage`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_education`
--
ALTER TABLE `portfolio_education`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_experience`
--
ALTER TABLE `portfolio_experience`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_profile`
--
ALTER TABLE `portfolio_profile`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_project`
--
ALTER TABLE `portfolio_project`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `portfolio_skill`
--
ALTER TABLE `portfolio_skill`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `auth_group`
--
ALTER TABLE `auth_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT untuk tabel `auth_user`
--
ALTER TABLE `auth_user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT untuk tabel `django_content_type`
--
ALTER TABLE `django_content_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT untuk tabel `django_migrations`
--
ALTER TABLE `django_migrations`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT untuk tabel `portfolio_contactmessage`
--
ALTER TABLE `portfolio_contactmessage`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `portfolio_education`
--
ALTER TABLE `portfolio_education`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `portfolio_experience`
--
ALTER TABLE `portfolio_experience`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `portfolio_profile`
--
ALTER TABLE `portfolio_profile`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `portfolio_project`
--
ALTER TABLE `portfolio_project`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT untuk tabel `portfolio_skill`
--
ALTER TABLE `portfolio_skill`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `auth_group_permissions`
--
ALTER TABLE `auth_group_permissions`
  ADD CONSTRAINT `auth_group_permissio_permission_id_84c5c92e_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_group_permissions_group_id_b120cbf9_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_permission`
--
ALTER TABLE `auth_permission`
  ADD CONSTRAINT `auth_permission_content_type_id_2f476e4b_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_user_groups`
--
ALTER TABLE `auth_user_groups`
  ADD CONSTRAINT `auth_user_groups_group_id_97559544_fk_auth_group_id` FOREIGN KEY (`group_id`) REFERENCES `auth_group` (`id`),
  ADD CONSTRAINT `auth_user_groups_user_id_6a12ed8b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `auth_user_user_permissions`
--
ALTER TABLE `auth_user_user_permissions`
  ADD CONSTRAINT `auth_user_user_permi_permission_id_1fbb5f2c_fk_auth_perm` FOREIGN KEY (`permission_id`) REFERENCES `auth_permission` (`id`),
  ADD CONSTRAINT `auth_user_user_permissions_user_id_a95ead1b_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);

--
-- Ketidakleluasaan untuk tabel `django_admin_log`
--
ALTER TABLE `django_admin_log`
  ADD CONSTRAINT `django_admin_log_content_type_id_c4bce8eb_fk_django_co` FOREIGN KEY (`content_type_id`) REFERENCES `django_content_type` (`id`),
  ADD CONSTRAINT `django_admin_log_user_id_c564eba6_fk_auth_user_id` FOREIGN KEY (`user_id`) REFERENCES `auth_user` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
