-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Versi server:                 8.4.3 - MySQL Community Server - GPL
-- OS Server:                    Win64
-- HeidiSQL Versi:               12.8.0.6908
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- Membuang struktur basisdata untuk db_blog_berita
CREATE DATABASE IF NOT EXISTS `db_blog_berita` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_blog_berita`;

-- membuang struktur untuk table db_blog_berita.cache
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.cache: ~6 rows (lebih kurang)
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('laravel_cache_b9ef756835742d7d76a4103ca31c1c1a', 'i:1;', 1796128182),
	('laravel_cache_b9ef756835742d7d76a4103ca31c1c1a:timer', 'i:1796128182;', 1796128182),
	('laravel_cache_ed665b90127346750f02da4a6770f768', 'i:2;', 1796128102),
	('laravel_cache_ed665b90127346750f02da4a6770f768:timer', 'i:1796128102;', 1796128102),
	('laravel_cache_rafael123@email.com|127.0.0.1', 'i:2;', 1796128102),
	('laravel_cache_rafael123@email.com|127.0.0.1:timer', 'i:1796128102;', 1796128102);

-- membuang struktur untuk table db_blog_berita.cache_locks
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.cache_locks: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.categories
CREATE TABLE IF NOT EXISTS `categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `categories_slug_unique` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.categories: ~5 rows (lebih kurang)
INSERT INTO `categories` (`id`, `name`, `slug`, `description`, `created_at`, `updated_at`) VALUES
	(1, 'Nasional', 'nasional', 'Kumpulan berita seputar nasional.', '2026-12-01 11:20:09', '2026-12-01 11:20:09'),
	(2, 'Teknologi', 'teknologi', 'Kumpulan berita seputar teknologi.', '2026-12-01 11:20:09', '2026-12-01 11:20:09'),
	(3, 'Ekonomi', 'ekonomi', 'Kumpulan berita seputar ekonomi.', '2026-12-01 11:20:09', '2026-12-01 11:20:09'),
	(4, 'Olahraga', 'olahraga', 'Kumpulan berita seputar olahraga.', '2026-12-01 11:20:09', '2026-12-01 11:20:09'),
	(5, 'Hiburan', 'hiburan', 'Kumpulan berita seputar hiburan.', '2026-12-01 11:20:09', '2026-12-01 11:20:09');

-- membuang struktur untuk table db_blog_berita.failed_jobs
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.failed_jobs: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.jobs
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.jobs: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.job_batches
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.job_batches: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.migrations
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.migrations: ~7 rows (lebih kurang)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2026_12_01_114415_add_two_factor_columns_to_users_table', 1),
	(5, '2026_12_01_114416_create_passkeys_table', 1),
	(6, '2026_12_01_115128_create_permission_tables', 1),
	(7, '2026_11_01_000001_create_categories_table', 2),
	(8, '2026_11_01_000002_create_posts_table', 2);

-- membuang struktur untuk table db_blog_berita.model_has_permissions
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.model_has_permissions: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.model_has_roles
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.model_has_roles: ~0 rows (lebih kurang)
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
	(1, 'App\\Models\\User', 2);

-- membuang struktur untuk table db_blog_berita.passkeys
CREATE TABLE IF NOT EXISTS `passkeys` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credential_id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `credential` json NOT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `passkeys_credential_id_unique` (`credential_id`),
  KEY `passkeys_user_id_index` (`user_id`),
  CONSTRAINT `passkeys_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.passkeys: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.password_reset_tokens
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.password_reset_tokens: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.permissions
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.permissions: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.posts
CREATE TABLE IF NOT EXISTS `posts` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `category_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `excerpt` text COLLATE utf8mb4_unicode_ci,
  `body` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_featured` tinyint(1) NOT NULL DEFAULT '0',
  `is_published` tinyint(1) NOT NULL DEFAULT '1',
  `published_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `posts_slug_unique` (`slug`),
  KEY `posts_category_id_foreign` (`category_id`),
  KEY `posts_user_id_foreign` (`user_id`),
  CONSTRAINT `posts_category_id_foreign` FOREIGN KEY (`category_id`) REFERENCES `categories` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `posts_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.posts: ~10 rows (lebih kurang)
INSERT INTO `posts` (`id`, `category_id`, `user_id`, `title`, `slug`, `excerpt`, `body`, `image`, `is_featured`, `is_published`, `published_at`, `created_at`, `updated_at`) VALUES
	(1, 1, 2, 'Festival Budaya Nusantara Ramaikan Akhir Pekan di Ibu Kota', 'festival-budaya-nusantara-ramaikan-akhir-pekan-di-ibu-kota', 'Ribuan pengunjung memadati area festival yang menampilkan tarian, kuliner, dan kerajinan dari berbagai daerah.', 'Ribuan warga memadati lapangan kota pada Sabtu (29/11) untuk menyaksikan Festival Budaya Nusantara yang berlangsung selama dua hari. Berbagai pertunjukan tari daerah, musik tradisional, dan pameran kerajinan tangan menjadi daya tarik utama acara tahunan ini.\n\nKetua panitia, Rina Wulandari, mengatakan jumlah pengunjung tahun ini meningkat sekitar 30 persen dibanding tahun lalu. "Kami tidak menyangka antusiasmenya setinggi ini. Sejak pagi pengunjung sudah antre di pintu masuk," ujarnya.\n\nSelain pertunjukan, festival juga menghadirkan lebih dari 80 stan kuliner dan produk lokal. Sejumlah pedagang mengaku omzet harian mereka naik berkali lipat selama festival berlangsung.\n\nPanitia berencana menggelar festival serupa di kota lain tahun depan agar lebih banyak masyarakat dapat menikmati kekayaan budaya daerah.', 'posts/festival-budaya-nusantara-ramaikan-akhir-pekan-di-ibu-kota.jpg', 1, 1, '2026-12-01 10:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(2, 2, 2, 'Kampus Lokal Kembangkan Aplikasi Pemantau Kualitas Udara', 'kampus-lokal-kembangkan-aplikasi-pemantau-kualitas-udara', 'Tim mahasiswa merancang aplikasi yang menampilkan kualitas udara secara langsung dari sensor murah.', 'Sekelompok mahasiswa Program Studi Ilmu Komputer berhasil mengembangkan aplikasi pemantau kualitas udara yang dapat diakses lewat ponsel. Aplikasi ini membaca data dari sensor berbiaya rendah yang dipasang di beberapa titik di lingkungan kampus.\n\nKetua tim, Dimas Pratama, menjelaskan bahwa data dari sensor dikirim setiap lima menit dan ditampilkan dalam bentuk grafik yang mudah dipahami. "Harapannya masyarakat bisa mengetahui kapan udara sedang kurang sehat dan menyesuaikan aktivitas di luar ruangan," katanya.\n\nSaat ini aplikasi masih dalam tahap uji coba dengan sekitar 200 pengguna. Tim berencana menambah titik sensor di kawasan permukiman dan bekerja sama dengan pemerintah daerah.\n\nDosen pembimbing menilai karya ini menunjukkan bahwa teknologi sederhana dapat memberi manfaat nyata bagi lingkungan sekitar.', 'posts/kampus-lokal-kembangkan-aplikasi-pemantau-kualitas-udara.jpg', 1, 1, '2026-12-01 04:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(3, 4, 2, 'Tim Muda Daerah Juarai Turnamen Sepak Bola Antarprovinsi', 'tim-muda-daerah-juarai-turnamen-sepak-bola-antarprovinsi', 'Kemenangan dramatis lewat adu penalti mengantar tim muda daerah menjadi juara untuk pertama kalinya.', 'Tim sepak bola muda daerah keluar sebagai juara Turnamen Antarprovinsi setelah menang adu penalti 5-4 atas tim tuan rumah pada laga final, Minggu (30/11). Kedua tim bermain imbang 1-1 hingga waktu normal dan perpanjangan waktu usai.\n\nPenjaga gawang Fajar Nugroho menjadi pahlawan setelah menggagalkan dua tendangan penalti lawan. "Kami sudah berlatih keras untuk momen seperti ini. Kemenangan ini untuk seluruh masyarakat daerah," tuturnya seusai pertandingan.\n\nPelatih kepala menyebut keberhasilan ini buah dari pembinaan usia muda yang konsisten selama tiga tahun terakhir. Ia berharap beberapa pemain dapat dilirik klub-klub profesional.\n\nPara pemain disambut meriah saat tiba di kota asal, dengan konvoi singkat yang diikuti ratusan suporter.', 'posts/tim-muda-daerah-juarai-turnamen-sepak-bola-antarprovinsi.jpg', 1, 1, '2026-11-30 22:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(4, 5, 2, 'Konser Musik Amal Galang Dana untuk Pendidikan Anak', 'konser-musik-amal-galang-dana-untuk-pendidikan-anak', 'Sejumlah musisi tampil bersama dalam konser amal yang hasilnya disumbangkan untuk beasiswa anak.', 'Sejumlah musisi lintas generasi tampil dalam konser amal bertajuk "Musik untuk Sekolah" di gedung pertunjukan kota, Jumat malam (28/11). Konser ini digelar untuk menggalang dana beasiswa bagi anak-anak dari keluarga kurang mampu.\n\nPenyelenggara, Sari Anggraeni, menyebut seluruh tiket terjual habis dua hari sebelum acara. "Dana yang terkumpul akan disalurkan langsung untuk biaya sekolah dan perlengkapan belajar," jelasnya.\n\nPenampilan penutup yang membawakan lagu-lagu populer era 2000-an disambut nyanyian bersama seluruh penonton. Beberapa penonton mengaku datang tidak hanya untuk hiburan, tetapi juga untuk berbagi.\n\nTotal dana yang terkumpul akan diumumkan secara terbuka dalam laporan yang dipublikasikan panitia pekan depan.', 'posts/konser-musik-amal-galang-dana-untuk-pendidikan-anak.jpg', 1, 1, '2026-11-30 16:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(5, 3, 2, 'UMKM Digital Tumbuh Pesat, Transaksi Daring Naik Dua Kali Lipat', 'umkm-digital-tumbuh-pesat-transaksi-daring-naik-dua-kali-lipat', 'Pelaku usaha kecil memanfaatkan pasar daring dan dompet digital untuk menjangkau pembeli yang lebih luas.', 'Transaksi daring pelaku usaha mikro, kecil, dan menengah di daerah tercatat naik hampir dua kali lipat dibanding tahun lalu. Peningkatan ini didorong oleh semakin banyaknya pelaku usaha yang memanfaatkan pasar daring dan pembayaran digital.\n\nSalah satu pelaku usaha kerajinan anyaman, Ibu Marlina, mengaku kini bisa menjual produknya ke luar pulau. "Dulu hanya dijual di pasar sekitar. Sekarang pesanan datang dari berbagai kota," katanya.\n\nDinas terkait menyatakan akan memperbanyak pelatihan pemasaran digital dan pengemasan produk agar pelaku usaha mampu bersaing. Pelatihan ditargetkan menjangkau seribu pelaku usaha dalam setahun.\n\nMeski begitu, sejumlah pelaku usaha masih mengeluhkan biaya pengiriman dan keterbatasan akses internet di daerah tertentu.', 'posts/umkm-digital-tumbuh-pesat-transaksi-daring-naik-dua-kali-lipat.jpg', 0, 1, '2026-11-30 10:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(6, 1, 2, 'Wisata Pegunungan Jadi Pilihan Favorit Libur Panjang Akhir Tahun', 'wisata-pegunungan-jadi-pilihan-favorit-libur-panjang-akhir-tahun', 'Pengelola objek wisata menyiapkan tambahan petugas dan area parkir untuk menyambut lonjakan pengunjung.', 'Objek wisata pegunungan diperkirakan akan dipadati pengunjung selama libur panjang akhir tahun. Pengelola mencatat jumlah pemesanan penginapan sudah mencapai hampir 90 persen kapasitas sejak dua pekan lalu.\n\nUntuk mengantisipasi lonjakan, pengelola menambah petugas keamanan dan memperluas area parkir. Pengunjung juga diimbau memeriksa prakiraan cuaca sebelum berangkat karena curah hujan tinggi dapat membuat jalur pendakian licin.\n\n"Keselamatan pengunjung adalah prioritas. Kami minta wisatawan mengikuti arahan petugas dan tidak membuang sampah sembarangan," kata kepala pengelola kawasan, Hendra Saputra.\n\nPelaku usaha di sekitar lokasi, mulai dari penyewaan perlengkapan hingga warung makan, menyambut baik kenaikan kunjungan ini.', 'posts/wisata-pegunungan-jadi-pilihan-favorit-libur-panjang-akhir-tahun.jpg', 0, 1, '2026-11-30 04:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(7, 2, 2, 'Startup Pertanian Perkenalkan Sensor Tanah Berbasis IoT', 'startup-pertanian-perkenalkan-sensor-tanah-berbasis-iot', 'Alat sederhana ini membantu petani mengetahui kelembapan dan kebutuhan pupuk secara tepat.', 'Sebuah startup pertanian memperkenalkan sensor tanah berbasis internet untuk membantu petani memantau kondisi lahan. Alat berukuran sebesar genggaman tangan ini mengukur kelembapan dan tingkat keasaman tanah, lalu mengirim datanya ke ponsel petani.\n\nPendiri startup, Aditya Kurniawan, mengatakan alat ini dirancang agar terjangkau. "Petani bisa tahu kapan harus menyiram dan seberapa banyak pupuk yang dibutuhkan, sehingga biaya produksi bisa ditekan," ujarnya.\n\nDalam uji coba di lahan cabai seluas dua hektare, penggunaan air dilaporkan turun sekitar 25 persen tanpa mengurangi hasil panen.\n\nPerusahaan berencana memproduksi alat ini secara massal tahun depan dan menawarkannya melalui kelompok tani.', 'posts/startup-pertanian-perkenalkan-sensor-tanah-berbasis-iot.jpg', 0, 1, '2026-11-29 22:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(8, 3, 2, 'Harga Kebutuhan Pokok Stabil Menjelang Akhir Tahun', 'harga-kebutuhan-pokok-stabil-menjelang-akhir-tahun', 'Pemantauan di sejumlah pasar menunjukkan harga bahan pokok relatif terkendali dan stok mencukupi.', 'Harga sejumlah kebutuhan pokok di pasar tradisional relatif stabil menjelang akhir tahun. Pantauan di beberapa pasar menunjukkan harga beras, minyak goreng, dan gula pasir tidak mengalami perubahan berarti dalam dua pekan terakhir.\n\nKepala dinas perdagangan setempat, Bambang Hartono, menyatakan stok bahan pokok dalam kondisi aman hingga awal tahun depan. "Kami terus berkoordinasi dengan distributor agar pasokan tetap lancar," ujarnya.\n\nBeberapa pedagang menyebut harga cabai dan telur sedikit naik, namun kenaikannya masih dalam batas wajar. Pemerintah daerah akan menggelar operasi pasar jika terjadi lonjakan harga.\n\nMasyarakat diimbau berbelanja secukupnya dan tidak melakukan pembelian berlebihan.', 'posts/harga-kebutuhan-pokok-stabil-menjelang-akhir-tahun.jpg', 0, 1, '2026-11-29 16:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(9, 4, 2, 'Atlet Pelajar Raih Medali Emas Kejuaraan Renang', 'atlet-pelajar-raih-medali-emas-kejuaraan-renang', 'Atlet berusia 16 tahun itu memecahkan rekor kejuaraan pada nomor gaya bebas 200 meter.', 'Atlet pelajar berusia 16 tahun, Putri Maharani, meraih medali emas pada nomor gaya bebas 200 meter dalam kejuaraan renang tingkat provinsi. Ia mencatat waktu 2 menit 04 detik, sekaligus memecahkan rekor kejuaraan yang bertahan sejak 2019.\n\n"Saya tidak menyangka bisa memecahkan rekor. Terima kasih kepada pelatih dan orang tua yang selalu mendukung," kata Putri seusai perlombaan.\n\nPelatihnya menyebut Putri rutin berlatih enam hari dalam sepekan sejak duduk di bangku sekolah menengah pertama. Disiplin dan konsistensi menjadi kunci prestasinya.\n\nPutri dijadwalkan mewakili provinsi pada kejuaraan nasional yang akan digelar awal tahun depan.', 'posts/atlet-pelajar-raih-medali-emas-kejuaraan-renang.jpg', 0, 1, '2026-11-29 10:35:47', '2026-12-01 11:32:13', '2026-12-01 11:35:47'),
	(10, 5, 2, 'Film Dokumenter Pendek Karya Sineas Muda Tayang Perdana', 'film-dokumenter-pendek-karya-sineas-muda-tayang-perdana', 'Film berdurasi 25 menit ini mengangkat kisah pengrajin tradisional yang bertahan di era digital.', 'Film dokumenter pendek berjudul "Tangan-Tangan Penjaga" tayang perdana di aula kampus, disaksikan puluhan penonton dari kalangan pelajar dan pegiat seni. Film berdurasi 25 menit ini merekam keseharian para pengrajin tradisional.\n\nSutradara muda, Alya Safitri, mengaku butuh waktu delapan bulan untuk menyelesaikan film ini. "Saya ingin menunjukkan bahwa para pengrajin ini masih bertahan di tengah perubahan zaman," katanya.\n\nUsai pemutaran, diadakan diskusi bersama para pengrajin yang tampil dalam film. Penonton antusias bertanya tentang proses pembuatan dan tantangan menjaga tradisi.\n\nRencananya film ini akan diikutsertakan dalam beberapa festival film pendek tahun depan.', 'posts/film-dokumenter-pendek-karya-sineas-muda-tayang-perdana.jpg', 0, 0, NULL, '2026-12-01 11:32:14', '2026-12-01 11:35:47');

-- membuang struktur untuk table db_blog_berita.roles
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.roles: ~0 rows (lebih kurang)
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
	(1, 'admin', 'web', '2026-12-01 11:20:08', '2026-12-01 11:20:08');

-- membuang struktur untuk table db_blog_berita.role_has_permissions
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.role_has_permissions: ~0 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.sessions
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.sessions: ~1 rows (lebih kurang)

-- membuang struktur untuk table db_blog_berita.users
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `two_factor_secret` text COLLATE utf8mb4_unicode_ci,
  `two_factor_recovery_codes` text COLLATE utf8mb4_unicode_ci,
  `two_factor_confirmed_at` timestamp NULL DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Membuang data untuk tabel db_blog_berita.users: ~3 rows (lebih kurang)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `two_factor_secret`, `two_factor_recovery_codes`, `two_factor_confirmed_at`, `remember_token`, `created_at`, `updated_at`) VALUES
	(1, 'Test User', 'test@example.com', '2026-12-01 11:10:39', '$2y$12$LkJ96dVgunfMfVVgbasgaekY.i6uzcKuvqx.EGXty3BZwh4w.rtVa', NULL, NULL, NULL, 'vUIs3ZN0wx', '2026-12-01 11:10:39', '2026-12-01 11:10:39'),
	(2, 'Administrator', 'admin@blog.test', NULL, '$2y$12$fpSFDjYwimh5Uu1dNmBY2OHINVzhZVe2yz9.5K6nELo0eMrK1HCKO', NULL, NULL, NULL, NULL, '2026-12-01 11:20:09', '2026-12-01 11:20:09'),
	(3, 'User Biasa', 'user@blog.test', NULL, '$2y$12$IgmHOtOWWEEY3UE44H5V...Ro.1Ooe/y7FFoRyjpD/iBl031a/Rze', NULL, NULL, NULL, NULL, '2026-12-01 11:20:09', '2026-12-01 11:20:09');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
