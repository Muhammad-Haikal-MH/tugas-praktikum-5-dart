void main() {
 print("\n******** MENGGUNAKAN MULTIPLE CATCH ********\n");
  try {
    int angka = int.parse("abc");
  List<int> array = List.filled(-1, 0);
  array[8] = 13; // penyebab exception (indeks ke-9 tidak ada, hanya 0–8)
  print("Elemen array indeks ke-8 adalah ${array[8]}");
  print("Pernyataan dalam blok try setelah bebas dari exception.");

  } on RangeError catch (e) {
  print("RangeError: Anda mengakses array di luar indeks yang dideklarasikan.");
  print("Detail error: $e");

  } on ArgumentError catch (e) {
  print("ArgumentError: Anda membuat array dengan ukuran yang salah.");
  print("Detail error: $e");

  } catch (e) {
  print("Exception umum: ${e.runtimeType} → $e"); 
  }

  print("\nPernyataan di luar blok try-catch.");
  }

  // output:
    // a. ******** MENGGUNAKAN MULTIPLE CATCH ********
    // RangeError: Anda mengakses array di luar indeks yang dideklarasikan.
    // Detail error: RangeError (index): Invalid value: Not in range 0..8, inclusive: 9

// b.program ini menjalankan multiple catch untuk menangani berbagai jenis exception yang mungkin terjadi saat mengakses elemen array di luar indeks yang valid.

// c.agar tidak exception dan pernyataan terakhir tetap dijalankan, kita harus memastikan bahwa kita mengakses indeks yang valid dalam array. Misalnya, mengubah baris
// array[9] = 13; menjadi array[8] = 13; sehingga tidak terjadi exception.

// d. cara agar ditangkap oleh catch ArgumentError adalah dengan mengubah inisialisasi array menjadi
// List<int> array = List.filled(-1, 0); sehingga akan menghasilkan ArgumentError karena ukuran array tidak valid (negatif).

// e. agar ditangkap oleh catch umum, kita bisa memicu exception lain yang tidak spesifik, misalnya dengan mencoba mengurai string yang bukan angka menjadi integer menggunakan int.parse("abc"); sehingga akan menghasilkan FormatException yang tidak ditangani oleh catch sebelumnya dan akan ditangkap oleh catch umum.
// f. ya, karena bersifat umum, catch terakhir akan menangkap semua jenis exception yang tidak ditangani oleh blok on sebelumnya.
