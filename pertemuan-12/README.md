# pertemuan 12

pada P12, yang saya lakukan adalah:

1. menyalin artefak pertemuan 11 ke pertemuan 12 sebagai baseline, lalu menguji http://localhost/pwd/2611500071-pwd-2627o/pertemuan-12/ hasilnya sama seperti P11 (profil, navigasi, form kontak, dan data kontak tampil).
2. menjalankan Laragon Start All, Apache dan MySQL started.
3. cek phpMyAdmin, database db_pwd_2611500071 dan tabel tbl_kontak_2611500071 ada, 9 kolom, id primary key auto_increment, data di Browse masih ada.
4. mengaktifkan session_start() di paling atas index.php sebelum require_once dan sebelum output HTML, hasilnya halaman tampil normal tanpa error.
5. menambah pengecekan $_SERVER["REQUEST_METHOD"] === "POST" supaya kode pemrosesan form hanya jalan pas form dikirim. diuji: buka halaman biasa (GET) tidak ada proses, klik Kirim baru diproses POST.