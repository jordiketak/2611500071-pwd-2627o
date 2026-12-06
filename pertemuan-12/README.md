# pertemuan 12

pada P12, yang saya lakukan adalah:

1. menyalin artefak pertemuan 11 ke pertemuan 12 sebagai baseline, lalu menguji http://localhost/pwd/2611500071-pwd-2627o/pertemuan-12/ hasilnya sama seperti P11 (profil, navigasi, form kontak, dan data kontak tampil).
2. menjalankan Laragon Start All, Apache dan MySQL started.
3. cek phpMyAdmin, database db_pwd_2611500071 dan tabel tbl_kontak_2611500071 ada, 9 kolom, id primary key auto_increment, data di Browse masih ada.
4. mengaktifkan session_start() di paling atas index.php sebelum require_once dan sebelum output HTML, hasilnya halaman tampil normal tanpa error.
5. menambah pengecekan $_SERVER["REQUEST_METHOD"] === "POST" supaya kode pemrosesan form hanya jalan pas form dikirim. diuji: buka halaman biasa (GET) tidak ada proses, klik Kirim baru diproses POST.
6. mengambil data form dari $_POST (nama, email, semester, tanggal, jenis_pesan, prodi, pesan) pakai is_string dan trim supaya spasi di awal dan akhir hilang. halaman tidak error setelah ditambah.
7. menambah validasi sisi peladen: nama 3-50 karakter, email filter_var, semester 1-14, tanggal (format YYYY-MM-DD + checkdate), jenis pesan (pertanyaan/saran), prodi (SI/TI), pesan wajib dan maks 300 karakter. kalau salah, pesan masuk ke larik $errors.
8. mengolah checkbox minat: $_POST["minat"] dicek is_array, tiap nilai harus HTML atau CSS, ditampung di $minatValid, minimal satu harus dipilih, lalu digabung implode jadi "HTML, CSS" untuk disimpan ke kolom minat.