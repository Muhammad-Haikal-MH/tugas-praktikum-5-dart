import 'dart:io';

void main() {
  print("=== Program Login Sederhana ===");

  try {
    stdout.write("Masukkan username: ");
    String username = stdin.readLineSync() ?? "";

    stdout.write("Masukkan password: ");
    String password = stdin.readLineSync() ?? "";

    // Validasi karakter (tidak boleh ada tanda baca atau spasi)
    if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(username) ||
        !RegExp(r'^[a-zA-Z0-9]+$').hasMatch(password)) {
      throw FormatException("Karakter tidak valid pada username/password!");
    }

    // Simulasi login benar
    if (username == "admin" && password == "12345") {
      print("Login berhasil! Selamat datang, $username!");
    } else {
      throw Exception("Login Failed, Username/Password Salah");
    }

  } on FormatException catch (e) {
    print("Login Failed, Username/Password Salah (${e.message})");
  } catch (e) {
    print("Login Failed, Username/Password Salah");
  } finally {
    print("=== Program Selesai ===");
  }
}

// Exception handling diperlukan agar program tidak langsung berhenti ketika terjadi kesalahan (seperti karakter tidak valid atau login gagal), melainkan bisa menampilkan pesan yang informatif kepada pengguna
// Waktu yang tepat menggunakan exception handling adalah saat kita ingin menangani kemungkinan error runtime — misalnya input pengguna yang salah, koneksi gagal, file tidak ditemukan, atau operasi matematika yang tidak valid — supaya program tetap berjalan dengan aman dan tidak crash.
