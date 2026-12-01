<?php

namespace Database\Seeders;

use App\Models\Category;
use App\Models\User;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;

class PostSeeder extends Seeder
{
    /**
     * Mengisi berita contoh (fiktif) lengkap dengan gambar gradasi otomatis.
     * Aman dijalankan berulang kali: data dengan slug yang sama diperbarui.
     */
    public function run(): void
    {
        $admin = User::role('admin')->first();

        if (! $admin) {
            $this->command->warn('Akun admin belum ada. Jalankan AdminSeeder terlebih dahulu.');
            return;
        }

        Storage::disk('public')->makeDirectory('posts');

        // Warna gradasi gambar per kategori [atas, bawah]
        $colors = [
            'nasional'  => [[220, 38, 38], [60, 10, 20]],
            'teknologi' => [[79, 70, 229], [15, 23, 60]],
            'ekonomi'   => [[5, 150, 105], [6, 40, 40]],
            'olahraga'  => [[234, 88, 12], [60, 25, 10]],
            'hiburan'   => [[192, 38, 211], [45, 10, 60]],
        ];

        // [kategori, judul, ringkasan, slider?, terbit?]
        $items = [
            ['nasional', 'Festival Budaya Nusantara Ramaikan Akhir Pekan di Ibu Kota',
                'Ribuan pengunjung memadati area festival yang menampilkan tarian, kuliner, dan kerajinan dari berbagai daerah.', true, true],
            ['teknologi', 'Kampus Lokal Kembangkan Aplikasi Pemantau Kualitas Udara',
                'Tim mahasiswa merancang aplikasi yang menampilkan kualitas udara secara langsung dari sensor murah.', true, true],
            ['olahraga', 'Tim Muda Daerah Juarai Turnamen Sepak Bola Antarprovinsi',
                'Kemenangan dramatis lewat adu penalti mengantar tim muda daerah menjadi juara untuk pertama kalinya.', true, true],
            ['hiburan', 'Konser Musik Amal Galang Dana untuk Pendidikan Anak',
                'Sejumlah musisi tampil bersama dalam konser amal yang hasilnya disumbangkan untuk beasiswa anak.', true, true],
            ['ekonomi', 'UMKM Digital Tumbuh Pesat, Transaksi Daring Naik Dua Kali Lipat',
                'Pelaku usaha kecil memanfaatkan pasar daring dan dompet digital untuk menjangkau pembeli yang lebih luas.', false, true],
            ['nasional', 'Wisata Pegunungan Jadi Pilihan Favorit Libur Panjang Akhir Tahun',
                'Pengelola objek wisata menyiapkan tambahan petugas dan area parkir untuk menyambut lonjakan pengunjung.', false, true],
            ['teknologi', 'Startup Pertanian Perkenalkan Sensor Tanah Berbasis IoT',
                'Alat sederhana ini membantu petani mengetahui kelembapan dan kebutuhan pupuk secara tepat.', false, true],
            ['ekonomi', 'Harga Kebutuhan Pokok Stabil Menjelang Akhir Tahun',
                'Pemantauan di sejumlah pasar menunjukkan harga bahan pokok relatif terkendali dan stok mencukupi.', false, true],
            ['olahraga', 'Atlet Pelajar Raih Medali Emas Kejuaraan Renang',
                'Atlet berusia 16 tahun itu memecahkan rekor kejuaraan pada nomor gaya bebas 200 meter.', false, true],
            ['hiburan', 'Film Dokumenter Pendek Karya Sineas Muda Tayang Perdana',
                'Film berdurasi 25 menit ini mengangkat kisah pengrajin tradisional yang bertahan di era digital.', false, false], // draft
        ];

        foreach ($items as $i => [$categorySlug, $title, $excerpt, $featured, $published]) {
            $category = Category::where('slug', $categorySlug)->first();

            if (! $category) {
                $this->command->warn("Kategori '{$categorySlug}' tidak ditemukan, berita dilewati.");
                continue;
            }

            $slug = Str::slug($title);

            // Lewat relasi user->posts agar user_id terisi otomatis
            $admin->posts()->updateOrCreate(
                ['slug' => $slug],
                [
                    'category_id'  => $category->id,
                    'title'        => $title,
                    'excerpt'      => $excerpt,
                    'body'         => $this->bodies()[$i],
                    'image'        => $this->makeImage($slug, $colors[$categorySlug]),
                    'is_featured'  => $featured,
                    'is_published' => $published,
                    'published_at' => $published ? now()->subHours($i * 6 + 1) : null,
                ]
            );
        }

        $this->command->info('Berita contoh berhasil dibuat.');
    }

    /**
     * Isi berita (urutannya sama dengan daftar $items). Paragraf dipisah baris kosong.
     */
    private function bodies(): array
    {
        return [
            // 0 - Festival Budaya
            "Ribuan warga memadati lapangan kota pada Sabtu (29/11) untuk menyaksikan Festival Budaya Nusantara yang berlangsung selama dua hari. Berbagai pertunjukan tari daerah, musik tradisional, dan pameran kerajinan tangan menjadi daya tarik utama acara tahunan ini.\n\n"
            . "Ketua panitia, Rina Wulandari, mengatakan jumlah pengunjung tahun ini meningkat sekitar 30 persen dibanding tahun lalu. \"Kami tidak menyangka antusiasmenya setinggi ini. Sejak pagi pengunjung sudah antre di pintu masuk,\" ujarnya.\n\n"
            . "Selain pertunjukan, festival juga menghadirkan lebih dari 80 stan kuliner dan produk lokal. Sejumlah pedagang mengaku omzet harian mereka naik berkali lipat selama festival berlangsung.\n\n"
            . "Panitia berencana menggelar festival serupa di kota lain tahun depan agar lebih banyak masyarakat dapat menikmati kekayaan budaya daerah.",

            // 1 - Aplikasi kualitas udara
            "Sekelompok mahasiswa Program Studi Ilmu Komputer berhasil mengembangkan aplikasi pemantau kualitas udara yang dapat diakses lewat ponsel. Aplikasi ini membaca data dari sensor berbiaya rendah yang dipasang di beberapa titik di lingkungan kampus.\n\n"
            . "Ketua tim, Dimas Pratama, menjelaskan bahwa data dari sensor dikirim setiap lima menit dan ditampilkan dalam bentuk grafik yang mudah dipahami. \"Harapannya masyarakat bisa mengetahui kapan udara sedang kurang sehat dan menyesuaikan aktivitas di luar ruangan,\" katanya.\n\n"
            . "Saat ini aplikasi masih dalam tahap uji coba dengan sekitar 200 pengguna. Tim berencana menambah titik sensor di kawasan permukiman dan bekerja sama dengan pemerintah daerah.\n\n"
            . "Dosen pembimbing menilai karya ini menunjukkan bahwa teknologi sederhana dapat memberi manfaat nyata bagi lingkungan sekitar.",

            // 2 - Juara sepak bola
            "Tim sepak bola muda daerah keluar sebagai juara Turnamen Antarprovinsi setelah menang adu penalti 5-4 atas tim tuan rumah pada laga final, Minggu (30/11). Kedua tim bermain imbang 1-1 hingga waktu normal dan perpanjangan waktu usai.\n\n"
            . "Penjaga gawang Fajar Nugroho menjadi pahlawan setelah menggagalkan dua tendangan penalti lawan. \"Kami sudah berlatih keras untuk momen seperti ini. Kemenangan ini untuk seluruh masyarakat daerah,\" tuturnya seusai pertandingan.\n\n"
            . "Pelatih kepala menyebut keberhasilan ini buah dari pembinaan usia muda yang konsisten selama tiga tahun terakhir. Ia berharap beberapa pemain dapat dilirik klub-klub profesional.\n\n"
            . "Para pemain disambut meriah saat tiba di kota asal, dengan konvoi singkat yang diikuti ratusan suporter.",

            // 3 - Konser amal
            "Sejumlah musisi lintas generasi tampil dalam konser amal bertajuk \"Musik untuk Sekolah\" di gedung pertunjukan kota, Jumat malam (28/11). Konser ini digelar untuk menggalang dana beasiswa bagi anak-anak dari keluarga kurang mampu.\n\n"
            . "Penyelenggara, Sari Anggraeni, menyebut seluruh tiket terjual habis dua hari sebelum acara. \"Dana yang terkumpul akan disalurkan langsung untuk biaya sekolah dan perlengkapan belajar,\" jelasnya.\n\n"
            . "Penampilan penutup yang membawakan lagu-lagu populer era 2000-an disambut nyanyian bersama seluruh penonton. Beberapa penonton mengaku datang tidak hanya untuk hiburan, tetapi juga untuk berbagi.\n\n"
            . "Total dana yang terkumpul akan diumumkan secara terbuka dalam laporan yang dipublikasikan panitia pekan depan.",

            // 4 - UMKM digital
            "Transaksi daring pelaku usaha mikro, kecil, dan menengah di daerah tercatat naik hampir dua kali lipat dibanding tahun lalu. Peningkatan ini didorong oleh semakin banyaknya pelaku usaha yang memanfaatkan pasar daring dan pembayaran digital.\n\n"
            . "Salah satu pelaku usaha kerajinan anyaman, Ibu Marlina, mengaku kini bisa menjual produknya ke luar pulau. \"Dulu hanya dijual di pasar sekitar. Sekarang pesanan datang dari berbagai kota,\" katanya.\n\n"
            . "Dinas terkait menyatakan akan memperbanyak pelatihan pemasaran digital dan pengemasan produk agar pelaku usaha mampu bersaing. Pelatihan ditargetkan menjangkau seribu pelaku usaha dalam setahun.\n\n"
            . "Meski begitu, sejumlah pelaku usaha masih mengeluhkan biaya pengiriman dan keterbatasan akses internet di daerah tertentu.",

            // 5 - Wisata pegunungan
            "Objek wisata pegunungan diperkirakan akan dipadati pengunjung selama libur panjang akhir tahun. Pengelola mencatat jumlah pemesanan penginapan sudah mencapai hampir 90 persen kapasitas sejak dua pekan lalu.\n\n"
            . "Untuk mengantisipasi lonjakan, pengelola menambah petugas keamanan dan memperluas area parkir. Pengunjung juga diimbau memeriksa prakiraan cuaca sebelum berangkat karena curah hujan tinggi dapat membuat jalur pendakian licin.\n\n"
            . "\"Keselamatan pengunjung adalah prioritas. Kami minta wisatawan mengikuti arahan petugas dan tidak membuang sampah sembarangan,\" kata kepala pengelola kawasan, Hendra Saputra.\n\n"
            . "Pelaku usaha di sekitar lokasi, mulai dari penyewaan perlengkapan hingga warung makan, menyambut baik kenaikan kunjungan ini.",

            // 6 - Sensor tanah IoT
            "Sebuah startup pertanian memperkenalkan sensor tanah berbasis internet untuk membantu petani memantau kondisi lahan. Alat berukuran sebesar genggaman tangan ini mengukur kelembapan dan tingkat keasaman tanah, lalu mengirim datanya ke ponsel petani.\n\n"
            . "Pendiri startup, Aditya Kurniawan, mengatakan alat ini dirancang agar terjangkau. \"Petani bisa tahu kapan harus menyiram dan seberapa banyak pupuk yang dibutuhkan, sehingga biaya produksi bisa ditekan,\" ujarnya.\n\n"
            . "Dalam uji coba di lahan cabai seluas dua hektare, penggunaan air dilaporkan turun sekitar 25 persen tanpa mengurangi hasil panen.\n\n"
            . "Perusahaan berencana memproduksi alat ini secara massal tahun depan dan menawarkannya melalui kelompok tani.",

            // 7 - Harga pokok
            "Harga sejumlah kebutuhan pokok di pasar tradisional relatif stabil menjelang akhir tahun. Pantauan di beberapa pasar menunjukkan harga beras, minyak goreng, dan gula pasir tidak mengalami perubahan berarti dalam dua pekan terakhir.\n\n"
            . "Kepala dinas perdagangan setempat, Bambang Hartono, menyatakan stok bahan pokok dalam kondisi aman hingga awal tahun depan. \"Kami terus berkoordinasi dengan distributor agar pasokan tetap lancar,\" ujarnya.\n\n"
            . "Beberapa pedagang menyebut harga cabai dan telur sedikit naik, namun kenaikannya masih dalam batas wajar. Pemerintah daerah akan menggelar operasi pasar jika terjadi lonjakan harga.\n\n"
            . "Masyarakat diimbau berbelanja secukupnya dan tidak melakukan pembelian berlebihan.",

            // 8 - Atlet renang
            "Atlet pelajar berusia 16 tahun, Putri Maharani, meraih medali emas pada nomor gaya bebas 200 meter dalam kejuaraan renang tingkat provinsi. Ia mencatat waktu 2 menit 04 detik, sekaligus memecahkan rekor kejuaraan yang bertahan sejak 2019.\n\n"
            . "\"Saya tidak menyangka bisa memecahkan rekor. Terima kasih kepada pelatih dan orang tua yang selalu mendukung,\" kata Putri seusai perlombaan.\n\n"
            . "Pelatihnya menyebut Putri rutin berlatih enam hari dalam sepekan sejak duduk di bangku sekolah menengah pertama. Disiplin dan konsistensi menjadi kunci prestasinya.\n\n"
            . "Putri dijadwalkan mewakili provinsi pada kejuaraan nasional yang akan digelar awal tahun depan.",

            // 9 - Film dokumenter (draft)
            "Film dokumenter pendek berjudul \"Tangan-Tangan Penjaga\" tayang perdana di aula kampus, disaksikan puluhan penonton dari kalangan pelajar dan pegiat seni. Film berdurasi 25 menit ini merekam keseharian para pengrajin tradisional.\n\n"
            . "Sutradara muda, Alya Safitri, mengaku butuh waktu delapan bulan untuk menyelesaikan film ini. \"Saya ingin menunjukkan bahwa para pengrajin ini masih bertahan di tengah perubahan zaman,\" katanya.\n\n"
            . "Usai pemutaran, diadakan diskusi bersama para pengrajin yang tampil dalam film. Penonton antusias bertanya tentang proses pembuatan dan tantangan menjaga tradisi.\n\n"
            . "Rencananya film ini akan diikutsertakan dalam beberapa festival film pendek tahun depan.",
        ];
    }

    /**
     * Membuat gambar gradasi 1280x720 dan mengembalikan lokasinya di disk public.
     * Jika ekstensi GD tidak aktif, kembalikan null (tampilan memakai gambar pengganti).
     */
    private function makeImage(string $slug, array $colors): ?string
    {
        if (! function_exists('imagecreatetruecolor')) {
            return null;
        }

        [$top, $bottom] = $colors;
        $w = 1280;
        $h = 720;
        $img = imagecreatetruecolor($w, $h);

        for ($y = 0; $y < $h; $y++) {
            $t = $y / $h;
            $r = (int) ($top[0] + ($bottom[0] - $top[0]) * $t);
            $g = (int) ($top[1] + ($bottom[1] - $top[1]) * $t);
            $b = (int) ($top[2] + ($bottom[2] - $top[2]) * $t);
            imageline($img, 0, $y, $w, $y, imagecolorallocate($img, $r, $g, $b));
        }

        // Hiasan lingkaran transparan agar tiap gambar berbeda
        imagealphablending($img, true);
        mt_srand(crc32($slug));
        for ($k = 0; $k < 6; $k++) {
            $c = imagecolorallocatealpha($img, 255, 255, 255, mt_rand(105, 120));
            imagefilledellipse($img, mt_rand(0, $w), mt_rand(0, $h), mt_rand(120, 420), mt_rand(120, 420), $c);
        }

        $path = "posts/{$slug}.jpg";
        imagejpeg($img, Storage::disk('public')->path($path), 85);
        imagedestroy($img);

        return $path;
    }
}
