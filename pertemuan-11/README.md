# pertemuan 11

pada P11, yang saya lakukan adalah:

1. menyalin artefak pertemuan 10, sebagai baseline pertemuan 11 dan menguji tampilan  http://localhost/pwd/2611500071-pwd-2627o/pertemuan-11/ dimana hasilnya masih sama dengan bahan artefak pertemuan 10.
2. menyiapkan direktori pertemuan 11 dan menjalankan Apache serta MySQL lewat Laragon, dimana file sudah lengkap dan halaman P11 bisa dibuka di browser.
3. memeriksa database db_pwd_2611500071 dan tabel tbl_kontak_2611500071 di phpMyAdmin, dimana tabel memiliki 9 kolom (id, nama, email, semester, tanggal, jenis_pesan, minat, prodi, pesan) dan datanya bisa ditampilkan.
4. membuat berkas koneksi.php di folder pertemuan-11, sejajar dengan index.php.
5. menentukan parameter koneksi di koneksi.php, yaitu host localhost, username root, password kosong, dan database db_pwd_2611500071.
6. menambahkan mysqli_report(MYSQLI_REPORT_OFF) supaya kegagalan koneksi bisa saya periksa sendiri dengan if.
7. membuat koneksi PHP ke MySQL menggunakan mysqli_connect() dan menambahkan pengecekan, jika koneksi gagal muncul pesan "Koneksi ke basis data gagal."
8. menguji koneksi dengan file sementara uji_koneksi.php, hasilnya muncul "Koneksi ke basis data berhasil." Setelah itu file ujinya saya hapus.
9. menguji koneksi gagal dengan mengganti database menjadi db_tidak_tersedia, hasilnya muncul "Koneksi ke basis data gagal." Setelah nama database dikembalikan, pesan gagal sudah hilang.
10. memeriksa kembali hasil tahap koneksi, koneksi.php memakai MySQLi dengan nama database yang benar, uji berhasil dan uji gagal sudah dilakukan, dan file uji_koneksi.php sudah dihapus.
11. menyiapkan pemuatan koneksi.php menggunakan require_once(), file koneksi.php sudah satu folder dengan index.php.
12. memuat koneksi.php di index.php menggunakan require_once() setelah fungsi.php.
13. memeriksa alur koneksi, koneksi.php dimuat di bagian atas index.php sehingga koneksi dijalankan lebih dulu. Jika gagal proses berhenti lewat die(), jika berhasil index.php dilanjutkan.
14. menguji halaman utama P11 di localhost, halaman bisa dibuka tanpa pesan koneksi gagal.
15. mendokumentasikan hasil integrasi, index.php sudah memuat koneksi.php dengan require_once() dan halaman utama bisa diakses. Tidak ada error saat pengujian integrasi.
16. menentukan kueri SELECT * FROM tbl_kontak_2611500071 di index.php untuk mengambil semua data kontak.
17. menjalankan kueri SELECT menggunakan mysqli_query() dan menyimpan hasilnya di variabel $hasil.
18. menambahkan pengecekan kueri dan mengujinya dengan nama tabel yang salah, muncul "Kueri SELECT gagal dijalankan." Setelah nama tabel dikembalikan, halaman normal lagi.
19. mengambil hasil kueri menggunakan mysqli_fetch_assoc() dengan perulangan while, lalu menyimpannya ke array $dataKontak.
20. memeriksa hasil pengambilan data dengan var_dump(), muncul 1 data kontak dengan 9 kolom sesuai tabel. Setelah itu kode pengujiannya saya hapus.
21. menampilkan data kontak dari database menggunakan foreach, bersihkan(), dan nl2br(). Saat ada data, datanya tampil. Saat tabel dikosongkan muncul "Belum ada data kontak yang tersimpan." Setelah itu datanya saya isi lagi.
22. mengekspor database db_pwd_2611500071 lewat phpMyAdmin (Quick, SQL) ke folder pertemuan-11, file berisi struktur tabel dan data kontak.