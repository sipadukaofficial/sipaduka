-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 27 Des 2025 pada 09.49
-- Versi server: 10.4.28-MariaDB
-- Versi PHP: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `sipaduka`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `anggota_keluarga`
--

CREATE TABLE `anggota_keluarga` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `keluarga_id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nik` varchar(255) DEFAULT NULL,
  `hubungan` enum('kepala','istri','anak') NOT NULL,
  `urutan_anak` tinyint(3) UNSIGNED DEFAULT NULL,
  `pendidikan` varchar(255) DEFAULT NULL,
  `pekerjaan` varchar(255) DEFAULT NULL,
  `pendapatan` decimal(15,2) NOT NULL DEFAULT 0.00,
  `kesehatan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `keluarga`
--

CREATE TABLE `keluarga` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nomor_kk` varchar(255) NOT NULL,
  `alamat` text NOT NULL,
  `rt` varchar(5) NOT NULL,
  `rw` varchar(5) NOT NULL,
  `rw_id` bigint(20) UNSIGNED NOT NULL,
  `kepala_keluarga` varchar(255) NOT NULL,
  `nik_kepala` varchar(255) NOT NULL,
  `total_anggota` int(11) NOT NULL,
  `total_pendapatan` decimal(15,2) NOT NULL DEFAULT 0.00,
  `data_tambahan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2025_12_13_121914_rw', 1),
(5, '2025_12_13_122130_keluarga', 1),
(6, '2025_12_13_122138_anggota_keluarga', 1),
(7, '2025_12_13_142746_create_personal_access_tokens_table', 1),
(8, '2025_12_18_024130_add_name_and_password_to_users_table', 2),
(9, '2025_12_18_063850_add_nomor_rw_to_rw_table', 3),
(10, '2025_12_18_070341_make_userid_nullable_in_rw_table', 3),
(11, '2025_12_20_000000_make_nomor_rw_nullable', 4);

-- --------------------------------------------------------

--
-- Struktur dari tabel `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `rw`
--

CREATE TABLE `rw` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) NOT NULL,
  `nomor_rw` varchar(255) DEFAULT NULL,
  `userid` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `rw`
--

INSERT INTO `rw` (`id`, `nama`, `nomor_rw`, `userid`, `created_at`, `updated_at`) VALUES
(20, 'RW 002', '002', 16, '2025-12-21 07:12:49', '2025-12-21 11:36:12'),
(21, 'RW 003', '003', 17, '2025-12-21 11:27:05', '2025-12-21 11:27:05'),
(22, 'RW 004', '004', 18, '2025-12-21 11:27:34', '2025-12-21 11:27:34'),
(23, 'RW 005', '005', 19, '2025-12-21 11:28:13', '2025-12-21 11:28:13'),
(24, 'zidan', '006', 20, '2025-12-21 11:28:50', '2025-12-21 12:37:50'),
(25, 'RW 007', '007', 21, '2025-12-21 11:29:39', '2025-12-21 11:29:39'),
(26, 'RW 008', '008', 22, '2025-12-21 11:31:01', '2025-12-21 11:31:01'),
(27, 'RW 009', '009', 23, '2025-12-21 11:31:39', '2025-12-21 11:31:39'),
(28, 'RW 010', '010', 24, '2025-12-21 11:32:50', '2025-12-21 11:32:50'),
(29, 'Jimmy', '011', 25, '2025-12-21 11:33:21', '2025-12-21 21:14:22'),
(30, 'RW 012', '012', 26, '2025-12-21 11:33:48', '2025-12-21 11:33:48'),
(31, 'RW 013', '013', 27, '2025-12-21 11:34:30', '2025-12-21 11:34:30'),
(32, 'RW 014', '014', 28, '2025-12-21 11:35:00', '2025-12-21 11:35:00'),
(33, 'RW 015', '015', 29, '2025-12-21 11:35:34', '2025-12-21 11:35:49'),
(34, 'RW 016', '016', 30, '2025-12-21 11:36:52', '2025-12-21 11:36:52'),
(35, 'RW 017', '017', 31, '2025-12-21 11:37:18', '2025-12-21 11:37:18'),
(36, 'RW 001', '001', 32, '2025-12-26 05:24:31', '2025-12-26 05:24:31');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`, `created_at`, `updated_at`) VALUES
(1, 'admin', '$2y$12$r3YWfUETCXBlOO3nGgfCxuz14QQgaNYUaKAAxuSRFdOTkiga1BlpO', 'admin', '2025-12-17 07:28:25', '2025-12-21 04:41:25'),
(16, 'rw2', '$2y$12$flCnRZe4gBWo6k0bvGHPX.FN2L9959Rf.lwwIpfnAE1u7mIJIdMeG', 'rw', '2025-12-21 07:12:49', '2025-12-21 07:12:49'),
(17, 'rw3', '$2y$12$0ZcwKRuymWAwoVdZY4OoruFmH4CFeNzrpX.5thzjLZQECDhwgZdXi', 'rw', '2025-12-21 11:27:05', '2025-12-21 11:27:05'),
(18, 'rw4', '$2y$12$qVfmJRJLCwJwc2ER1BVEGuPf5YTecJrjY63joZc9UgowC3IV.eyQm', 'rw', '2025-12-21 11:27:34', '2025-12-21 11:27:34'),
(19, 'rw5', '$2y$12$UIUWmtEJBO71b3K3tCOOAePAGUd77VMLW2KF3q95hef2k7nUjs2kO', 'rw', '2025-12-21 11:28:13', '2025-12-21 11:28:13'),
(20, 'rw6', '$2y$12$mSfCEoBuDVyajY1Fnn5Gi.VNRlAb2.llbvkI.tgyESj8CM58WoK9O', 'rw', '2025-12-21 11:28:50', '2025-12-21 11:28:50'),
(21, 'rw7', '$2y$12$NZtoc1BqK4In89Ise577MudfR.DpJ6qy1g8PC1qqvlpgzlQ/ZGh9m', 'rw', '2025-12-21 11:29:39', '2025-12-21 11:29:39'),
(22, 'rw8', '$2y$12$C2zSv3hQB.2e3pNaOedH9OZpmFZwzAtW/3T6JYTEO.FK8/gWgR7sS', 'rw', '2025-12-21 11:31:01', '2025-12-21 11:31:01'),
(23, 'rw9', '$2y$12$I34cxtHbVhkNas1TDMtt0OHKgw0N6uxSqSDOuHpiqolca4j/udpju', 'rw', '2025-12-21 11:31:39', '2025-12-21 11:31:39'),
(24, 'rw10', '$2y$12$nGG8fU5/llvAqc/9W6p8wuQh3XMvU2PnnBOAVrE6m0Zoy2LU54uUy', 'rw', '2025-12-21 11:32:50', '2025-12-21 11:32:50'),
(25, 'rw11', '$2y$12$t3CejoaNAW7Fs0kd3vHBFOMzisjQEpbM2YB3T.sJ4AxboM0wa.bba', 'rw', '2025-12-21 11:33:21', '2025-12-21 11:33:21'),
(26, 'rw12', '$2y$12$fmqUF7QgDNtlpQDQj1GoJuRytm8LAMF7uKhW4eVrvkYvzIp77SCpK', 'rw', '2025-12-21 11:33:48', '2025-12-21 11:33:48'),
(27, 'rw13', '$2y$12$b7Cqsm8dLzwTjQmJ5i0XkeKayAYfcnmBR2k5u6m7mbvbuzPZPC/ku', 'rw', '2025-12-21 11:34:30', '2025-12-21 11:34:30'),
(28, 'rw14', '$2y$12$4dHH91VX55i6pe5WFMa6peVDtoC4605gFu4KaYxeshfyMEGflrQdW', 'rw', '2025-12-21 11:35:00', '2025-12-21 11:35:00'),
(29, 'rw15', '$2y$12$MrG2B7GAqbKGVU4dOdWcCu6QJC/jRHk5abWFG66rN2ha8HU67CFDW', 'rw', '2025-12-21 11:35:34', '2025-12-21 11:35:34'),
(30, 'rw16', '$2y$12$sDsEUw89UndDalYxeL26GeJC9E59hJ1YwveVprMtQPQqEyF9y7rVy', 'rw', '2025-12-21 11:36:52', '2025-12-21 11:36:52'),
(31, 'rw17', '$2y$12$R3PtSSEBxUFawiq8pCP6QOk5T.ODACGms/RCm5Hb8VIy.C7v40xkG', 'rw', '2025-12-21 11:37:18', '2025-12-21 11:37:18'),
(32, 'rw1', '$2y$12$cI7WWpccdVCCTAGpCtpeF.B7qECkwdqOF3VJhYI3Fa7v60qBD0.jS', 'rw', '2025-12-26 05:24:31', '2025-12-26 05:24:31');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `anggota_keluarga`
--
ALTER TABLE `anggota_keluarga`
  ADD PRIMARY KEY (`id`),
  ADD KEY `anggota_keluarga_keluarga_id_foreign` (`keluarga_id`);

--
-- Indeks untuk tabel `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indeks untuk tabel `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `keluarga`
--
ALTER TABLE `keluarga`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `keluarga_nomor_kk_unique` (`nomor_kk`),
  ADD KEY `keluarga_rw_id_foreign` (`rw_id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  ADD KEY `personal_access_tokens_expires_at_index` (`expires_at`);

--
-- Indeks untuk tabel `rw`
--
ALTER TABLE `rw`
  ADD PRIMARY KEY (`id`),
  ADD KEY `rw_userid_foreign` (`userid`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `anggota_keluarga`
--
ALTER TABLE `anggota_keluarga`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `keluarga`
--
ALTER TABLE `keluarga`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `rw`
--
ALTER TABLE `rw`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=37;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- Ketidakleluasaan untuk tabel pelimpahan (Dumped Tables)
--

--
-- Ketidakleluasaan untuk tabel `anggota_keluarga`
--
ALTER TABLE `anggota_keluarga`
  ADD CONSTRAINT `anggota_keluarga_keluarga_id_foreign` FOREIGN KEY (`keluarga_id`) REFERENCES `keluarga` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `keluarga`
--
ALTER TABLE `keluarga`
  ADD CONSTRAINT `keluarga_rw_id_foreign` FOREIGN KEY (`rw_id`) REFERENCES `rw` (`id`) ON DELETE CASCADE;

--
-- Ketidakleluasaan untuk tabel `rw`
--
ALTER TABLE `rw`
  ADD CONSTRAINT `rw_userid_foreign` FOREIGN KEY (`userid`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
