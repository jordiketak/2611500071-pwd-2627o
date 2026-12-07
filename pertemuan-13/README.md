# pertemuan 13

pada P13, yang saya lakukan adalah:

1. menyalin bahan artefak pertemuan 12 ke pertemuan 13 sebagai baseline, lalu menguji http://localhost/pwd/2611500071-pwd-2627o/pertemuan-13/ hasilnya sama seperti P12 (profil, form kontak, dan data kontak tampil).
2. menjalankan Laragon dengan klik Start All, hasilnya Apache dan MySQL sudah started.
3. cek phpMyAdmin, database db_pwd_2611500071 dan tabel tbl_kontak_2611500071 ada, 9 kolom, id primary key auto_increment, data di Browse masih ada.
4. menambahkan tautan Edit di tiap data kontak pada halaman READ, bentuknya index.php?id=<id>#contact, id diambil dari $data["id"] pakai bersihkan().
5. menguji tautan Edit: klik Edit pada data ID 2 URL jadi index.php?id=2#contact, lalu klik Edit pada data ID 3 URL jadi index.php?id=3#contact. nilai id di URL sesuai dengan ID data yang dipilih dan tampilan diarahkan ke bagian formulir Kontak. hasilnya berhasil.
6. menambahkan penerimaan parameter id lewat $_GET["id"] di index.php (isset, is_string, trim) dan validasi pakai filter_var FILTER_VALIDATE_INT dengan min_range 1. kalau id tidak valid, $pesanEdit diisi "ID data tidak valid." dan ditampilkan di bawah form Kontak pakai bersihkan().
7. menguji validasi id: id valid (klik Edit, contoh id=2) tidak muncul pesan kesalahan, id=abc muncul "ID data tidak valid." karena bukan bilangan bulat, id=0 muncul "ID data tidak valid." karena di bawah batas minimal 1. hasilnya berhasil.
8. menambahkan pengambilan satu record pakai kueri SELECT * FROM tbl_kontak_2611500071 WHERE id = ? dengan mysqli_prepare, mysqli_stmt_bind_param tipe "i", mysqli_stmt_execute, mysqli_stmt_get_result, mysqli_fetch_assoc, mysqli_free_result, dan mysqli_stmt_close. hasilnya disimpan di $dataEdit, pesannya di $pesanEdit.
9. menguji pengambilan record: klik Edit pada data ID 2 muncul "Data berhasil ditemukan.", lalu ubah URL jadi id=122 (ID yang tidak ada) muncul "Data dengan ID tersebut tidak ditemukan.". hasilnya sesuai.
10. memperbaiki baris form-feedback di index.php yang sempat rusak karena teks nyasar waktu mencari di Ctrl+F (jadi data-form-feedback lagi seperti semula).
11. menambahkan penentuan mode formulir setelah unset($_SESSION["old_input"]): $modeEdit = isset($_GET["id"]), $recordDitemukan = ($dataEdit !== null), dan $nilaiForm = $recordDitemukan ? $dataEdit : $oldInput. $oldInput dari session tetap dipertahankan. halaman dibuka tanpa error.
12. menambahkan pengolahan data minat setelah $nilaiForm: $minatForm = $recordDitemukan ? array_map("trim", explode(",", $dataEdit["minat"])) : ($oldInput["minat"] ?? []). teks minat dari database (contoh "HTML, CSS") dipisah pakai explode jadi larik ["HTML", "CSS"] supaya bisa dicek pakai in_array untuk checkbox. kalau record tidak ditemukan, pakai minat dari $oldInput atau larik kosong. halaman dibuka tanpa error.
13. mengganti sumber nilai di form Kontak dari $oldInput jadi $nilaiForm pakai bersihkan() untuk input nama, email, semester, tanggal, dan textarea pesan (textarea nilainya di antara tag pembuka dan penutup, bukan atribut value). halaman dibuka tanpa error.
14. mengganti pilihan radio jenis pesan, checkbox minat (pakai $minatForm dan in_array), dan select program studi dari $oldInput jadi $nilaiForm.
15. menguji prefill formulir edit: klik Edit pada record ID 2 dan record ID 3. hasilnya input nama, email, semester, tanggal, textarea pesan, radio jenis pesan, checkbox minat, dan select program studi terisi sesuai data record yang dipilih, dan isinya berubah waktu pindah ke record lain. hasilnya sesuai.