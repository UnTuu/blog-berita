# Portal Berita

Aplikasi portal berita dengan panel admin, dibuat untuk praktikum **Framework Programming** (Pertemuan 11-13).

**Teknologi:** Laravel 12, Tailwind CSS 4, FlyonUI, Alpine.js, Laravel Fortify, Spatie Laravel Permission, MySQL.

## Fitur

**Pengunjung**
- Beranda dengan slider berita utama (otomatis berganti, bisa diklik), kolom *Terkini*, dan daftar berita dengan pagination
- Halaman detail berita: penulis, tanggal, estimasi waktu baca, berita terkait, tombol bagikan
- Halaman per kategori, tampilan responsif (laptop dan HP), halaman 404 khusus

**Admin**
- Login khusus admin (role `admin`), pembatasan percobaan login
- Dashboard dengan statistik
- CRUD kategori (slug otomatis, kategori yang masih berisi berita tidak bisa dihapus)
- CRUD berita: unggah gambar dengan pratinjau, status terbit/draft, pilihan tampil di slider

## Instalasi

Prasyarat: PHP 8.2+, Composer, Node.js 20+, MySQL.

```bash
git clone <url-repo-ini> blog-berita
cd blog-berita

composer install
npm install

cp .env.example .env
php artisan key:generate
```

Buat database `db_blog_berita`, lalu atur `.env`:

```
DB_DATABASE=db_blog_berita
DB_USERNAME=root
DB_PASSWORD=

APP_LOCALE=id
ADMIN_EMAIL=email-admin-anda@contoh.com
ADMIN_PASSWORD=password-admin-anda
```

Lalu jalankan:

```bash
php artisan migrate --seed
php artisan db:seed --class=PostSeeder   # opsional: berita contoh
php artisan storage:link

npm run dev            # terminal 1
php artisan serve      # terminal 2
```

- Beranda: http://127.0.0.1:8000
- Login admin: http://127.0.0.1:8000/login (gunakan `ADMIN_EMAIL` dan `ADMIN_PASSWORD` dari `.env`)

> Berita yang dibuat oleh `PostSeeder` adalah data contoh (fiktif) untuk keperluan demonstrasi.

## Struktur singkat

| Bagian | Lokasi |
|---|---|
| Controller admin | `app/Http/Controllers/Admin/` |
| Controller pengunjung | `app/Http/Controllers/NewsController.php` |
| Model & relasi | `app/Models/` (`Category`, `Post`, `User`) |
| Tampilan admin | `resources/views/admin/`, `layouts/admin.blade.php` |
| Tampilan pengunjung | `resources/views/front/`, `layouts/front.blade.php` |
| Komponen | `resources/views/components/` |
| Route | `routes/web.php` |

## Lisensi

Proyek pembelajaran.
