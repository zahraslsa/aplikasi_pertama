import 'dart:async';

import 'package:flutter/material.dart';

import '../data/codify_settings.dart';
import '../data/learning_store.dart';
import '../theme/app_colors.dart';
import '../widgets/codify_button.dart';

class PracticeQuestion {
  final String question;
  final List<String> options;
  final int answer;
  final String explanation;

  const PracticeQuestion({
    required this.question,
    required this.options,
    required this.answer,
    required this.explanation,
  });
}

class MaterialPracticeScreen extends StatefulWidget {
  final Map<String, dynamic> material;

  const MaterialPracticeScreen({super.key, required this.material});

  static const Map<String, List<PracticeQuestion>> _starterQuestionBank = {
    '01': [
      PracticeQuestion(
        question: 'Apa tujuan utama algoritma?',
        options: [
          'Menyimpan file',
          'Menyusun langkah penyelesaian masalah',
          'Menggambar antarmuka',
          'Menghubungkan komputer',
        ],
        answer: 1,
        explanation: 'Algoritma menyusun langkah yang jelas dan berurutan untuk menyelesaikan masalah.',
      ),
      PracticeQuestion(
        question: 'Simbol flowchart untuk mengambil keputusan adalah...',
        options: ['Oval', 'Persegi panjang', 'Belah ketupat', 'Jajar genjang'],
        answer: 2,
        explanation: 'Simbol belah ketupat menyatakan keputusan atau percabangan berdasarkan kondisi.',
      ),
    ],
    '02': [
      PracticeQuestion(
        question: 'Tipe data Dart untuk bilangan bulat adalah...',
        options: ['String', 'int', 'bool', 'List'],
        answer: 1,
        explanation: 'Tipe data int digunakan untuk menyimpan bilangan bulat.',
      ),
      PracticeQuestion(
        question: 'Manakah deklarasi teks yang benar di Dart?',
        options: [
          'String nama = "Alya";',
          'bool nama = "Alya";',
          'int nama = "Alya";',
          'double nama = "Alya";',
        ],
        answer: 0,
        explanation: 'String menyimpan teks, misalnya nama seseorang.',
      ),
    ],
    '03': [
      PracticeQuestion(
        question: 'Apa hasil dari 10 % 3?',
        options: ['0', '1', '3', '10'],
        answer: 1,
        explanation: 'Operator % menghasilkan sisa pembagian; sisa 10 dibagi 3 adalah 1.',
      ),
      PracticeQuestion(
        question: 'Operator untuk membandingkan dua nilai agar sama adalah...',
        options: ['=', '==', '!=', '&&'],
        answer: 1,
        explanation: 'Operator == membandingkan kesamaan; = digunakan untuk memberi nilai.',
      ),
    ],
    '04': [
      PracticeQuestion(
        question: 'Kapan blok else dijalankan?',
        options: [
          'Saat kondisi if bernilai false',
          'Sebelum kondisi diperiksa',
          'Setiap perulangan selesai',
          'Hanya ketika program error',
        ],
        answer: 0,
        explanation:
            'Blok else dijalankan ketika kondisi pada if tidak terpenuhi.',
      ),
      PracticeQuestion(
        question:
            'Struktur yang tepat untuk memilih berdasarkan kondisi adalah...',
        options: ['for', 'if-else', 'List', 'print'],
        answer: 1,
        explanation: 'if-else memilih jalur program berdasarkan hasil kondisi.',
      ),
    ],
    '05': [
      PracticeQuestion(
        question: 'Perulangan yang sesuai ketika jumlah pengulangan diketahui adalah...',
        options: ['if', 'for', 'switch', 'class'],
        answer: 1,
        explanation: 'Perulangan for umum digunakan ketika jumlah iterasi dapat ditentukan.',
      ),
      PracticeQuestion(
        question: 'Apa fungsi break di dalam perulangan?',
        options: [
          'Memulai ulang program',
          'Menghentikan perulangan',
          'Melewati deklarasi variabel',
          'Mencetak nilai',
        ],
        answer: 1,
        explanation:
            'break langsung menghentikan perulangan yang sedang berjalan.',
      ),
    ],
    '06': [
      PracticeQuestion(
        question: 'Indeks elemen pertama List di Dart adalah...',
        options: ['0', '1', '-1', 'length'],
        answer: 0,
        explanation: 'Indeks List dimulai dari 0.',
      ),
      PracticeQuestion(
        question: 'Metode untuk menambahkan elemen ke List adalah...',
        options: ['insertText()', 'append()', 'add()', 'pushData()'],
        answer: 2,
        explanation: 'Metode add() menambahkan satu elemen ke akhir List.',
      ),
    ],
    '07': [
      PracticeQuestion(
        question: 'Apa kegunaan parameter pada function?',
        options: [
          'Menerima data masukan untuk function',
          'Menghentikan aplikasi',
          'Menghapus class',
          'Mengubah tipe semua variabel',
        ],
        answer: 0,
        explanation:
            'Parameter menjadi tempat menerima nilai saat function dipanggil.',
      ),
      PracticeQuestion(
        question:
            'Kata kunci untuk mengembalikan nilai dari function adalah...',
        options: ['break', 'return', 'continue', 'class'],
        answer: 1,
        explanation:
            'return mengirimkan nilai hasil dari function kepada pemanggil.',
      ),
    ],
    '08': [
      PracticeQuestion(
        question:
            'Metode String untuk menghapus spasi di awal dan akhir adalah...',
        options: ['split()', 'trim()', 'replaceAll()', 'length'],
        answer: 1,
        explanation: 'trim() menghapus whitespace di awal dan akhir String.',
      ),
      PracticeQuestion(
        question: 'Apa hasil nama.toUpperCase()?',
        options: [
          'Nama menjadi huruf kecil',
          'Nama menjadi huruf besar',
          'Nama menjadi angka',
          'Nama terhapus',
        ],
        answer: 1,
        explanation: 'toUpperCase() menghasilkan String dengan huruf kapital.',
      ),
    ],
    '09': [
      PracticeQuestion(
        question: 'Apa yang disebut output dalam program?',
        options: [
          'Data yang diterima program',
          'Hasil yang disampaikan program',
          'Kesalahan penulisan kode',
          'Nama variabel',
        ],
        answer: 1,
        explanation:
            'Output adalah hasil atau informasi yang ditampilkan program.',
      ),
      PracticeQuestion(
        question: 'Di Dart, fungsi stdin.readLineSync() digunakan untuk...',
        options: [
          'Membaca masukan teks',
          'Menampilkan gambar',
          'Menghapus List',
          'Menghentikan perulangan',
        ],
        answer: 0,
        explanation:
            'readLineSync() membaca teks yang dimasukkan melalui stdin.',
      ),
    ],
    '10': [
      PracticeQuestion(
        question: 'Program berjalan tanpa error tetapi hasilnya salah. Ini disebut...',
        options: [
          'Syntax error',
          'Logic error',
          'Runtime success',
          'Input error',
        ],
        answer: 1,
        explanation: 'Logic error terjadi saat program berjalan tetapi logikanya memberi hasil keliru.',
      ),
      PracticeQuestion(
        question: 'Langkah awal yang baik saat debugging adalah...',
        options: [
          'Menghapus seluruh kode',
          'Membaca pesan error dan memeriksa baris terkait',
          'Mengabaikan hasil program',
          'Mengganti semua nama variabel',
        ],
        answer: 1,
        explanation: 'Pesan error dan lokasi baris membantu mempersempit sumber masalah.',
      ),
    ],
    '11': [
      PracticeQuestion(
        question: 'Dalam OOP, class adalah...',
        options: [
          'Cetak biru untuk membuat objek',
          'Nilai yang selalu berupa angka',
          'Sebuah perulangan',
          'Pesan kesalahan',
        ],
        answer: 0,
        explanation:
            'Class mendefinisikan struktur dan perilaku yang dimiliki objek.',
      ),
      PracticeQuestion(
        question: 'Objek adalah...',
        options: [
          'Instance yang dibuat berdasarkan class',
          'Operator logika',
          'Tipe komentar',
          'Urutan flowchart',
        ],
        answer: 0,
        explanation: 'Objek merupakan instance nyata dari sebuah class.',
      ),
    ],
    '12': [
      PracticeQuestion(
        question: 'Langkah yang sebaiknya dilakukan sebelum menulis kode studi kasus adalah...',
        options: [
          'Memahami masalah dan menentukan kebutuhan',
          'Menghapus semua data',
          'Menjalankan program berulang tanpa tujuan',
          'Memilih warna aplikasi',
        ],
        answer: 0,
        explanation: 'Memahami masalah membantu menentukan input, proses, dan output yang tepat.',
      ),
      PracticeQuestion(
        question: 'Mengapa program perlu diuji dengan beberapa kondisi?',
        options: [
          'Untuk memastikan hasil sesuai kebutuhan',
          'Agar kode menjadi lebih panjang',
          'Untuk menghindari penggunaan variabel',
          'Agar program tidak memiliki output',
        ],
        answer: 0,
        explanation: 'Pengujian pada kondisi berbeda membantu memastikan logika program benar.',
      ),
    ],
  };

  static const Map<String, List<PracticeQuestion>> _additionalQuestionBank = {
    '01': [
      PracticeQuestion(
        question: 'Pada program menghitung luas persegi, data yang menjadi input adalah...',
        options: [
          'Nilai sisi',
          'Hasil luas',
          'Simbol decision',
          'Nama flowchart',
        ],
        answer: 0,
        explanation: 'Nilai sisi diberikan sebagai masukan, lalu diproses dengan rumus sisi × sisi untuk menghasilkan luas.',
      ),
      PracticeQuestion(
        question: 'Apa hasil kode angka = 7; print(angka % 2);?',
        options: ['0', '1', '2', '7'],
        answer: 1,
        explanation:
            'Operator % menghasilkan sisa pembagian. Sisa 7 dibagi 2 adalah 1.',
      ),
      PracticeQuestion(
        question:
            'Simbol flowchart untuk membaca nilai dari pengguna adalah...',
        options: ['Jajar genjang', 'Oval', 'Persegi panjang', 'Belah ketupat'],
        answer: 0,
        explanation: 'Jajar genjang dipakai untuk operasi input dan output.',
      ),
    ],
    '02': [
      PracticeQuestion(
        question:
            'Tipe data yang sesuai untuk menyimpan tinggi 1,65 meter adalah...',
        options: ['int', 'double', 'bool', 'String'],
        answer: 1,
        explanation: 'double menyimpan angka yang memiliki bagian desimal.',
      ),
      PracticeQuestion(
        question: 'Manakah deklarasi boolean yang benar di Dart?',
        options: [
          'bool aktif = false;',
          'int aktif = true;',
          'String aktif = false;',
          'double aktif = 1;',
        ],
        answer: 0,
        explanation:
            'Tipe bool menyimpan salah satu dari dua nilai: true atau false.',
      ),
      PracticeQuestion(
        question:
            'Nama variabel yang valid untuk menyimpan jumlah siswa adalah...',
        options: [
          'jumlah siswa',
          'jumlahSiswa',
          '2jumlahSiswa',
          'jumlah-siswa',
        ],
        answer: 1,
        explanation: 'Nama variabel tidak memakai spasi atau tanda hubung dan tidak diawali angka. camelCase membuatnya mudah dibaca.',
      ),
    ],
    '03': [
      PracticeQuestion(
        question: 'Hasil dari 3 * 4 + 2 adalah...',
        options: ['18', '14', '20', '10'],
        answer: 1,
        explanation:
            'Perkalian dikerjakan lebih dahulu: 3 × 4 = 12, lalu 12 + 2 = 14.',
      ),
      PracticeQuestion(
        question: 'Operator ~/ pada Dart digunakan untuk...',
        options: [
          'Pembagian bilangan bulat',
          'Mencari sisa bagi',
          'Membandingkan dua teks',
          'Menggabungkan List',
        ],
        answer: 0,
        explanation: 'Operator ~/ membagi dan membuang bagian desimal hasilnya, misalnya 11 ~/ 2 menghasilkan 5.',
      ),
      PracticeQuestion(
        question: 'Kondisi lulus jika nilai minimal 75 dan kehadiran minimal 80 menggunakan...',
        options: [
          'nilai >= 75 && hadir >= 80',
          'nilai >= 75 || hadir >= 80',
          'nilai = 75 && hadir = 80',
          'nilai % 75',
        ],
        answer: 0,
        explanation: 'Operator && mengharuskan kedua kondisi benar agar hasil keseluruhan benar.',
      ),
    ],
    '04': [
      PracticeQuestion(
        question: 'Kondisi untuk memeriksa apakah suhu lebih dari 37 adalah...',
        options: ['suhu < 37', 'suhu > 37', 'suhu = 37', 'suhu != 37'],
        answer: 1,
        explanation: 'Operator > memeriksa apakah nilai di sebelah kiri lebih besar daripada nilai di sebelah kanan.',
      ),
      PracticeQuestion(
        question: 'Untuk memilih satu dari beberapa rentang nilai secara berurutan, kita dapat memakai...',
        options: [
          'if - else if - else',
          'while saja',
          'List.clear()',
          'print saja',
        ],
        answer: 0,
        explanation: 'Rangkaian if-else if memeriksa kondisi satu per satu sampai menemukan rentang yang sesuai.',
      ),
      PracticeQuestion(
        question: 'Agar angka genap mendapat pesan khusus, kondisi yang tepat adalah...',
        options: [
          'angka % 2 == 0',
          'angka / 2 == 0',
          'angka + 2 == 0',
          'angka == 2',
        ],
        answer: 0,
        explanation: 'Bilangan genap memiliki sisa 0 saat dibagi 2, sehingga dapat diperiksa dengan operator %.',
      ),
    ],
    '05': [
      PracticeQuestion(
        question:
            'Apa urutan nilai i yang dicetak oleh for (int i = 0; i < 3; i++)?',
        options: ['0, 1, 2', '1, 2, 3', '0, 1, 2, 3', '3, 2, 1'],
        answer: 0,
        explanation: 'Loop dimulai dari 0 dan berjalan selama i < 3, sehingga nilai yang diproses adalah 0, 1, dan 2.',
      ),
      PracticeQuestion(
        question:
            'Jika i == 2 dan program menjalankan continue, apa yang terjadi?',
        options: [
          'Loop berhenti sepenuhnya',
          'Sisa perintah pada iterasi itu dilewati',
          'Aplikasi ditutup',
          'Nilai i dihapus',
        ],
        answer: 1,
        explanation: 'continue melewati sisa perintah pada iterasi saat ini, lalu loop melanjutkan iterasi berikutnya.',
      ),
      PracticeQuestion(
        question: 'Pada loop while, cara umum untuk mencegah perulangan tanpa akhir adalah...',
        options: [
          'Memperbarui variabel yang diperiksa kondisi',
          'Menghapus kondisi',
          'Selalu memakai print',
          'Membuat nilai variabel tetap',
        ],
        answer: 0,
        explanation: 'Nilai yang dipakai dalam kondisi perlu berubah agar suatu saat kondisi berhenti terpenuhi.',
      ),
    ],
    '06': [
      PracticeQuestion(
        question:
            'Jika List berisi [10, 20, 30], nilai pada indeks 2 adalah...',
        options: ['10', '20', '30', '2'],
        answer: 2,
        explanation: 'Indeks dimulai dari 0, sehingga indeks 2 menunjuk elemen ketiga, yaitu 30.',
      ),
      PracticeQuestion(
        question: 'Perintah yang mengubah elemen kedua List nilai menjadi 80 adalah...',
        options: [
          'nilai[1] = 80;',
          'nilai[2] = 80;',
          'nilai.add(1, 80);',
          'nilai.length = 80;',
        ],
        answer: 0,
        explanation: 'Elemen kedua berada di indeks 1 karena indeks List dimulai dari 0.',
      ),
      PracticeQuestion(
        question: 'for (final buah in buahList) berguna untuk...',
        options: [
          'Membaca setiap elemen buahList',
          'Menghapus semua buah',
          'Mengubah panjang List menjadi satu',
          'Membaca indeks saja tanpa nilai',
        ],
        answer: 0,
        explanation: 'Loop for-in mengambil nilai dari setiap elemen List secara berurutan.',
      ),
    ],
    '07': [
      PracticeQuestion(
        question: 'Apa fungsi return pada function yang menghasilkan int?',
        options: [
          'Mengirimkan nilai hasil kepada pemanggil',
          'Mengulang function selamanya',
          'Menghapus parameter',
          'Mengubah function menjadi class',
        ],
        answer: 0,
        explanation: 'return memberikan nilai yang dihitung function kepada bagian program yang memanggilnya.',
      ),
      PracticeQuestion(
        question: 'Pada int tambah(int a, int b), a dan b disebut...',
        options: ['Parameter', 'Output layar', 'Class', 'Operator'],
        answer: 0,
        explanation: 'Parameter adalah variabel masukan yang didefinisikan pada function.',
      ),
      PracticeQuestion(
        question: 'Manfaat utama membuat function untuk tugas yang dipakai berulang adalah...',
        options: [
          'Mengurangi pengulangan kode dan membuat program lebih terstruktur',
          'Menghilangkan kebutuhan input',
          'Membuat semua data menjadi global',
          'Mengubah semua nilai menjadi String',
        ],
        answer: 0,
        explanation: 'Function dapat dipanggil kembali sehingga langkah yang sama tidak perlu ditulis berulang.',
      ),
    ],
    '08': [
      PracticeQuestion(
        question: 'Metode trim() pada String digunakan untuk...',
        options: [
          'Menghapus spasi di awal dan akhir teks',
          'Membalik seluruh huruf',
          'Mengubah teks menjadi angka',
          'Menghitung jumlah List',
        ],
        answer: 0,
        explanation: 'trim() menghapus whitespace di awal dan akhir String, tetapi tidak menghapus spasi di tengah.',
      ),
      PracticeQuestion(
        question: 'Jika nama berisi "Alya", hasil interpolasi "Halo, \$nama" adalah...',
        options: ['Halo, nama', 'Halo, Alya', 'Alya, Halo', 'Halo, \$nama'],
        answer: 1,
        explanation: 'Interpolasi \$nama menyisipkan nilai variabel nama ke dalam String.',
      ),
      PracticeQuestion(
        question: 'Properti untuk mengetahui jumlah karakter dalam String pesan adalah...',
        options: ['pesan.length', 'pesan.count()', 'pesan.size', 'pesan.total'],
        answer: 0,
        explanation:
            'Properti length memberikan jumlah unit karakter pada String.',
      ),
    ],
    '09': [
      PracticeQuestion(
        question: 'Perintah yang menampilkan teks ke console adalah...',
        options: ['print()', 'readLineSync()', 'int.parse()', 'trim()'],
        answer: 0,
        explanation: 'print() mengirimkan teks atau nilai ke keluaran console.',
      ),
      PracticeQuestion(
        question: 'stdin.readLineSync() biasanya digunakan untuk...',
        options: [
          'Membaca masukan teks dari console',
          'Menampilkan gambar',
          'Menghapus variabel',
          'Membuat class',
        ],
        answer: 0,
        explanation: 'readLineSync() membaca satu baris input pengguna dan hasilnya bertipe String yang mungkin null.',
      ),
      PracticeQuestion(
        question: 'Masukan "24" perlu diubah menjadi angka bulat sebelum dijumlahkan. Fungsi yang tepat adalah...',
        options: ['int.parse()', 'trim()', 'toUpperCase()', 'print()'],
        answer: 0,
        explanation: 'int.parse() mengubah teks angka yang valid menjadi nilai bertipe int.',
      ),
    ],
    '10': [
      PracticeQuestion(
        question: 'Kurung tutup yang hilang sehingga kode gagal dikompilasi termasuk...',
        options: ['Syntax error', 'Logic error', 'Output', 'Loop'],
        answer: 0,
        explanation: 'Syntax error terjadi saat penulisan kode tidak mengikuti aturan bahasa pemrograman.',
      ),
      PracticeQuestion(
        question: 'Program berjalan tanpa pesan error tetapi menghitung rata-rata dengan pembagi yang salah. Ini termasuk...',
        options: [
          'Logic error',
          'Syntax error',
          'Input yang benar',
          'Class error',
        ],
        answer: 0,
        explanation: 'Logic error membuat program memberikan hasil yang keliru walaupun program tetap berjalan.',
      ),
      PracticeQuestion(
        question:
            'Mengapa program perlu diuji dengan nilai kosong dan nilai batas?',
        options: [
          'Untuk menemukan kasus yang belum ditangani',
          'Agar kode lebih panjang',
          'Supaya hasil selalu 100',
          'Untuk mengganti semua tipe data',
        ],
        answer: 0,
        explanation: 'Kasus batas membantu menemukan kesalahan yang tidak tampak pada data normal.',
      ),
    ],
    '11': [
      PracticeQuestion(
        question: 'Dalam OOP, class paling tepat dipahami sebagai...',
        options: [
          'Cetak biru untuk membuat objek',
          'Nilai yang hanya berisi angka',
          'Perintah untuk mengulang kode',
          'Pesan kesalahan program',
        ],
        answer: 0,
        explanation:
            'Class mendefinisikan data dan perilaku yang dapat dimiliki objek.',
      ),
      PracticeQuestion(
        question: 'Data nama dan kelas yang disimpan pada sebuah objek siswa disebut...',
        options: [
          'Field atau properti',
          'Operator logika',
          'Perulangan',
          'Input console',
        ],
        answer: 0,
        explanation: 'Field atau properti menyimpan keadaan/data milik objek.',
      ),
      PracticeQuestion(
        question: 'Perilaku seperti tampilkanIdentitas() yang dimiliki class disebut...',
        options: ['Method', 'Tipe literal', 'Indeks', 'Flowchart'],
        answer: 0,
        explanation: 'Method adalah function yang didefinisikan sebagai bagian dari class.',
      ),
    ],
    '12': [
      PracticeQuestion(
        question: 'Saat mendapat studi kasus peminjaman buku, langkah awal yang tepat adalah...',
        options: [
          'Menentukan kebutuhan dan data yang perlu dicatat',
          'Langsung menulis semua kode',
          'Menghapus data pengguna',
          'Memilih warna tampilan',
        ],
        answer: 0,
        explanation: 'Memahami kebutuhan membantu menentukan input, proses, output, dan aturan program.',
      ),
      PracticeQuestion(
        question:
            'Mengapa studi kasus perlu dibagi menjadi beberapa langkah kecil?',
        options: [
          'Agar setiap bagian lebih mudah dirancang dan diuji',
          'Agar jumlah variabel selalu bertambah',
          'Supaya algoritma tidak memiliki output',
          'Untuk menghindari penggunaan kondisi',
        ],
        answer: 0,
        explanation: 'Memecah masalah membuat alur lebih mudah dipahami, dibuat, dan diperiksa.',
      ),
      PracticeQuestion(
        question: 'Untuk mengecek apakah sistem nilai tepat pada batas kelulusan, data yang sebaiknya diuji antara lain...',
        options: [
          '74, 75, dan 76',
          'Hanya 100',
          'Hanya nilai negatif',
          'Nama siswa saja',
        ],
        answer: 0,
        explanation: 'Nilai sebelum, tepat pada, dan sesudah batas membantu menguji percabangan secara menyeluruh.',
      ),
    ],
  };

  static final Map<String, List<PracticeQuestion>> questionBank =
      Map.unmodifiable({
        for (final entry in _starterQuestionBank.entries)
          entry.key: List<PracticeQuestion>.unmodifiable([
            ...entry.value,
            ..._additionalQuestionBank[entry.key]!,
          ]),
      });

  static List<PracticeQuestion> questionsFor(String materialNumber) {
    final questions = questionBank[materialNumber];
    if (questions == null) {
      throw ArgumentError.value(materialNumber, 'materialNumber');
    }
    return questions;
  }

  @override
  State<MaterialPracticeScreen> createState() => _MaterialPracticeScreenState();
}

class _MaterialPracticeScreenState extends State<MaterialPracticeScreen> {
  late final List<PracticeQuestion> _questions;
  late final List<int?> _answers;
  int _currentQuestion = 0;
  bool _isChecked = false;
  bool _isSaving = false;
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    _questions = MaterialPracticeScreen.questionsFor(
      widget.material['number'] as String,
    );
    _answers = List<int?>.filled(_questions.length, null);
  }

  int get _correctAnswers => List.generate(
    _questions.length,
    (index) => _answers[index] == _questions[index].answer ? 1 : 0,
  ).fold(0, (total, correct) => total + correct);

  int get _score => ((_correctAnswers / _questions.length) * 100).round();

  String get _feedback {
    if (_score >= 80) {
      return 'Bagus! Kompetensi materi ini sudah tercapai. Materi ditandai selesai.';
    }
    if (_score >= 50) {
      return 'Cukup baik. Tinjau kembali konsep yang belum tepat, lalu coba lagi.';
    }
    return 'Ayo pelajari kembali rangkuman dan contoh kode sebelum mengulang latihan.';
  }

  void _checkAnswer() {
    if (_answers[_currentQuestion] == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih jawaban sebelum memeriksa.')),
      );
      return;
    }
    setState(() => _isChecked = true);
  }

  void _nextQuestion() {
    setState(() {
      _currentQuestion++;
      _isChecked = false;
    });
  }

  Future<void> _saveResult() async {
    if (_isSaving || _isSaved) {
      return;
    }
    setState(() => _isSaving = true);
    try {
      await LearningStore.savePracticeResult(
        materialNumber: widget.material['number'] as String,
        materialTitle: widget.material['title'] as String,
        score: _score,
        correctAnswers: _correctAnswers,
        totalQuestions: _questions.length,
      );
      if (mounted) {
        setState(() {
          _isSaving = false;
          _isSaved = true;
        });
      }
    } catch (error) {
      if (!mounted) {
        return;
      }
      setState(() => _isSaving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Hasil latihan tidak berhasil disimpan: $error'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentQuestion];
    final selectedAnswer = _answers[_currentQuestion];
    final isCorrect = selectedAnswer == question.answer;
    final isLastQuestion = _currentQuestion == _questions.length - 1;

    return Scaffold(
      appBar: AppBar(title: Text('Latihan ${widget.material['title']}')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              LinearProgressIndicator(
                value: (_currentQuestion + 1) / _questions.length,
                minHeight: 6,
                backgroundColor: AppColors.primaryLight,
                color: AppColors.primary,
              ),
              SizedBox(height: 18),
              Text(
                'Soal ${_currentQuestion + 1} dari ${_questions.length}',
                style: TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 18),
              Text(
                question.question,
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 20),
              ...List.generate(question.options.length, (index) {
                final isSelected = selectedAnswer == index;
                final isAnswer = question.answer == index;
                final color = !_isChecked
                    ? (isSelected ? AppColors.primary : AppColors.border)
                    : isAnswer
                    ? AppColors.success
                    : isSelected
                    ? AppColors.error
                    : AppColors.border;

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: _isChecked
                        ? null
                        : () {
                            unawaited(
                              CodifySettingsController.instance.playClick(),
                            );
                            setState(() => _answers[_currentQuestion] = index);
                          },
                    child: AnimatedContainer(
                      duration: Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primaryLight
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: color,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Text(
                        question.options[index],
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ),
                );
              }),
              if (_isChecked) ...[
                const SizedBox(height: 8),
                AnimatedSwitcher(
                  duration: Duration(milliseconds: 240),
                  switchInCurve: Curves.easeOutBack,
                  child: Container(
                    key: ValueKey('answer-feedback-$isCorrect'),
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isCorrect
                          ? AppColors.success.withValues(alpha: 0.1)
                          : AppColors.warning.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          isCorrect ? 'Jawaban benar!' : 'Belum tepat',
                          style: TextStyle(
                            color: isCorrect
                                ? AppColors.success
                                : AppColors.warning,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          question.explanation,
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 24),
              if (_isSaved) ...[
                Text(
                  'Nilai latihan: $_score/100',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _feedback,
                  style: TextStyle(color: AppColors.textSecondary, height: 1.5),
                ),
                const SizedBox(height: 20),
                CodifyButton(
                  text: 'Kembali ke Materi',
                  onPressed: () => Navigator.pop(context),
                ),
              ] else if (!_isChecked) ...[
                CodifyButton(text: 'Periksa Jawaban', onPressed: _checkAnswer),
              ] else if (!isLastQuestion) ...[
                CodifyButton(text: 'Soal Berikutnya', onPressed: _nextQuestion),
              ] else ...[
                Text(
                  'Nilai latihan: $_score/100',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _feedback,
                  style: TextStyle(color: AppColors.textSecondary, height: 1.5),
                ),
                const SizedBox(height: 20),
                CodifyButton(
                  text: _isSaving ? 'Menyimpan...' : 'Simpan Hasil Latihan',
                  isLoading: _isSaving,
                  onPressed: _saveResult,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
