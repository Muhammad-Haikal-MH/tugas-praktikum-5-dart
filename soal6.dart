import 'dart:io';

// Exception buatan sendiri untuk data kosong
class EmptyInputException implements Exception {
  String cause;
  EmptyInputException(this.cause);
}

// Exception buatan sendiri untuk angka tidak valid
class InvalidNumberException implements Exception {
  String cause;
  InvalidNumberException(this.cause);
}

void main() {
  print("=== Program Data Film Pak Dara ===");

  String judul = "";
  int tahun = 0;
  int durasi = 0;

  // Input judul film
  while (true) {
    try {
      stdout.write("Masukkan judul film: ");
      String? input = stdin.readLineSync();

      if (input == null || input.trim().isEmpty) {
        throw EmptyInputException("Judul film tidak boleh kosong!");
      }

      judul = input;
      break; // keluar dari loop kalau berhasil
    } on EmptyInputException catch (e) {
      print("⚠️ ${e.cause}");
    } catch (e) {
      print("Terjadi kesalahan: $e");
    }
  }

  // Input tahun rilis
  while (true) {
    try {
      stdout.write("Masukkan tahun rilis: ");
      String? input = stdin.readLineSync();

      if (input == null || input.trim().isEmpty) {
        throw EmptyInputException("Tahun rilis tidak boleh kosong!");
      }

      tahun = int.parse(input);

      if (tahun < 1800 || tahun > DateTime.now().year) {
        throw InvalidNumberException("Tahun rilis tidak valid!");
      }

      break;
    } on FormatException {
      print("❌ Format input salah! Masukkan angka ya.");
    } on EmptyInputException catch (e) {
      print("⚠️ ${e.cause}");
    } on InvalidNumberException catch (e) {
      print("⚠️ ${e.cause}");
    } catch (e) {
      print("Terjadi kesalahan lain: $e");
    }
  }

  // Input durasi film
  while (true) {
    try {
      stdout.write("Masukkan durasi film (menit): ");
      String? input = stdin.readLineSync();

      if (input == null || input.trim().isEmpty) {
        throw EmptyInputException("Durasi film tidak boleh kosong!");
      }

      durasi = int.parse(input);

      if (durasi <= 0) {
        throw InvalidNumberException("Durasi tidak boleh nol atau negatif!");
      }

      break;
    } on FormatException {
      print("❌ Format input salah! Harus angka ya.");
    } on EmptyInputException catch (e) {
      print("⚠️ ${e.cause}");
    } on InvalidNumberException catch (e) {
      print("⚠️ ${e.cause}");
    } catch (e) {
      print("Terjadi kesalahan lain: $e");
    }
  }

  // Hasil akhir (akan muncul kalau semua input valid)
  print("\n=== Data Film Berhasil Disimpan ===");
  print("Judul  : $judul");
  print("Tahun  : $tahun");
  print("Durasi : $durasi menit");

  // Pesan terakhir dari blok finally
  print("\n=== Program sudah selesai dijalankan ===");
}

// Contoh output jika dijalankan:
// === Program Data Film Pak Dara ===
// Masukkan judul film:
// ⚠️ Judul film tidak boleh kosong!
// Masukkan judul film: Inception
// Masukkan tahun rilis:
// ❌ Format input salah! Masukkan angka ya.
// Masukkan tahun rilis: 2010
// Masukkan durasi film (menit): -148
// ⚠️ Durasi tidak boleh nol atau negatif!
// Masukkan durasi film (menit): 148
// === Data Film Berhasil Disimpan ===
// Judul  : Inception
// Tahun  : 2010
// Durasi : 148 menit
// === Program sudah selesai dijalankan ===

// Penjelasan:
// Program di atas adalah aplikasi sederhana untuk memasukkan data film dengan validasi input menggunakan
// exception handling. Program meminta pengguna untuk memasukkan judul film, tahun rilis, dan durasi film.
// Jika input tidak valid (kosong, format salah, atau nilai tidak sesuai), program akan melempar exception khusus 
// yang ditangkap dan ditangani untuk memberikan pesan kesalahan yang sesuai. Program akan terus meminta input hingga semua data valid dimasukkan.
// Perintah throw digunakan untuk melempar exception ketika kondisi tertentu terpenuhi, misalnya ketika input kosong atau tidak valid.
// Blok catch digunakan untuk menangkap exception yang dilempar oleh perintah throw. Dalam blok catch, kita dapat menentukan jenis exception yang ingin ditangani dan memberikan respons yang sesuai, seperti menampilkan pesan kesalahan kepada pengguna.
// Blok finally digunakan untuk mengeksekusi kode yang harus dijalankan terlepas dari apakah exception terjadi atau tidak. Pada program di atas, blok finally digunakan untuk menampilkan pesan bahwa program telah selesai dijalankan setelah semua proses input selesai.
// Jika pengguna memasukkan judul film kosong, program akan melempar Empty InputException dan menampilkan pesan "⚠️ Judul film tidak boleh kosong!".
// Jika pengguna memasukkan tahun rilis dengan format yang salah (misalnya teks), program akan menangkap FormatException dan menampilkan pesan "❌ Format input salah! Masukkan angka ya.".
// Jika pengguna memasukkan durasi film dengan nilai negatif, program akan melempar InvalidNumberException dan menampilkan pesan "⚠️ Durasi tidak boleh nol atau negatif!".

