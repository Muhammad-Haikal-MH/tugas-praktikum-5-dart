class CreateExceptionHandling implements Exception {
 final String pesan;
 final int? bilangan;
 CreateExceptionHandling(this.pesan, [this.bilangan]);
 @override
 String toString() {
 return "Exception: $pesan, Bilangan = ${bilangan ?? 'null'}";
 }
}
class TryExceptionHandling {
 static int hitungFaktorial(int n) {
 if (n < 0) {
 throw CreateExceptionHandling("Bilangan tidak boleh negatif", n);
 }
 int hasil = 1;
 for (int i = n; i >= 1; i--) {
 hasil *= i;
 }
 return hasil;
 }
}
void main() {
 print("\n******** MEMBUAT CLASS EXCEPTION SENDIRI ********\n");
 try {
 print("Pada saat menghitung 5!");
 print("Hasil = ${TryExceptionHandling.hitungFaktorial(5)}");
 print("\nPada saat menghitung -5!");
 print("Hasil = ${TryExceptionHandling.hitungFaktorial(-5)}");
 } catch (e, s) {
 print("Terjadi Exception: $e");
 print("Detail Stack Trace:\n$s");
 }
}

//a. 
// ******** MEMBUAT CLASS EXCEPTION SENDIRI ********

// Pada saat menghitung 5!
// Hasil = 120

// Pada saat menghitung -5!
// Terjadi Exception: Exception: Bilangan tidak boleh negatif, Bilangan = -5
// Detail Stack Trace:
// #0      TryExceptionHandling.hitungFaktorial (file:///C:/Users/user/OneDrive%20-%20Telkom%20University/Documents/Perkuliahan/0-AGENDA%20PERKULIAHAN/Semester%203/2025-3%20Dasar%20Pemrograman%20Perangkat%20Bergerak/Tugas%20Praktikum%205/nomor5.dart:13:2)
// nomor5.dart:13
// #1      main (file:///C:/Users/user/OneDrive%20-%20Telkom%20University/Documents/Perkuliahan/0-AGENDA%20PERKULIAHAN/Semester%203/2025-3%20Dasar%20Pemrograman%20Perangkat%20Bergerak/Tugas%20Praktikum%205/nomor5.dart:28:40)
// nomor5.dart:28
// #2      _delayEntrypointInvocation.<anonymous closure> (dart:isolate-patch/isolate_patch.dart:314:19)
// #3      _RawReceivePort._handleMessage (dart:isolate-patch/isolate_patch.dart:193:12)

// b. Program ini mendefinisikan sebuah class exception bernama CreateExceptionHandling yang digunakan untuk menangkap kondisi error khusus, yaitu ketika menghitung faktorial dari bilangan negatif.
// Fungsi hitungFaktorial dalam class TryExceptionHandling akan melempar exception jika inputnya negatif. Dalam fungsi main, program mencoba menghitung faktorial dari 5 (berhasil) dan -5 (gagal). Ketika menghitung -5, exception ditangkap oleh blok catch yang mencetak pesan error dan detail stack trace, memberikan informasi tentang lokasi kesalahan dalam kode.
// c. Perintah catch (e, s) digunakan untuk menangkap exception yang terjadi dalam blok try. Di sini, 'e' mewakili objek exception yang dilempar, sedangkan 's' adalah objek StackTrace yang memberikan informasi tentang jejak tumpukan (stack trace) pada saat exception terjadi. 
// Fungsi s.toString() mengonversi objek StackTrace menjadi string yang dapat dibaca, yang berisi informasi rinci tentang urutan panggilan fungsi yang menyebabkan exception. Ini sangat berguna untuk debugging, karena membantu pengembang melacak asal-usul kesalahan dalam kode mereka.
