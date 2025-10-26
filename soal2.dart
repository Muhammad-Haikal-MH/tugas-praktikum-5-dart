void main() {
 print("\n******** PROGRAM DENGAN EXCEPTION HANDLING********\n");

 try {
 int hasil = 9 ~/ 3;
 print("Hasil pembagian = $hasil");
 print("Pernyataan dalam blok try setelah bebas dari exception.");
 } catch (e) {
 print("Exception tertangkap: $e");
 print("Exception terjadi karena pembagian dengan nol.");
 }
 print("\nPernyataan di luar blok try-catch.");
}

// Output:
// ******** PROGRAM DENGAN EXCEPTION HANDLING********
// Exception tertangkap: IntegerDivisionByZeroException
// Exception terjadi karena pembagian dengan nol.
// Pernyataan di luar blok try-catch.
// b. kode tersebut tidak menghasilkan exception yang tidak tertangani karena sudah ada mekanisme penanganan exception menggunakan blok try-catch.
// c. mengubah pembagian dari 9 ~/ 0 menjadi 9 ~/ 3 sehingga tidak terjadi pembagian dengan nol dan tidak menghasilkan exception.

