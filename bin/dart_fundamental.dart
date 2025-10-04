import 'dart:io';

double _bacaAngka(String label) {
  while (true) {
    stdout.write('$label: ');
    final input = stdin.readLineSync();
    if (input == null) continue;
    final angka = double.tryParse(input.trim());
    if (angka != null) return angka;
    print('❌ Input tidak valid, coba lagi.');
  }
}

void main() {
  while (true) {
    print('\n=== Kalkulator Sederhana ===');
    print('1) Tambah');
    print('2) Kurang');
    print('3) Kali');
    print('4) Bagi');
    print('5) Keluar');
    stdout.write('Pilih (1-5): ');
    final pilihan = stdin.readLineSync()?.trim();

    if (pilihan == '5') {
      print('👋 Bye!');
      break;
    }

    final a = _bacaAngka('Masukkan angka pertama');
    final b = _bacaAngka('Masukkan angka kedua');

    switch (pilihan) {
      case '1':
        print('Hasil: ${a + b}');
        break;
      case '2':
        print('Hasil: ${a - b}');
        break;
      case '3':
        print('Hasil: ${a * b}');
        break;
      case '4':
        if (b == 0) {
          print('❌ Tidak bisa dibagi 0');
        } else {
          print('Hasil: ${a / b}');
        }
        break;
      default:
        print('❌ Pilihan tidak valid.');
    }
  }
}
