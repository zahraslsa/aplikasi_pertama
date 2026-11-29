enum AssessmentMode { diagnostic, postTest, applicationChallenge }

extension AssessmentModeCopy on AssessmentMode {
  String get title => switch (this) {
    AssessmentMode.diagnostic => 'Tes Diagnostik',
    AssessmentMode.postTest => 'Post-test',
    AssessmentMode.applicationChallenge => 'Tantangan Penerapan',
  };

  String get completedTitle => switch (this) {
    AssessmentMode.diagnostic => 'Tes Diagnostik Selesai',
    AssessmentMode.postTest => 'Post-test Selesai',
    AssessmentMode.applicationChallenge => 'Tantangan Selesai',
  };
}

class AssessmentQuestions {
  AssessmentQuestions._();

  static const List<Map<String, dynamic>> postTest = [
    // Algoritma & Flowchart
    {
      'topic': 'Algoritma & Flowchart',
      'question':
          'Urutan IPO yang tepat ketika menghitung luas persegi adalah...',
      'options': [
        'Input sisi, proses sisi × sisi, output luas',
        'Output luas, input sisi, proses sisi × sisi',
        'Proses sisi × sisi, output sisi, input luas',
        'Input luas, output sisi, proses sisi × sisi',
      ],
      'answer': 0,
    },
    {
      'topic': 'Algoritma & Flowchart',
      'question': 'Simbol flowchart untuk menandai mulai dan selesai adalah...',
      'options': ['Belah ketupat', 'Oval', 'Jajar genjang', 'Persegi panjang'],
      'answer': 1,
    },
    {
      'topic': 'Algoritma & Flowchart',
      'question': 'Apa hasil penelusuran kode: int nilai = 4; nilai += 3; print(nilai);?',
      'options': ['3', '4', '7', '43'],
      'answer': 2,
    },
    {
      'topic': 'Algoritma & Flowchart',
      'question':
          'Sebelum membuat flowchart, langkah yang paling membantu adalah...',
      'options': [
        'Menentukan warna diagram',
        'Mengidentifikasi masalah, input, proses, dan output',
        'Menulis semua kode sekaligus',
        'Menghapus kemungkinan kondisi lain',
      ],
      'answer': 1,
    },
    {
      'topic': 'Algoritma & Flowchart',
      'question': 'Pada flowchart, keputusan lulus atau tidak lulus sebaiknya memakai simbol...',
      'options': [
        'Decision berbentuk belah ketupat',
        'Process berbentuk persegi panjang',
        'Terminator berbentuk oval',
        'Connector berbentuk lingkaran',
      ],
      'answer': 0,
    },

    // Variabel & Tipe Data
    {
      'topic': 'Variabel & Tipe Data',
      'question':
          'Tipe data yang sesuai untuk menyimpan harga 12.500,5 adalah...',
      'options': ['int', 'double', 'bool', 'List'],
      'answer': 1,
    },
    {
      'topic': 'Variabel & Tipe Data',
      'question': 'Deklarasi yang benar untuk menyimpan nama siswa adalah...',
      'options': [
        'int nama = "Rani";',
        'bool nama = "Rani";',
        'String nama = "Rani";',
        'double nama = "Rani";',
      ],
      'answer': 2,
    },
    {
      'topic': 'Variabel & Tipe Data',
      'question': 'Manakah nama variabel Dart yang valid dan mudah dibaca?',
      'options': ['nilai akhir', '2nilai', 'nilaiAkhir', 'nilai-akhir'],
      'answer': 2,
    },
    {
      'topic': 'Variabel & Tipe Data',
      'question': 'Nilai yang paling tepat untuk variabel bool bernama isLulus adalah...',
      'options': ['"true"', '1', 'true', '"lulus"'],
      'answer': 2,
    },
    {
      'topic': 'Variabel & Tipe Data',
      'question': 'Apa fungsi variabel dalam program?',
      'options': [
        'Menyimpan nilai yang dapat digunakan dalam proses',
        'Mengubah perangkat keras menjadi aplikasi',
        'Menghapus semua perintah program',
        'Menggantikan semua tipe data',
      ],
      'answer': 0,
    },

    // Operator
    {
      'topic': 'Operator',
      'question': 'Hasil dari 4 + 3 * 2 adalah...',
      'options': ['14', '10', '20', '11'],
      'answer': 1,
    },
    {
      'topic': 'Operator',
      'question': 'Hasil dari 17 % 5 adalah...',
      'options': ['2', '3', '5', '12'],
      'answer': 0,
    },
    {
      'topic': 'Operator',
      'question': 'Ekspresi untuk memeriksa apakah nilai minimal 75 adalah...',
      'options': ['nilai = 75', 'nilai <= 75', 'nilai >= 75', 'nilai != 75'],
      'answer': 2,
    },
    {
      'topic': 'Operator',
      'question': 'Kondisi nilai >= 75 && hadir >= 80 bernilai true jika...',
      'options': [
        'Salah satu kondisi benar',
        'Kedua kondisi benar',
        'Kedua kondisi salah',
        'Nilai hadir tidak diperiksa',
      ],
      'answer': 1,
    },
    {
      'topic': 'Operator',
      'question':
          'Jika total awal 10, nilai total setelah total += 5 adalah...',
      'options': ['5', '10', '15', '105'],
      'answer': 2,
    },

    // Percabangan
    {
      'topic': 'Percabangan',
      'question': 'Blok else dijalankan ketika...',
      'options': [
        'Kondisi if bernilai false',
        'Kondisi if belum diperiksa',
        'Semua variabel dihapus',
        'Perulangan selalu berakhir',
      ],
      'answer': 0,
    },
    {
      'topic': 'Percabangan',
      'question': 'Untuk menentukan kategori nilai: A, B, C, atau D berdasarkan rentang, gunakan...',
      'options': [
        'if - else if - else',
        'List tanpa kondisi',
        'break saja',
        'print berulang',
      ],
      'answer': 0,
    },
    {
      'topic': 'Percabangan',
      'question': 'Siswa lulus jika nilai minimal 75 dan kehadiran minimal 80%. Operator yang menggabungkan syarat itu adalah...',
      'options': ['||', '&&', '!=', '%'],
      'answer': 1,
    },
    {
      'topic': 'Percabangan',
      'question': 'Jika nilai == 75 dan syarat lulus adalah nilai >= 75, hasil kondisinya...',
      'options': ['true', 'false', 'error', 'null'],
      'answer': 0,
    },
    {
      'topic': 'Percabangan',
      'question': 'Mengapa nilai batas seperti 74, 75, dan 76 perlu diuji?',
      'options': [
        'Untuk memastikan kondisi batas dan cabang program sudah tepat',
        'Agar program memiliki lebih banyak variabel',
        'Supaya operator tidak perlu digunakan',
        'Untuk membuat semua hasil sama',
      ],
      'answer': 0,
    },

    // Perulangan
    {
      'topic': 'Perulangan',
      'question':
          'Apa urutan output dari for (int i = 1; i <= 3; i++) { print(i); }?',
      'options': ['0, 1, 2', '1, 2, 3', '1, 2', '3, 2, 1'],
      'answer': 1,
    },
    {
      'topic': 'Perulangan',
      'question': 'Perulangan while berjalan selama...',
      'options': [
        'Kondisinya bernilai true',
        'Kondisinya bernilai false',
        'Tidak ada kondisi',
        'Perintah print dihapus',
      ],
      'answer': 0,
    },
    {
      'topic': 'Perulangan',
      'question': 'Perintah yang menghentikan perulangan sebelum semua iterasi selesai adalah...',
      'options': ['continue', 'break', 'return type', 'var'],
      'answer': 1,
    },
    {
      'topic': 'Perulangan',
      'question': 'Perintah continue di dalam loop digunakan untuk...',
      'options': [
        'Menghentikan seluruh aplikasi',
        'Melewati sisa perintah pada iterasi ini lalu lanjut ke iterasi berikutnya',
        'Mengulang dari awal aplikasi',
        'Menghapus kondisi loop',
      ],
      'answer': 1,
    },
    {
      'topic': 'Perulangan',
      'question': 'Apa yang harus diperbarui pada while (hitung < 5) agar tidak berjalan terus tanpa akhir?',
      'options': [
        'Nilai hitung di dalam loop',
        'Nama aplikasi',
        'Warna teks',
        'Tipe layar perangkat',
      ],
      'answer': 0,
    },
  ];

  static const List<Map<String, dynamic>> applicationChallenge = [
    {
      'topic': 'Algoritma & Flowchart',
      'question': 'Program menghitung total belanja: menerima harga dan jumlah barang, mengalikan keduanya, lalu menampilkan total. Pasangan input dan proses yang benar adalah...',
      'options': [
        'Input: harga dan jumlah; proses: harga × jumlah',
        'Input: total; proses: menampilkan harga',
        'Input: hasil; proses: menghapus jumlah',
        'Input: warna; proses: harga + nama barang',
      ],
      'answer': 0,
    },
    {
      'topic': 'Variabel & Tipe Data',
      'question': 'Program menyimpan tiga nilai ujian dan menghitung rata-ratanya. Struktur yang paling sesuai untuk nilai tersebut adalah...',
      'options': [
        'bool untuk setiap nilai',
        'List<int> nilai = [80, 75, 90]',
        'String nilai = true',
        'int nilai = "80,75,90"',
      ],
      'answer': 1,
    },
    {
      'topic': 'Operator',
      'question': 'Diskon diberikan jika total belanja minimal 100000. Kondisi yang tepat adalah...',
      'options': [
        'total < 100000',
        'total == 100000 saja',
        'total >= 100000',
        'total != 100000',
      ],
      'answer': 2,
    },
    {
      'topic': 'Percabangan',
      'question': 'Jika stok barang lebih dari 0, tampilkan "Tersedia"; jika tidak, tampilkan "Habis". Struktur yang tepat adalah...',
      'options': ['if-else', 'for-in', 'class', 'List.add'],
      'answer': 0,
    },
    {
      'topic': 'Perulangan',
      'question': 'Sebuah List berisi beberapa nilai. Program perlu menjumlahkan semua nilai satu per satu. Pilihan yang tepat adalah...',
      'options': [
        'Perulangan for-in yang menambahkan tiap nilai ke total',
        'Percabangan if yang hanya membaca nilai pertama',
        'Memanggil print tanpa membaca List',
        'Menghentikan program dengan break sebelum loop',
      ],
      'answer': 0,
    },
  ];
}
