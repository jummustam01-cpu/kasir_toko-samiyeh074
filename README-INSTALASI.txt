TOKO MART - APLIKASI KASIR CODEIGNITER 3

PENTING:
Paket ini berisi aplikasi (application/), database, assets, index.php, dan .htaccess.
Folder inti framework CodeIgniter 3 (system/) harus berasal dari paket resmi CI 3.1.13.

LANGKAH:
1. Unduh CodeIgniter 3.1.13 dari https://codeigniter.com/userguide3/installation/downloads.html
2. Ekstrak paket CodeIgniter ke C:\xampp\htdocs\kasir_toko
3. Salin isi ZIP TOKO MART ini ke C:\xampp\htdocs\kasir_toko dan pilih Replace jika diminta.
   Jangan menghapus folder system/ dari CodeIgniter.
4. Pastikan hasil akhirnya memiliki folder system/, application/, assets/, database/, serta index.php.
5. Jalankan Apache dan MySQL di XAMPP.
6. Buka http://localhost/phpmyadmin, buat/import database dari database/db_kasir_toko.sql.
7. Pengaturan database default: localhost, user root, password kosong, db_kasir_toko.
8. Buka http://localhost/kasir_toko/

Jika folder project menggunakan nama selain kasir_toko, ubah base_url di application/config/config.php.
Untuk menghindari masalah rewrite, konfigurasi ini memakai index.php di URL. URL contoh:
http://localhost/kasir_toko/index.php/dashboard

FITUR:
- Dashboard ringkasan.
- CRUD produk: tambah, tampil, edit, hapus.
- CRUD kategori: tambah, tampil, edit, hapus.
- Transaksi multi-produk, validasi stok, pembayaran dan kembalian.
- Riwayat dan detail transaksi.
- Struktur MVC: Controller, Model, View.
- Bootstrap 5.

Catatan: Uji di XAMPP lokal sebelum demonstrasi. Gunakan data dummy. Sebutkan bantuan AI pada README/dokumentasi sesuai instruksi tugas.
