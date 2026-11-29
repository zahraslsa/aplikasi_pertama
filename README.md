# CODIFY

CODIFY adalah aplikasi pembelajaran dasar pemrograman berbasis Flutter untuk
membantu siswa kelas X SMK PPLG mempelajari konsep pemrograman secara bertahap.
Aplikasi menyediakan tes diagnostik, materi dan latihan, serta pemantauan
progres belajar. Pencarian materi dilakukan secara lokal dan status materi
selesai disimpan pada perangkat.

## Tujuan dan Sasaran Pengguna

CODIFY ditujukan untuk siswa kelas X SMK PPLG sebagai sarana belajar mandiri
dasar pemrograman. Tes diagnostik membantu mengenali kompetensi yang perlu
dipelajari, sedangkan materi, latihan, dan progres mendukung proses belajar
selanjutnya.

## Teknologi

- Flutter dan Dart.
- `shared_preferences` untuk menyimpan data aplikasi secara lokal, termasuk
  status materi yang selesai.
- `flutter_test` untuk pengujian widget.

Aplikasi tidak menggunakan Firebase atau backend untuk fitur-fitur tersebut.

## Fitur Utama

- **Dashboard:** akses ke tes diagnostik, materi, dan ringkasan progres belajar.
- **Tes diagnostik:** 25 soal yang mencakup algoritma dan flowchart, variabel
  dan tipe data, operator, percabangan, serta perulangan.
- **Hasil diagnostik:** menampilkan nilai keseluruhan dan kompetensi.
- **Materi pembelajaran:** 12 materi dasar dan pengayaan, dengan halaman detail
  berisi konsep, contoh, kekeliruan umum, rangkuman, dan latihan interaktif.
- **Latihan per materi:** lima soal dengan umpan balik dan pembahasan setelah
  jawaban diperiksa. Nilai latihan terakhir di bawah 80 mengarahkan rekomendasi
  ke materi tersebut.
- **Navigasi materi:** setelah materi ditandai selesai, pengguna dapat langsung
  membuka materi sebelum atau sesudahnya tanpa kembali ke daftar.
- **Video tambahan:** tautan pencarian video YouTube tersedia secara opsional
  pada halaman materi dan memerlukan koneksi internet.
- **Evaluasi akhir:** post-test 25 soal terbuka setelah tes diagnostik dan lima
  materi dasar selesai. Nilai post-test dibandingkan dengan pre-test; nilai
  sempurna membuka tantangan penerapan lima soal.
- **Pengaturan:** pilihan tema terang/gelap dan efek suara klik disimpan secara
  lokal di perangkat. Animasi kecil memberi respons pada latihan dan navigasi.
- **Pencarian materi:** mencari berdasarkan judul atau deskripsi/kata kunci;
  hasil diperbarui saat mengetik, tidak membedakan huruf besar dan kecil, dan
  dapat dihapus menggunakan tombol hapus.
- **Status selesai:** materi dapat ditandai selesai atau dibatalkan dari halaman
  detail. Latihan dengan nilai minimal 80 juga menandai materi selesai.
- **Progres belajar:** Dashboard dan halaman Progres menampilkan jumlah materi
  selesai, persentase, dan progress bar. Progres dihitung dari materi yang
  terdaftar dan berstatus selesai.
- **Riwayat belajar:** hasil diagnostik, post-test, tantangan penerapan, dan
  latihan tersimpan di perangkat dan dapat ditinjau kembali.
- **Pencapaian:** badge terbuka berdasarkan jumlah materi yang benar-benar
  diselesaikan; capaian tidak diberikan sebelum syaratnya terpenuhi.

## Penyimpanan Data

`LearningStore` dan pengaturan CODIFY menggunakan `shared_preferences` untuk
menyimpan data secara lokal di perangkat. Daftar materi selesai disimpan sebagai
ID materi unik, sehingga materi yang sama tidak dihitung lebih dari sekali.
Riwayat tes/latihan dan pilihan tema/suara juga tetap tersedia setelah aplikasi
dibuka kembali.

Penyimpanan lokal tidak disinkronkan ke perangkat lain atau layanan daring.

## Struktur Folder

```text
aplikasi_pertama/
├── lib/
│   ├── data/       # Penyimpanan lokal dan data aplikasi
│   ├── screens/    # Dashboard, materi, latihan, tes, progres, dan halaman lain
│   ├── theme/      # Tema dan warna CODIFY
│   ├── widgets/    # Komponen UI yang digunakan kembali
│   └── main.dart   # Entry point aplikasi
├── test/           # Widget test dan pengujian aplikasi
├── screenshots/    # Gambar tampilan aplikasi
├── android/        # Konfigurasi platform Android
├── ios/            # Konfigurasi platform iOS
├── web/            # Konfigurasi platform web
├── windows/        # Konfigurasi platform Windows
├── linux/          # Konfigurasi platform Linux
├── macos/          # Konfigurasi platform macOS
├── pubspec.yaml    # Konfigurasi project dan dependency
└── README.md
```

## Menjalankan Project

Pasang Flutter SDK yang sesuai dengan batas versi SDK pada `pubspec.yaml`, lalu
jalankan perintah berikut dari folder project:

```bash
flutter pub get
flutter devices
flutter run
```

Pilih atau sambungkan perangkat/emulator yang tersedia. Untuk menjalankan
pemeriksaan kode dan pengujian:

```bash
flutter analyze
flutter test
```

## Pengujian Fitur Secara Manual

### Materi, Latihan, dan Navigasi

1. Buka tab **Materi**.
2. Cari judul, misalnya `Array`, lalu coba variasi huruf besar seperti `ARRAY`.
3. Cari kata dari deskripsi materi, misalnya `diagram alir`.
4. Masukkan teks yang tidak cocok dan pastikan pesan **Materi tidak ditemukan**
   muncul.
5. Tekan tombol hapus di kolom pencarian dan pastikan semua materi kembali
   ditampilkan.
6. Pilih materi untuk membaca pengantar, contoh, kekeliruan umum, rangkuman,
   dan tautan video opsional.
7. Kerjakan lima soal. Jawaban menampilkan pembahasan; nilai minimal 80
   menandai materi selesai.
8. Setelah selesai, gunakan tombol materi sebelum/sesudah di halaman detail.

### Evaluasi dan Pengaturan

1. Kerjakan tes diagnostik, lalu selesaikan lima materi dasar.
2. Buka **Progres** dan mulai post-test. Bandingkan hasilnya dengan nilai
   diagnostik yang tersimpan.
3. Nilai post-test 100 membuka tantangan penerapan.
4. Nilai latihan terbaru di bawah 80 mengarahkan rekomendasi ke materi yang
   perlu diulang.
5. Buka **Pengaturan**, ubah tema terang/gelap dan efek suara, lalu pastikan
   pilihan tetap tersimpan setelah halaman dibuka ulang.
6. Capaian hanya terbuka ketika jumlah materi selesai memenuhi syarat badge.

### Memeriksa Penyimpanan Setelah Aplikasi Ditutup

1. Tandai sebuah materi selesai.
2. Tutup aplikasi sepenuhnya, bukan hanya kembali ke Dashboard.
3. Buka kembali aplikasi dan periksa status materi, Dashboard, dan halaman
   Progres.
4. Batalkan status selesai, tutup dan buka kembali aplikasi, lalu pastikan
   perubahan juga tetap tersimpan.

Pengujian widget menggunakan `SharedPreferences.setMockInitialValues`, sehingga
pengujian otomatis memverifikasi pemuatan ulang state di dalam test, bukan
force close dan pembukaan ulang proses aplikasi native. Langkah di atas perlu
dilakukan pada perangkat/emulator untuk memverifikasi siklus hidup aplikasi
yang sebenarnya.

## Hasil Pengujian

Pada pemeriksaan finalisasi Week 16:

- `flutter analyze` selesai tanpa masalah.
- `flutter test` berhasil; seluruh 18 tes widget dan unit lulus.
- Tes mencakup lima soal per materi, penyimpanan progres, tema dan efek suara,
  akses post-test, rekomendasi belajar, pencarian, riwayat, dan pencapaian.

Uji force close aplikasi pada perangkat/emulator belum dibuktikan oleh widget
test dan perlu dilakukan secara manual sesuai langkah di atas.

## Screenshot

Gambar aplikasi tersedia di folder [`screenshots/`](screenshots/), termasuk
Dashboard, daftar dan detail materi, tes diagnostik, latihan, progres, dan
riwayat belajar.

## Repository

https://github.com/zahraslsa/aplikasi_pertama
