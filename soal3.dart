void main() {
 print("\n******** MENGGUNAKAN BLOK TRY-CATCH-FINALLY********\n");

 try {
 int hasil = 9 ~/ 0;
 print("Hasil pembagian = $hasil");
 print("Pernyataan dalam blok try setelah bebas dari exception.");
 } catch (e) {
 print("Exception tertangkap: $e");
 print("Terjadi error karena pembagian dengan nol.");
 } finally {
 print("\nPernyataan dalam blok finally.");
 }
 print("\nPernyataan di luar blok try-catch-finally.");
}

// a.
// ******** MENGGUNAKAN BLOK TRY-CATCH-FINALLY********

// Exception tertangkap: IntegerDivisionByZeroException
// Terjadi error karena pembagian dengan nol.

// Pernyataan dalam blok finally.

// Pernyataan di luar blok try-catch-finally.

// b.  program ini merupakan contoh penggunaan blok try-catch-finally dalam menangani exception pada Dart. Program ini mencoba melakukan pembagian bilangan bulat dengan nol, yang akan menghasilkan exception. Blok catch menangkap exception tersebut dan menampilkan pesan error, sementara blok finally selalu dieksekusi terlepas dari apakah terjadi exception atau tidak.
// program ini menunjukkan bagaimana blok finally dapat digunakan untuk mengeksekusi kode yang harus dijalankan setelah blok try-catch, seperti menampilkan pesan tertentu.
