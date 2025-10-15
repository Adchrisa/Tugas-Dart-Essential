import 'dart:io';
import 'dart:async';

void main() async {
  print('--------------------------------');
  await question_1();
  print('--------------------------------');
  await question_2();
  print('--------------------------------');
  await question_3();
  print('--------------------------------');
}

Future<void> question_1() async {
  print('Soal No.1 - Data Diri Mahasiswa');
  stdout.write('Nama: ');
  String? nama = stdin.readLineSync();
  stdout.write('NIM: ');
  String? nim = stdin.readLineSync();
  stdout.write('Program Studi: ');
  String? prodi = stdin.readLineSync();

  print('\nData diri berhasil disimpan.');
  print('Sedang memproses data...');
  await Future.delayed(Duration(seconds: 2));
  print('\n=== DATA DIRI ===');
  print('Nama   : $nama');
  print('NIM    : $nim');
  print('Prodi  : $prodi');
}

Future<void> question_2() async {
  print('Soal No.2 - Daftar Mata Kuliah dan Harapan Nilai');

  List<String> mataKuliah = [
    'Pemrograman Mobile 2',
    'Pemrograman Web',
    'Keamanan Informasi',
    'Keamanan Jaringan',
    'Bahasa Indonesia',
    'Sistem Informasi Enterprise',
    'Sistem Mikroprosessor'
  ];

  print('\n=== DAFTAR MATA KULIAH ===');
  for (int i = 0; i < mataKuliah.length; i++) {
    print('${i + 1}. ${mataKuliah[i]}');
  }

  Map<String, String> harapanNilai = {};
  print('\nMasukkan harapan nilai Anda untuk setiap mata kuliah:');
  for (var mk in mataKuliah) {
    stdout.write('- $mk: ');
    String? nilai = stdin.readLineSync();
    harapanNilai[mk] = nilai ?? '-';
  }

  print('\n=== HARAPAN NILAI ANDA ===');
  harapanNilai.forEach((mk, nilai) {
    print('• $mk => $nilai');
  });

  print('\nData nilai sedang diproses...');
  await Future.delayed(Duration(seconds: 2));
  print('Data nilai berhasil disimpan!');
}

Future<void> question_3() async {
  print('Soal No.3 - Kata Motivasi');
  print('Mengambil kata motivasi...');
  String motivasi = await getMotivasi();
  print('\n=== KATA MOTIVASI ===');
  print('"$motivasi"');
  print('\n=== Program Selesai ===');
}

Future<String> getMotivasi() async {
  await Future.delayed(Duration(seconds: 3));
  return 'Tetap semangat walaupun laptop tidak mendukung!';
}
