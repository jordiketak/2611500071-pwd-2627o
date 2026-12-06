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
9. menambahkan proses penyimpanan data menggunakan MySQLi Prepared Statement. Kueri INSERT menggunakan 8 parameter (?) untuk menyimpan nama, email, semester, tanggal, jenis pesan, minat, prodi, dan pesan ke tabel tbl_kontak_2611500071.
10. menerapkan pola Post/Redirect/Get (PRG) dengan mengarahkan browser kembali ke index.php#contact setelah form dikirim. pesan keberhasilan atau kesalahan disimpan sementara menggunakan session (flash message).
11. menguji pengiriman formulir menggunakan data valid. hasilnya, muncul pesan "Data berhasil disimpan ke database." dan data berhasil ditampilkan pada bagian Data Kontak dari Basis Data serta terlihat di phpMyAdmin pada tabel tbl_kontak_2611500071.
9. menambahkan kode untuk menyimpan data formulir ke database menggunakan MySQLi Prepared Statement. Data yang disimpan terdiri dari nama, email, semester, tanggal, jenis pesan, minat, prodi, dan pesan.
10. menggunakan mysqli_stmt_bind_param() untuk memasukkan data ke parameter query, lalu menjalankannya dengan mysqli_stmt_execute(). Setelah selesai, statement ditutup menggunakan mysqli_stmt_close().
11. menambahkan proses redirect setelah form dikirim agar halaman kembali ke index.php#contact. Pesan berhasil atau gagal disimpan sementara menggunakan session.
12. mencoba mengirim formulir dengan data yang benar. Hasilnya muncul pesan "Data berhasil disimpan ke database." dan data yang dikirim tampil di bagian Data Kontak dari Basis Data.
13. mengecek kembali data melalui phpMyAdmin pada database db_pwd_2611500071, tabel tbl_kontak_2611500071. Hasilnya data yang dikirim sudah masuk dan terlihat pada bagian Browse.
14. menambahkan session untuk menyimpan data formulir sebelumnya jika terjadi kesalahan validasi, sehingga data yang sudah diisi tidak hilang setelah halaman dimuat kembali.
15. menyelesaikan penambahan validasi form, proses penyimpanan ke database, dan redirect setelah formulir dikirim pada pertemuan 12.16.
16. mencoba mengirim formulir dengan nama kurang dari 3 karakter. Hasilnya muncul pesan "Nama lengkap harus diisi 3 sampai 50 karakter." sehingga validasi nama berhasil berjalan.
17. mencoba mengirim formulir menggunakan alamat email yang tidak sesuai format. Hasilnya muncul pesan "Masukkan alamat email yang valid." sehingga validasi email berhasil berjalan.
18. mencoba mengisi semester dengan angka 20. Hasilnya sistem menolak karena semester hanya boleh diisi dari angka 1 sampai 14.